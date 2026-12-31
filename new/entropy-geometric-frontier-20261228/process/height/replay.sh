#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(cd "${WORKDIR:-${TMPDIR:-/tmp}}" && pwd)
export ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0
build=$(mktemp -d "$work/height.XXXXXXXX")
trap 'rm -rf -- "$build"' EXIT
cd "$build"
cp "$here/Height.lean" .
lean --version
sha256sum Height.lean
echo 'lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Height.olean Height.lean'
lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Height.olean Height.lean >Height.log || { cat Height.log; exit 1; }
cat Height.log
if grep -q 'sorryAx' Height.log; then echo 'Unexpected admitted theorem'; exit 1; fi
echo 'exit 0'
