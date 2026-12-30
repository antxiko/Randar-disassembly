# Por dentro

## Rehacer el disquete

El disquete no se distribuye. Con el tuyo en la raíz como `randar.dsk` (737.280 bytes, sha1 `f01ea5b68a82ec06435520055c2f57562b66f053`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el disquete montado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

El volcado trae cuatro partidas guardadas por alguien. En una hay un nombre tecleado que no es del juego: no se publica.

## Cómo se pasan la partida once programas

Todo el BASIC del juego no cabe a la vez en la memoria. Son **once programas** que se cargan unos a otros: el logotipo, el título, tres pueblos, el campo, tres cuevas, el castillo y el final.

Cada uno borra al anterior, así que la partida viaja por un **disco en memoria**: los MSX2 pueden usar un trozo de su RAM como si fuera un disquete (`MEM:`). Antes de cargar el siguiente, cada programa escribe allí el nombre, los 14 números del héroe, los 10 objetos y la casilla; y el siguiente los lee al empezar. Dos datos más van por direcciones fijas: de dónde se viene (0xDA00) y cuántas joyas se tienen (0xDA0A).

Una partida guardada es ese mismo texto en el disquete, con las joyas al final. Se puede leer tal cual.

Las tres cuevas y el castillo son casi el mismo programa que el campo, copiado y retocado. Por eso un fallo puede estar en uno y no en los demás.

## El mapa

Es una tira de números desde 0xD000, uno por casilla. La posición del héroe es, directamente, una dirección de memoria: subir es restar 50 (25 en las cuevas) y cambiar de planta, sumar o restar 625.

Para dar un paso no se pinta la ventana entera: se copia corrida dentro de la memoria de vídeo, en una página que no se ve, y solo se añade la fila o la columna nueva.

## Las cifras

Del código máquina, la música y los mapas:

| | |
|---|---|
| bytes | 29.020 |
| de ellos, código | 8.505 |
| y datos, con nombre | 20.515 |
| bytes sin identificar | 0 |
| instrucciones | 4.498 |
| instrucciones comentadas | 1.893 (42,1 %) |
| rutinas y etiquetas | 598 |

De dónde salen esos comentarios:

| Listado | Instrucciones | A mano | Copiados | Automáticos | Comentado |
|---|---|---|---|---|---|
| `arranque.asm`, el sector de arranque | 45 | 23 | 0 | 6 | 64,4 % |
| `intro.asm`, el logotipo | 77 | 30 | 0 | 21 | 66,2 % |
| `instala.asm`, el instalador de la música | 124 | 38 | 0 | 14 | 41,9 % |
| `musica.asm`, el motor de sonido | 2.410 | 65 | 342 | 604 | 42,0 % |
| `editor1.asm`, el código del primer editor de sprites | 921 | 131 | 0 | 244 | 40,7 % |
| `editor2.asm`, el del segundo | 921 | 131 | 0 | 244 | 40,7 % |
| **Total** | **4.498** | **418** | **342** | **1.133** | |

**Copiados** son los del motor de sonido: es el mismo de otros cartuchos ya desensamblados en esta serie, y donde el código es igual se han traído los nombres y los comentarios. **Automáticos** son los que pone una herramienta: a qué rutina se llama o qué variable se toca. Los dos editores comparten las notas, porque el código es el mismo.

Del BASIC: **3.820 líneas** en quince programas, con 1.454 notas; 741 escritas para esa línea y 713 repetidas donde un programa copia a otro.

## El código máquina

- `instala`, 0x9700: busca una ranura con memoria y copia allí el motor.
- `orden_call`, 0x401A: atiende las órdenes nuevas del BASIC, `_SOUT`, `_MGSND`, `_PSGINT` y `_CLRSD`.
- `cuadro_vivo`, 0x49DD: lo que toca la música en cada interrupción.
- `mgsnd_letras`, 0x4189: el motor trae también las letras del juego, y esta orden las pone.
- `intro`, 0xA000: el logotipo.

## Las comprobaciones

- Cada listado reensambla a sus bytes, y con ellos sale el disquete entero.
- La ventana del mapa, en once sitios, contra lo montado con los datos del disquete: 0 puntos distintos.
- Un monstruo de cada cueva y uno del castillo, contra su fichero: 0 puntos distintos.
- Los secretos, los fallos y las reglas de la guía, provocados en el juego uno por uno.

**Lo que no está comprobado:** no se ha jugado de principio a fin. La guía se ha comprobado por pasos, preparando la situación de cada uno. La lectora de disquetes no está emulada al detalle, así que los tiempos de carga son aproximados.

## Los ficheros

| Fichero | Qué es |
|---|---|
| AUTOEXEC.BAS | arranca RANDAR.BAS |
| RANDAR, TITLE, MATI1 a MATI3, LAND, CAVE1 a CAVE3, CASTLE, END (.BAS) | el juego |
| BSRAND.OBJ | el motor de sonido, las músicas y las letras |
| SIN.BIN, SIN.DAT | el logotipo |
| LAND, CAVE1 a CAVE3, CASTLE (.BIN) | los mapas |
| MAP.DAT | las casillas |
| TITLE.DAT, END.DAT | los dibujos del título y del final |
| MATI.DAT | los pueblos |
| MONSTER1 a MONSTER5, RUBA, RANDER (.DAT) | los monstruos, Nesty Ruba y la sombra |
| COM.DAT | los marcos de los menús |
| RPG1 a RPG4 (.DAT) | las partidas guardadas |
| OMAG.OBJ | el menú de la revista |
| SPEM1, SPEM2 (.BAS y .OBJ), MOVING.TAB, MAMI3 (.SPR y .ATR) | los editores de sprites y sus dibujos de muestra |
| DISASM.BAS | el desensamblador |

Detrás del final de muchos ficheros quedan restos de otros, de lo último que hubo en la memoria al escribirlos: 28.474 bytes en total. El resto del disco está sin usar.
