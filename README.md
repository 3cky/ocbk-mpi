# ocbk-mpi

**English** | [Русский](README_ru.md)

OneChipBook cartridge slot adapter for connecting Elektronika BK-0010 / BK-0011M
MPI (МПИ) expansion hardware, designed for use with the
[ocbk](https://github.com/3cky/ocbk) firmware.

![OCBK MPI Adapter](img/ocbk_mpi.jpg)

## Overview

The board adapts the OneChipBook's 2×25 MSX cartridge slot edge connector (`P1`)
to the Soviet 64-pin **SNP58-64 (СНП58-64)** BK expansion connector (`X1`).

- **Revision:** 1.1 (KiCad 10)
- **PCB:** 2-layer FR4, 1.6 mm thickness, 98.1 × 34.7 mm

## Bill of Materials

| Designator | Qty | Value / Part | Package / Footprint |
|---|---|---|---|
| `X1` | 1 | SNP58-64 (СНП58-64В-23-2-В) | 64-pin right-angle THT (`lib:SNP58_64`) |
| `Q1`–`Q4` | 4 | BSS138 | SOT-23 |
| `R1`–`R5` | 5 | 1 kΩ | 0805 |
| `C1` | 1 | 100 µF 10 V | SMD electrolytic 6.3 × 5.8 mm |
| `C2` | 1 | 100 nF | 0805 |

## Repository layout

- `ocbk_mpi.kicad_pro`, `ocbk_mpi.kicad_sch`, `ocbk_mpi.kicad_pcb` — KiCad project, schematic, and PCB layout
- `lib/` — custom libraries (SNP58-64 symbol, footprint, and 3D STEP model; MSX cartridge edge footprint)
- `gerber/` — manufacturing Gerber, Excellon drill, and `.gbrjob` files
- `enclosure/scad/` — OpenSCAD sources for the top and bottom shell halves
- `enclosure/stl/` — printable STL models for the enclosure
- `img/` — board render

## License

MIT - see [LICENSE](LICENSE).
