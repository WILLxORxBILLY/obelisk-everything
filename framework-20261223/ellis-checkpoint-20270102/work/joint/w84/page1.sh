#!/bin/bash
# brings the files of run 84 into the report folder, builds the page and plate, and looks at them
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/reader" || exit 1
mkdir -p "$S/joint/w84/shots"
sed 's/NaN/-/g' ../w84/gap.log > gap.log
cp ../w84/where.log where.log
cp ../w84/Reader.lean ../w84/reader_obl.awk ../w84/G11.obl .
cp ../w84/reader.lean count.lean
NODE_PATH="$(npm root -g)"
export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w84/shots"
sed 's/PLATE-14-past/PLATE-15-reader/; s/height:514/height:425/' ../w83/plates.mjs > ../w84/plates.mjs
node ../w84/plates.mjs "$PWD" "$S/joint/w84/shots"
ls "$S/joint/w84/shots"
