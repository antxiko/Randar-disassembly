# Secretos y fallos

Todo lo de esta página está leído en el programa **y provocado en el juego ejecutado**, salvo donde se dice.

## Cinco atajos con ESC

En cada cueva y en el castillo hay un atajo, seguramente para probar el juego mientras se hacía. Si ESC es lo primero que hay en la cola del teclado al entrar, no se aparece en la puerta:

| Sitio | Dónde se aparece | Línea |
|---|---|---|
| Cueva del suroeste | planta 2, al lado del cofre del orbe | CAVE1, 150 |
| Cueva del desierto | al lado del cofre de Jason | CAVE2, 150 |
| Cueva oscura, por el este | delante del paso cerrado | CAVE3, 210 |
| Cueva oscura, por el oeste | junto a la salida del este | CAVE3, 220 |
| Castillo | planta 4, a un paso de la escalera de Nesty Ruba | CASTLE, 150 |

**Solo nos ha funcionado jugando con el mando.** Con los cursores, sus pulsaciones llegan antes a la cola del teclado y el programa solo mira la primera. Hay que pulsar ESC mientras carga.

El de la cueva oscura por el oeste necesita ESC **dos veces**: la primera se la come la línea de arriba, que pregunta por la otra entrada.

Con el del castillo se llega a Nesty Ruba sin encender los pebeteros.

## Sin música, o por el PSG

En el arranque, mientras sale el logotipo:

- **ESC**: el juego se queda sin música (`_MGSND(5)`).
- **P tres veces**: suena por el PSG aunque haya un chip de FM. Con una sola no basta: la primera letra se la lleva la pregunta del ESC, y la segunda, la de la P mayúscula.

## La cueva donde todos los hechizos cuestan 3 MP

En la cueva oscura, la línea que busca lo que cuesta el hechizo lee los precios con un bucle al que **le falta el final** (`NEXT`). Así que se queda siempre con el primero, el de Bozam: 3 MP, o 1 con el orbe.

Bozariam, que cura de 70 a 85 HP, cuesta 16 en el campo y **3** aquí. Geroriam, también.

## El castillo paga diez veces más

En todo el juego, lo que se cobra es el dinero del monstruo por un número entre 1,0 y 1,4. En el castillo falta dividir por diez, y el número va **de 10 a 14**.

El asesino lleva 102 monedas apuntadas y nos ha pagado 1.224. Con tres o cuatro peleas hay para la armadura de dragón.

## Y cuesta más subir de nivel

En el castillo, la cuenta de la experiencia es otra. Con 69 puntos se pasa del nivel 5 en el campo; en el castillo, con esos mismos 69 **no se sube**: hacen falta 95. Para llegar al 30 son 12.081 en vez de 10.283.

La experiencia no se pierde: cuenta en la siguiente pelea que se gane fuera del castillo.

## El espejo que no se acaba

El cofre del castillo debería estar vacío si ya se tiene el espejo. El programa lo mira, pero la orden se quedó a medias (`THEN NEXT ELSE`, y nada detrás), y **da otro espejo cada vez**. Cuando la bolsa está llena, lo pone encima de lo último que se pueda gastar.

El mensaje «¡pero está vacío!» del castillo está escrito en el programa y no hay manera de verlo.

## Los cofres se rellenan

El mapa de cada cueva se vuelve a cargar al entrar. En la cueva oscura, abrir un cofre, salir y volver a entrar da de 100 a 138 monedas otra vez.

## Lo que se quedó sin hacer

Leído en el programa:

- Una **música de subir de nivel**, la 9, comentada en cinco programas.
- Un añadido al daño según el nivel, comentado en el programa del campo (LAND, línea 3150).
- Un hechizo sin nombre, el octavo de la lista de los monstruos del castillo. Tiene su sitio en el programa y nadie lo usa.
- Un vecino dice que sin «los cinco emblemas» no se puede entrar en el castillo. Para entrar no hace falta ninguno: hacen falta para abrir la puerta de dentro, y son el emblema real y las cuatro joyas.
