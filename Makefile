PROJECT := mygame
BUILD   := build
SRC     := src/main.c

PRG     := $(BUILD)/$(PROJECT).prg
D64     := $(BUILD)/$(PROJECT).d64
MAP     := $(BUILD)/$(PROJECT).map
DBG     := $(BUILD)/$(PROJECT).dbg
TAB     := $(BUILD)/$(PROJECT).tab

# VICE emulator (brew installs x64sc)
VICE    := x64sc

all: $(PRG)

$(BUILD):
	mkdir -p $(BUILD)

# Build a PRG with map+debug output (useful for debugging and symbol lookup)
$(PRG): $(SRC) | $(BUILD)
	cl65 -t c64 -O -g \
	  -Wl "--mapfile,$(MAP)" \
	  -Wl "--dbgfile,$(DBG)" \
	  -o $(PRG) $(SRC)

disk: $(D64)

# Build a D64 and write the PRG onto it
$(D64): $(PRG) | $(BUILD)
	# c1541 is VICE’s disk image tool.  [oai_citation:4‡VICE](https://vice-emu.sourceforge.io/vice_14.html?utm_source=chatgpt.com)
	c1541 -format "$(PROJECT),00" d64 $(D64) \
	  -write $(PRG) $(PROJECT)

run: $(PRG)
	# VICE supports autostarting by specifying a file or using -autostart.  [oai_citation:5‡VICE](https://vice-emu.sourceforge.io/vice_2.html)
	$(VICE) -autostart $(PRG)

run-disk: $(D64)
	$(VICE) -autostart $(D64)

clean:
	rm -rf $(BUILD)