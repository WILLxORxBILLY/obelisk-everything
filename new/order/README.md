# When is an actor compulsory?

[Interactive example](index.html) · [Passive and active equivalence](OrbitBridge.lean) · [Unavoidable actor](Pivot.lean) · [Unavoidable order](Precedence.lean) · [Recovery](OneTurn.lean) · [Verification](#verification)

**For a given net transformation, the smallest sets of passive probes that distinguish every positive actor pair are exactly the shortest lists of additional turns that remove all nonzero fixed profiles. Every order of a minimum set works.** The proof gives an exact criterion for an individual actor to be indispensable even among longer completions. A separate theorem identifies which precedences survive arbitrary repeated use of an independently readable pool.

This answers a conditional question. The primitives do not require the system to finish either task, make probes available, minimize length, hide its history or interpret a turn as a physical event. A successful passive observation can leave the original transformation untouched. What becomes compulsory depends on the required outcome and admitted interface in [F12](../active-existence/sources/spec/F12.md). No new primitive or scheduler is used.

## 1. The record left by a move

The [previous study](../orientation/README.md) used an ordered pair on one plane. Here U is any transformation preserving the entire finite binary comparison table B. All vector equations in the argument are on comparison rows, so the raw table can be degenerate. The [earlier geometry proof](../turn/Geometry.lean) makes U an invertible linear map on this quotient V. Write + for XOR.

    Δx = x + Ux            displacement of x
    W = image Δ           all attainable displacements
    F = kernel Δ          fixed profiles

The key identity B(Δx,y)=B(Ux,Δy) gives W = F⊥. For example, if an actor m lies outside W, there must be a fixed z with B(m,z)=1. [Residual.lean](Residual.lean) constructs a separating probe by eliminating the silent constraints one at a time.

For v in W, pick any x with Δx=v. Define

    s_U(u,v) = B(u,x).

**Exactly the probes u in W make this independent of the choice of x.** Two lifts differ by an element of F. On W, s is bilinear and

    s_U(u,v) + s_U(v,u) = B(u,v).

This follows by expanding the two displacements. It makes sense even when B restricted to W is degenerate. No inverse on the whole space is needed. [Lift.obl](Lift.obl) and [ChainOrder.obl](ChainOrder.obl) check the difference between a well-defined reading and a probe that can distinguish the lifts. The [earlier order study](sources/Order-is-the-sign.md) cites the relationship to the classical Wall form and treats the globally invertible displacement case. There is no claim of priority for that construction.

[Determine.lean](Determine.lean) proves an important converse. If W contains at least one positive pair, **W and just the answers on its positive pairs determine U on all profiles**. For a column v that hits w, knowing its readings at w and w+t recovers the reading at any t silent to v. Columns silent to the whole space W are themselves sums of two visible columns. Having recovered the form, each lift is determined modulo W⊥=F, exactly the ambiguity that disappears under Δ. This is a reconstruction result about net maps. Repeated or cancelling chronological histories can still agree.

## 2. When is the order locally readable?

At a target x with B(a,x)=1, the two candidate actors a and a+x exchange their roles. To test distinguishability, give one candidate, x, the supplied transformation U as a callable operation, and an optional bank H of named marks. Expressions may reuse inputs, apply U, `other`, `produce` and `turn`, and compare any two resulting profiles. Internal actor names of U and coordinate inspection are unavailable in this test. The language has other interfaces too.

[OrbitRead](OrbitRead.lean) and [OrbitMarks](OrbitMarks.lean) give the exact condition for every such reading to coincide. For all i ≥ 0 and m in H,

    B(x,Uⁱx) = 0
    B(x,Uⁱa) = B(a,Uⁱx)
    B(m,Uⁱx) = B(x,Uⁱm) = 0.

A failure supplies a separating comparison. Conversely the equations preserve the Gram table of all iterates under candidate exchange. Bilinearity extends agreement to sums. Both conditional constructors take matching branches because their comparisons agree. This handles arbitrary finite nesting.

[OrbitFixed](OrbitFixed.lean) proves that all positive candidate pairs can be distinguished exactly when **every nonzero fixed z is seen by some m in H**. One direction is immediate by taking x=z. For the converse, suppose a pair were hidden. The span of the orbit of x is silent to the marks and has no nonzero fixed element, so Δ is invertible there. In the finite space take a positive j such that Δʲx=x and Uʲa=a. The first two equations above give B(x,Δʲ⁻¹a)=B(a,Δʲ⁻¹x) by expansion. Moving j−1 displacements across the pairing using the key identity gives B(a,UΔʲ⁻¹x)=B(a,Δʲ⁻¹x). Adding gives B(a,x)=0, a contradiction. Lean uses finite repetition and cancellation on rows.

The result is separation for each candidate pair. It does not specify which of two distinguishable alternatives should be selected.

## 3. From a passive mark to an active turn

Now append the [F18](../active-existence/sources/spec/F18.md) turn Tₘ to the net transformation. Let N=TₘU. If m is outside W choose z fixed by U that hits m. Replacing an input y by y+z leaves Δy unchanged and toggles whether m hits Uy. Therefore the new displacement space consists exactly of W and m+W, the old form is unchanged on W, and

    Fix(N) = F ∩ m⊥.

It follows that the change removes exactly one dimension of fixed profiles. An actor already inside W cannot increase its dimension. More precisely, writing m=Δy gives

    Δ_N x = Δx + B(Δx,y)m.

If s_U(m,m)=1 the new space is the hyperplane s_U(·,m)=0 inside W. Otherwise it remains W. [Growth](Growth.lean) and [Pivot](Pivot.lean) prove the formulas. When W contains a positive pair, a nontrivial turn retains the old domain W and all its positive answers unchanged **if and only if m lies outside W**. If the domain remains exactly W, the reconstruction theorem rules out a different map having all the same answers. This is stronger than allowing a separate decoder with side information.

### The complete selection test

For a given available list H, all the following are equivalent.

1. Passive marks H let the local profile fragment separate every positive actor pair.
2. H hits every nonzero fixed profile.
3. Some subsequence of H used as turns leaves no nonzero fixed profile.
4. Some word from H, allowing repeats, does so.

Any successful word must hit each originally fixed z, since otherwise z survives the whole word. Conversely scan H in any order, retaining an actor when it sees a remaining fixed direction. The surviving fixed space is the intersection of the original fixed space with the silent sides of the scanned marks. Every retained step cuts its dimension by one. This constructs a shortest completion of length dim F. The lower bound follows because one mark supplies one linear reading on F. [Complete.lean](Complete.lean) proves the minimum by removing one pivot reading from a competitor at each step. [OrbitBridge.lean](OrbitBridge.lean) proves equivalence of the two minimum-list predicates and extraction of an optimal subsequence. The dimension formula is the corresponding linear algebra count.

For a sufficient pool H the following criteria are exact.

| Question | Test |
|---|---|
| Can m in H go first in a shortest completion? | m sees some fixed z, equivalently m is outside W. |
| Is m required somewhere in **every** successful word, even allowing repetitions? | Some fixed z is seen by m alone among the available actors. |
| Can an arbitrary redundant passive list be executed as-is? | No guarantee. Appending a sufficient list and its reverse restores the original map. |

The second criterion follows by applying the equivalence after removing m. These results concern specified profiles. Two distinct item names with the same profile still require a name-level test.

### A concrete case

Take B(a,b)=B(c,d)=1 with other independent pairs silent. Apply a, b, a+c in chronological order.

```text
x = other(a,b)
ac = other(a,c)
ua = turn(ac,turn(b,turn(a,a)))
ub = turn(ac,turn(b,turn(a,b)))
```

The map gives Ua=b+c, Ub=a, Uc=c, Ud=a+c+d. Only c is fixed among nonzero profiles. Its displacement space is span{a,b,c}. Consider the available pool a,b,a+c,d.

* At x=a+b, all candidate-only readings for a and b coincide. The full map still gives s_U(a,b)=0 and s_U(b,a)=1 via lifts a+d and a+b+d. A local expression cannot construct either lift without an additional input. See [OrbitProbe.obl](OrbitProbe.obl) and [LinksOrbit](LinksOrbit.lean).
* As a mark, d starts silent to both actors. B(d,Ua)=1 and B(d,Ub)=0. This one mark resolves every positive candidate ambiguity when combined with U. No change to the net map is required.
* As an actor, d alone in this pool hits c. **Every successful active completion contains d**, and d alone suffices. It is also the only possible nontrivial next turn in this pool that extends all old positive order readings on their old domain unchanged. The [example proofs](Nine.lean) check the fixed profiles and full completion. [LinksCollision](LinksCollision.lean) proves necessity for arbitrary words. If a+d is added to the pool, either d or a+d suffices.

## 4. What if the net transformation is already specified?

This is a separate problem from asking to reach any complete map. In an independently readable pool, any assignment of binary comparisons to its members can be obtained with some input. Suppose the specified net map has an implementation using each pool actor at most once. These assumptions are explicit.

[Chronology.lean](Chronology.lean) proves that the actors used are exactly the pool members in W. For two distinct used actors a,b, s_U(b,a) is 1 exactly when they hit and a was earlier. Indeed one can choose an input making just a act positively and compensating later hits by its initial readings. Its displacement is a. The value is independent of that lift.

All shortest implementations over the same pool are precisely those obtained by swapping adjacent silent actors. Every implementation includes every original actor. The shortest word is unique exactly when each consecutive pair hits. This is a theorem about an independent menu. Allowing other actors can create the [F19](../active-existence/sources/spec/F19.md) refactorizations from the [orientation study](../orientation/README.md).

**Even unrestricted repetitions leave exactly testable obligations.** Let xₐ and xᵦ be probes that hit just their respective actors in the pool. For a ≠ b, [Precedence.exact](Precedence.lean) proves

    B(xᵦ, xₐ + Uxₐ) = 1
    ⇔ every pool implementation contains some a before some b.

A nonzero bit needs no no-repeat assumption for the forward implication. Without such a precedence, the input stays unchanged until a occurs and no later b can leave its signature. Conversely, in a no-repeat witness L a M b R the bit is B(b,M(a)). If zero, conjugate the a turn through M, commute it past b, and expand back. The equal word L M b reverse(M) a M R has no a before b. If the no-repeat witness already avoids the requested precedence the converse is immediate.

In [TriangleOrder.obl](TriangleOrder.obl), a,b,c hit pairwise and an extra probe permits independent readings. The word abc is uniquely shortest. The longer word bcaba gives exactly the same transformation on every input. Some a before b and some b before c are both forced, yet **no a occurs before c** in bcaba. Different occurrences of b witness the two requirements. [LinksTriangle](LinksTriangle.lean) checks this without a search-length cutoff.

## 5. What can one unidentified turn erase?

Take the observation N to be the full net transformation, with the previous transformation hidden. The last change is either absent or one unknown turn. Since turns are involutions, the possible prior maps are Uₘ=TₘN. Include N itself in the candidate set. The F15 question gives the ordered positive pair (u,v) as input and requests the **earlier** answer s(u,v) wherever u,v belonged to that earlier displacement space. The decoder may depend on N. It need not tell whether an old question was defined. The test uses no actor tag and no retained trace.

[OneTurn.lean](OneTurn.lean) proves an exact recovery criterion. **A single decoder exists if and only if no distinct candidate maps have the same displacement space containing a positive pair.** Distinct means different on comparison rows.

Equal supports with a hit give necessity by reconstruction. For sufficiency compare each candidate to N. Strictly smaller and strictly larger supports agree with N on their common domain by the growth theorem applied in the appropriate direction. An equal support containing a hit must give N itself because no change was included as a possibility. Silent supports have no requested queries. Two different larger supports can intersect only inside the observed space, since each adds just one dimension. Thus all common answers agree. The zero-step possibility is essential to this argument. A record that includes actor labels or the full F20 trace is a different observation.

### Exact number of extra labels

Here is a counting consequence proved on paper from the preceding results. Its general cardinality argument is separate from the Lean proofs. The independent census checks every endpoint in dimensions two and four.

Allow all actors. Write W for the observed displacement space, r=dim W, n=dim V, Z for the number of m in W satisfying s_N(m,m)=0, including zero, and H=1 if W contains a positive pair, else 0. The least number of labels for a single encoder, before learning which old question will be asked, is

    L = 1 + H (Z−1) + [r<n] (2ʳ−1).

Here [r<n] is one if true and zero otherwise. The least fixed-width length is the ceiling of log₂ L. The encoder may know the prior history. A label is usable for two candidates precisely when all positive questions defined for both have the same answers.

* Each actor outside W adds its coset, giving an enlarged support. Different cosets share just W and their answers coincide there with N. Each coset contains 2ʳ actors. Distinct actors give distinct maps, since in the comparison quotient a nonidentity turn's one-dimensional displacement space identifies its unique nonzero actor. If the enlarged support contains a hit, all 2ʳ must have different labels by reconstruction. At least one such coset exists when 0<r<n, since any nonzero element of W has a positive partner, outside W if W is silent. When r=0 there is only one member per coset. Reuse the same palette across cosets.
* Inside W, the zero-square actors give exactly the Z maps with unchanged support. When H=1 each nonzero such actor conflicts with N and every larger candidate on some old question inside W. They also conflict pairwise. This costs Z−1 additional labels. When H=0 these candidates have no positive questions.
* The no-change case and every smaller support give restrictions of the observed answers. They can all share one label with one representative of each larger coset. This supplies the matching upper bound. For the lower bound take one largest conflicting coset together with the extra zero-square actors, or just the equal-support group when W=V.

### Nine indistinguishable endpoints

Use the four-dimensional example from section 3 as N. The final actor now ranges over all profiles. For m=d+w with w in W the eight previous maps TₘN have full displacement space. Reapplying m gives exactly N in each case. Their old answers at (c,d), (a+c,d), (b+c,d) produce all eight three-bit strings. [Collision.obl](Collision.obl) checks all eight, matching both the prior and final basis images.

The ninth prior map T_c N has support W and disagrees with every one of those eight at (a,b). [Nine.nine](Nine.lean) proves every two of the nine disagree on a jointly defined positive question. This is a lower bound for an arbitrary decoder. Here Z=2 with zero-square actors 0,c. The formula gives 9 labels. Four bits suffice even by recording the actor directly and using zero for no change. Three bits cannot work.

One can therefore preserve the entire moving comparison geometry and still lose prior order information in the net record. The result does not erase named traces or contradict [F22](../active-existence/sources/spec/F22.md), which depends on its chosen observation.

## Verification

| Native source | Judgments | Checked connection |
|---|---:|---|
| [Lift](Lift.obl) | 33 | Two orders with spectator profiles |
| [ChainOrder](ChainOrder.obl) | 43 | Six chronological orders and four net maps, including a displacement silent within its span |
| [TriangleOrder](TriangleOrder.obl) | 26 | Unique shortest word and a longer reversal |
| [OrbitProbe](OrbitProbe.obl) | 23 | Hidden role and one distinguishing mark |
| [Collision](Collision.obl) | 31 | Eight prior records and one common endpoint |

[Commands and exits](evidence/commands.log) · [Verification run](evidence/verification.log) · [Hashes](evidence/results.json) · [Audit](audit.py) · [Census](evidence/audit.json) · [Page test](evidence/page.log) · [Prior source receipts](sources/receipts.json)

All 156 native judgments passed. Every individually reversed control failed at exactly its index. All 94 prior orientation judgments matched. Lean 4.36.0 checked 166 new theorem reports, plus 217 reports from generated certificates. The raw certify commands exited 2 for the unavailable StandardComplexity dependency. The verifier removed exactly its unused import line and preserved both versions and logs. The isolated evaluator uses the collection's obelisk-core stand-in. This verifies the stated results with that dictionary. It does not certify the compiler or missing original dependency. The earlier OrderIsTheSign proof was checked unchanged with Lean 4.15.0, with 14 reports. No new proof uses a placeholder or adds an axiom. Reported dependencies are subsets of propext, Classical.choice and Quot.sound. Selection.lean and the old native order source are included as references and were not rebuilt in this run.

The independent Python audit rebuilt all 6 and 720 isometries on one and two planes, checked the passive criterion via orbit comparisons, computed active distances by breadth-first search, and examined 24 and 11,520 one-step candidates respectively. It computed actual conflicting pairs, found a clique and a proper coloring of matching size at every endpoint, and compared with the counting formula. In dimension four the minimum ranges from 1 to 13 labels. The page tests checked every pair of the nine witnesses and all four marks at widths of 360 and 1120 pixels. These finite checks are separate from the arbitrary-size proofs.

### Replay

The ZIP includes the unmodified orientation, turn, access, formation, active-existence and shared-boundary packages, including the [47 pinned build inputs](../shared-boundary/inputs.sha256). Base 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. Local supplement to archived research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa. No branch updates.

Use Python 3.12, Rust and Cargo 1.90.0 with locked crates accessible, Lean 4.36.0 on PATH and the separate Lean 4.15.0 binary. First follow the [orientation replay](../orientation/README.md#reproduce) through its verifier in the corresponding directories. This run reused the earlier builds and checked their proof source bytes. Use fresh output paths or substitute a common fresh root throughout. The final test uses Playwright and Chromium. From the unpacked order directory the commands below exited 0.

```sh
sha256sum -c MANIFEST.sha256
python -B verify.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/order/release /workspace/scratch/obelisk/access/release /workspace/scratch/obelisk/formation/release /workspace/scratch/obelisk/active-existence/release /workspace/scratch/obelisk/lean-4.15.0-linux/bin/lean /workspace/scratch/obelisk/turn/verified /workspace/scratch/obelisk/orientation/verified
python -B audit.py
python -B test_page.py /workspace/scratch/obelisk/order
```

