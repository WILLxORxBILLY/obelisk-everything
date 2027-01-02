#!/usr/bin/env bash
set -euo pipefail

if (( $# < 2 || $# > 3 )); then
    printf 'Usage %s /path/to/lean-toolchain /path/to/built/mathlib4 [seed|sections|quantum|late|anchor]\n' "$0" >&2
    exit 2
fi

toolchain=$(realpath "$1")
mathlib=$(realpath "$2")
goal=${3:-seed}
case "$goal" in
    seed|sections|quantum|late|anchor) ;;
    *) exit 2 ;;
esac

here=$(cd "$(dirname "$0")" && pwd)
repo=$(git -C "$here" rev-parse --show-toplevel)
pin=0b49eb63260b413613f7b46c55c70ae35fd457d9
mathlib_pin=fc4f59e577feb1a4956671bc04ac18aaaf8cd842
toolchain_pin=611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9
lean_version=$("$toolchain/bin/lean" --version)
mathlib_version=$(git -C "$mathlib" rev-parse HEAD)
if [[ "$lean_version" != *"$toolchain_pin"* || "$mathlib_version" != "$mathlib_pin" ]]; then
    printf 'Use Lean 4.36.0 and Mathlib %s.\n' "$mathlib_pin" >&2
    exit 2
fi
printf '%s\nMathlib %s\nHistorical source tree %s\n' "$lean_version" "$mathlib_version" "$pin"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
lean_path=/job:/mathlib/.lake/build/lib/lean
shopt -s nullglob
for package in "$mathlib"/.lake/packages/*/.lake/build/lib/lean; do
    lean_path="$lean_path:/mathlib/${package#"$mathlib/"}"
done

stage() {
    local source=$1 dest=$2 oid
    oid=$(git -C "$repo" rev-parse "$pin:$source")
    mkdir -p "$work/$(dirname "$dest")"
    git --no-lazy-fetch -C "$repo" cat-file blob "$oid" > "$work/$dest"
    test "$(git -C "$repo" hash-object "$work/$dest")" = "$oid"
    printf '%s %s\n' "$oid" "$dest"
}

compile() {
    local source=$1
    shift
    printf 'Compile %s\n' "$source"
    timeout 1200 prlimit --cpu=900 --as=8589934592 --core=0 --fsize=402653184 -- bwrap \
        --clearenv --unshare-all --new-session --die-with-parent \
        --ro-bind /usr/lib /usr/lib --symlink usr/lib /lib --ro-bind /usr/lib64 /lib64 \
        --ro-bind "$toolchain" /tool --ro-bind "$mathlib" /mathlib --setenv LEAN_PATH "$lean_path" \
        --tmpfs /tmp --dev /dev --proc /proc --bind "$work" /job --chdir /job -- \
        /tool/bin/lean -j1 -s65536 --root=/job "$@" -o "/job/${source%.lean}.olean" "/job/$source"
}

core=2-core-and-proofs/20261222-repo-obelisk-v6/core
retention=3-studies/exchange-and-witnesses/SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/internal/first-event/mutual/emergence/relation/retention
stage "$retention/autonomy/reference/simultaneous/anchor-use/AnchorUse.lean" AnchorUse.lean

if [[ "$goal" = sections || "$goal" = quantum || "$goal" = late ]]; then
    stage "$core/Obelisk/Recovery.lean" Obelisk/Recovery.lean
    compile Obelisk/Recovery.lean
    case "$goal" in
        sections|late)
            module=RetentionSections.lean
            section=sections
            ;;
        quantum)
            module=RetentionQuantum.lean
            section=quantum
            ;;
    esac
    bash "$here/extract-sections.sh" "$section" "$work/AnchorUse.lean" > "$work/$module"
    compile "$module" -DwarningAsError=true
    if [[ "$goal" != late ]]; then
        exit
    fi
fi

exchange=3-studies/otherness/Otherness-Discoveries-2006/input/Exchange
for module in Carry One Progression Displacements Generated Prime Gap Free Derive Axiom; do
    stage "$exchange/$module.lean" "$module.lean"
    compile "$module.lean"
done
mkdir -p "$work/Obelisk/Readings"
cp "$here/Seed.lean" "$work/Obelisk/Readings/Seed.lean"
compile Obelisk/Readings/Seed.lean -DwarningAsError=true

{
    printf 'import Obelisk.Readings.Seed\n\nnamespace Return\n'
    sed -n '1268,1273p' "$work/AnchorUse.lean"
    printf 'end Return\n\nnamespace Anchors\nopen Obelisk.One\n'
    sed -n '7115,7129p;7138,7147p' "$work/AnchorUse.lean"
    printf '\n#print axioms Return.seedCases\n#print axioms Anchors.hull\n#print axioms Anchors.still\n#print axioms Anchors.singleton\n'
} > "$work/SeedClients.lean"
compile SeedClients.lean -DwarningAsError=true

if [[ "$goal" = late ]]; then
    bash "$here/extract-sections.sh" late "$work/AnchorUse.lean" > "$work/RetentionLate.lean"
    compile RetentionLate.lean -DwarningAsError=true
fi

if [[ "$goal" = anchor ]]; then
    for module in ObeliskV6/Bridges/PairingGram ObeliskV6/Bridges/PairingLoopSemantics Obelisk/Recovery; do
        stage "$core/$module.lean" "$module.lean"
        compile "$module.lean"
    done
    mkdir -p "$work/ObeliskV6/Analysis/Information" "$work/ObeliskV6/Analysis/Port"
    stage 2-core-and-proofs/20261222-repo-obelisk-palomar/two-port-visibility/Visibility.lean Visibility.lean
    compile Visibility.lean
    printf 'import Visibility\n' > "$work/ObeliskV6/Analysis/Information/TwoPortVisibility.lean"
    printf 'import Axiom\n' > "$work/Obelisk/Readings/PortAxiom.lean"
    printf 'import Derive\n' > "$work/ObeliskV6/Analysis/Port/Derive.lean"
    compile ObeliskV6/Analysis/Information/TwoPortVisibility.lean
    compile Obelisk/Readings/PortAxiom.lean
    compile ObeliskV6/Analysis/Port/Derive.lean
    compile AnchorUse.lean -DwarningAsError=true
fi
