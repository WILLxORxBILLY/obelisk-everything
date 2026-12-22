#!/bin/sh
# Made-up records only. Agent-written 2026-11-12. Results to ../notes/surface_v7_runs.txt
R="python3 surface_test.py run"; O=../raw/surface_v7
$R A1-null-200 none 200 40 2000 base=-3.0 out=$O/A1.json
$R A2-null-400 none 400 20 2100 base=-3.0 out=$O/A2.json
$R A3-store-200 store 200 20 2200 base=-3.0 out=$O/A3.json
for w in store soften watch memory; do $R A4-$w-400 $w 400 12 2300 base=-3.0 out=$O/A4-$w.json; done
for c in drift editors wars oldrev hidbots waves split drift,editors,wars,oldrev,hidbots,waves,split; do
  $R B-null-$c none 400 12 3000 base=-3.0 comp=$c out=$O/B-$(echo $c | tr , +).json
done
$R B-null-oldrev-nofingerprint none 400 12 3000 base=-3.0 comp=oldrev ident=0 out=$O/B-oldrev-noident.json
for w in store soften watch; do $R C-$w-all $w 400 12 3200 base=-3.0 comp=drift,editors,wars,oldrev,hidbots,waves,split out=$O/C-$w.json; done
for w in none store soften; do for h in 10 90; do $R D-$w-halflife$h $w 400 12 3400 base=-3.0 hl=$h out=$O/D-$w-hl$h.json; done; done
for w in none store; do for win in 24 96; do $R D-$w-window$win $w 400 12 3400 base=-3.0 window=$win out=$O/D-$w-win$win.json; done; done
echo CHAIN DONE
