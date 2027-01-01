#!/bin/sh
set -eu
lean -j1 -DwarningAsError=true proof/Stock.lean >proof/Stock.log
grep -q 'Stock.odd_impossible' proof/Stock.log
if grep -nE 'sorryAx|\bsorry\b|\badmit\b|^axiom |^opaque |native_decide' proof/*;then exit 1;fi
echo 'Positive stock integer obstruction checked'
python3 stock.py "$1"
