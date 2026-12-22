# Where can the dual live?

[Open the interactive replay](duals.html) · [Lean source](Probe.lean) · [Kernel output](check.log) · [Exact replay](replay.py) · [Rank certificate](rank.json)

An interaction can produce a charge representing its actor's **updated** coordinate test. When the output does that, it opens no contact. A bystander can instead become the witness while a new contact opens. Neither possibility supplies an arbitrary missing functional. Even the complete paired system admits opposite continuations from one and the same state.

## Assumptions and target

This is a self-audit of the implication suggested by [the identity study](../identity/RESULT.md), SHA-256 b8c5850b39837f76e6533ab271ae01e3f874e2fc206d57349f673e146ee01be6. The bare words charge and otherness do not specify a vector space, a basis or a dynamics. To test inevitability I grant the previous model, including its substantial additional structure.

* The original space V has eight independent binary basis charges, masks 1,2,4,8,16,32,64,128. Slots are numbered 0 through 7. A mask encodes a sum of basis vectors, bit zero first. Their symmetric alternating bilinear comparison B has rows G = [102,121,193,130,34,211,167,108].
* A positive comparison permits either direction. In a → b the only write is v_b ← v_b + v_a. Addition is XOR. A fresh contact was zero before the write and one afterward. Forward handoff uses b as actor on such a contact. A reverse handoff uses b as target again.
* In any current basis the coordinate λ_i is the linear test with λ_i(v_j) = δ_ij. A witness is a charge w satisfying B(w,x) = λ_i(x) **for every x in V**. Membership in the span, physical presence at a slot and generation by legal operations are distinct requirements. A witness at a current slot must have exactly one positive comparison among the eight, at i.
* The internal record of x is its eight comparisons Gx with the initial basis. Allowed further observations include comparisons with arbitrary internal sums, adaptive choices based on past comparison results and all common exchange continuations. Raw coordinates and tests on external charges are additional observations. A calculation on the whole graph is also distinct from an exchange acting at a pair.

## What can be generated

A change of basis gives λ_a ← λ_a + λ_b, with all other λ fixed. Evaluating on the new basis proves the formula, as formalized in [Dual.update](../identity/Dual.lean). Write K for the silent subspace, the radical of B. Here K = {0,69,187,254}. A test λ has an internal representative exactly when it vanishes on K. Necessity follows by evaluating at a silent charge. Conversely the profile map has rank six and its image is contained in the six-dimensional space of tests vanishing on K, hence equals it. Each represented test has four lifts.

Define s_i = (λ_i(69), λ_i(187)). An action replaces s_a by s_a + s_b. Two equal nonzero restrictions can therefore cancel, making a previously unavailable **new question** representable. No internal sum can ever represent a fixed test that sees K. The induction in Witness.silent even allows retaining both inputs at every step. From the seed, that generous closure reaches 144 charges and 36 comparison profiles. Unrestricted sums have 64 profiles. On the 168-step mixed cycle every s_i is nonzero in every frame. All 1,344 corresponding coordinate requests fail even with unrestricted sums. This count concerns occurrences, with repetitions.

### Three sharply different outcomes

| Actions from the same seed | What happens |
|---|---|
| 1 → 3, then 3 → 5 | The first action opens 3–5. The second makes 10 + 32 = 42 at slot 5. Its profile has mask 40, precisely the new λ₃. The old mask 8 saw 187 and was impossible. The output sees only 3. |
| 1 → 5 | The new λ₁ has mask 34. Slot 4 already carries 16, which now sees only 1. A new contact 5–3 opens, with both orientations legal. |
| 0 → 1, 1 → 2, 2 → 3 | The new contact 3–6 admits two different closed futures, even with all dual carriers supplied and updated. |

For the output to represent any coordinate it must represent the actor's. Indeed it still sees a. It isolates a exactly when a and the old b agreed on every outsider, since the new comparison with each outsider is the XOR of those two answers. In particular **every fresh edge excludes an exact coordinate witness at either endpoint**. If b–k opens, then a–k was positive, a–b stays positive and b–k is now positive. Both b and k have at least two neighbors. This argument is local and independent of dimension or degeneracy. It does not prohibit a bystander witness.

## A second comparison derived from the first

