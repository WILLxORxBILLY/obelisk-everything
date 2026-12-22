# An unlabelled boundary measurement for C76

**Two copies of one free boundary object suffice.** Take the vacuum space of the square. Keep the vectors on which moving any endomorphism from the first copy to the second has no effect. The dimension is **6 for zero and 2 for C76**. Return the bit “dimension below 4”. No simple line is selected, identified, enumerated or compared with a supplied character in this procedure.

There are two real obstructions. An adversary who supplies only anonymous simples can stay in a common cyclic subgroup forever. And ordinary vacuum dimensions of the free preparation collide at **every** length. The positive result uses an extra operation on the two copies. We count exact categorical readings. We do not equate a rank with a single-shot measurement of an unknown quantum state.

![Which closures can distinguish C76](comparison.png)

[Kernel calculation](Regular.lean) · [Guarded connection](Probe.lean) · [Full path replay](verify.py) · [Results](verify.txt) · [Matrix data](paths.json)

## Boundary, assumptions and records

Use the previous two-site object in the nonidentity central crossing of a gauged quaternion graph in Q₈ × C₂. For the representative take H = Q₈ × 0, crossing the extra generator and L = ⟨i⟩. The two sites are the cosets of L. The operation is vertical composition of 1-endomorphisms of this object. The target is the bulk bit b, zero or C76. The selection of a boundary block remains supplied. We remove the old power to request exchange support at either site.

* **Anonymous simple source.** Supplies any hidden invertible simple, with reuse, word composition and vacuum tests. Even a collection of names for arbitrary inputs can all refer to rotations. Both multiplication laws literally agree on that subgroup. In the prior coordinates the nonidentity r (label 1) returns exactly at multiples of four on both sides. This remains true under arbitrary lengths and adaptive queries. See Regular.trapped and hidden. For iid draws with full support there is positive probability of this transcript at every finite horizon. Under the extra promise of a uniform fresh simple reused twice per shot, the square closes with probability 3/4 or 1/4. Nine independent such shots have majority error 6413/131072. An unknown sampling law can put all weight on r.
* **Free preparation.** At one seed site take one basis vector to each of the two destinations, and freely transport both. The seed can be either site. Simultaneous relabelling leaves offsets and the multiplier unchanged. Every slot of the resulting matrix R has dimension four. There is no filtering of a slot. This supplies a reducible object and its boundary endomorphisms. The record without insertions consists of ordinary vacuum multiplicities for all positive powers. We also test cyclic permutations of the directed paths with the literal permutation of their factors.
* **Additional closure.** Read the trace on the vacuum of the projector enforcing equality of the two actions of End(R). It can be defined from the endomorphism algebra without diagonalizing it. This is a stronger capability than preparing R and reading ordinary powers. In the finite model it is attained by one shared average. We count copies, exact scalar readings and final bits separately. The four terms in the average are internal to the contraction. No gate synthesis or noise guarantee is assumed.

## Derivation directly from the boundary multiplier

The coordinates in this section describe the computation. They need not be exposed as labels in the output. Write x,y for quaternion parity bits along i,j. For g,a in Q₈ and e the difference between the two sites, put

    β(e,g,a) = b e x(g) x(a)   in F₂.

Regular.wall identifies twice this bit in quarter turns with the difference of the guarded module decorations. CosetTransport.wall_input derives the crossing, and multiplier gives this difference for all three choices of axis in the rotated chart. Probe.all_tables uses reduce_all and table_of for all four graph embeddings, all three axes and every admissible rational decoration. The representative computation below uses the reduced chart. Changing the common site cochain multiplies each entry by an endpoint ratio. In a closed path these ratios telescope. The finite replay separately uses the actual unreduced decorations.

Take seed zero and label a basis of R[p,q] by all arrows a with y(a)=p. Left transport g sends a to ga with sign (−1)^β(e,g,a), where e=p⊕q. This is the free projective regular action given by the boundary multiplier. The actuator does not query b. The sign is part of the transport of the prepared object. Regular.free_row and projective check support and composition.

