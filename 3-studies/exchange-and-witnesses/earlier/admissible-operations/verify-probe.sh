#!/bin/bash
set -eu
here=$(cd "$(dirname "$0")" && pwd)
cd "${V6:-$HOME/Developer/obelisk-v6}"
lean --version
lean -DwarningAsError=true "$here/Probe.lean"
lean -DwarningAsError=true "$here/Collision.lean"
lean -DwarningAsError=true "$here/Absorption.lean"
lean -DwarningAsError=true "$here/Shared.lean"
