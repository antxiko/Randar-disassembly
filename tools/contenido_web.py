#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Randar no Bouken'
EDITOR = 'KEMSX'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/Randar-disassembly'
SHA1 = 'f01ea5b68a82ec06435520055c2f57562b66f053'
TAM = 29020
CODIGO = 8505
DATOS = 20515
RUTINAS = 598
INSTRUCCIONES = 4498
COMENTARIOS = 1893


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Randar no Bouken</em> es un juego de KEMSX de 1989 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Randar no Bouken</em> is a 1989 KEMSX game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Randar no Bouken - desensamblado comentado',
        'claim': 'Un juego de rol con una bola azul con espada y escudo. Aqu&iacute; est&aacute;n <b>los cinco mapas '
                 'enteros</b>, <b>los cuarenta monstruos con sus n&uacute;meros</b>, todos los textos traducidos y <b>la '
                 'gu&iacute;a para acabarlo</b>, sacada del propio programa. Y lo que no se ve jugando: <b>una cueva donde todos '
                 'los hechizos cuestan 3 MP</b>, <b>un castillo que paga diez veces de m&aacute;s</b> y <b>cinco atajos con la '
                 'tecla ESC</b>.',
        'ficha': ['<b>KEMSX</b>', '<b>1989</b>', '<b>disquete</b>, en BASIC', '<b>MSX2</b>', 'Volcado <b>f01ea5b6...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer el disquete</b> o de '
                 '<b>ejecutarlo</b> en un emulador nuestro. Donde hemos tocado algo para ense&ntilde;arlo, est&aacute; dicho.'},
 'en': {'titulo': 'Randar no Bouken - commented disassembly',
        'claim': 'A role-playing game starring a blue ball with a sword and a shield. Here are <b>the five maps, whole</b>, '
                 '<b>all forty monsters with their numbers</b>, every text translated and <b>a walkthrough</b> taken from the '
                 'program itself. And what you do not see by playing: <b>a cave where every spell costs 3 MP</b>, <b>a castle '
                 'that pays ten times too much</b> and <b>five shortcuts on the ESC key</b>.',
        'ficha': ['<b>KEMSX</b>', '<b>1989</b>', '<b>disk</b>, in BASIC', '<b>MSX2</b>', 'Dump <b>f01ea5b6...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the disk</b> '
                 'or <b>running it</b> on an emulator of ours. Where we changed something to show it, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is, the controls, the towns and how to save',
   'qu&eacute; es, los mandos, los pueblos y c&oacute;mo se guarda'),
  ('THE-WALKTHROUGH.html',
   'LA-GUIA.html',
   'The walkthrough',
   'La gu&iacute;a',
   'from the first town to the ending, step by step',
   'del primer pueblo al final, paso a paso'),
  ('THE-MAPS.html',
   'LOS-MAPAS.html',
   'The maps',
   'Los mapas',
   'the land, the three caves and the castle, whole',
   'el campo, las tres cuevas y el castillo, enteros'),
  ('THE-MONSTERS.html',
   'LOS-MONSTRUOS.html',
   'The monsters',
   'Los monstruos',
   'all forty, with what they take and what they give',
   'los cuarenta, con lo que aguantan y lo que dan'),
  ('ITEMS-AND-SPELLS.html',
   'OBJETOS-Y-HECHIZOS.html',
   'Items and spells',
   'Objetos y hechizos',
   'the shops, the bag, the eight spells, the levels and the sums of a fight',
   'las tiendas, la bolsa, los ocho hechizos, los niveles y las cuentas de una pelea'),
  ('THE-SCENES.html',
   'LAS-ESCENAS.html',
   'The scenes',
   'Las escenas',
   'the game running, scene by scene, up to the credits',
   'el juego en marcha, escena a escena, hasta los cr&eacute;ditos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'eight tunes and ten effects, on both chips',
   'ocho m&uacute;sicas y diez ruidos, por los dos chips'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'all 292, in Japanese and translated',
   'los 292, en japon&eacute;s y traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the shortcuts, the cheap spells and the generous castle',
   'los atajos, los hechizos baratos y el castillo generoso')],
 [('THE-DISK.html',
   'EL-DISQUETE.html',
   'The disk',
   'El disquete',
   'who made it, the magazine it came with, its three gifts and the translation',
   'qui&eacute;n lo hizo, la revista en la que sali&oacute;, sus tres regalos y la traducci&oacute;n'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the disk, how eleven programs pass the game along, and the figures',
   'rehacer el disquete, c&oacute;mo se pasan la partida once programas, y las cifras')]]

VIEJAS = {}

LOGOTIPO = 'logotipo.png'
