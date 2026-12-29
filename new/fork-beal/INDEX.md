# Fork and Beal verification

[Study](README.md) · Branch `codex/fork-beal-saturation-24d3d68` · Lean 4.36.0. Each dependency log is the compiler's output for `#print axioms`. Standard Lean axioms only or none. No placeholder proofs, compiler trust shortcuts or CI reliance.

* [Protected.lean](Protected.lean) · [Nine reports](logs/Protected.log) · [Source, assumptions and scope](PROTECTED.md). Run `lean -j2 -DwarningAsError=true Protected.lean`. Exit 0. The signed mean argument is formal. This first increment gives the row induction by hand.
