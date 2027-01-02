# Clean routing with a record of every contact

## 1. What is forced

The question is how to clean a program when the cleaning instructions themselves leave records. There are three different answers, depending on what enters the device. Everything outside the native scripts is mathematical metacommentary, with the [original register](../native/README.md) unchanged.

| Input and demand | Sharp answer under the record rule below |
|---|---|
| Historical routed compiler, any nonidentity word of its macros, even just its own sharp spectral read | Impossible. Every moved input has a unique transcript. |
| Any fixed F18 words, one varying input resident and all others constant and restored, full coherent logical gate | Only constant translations of that resident can be clean. The standard comb Toffoli is impossible. |
| Arbitrary pre-encoded clean bank, freely wired resident graph, full reversible menu on n≥3 bits | Exactly **2ⁿ−2 mutable residents**. This holds at unbounded grade dimension. The bound is attained in the historical rank-eight charged space with three named fixed actors. |

The second row is a necessary condition, not a claim that every translation is available on every bank. Under one binary coordinate per resident, an isolated pre-encoded Toffoli instead needs exactly n+1 residents. The proofs and the prices of loading these codes follow below.

### Cases, force and the recorder

The bank consists of all N=2ⁿ binary inputs in little-endian order. At command boundaries there is one distinct tuple E(x) of resident grades for each logical word x. Include every mutable work slot in that tuple. Additional fixed actors have input-independent values, and no data-dependent external selection is allowed. F18 updates one target z to z+B(a,z)a, using a fixed actor or another resident a which is left unchanged. B is binary alternating. There is one prescribed finite word for each command. Self turns are idle. Commands must compose and invert on E. The arbitrary-length menu consists of every NOT, CNOT and doubly controlled NOT on distinct wires.

At every issued slot leave a fresh unmodifiable bit B(a,z), including zero on a miss. The recorder also knows the public program and slot positions. No extra grade values are copied. A physical record of grade identity, an accessible old tag, or only a cumulative count is a different test. Compare x,y after a **common** requested word. A tag is safe for a protected pair if its values coincide. For full input coherence protect every pair. This is the force judgment that the constant reading covers the entire transcript, including every extension. More generally protect the edges of a specified read graph and take the connected closure. For a reachable basis permutation g the protected edges at the output must be pulled back by g.

The collision is a pair equal on the permitted public data with unequal irreversible transcript bits. No more computation can coarsen that partition. Thus a repair must precede the first irreversible split. In a conditional isometric model a clean output has form |x⟩ ↦ |g x⟩|eₓ⟩, with any prescribed phases included in the ideal ket. A sharp observable with nonzero entry between g x and g y requires inner product ⟨e_y,eₓ⟩=1 by the two real and imaginary superposition tests. Equal deterministic tags suffice if there is no other leakage or phase. This derivation imposes no Hilbert postulate on the initial comparison problem. In particular even the generator spectral tests alone connect the whole full-menu code through its bit flips after any given permutation.

### The invariant that prices cleanup

**Lemma.** On a set of cases with the same transcript, at every cut

    Z′(x) = M Z(x) + c

where Z is the column of resident grades, M is an invertible binary matrix mixing resident indices and c is an input-independent tuple. In particular the span in grade space of the resident differences between two such executions is unchanged. For each single linear probe ℓ on grades, the space of functions on the cases spanned by 1 and the columns ℓ(Zᵢ) is unchanged.

**Proof.** A miss does nothing. A hit by a fixed actor is a translation. A hit by a resident adds its row to another row. All are invertible and the inverse of each has the same difference rule. Compose them, then apply ℓ. There is no unrecorded conditional branch in this reduction. [Lean](Logged.lean) proves fixed-slot reversal, the span implication for every XOR-closed predicate and preservation of equality under any common linear projection. The binding of those fixed slots to a constant F18 transcript is the argument above. ∎

**One varying resident.** For a pair with the same trace the only incoming nonzero difference is δ. With helpers restored, the output has the same nonzero difference in the data slot. Thus the trace determines the net displacement. If all traces are equal this displacement is constant. Already x=0 and x with just the two controls set have unequal Toffoli displacements. For controls 2,0 and target 3 the first such pair is (0,5). An arbitrary nonlinear hidden decoder or multiple varying inputs invalidates this particular argument. On the original linear comb code the logical displacement is the target leaf plus parity leaf on one branch and zero on the other.

