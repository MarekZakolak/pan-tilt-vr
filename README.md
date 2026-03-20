# PanTilt

Ten projekt jest samodzielnym mini-workspace Zephyra dla `rpi_pico`.

## Wymagania

- `python3`
- `python3-venv`
- `make`
- `picotool`

## Pierwsze uruchomienie

```bash
make deps
```

To utworzy lokalne środowisko `venv/`, workspace `.zephyr/` i pobierze wymagane moduły Zephyra.

## Build

```bash
make build
```

Gotowy plik do wgrania:

```text
build/zephyr/zephyr.uf2
```

## Flash na Raspberry Pi Pico

1. Przytrzymaj `BOOTSEL`.
2. Podłącz Pico po USB.
3. Pojawi się dysk `RPI-RP2`.
4. Skopiuj `build/zephyr/zephyr.uf2` na ten dysk.

Alternatywnie, jeśli `picotool` widzi płytkę:

```bash
make flash
```
