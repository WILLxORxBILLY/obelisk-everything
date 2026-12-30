# The exact shared cost of overlapping XOR requests

**New Lean reconstruction.** The [Beal display G00308, G00306 and G00305](../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L546-L699) reports `Shared.optimal`, `Shared.protectedCost` and `Shared.oddLower`. It shows the type of the first theorem. The files here implement that mathematical statement independently. The [later written proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b7458275595b6956e32bb0b4364c5dfbfaa71db4/new/entropy-geometric-frontier-20261228/history/proofs.md#cost-of-specified-rows) also explains why the factors of size one need special treatment. Our formalization uses Lean 4.36.0 with Std and the [shared gate program](PROTECTED.md).

## Arbitrary finite matrix

For disjoint blocks of raw bits, put $Y_j=\bigwedge_{a=1}^{m_j} x_{ja}$. For any finite Boolean matrix $A$, require the actual simultaneous output bits $AY$ with rows interpreted over $\mathbb F_2$. Then

$$
\min \#\mathrm{change}
=\sum_{j:\ \exists i,\ A_{ij}=1} \max(m_j-1,0).
$$

Constants, XOR and unrestricted fan-out are free. Every paid gate can mix arbitrary available intermediate values. There is no partition or ordering condition on the gates. Disjointness applies to the original raw blocks. The proof also gives the same **lower** bound when each positive-cost block is replaced by an arbitrary decision of odd weight.

The main theorem in [Indexed.lean](Indexed.lean) is `ForkBeal.Indexed.displayed`. In Std notation, omitting namespace qualifiers, its statement is

```lean
theorem displayed {J : Type} {w : Nat} [DecidableEq J]
    (m : J → Nat) (L : List J) (nd : L.Nodup)
    (rows : Fin w → Row J) :
    Least (Computes m L rows) (cost m L rows)
```

| Screen notation | Replacement and scope |
|---|---|
| `[Fintype J]` | `L` enumerates the finite columns without repetition. Use all of $J$ for the display. The theorem allows extra unused raw inputs outside `L`. |
| `Fin w → Finset J` | `Row J` is `J → Bool`. Use membership in the supplied set as the Boolean matrix entry. `duplicate_iff` proves the reindexing for distinct output slots, even for repeated row values. |
| `Shared.used rows` | `cost_iff` proves the inclusion test is exactly existence of a true entry in that column. `cost` folds the natural-number charge over `L`. |
| `Shared.Solves` | `Computes` requires a `Can` derivation from the original coordinate wires on the full product domain. `conj 0` uses the constant true on the one-element space. Positive widths have one Boolean factor per coordinate. |
| `IsLeast` | `Least s r` is `s r ∧ ∀ n, s n → r ≤ n`. Both halves are proved. |

No equality with code hidden behind the unavailable original definitions is asserted.

## Why the lower bound survives sharing

[Protected.lean](Protected.lean) proves the signed-mean denominator bound from an actual gate sequence by affine substitutions. [Blocks.lean](Blocks.lean) constructs uniform cubes as iterated products, proves that the signed sum of an XOR on independent blocks factors, and checks the odd-numerator arithmetic. It also verifies the row theorem in an order where newly needed blocks are grouped at first use (`ForkBeal.optimal`).

[Indexed.lean](Indexed.lean) removes any need to supply such a grouping. In an induction on rows, regard the tail as protected. For the head row, `select` recursively traverses the column list and constructs a joint variation of the input. It varies exactly the positive-cost columns used by the head and unused by the tail. No column is replaced twice because the list is duplicate-free.

* `Variation.fix` fixes the protected columns. Thus the other outputs are unchanged for every input.
* `Variation.available` proves every original read after substitution is available without payment. `Can.sub` propagates that substitution through an arbitrary shared program.
* `Variation.mean` proves the exact reduced denominator for the new row. Each varied block of size $m\ge2$ and odd weight $w$ contributes $(2^{m-1}-w)/2^{m-1}$. Their numerators multiply to an odd number. Nonvaried terms can only change its sign at fixed protected input. A singleton would have zero bias if varied, so it stays fixed. A row with no new positive-cost columns gives a signed constant.

`Indexed.oddLower` combines these facts with the protected theorem. `decompose` shows that the charge added is the exact increase in the cost of the union of used columns. For the matching upper bound, `build` computes each used conjunction only once and keeps every wire available. `readRow` supplies each requested XOR in the final bank.

## Concrete check

`Indexed.exampleCost` proves a minimum of **four** paid operations for block widths $(0,1,2,4,7)$ with requested rows

$$
0,\quad Y_2\oplus Y_3,\quad Y_0\oplus Y_1\oplus Y_2,\quad Y_0\oplus Y_1\oplus Y_2
$$

using zero-based columns. The two-bit conjunction costs one, the four-bit conjunction costs three, and the seven-bit block is unused. This instance has overlap, a duplicate output, an empty output and both zero-charge block sizes.

## Limits and replay

These are costs for emitting the specified bits. A retained record, an uncharged decoder, or a promise restricting the raw domain defines another problem. The lower proof uses the ability to vary fresh raw blocks independently. The result gives no asymptotic complexity separation.

From this directory, choose an empty scratch directory `$D`. With Lean 4.36.0 on PATH, run

```sh
set -eo pipefail
cp Protected.lean Blocks.lean Indexed.lean "$D/"
for mod in Protected Blocks Indexed
do
  (cd "$D" && LEAN_PATH="$D" lean -j2 -DwarningAsError=true -o "$mod.olean" "$mod.lean") |
    diff -u "logs/$mod.log" -
done
```

Dependency reports are in [Protected](logs/Protected.log), [Blocks](logs/Blocks.log) and [Indexed](logs/Indexed.log). The gate and pricing statements use Std. There is no cost-minimization primitive assumed in the native language.
