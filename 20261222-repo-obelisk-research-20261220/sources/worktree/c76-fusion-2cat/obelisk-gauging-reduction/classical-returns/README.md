# Can adaptive classical returns detect C76?

**No finite depth works for the sampled two-wire return.** The two bulk candidates agree even when every sampled quaternion is reported, subsequent choices depend on that record, and the remaining boundary wires stay live. One simultaneous change of an unknown lift identifies the entire set of interfering path signs. The obstruction also holds for lift-averaged data. For the mixed return with fixed lift parity on each classical branch it holds at the same lift.

The result concerns the two-site quaternion boundary and the operation specified below. It leaves a different question for wider, overlapping addresses that hide a changing internal parity. There is an exact contrast test for such a proposed circuit below.

[Lean proof](Classical.lean#L3818) · [Guarded C76 check](Probe.lean) · [Native output](verify.txt) · [Audit](audit.log) · [SHA-256 manifest](SHA256SUMS)

![Signed closing terms for the four chart and bulk choices](counts.png)

## Operational model

The target is the untwisted bit 0 versus the C76 bit 1. The guarded local product at the odd crossing is (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e XOR f). Probe.lean checks the guarded decoration hypotheses and the product in the original modules. The experiment makes no query to the ambient table. The physical input from the [preceding study](../separate-returns/README.md) is the oriented free wire, its coherent interactions and its site return. The path proof formalizes this operational model. It does not derive the list of permitted laboratory operations from the bulk axioms.

Write g = (−1)^z i^X j^Y, with indices 0 through 7 in the order 1, i, j, k, −1, −i, −j, −k. All parity sums below use XOR. A wire carries a flattened quaternion tag a, an exchange bit e and an orientation flag. Its source is Y(a) XOR (reverse AND e), its target is source XOR e. A closed active pair of forward wires with labels a,b has equal offsets e = Y(a) XOR Y(b). Its spectator may include the entire rest of the experiment.

Replace only the coherent local average. The sampled operation has one Kraus operator per g. It is zero outside the compatible block Y(g) = e. On that block it sends

    (a,b)  ↦  (g b, (−1)^e g a)
    amplitude = (1/2) (−1)^[t e X(g) (X(a) XOR X(b)) + l e].

Here l is the simultaneous binary lift convention. Four compatible g each have weight 1/4. Each branch is a signed permutation on its block times 1/2. The completeness relation holds on the active closed subspace. Incompatible inputs at a cut can be rejected by the common support condition. We expose g, so discarding or coarsening its classical record is included. The environment retains orthogonal alternatives even if an observer later erases the record. Drawing a label independently and using a coherent controlled bypass with an unmarked reference arm would supply a different operation.

The sampler permits repeated use of the same quantum wires. The controller may change which pair is active. The larger proof grammar allows ordinary SR.Op paths, including nested induction, monoidal maps, duals, cups and caps, turns, central shifts, composition and adjoints, and coherent whole-word vacuum operations. A new sampled action on a prefix with a parked suffix can be moved by a cyclic turn. Ordinary path coefficients, device noise and classical processing must have the same rule in both worlds, apart from the modeled twist and lift signs. We retain the previous restriction on private tag phases, external references and coherent control of classical alternatives.

## Why retaining quantum memory does not help

An observed branch probability is a sum over a ket and a bra. Their internal quantum paths need not match. They must have the same classical draw sequence and the same final raw output after including every traced register. An intermediate classical branch is handled by restricting to the common branch on both sides. A discarded g is handled by summing these branch probabilities. We grant access to the signs of all such paired terms simultaneously for the lower bound.

For a forest u, flatten each induced tag by multiplying its list. Define P(f,u) as the XOR of f(a) over its exchange wires. At a sampled draw let A = P(X,u) and B = P(Y,u) on the active segment. Define

    M(a) = z(a) XOR X(a) Y(a)
    Φ(u) = induction cost(u) XOR P(M,u)
    D(u) = P(XY,u).

The quaternion multiplication identity for M(ga) contributes X(g)X(a) XOR (X(g) XOR Y(g))Y(a) after removing M(g) and M(a). Closedness kills the constant term. The central shift changes M by one, precisely the lift contribution on each exchanged wire. For any single path let b be its twist exponent and n its lift exponent. Sampled.telescope proves

    b       = Δcost XOR Σ X(g) A
    b XOR n = ΔΦ    XOR Σ (X(g) XOR Y(g)) B
    ΔD      =           Σ (Y(g) A XOR X(g) B).

Δ takes the XOR of endpoint values. The proof is by induction over paths. Both global charges stay zero from the empty input. Sampled.freeGlobal therefore allows the coherent whole-word vacuum terms between samples without logging their g. The proof does not silently dephase the old global operations.

![Equal classical draw labels cancel the residue at each step](feedback.png)

Pair two paths. Let S be their difference of twist exponents, F their difference of lift exponents and R their difference of the middle sum. The endpoints cancel. Thus **S = F XOR R**. For the forward pair the seam forces B = e = Y(g). For arbitrary orientations the one-step seam forces B = Y(g) AND equal orientations. In both cases the two paths have equal B for each common draw and public orientation. Hence R = 0. Even the stronger profile of signs at (t,l) = (1,0) agrees with that at (0,1), and (1,1) agrees with (0,0). If F = 0 the signs agree separately at the same lift. For the mixed return alone the lift contribution per draw is e on both sides.

Sampled.whole proves equality as functions on every standard history. Sampled.collision and impossible use Obelisk.recovery_iff_constant_on_fibres on the unknown-lift and balanced records. Sampled.adaptive inducts over a well-founded decision tree whose tests may read the entire sign profile. Because the next observation is equal, the next subtree is equal too. Pointwise equality holds for each shared random seed. It preserves every finite branch probability, hence every defined postselected probability. This is an all-finite-depth obstruction. No termination bound, fixed schedule or independent preparation between draws is required. The Lean tree is an abstract processing of path signs. The Born expansion above explains its application to the stated instrument.

## Exact finite checks

![All reachable signed maps under repeated use without a reset](reuse.png)

[verify.py](verify.py) independently constructs the two 32-label blocks, composes their signed permutations and stops at closure. [closure.json](closure.json) contains every map, shortest word and transition. State 0 denotes the identity within the indicated block. Given the block and the draw word, a normalized cup for that block has cap probability (trace / 32)². Both signs and all 64 transitions are checked against the interactive replay by [test.js](test.js). These conditional probabilities have a different normalization from the full four-wire experiment.

In the full cup there are 128 input terms including the independent last offset. For fixed g the signed sum is 0 or ±8. Each nonzero g therefore gives joint probability 64 / (4 × 128²) = 1/1024. Six close. Sampled.sampledScore checks the numerator 384. The exposed one-step distribution already collides, but only the history argument justifies the adaptive conclusion.

[raw.py](raw.py) recomputes [216 chart rows](raw.json) from the frozen solver. The 192 gauged cases cover four graph boundaries, eight coordinates, three axes and both bits. The additional 24 cases are auxiliary checks of a single operation.

| Record | Untwisted | C76 | Outcome |
|---|---:|---:|---|
| Two-site sampled return | 3/512 | 3/512 | Collision |
| Same experiment with all pointers distinct, coefficient 1/4 | 3/2048 | 3/2048 | Collision |
| Only j and k indistinguishable, coefficient 1/4 | 16/8192 | 8/8192 | Separates |
| Full coherent average | 5/1024 | 1/1024 | Separates |
| Auxiliary 16-arrow sampler | 3/2048 | 3/2048 | Collision |
| Auxiliary 16-arrow coherent average | 5/4096 | 1/4096 | Separates |

![Gap versus how much coherence survives](repair.png)

## What survives when the block is wider

* **Known B at each draw.** Sampled.alignedBlind only needs equality of the two lists of (g,B). Any B determined by the classical transcript works, even if it varies with the experiment.
* **Same split, either side.** Sampled.split shows complementary charges are equal on each path from the vacuum. Sampled.conserved preserves both charges under operations confined to a closed segment. For repeated use of either side with charges fixed along each path, Sampled.collapse replaces all sampled labels by the XOR of their X and Y coordinates. The charges may differ between the ket and bra. Sampled.stableBlind proves blindness without reading either charge. [stable.json](stable.json) checks the 64 abstract choices of the aggregate coordinates and the two pairs of charges. Of these, 28 satisfy the endpoint and lift survival equations. Every survivor has S = 0.
* **Even with changing hidden charges.** Sampled.single rules out one sample of any width after lift averaging. Sampled.sameAxis rules out an entire sequence in a single cyclic subgroup. The obstruction uses ΔD as well as ΔΦ.
* **General circuit test.** For each matched pair retain its common signed weight w after clearing rational denominators and removing the twist and lift signs. Sum both lift values without dividing by two. Sampled.gap, contrast and exactTest show that the untwisted score minus the twisted score equals four times the sum of w over pairs with F = 0 and R = 1. An exact scalar score recovers the bit if and only if that signed sum is nonzero. This includes cancellations between pairs. The Lean weighted theorem uses integer coefficients. The pointwise obstruction applies with arbitrary common weights.

The remaining possibility in the broader grammar requires hidden B differences on overlapping or rearranged cuts, more than one quotient direction, and net uncancelled weight. For instance the closed forward offset words 1100 and 1111 both shift the seam by one on a one-step turn, but B is respectively 1 and 0. This only exhibits the failure of a premise. It does not give a detector. The exploratory [hunt.py](hunt.py) looked for varying signs with two cyclic segment turns, noncrossing cups and caps, no extra central shifts and selected quotient representatives at widths 4, 6 and 8. It found none in its restricted loop test. A width-10 search was stopped before completion. No result in this report relies on that search.

## Checks and reproduction

[Classical.lean](Classical.lean) includes the previous standalone proof through namespace Address. The new work starts at namespace Sampled. [Probe.lean](Probe.lean) uses the guarded source modules. Both ran as single files under Lean 4.36.0 with -j1 -DwarningAsError=true. The [main log](classical.txt) and [guarded log](probe.txt) cover 423 and 22 theorems respectively, including inherited results. The audit admits only propext, Classical.choice and Quot.sound. No build or native decision shortcut was used.

Both pinned engines were invoked on 13 matching recovery problems. [cases.json](cases.json) names the cases in order. [request.json](request.json) encodes observed equalities by integer IDs, [expected.json](expected.json) pins the core result and [checked.json](checked.json) records the checked response. The local inputs and responses are local0 through local12 and answer0 through answer12. The core digest is `c52dd898f44631e696a9b54328399112fe07841517943af5634e9ed6a8d0e610`. A native minimum of one counts one additional scalar probe on the stated menu. The all-depth result comes from Lean. The abstract sign tests deliberately enlarge the realizable record. They are separate from the exact cup probabilities.

From this directory, run `bash audit.sh` for the recorded checks, or `bash replay.sh` for the full single-file and native replay. The latter uses the frozen inputs, pre-existing Lean imports, macOS graphics frameworks, Node and Python 3 with its standard library. It regenerates only study artifacts here. [guard.sh](guard.sh) checks the earlier manifests and [source hashes](sources.sha256). The run includes [104 previous fixtures](fixtures.log).

## What the record forced

For the sampled pair no adaptive finite-depth experiment in the stated calculus distinguishes the two bulks without a common calibrated lift. This includes fully recorded feedback, unknown but fixed lift, averaging over the two lifts, and an unmeasured spectator. A fixed split preserving its two charges remains blind even with wider segments and hidden charges.

## What it did NOT force

The explicit collision is (C76, lift 0) against (untwisted, lift 1) for the full profile, with a second collision after swapping lifts. For mixed pair turns alone both lifts already give 3/512 in either bulk. The identification assumes identical common processing, an ordinary quantum trace and genuine classical sampling. It does not cover an external calibrated phase reference, general coherent bypasses, arbitrary wider overlapping returns with changing hidden B, or every possible measurement of a fusion 2-category.

## Exact minimum repair

There is no finite number of classical reuses that suffices. In the orthogonal pointer family of the original mixed turn, one unresolved pair joining {j,−j} and {k,−k} is necessary and sufficient. Address.criterion, Address.onePair and Sampled.minimum certify the minimum. Identifying j and k before the environment records which alternative occurred gives a probability gap of 1/1024. Of 4,140 pointer partitions, 2,446 separate. One coherent local use and four live wires realize the repair. This prices surviving pairs and exact probability records. It supplies no finite-shot certainty or universal lower bound on a continuous coherence amplitude.

## Next foundational reduction

Allow wider overlapping addresses, hide the exchange offsets inside each active block, and let the cut move without revealing B. Test physical realizability of a nonzero signed mass in Sampled.exactTest. A candidate has to mix quotient directions and break both charge stability and agreement of the weighted B residues. Merely changing the classical feedback policy cannot achieve that on the original pair.