There is a distinguished alternating comparison on coordinate tests in this corank-two system. For any two tests take the determinant of their restrictions to K over the binary field.

    D(i,j) = s_i[0] s_j[1] + s_i[1] s_j[0]

Changing the basis of K leaves D unchanged because every invertible binary two-by-two matrix has determinant one. Equivalently, each test determines a charge r_i = s_i[1] · 69 + s_i[0] · 187 in K. For s_i nonzero this is the unique nonzero silent charge annihilated by λ_i. Then D(i,j) = λ_j(r_i). This is a canonical charge associated to the functional, with a crucial limitation. Its original comparison with every charge is zero. It cannot implement λ_i by B, and a legal positive exchange cannot output a radical charge because its output still sees its actor.

There is a second way to get D using the **current comparison graph alone**. Delete i and j. D(i,j) is the parity of perfect matchings on the six other slots. To see this, the six remaining vectors span a complement to K exactly when the two deleted coordinate tests separate K, or D(i,j) = 1. Such a complement inherits a nondegenerate comparison from V/K. Otherwise a nonzero radical vector remains. Hence the six-by-six principal determinant is D(i,j). In the binary determinant expansion fixed points vanish, and permutations with a cycle longer than two cancel in pairs by reversing the first such cycle in least-index order. The surviving transpositions are exactly perfect matchings. The replay checks 6,720 such comparisons over both cycles. This computation supplies no physical parity accumulator or firing rule.

In a nonzero pair of restrictions, D(i,j) = 1 exactly when the two restrictions differ. Equivalently their XOR stays nonzero. Thus throughout the mixed run the dual permission is precisely the condition that the actor's updated coordinate **remains unavailable internally**. This explains why all mirrored moves can pass while the internal witnesses never appear.

## Four exact recovery questions

Each result below uses [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) directly. In each case the admissible record must distinguish all inputs that differ in the specified target.

### 1. Answer one fixed missing test

For a linear target f on V and a comparison record Gx, Obelisk.recovery_iff_constant_on_fibres reduces recovery to f vanishing on K. Equal readings mean x + y belongs to K. If f(r) = 1 for some r in K, then 0 and r collide. A single supplied bit f(x) attains the bound by projection. One can realize it with one new direction p by extending B with B(p,x) = B(x,p) = f(x) and B(p,p) = 0. This specifies an external coupling and allows a degenerate extended form. It cannot supply an arbitrary other test. See Witness.testCriterion, Witness.missingTest and Witness.testBit.

### 2. Recover all coordinates of an arbitrary original charge

All four members of K share one profile. Every translate x + K is another four-element fibre. Every internal comparison with any sum factors through this profile. Bilinearity preserves equality of comparison transcripts along common exchanges, including choices based only on preceding answers. Consequently one added Boolean observation cannot suffice. An added record works exactly when it separates each such fibre.

Two bits attain the bound. Take bit 0 and bit 1 of x. They separate K and hence every translate. In an alternating extension let the ninth charge read bit 0, the tenth read bit 1, and give the added pair comparison one. This last choice is supplied. The rows are [358,633,193,130,34,211,167,108,513,258]. For the old profile m and low two bits packed as t, XOR the entries at set bits of m + 256t in [510,581,995,641,609,597,951,589,69,254]. The result is x. Witness.decodeAll checks every input. At least two added binary directions are needed since the comparisons on K from any one extra direction span at most one test. The displayed inverse also supplies physical representatives for every coordinate as vectors in the larger space.

With the two additional seeds and permission to retain intermediate charges, even positive comparisons suffice to synthesize eight witnesses relative to the original frame. The [derivation tree](derivations.json) gives 47 terms including the ten inputs. No external seed is available in the original task. In this enlarged regime the short word (0 → 1, 2 → 1, 6 → 1) twice closes with six reverse handoffs, including the mirrored updates below. The replay checks both the constructed relative witnesses and the first eight full inverse columns.

### 3. Physically mirror every action on the specified 168-step run

This stronger test supplies eight coexisting witness charges d_i in **one** alternating space W extending V. Require B(d_i,v_j) = δ_ij. At a → b also require the same positive-contact rule to permit d_b → d_a and update d_a ← d_a + d_b. Pairing the two operations, maintaining the carriers and forbidding other writes between paired states are supplied choices. The pairings remain correct by the coordinate update. This tests a specific realization, allowing no reselection of lifts between actions.

