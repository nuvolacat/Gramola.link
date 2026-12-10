# Changelog

Versiones con el esquema `1.AA.MMDD.HHMM` (fecha y hora del despliegue).

## 1.26.1210.2154
- Tele: los avisos («… se ha unido», etc.) salen abajo a la derecha, en la fila de las teclas, en vez de abajo a la izquierda, donde tapaban la lista de jugadores de la sala.

## 1.26.1210.1439
- Micro (app): fuera la opción «Bajar el brillo al cantar». La app ya no oscurece la pantalla al cantar. «Pantalla siempre encendida» sigue igual.

## 1.26.1210.1424
- Tele, canciones con pistas separadas: la música (karaoke.mp3) y la voz original (guia.mp3) suenan ahora las dos por Web Audio, descodificadas y arrancadas en el mismo instante del mismo reloj, y la letra se calcula con ese reloj. En la LG el reproductor de la tele añadía un retraso propio a la música, que iba desfasada respecto a la voz y a la letra. La pista se descarga durante la cuenta atrás. Si el contexto de audio no está activo, se reproduce como antes.

## 1.26.1210.1233
- Tele, Ajustes: nueva opción **«Jukebox y Pásalo»**, con *Al azar* (como hasta ahora, por defecto) o *Elegir canción*. Con *Elegir canción*, el Jukebox abre la lista, canta la elegida sin pasar por «Preparar» y al acabar vuelve a la lista; en Pásalo, cada turno abre la lista y sale con la canción elegida (atrás vuelve a Pásalo). Idea del PR #4 de Fabbbrrr.
- Ajustes: el contador de filas ya no pone «010» con diez opciones.
- Pausa, «Voz original» en una canción sin pistas: el aviso sale una vez y no se apila al pulsar ← → varias veces.

