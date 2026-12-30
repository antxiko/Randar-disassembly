# Randar no Bouken - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Randar no Bouken** (KEMSX, 1989) para MSX, un disquete con 3.820 líneas de BASIC y 29.020 bytes de código máquina, música y mapas.

- **100 %** del binario explicado: 8.505 bytes de código y 20.515 de datos con nombre; ni un byte sin asignar.
- **42,1 %** de las instrucciones comentadas, 598 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las **3.820 líneas de BASIC** de los quince programas del disquete, explicadas por trozos en `src/`.
- La guía para acabarlo, sacada del programa: [LA GUÍA](docs/es/LA-GUIA.md). Los cinco mapas enteros: [LOS MAPAS](docs/es/LOS-MAPAS.md).
- Los cuarenta monstruos con sus números: [LOS MONSTRUOS](docs/es/LOS-MONSTRUOS.md). Los 292 textos, en japonés y traducidos: [LOS TEXTOS](docs/es/LOS-TEXTOS.md).
- Una cueva donde todos los hechizos cuestan lo mismo, un castillo que paga diez veces de más y cinco atajos escondidos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer el disquete o de ejecutarlo en un MSX2 emulado por nosotros.

La web: <https://antxiko.github.io/Randar-disassembly/es/>
(en inglés: <https://antxiko.github.io/Randar-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `randar.dsk` (sha1 `f01ea5b6...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
