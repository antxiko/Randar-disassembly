# El sonido

La música la toca un motor en código máquina, BSRAND.OBJ, que añade cuatro órdenes al BASIC. Busca un chip de FM (MSX-MUSIC o MSX-AUDIO) y, si no lo hay, se queda con el PSG, el chip de sonido que lleva cualquier MSX.

Aquí está todo tocado por el propio motor: a la izquierda, por el PSG; a la derecha, por el MSX-MUSIC. Los chips los sintetizamos nosotros a partir de lo que el motor les escribe, así que el FM puede no sonar idéntico al de verdad.

## Las músicas

Las ocho dan vueltas sin fin. Cada fichero lleva una vuelta entera.

| | PSG | MSX-MUSIC (FM) |
|---|---|---|
| El título | <audio controls src="../audio/musica_1_titulo_psg.mp3"></audio> | <audio controls src="../audio/musica_1_titulo_fm.mp3"></audio> |
| Los pueblos | <audio controls src="../audio/musica_2_pueblo_psg.mp3"></audio> | <audio controls src="../audio/musica_2_pueblo_fm.mp3"></audio> |
| El campo | <audio controls src="../audio/musica_3_campo_psg.mp3"></audio> | <audio controls src="../audio/musica_3_campo_fm.mp3"></audio> |
| Las cuevas | <audio controls src="../audio/musica_4_cuevas_psg.mp3"></audio> | <audio controls src="../audio/musica_4_cuevas_fm.mp3"></audio> |
| El castillo | <audio controls src="../audio/musica_5_castillo_psg.mp3"></audio> | <audio controls src="../audio/musica_5_castillo_fm.mp3"></audio> |
| Las peleas | <audio controls src="../audio/musica_6_peleas_psg.mp3"></audio> | <audio controls src="../audio/musica_6_peleas_fm.mp3"></audio> |
| Nesty Ruba | <audio controls src="../audio/musica_8_nesty_ruba_psg.mp3"></audio> | <audio controls src="../audio/musica_8_nesty_ruba_fm.mp3"></audio> |
| El final | <audio controls src="../audio/musica_7_final_psg.mp3"></audio> | <audio controls src="../audio/musica_7_final_fm.mp3"></audio> |

La de las peleas por FM está cortada donde vuelve la del PSG: sus voces dan vueltas de distinto largo.

## Los ruidos

| | PSG | MSX-MUSIC (FM) |
|---|---|---|
| Atacas | <audio controls src="../audio/ruido_24_ataca_el_heroe_psg.mp3"></audio> | <audio controls src="../audio/ruido_24_ataca_el_heroe_fm.mp3"></audio> |
| Le das | <audio controls src="../audio/ruido_16_golpe_psg.mp3"></audio> | <audio controls src="../audio/ruido_16_golpe_fm.mp3"></audio> |
| Ataca el monstruo | <audio controls src="../audio/ruido_25_ataca_el_monstruo_psg.mp3"></audio> | <audio controls src="../audio/ruido_25_ataca_el_monstruo_fm.mp3"></audio> |
| Te da, y la pantalla tiembla | <audio controls src="../audio/ruido_23_golpe_al_heroe_psg.mp3"></audio> | <audio controls src="../audio/ruido_23_golpe_al_heroe_fm.mp3"></audio> |
| Un fallo | <audio controls src="../audio/ruido_20_fallo_psg.mp3"></audio> | <audio controls src="../audio/ruido_20_fallo_fm.mp3"></audio> |
| Un hechizo | <audio controls src="../audio/ruido_17_hechizo_psg.mp3"></audio> | <audio controls src="../audio/ruido_17_hechizo_fm.mp3"></audio> |
| Huir | <audio controls src="../audio/ruido_21_huir_psg.mp3"></audio> | <audio controls src="../audio/ruido_21_huir_fm.mp3"></audio> |
| Un cofre, o un pebetero que se enciende | <audio controls src="../audio/ruido_18_cofre_psg.mp3"></audio> | <audio controls src="../audio/ruido_18_cofre_fm.mp3"></audio> |
| Una puerta o un paso que se abre o se cierra | <audio controls src="../audio/ruido_19_puerta_psg.mp3"></audio> | <audio controls src="../audio/ruido_19_puerta_fm.mp3"></audio> |
| Caerse por un agujero | <audio controls src="../audio/ruido_22_caida_psg.mp3"></audio> | <audio controls src="../audio/ruido_22_caida_fm.mp3"></audio> |

## Lo que falta

El motor tiene sitio para 26 sonidos. Del 9 al 15 no hay nada propio: los siete apuntan al mismo ruido, el del golpe. En cinco programas quedó, como comentario, la orden de tocar el 9 al subir de nivel: **iba a haber una música para eso** y no se hizo.
