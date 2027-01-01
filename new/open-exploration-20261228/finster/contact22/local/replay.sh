#!/bin/sh
set -eu
src=$(realpath "${1:?path to pinned fourteen directory}")
dest=$(pwd)
(cd "$src";sha256sum -c "$dest/kernels.sha256")
python3 -B -c 'from flint import __version__;assert __debug__;print("python-flint",__version__)'
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
g++ -std=c++17 -O3 -fno-fast-math -frounding-math -ffp-contract=off -fno-math-errno faces.cpp -o "$work/faces"
for name in 23_200 3_20;do
  fn=$src/kernel_$name.json
  echo "$name"
  out=$work/$name
  mkdir "$out"
  for chk in contact slope strip;do python3 -B "$chk.py" "$fn" "$out"; done
  for tag in same opp other;do
    echo "$tag"
    "$work/faces" "$out/$tag.w" <"$out/$tag.dat" >"$out/$tag.log"
    cat "$out/$tag.log"
  done
done
python3 -B independent.py "$work"
