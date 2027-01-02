for f in Ports LeftOverPlane; do
  out=$(cd "$FW/checks" && timeout 1200 lean "$f.lean" 2>&1); rc=$?
  echo "$out" | grep -q "error" && rc=1
  report "checks/$f.lean" $rc "see output"
done
