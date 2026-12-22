# Counting returns

[Eight-page proof](Returns.pdf) · [Editable manuscript](Returns.tex) · [Lean transcript](check.txt) · [Compiler](trace.py)

## What has been recovered

The weighted count can be reconstructed from the entire silence relation on the signed history group. The observable counts distinct continuation profiles that return under repetition of every further history. Each profile counts once. The definition in [Profiles.lean](Profiles.lean) uses no weight, matrix, determinant or second comparison. It quantifies over operations defined by silence in [Recover.lean](Recover.lean).

The result is conditional on the signed four-record group and the silence law. Earlier work gave the integer formula. Here a distinct counting procedure recovers that formula. Silence alone still cannot select an arbitrary numerical score. Changing the coefficient of the first square from two to three preserves all its zeros, but no longer counts the returning profiles.

Two ways to use the result are available.

* **Start with an observed silence relation.** Keep all zero-fixing functions F that make x − y silent with F(x) − F(y) for all x,y. Two histories z,v generate the set of all F(z) + G(v) under those functions. A profile records which continuations reach that set. The proof identifies this set and counts its returning profiles.
* **Start with the substitution H.** Work in the group of signed records a,b,s,t. The smallest subgroup containing z,v and closed under H has four generators z,Hz,v,Hv. The compiler reduces those columns by reversible integer operations. The same answer results. Pages 6 and 7 describe qualitative observations that identify this closure among the specified symmetric additive maps.

Neither the signed-history model, the qualitative observations, nor the decision to count returning profiles has been derived here from charge and otherness alone. No physical probabilities, geometry, or Born rule are assumed or established.

## Proof index

The Lean declarations below are in `Obelisk.Frontier` or its `Selection` namespace. The manuscript distinguishes written proofs from formal proofs.

| Page | Result | Evidence |
|---|---|---|
| 1 | The Return Count Theorem | [forced, coefficient, trial](Profiles.lean) and [return_count, returning_finite](Returns.lean). The count is finite even when the set of all classes is infinite. |
| 2 | The Silent Closure Theorem | [dark_law, Law.sound](SilenceLaw.lean) and [unique, compact_iff](Descent.lean) give existence and uniqueness from the stated hypotheses. |
| 2 | The Copy Reciprocity Theorem | [Law.across](SilenceLaw.lean). A repeated history can switch sides of a silent pair. |
| 3 | The Remainder Theorem | [reduction, Law.complete](Descent.lean). Balanced integer remainders prove the converse without assuming division of histories. |
| 3 | The Ternary Minimum Theorem | Written proof. A single binary term using signed composition and H cannot suffice with the specified three background hypotheses. The lower bound excludes a separate empty-silence axiom. |
| 4 | The Three-Anchor Theorem | [three_form, move_iff, intrinsic](Recover.lean). Sufficiency holds for arbitrary functions. The lower bound for two origins including zero is written. |
| 4 | The Seven-Probe Theorem | Written rank argument plus [exact rational elimination](index_check.py). The seven individual tests assume additivity. |
| 5 | The Residual Index Theorem | [quotient_size, infinite_iff](QuotientSize.lean) and [continuation, necessary, returns_iff](Returns.lean). The finite index is the exact memory requirement for all membership continuations. |
| 6 | The Eight-Letter Theorem | [form, quadratic, eight, selected](Selection.lean) and [finite lower bound](mixed.py). The two questions identify every generated subgroup. |
| 6 | The Six-Letter Theorem | [direction](Selection.lean) and [finite lower bound](mixed.py). Infinite-index answers alone identify the rational direction among nonscalar candidates. |
| 7 | The Ten-Letter Theorem | Written upper bound plus [exhaustive certificate](generators.py). Here only full generation is observable. |
| 8 | The Shortest Shift Theorem | Written proof for every integer shift with [compiler and independent breadth-first search](trace.py). Word length counts U,V and their inverses, with one gate per occurrence. It excludes compiler work. |

The [composition proof](CompileReturn.lean) connects the new observable to the preceding [four-cell classification](../transfer/Rigidity.lean), [letter compiler](../transfer/ColumnWords.lean) and [port execution](../transfer/PortCount.lean). The theorem on ports requires the proposed exchange axiom and three distinct ports. The [earlier determinant formula](../grouping/CountFromContrast.lean) supplies the comparison target.

## Run the compiler

Run from the extracted `forcing/frontier` directory. The four scripts use the Python standard library. Uppercase input letters mean the opposite sign. The first command compiles the selected experiment. The second shows an infinite quotient with no returning class.

```sh
python3 -B trace.py a bbs
python3 -B trace.py a st
python3 -B trace.py --verify
python3 -B index_check.py
python3 -B mixed.py
python3 -B generators.py
```

The trace for `a bbs` gives nine classes and the shortest word `U^3 V^3 U^-3 V^-3`. Products act from right to left. The plotted prefixes accumulate from left to right as group elements. To compose two central programs, add their shifts and compile the sum with `shortest`. The smaller word preserves the final operation on every reachable state. Its intermediate path can differ.

## Reproduce the formal check

[check.sh](check.sh) builds 48 local Lean modules in a fresh directory, serially with warnings treated as errors, and runs the finite checks. The archive includes all these local modules. The existing built Obelisk environment is an external dependency. The recorded run used checkout `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`, Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

```sh
shasum -a 256 -c SHA256SUMS
./check.sh "$HOME/Developer/obelisk-v6"
tectonic Returns.tex
```