For h in L, right translation B_h takes a to ah with sign (−1)^β(e,a,h). It intertwines the left transports. Any endomorphism preserves the slots. Its coefficient from a to a′ in the same slot is its seed coefficient from 1 to a⁻¹a′ times the right translation sign. Hence the four B_h restricted to each offset span all endomorphisms of that offset. Regular.natural, expansion, spans and translations check this argument. Working in integer signed matrices suffices for the trace and the generator equations. Extending those equations linearly to complex coefficients is an ordinary scalar extension.

A length-two closed path has arrows (a,c). The middle site is y(c), and both offsets are e=y(a)⊕y(c). The two projective signs cancel in the composition law. The simultaneous left action is free. Its invariant vectors have one unrestricted coefficient for each d=a⁻¹c at the slice a=1. Regular.extend, unique and vacuum prove both directions. On this eight-dimensional space use the pullback convention for matrices. Acting by B_h in the first slot and the actual inverse of B_h in the second gives

    (T_h v)(d) = (−1)^[b y(d) x(h)] v(h⁻¹ d h⁻¹).

In particular the inverse sign is evaluated at the preimage, not by simply replacing h with h⁻¹ in the phase. Regular.descend and intertwine prove this formula on every path. Both offsets agree, so testing every endomorphism on the two slots is equivalent to requiring T_h v=v for all h. This removes any need for the apparatus to select an offset. The slot equations are linear in the endomorphism. In particular one can contract with the dual tensor for the regular trace pairing on End(R). In the offset basis its duals are B_h⁻¹/4 restricted to the same offset. Products with a nonidentity shift have zero regular trace and the identity of each offset has trace four. Summing the two offsets on a closed path gives exactly the shared average. This basis-free trace-pairing interpretation is a written deduction.

The T_h form an ordinary action. T₁ and T₋₁ are the identity. Tᵢ and T₋ᵢ coincide and square to the identity. Thus P = Σ_h T_h / 4 = (1+Tᵢ)/2 is a projector. Regular.projector and mean clear the denominators. The matrix has two rank-one averaging blocks on {1,−1} and {i,−i}. On the four remaining relative arrows the eigenvalue is one for zero and zero for C76. Its trace is exactly 6 or 2. This also recovers the old total of self-dual simple lines, computed here entirely in the arrow basis.

![Shared projector in the eight relative-arrow coordinates](slice.png)

## How much of the operation is essential?

Ordinary powers count all closed sequences of n arrows. Left translation is free on the first arrow, so the identity is the only contributing group element. Its sign is positive. The normalized trace is 8ⁿ/8. Regular.free_trace and plain prove this for every n ≥ 1, with the Lean index n−1.

Even cyclic reordering cannot separate in the signed path convention. For a term fixed by a translation g followed by a rotation, the multiset of directed edges (a,c) is invariant under simultaneous left multiplication by g. The edge weight is β(e,g,a). Mark its contribution when a is in the negative half of the quaternion chart. The XOR of the mark here and the mark after g² equals the edge weight. Indeed, when x(g)=1, g²=−1 and toggles that half. Otherwise the weight vanishes. The two mark totals agree by permutation invariance. Regular.rotate_blind proves this for any invariant list of edges. Applying it to the fixed terms of a cyclic permutation is the trace argument. No extra pivotal phase or general 10j observable is included.

For insertions write M_b(n,m) for the vacuum trace with B_{iⁿ} on copy one and B_{iᵐ}⁻¹ on copy two. Both axes run through 0,1,2,3.

    zero                       C76
    8  0  0  0                 8  0  0  0
    0  4  0  4                 0 -4  0  4
    0  0  8  0                 0  0  8  0
    0  4  0  4                 0  4  0 -4

In a fixed chart any integer coefficient array c gives difference **8(c₁₁+c₃₃)**. This is necessary and sufficient by Regular.response and detects_iff. It covers rational weights by clearing denominators. Unlinked powers may be appended. The first row and first column are blind. Either odd diagonal works, while subtracting the two fails. Even a word of one-copy translations on a single R acts trivially on its vacuum since the unique closed slot has zero offset and constant invariant coefficient. These are bounds for these readings, with no claim about every possible one-copy experiment.

