#!/bin/sh
set -eu
python design.py
g++ -std=c++17 -O3 route.cpp -o ./router
./router <grid.txt >tracks.txt
python board.py
python schematic.py
kicad-cli sch erc --exit-code-violations -o erc.log VI.kicad_sch
kicad-cli pcb drc --all-track-errors --schematic-parity --exit-code-violations -o drc.log VI.kicad_pcb
kicad-cli sch export netlist --format kicadxml -o net.xml VI.kicad_sch
kicad-cli sch export pdf -o Schematic.pdf VI.kicad_sch
mkdir -p fab
kicad-cli pcb export gerbers -l F.Cu,B.Cu,F.Mask,B.Mask,F.Silkscreen,Edge.Cuts -o fab/ VI.kicad_pcb
kicad-cli pcb export drill --excellon-separate-th -o fab/ VI.kicad_pcb
kicad-cli pcb render --width 1176 --height 892 --quality basic --background opaque --zoom 1.13 -o board.png VI.kicad_pcb
python - <<'PY'
import zipfile,pathlib
with zipfile.ZipFile("VI-fab.zip","w") as z:
    for p in sorted(pathlib.Path("fab").iterdir()):
        z.writestr(zipfile.ZipInfo(p.name),p.read_bytes(),compress_type=8)
PY