**Accessible old tags.** Suppose the new recorder starts only at the cleanup boundary, and each binary resident has the form A+bD for fixed A and common nonzero D. Let Y be retained output bits and H old, still accessible, audit bits. Demand a fixed clean value for every other bit and constant new hits. Then the exact condition with all-to-all wiring and the charged gates below is

    every Hᵢ is affine in Y on the admitted bank.

More generally the minimum number of remaining binary tag slots without demanding that they be safe to discard is

    rank(1,Y,H) − rank(1,Y),

with columns evaluated as functions on the bank. Apply the lemma to a probe with ℓ(D)=1. Conversely choose a basis of old tags modulo 1,Y. Permute those columns to the front, then subtract their combinations and the required affine functions of Y to clear all remaining tags. All these row operations can have constant hits. For full coherence any varying tag still needs protection. This theorem includes cleaners of arbitrary depth and permits extra initially constant slots. For an accessible copy of the placed gate panel (u,uv,ud,uc), the residual rank over its output bits is three. In output coordinates c′=c+uv,d′=d+uv the new terms are uv,ud′+uv,uc′+uv, independent modulo affine columns. A past inaccessible copy defeats cleanup even when the accessible version passes.

### The universal minimum

**Theorem.** With m mutable residents, including all restored helpers, clean commands for the full menu require m≥N−2. This bound is attained with q=1 residents and q=1 fixed actors from native production.

**Lower bound.** Pick a binary linear functional on grade space that distinguishes two code tuples at one resident. Such a functional exists by finite linear separation. It is a proof device, with no read right assumed. The span L of the constant and the m projected columns contains a nonconstant function and is invariant under pullback by every logical permutation generated, by the lemma and boundary restoration.

For n=3 a Toffoli is a single transposition, and affine conjugation moves it to any pair. For n≥4 the group includes every 3-cycle. Here is the elementary argument from [Feedback](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md). Build flips with k≤n−2 controls inductively. Flip a spare by the first k−1 controls, then flip the target by that spare times the last control and repeat both operations. The spare returns and the target toggles by the full product. At k=n−2 these are translations on affine planes. Affine conjugation supplies any plane and direction. Choose two planes meeting in one point using four independent directions. The square of the product is a 3-cycle as the disjoint transpositions outside the common triple cancel. Affine transformations carry that ordered triple to any other distinct triple.

For a nonconstant column function choose three arguments with two equal values and one different. Adding a 3-cycle translate leaves a weight-two function. Affine double transitivity supplies every weight-two function, spanning the even-weight space of dimension N−1. Therefore m+1≥dim L≥N−1. The argument is independent of the number of coordinates hidden in one grade and the number of inactive fixed actors. ∎
**Construction.** The [native production](LIFT.md) from the eight historical axes finds U=1, W=2, D=6 with B(U,W)=1 and D perpendicular to both. U, U+D, W, W+D, U+W have charge one. The notation + is XOR on masks. A binary slot r(b)=U+bD has values 1 and 7. Supply addressing, enough copies of the prepared slots and the three fixed actors W=2, W+D=4 and U+W=3.

* Flip b by acting with 2 then 4. Both hit.
* Add source bit s to a different target bit t. Act by 2 on the source, by the current source on the target, by 3 on the target and by 2 on the source. All hit. The source returns, the target is U+(s+t)D. A swap costs three such additions. Run inverse instructions in reverse order.

The [generated native program](generated/Binary.obl) calculates all four cases and each hit. Take one resident for every nonempty proper subset S of the n wires, holding the product x_S of its bits. The singleton entries give the ordinary logical read. The empty product is a declared constant. There are N−2 residents. For target t and controls C, |C|≤2, replace each entry with t∈S by

    x_S  ←  x_S + x_((S minus {t}) union C).

The right summand excludes t and never changes during this command. Repeated factors reduce by b²=b. Thus the rule updates the entire bank by the desired logical gate and restores the same encoding. All hit bits are one. No tag correction is needed. The construction uses 4(2^(n−1)−1) issued turns for a controlled command, two fewer for NOT. These are explicit upper bounds on time in the serial slot model. The exact minimum here is for the resident count. A bounded-degree connected bidirectional network can route by swaps with a separate travel cost. A particular restricted graph may need other resources. ∎

