for w in none store; do for h in 10 90; do python3 harness.py D_${w}_hl$h $w -3.0 400 12 700 hl=$h; done; done
for w in none store; do for win in 24 96; do python3 harness.py D_${w}_win$win $w -3.0 400 12 700 window=$win; done; done
