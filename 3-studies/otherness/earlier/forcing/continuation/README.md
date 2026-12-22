# What determines continuation?

[Four-page proof](Continuation.pdf) · [Editable source](Continuation.tex) · [Formal check](check.txt) · [Independent checks](experiment.txt)

The starting words are **charge and otherness**. The signed group, the four-charge fusion rule, the silence table and the substitution H are extra structure granted to test necessity. Every group in the counterexample is free abelian on the same four labeled letters. What changes is how the named points are combined. All trial counts use the same continuation question as [Counting returns](../frontier/README.md).

## Results

| Theorem | What it settles | Verification |
|---|---|---|
| The Unbounded Return Theorem | For the same a and bbs, every even k allows 1 + 2(2 + k)² returning profiles under the fixed static data. These include 1, 9 and 33. | [Shear](Shear.lean) preserves silence, H and sums on every silent pair and on the b,s plane. [Transport](Transport.lean) proves the count starting from arbitrary permitted functions under the new composition. [Charge](Charge.lean) checks the charge and specializations. Page 2 proves the exact b period. |
| The Short Probe Theorem | The question D(a, s followed by t) selects k = 0 within the family. | [Probe](Probe.lean) |
| The Uncolored Continuation Theorem | A single graph with a marked empty history determines the entire operation under the incidence and row conditions on page 3. | [Intersections](Intersections.lean) checks the relational formula, unique output and row argument. The recovery of families and invariance under renaming are written proofs. |
| The Missing Comparison Theorem | Dropping the sum comparison in this presentation loses uniqueness. If every silent sum is given, both coordinate comparisons suffice and the second alone fails. | Page 4, written proof |
| The Finite Probe Theorem | Finitely many sampled joins still allow different operations on fixed histories. This residual example is equivalent up to a relabeling fixing the letters. | Page 4, written proof |

Static silence compares two already specified histories. Silence on arbitrary **words evaluated using a join** provides more information. Requiring H to act by the same preassigned letter expansions under every join is also stronger than fixing H as a function on points. For example H(a) is the old s + t, and the equality H(a) = s followed by t already selects k = 0 here. The family proves nonuniqueness under the stated constraints. It does not classify all possible laws.

The named bit formula matches [NamedCharge](../copy/NamedCharge.lean) with the basis of [Names](../duplication/Names.lean). The proofs use the earlier [profile definition](../frontier/Profiles.lean) and [silence law](../frontier/SilenceLaw.lean). Coordinates, integer parameters and visualization axes are for analysis of models only. No physical observable is assumed.

## Reproduce

Run from this directory with Python 3 and an existing built Obelisk v6 environment containing Lean 4.36.0 and its Mathlib dependencies. The first two lines of check.txt identify the tested revision and toolchain. The script uses a fresh temporary directory for all 33 local Lean modules. It treats warnings as errors and checks the printed axiom reports for sorryAx.

```sh
./check.sh "$HOME/Developer/obelisk-v6"
python3 -B experiment.py
tectonic Continuation.tex
```

The Python script checks returns by integer column operations independent of the proof formula. It tests every depicted word for 41 parameter values and recovers the unlabeled graph families over cyclic groups of orders 5, 6 and 7, testing every pair in every family order. These finite checks supplement the proofs.
