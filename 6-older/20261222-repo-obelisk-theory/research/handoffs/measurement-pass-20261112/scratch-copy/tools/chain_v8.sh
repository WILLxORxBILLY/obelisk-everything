#!/bin/sh
# Made-up records only. Agent-written 2026-11-12. Reader version 8. Results to ../notes/surface_v8_runs.txt
R="python3 surface_test.py run"; O=../raw/surface_v8; ALL=drift,editors,wars,oldrev,hidbots,waves,split,messy
$R A-null-200 none 200 20 5000 base=-3.0 out=$O/A-null-200.json
$R A-null-400 none 400 20 5100 base=-3.0 out=$O/A-null-400.json
for w in store soften watch memory; do $R A-$w-400 $w 400 12 5300 base=-3.0 out=$O/A-$w.json; done
for c in drift editors wars oldrev hidbots waves split messy $ALL; do
  $R B-null-$c none 400 12 6000 base=-3.0 comp=$c out=$O/B-$(echo $c | tr , +).json
done
$R B-null-oldrev-with-fingerprint none 400 12 6000 base=-3.0 comp=oldrev ident=1 out=$O/B-oldrev-ident.json
for w in store soften watch; do $R C-$w-all $w 400 12 6200 base=-3.0 comp=$ALL out=$O/C-$w.json; done
for w in none store soften; do for h in 10 90; do $R D-$w-halflife$h $w 400 12 6400 base=-3.0 hl=$h out=$O/D-$w-hl$h.json; done; done
for w in none store; do for win in 24 96; do $R D-$w-window$win $w 400 12 6400 base=-3.0 window=$win out=$O/D-$w-win$win.json; done; done
echo CHAIN DONE
