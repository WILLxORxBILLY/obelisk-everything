set -eu
lean --version
lean -DwarningAsError=true Boundary.lean
