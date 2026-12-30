# The sound

The music is played by a machine code driver, BSRAND.OBJ, which adds four commands to BASIC. It looks for an FM chip (MSX-MUSIC or MSX-AUDIO) and, if there is none, it uses the PSG, the sound chip in every MSX.

Everything here is played by the driver itself: on the left, on the PSG; on the right, on MSX-MUSIC. We synthesise the chips from what the driver writes to them, so the FM may not sound identical to the real thing.

## The music

All eight tunes loop forever. Each file holds one full loop.

| | PSG | MSX-MUSIC (FM) |
|---|---|---|
| The title | <audio controls src="audio/musica_1_titulo_psg.mp3"></audio> | <audio controls src="audio/musica_1_titulo_fm.mp3"></audio> |
| The towns | <audio controls src="audio/musica_2_pueblo_psg.mp3"></audio> | <audio controls src="audio/musica_2_pueblo_fm.mp3"></audio> |
| The land | <audio controls src="audio/musica_3_campo_psg.mp3"></audio> | <audio controls src="audio/musica_3_campo_fm.mp3"></audio> |
| The caves | <audio controls src="audio/musica_4_cuevas_psg.mp3"></audio> | <audio controls src="audio/musica_4_cuevas_fm.mp3"></audio> |
| The castle | <audio controls src="audio/musica_5_castillo_psg.mp3"></audio> | <audio controls src="audio/musica_5_castillo_fm.mp3"></audio> |
| The fights | <audio controls src="audio/musica_6_peleas_psg.mp3"></audio> | <audio controls src="audio/musica_6_peleas_fm.mp3"></audio> |
| Nesty Ruba | <audio controls src="audio/musica_8_nesty_ruba_psg.mp3"></audio> | <audio controls src="audio/musica_8_nesty_ruba_fm.mp3"></audio> |
| The ending | <audio controls src="audio/musica_7_final_psg.mp3"></audio> | <audio controls src="audio/musica_7_final_fm.mp3"></audio> |

The fight tune on FM is cut where the PSG one loops: its voices have loops of different lengths.

## The effects

| | PSG | MSX-MUSIC (FM) |
|---|---|---|
| You attack | <audio controls src="audio/ruido_24_ataca_el_heroe_psg.mp3"></audio> | <audio controls src="audio/ruido_24_ataca_el_heroe_fm.mp3"></audio> |
| You hit | <audio controls src="audio/ruido_16_golpe_psg.mp3"></audio> | <audio controls src="audio/ruido_16_golpe_fm.mp3"></audio> |
| The monster attacks | <audio controls src="audio/ruido_25_ataca_el_monstruo_psg.mp3"></audio> | <audio controls src="audio/ruido_25_ataca_el_monstruo_fm.mp3"></audio> |
| It hits you, and the screen shakes | <audio controls src="audio/ruido_23_golpe_al_heroe_psg.mp3"></audio> | <audio controls src="audio/ruido_23_golpe_al_heroe_fm.mp3"></audio> |
| A miss | <audio controls src="audio/ruido_20_fallo_psg.mp3"></audio> | <audio controls src="audio/ruido_20_fallo_fm.mp3"></audio> |
| A spell | <audio controls src="audio/ruido_17_hechizo_psg.mp3"></audio> | <audio controls src="audio/ruido_17_hechizo_fm.mp3"></audio> |
| Running away | <audio controls src="audio/ruido_21_huir_psg.mp3"></audio> | <audio controls src="audio/ruido_21_huir_fm.mp3"></audio> |
| A chest, or a brazier being lit | <audio controls src="audio/ruido_18_cofre_psg.mp3"></audio> | <audio controls src="audio/ruido_18_cofre_fm.mp3"></audio> |
| A door or a passage opening or closing | <audio controls src="audio/ruido_19_puerta_psg.mp3"></audio> | <audio controls src="audio/ruido_19_puerta_fm.mp3"></audio> |
| Falling down a pit | <audio controls src="audio/ruido_22_caida_psg.mp3"></audio> | <audio controls src="audio/ruido_22_caida_fm.mp3"></audio> |

## What is missing

The driver has room for 26 sounds. Numbers 9 to 15 have nothing of their own: all seven point at the same effect, the blow. In five programs the command to play number 9 when you go up a level was left as a comment: **there was going to be a tune for that** and it was never made.
