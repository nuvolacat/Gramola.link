#!/bin/bash
# Separa cada canción del servidor en dos pistas y las sube a su carpeta:
#   karaoke.mp3  música con los coros, sin la voz principal (estéreo, 128 kbps): la tele canta sobre ella
#   guia.mp3     la voz principal sola (mono, 96 kbps): «Voz original» en la pausa la sube o la baja
#
# Modelo: Mel-RoFormer Karaoke (becruily), con python-audio-separator. Pensado para un Mac con Apple Silicon (MPS),
# no para el servidor: en CPU tarda más de 10 min por canción y lo satura. En un M4, ~3 min por canción.
#
#   uv venv -p 3.12 .venv-pistas && uv pip install -p .venv-pistas/bin/python "audio-separator[cpu]" audioread
#   tools/separar-pistas.sh                     # todas las que falten (se puede cortar y volver a lanzar)
#
# Lee DEPLOY_HOST, DEPLOY_DIR y DEPLOY_SSH_OPTS de deploy/deploy.env (una sola conexión SSH compartida).
# Copia maestra en $PISTAS_DIR/<canción>/ (por defecto ./pistas); «.subida» marca las que ya están en el servidor.
set -u
ROOT=$(cd "$(dirname "$0")/.." && pwd)
. "$ROOT/deploy/deploy.env"
PY=${PISTAS_VENV:-$ROOT/.venv-pistas}/bin/audio-separator
OUT=${PISTAS_DIR:-$PWD/pistas}; MODELOS=${PISTAS_MODELOS:-$OUT/../modelos}
MODELO=mel_band_roformer_karaoke_becruily.ckpt
O=(${DEPLOY_SSH_OPTS:-}); H=$DEPLOY_HOST; R=$DEPLOY_DIR/web/songs
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT" "$MODELOS"

# Lista: carpeta|audio de cada canción publicada (los borradores no)
ssh "${O[@]}" "$H" "cd '$R' && for d in */; do d=\${d%/}; [ -f \"\$d/borrador.json\" ] && continue; a=\$(grep -a -i -h -m1 -E '^#(MP3|AUDIO):' \"\$d\"/*.txt 2>/dev/null | head -1 | cut -d: -f2- | tr -d '\r' | sed 's/^ *//'); [ -n \"\$a\" ] && [ -f \"\$d/\$a\" ] && printf '%s|%s\n' \"\$d\" \"\$a\"; done" > "$TMP/lista"
N=$(wc -l < "$TMP/lista" | tr -d ' '); i=0; echo "INICIO $N canciones"
while IFS='|' read -r d a <&3; do
  i=$((i+1)); dst="$OUT/$d"
  [ -f "$dst/.subida" ] && continue
  mkdir -p "$dst"; rm -rf "$TMP/w"; mkdir "$TMP/w"; T=$(date +%s)
  if [ ! -f "$dst/karaoke.mp3" ] || [ ! -f "$dst/guia.mp3" ]; then
    ssh "${O[@]}" -n "$H" "cat \"$R/$d/$a\"" > "$TMP/w/original.${a##*.}" || { echo "FALLO $i/$N $d: no se pudo bajar"; continue; }
    # se pasa a WAV antes: algunos MP3 hacen fallar al separador («Unspecified internal error»)
    ffmpeg -nostdin -v error -y -i "$TMP/w/original.${a##*.}" -ar 44100 -ac 2 "$TMP/w/entrada.wav" || { echo "FALLO $i/$N $d: wav"; continue; }
    taskpolicy -b "$PY" "$TMP/w/entrada.wav" -m "$MODELO" --model_file_dir "$MODELOS" --output_dir "$TMP/w" \
      --output_format WAV --mdxc_overlap 2 --log_level error >/dev/null 2>"$TMP/w/err" </dev/null
    ins=$(ls "$TMP"/w/*.wav 2>/dev/null | grep -i instrumental | head -1); voc=$(ls "$TMP"/w/*.wav 2>/dev/null | grep -i vocals | head -1)
    if [ -z "$ins" ] || [ -z "$voc" ]; then echo "FALLO $i/$N $d: $(tail -1 "$TMP/w/err")"; continue; fi
    ffmpeg -nostdin -v error -y -i "$ins" -c:a libmp3lame -b:a 128k "$dst/karaoke.mp3" &&
      ffmpeg -nostdin -v error -y -i "$voc" -ac 1 -c:a libmp3lame -b:a 96k "$dst/guia.mp3" || { echo "FALLO $i/$N $d: mp3"; continue; }
  fi
  ok=1
  for f in karaoke.mp3 guia.mp3; do
    ssh "${O[@]}" "$H" "cat > \"$R/$d/.$f.tmp\" && mv \"$R/$d/.$f.tmp\" \"$R/$d/$f\" && chown ${DEPLOY_USER:-gramola}:${DEPLOY_GROUP:-gramola} \"$R/$d/$f\" && chmod 644 \"$R/$d/$f\"" < "$dst/$f" || ok=0
  done
  [ $ok = 1 ] && touch "$dst/.subida" && echo "OK $i/$N $d · $(( $(date +%s) - T )) s" || echo "FALLO $i/$N $d: subida"
done 3< "$TMP/lista"
echo "FIN $(ls "$OUT"/*/.subida 2>/dev/null | wc -l | tr -d ' ')/$N subidas"