**Isolated Toffoli.** Under one binary bit per resident, store the original n bits and the controls' product, then add the latter to the target. For a lower bound n bits alone would occupy the full cube. A nonidentity affine permutation on that cube fixes at most half its points, since its fixed set solves linear equations. Toffoli fixes three quarters. Thus n+1 slots are sharp. This does not answer the multi-command problem, where later changes to the controls require a lawful update of the stored product.

**Leakage under reuse.** In any exact full-menu machine below N−2 residents some command has a nonconstant record. If that command has L≥2 classes, choose one representative per class. Orthogonal transcript copies give the [full-channel error bound](../branches/Feedback.md) 1−1/L. More strongly, **one fixed finite experiment** can force the maximum N classes. For any still-colliding pair, use a logical affine permutation moving them to a pair separated by that command, run the command, undo it and undo the permutation. The logical bank is restored. The permanent partition strictly refines, even if an earlier part already split the pair. Repeat with the updated partition, at most N−1 times. All choices are offline and independent of the unknown runtime input. This constructs a logical identity whose complete history identifies every input. The maximal full-channel half diamond loss with orthogonal logs and no other error is exactly 1−1/N, even against output-only recovery. This is a statement about one growing test menu. It is not a lower bound for every individual word.

## 2. What is supplied

The upper construction assumes a prepared nonlinear bank, reusable actors, a graph permitting the indicated interactions, fixed addresses, fresh publicly indexed record cells and commands actually issued in the prescribed order. A stopped prefix is admissible absent an additional progress law. Source identity of a grade copy is not inferred from value equality. Unrestricted choices of encoding at every gate boundary, hidden multiple states per input, analog operations, rewritable logs or an external conditional controller change the theorem. Under constant hits the logs can be input-independent even though they still record the number and order of acts. Distinguishing different command programs in a coherent control experiment is a separate service.

**The input cost cannot be omitted.** On a full Boolean bank the nonconstant proper monomials are independent modulo the constant by triangular subset inversion. At least N−2−n products are required to emit their values from raw input bits with free affine operations, since each product adds at most one column. Generate them in order of cardinality with one product for each nonsingleton. The bound is exact and applies to every minimum-resident code with freely linear scalar output coordinates, by the same projected dimension argument. No constant-transcript F18 preparation from an affine encoding can do this, however many fixed helpers it receives. If the raw state is an unknown coherent input, a classical product calculation and copying do not grant that loading operation.

## 3. Minimum repair on the actual routed word

The [compiler proof and native witness](native/README.md) are stronger for the historical macros. A nonidentity program always distinguishes each moved input from its own successor. It cannot preserve even the signed permutation's own spectral test under the stated full logging. In the four-wire placement the 82-turn trace has 12 labels. The ten-label safe quotient is implementable with an external unlogged product. Compiling that cleaner back to the same 82-turn library, with its own hits, **exposes all 16 inputs**. The first cleaner hit separates (0,8), and hit 9 reads the old changing tag on (5,13). The two forward words alone consume 164 slots. The [December result](december/Erasure.md) shows exactly what can be *selectively retained* if the recorder itself is changed. Restricting the record before it escapes and attempting to erase an inaccessible record afterward are distinct physical contracts.

For the full-menu pre-encoded construction, an issued slot with a perfect dedicated cell still writes one cell. T slots reserve T cells in this append-only model, with zero input entropy for the all-hit schedule. If writing the log is itself another logged physical instruction, requiring an additional distinct later instruction to record each one, no nonempty finite execution can finish. Its last instruction would require a later one. A simultaneous local recorder, an authorized unlogged sink or a different occurrence law is indispensable for that stronger semantics.

## 4. Next irreducible reduction

Replace the irreversible per-slot output by a reversible interaction with a specified finite recorder. Require actual source observability on selected cuts and a final safe record. Establish which allowed couplings can close the recorder using the same actors. The minimum-resident proof uses a fixed bit at each slot on every protected component. A recorder capable of later coherent cancellation removes precisely this premise. Its physical coupling and authorization must be priced before drawing conclusions about the original substrate.