Let D initially denote the unknown eight-by-eight alternating Gram matrix of the d_i. Each required mirrored permission is one linear equation in its 28 upper triangular entries. If the two current duals have coefficient masks u,v in the initial dual frame, the coefficient of D_ij is u_i v_j + u_j v_i. The right side is one. Witness.forcesAllPairs builds the first 31 equations directly from the actions and checks 28 explicit XOR combinations giving the 28 unit rows. Hence there is at most one solution. The determinant rule above passes all 168 guards and updates by bilinearity, so it is the solution. Its initial rows are [254,69,187,69,69,69,187,69].

The full comparison matrix and its inverse are

    M = [ G  I ]       N = [ D  I ]
        [ I  D ]           [ I  G ]

Their product is the identity because GD = DG = 0 in characteristic two. For coefficient words z of the sixteen carriers, the target Mz is their full comparison profile. If two different words gave the same physical sum in W they would have identical profiles, contradicting recovery with N. By Obelisk.recovery_iff_constant_on_fibres the physical sum map permits this target exactly when injective. Hence it must support 65,536 different sums, requiring at least 16 binary dimensions, eight beyond V. The argument uses formal linear combinations to test independence, with no reachability assumption about all those sums. Taking W with the sixteen standard basis vectors and form M attains the bound. N decodes the profiles. The native replay uses a single comparison table.

The eight extra directions are forced **only** for this fixed trace and this physical implementation. Evaluating D from the graph needs no extra vector space. The two-direction example suffices for the different six-step word. Requiring the same next contact to be fresh in both mirrored frames is even stronger and impossible. A new primal edge must touch b and a new dual edge must touch a. The only shared candidate is a–b, which was already positive.

### 4. Predict the next orientation at the common fork

In the same sixteen-dimensional realization start both closed words with 0 → 1, 1 → 2, 2 → 3. Every primal vector, every dual vector, the entire prefix and the newly opened contact 3–6 agree. Both runs use every original slot in both roles. The [72-action word](forward.json) continues 3 → 6 and has zero reverse handoffs. The [168-action word](states.json) continues 6 → 3 and has 24. Each returns both ordered frames exactly. Every next primal contact is newly opened, including across the seam. Every mirrored action is positive.

Take these two admissible completions as inputs and the next oriented action as target. By Obelisk.recovery_iff_constant_on_fibres the complete paired state fails, and any supplement succeeds exactly when it separates the two completions. One Boolean attains the bound, decoding true as 3 → 6 and false as 6 → 3. This is a prediction cost on two specified futures. Reading the chosen future would supply that bit. No rule deriving the choice from the common past was found, and neither orientation is compulsory under these conditions.

## Verification and limits

* **Lean kernel.** Run `bash check.sh` here. The script uses Lean 4.36.0, one job, warnings as errors, the shared read-only cache, and a temporary copy of [Supply](../self-supply/Probe.lean) for the guarded crossing and exchange audit. Every new theorem prints its axioms. The induction, triangle, concrete cases, exact kernel, recovery statements, trace checks, linear-equation certificate and inverse on basis columns are checked. General linear extension from columns, dimension counting, the perfect-matching proof and identification of the comparison structure are written deductions.
* **Replays.** Run `python3 -B replay.py`. The native engine checks the [ten-dimensional request](two-request.json) and [sixteen-dimensional request](eight-request.json) with saved [first](two-receipt.json) and [second](eight-receipt.json) receipts. [Replay output](replay.log) records both SHA-256 values. Python independently checks reachable closures, constraints, all 65,536 inverse evaluations, matching parities and trajectories. The [input](../identity/trace.json) remains unchanged.
* **Visualization.** Run `python3 -B build.py` to embed the verified trajectories. The HTML opens offline. The [browser test](browser-check.cjs) uses Playwright Core and Chromium and compares each displayed transition to the replay. The circular layout is schematic.
* **Scope.** The earlier identity claim about a changing coordinate survives. Inferring an available witness or compulsory forward use from it fails. The project primitives and guarded crossing result do not supply the binary preparation, paired action rule or temporal obligation. Ahmet Seven studies related binary transvection orbits. [Original paper](https://arxiv.org/abs/math/0303098). No external classification theorem enters the proof. This is a focused self-audit, with no claim of priority.
