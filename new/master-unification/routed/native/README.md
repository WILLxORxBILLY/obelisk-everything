# The routed compiler exposes every moved input

For the [historical two-role compiler](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/core.py#L26-L76), a complete ordered hit record has a **singleton fibre at every moved input**. Even a service requesting only the implementing permutation's own spectral projections can tolerate a permanent complete hit record only for an identity permutation. The logarithmic count is computable before simulating any logical input.

[Native script](Route.obl) · [Reproduction](route.py) · [Execution log](replay.log) · [Lean composition lemmas](Route.lean) · [Axiom log](lean.log)

## Contract

Use the [feedback paper's comb](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md) with n data bits, n≥3, parity p and a final constant 1. Leaf and spine pairs Lᵢ,Sᵢ compare positively and so do adjacent spines. All other pairs are silent. Resident X has the n+2 leaf coefficients (x,p,1), Y starts at S₀. Each issued turn on target z uses a fixed actor a or the current other resident and sets z←z+B(a,z)a. Record B(a,z), including zeros, at every ordered slot. The 527-actor stock realizes the required subform for 3≤n≤261. Larger n below require the same comb extension and the same formula as the compiler, whose implementation caps n at 261.

Admit all binary inputs, every predetermined sequence of compiler macros and the reverse turn sequence of a macro. Work counts issued turns. Compare every hit in every executed slot. Use an inaccessible orthogonal copy of the distinctions only for the quantum obstruction. Assignment of actors, authority to issue, independent work inputs, orthogonal logical basis, signs and coherent dynamics must be supplied where used. No physical timing or energy per call is inferred.

## One macro

Let (a,b,c) name distinct wires of an ordered Toffoli. Put u=xₐ, v=x_b, t=x_c. Take the first unused filler in increasing order (excluding parity) and move the required names to the front in the sequence a, filler, b, c, parity by adjacent swaps. Track the *original names* crossed by every outgoing swap, both endpoints included. Let V₀ be the binary span of u and the linear parts of all such names. An original data name contributes its coordinate, parity contributes the all-ones row, the constant contributes zero. Set V₁=span(V₀,v,t,p), dᵢ=dim Vᵢ.

**Theorem.** On u=i the ordered hit record gives exactly the evaluations of Vᵢ. The branches are distinguished. Moreover d₁=n. Consequently

    L = 2^(d₀−1) + 2^(n−1)             distinct full records
    H = (d₀+n)/2                      bits, equal counting only
    L_safe = L − 2^(n−3)              finest gate-invariant audit.

An audit is a deterministic function of raw hits. A gate-invariant audit has equal values across each edge x→g(x). It is sufficient for preserving this permutation and diagonal reads with fresh discarded tags, as in [the earlier cleanup theorem](../../CLEANUP.md). Synthesis of that audit is separate.

**Proof.** In the eight-turn adjacent swap on leaves l,r, the first and third hits are l and l+r. All hits are functions of those two values alone, since the remaining spines start clear and exterior leaves are orthogonal to the actors. Each swap ends back on leaves. Thus the entire outward route reveals precisely the touched original names. The [local 34-turn calculation](../../branches/Feedback.md) gives the panel (u,uv,up,ut). The filler does not enter it. The return route reads the same names at new values, which differ only at c and parity, both by uv. This follows by reversing its traversal from the final encoded state. Every F18 turn is an involution and has the same hit on its own reversed leg, by self-silence. Hence the return adds no distinction.

If n=3, v,t complete u already. At n≥4 the filler is a data name. When parity is placed fifth, every data name outside the first four selections is crossed, since parity was initially after the data and no selected data name moved across it. Thus V₁ knows all data except possibly the filler and can recover it from parity. Conditional on u=i an evaluation rank dᵢ realizes 2^(dᵢ−1) equipopulated classes. All u=v=1 words are therefore singletons, paired into 2^(n−3) interchanges under the gate. The remaining records are fixed. Merging exactly these pairs is necessary and sufficient for the finest invariant audit. The reverse macro gives the same partition because it reads the forward hits reversed at g(x), which merely permutes the classes. ∎

For n≥5, let k₀ count untouched names among filler, b, c. Parity is moved, so d₀=n−max(0,k₀−1). A selected name in zero-based slot j is untouched exactly when its original index is j and all j prior selections are precisely the lower indices. Otherwise it moved itself or was displaced by an earlier selection. This criterion gives the entire distribution.

| Ordering | d₀ | Count |
|---|---:|---:|
| (0,2,3) | n−2 | 1 |
| (0,2,c), c≥4, or (1,2,3) | n−1 | n−3 |
| All others | n | n(n−1)(n−2)−(n−2) |

Indeed the filler is untouched exactly for a=0 with filler 1. Untouched b requires b=2 and the first two names to be 0 and 1 in some order. Untouched c requires c=3 with the first three names 0,1,2 in some order. Combining any two conditions gives the first two rows. Thus even at the best ordering this compiler exposes at least **5·2^(n−3) labels and n−1 bits of counted entropy**, sharp for a single Toffoli. At n=4 parity stays in place, giving d₀=4−k₀. At n=3 the constant filler crosses parity and both later data names, giving d₀=3. The [log](replay.log) lists the exceptional sizes.

## Every compiled word

For a controlled NOT the placed addition on three leaves l,r,s has hits l, s and l+r+s in slots 1,2,4, by direct substitution. Thus the control, target and parity are recovered. Parity crosses every remaining data name. For NOT the constant is brought from the end and crosses every data name already. Hence either linear macro has injective full trace. Its reverse does too.

For an arbitrary circuit word W of the prescribed macros there are two cases.

* If any NOT or controlled NOT occurs, its trace separates all words since the previous updates are a permutation.
* Otherwise take r distinct first-control indices across all Toffolis, and put k=n−dim(sum V₀) over the actual placements. The empty word has r=0,k=n. Then

      L(W) = 2^n − 2^(n−r) + 2^(n−r−k)
      H(W) = n − k·2^(−r).

**Proof.** Distinct inputs remain distinct at every boundary. Equal full audits imply that each corresponding boundary pair emits the same macro trace. By the one-macro result both must have u=0 at that macro. Both remain fixed. Induction reduces the entire causal comparison to the static conjunction of comparisons on the original two inputs. On the common zero-control subspace of dimension n−r, this is agreement on the span of the V₀. Its kernel is contained in that subspace and has dimension k. Thus 2^(n−r−k) classes have size 2^k there. Every input outside is a singleton. Counting gives both formulas. Computing the ranks uses only the compiler placements and binary elimination, in polynomial time in n and explicit word length. ∎

The singleton conclusion holds under restriction to an admitted subset of inputs where all boundary encodings are valid. Counts need recomputation. It survives reversals, inserted identities and padding. Each moved input's trace differs from that of its successor. If an inaccessible system retains that distinction, the off-diagonal matrix entry of the implemented permutation between them vanishes under pullback after discard. This contradicts exact measurement of its spectral projections on arbitrary inputs, since their linear combination gives the permutation. For an identity word that particular spectral read is trivial. An identity word with a nonconstant permanent log still fails the full quantum channel test. With no other errors, orthogonal copies of L distinct histories give the full-channel [pinching minimax error](../../branches/Feedback.md) 1−1/L.

This proof applies to macro decompositions of the original compiler with full fresh records. Arbitrary resyntheses using bare F18 turns, erased histories, or a different code require further analysis.

## Executed cleanup counterexample

Take n=4, a=2, b=0, c=3. Write f=x₁. The outward swaps are at lower indices 1,0,1. The issued length is 24+34+24=82, also 82 in reverse.

1. The interpreter generated all hits from current native profiles. The 82 comparison columns reduced to 11 distinct columns. Swift Core searched their 2,048 subsets for minimum covering sets of the full trace. It chose slots **1,3,9,27**, with 32 minimum subsets among distinct columns. The first sufficient prefix is 27. Deleting the selected columns in order gives collisions (0,6), (0,12), (0,1), (4,12). The 12 classes have sizes eight singles and four doubles. Counting gives 7/2 bits. All 82 inverse hits match the forward trace in reverse order.
2. Native columns give w=uv at hit 26 and T=ut by XOR of hits 27 and 31. The reduced panel (u,v,f,T) gives all hits. The best safe function has ten values, achieved by retaining (u,v,f,(1+v)T). The required merges are (5,13),(7,15). There are four doubletons at u=0, four singles at u=1,v=0 and two doubletons at u=v=1. Thus its entropy is 13/4 bits. Closure under this gate leaves twelve or ten classes respectively. For the raw audit, adding a logical first-control flip as a separate continuation makes all sixteen future classes necessary. Swift selected x₃ as the unique additional raw coordinate in that menu.
3. With reversible affine gates and accessible tags, one external Toffoli suffices to update T ← T+w(1+t′), where t′=t+w is the logical output. The old hits span exactly u,v,f,T,w,uf by the local panel formulas, the fixed-actor swaps and up=u+uv+uf+ut. Thus a reversible linear change of basis can expose those six independent columns and clear the rest. Any affine output in old hits and output data that factors through the old panel has zero coefficient on t′ by varying t at u=0. Invariance on (5,13) then forces zero coefficient on T. The remaining u,v,f,w,uf give only eight values. The minimum single-product repair requires ideal external gates and control access.
4. Now **record the cleaner's own calls**. Grant a prepared three-bit code (w,1+t′,T) and execute the same compiler's ordered Toffoli (0,1,2). The 82 new turns compute the correct safe T. Yet the first cleaner placement hit is its parity, which separates rows (0,8) previously indistinguishable. Cleaner hit 9 reads T and separates (5,13). Retaining only the safe audit plus these cleaner hits gives **all sixteen inputs**, verified by native `perp`. The optimal full-channel half diamond error changes from 11/12 to 15/16 under orthogonal permanent logging. Reversing the physical work with fresh records cannot remove the distinctions. This counterexample charges 164 issued slots for the two forward macros, plus preparation and tag access not priced here. The inverse check is a separate 82-slot test. It grants a host interface between codes. Even with that extra interface, the purportedly safe repair fails.

## Independent replay

With the [pinned native binaries](../../native/README.md) and actual historical Git objects available, run from this directory. Set B to the absolute directory containing obelisk-lang and finite.

```bash
set -euo pipefail
d=$(mktemp -d)
python3 -IB route.py "$B" "$d" > "$d/replay.log"
diff replay.log "$d/replay.log"
cmp Route.obl "$d/Route.obl"
lean -DwarningAsError=true Route.lean | diff lean.log -
```

The Python replay extracts only the reviewed source compiler, [orbit functions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/orbit.py), original words and gate receipt at the indicated pin. It reruns the source comb check, compares ordered CCX placements and all 33,386 ordered macro pairs (1,816,104 input paths) through n=6. The native run derives the columns, feeds the exact repair to Swift, challenges every chosen puncture, then builds the cleaner bank from returned values. All hit columns are compared to an independent mask calculation. The composed native program has 178 judgments and exits 0. Replacing both cleaner counterclaims by positive assertions produces exit 2 at indices 174 and 175. Swift performed 22 calls including application of every compiled update, observation and repair. Historical Rust uses the documented stand-in core, and Swift uses the separate earlier finite engine.

[Lean 4.36.0](Route.lean) proves the static comparison reduction, the fixed-pair theorem, moving singleton theorem and spectral-edge invariance equivalence for an arbitrary list assuming the local blindness condition of each macro. The local hypothesis, ranks and operator argument receive written proofs above. No global Lean compiler verification or physical experiment is asserted.
