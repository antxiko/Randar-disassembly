# Randar no Bouken (KEMSX, 1989) para MSX2 - desensamblado
#
# Un disco de 720 KB con ficheros de MSX-DOS. El juego son once programas en BASIC (RANDAR.BAS a END.BAS), un motor de musica en codigo maquina
# (BSRAND.OBJ), un logotipo (SIN.BIN y SIN.DAT), cinco mapas (*.BIN) y los dibujos (*.DAT). Ademas trae tres regalos: dos editores de sprites y
# un desensamblador, en BASIC, los dos primeros con su codigo (SPEM1.OBJ y SPEM2.OBJ).
#
# El orden: sacar los trozos del disco -> trazar el codigo maquina -> generar los listados -> ensamblarlos, volver a montar el disco y comprobar
# que sale byte a byte -> lo que el reensamblado NO cubre.
# El disco no se distribuye: hace falta en la raiz como randar.dsk, y `make comprueba` verifica su sha256.

SHA     = c2fb5fe3f57c8a1930cd7907618e13715452cf59925d4a8a66b59441c81a1e08
SRC     = src
WORK    = work
W       = $(WORK)
PARTES  = $(W)/partes
MONTA   = $(W)/monta
MODULOS = arranque intro intro_datos instala musica mapa_campo mapa_cueva1 mapa_cueva2 mapa_cueva3 mapa_castillo editor1 editor2
CODIGO  = arranque intro instala musica editor1 editor2
BASICO  = autoexec randar title mati1 mati2 mati3 land cave1 cave2 cave3 castle end spem1 spem2 disasm
export W WORK

all: listado verify sanity

randar.dsk:
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es el disco de Randar no Bouken (1989) para MSX2, de 737280 bytes."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: randar.dsk
	@echo "$(SHA)  randar.dsk" | sha256sum -c -

partes: comprueba
	@python3 tools/monta.py extrae

trace: partes
	@for m in $(MODULOS); do \
	  python3 tools/z80trace.py $(PARTES)/$$m.bin `python3 tools/monta.py org $$m` $(SRC)/$$m.entries $(W)/$$m $(SRC)/$$m.nocode > $(W)/$$m.traza.txt || exit 1; \
	done
	@echo "trazados: $(MODULOS)"

listado: trace
	@for m in $(MODULOS); do \
	  python3 tools/mkasm.py $(PARTES)/$$m.bin `python3 tools/monta.py org $$m` $(W)/$$m.trace.json $(SRC)/$$m.notes tools/msx.sym $(SRC)/$$m.asm \
	        "`python3 tools/monta.py titulo $$m`" || exit 1; \
	done
	python3 tools/programa.py genera

# La prueba que decide si el desensamblado es fiable: cada listado da sus bytes, y con ellos sale el disco entero.
verify: partes
	@mkdir -p $(MONTA)
	@set -e; for m in $(MODULOS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(PARTES)/$$m.bin $$m; done
	@set -e; for n in $(BASICO); do sh tools/verify_build.sh $(SRC)/$${n}_bas.asm $(PARTES)/$${n}_bas.bin $$n.bas; done
	@echo "== el disco, montado con lo reensamblado =="
	@python3 tools/monta.py monta $(MONTA)

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que quede algo sin explicar.
sanity: trace
	@set -e; for m in $(MODULOS); do \
	  python3 tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode > $(W)/sanity.txt || { cat $(W)/sanity.txt; exit 1; }; \
	  python3 tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode > $(W)/sanity.txt || { cat $(W)/sanity.txt; exit 1; }; \
	  python3 tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm > $(W)/sanity.txt || { cat $(W)/sanity.txt; exit 1; }; \
	done
	@echo "OK: ningun dato sale como codigo, ninguna entrada cae en datos y ninguna nota esta fuera de sitio"
	@python3 tools/presupuesto.py
	@python3 tools/programa.py comprueba
	@python3 tools/textos.py comprueba

densidad:
	@for m in $(CODIGO); do echo "-- $$m"; python3 tools/densidad.py $(SRC)/$$m.asm; done

PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
test:
	@python3 -m unittest tests.test_listado tests.test_web
	@$(PYIMG) -m unittest tests.test_juego

.PHONY: all comprueba partes trace listado verify sanity densidad test

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar el disco: PIL, numpy y lameenc (el python de Programs), gcc y las ROM de un MSX2 japones (variable MSX2_ROMS)
# ---------------------------------------------------------------------------
imagenes:
	$(PYIMG) tools/imagenes.py $(W)/web/img

gif:
	$(PYIMG) tools/escenas.py $(W)/web/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(W)/web/audio

.PHONY: imagenes gif sonidos

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	$(JEKYLL) build -s docs -d $(W)/_site
	python3 tools/check_enlaces.py $(W)/_site

.PHONY: web
