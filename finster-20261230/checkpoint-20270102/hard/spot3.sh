# usage: spot.sh "<7 centres>" ; which half widths are accepted, at depth 26 with a large search limit, and why not
for h in .016 .008 .004 .002 .001; do echo "h $h: $(echo "$1 $h" | DEP=26 WHY=1 timeout 25 ./dbg3 k.txt N 2>&1 | tail -n 2 | tr '\n' ' ' | cut -c1-230)"; done