## 1.26.1210.1231
- Tele, **voz original**: las canciones con pistas separadas (`karaoke.mp3` + `guia.mp3`) suenan en versión karaoke, con la música y los coros pero sin la voz principal. En la pausa, nueva fila **«Voz original»** debajo de «Seguir»: con ← → se sube o baja la voz del cantante de 0 a 10 (0 = karaoke, 10 = como el disco); se guarda con los demás ajustes. La voz suena por Web Audio, descodificada solo cuando está por encima de 0, y se mantiene sincronizada con la canción (se recoloca si se desvía más de 60 ms). Las canciones sin pistas muestran «No disponible» y suenan como siempre. `/api/songs` publica `pistas: { karaoke, guia }`.
- `tools/separar-pistas.sh`: separa las canciones con Mel-RoFormer Karaoke en un Mac con Apple Silicon y sube las dos pistas a su carpeta. Idea de partida: el PR #3 de Fabbbrrr (quitar la voz de la canción).
- Repositorio: `.gitattributes` para que los ficheros de `web/vendor/` no cambien al clonar en Windows (PR #1 de Fabbbrrr).

## 1.26.1202.0026
- Tele, avances: al pasar muchas canciones de golpe ya no se queda sin sonido. Solo se descarga la canción en la que se para (tras un instante), las que se dejan atrás se cancelan y los vecinos se precargan después.

## 1.26.1202.0023
- Orden A–Z (tele y listados de la administración): los signos iniciales (¡ ¿ « " …) no cuentan; «¡Chas!» queda en la C, «¿Qué pasa?» en la Q.

## 1.26.1202.0014
- Admin, canciones: se pueden **seleccionar varias y retirarlas de golpe** («Retirar» en la barra de selección; van a Retiradas y se restauran igual que antes). Endpoint `POST /api/admin/songs/bulk-retire`.

## 1.26.1129.1338
- Documentación al día: README con capturas reales nuevas (tele y micro), la web de presentación y sus direcciones (privacidad, soporte y aviso legal, publicadas aparte), el micro como app web y todo lo que hace (resultado y compartir, historial y logros, calentar la voz, afinador y rango, animar y votar, ajustes), el público y la calibración automática. PROTOCOLO: el móvil ya no manda `input` y las 12 reacciones. ARQUITECTURA e INSTALACION: web, capturas, `/legal/` y `deploy/privado/`.
- Web, preguntas: el micro sin la app de la tienda funciona como app web que se instala desde el navegador (antes decía «en el navegador», sin más).

## 1.26.1129.1323
- Portada: el vídeo ya no arranca solo. Un botón rojo de «play» en el centro lo inicia con sonido; al terminar vuelve el botón.

## 1.26.1129.1322
- Portada de la web: el vídeo del anuncio sustituye a la captura del principio. Empieza solo y sin sonido (lo que permiten los navegadores), con controles para activar el sonido, y no se repite. El vídeo se publica aparte, fuera del repositorio.

## 1.26.1129.1110
- **Aviso legal** en `/legal/` (como privacidad y soporte, se sirve solo en el dominio principal y desde los demás hace 301): titular, proyecto gratuito y sin ánimo de lucro, canciones y derechos de terceros, procedimiento para pedir la retirada de un contenido, uso personal y doméstico, propiedad intelectual, responsabilidad y ley aplicable. Enlazado en el pie de la portada y desde Soporte.
- Web: los botones son solo texto, sin flechas.

## 1.26.1129.0918
- Web en el ordenador: cada insignia de tienda centrada bajo su columna de funciones (en el móvil, juntas y centradas).

## 1.26.1129.0917
- Web: insignias de App Store y Google Play centradas.

## 1.26.1129.0916
- Web, sección de la app: las insignias de las tiendas son ahora las oficiales de Apple («Consíguelo en el App Store») y Google («Disponible en Google Play»), en castellano y a la misma altura (54 px; 46 px en el móvil). Sin enlace en el entorno, la insignia sale apagada.

## 1.26.1129.0914
- **Gramola Micro ya está en App Store.** La insignia de la web pasa a «Descárgala en App Store» con su enlace, la página del micro en un iPhone sin la app ofrece instalarla y Safari muestra el banner de la app (`TIENDA_IOS` y `APPLE_ID` en el entorno). La pregunta «¿Tengo que instalar algo?» dice que está en las dos tiendas.
- Web en el móvil, mucho más corta (de unas 13 pantallas a 6): cada paso de «Cómo se juega» con su captura al lado del texto; los modos, las capturas de la app y las pantallas de la tele en tiras que se deslizan de lado; funciones de la app en dos columnas e insignias de las tiendas una junto a otra; botones del inicio del mismo ancho.

## 1.26.1126.1747
- Web, sección de la app: ocho capturas del móvil en dos filas (antes cuatro y mucho hueco). Se suman entrar en la sala con nombre y código, probar el micro (afinador y rango de voz), otro de los diseños para compartir y los ajustes.

## 1.26.1126.1742
- **Gramola Micro ya está en Google Play.** La insignia de la web pasa a «Disponible en Google Play» con su enlace, y la página del micro en un Android sin la app ofrece instalarla desde Play. La pregunta «¿Tengo que instalar algo?» lo dice (App Store, pronto).
- Enlaces de la app en Android: se añade la huella del certificado de firma de Google Play a `APP_ANDROID_SHA256`, así que el QR de la tele abre directamente la app instalada desde Play.

## 1.26.1126.1718
- **Web: capturas reales de todo.** La tele, capturada de la versión actual con el catálogo real y sus carátulas: canto (con notas doradas), bienvenida, sala, menú, canciones, preparar partida y resultados. «Modos de juego» pasa a tarjetas con la captura de cada modo (Cantar, Duelo, Megamix, Pásalo, Jukebox y Récords). En la sección de la app, capturas nuevas de compartir e historial con canciones reales, la de votar y animar, y la de elegir color de la misma sala.

## 1.26.1126.1647
- **Web principal y juego en su propio dominio** (variable `SING_HOST`): la raíz del dominio principal pasa a ser la web de presentación, con el botón «¡A Cantar!» arriba que lleva al juego, y la tele se abre en la raíz de `SING_HOST`. Las teles que llegan con `?tv=…` (a la portada o a la dirección antigua `/app`) van al juego conservando la query, así que la app de LG sigue funcionando sin tocarla. El QR y el micro siguen en `micro.` del dominio principal.
- La web, al día: sección de la app **Gramola Micro** con sus funciones (reacciones, votos, historial y logros, compartir, calentamiento, escáner) y capturas nuevas, insignias de App Store y Google Play («Próximamente» hasta que se publique), preguntas frecuentes y pie con Soporte y Privacidad.
- El dominio de la web antigua (y su `www.`) redirige siempre a la portada nueva; `/privacidad/` y `/soporte/` van a la misma página en el dominio principal, así que los enlaces de las fichas de las tiendas siguen valiendo.

## 1.26.1126.1344
- Reacciones: en el iPhone (WebKit) la rejilla se salía por la derecha y las casillas pisaban «Más opciones»: las columnas crecían con el tamaño propio de los dibujos. Ahora son 4 columnas iguales (`minmax(0, 1fr)`) y casillas de altura fija (13vw, máx. 60 px). Comprobado con WebKit en 440×956 y 375×667.

## 1.26.1126.1338
- **Transiciones en el micro**: al cambiar de pantalla, sus elementos suben escalonados (al volver atrás, bajan); «Más opciones» se despliega en cascada y los botones se hunden un poco al pulsarlos. No afecta a la pantalla de cantar (girada) ni a la cámara, y se desactivan si el móvil pide reducir el movimiento.
- **12 reacciones en filas de 4** (antes 6 en una fila que no cabía): se suman micro, notas, cien, enamorado, manos arriba y rock (Noto Emoji, Apache 2.0). Casillas algo más bajas para que «Esperando» quepa entero en un iPhone pequeño.

## 1.26.1126.1335
- **El móvil ya no hace de mando de la tele**: fuera «Usar el móvil como mando» y su cruceta en «Esperando». Así nadie puede mover la tele de otro ni pulsar algo sin querer. El servidor ignora los `input` que lleguen de un móvil; la tele se maneja con su mando, el teclado o un mando de consola.

## 1.26.1126.1331
- La política de privacidad vive en la web (variable `WEB_HOST`): desde la tele y el micro, `/privacidad` redirige con un 301 a la de la web, así que el enlace de la app ya publicada sigue valiendo.

## 1.26.1126.1318
- **Política de privacidad** pública en `/privacidad/` (la piden App Store y Google Play): sin cuentas, la voz no se graba (solo nota y volumen), foto solo en memoria mientras dura la sala, récords con el nombre de jugador, datos locales del móvil, proveedores y derechos. Como lleva los datos del titular, la página vive en `deploy/privado/web` (fuera del repo).
- Micro: enlace «Política de privacidad» al pie de los ajustes (en la app se abre en el navegador del sistema).

## 1.26.1126.1205
- App nativa (iOS): `addListener` devuelve el oyente y no una promesa; el `.catch` que se le ponía rompía el arranque del micro justo ahí. Ahora se aceptan las dos formas. Comprobado en el simulador de iPhone: el complemento nativo responde y el micro manda 25 lecturas por segundo.

## 1.26.1126.1202
- App nativa: los complementos se toman de `Capacitor.Plugins` (en la app no existe `Capacitor.registerPlugin`, que solo trae el paquete de npm): sin esto, la app usaba los caminos de la web para el micro, la pantalla, la vibración y los enlaces. Comprobado en Android: micro nativo (`AudioRecord` con el micro integrado), y el QR abre la app directamente en la sala.
- La app pregunta con qué enlace se ha abierto cuando ya ha cargado (al arrancar, Android aún no lo tiene) y, si es el de una sala, entra en ella en vez de volver a la sala anterior.

## 1.26.1126.1157
- **El QR abre la app del micro** si está instalada: el servidor publica `apple-app-site-association` y `assetlinks.json` en el subdominio del micro (variables `APP_IOS`, `APP_ANDROID`, `APP_ANDROID_SHA256`).
- **Sin la app, la página del micro manda a la tienda que toca** (iPhone → App Store con banner de Safari, Android → Google Play, otros → las dos), con «O úsalo desde el navegador» de opción secundaria (variables `TIENDA_IOS`, `TIENDA_ANDROID`, `APPLE_ID`; sin ellas, todo sigue como antes).
- **Lector de QR nativo** en la app (el de Apple y el de Google Play); si no lo hay, el de la web.
- «Esperando» más limpio: el mando a la vista y lo demás (probar el micro, calentar, historial, ajustes, salir) en «Más opciones».
- Créditos de la tele: el alojamiento es Doku (antes decía Plesk).

## 1.26.1126.1149
- **Calibración del retraso automática**: basta con dejar el móvil junto al altavoz de la tele; el propio móvil oye los 8 pitidos y mide el retraso (decir «pa» con cada pitido sigue valiendo). Textos de la tele cambiados en `tools/build-tv.py`; en el móvil, durante la calibración, «Calibrando · Junto a la tele» en lugar de los puntos.
- **Votar las actuaciones**: en los resultados, quien no ha cantado ve «Vota la actuación» y puntúa de 1 a 5 estrellas a cada cantante (puede cambiar su voto). La tele enseña arriba a la derecha la **nota del público** (media y número de votos) mientras están los resultados. Ajuste «Votar las actuaciones».

## 1.26.1126.1146
- **Tu rango de voz** en «Probar el micro»: guarda la nota más grave y la más aguda que aguantas (un cuarto de segundo con tono claro), cuántas octavas abarca y, orientativo, el tipo de voz. «Medir otra vez» lo reinicia.
- **Calentar la voz** (botón en «Esperando»): respiración guiada (3 ciclos de 4 s coger aire, 4 s aguantar y 6 s soltar) y escalas Do-Re-Mi-Fa-Sol-Fa-Mi-Re-Do que el móvil toca y tú repites, en tres rondas un semitono más arriba; cada nota cuenta si la aguantas 0,4 s a menos de medio semitono, con «sube / baja» de ayuda. Empieza en una nota cómoda según tu rango (o la que elijas con «Más grave / Más agudo»).

## 1.26.1126.1143
- **Reacciones del público**: mientras otro canta (o en los resultados), «Esperando» muestra «Anima a quien canta» con seis botones (aplauso, fuego, corazón, estrella, risa y fiesta). Cada toque sube por el lado derecho de la tele con el nombre de quien la manda, en su color (capa encima de todo, sin tocar el diseño; 24 a la vez como mucho). El servidor deja 4 por segundo por jugador. Ajuste «Reacciones del público» para quitarlas del móvil.
- Los dibujos son de **Noto Emoji** (Google, Apache 2.0; `web/assets/reacciones` con su licencia): se ven igual en la tele LG, que no tiene emojis en color, y en los móviles. Añadido a los créditos.

## 1.26.1126.1140
- **Pantalla de cantar rediseñada** (se canta con el móvil girado, su micro junto a la boca): todo el contenido gira 180° y se lee del derecho. Arriba, a la izquierda tu color y tu nombre, y a la derecha **tus puntos en directo** (la tele manda `pts` unas 4 veces por segundo). El micro es más largo (`jN-largo.webp`, generado con `tools/micro-largo.sh`: la empuñadura sigue su forma) y se desvanece al final en vez de cortarse; el vúmetro sigue en la rejilla.

## 1.26.1126.1134
- **Tu resultado en el móvil**: al acabar una canción, la tele manda a cada cantante su resultado (`resultado`: puntos, puesto, precisión, notas doradas, racha, mejor frase, carátula pequeña y clasificación). En «Esperando» sale «Tu resultado · Ver y compartir».
- **Compartir el resultado como imagen** (formato historia 1080×1920) en cuatro estilos a elegir: Póster, Entrada, Micro y Marcador. En la app, con la hoja de compartir del sistema; en el navegador, la suya o se descarga.
- **Tu historial y logros** (solo en el móvil, sin cuentas): estadísticas (canciones, mejor puntuación, notas doradas, mejor racha), 10 logros con aviso al conseguirlos y la lista de canciones para volver a compartir cualquiera. Ajuste «Guardar tu historial» y botón para borrarlo.

## 1.26.1126.1127
- **La tele tiene vista previa en redes**: título «Gramola · Karaoke en tu tele», descripción e imagen 1200×630 («Hasta 8 cantantes. Cada móvil, un micro.», con los ocho micros) para WhatsApp, Facebook, X y demás. La dirección la pone el servidor; la imagen nombra el dominio y por eso vive fuera del repo (`deploy/privado/`, sin versionar): el despliegue la copia a `web/privado/` y protege esa carpeta del `--delete`.
- Diseño: maquetas de la imagen para compartir el resultado desde el micro (`diseno/app-micro/compartir`: póster, entrada, micro y marcador; el jugador elegirá).

## 1.26.1126.1117
- **Ajustes en el micro**: botón «Ajustes» en «Escanea el QR» y en «Esperando». Cada función se puede desactivar (por defecto, todo activado; se guarda en el móvil): vibrar al tocar, vibrar al acertar, pantalla siempre encendida, usar siempre el micro del móvil (desactivado, se usa el que dé el sistema, p. ej. un micro externo) y, en la app nativa, bajar el brillo al cantar y avisar con poca batería o modo ahorro.
- **Vibrar al acertar**: al cerrar una nota dorada bien cantada o una frase «Perfecto», la tele manda `buzz` y el servidor lo reenvía solo al móvil de ese cantante (ver PROTOCOLO).
- **Puente con la app nativa del micro** (`web/js/nativo.js`): con `window.GRAMOLA` el micro habla con el servidor configurado; si hay complemento nativo, el micro, la pantalla, el brillo, la batería y la vibración van por código nativo (la detección de tono es la misma). En el navegador todo sigue igual.

## 1.26.1126.1031
- **La tele tiene dominio propio**: con `TV_HOST` la tele se abre directamente en la raíz de ese dominio, su `micro.` es el micro (el QR y el «o entra en…» de la tele lo toman solos) y `www.` va al dominio sin www. La dirección antigua `/app` (y `/app/index.html`) redirige allí con un 301 conservando `?tv=…`, así las teles con la dirección vieja siguen entrando; la vista previa del editor (`/app/?preview=1`) y el admin no cambian.

## 1.26.1103.1347
- Editor: el trozo de voz de una frase (cuando no empieza en un silencio) se afina con la curva de tono: empieza en el primer instante en que la voz tiene tono y acaba en el último. El reconocimiento adelanta cada palabra al hueco anterior (en «Dance The Night» unos 0,4 s) y marcaba en ámbar frases que estaban bien.

## 1.26.1103.1339
- **Editor por frases sobre la voz** (modo sencillo): al elegir una frase solo se ve ella con su trozo de voz (banda «VOZ» con las palabras que dice, reconocidas por el trabajador) y se escribe en qué **segundo empieza y acaba** (Enter aplica; ↑ ↓ ±0,05 s). Al mover el inicio la frase se desplaza; al mover el fin sus sílabas se estiran o encogen; con «lo que viene detrás se mueve igual» (por defecto) todas las frases posteriores se desplazan lo mismo. «◉ Usar la voz» la pone donde la voz. Lista de frases con un punto verde (empieza donde la voz), ámbar (la voz empieza en otro sitio) o hueco (sin voz cerca). «▶ Escuchar» reproduce la frase con su trozo de voz.
- **Trabajador**: con la voz separada parte la canción en tramos por los silencios y reconoce qué dice cada uno palabra a palabra (faster-whisper «small», ~50 s por canción) → `voz-tramos.json`. Al crear o volver a encajar, cada línea de la letra se busca solo en la zona donde la voz la dice (palabras reconocidas emparejadas con la letra en orden, coincidencias largas primero: cada estribillo repetido va al suyo; la letra sincronizada queda de reserva), y la primera sílaba de cada frase se lleva a donde arranca la voz de su tramo. En «José José - Volcán» (prueba contra la versión corregida a mano): la primera frase, que salía 4 s tarde, ya sale en su sitio; mediana de 26 ms de desvío por línea.
- «Analizar la voz» guarda también los tramos y lo reconocido (idioma de la cabecera); las canciones analizadas antes solo tienen la voz y el tono: el editor calcula los tramos en el navegador y «Volver a analizar la voz» añade el reconocimiento.
- El idioma de la letra se detecta por sus palabras (en el admin, al crear, y en el trabajador, que avisa si no es el pedido); frases largas partidas donde el cantante respira; notas largas que no se comen las pausas en mezclas densas.
- Servidor mann: swap de 4 GB y lanzador con tope de memoria para el banco de pruebas del trabajador (el 03-nov dos procesos de torch a la vez dejaron la máquina sin memoria).

## 1.26.1103.1259
- Una sala cuya tele lleva 3 minutos desconectada se cierra sola (antes 15 minutos): los móviles reciben el aviso de sala cerrada y la tele, si vuelve después, abre una sala nueva.

## 1.26.1103.1257
- Canciones: dos botones ‹ › en el extremo derecho de la fila de filtros, a su misma altura, para pasar una pantalla de fichas adelante o atrás con el ratón (o el puntero de la tele), con un desplazamiento largo y suave (720 ms); el salto ficha a ficha con el mando sigue igual.

## 1.26.1103.1253
- Rejilla de canciones: con el ratón, pinchar una ficha la elige sin mover la lista; solo el mando y el teclado la desplazan.

## 1.26.1103.1252
- Rejilla de canciones: se deja como estaba antes de los cambios del desplazamiento (transición de 260 ms, repetición de teclas y cruceta de siempre, y las fichas se eligen con clic, no al pasar el ratón). Las fichas del menú sí se siguen eligiendo al pasar por encima.

## 1.26.1103.1249
- Lista de canciones más tranquila: al mantener pulsada una flecha o la cruceta avanza una ficha cada 200 ms (antes el teclado repetía unas 30 veces por segundo y la cruceta cada 110 ms) y el desplazamiento dura 520 ms.

## 1.26.1103.1240
- La rejilla de canciones se desplaza más suave (420 ms con una curva más tendida, antes 260 ms).

## 1.26.1103.1239
- Créditos: «Volver» responde al clic y la rueda del ratón desplaza el texto.

## 1.26.1103.1233
- El clic en «Créditos» del pie de la bienvenida no abría el panel: el mismo clic subía a la pantalla y lo cerraba como si fuera «OK».
- Rejilla de canciones con ratón: al elegir una ficha pasando por encima, la rejilla ya no se desplaza mientras la ficha se vea entera (antes se movía, la ficha de debajo del puntero cambiaba y se elegía otra, y así sin parar). Con el mando sigue desplazándose como siempre.

## 1.26.1103.1201
- Con ratón, las fichas del menú y de la rejilla de canciones se eligen al pasar por encima (clic = entrar).
- Canciones: al cambiar un filtro (década, idioma, género) o buscar, el avance que suena pasa a ser el de la canción que enseña la ficha (antes seguía sonando la de antes).

## 1.26.1103.1155
- Sobre los elementos clicables ya no sale la mano: todo hereda el puntero propio (y nada cuando está escondido).

## 1.26.1103.1154
- El puntero no aparece durante el arranque (logo, aviso y carga); solo a partir de la bienvenida.

## 1.26.1103.1153
- Puntero propio en escritorio: la flecha plana en rojo con contorno de tinta, grande (72 px); se esconde a los 2,5 s quieto.

## 1.26.1103.1150
- En escritorio, el puntero del ratón aparece al moverlo y se esconde a los 2,5 s quieto (antes estaba siempre oculto, pensado solo para la tele).

## 1.26.1103.1147
- **Ayudas de botones según haya mando o no**: con un mando conectado (PlayStation o Xbox, detectado al pulsar un botón) se muestran sus símbolos (✕ ○ □ △ o A B X Y); sin mando, los del mando a distancia de la tele: OK, ← y los botones de colores (rojo, verde, amarillo, azul) como puntos de color. Al desconectar el mando vuelven las ayudas de la tele. Antes se mostraban siempre los de PlayStation.

## 1.26.1103.1142
- Bienvenida: el acceso a Créditos sale discreto a la derecha del pie, la versión va pequeña y centrada (sin la palabra «Versión») y el «Pulsa ✕ para continuar» queda solo.

## 1.26.1103.1135
- **Créditos** (Ajustes → Créditos, y △ en la bienvenida): qué es Gramola (software libre con licencia MIT, sin ánimo de lucro, sin pagos ni publicidad, hecho con respeto a los artistas; retirada de contenidos en soporte@gramola.link), y todo lo que usa con su autor y su licencia: tipografía, librerías de la tele y el móvil, servidor, herramientas de creación de canciones, servicios consultados e infraestructura. Música del menú creada con SUNO.AI; diseño original de NUVOLACAT.

## 1.26.1103.1109
- Pendientes menores del repaso: el selector del Megamix se esconde mientras hay un aviso (antes lo tapaba); `tools/version.py` pone la versión en todos los sitios de una vez, incluidos el `?v=` del móvil y el nombre de la caché de su service worker (así el móvil siempre baja el código nuevo tras un despliegue), y `deploy.sh` no despliega si no coinciden; el admin puede «Recargar móviles» de una sala (tras un despliegue del micro); la pantalla de resultados ya no calcula el carrusel de portadas que no se usa; las portadas de la bienvenida se guardan reducidas (90 imágenes grandes quedaban en memoria para siempre).

## 1.26.1103.1102
- **Repaso total** (tres revisiones independientes más pruebas de reconexión con la tele real):
  - **Tele**: salir de la cuenta atrás (o del fundido hacia el canto) antes de que llegara dejaba la cuenta viva y la canción arrancaba sola en otra pantalla, o el audio seguía sonando en el menú; el resultado de «¡Récord!» y los puntos de la pantalla final ahora se corrigen con la respuesta del servidor (si recorta puntos avisa, si no se ha podido guardar lo dice y no hay confeti); la calibración «Retraso del micro» se había quedado sin voz tras limitar el envío de voz del móvil (ahora en la calibración cantan todos); al cerrar una sala desde el admin la tele se quedaba con un código muerto (ahora pide otra y avisa); el aviso de «sala perdida» dice la verdad (sala vieja, sala nueva, los móviles tienen que volver a escanear) y la sala se recuerda 14 min en el aparato por si la app de la tele se reinicia; «Nuevo código» recarga las direcciones de audio con el pase nuevo; en Pásalo y Preparar, si alguien se va, cada jugador conserva su equipo y sus ajustes (antes se corrían de fila) y las rondas se ajustan a los equipos; Récords «Por canción» muestra las 8 con récord (antes la biblioteca entera y se salía de pantalla); «Canción no disponible» en Pásalo o Jukebox ya no manda a Canciones con el modo equivocado; ajustes guardados fuera de rango no dejan la pantalla en blanco; con el selector de Megamix abierto, los avisos se pueden cerrar; en pausa se mandaba un reloj por fotograma.
  - **Servidor**: la latencia de la tele se descontaba dos veces en la puntuación del servidor (récords recortados en teles con mucha latencia); la partitura del servidor no respetaba `#START`/`#END`; quien canta y falla cuenta con 0 (antes desaparecía); los jugadores que cierran la app sin «Salir» ya no ocupan su color para siempre (10 min); adivinar códigos de sala tiene freno (10 fallos por minuto y dirección); el mismo token desde dos móviles ya no los cierra por turnos sin fin (el desplazado se entera); el aviso de «sala llena» a la tele, uno cada 10 s; un móvil que entra con la tele caída no ve el micro abierto; las salas se guardan al parar y se restauran al arrancar (un despliegue ya no echa a nadie); los ficheros de datos corruptos se apartan con fecha en vez de pisarse (antes un `admin.json` roto borraba las llaves de Touch ID en silencio); sin carpeta de datos escribible no arranca; el récord se marca guardado solo cuando se ha escrito (disco lleno = reintento posible); el `.txt` y los audios que lee la tele se escriben a un temporal y se renombran (nunca a medias); los trabajos de creación terminados se borran a los 30 días si la canción ya no está en preparación, y el original no MP3 se borra tras convertir; un trabajador que se reinicia devuelve su trabajo a la cola al momento; las versiones del editor siguen a la canción al renombrarla; el admin puede borrar ficheros que empiezan por punto; la copia del admin incluye las llaves y las novedades; la búsqueda de letra en segundo plano ya no pisa un borrador que el admin haya editado o continuado; la carpeta de la canción con caracteres invisibles vuelve a coincidir; la redirección de carpetas codifica bien los nombres raros.
  - **Despliegue y copias**: `deploy.sh` comprueba la sintaxis, espera a que nadie esté cantando, instala en una copia y solo entonces cambia (un fallo de npm ya no deja el servicio caído) y solo cambia permisos de lo que toca; copia diaria de `data/` y `web/songs` en el servidor.
  - **Móvil**: pantalla propia cuando la misma sesión se abre en otro móvil; mensaje de «demasiados intentos».
  - **Editor**: si el Megamix automático estaba ocupado al guardar, se vuelve a pedir en unos segundos (antes quedaba con los tiempos viejos sin aviso).
  - Los retoques de hoy a la página de la tele son enganches de `tools/build-tv.py`: regenerarla desde el diseño los conserva.

## 1.26.1103.1023
- **Seguridad** (auditoría forense): el WebSocket solo se acepta desde la propia web (una página ajena no puede usar los navegadores de sus visitantes para abrir salas) y hay tope de 300 sockets por IP; cabeceras `Referrer-Policy` y `Permissions-Policy` (micro y cámara solo para la propia web) en todo lo que sirve Node; la foto de jugador que ve el admin va con `nosniff` y CSP; los nombres de jugador se limpian de caracteres invisibles y bidi, y un cantante llamado `constructor` o `__proto__` ya no corrompe los récords; la descarga de portadas no sigue redirecciones.
- En Cloudflare: TLS mínimo 1.2, HTTPS forzado, HSTS (6 meses, con subdominios) y un tope de 120 peticiones a `/api/` cada 10 s por IP. En el servidor: fail2ban vigilando el SSH (había 14.000 intentos de contraseña de root al día sin nada que los frenara).
- Después, en el servidor: SSH solo con clave (la contraseña ya no entra), `admin.` registrado como alias de dominio en Plesk y certificado reemitido para que cubra `admin.`, `micro.` y `www.` → Cloudflare en SSL «strict» (antes «full»); el traductor de otra app que escuchaba en el puerto 2737 ya solo acepta conexiones locales; del entorno del trabajador se quitaron `transformers` y `tokenizers` (solo los usaba un experimento y tenían avisos de seguridad).

## 1.26.1103.1010
- **Los récords los comprueba el servidor** (`server/puntuacion.js`): la tele sigue puntuando y dibujando en directo, pero el servidor lleva su propia cuenta con la misma regla y la misma partitura (lector compartido `web/js/ultrastar.js`) usando la voz que reenvía a la tele. La tele le dice qué canción empieza (`sing`: cantantes, parte, margen, ajuste del micro) y cada segundo por dónde va (`clock`). Al guardar: solo jugadores de la sala (con el nombre con el que entraron, nunca el que diga la tele), sin bots ni quien no ha cantado, puntos recortados a **lo visto × 1,25 + 200** y racha a **la vista + 3**, canción cantada entera y una sola vez. Antes cualquiera con una sala podía inventarse un récord con una petición.
- **Tele**: el Megamix acababa al instante si la canción anterior había llegado al final; el QR se regeneraba 60 veces por segundo fuera de la sala (también cantando); «Pásalo» se quedaba en blanco si un equipo se quedaba sin jugadores; un fallo del audio en la cuenta atrás dejaba la partida clavada en 0:00; «Nuevo código de sala» avisaba de «sala perdida» y recargaba la biblioteca; dos pantallas con la misma sala se la robaban sin parar (`replaced`); si falla el pase de tele al arrancar se reintenta (antes, «Cargando… 95 %» para siempre) y en el arranque también se avisa de «Sin conexión»; con notas pegadas la primera ranura de cada una era imposible de acertar (el 100 % no existía); en pausa los móviles seguían con el micro abierto; `#START` ya no dispara una ráfaga de «Fallo» y `#END` se respeta; un jugador que sale en «Preparar partida» ya no deja un cantante fantasma; la propina de vibrato no pasa de 10.000; un móvil ya no puede llenar la sala de simulados ni echar jugadores; «Sala llena» durante el canto es un aviso, no una pantalla; la lista de canciones del diseño se calcula solo cuando cambia algo (antes en cada fotograma de resultados).
- **Móvil**: una nota larga a volumen constante dejaba de detectarse a los 7 s (el suelo de ruido se la comía); el AudioContext se crea antes de pedir el micro (iPhone con el aviso de permiso lento se quedaba sin vúmetro); si el sistema corta el micro (llamada, otra app) se vuelve a pedir; sin pong en 7 s se reconecta (socket zombi al volver del fondo en Android); la voz solo se manda cuando toca cantar (antes 25 mensajes/s desde que entrabas); la tele caída a mitad de canción manda a la espera y al volver recupera el canto; sin sala no se queda el micro abierto; el lector de QR que no carga avisa en vez de quedarse con la cámara encendida; el saludo no se manda dos veces al reconectar (daba «color ocupado» del propio color); la caché de la PWA guardaba rutas que la página no pide y, sin red que responda, la app tardaba hasta un minuto en abrir (ahora 4 s y a lo guardado).
- **Panel admin**: abrir el editor y cambiar de apartado antes de que cargara pisaba la vista nueva; la subida de audio se quedaba colgada si el proxy devolvía un error en HTML; deshacer un cambio de BPM no devolvía la rejilla; «Publicar» desde la ficha no la refrescaba; «Publicar» y «Volver a encajar» seguían aunque el guardado fallara; al volver a entrar tras caducar la sesión se duplicaban los sondeos y los avisos; dobles clics en Igualar volumen, Megamix, Restaurar, Enviar aviso y Publicar; un clic en una nota o un corte sin moverlos ya no cuenta como cambio ni borra «rehacer»; Escape al editar una sílaba no la aplica; GAP con texto no la pone a 0; «Desplazar» por debajo de un tiempo avisa; las notas guardadas nunca se solapan ni tienen tiempos negativos (también tras cambiar el BPM o «Dejar sin cantar»); sílabas separadas por tabulador no se pierden; un hash raro o una canción inexistente no dejan la vista en blanco (botón «Volver»).
- **Creación**: un trabajo que tumbe al trabajador dos veces pasa a error (antes se repetía cada 20 min para siempre); borrar un trabajo en curso lo cancela de verdad; la letra se lee antes de marcarlo «procesando»; igualar volumen y Megamix ya no corren dos veces a la vez sobre la misma canción; `megamix.mp3`, `megamix.json` y el `.txt` de carátulas se escriben a un temporal y se renombran (nunca un fichero a medias); el temporal de normalizar no se queda en la carpeta si ffmpeg falla; los `#MP3`/`#AUDIO` con rutas se rechazan; `deploy.sh` reinicia también el trabajador (importa `crear.py` al arrancar); mensajes de error con causa (ffmpeg, letra sin encajar).
- **Servidor**: el manejador de WebSocket va en try/catch y hay tope de 300 mensajes/s por conexión; un fichero que desaparece mientras se sirve o una petición cortada a medias ya no dejan nada colgado; errores sin capturar se registran sin tumbar el proceso (y si el puerto está ocupado sí sale, para que systemd reintente).
- Pruebas: `npm test` añade la partida verificada en el servidor (voz real de dos móviles falsos, uno recortado); en el navegador se probaron la tele real cantando de principio a fin, el panel entero (admin + tele + móvil) y el editor.

## 1.26.1103.0941
- **Servidor más robusto** (revisión de seguridad; parte de los fallos los señaló un fork de la comunidad):
  - Una cookie mal codificada (`gtv=%`) o un cuerpo JSON que no fuera un objeto (`null`) tumbaban el proceso entero y se caían todas las salas hasta que systemd lo levantaba. Ahora dan 400 o se ignoran, y cualquier error no previsto en una petición responde 500 sin parar el servidor.
  - La ruta se descodifica y normaliza una sola vez antes de mirar permisos: `/%73ongs/…`, `//songs/…` o `/app/../songs/…` ya no se saltan el pase de tele (en producción Cloudflare y Apache ya lo paraban; ahora también lo para Node).
  - Tope de 500 salas abiertas a la vez: al agotarse los 6.390 códigos el servidor se quedaba colgado para siempre buscando uno libre. Si se llega al tope, la tele recibe `error busy`, avisa y vuelve a pedir sala a los 30 s.
  - Récords: solo canciones que existen en la biblioteca y solo jugadores bien formados (un `players:[null]` también tumbaba el servidor).
  - Telemetría de la tele: solo la manda una tele con sala y solo la ve el admin (antes era pública).
  - Al cerrar una sala con «Nuevo código», los cierres de los móviles ya no mandan listas de jugadores de la sala vieja a la tele.
  - Admin: el .txt del editor con JSON mal formado responde 400 (no 500); rangos de audio fuera de fichero en Creación responden 416.
  - Creación desde Spotify: la letra se busca en segundo plano al instalar el borrador, así el trabajador no da por fallida una descarga buena porque LRCLIB, Genius o songlyrics tarden.
- **Pruebas del servidor** (`cd server && npm test`): peticiones raras, pase de tele con rutas codificadas, telemetría, partida completa (sala, jugador, canciones, récord), tope de salas y «Nuevo código».

## 1.26.1102.1646
- **Editor · frases**: con palabras elegidas, «✂ Separar en otra frase», «⤒ Pasar a la frase anterior» y «⤓ Pasar a la frase siguiente»; «Unir con la siguiente» junta dos frases.
- **Editor · trozo sin cantar**: se marca arrastrando (botón «⌇ Marcar trozo sin cantar» o sobre la forma de onda), se puede escuchar y «Dejar sin cantar» aparta las sílabas que caían dentro (antes o después del trozo) y deja un corte de frase en el hueco.
- Versiones del editor con etiqueta («UltraSinger», «antes de volver a encajar»).

## 1.26.1102.1303
- **Editor en modo sencillo** (por defecto): lista de frases; al elegir una, se ve solo ese fragmento con cada sílaba como un bloque con su texto; palabras de la frase como botones; escuchar la frase (en bucle si se quiere), moverla, alargarla o acortarla; alargar, acortar, subir o bajar cada sílaba; **palabras doradas** con un clic. El modo avanzado (línea de tiempo completa) sigue disponible.
- **Notas largas**: el encaje alarga cada sílaba mientras suena la voz (energía de la voz separada + tono, sin cortar en respiraciones), recoloca sílabas que el alineador estiraba sobre los solos y solo parte una nota larga si la melodía cambia de verdad: el **vibrato** ya no la trocea y los saltos de octava del detector se corrigen. En «Volcán»: notas sobre la voz real del 77 % al 90 %, notas donde no se canta del 19 % al 2 %, sin notas de 25 s, y 106 notas largas enteras (antes 80).
- **Volver a encajar** las canciones en preparación con el método actual (lo editado queda en Versiones).
- Arreglado: al cerrar «Ver en el juego» seguía sonando de fondo; y el botón «Ver en el juego» compartía identificador con el selector de versiones.

## 1.26.1102.1242
- Móvil: el micro **solo funciona con la app instalada** (PWA). En el navegador solo se ve cómo instalarla (sin «Seguir sin instalar») y, si se llega por el QR, el código de la sala para entrar desde la app. Fuera el atajo de pruebas `?pwa=1`.
- Al reabrir la app durante una partida, vuelve a su sala con su color; si la sala ya no existe, va a escanear el QR sin avisos de error.

## 1.26.1102.1238
- Móvil: sin copiar contenido. Ni selección de texto, ni menú de pulsación larga (copiar, guardar imagen) ni arrastrar imágenes; los campos de nombre y código se siguen pudiendo escribir y seleccionar.

## 1.26.1102.1237
- Móvil: botón «← Volver» al poner el nombre (vuelve a escanear el QR, para cambiar de sala), al elegir color (vuelve al nombre) y en la foto (vuelve a los colores). El gesto de volver del móvil hace lo mismo en vez de cerrar la app.

## 1.26.1102.1233
- **Creación = taller completo**: sección «En preparación» (creadas sin publicar) con Editar, Ver en el juego, Publicar y Descartar; el editor de una canción en preparación vive dentro de Creación.
- **Ver en el juego** desde el editor: la app de la tele en una ventana con lo que hay en el editor (aunque no esté guardado), desde el principio o desde el cursor, con pausa.
- **Tiempos** en el editor: desplazar todo desde el cursor, estirar o encoger una selección y cambiar el BPM sin mover nada.
- **Publicar** pregunta si ya hay otra canción igual: sustituirla (la nueva ocupa su sitio y su historial; la antigua va a Retiradas) o publicar las dos. También desde el editor.
- El botón de los formularios pasa a «Editar»: va al editor, que muestra el avance mientras se encaja la letra y se abre solo con la canción al terminar (no publica nada).
- La letra sincronizada (LRCLIB) guía el encaje: se mide el desfase con el audio y, si casa, cada línea se busca en su zona.
- Arreglado: el tono con CREPE fallaba con algunas duraciones (se pasaba a pYIN).

## 1.26.1102.1202
- **Letras automáticas**: al importar de Spotify la letra se busca sola, y en «Crear canción» hay un botón «Buscar la letra». Fuentes: LRCLIB (a menudo sincronizada por líneas) y, de reserva, Genius y songlyrics (como SimonIT/spotifylyrics). Se deja una frase por línea, sin marcas ni cabeceras.

## 1.26.1102.1157
- **Importar desde Spotify** en «Crear canción»: se pega el enlace de una canción (solo canciones sueltas) y se descarga en el servidor con el motor del antiguo Gramola (MP3 320 kbps con carátula y datos). Queda en **Borradores** (apartado Creación) para seguir cuando se quiera: escucharla, completar datos y letra, guardar a medias o mandarla a crear.
- Las canciones creadas pendientes de revisar se llaman ahora «Sin publicar».

## 1.26.1102.1150
- **Editor de canciones** en el admin (tipo DAW): notas a la altura de su tono, frases, forma de onda (también de la voz sola) y curva de la voz real; mover, alargar, partir, unir, cambiar sílabas, notas doradas/libres/rap, cortes de frase, GAP; deshacer y rehacer; reproducción lenta, tono guía, repetir frase, vista de karaoke y prueba con el micro con % por frase; versiones de cada guardado.
- **Creación de canciones** a partir del audio y la letra: cola en el admin que atiende un trabajador en el propio servidor (servicio con prioridad mínima y límites; separación de voz con Demucs, alineación forzada MMS, tono con CREPE, sílabas con pyphen; ~5 min por canción). Quedan como **borrador** (no salen en la tele) con portada, volumen y Megamix; se revisan en el editor y se publican (entrando en Novedades).
- **Analizar la voz** de cualquier canción para verla en el editor.
- Arreglado: «Detectar solo» (Megamix) e «Igualar el volumen» del admin fallaban al llamar a las herramientas.
- El servidor vuelve a leer las Novedades si el fichero cambia por fuera.

## 1.26.1102.1107
- **Novedades**: en el admin se seleccionan canciones con casillas y se marcan como Novedades (o desde la ficha); botón «★ Novedades» junto a «Retiradas». En la tele salen las primeras de la lista, en su grupo «★» y con la etiqueta NUEVA.
- Admin: columna de idioma en corto (ES, EN, CA…) y «Añadida» con fecha y hora.

## 1.26.1102.1101
- Admin: paginación en la lista de canciones (25, 50, 100 o todas; recuerda la página al volver de una ficha).
- Admin: sin avisos de error falsos al cambiar de apartado mientras el anterior aún carga.

## 1.26.1102.1059
- **Administración** en el subdominio `admin.`, con entrada solo por Touch ID (passkeys): salas y jugadores en directo (mensaje, echar, cerrar, recargar la tele, aviso a todas), canciones (búsqueda, filtros, ficha con audio, carátulas de iTunes y Deezer, imagen propia, Megamix automático o a mano, medir e igualar el volumen, cabecera del .txt, ficheros, canción nueva, renombrar, retirar y restaurar), récords (renombrar, fusionar, borrar, vaciar con copia), actividad, estadísticas por día, telemetría, estado del servidor, copia de los datos y reinicio.
- La tele muestra los avisos de la administración y obedece la orden de recargar; los móviles muestran los avisos en una franja.
- La tele informa al servidor del modo y la canción que suena.

## 1.26.1102.1031
- Mando en la tele: en LG la cruceta del mando llegaba dos veces (como tecla y por el mando) y se avanzaba el doble; ahora se cuenta una sola vez.

## 1.26.1102.0417
- Móvil: si se gira en horizontal mientras se canta, el micro se sigue dibujando como en vertical (la pantalla se contrarrota según hacia dónde se gire). En iPhone la web no puede bloquear el giro; así no se nota.

## 1.26.1102.0414
- Móvil: el logo de nuvola del pie, centrado.
- Capturas del móvil actualizadas.

## 1.26.1102.0412
- Capturas con los jugadores Marta, Oriol, Ana y Jordi.
- Imagen para compartir enlaces nueva: «La nueva estrella del karaoke».

## 1.26.1102.0408
- Sala: la tarjeta de un jugador sin foto ya no muestra un puntito de color.
- Capturas nuevas del README y de la web con el diseño actual (micro del móvil al derecho).

## 1.26.1102.0348
- Sincronía: la letra y las cajas descuentan el retraso de salida del audio de la tele (iban unas milésimas por delante de la música).

## 1.26.1102.0345
- Pausa: suena el «whooom» de las transiciones mientras la canción se desvanece.
- Pausa: fuera el eco; la canción se desvanece suavemente (~0,6 s) y al seguir vuelve con un fundido, desde el punto exacto donde se pausó.

## 1.26.1102.0343
- Pausa: la canción ya no se corta en seco; se apaga en un eco (~1,5 s) y al seguir vuelve con un fundido. En el Megamix, fundido rápido con el «whooom».

## 1.26.1102.0337
- Bienvenida: sin eslogan, y resplandor blanco bajo el logo de gramola.

## 1.26.1102.0333
- Bienvenida: cinco filas de portadas (dos más pequeñas en los huecos), desenfoque suave sin pixelado, también se enfocan portadas de la fila del medio, y resplandor blanco bajo el logo de nuvola y la versión.

## 1.26.1102.0328
- Bienvenida: tres filas de portadas difuminadas desplazándose de derecha a izquierda; cada pocos segundos una se enfoca y se queda nítida ~4 s (sin repetir portadas).

## 1.26.1102.0316
- Títulos: la «y» suelta también en minúscula.

## 1.26.1102.0316
- Títulos limpios en la tele: sin lo que va entre paréntesis o corchetes y con mayúscula inicial en cada palabra (salvo las vocales sueltas a, e, i, o, u).

## 1.26.1102.0314
- Letra: fuera el símbolo «~» (marca interna de UltraStar para alargar una sílaba).

## 1.26.1102.0310
- Canto: fuera «Interludio musical»; en las pausas largas se ve ya la frase que viene y la barra de aproximación entra en sus últimos 3 s (el Megamix sigue anunciando la canción siguiente).

## 1.26.1102.0304
- Canto: la portada del disco de fondo, difuminada y tenue, con el carril blanco algo transparente.
- 3 canciones nuevas de José José (219 en total).

## 1.26.1102.0259
- Vibrato: dos ondas suaves y entrelazadas con brillo del color del cantante y purpurina dorada y blanca que titila.
- «¡Zzzup!» con más volumen.

## 1.26.1102.0255
- Vibrato: en las notas largas se detecta y se dibuja una onda del color del cantante; si la nota se canta bien, suma la mitad de su valor y sale «Vibrato +N».
- Efecto «¡zzzup!» al moverse entre opciones en todas las pantallas (también en el menú de pausa durante el canto).
- Fuera el 3-2-1 sobre el carril antes de cantar (ya lo marca la barra de aproximación).

## 1.26.1102.0244
- Resultados: aplausos del público (6 s, grabación real de dominio público) además de la música de fondo.

## 1.26.1102.0240
- Web: en «Modos de juego» quedan los seis modos (fuera Ajustes), sin huecos en el móvil.

## 1.26.1102.0233
- Lista de canciones: fuera el parpadeo rojo de otras portadas al moverse (la ficha seleccionada cambia al instante).

## 1.26.1102.0230
- Las portadas llevan la fecha del fichero en su dirección: al cambiar una, la tele la descarga de nuevo en vez de enseñar la vieja de su caché.
- Fuera las 3 canciones de «Enredados»; 13 canciones nuevas (216 en total, 208 en el Megamix).

## 1.26.1102.0215
- Lista de canciones: desvanecimiento suave en los laterales, para que las portadas no se corten en seco.
- Última tanda: 63 canciones nuevas (206 en total, 200 en el Megamix).

## 1.26.1102.0142
- Menú y elección del Megamix: sombra algo más marcada en la tarjeta seleccionada.
- Menú y elección del Megamix: la tarjeta seleccionada lleva borde negro por los cuatro lados.

## 1.26.1102.0140
- Menú: el subtítulo de Récords pasa a «Los mejores» (antes «Salón de la fama» ocupaba dos líneas).

## 1.26.1102.0138
- Las ayudas de botones muestran siempre los del mando de PlayStation (✕ ○ □ △ L1 R1) en toda la tele.

## 1.26.1102.0137
- La tele recuerda el último mando usado: desde el arranque sale «Pulsa ✕ para continuar» con el de PlayStation (antes salía OK hasta pulsar un botón).

## 1.26.1102.0134
- Mandos de consola: con un mando de PlayStation conectado, las ayudas de botones muestran ✕ ○ □ △ L1 R1 (con uno de Xbox, A B X Y LB RB); al desconectarlo vuelven las de siempre.

## 1.26.1102.0127
- La «o» del centro del QR pasa a negro.

## 1.26.1102.0127
- El QR de la sala lleva la «o» de Gramola en el centro (corrección de errores máxima para que se siga leyendo).

## 1.26.1102.0125
- Nuevo texto del aviso de inicio, más formal: proyecto gratuito y sin ánimo de lucro, nunca se pedirá un pago y sin relación con artistas, autores ni discográficas.

## 1.26.1102.0119
- El aviso de después del logo de nuvola dura ahora unos 6 s.

## 1.26.1102.0118
- Tras el logo de nuvola, un aviso de unos 4 s: Gramola es totalmente gratis, nunca se pedirá dinero, sin ánimo de lucro y sin relación con los artistas.
- Volumen igualado (−12 LUFS) en 97 canciones; arreglados dos audios MP2 y uno WAV disfrazados de MP3.
- Las direcciones públicas (QR, textos, vistas previas) salen del dominio en uso; no van escritas en el código.

## 1.26.1102.0100
- Micro del móvil: usa siempre el micrófono del propio móvil aunque haya auriculares conectados (AirPods, Bluetooth, cable); si se conectan a mitad de partida, vuelve al del móvil.
- Portadas alternativas elegidas para 14 canciones; fuera «Vive la vida» (Gusanito).

## 1.26.1102.0050
- Canto: si una frase no cabe en la pantalla, la letra se reduce lo justo para que se lea entera (también la línea siguiente).
- Portadas nuevas de iTunes (600×600) para 96 canciones; la anterior se conserva en su carpeta.

## 1.26.1102.0037
- Foto del jugador: en el móvil, al elegir color, «Hacer foto» abre la cámara frontal con un cuadro que muestra exactamente lo que saldrá; la foto aparece en su tarjeta de la sala. Solo vive en memoria mientras dura la sala.
- Megamix: 120 canciones (a las 58 con estribillo marcado se suman 62 con el estribillo detectado automáticamente).

## 1.26.1102.0027
- Lista de canciones: fuera «Duración · Año»; el título tiene el doble de sitio y, si aun así no cabe, se encoge lo justo para leerse entero.

## 1.26.1102.0024
- Lista de canciones en rejilla de dos filas agrupada por letra (o década), con tira de letras: se ven unas 18 canciones a la vez y ←→ avanza de dos en dos.

## 1.26.1102.0022
- Nuevo modo Megamix: el estribillo de 4, 6 u 8 canciones al azar (sin repetir artista), seguidas y con fundido cruzado entre una y otra. Usa las 58 canciones con el estribillo marcado; entre canción y canción se anuncia la siguiente.
- «Pasa el micro» pasa a llamarse «Pásalo».
- El QR de la sala se vuelve a dibujar siempre al entrar en ella.

## 1.26.1102.0004
- Fuera el modo Dúo (no hay canciones a dos voces): menú de seis modos y sin el filtro «Solo dúos». Web y capturas actualizadas.

## 1.26.1102.0000
- Canto: las sílabas en cursiva (notas libres) se pintan enteras del color.

## 1.26.1101.2356
- Canto: al tocar la letra, la barra de aproximación sigue adelante por debajo de la letra y se desvanece en medio segundo.

## 1.26.1101.2353
- Canto: la barra de aproximación toca la primera letra de la frase (sin hueco).

## 1.26.1101.2351
- Canto: la barra de aproximación encaja con la letra justo al empezar la frase y tiene la altura de las letras.

## 1.26.1101.2347
- Canto: la barra de aproximación sale siempre y en movimiento antes de cada frase, desde la izquierda, y toca la letra justo cuando hay que cantar (en la intro recorre toda la intro). Si la frase siguiente empieza pronto, entra en cuanto acaba la anterior.
- Sala: Atrás en el mando vuelve a la bienvenida.

## 1.26.1101.2343
- Canto: la barra de aproximación es un dibujo fijo que se desliza hasta la letra y desaparece al llegar; vuelve a salir antes de cada frase.

## 1.26.1101.2342
- Canto: la barra de aproximación sale antes de cada frase (no solo en la intro), para saber cuándo empezar a cantar.

## 1.26.1101.2340
- Canto: siempre con el fondo claro; fuera el selector de fondos (V) y la cámara de fondo.

## 1.26.1101.2338
- Canto: la letra va centrada en pantalla.
- Canto: barra de aproximación antes de la primera frase (y tras un interludio) que se acorta hasta que toca cantar.
- La tele carga siempre el código nuevo tras un despliegue (el navegador ya no se queda con una versión antigua).

## 1.26.1101.2331
- Selección de canciones: la música de menús ya no se cuela entre un avance y otro.

## 1.26.1101.2314
- Textos de Ajustes y del aviso sin conexión referidos a «la tele».

## 1.26.1101.2309
- Ajustes: fuera la opción de idioma (la app va en castellano).

## 1.26.1101.2301
- Mando de la tele: el botón Atrás vuelve a la pantalla anterior y los botones de colores vuelven a funcionar.
- Selección de canciones: los avances empiezan en el minuto 1 de la canción y pasan de una a otra con fundido cruzado (también en la tele).
- Arranque: «Pulsa OK para continuar» en vez de «Pulsa A».
- App de la tele: arranca en negro, sin «Cargando», y después sale el logo de nuvola.
- 122 canciones, todas sin vídeo.
