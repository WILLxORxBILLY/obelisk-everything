# The coarsest sufficient record of discovery so far

[Original D4 and F12](BOUNDARY.md) · [Lean theorem](Futures.lean) · [Results](futures/quotient.json) · [Audit](futures.py) · [Native probe](futures/Quotient.obl)

Replace any proposed feature library with D4 on histories. The cases are partial constructions. Ask every continuation question in a specified family. Two histories belong to one class exactly when **all** these questions agree. A sufficient record must distinguish different classes, and the class itself suffices. This forces the coarsest representation up to renaming. Which representation results depends on which continuations must be preserved.

Let V and W be histories of held Boolean columns on the same domain, with the same units. Allow finite pure shared DAGs, arbitrary reuse and no deletion. Questions concern additional expenditure. All three statements below hold in both directions by exchanging V and W. [Lean](Futures.lean) checks the stronger one-sided implications as equivalences.

| Which questions about V must W also answer positively? | Necessary and sufficient condition | Equality of future answers |
|---|---|---|
| Can I realize T with i further other nodes and j further change nodes, for every i,j,T? | Each column in V is already held in W | Equal sets of held columns |
| Can I Build T with k further changes, freely using affine readings, for every k,T? | Each column in V belongs to Aff(W) | Equal affine spans |
| Can I recover f for every Boolean query f covered by V, with no gate budgets? | W covers every column in V | Equal row partitions |

Necessity uses a single old column as the demand and zero further nodes in the first two models. Sufficiency replays the same DAG, simulates it by affine substitution in the original Build recursion, or composes the fibre implications, respectively. For the last model the finite D7 completeness argument with one makes recovery constructive. The counted theorem permits unused intermediate nodes. Exact-count simulation implies the corresponding result for upper budgets too. No scalar tradeoff appears in the first row. Keeping a vector of primitive counts is itself a declared family of questions. These are universal future records. Fixing a single task can admit much smaller ones.

**The transition relation also follows.** For counted histories adjoin the value of either constructor on any pair of held columns. For Build adjoin a product of two affine columns and take affine closure. With no resource questions a deterministic expression cannot split any row fibre, so every move is a self-loop. For fixed finite cases the counted relation is a finite, complete search space. Any repeated state along a path can be removed when seeking undominated counts. Keeping all incomparable path counts at each state suffices because identical future costs can be appended. No traversal order is distinguished. The [F11 audit](boundary.py) implements this finite construction on carry. No full state-space traversal is claimed for the controller.

## Same controller, same proposed actions

Start from the ten raw columns and explicitly supplied zero and one for this comparison. Consider all results of one literal other or change, including unchanged states. There are 55 new XOR columns and 44 new product columns. The same actions induce **100, 45 and 1** distinct successor states respectively in the three models. For a new product g the Build state is Aff(V) plus its direction. Two nonzero directions coincide exactly when g+g′ is affine, since the scalar field is binary. A zero direction adds nothing.

If free combinations are also permitted as operands, the Build model has **172,322** successor states including the unchanged one. Remove constant offsets from operands because they change the product by an affine column. Every unordered distinct pair of ten-bit directions is tested (523,776 pairs, including zero as a possible direction). Equal factors have affine result. Exactly 1,032 tested pairs have zero residual. Only one nonzero direction coincides with a named answer. This calculation does not supply a basis-independent choice of implementing syntax.

On the three sample actions r₀, r₀+r₁ and r₀r₁, native covers and repair check that the two binary readings “already held” and “already affine” jointly distinguish three statuses. The two-reading minimum concerns these three statuses, not the entire action set. The general minimality statement comes from preservation across futures.

## Replay

With the [pinned build and exports](BOUNDARY.md#replay) run from this directory

```bash
tmp=$(mktemp -d)
export LEAN_PATH="$tmp:$build"
lean --root=../force-discovery -o "$tmp/Exchange.olean" ../force-discovery/Exchange.lean
lean Futures.lean | diff -u Futures.log -
OUT="$tmp/probes" python3 -B futures.py
diff -r futures "$tmp/probes"
```

Lean 4.15.0 reports propext and Quot.sound for the three theorems, no sorry. CPython 3.12.14. Exit 0. The first measured quotient audit after retaining the acquisition log took 443 ms inside the process.
