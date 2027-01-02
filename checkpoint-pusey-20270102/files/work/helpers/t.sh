FW=$1; report() { if [ "$2" = 0 ]; then echo "PASS  $1"; else echo "FAIL  $1 ($3)"; fi; }
for f in TieScan OrderScan; do
  out=$(python3 -I "$FW/$f.py" 2>&1); rc=$?; msg=$(echo "$out" | tail -1)
  if [ $rc = 0 ] && [ "$out" != "$(cat "$FW/$f.log")" ]; then rc=1; msg="output differs from the saved log"; fi
  report "checks/$f.py" $rc "$msg"
done
