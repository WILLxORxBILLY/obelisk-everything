# 08 · Low-degree proposals

[Theorem and algorithm](SPAN.md) · [Rank and averaging](Learn.lean) · [Lean log](Learn.log) · [Native fixture, reversals and commands](native/README.md) · [Previous report](../replace/REPORT.md)

Starting point `c6695e0bcc10e15bf286e930238f2a6644490bd6`. For a partial sampler a frequent verified word together with a low-degree cover on retained tapes suffices under fixed exclusion. The proof permits hidden low-rank errors. These are sufficient hypotheses. No general sampler or new language rule is assumed.

With Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` on the search path, run `lean -j2 -DwarningAsError=true Learn.lean` here. Four dependency reports check the rank budget and transfer from a per-span bound to a fixed test index. The [native proof](native/Interpolate.lean) checks six interpolation statements. The structural arguments, explicit generator use and complexity reductions are written mathematics.
