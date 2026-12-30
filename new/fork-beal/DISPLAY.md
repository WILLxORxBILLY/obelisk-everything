# The displayed finite-set minimum

[Display.lean](Display.lean) independently proves the statement [shown at G00308](../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L567-L583) in the new namespace `ForkBeal.Shared`. The header uses `[DecidableEq J] [Fintype J]`, `rows : Fin w → Finset J`, natural subtraction, the sum over `used rows` and mathlib's `IsLeast`.

`used` filters the finite universe to columns appearing in at least one row. `Solves` reads each row by membership and invokes the [shared gate program](PROTECTED.md) through `Indexed.Computes` on the duplicate-free list of all columns. `bridge` identifies its list cost with the finite-set sum. `optimal` applies [Indexed.displayed](BLOCKS.md) to obtain both attainability and the universal lower bound. These definitions and proofs are new. No equality to the unavailable historical implementation is claimed.

## Rebuild

Use the [three-module Std rebuild](BLOCKS.md#limits-and-replay) first. Leave the resulting modules in `$D`. Use absolute paths for both directories. Set `M` to the built mathlib checkout at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` with its manifest dependencies and Lean 4.36.0. This check used `/workspace/scratch/leancheck/mathlib4`.

```sh
set -eo pipefail
cp Display.lean "$D/"
export LEAN_PATH="$D:$M/.lake/build/lib/lean"
for lib in "$M"/.lake/packages/*/.lake/build/lib/lean
do
  if test -d "$lib"
  then
    export LEAN_PATH="$LEAN_PATH:$lib"
  fi
done
(cd "$D" && lean -j2 -DwarningAsError=true -o Display.olean Display.lean) |
  diff -u logs/Display.log -
```

[Two dependency reports](logs/Display.log) use only `propext`, `Classical.choice` and `Quot.sound`.
