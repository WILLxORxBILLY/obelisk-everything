# Replaying the return tests

Use [the study environment](../Verification.md#reproduce) including the Mathlib checkout, toolchain and temporary work directory. Prepare the v8 stand-in evaluator with the parent study's `native/replay.py` as recorded there. Keep that build under `$WORKDIR/verified`. Use Bash in the directory containing this file. The exact logs record Python 3.12.14 and Lean 4.36.0. The successful runs end with status zero. The scripts for the four native tables expect the missing import in the raw certificate path and test the single-import edit independently.

```bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
(cd tree && bash replay.sh | diff -u lean.log -)
(cd rank && bash replay.sh | diff -u lean.log -)
(cd tree && python3 -I verify.py | diff -u verify.log -)
(cd rank && python3 -I check.py | diff -u check.log -)
(cd native && python3 -I check.py "$WORKDIR/verified" | diff -u check.log -)
(cd native && python3 -I lift.py | diff -u lift.log -)
python3 -I certificate.py "$WORKDIR/verified" | diff -u certificate.log -
copy=$(mktemp -d "$WORKDIR/word.XXXXXXXX")
cp -r optimal "$copy/"
(cd "$copy/optimal" && python3 -I build.py | diff -u build.log -)
diff -u optimal/commands.txt "$copy/optimal/commands.txt"
(cd optimal && python3 -I check.py | diff -u check.log -)
(cd optimal && python3 -I control.py | diff -u control.log -)
for program in challenge rigidity terminal; do
  python3 -I "$program.py" | diff -u "$program.log" -
done
```

The [large replay](challenge.py) implements the 312-coordinate comparison, inverse word map, commuting and redistributed controls and entry windows. The independent [list audit](optimal/check.py) reads the command list alone. The [terminal check](terminal.py) constructs words by actual actor offsets and tracks the preimage of each fibre and the rank translation. The [timing and carry check](rigidity.py) includes adaptive timed decoding. The small native tables cover [four records](native/Sweep.obl), [the carry](Carry.obl), [the one-bit reversal](Half.obl) and [recoverability](Probe.obl). Rebuilding the reading copy uses `python3 -B render.py` with the parent's Pandoc and XeLaTeX setup.
