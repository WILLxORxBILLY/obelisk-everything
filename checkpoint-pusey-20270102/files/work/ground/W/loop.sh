for f in PortScan TwoPlaneScan; do
  out=$(python3 -I "$FW/checks/$f.py" 2>&1); rc=$?; msg=$(echo "$out" | tail -1)
  # some scans print numbers that the chain uses, so the output must also match the saved log
  if [ $rc = 0 ] && [ "$out" != "$(cat "$FW/checks/$f.log")" ]; then rc=1; msg="output differs from the saved log"; fi
  report "checks/$f.py" $rc "$msg"
done
