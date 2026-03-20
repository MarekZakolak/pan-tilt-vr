APP_DIR := $(CURDIR)
WS_DIR := $(APP_DIR)/.zephyr
BUILD_DIR := $(APP_DIR)/build
VENV_DIR := $(APP_DIR)/venv

BOARD ?= rpi_pico

WEST := $(VENV_DIR)/bin/west
PIP := $(VENV_DIR)/bin/pip

UF2 := $(BUILD_DIR)/zephyr/zephyr.uf2

.PHONY: deps build flash clean distclean

deps: $(WS_DIR)

$(VENV_DIR):
	python3 -m venv "$(VENV_DIR)"
	"$(PIP)" install -U pip
	"$(PIP)" install -U west

$(WS_DIR): | $(VENV_DIR)
	mkdir -p "$(WS_DIR)"
	@if [ ! -d "$(WS_DIR)/.west" ]; then \
		cd "$(APP_DIR)" && "$(WEST)" init "$(WS_DIR)" --mf west.yml -o=--depth=1; \
	fi
	cd "$(WS_DIR)" && "$(WEST)" update
	cd "$(WS_DIR)" && "$(WEST)" zephyr-export
	cd "$(WS_DIR)" && "$(WEST)" packages pip --install

build: deps
	cd "$(WS_DIR)" && "$(WEST)" build -b "$(BOARD)" -s "$(APP_DIR)" -d "$(BUILD_DIR)"

flash: build
	picotool load -x "$(UF2)"

clean:
	rm -rf "$(BUILD_DIR)"

distclean: clean
	rm -rf "$(WS_DIR)"
	rm -rf "$(VENV_DIR)"
