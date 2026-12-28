set -eu
source env.sh
s=../participation-trace/onset/scratch
cmp "$s/Reconstruction.lean" Reconstruction.lean
cmp "$s/Feedback.lean" ../participation-trace/feedback/Probe.lean
for mod in Contact Trace After Succession Previous Roles Inheritance Inner Selection Feedback; do
  cp "$s/$mod.lean" "$mod.lean"
  lean -j1 -DwarningAsError=true -o "$mod.olean" "$mod.lean" > "$mod.log" 2>&1 || { head -12 "$mod.log"; exit 1; }
done
lean -j1 -DwarningAsError=true ../participation-trace/selector/Probe.lean > seven.log 2>&1 || { head -14 seven.log; exit 1; }
grep -E "(direction|unique|oneBit|succession|backwards)" seven.log
