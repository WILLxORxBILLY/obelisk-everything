#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
v6="$here/../../../2-core-and-proofs/20261222-repo-obelisk-v6"
cd "${MATHLIB:?Set MATHLIB to a prepared mathlib v4.36.0 checkout}"
pin=$(git rev-parse HEAD)
printf 'Mathlib %s\n' "$pin"
test "$pin" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
lean --version
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
build=$(mktemp -d "${WORKDIR:?Set WORKDIR to an existing absolute scratch directory}/entropy.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
strict=true
compile() {
  local src="$1" name="$2"
  mkdir -p "$(dirname "$name")"
  cp "$src" "$name"
  sha256sum "$name"
  printf 'lean -DwarningAsError=%s -DautoImplicit=false -DrelaxedAutoImplicit=false -o %s %s\n' "$strict" "${name%.lean}.olean" "$name"
  lean -DwarningAsError="$strict" -DautoImplicit=false -DrelaxedAutoImplicit=false -o "${name%.lean}.olean" "$name"
  echo 'exit 0'
}
case "${1:-new}" in
  new)
    compile "$v6/core/Obelisk/Recovery.lean" Obelisk/Recovery.lean
    compile "$here/Sharp.lean" Sharp.lean
    compile "$here/Refinement.lean" Refinement.lean
    compile "$here/Lower.lean" Lower.lean
    compile "$here/Counts.lean" Counts.lean
    compile "$here/../native/Reach.lean" Reach.lean
    compile "$v6/core/Obelisk/Primitives.lean" Obelisk/Primitives.lean
    strict=false
    compile "$v6/ObeliskV6/Analysis/Information/FormEntropy.lean" ObeliskV6/Analysis/Information/FormEntropy.lean
    strict=true
    compile "$here/Atlas.lean" Atlas.lean
    ;;
  archive)
    strict=false
    while read -r src; do
      compile "$v6/$src" "${src#core/}"
    done < "$here/archive.modules"
    compile "$here/ArchiveAudit.lean" ArchiveAudit.lean
    ;;
  *) echo 'Usage: check.sh [new|archive]' >&2; exit 2 ;;
esac
