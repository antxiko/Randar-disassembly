# El disquete

## Quién lo hizo

Lo dice el propio juego, en el arranque, en el título y en los créditos:

| | |
|---|---|
| Diseño y guion | KEMSX |
| Programa | K. Hira |
| Dibujo de los monstruos | D. Wakamiya |
| Música | Y. Simogouchi |
| Agradecimientos | H. Kunikubo, I. Furumitu, H. Komatu |
| Presentado por | KEMSX, 1989 |

**El nombre de Compile no aparece en ningún sitio del disquete.** Quiénes son estas personas no lo sabemos.

## La revista

El juego suele ir catalogado como de Compile, y la razón es que salió con una revista suya en disquete. El volcado del **segundo disco de *Disc Station Special* número 1** lleva exactamente el mismo juego: los once programas, el motor, los mapas y los dibujos son iguales byte a byte.

Solo cambian dos cosas: las partidas guardadas y el fichero de arranque, **AUTOEXEC.BAS**. El de la revista enseña este menú, que en nuestro volcado sigue en el disco (es OMAG.OBJ) pero ya no lo carga nadie:

![el menú de la revista](../imagenes/menu_revista.png)

*«Randar no Bouken» y, como «regalo», dos editores de sprites y un desensamblador.*

En nuestro volcado, el AUTOEXEC.BAS es una sola línea que arranca el juego directamente.

La fecha: la pantalla del título dice 1989, y casi todos los programas del juego están guardados el **25 de febrero de 1989**. Algunos ficheros llevan fechas imposibles, como 1999 o 2004: son las mismas en los dos volcados, así que ya venían en el disco de la revista.

## Los tres regalos

Funcionan. Los hemos arrancado en el emulador cambiando el nombre del programa en AUTOEXEC.BAS.

**SPEM1.BAS**, un editor de sprites para el primer MSX, y **SPEM2.BAS**, el mismo para MSX2, con un color por línea y paleta:

![el editor](../imagenes/regalo_spem1.png) ![el de MSX2](../imagenes/regalo_spem2.png)

*Con MAMI3, los dibujos de muestra que trae el disco.*

Los dos llevan su código máquina en un fichero aparte, y los dos ficheros solo se diferencian en 23 bytes.

**DISASM.BAS**, un «desensamblador sencillo, versión 2.0», fechado el 15 de febrero de 1988 y firmado por **M. Miyamoto**. Saca el listado de cualquier parte de la memoria, también de otra ranura:

![el desensamblador](../imagenes/regalo_disasm.png)

## La traducción al inglés

Hay un disquete traducido por **Sargon** en 2003, que lo firma en el arranque y en los créditos. Cambia los textos de los once programas, añade un rótulo en inglés al título, rehace los marcos de los menús (COM.DAT) y parte en dos los mensajes que no cabían. Los mapas, los dibujos y la música son los mismos.

**Los fallos siguen ahí**: el `NEXT` que falta, el dinero del castillo y el cofre del espejo están igual que en el original.

La traducción de esta web es nuestra, hecha del japonés.
