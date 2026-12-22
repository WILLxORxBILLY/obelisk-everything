set -eu
source env.sh
lean -j1 -DwarningAsError=true Probe.lean >proof.log 2>&1 || { head -65 proof.log; exit 1; }
tail -12 proof.log
