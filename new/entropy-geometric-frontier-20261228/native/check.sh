#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to a built Mathlib v4.36.0 checkout}"
pin=$(git rev-parse HEAD)
printf 'Mathlib %s\n' "$pin"
test "$pin" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
lean --version
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
build=$(mktemp -d "${WORKDIR:?Set WORKDIR to an existing absolute scratch directory}/reach.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
for source in Reach Separation; do
  cp "$here/$source.lean" .
  sha256sum "$source.lean"
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $source.olean $source.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$source.olean" "$source.lean"
  echo 'exit 0'
done
