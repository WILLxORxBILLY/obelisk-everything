#!/bin/sh
set -eu
python logic.py
g++ -std=c++17 -O3 route.cpp -o ./router
for UNIT in Cell Mesh; do
export UNIT
mkdir -p "$UNIT"
cd "$UNIT"
python ../design.py
../router <grid.txt >tracks.txt
python ../board.py
python ../schematic.py
kicad-cli sch erc --exit-code-violations -o erc.log VIII.kicad_sch
kicad-cli pcb drc --all-track-errors --schematic-parity --exit-code-violations -o drc.log VIII.kicad_pcb
kicad-cli sch export netlist --format kicadxml -o net.xml VIII.kicad_sch
kicad-cli sch export pdf -o Schematic.pdf VIII.kicad_sch
mkdir -p fab
kicad-cli pcb export gerbers -l F.Cu,B.Cu,F.Mask,B.Mask,F.Silkscreen,Edge.Cuts -o fab/ VIII.kicad_pcb
kicad-cli pcb export drill --excellon-separate-th -o fab/ VIII.kicad_pcb
kicad-cli pcb render --width 1480 --height 1480 --quality basic --background opaque --zoom 1.13 -o board.png VIII.kicad_pcb
python - <<'PY'
import zipfile,pathlib
with zipfile.ZipFile("VIII-fab.zip","w") as z:
    for p in sorted(pathlib.Path("fab").iterdir()):
        z.writestr(zipfile.ZipInfo(p.name),p.read_bytes(),compress_type=8)
PY
cd ..
done