Rephase B_h by z_h on each offset. Only entries (1,3) and (3,1) can change. Their contributions become 4(c₁₃ z + c₃₁ z⁻¹) with z the relative phase on the fixed-site offset. All diagonal terms are invariant. Comparing z = 1, −1 and the imaginary unit proves that **the scalar itself is phase independent iff c₁₃=c₃₁=0**. Regular.phase_free and immune check necessity and the vanishing of the formal variable coefficients. The identification with arbitrary unit complex numbers uses z⁻¹ = conjugate(z). For an invariant scalar to detect, the additional condition is c₁₁+c₃₃ ≠ 0. Independent uniform insertion averages instead yield 2 and 1 in the displayed chart. With relative phase −1 on the untwisted side both yield 1. See independent_collision. This rules out treating that calibrated result as universal.

## Checks and scope

* [Regular.lean](Regular.lean) works with signed integral matrices. Theorems sew, intrinsic, equalizer and image_balanced connect equality under arbitrary linear combinations of the seed endomorphisms to the projector. [Probe.lean](Probe.lean) imports Obelisk and the guarded gauging separation, and uses memory_iff for the two possible future probe types. [Kernel log](regular.txt) and [guard log](probe.txt) include all axiom audits. Only propext, Classical.choice and Quot.sound are permitted.
* [verify.py](verify.py) builds the free entries from the parent Fiber prism without calling a simple-line enumerator. Right phases and inverse phases come from the two actual site decorations. It sums the fixed-path contributions in integer residues for 4096th roots and only then compares previous totals. It checks all 4 graphs × 8 boundary coordinates × 3 axes × 2 twists. A separate central-sector extension has 2 crossings × 3 axes × 2 stabilizer decorations × 2 twists. That 16-line result is numerical here. For the four displayed representatives the replay also checks the slice matrix, projector square and every insertion pair. [paths.json](paths.json) stores fixed terms as first arrow, second arrow, closing translation and phase numerator. Numerator matrices are divided by the order of the stabilizer. The old sixteenth-order tables are used only as controls.
* [Checked native receipt](checked.json) and [local recovery](recovery.json) verify the binary readouts. The native suite takes two eight-column blocks for the 16 insertion pairs, separating odd and even first slots. It also tests each shared average. It is separate from the Lean lower bound. The numerical replay checks ordinary and rotated traces through length five and the all-length edge identity. The interface test compares both sectors and all displayed signed matrices.
* Run `bash replay.sh` here for single-file Lean 4.36.0 with one worker and warnings as errors, axiom audits, the previous 19 fixtures and three additional controls, the exact Python replay, checked native engine, UI check and hash checks. No build or output library is used. [Source hashes](sources.sha256) and [manifest](SHA256SUMS) pin inputs and results. The figures can be regenerated on macOS by running `python3 -B figure.py`. This is a finite module-endomorphism calculation beyond the object product in the local Lin–Wang–Zheng theorem. It assumes access to the indicated closure and does not establish a hardware implementation.

## 1. What the record forced

The two-site free object has the same ordinary vacuum multiplicities in both theories. The equal-action subspace of its square has different dimensions. Both claims hold without controlling exchange support. Once the extra bit is read it determines all future responses in the stated two-theory model.

## 2. What it did NOT force

Repeated r, or any history of rotations, collides. Free powers and their cyclic permutations collide. Independent insertion averages can collide under rephasing. The chosen boundary, free preparation, reuse and endomorphism contraction are supplied. An anonymous simple source need not supply the free object. Full rank access need not follow from a sample of a vacuum outcome.

## 3. Exact minimum repair

Zero additional bits fail. Any sufficient refinement must distinguish the two points of the ordinary-record fibre. One bit from the shared two-copy projection attains the bound. Within the stated translation-insertion tests a single occupied slot cannot detect, and two suffice. Invariant linear readings have exactly the two coefficient conditions above. Regular.minimum and repair use Obelisk.recovery_iff_constant_on_fibres.

## 4. Next foundational reduction

Remove the endomorphism contraction itself. Given only free induction, composition, duality and specified evaluation and coevaluation maps, can a closed diagram implement the equal-action projection without an independent endomorphism-algebra gate? Ordinary powers and literal cyclic rotations already fail at all lengths. A positive answer needs a construction from those maps. A negative answer needs a proof for that larger diagram language.
