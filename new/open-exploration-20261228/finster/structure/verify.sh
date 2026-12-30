#!/bin/sh
# Run in finster/structure. B is the documented native evaluator.
set -eu
test -x "${B:?export B as described in the research replay note}"
python3 --version
lean --version
python3 -c 'import sympy, zstandard; print("SymPy",sympy.__version__,"zstandard",zstandard.__version__)'
dir=$(mktemp -d)
for case in 'planes check.py check.log' 'higher check.py check.log' 'transport check.py check.log' 'probes replay.py replay.log' 'probes replay.py check-neighbor.log --neighbor' 'shell check.py check.log' 'bridge check.py check.log' 'atlas build.py build.log'
do
    set -- $case
    echo "$1 / python3 -B $2${4:+ $4}"
    (cd "$1"; python3 -B "$2" ${4:-} > "$dir/out"; cmp "$dir/out" "$3")
    echo 'exit 0 and output matches'
done
(cd transport; sha256sum -c hashes.sha256)
for path in planes/Planes.lean higher/Balanced.lean transport/Transport.lean probes/Switch.lean shell/Angles.lean bridge/Gram.lean
do
    echo "lean -j1 $path"
    (cd "${path%/*}"
     if test "$path" = transport/Transport.lean; then lean --version; fi
     lean -j1 "${path#*/}") > "$dir/lean"
    cmp "$dir/lean" "${path%/*}/lean.log"
    if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$dir/lean" "$path"; then exit 1; fi
    echo "exit 0, $(grep -c 'depends on axioms' "$dir/lean") axiom reports match"
done
echo 'PASS new checks. The previous global proof streams were checked by digest and summary, without repeating the C++ search.'
