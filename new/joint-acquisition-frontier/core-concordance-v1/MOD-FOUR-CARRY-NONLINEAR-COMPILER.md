# Core concordance XXXIV — exact reversible mod-four carry compiler and nonlinear gate tariff

2027-01-02. This replaces another supplied layer of the recent result: the center isometry of XXVIII–XXIX can be compiled into a binary low/high update whose nonlinear part comes from the *actual* native transvection and elementary integer carry. The result gives a sharp **one-layer shared product complexity** for each installed charged axis, not a claim about unrestricted circuits, physical gates, or general P/NP complexity. The previous query advantages/obstructions in XXX–XXXIII remain separate.

## 1. Universal low/high update formula

Work in the hyperbolic coordinates used in XXVIII, with d even, J interchanging the two halves. Let s be a nonsingular native charge axis and L=Js its linear comparison covector. Thus the actual binary native F18 turn is T_s x=x+s L(x). Let G be **any** mod-four orthogonal lift of that grade transformation, including our XXVIII repaired lifts.

Write G = I + s L^T + 2R over Z/4, using binary representatives of s,L and R. A center object, whose two binary digits were derived via fusion carry, is x+2z. The updated low digit is x'=T_s x. The updated high digit is exactly

    z'_i = (T_s z)_i + (R x)_i + s_i [q_L(x)+x_i L(x)],  over F2
    q_L(x) = Σ_{j<k} L_j L_k x_j x_k.

Proof: G(x+2z) mod4 has linear part from R and T_s z. The remaining integer expression on each row is x_i+s_i Σ_j L_j x_j. Its carry bit equals s_i times [floor(Σ L_j x_j/2) mod2 + x_i L(x)]. The parity of floor(N/2) equals binom(N,2) mod2 for a nonnegative integer N, giving the displayed q_L. Nothing depends on a hidden transition table or a Hilbert-space distribution. The gauge-specific lift changes only R, while the genuinely nonlinear carry law is fixed by the native s,L.

This is a concrete deterministic Markov state update for the center carrier. It supplies the algebraic transition of the clean label interface, not a proof of phase-clean physical delivery. XXXII's stable unknown phase obstruction still applies to an arbitrary physical realization.

## 2. Exact nonlinear product tariff (restricted but sharp)

Allow free binary linear operations and shared one-layer products of arbitrary binary linear forms. Count the distinct AND products needed by a straight-line implementation of this low/high update. Later outputs may use any linear combination of these products, not extra nonlinear stages. Let S=support(s), H=support(L), h=|S|=|H|. Charged means Q(s)=1, so S∩H nonempty (the intersection actually has cardinality twice an odd number). Denote e=1 if S=H and 0 otherwise. Then:

    minimum shared linear-form products = h−1−e + floor((h−1)/2).

Proof. Represent the quadratic part of a Boolean product of linear forms by its alternating coefficient matrix, a decomposable wedge, ignoring linear diagonal squares (which cost no products). The required nonlinear output forms at the active coordinates are

    Q_i = q_L + e_i wedge L,  i in S,

with the Boolean linear term x_i included separately when i in H. Choose i0∈S∩H. Differences Q_i+Q_i0 are L wedge (e_i+e_i0). The even combinations of coordinate vectors supported on S have dimension h−1; wedge with L has one-dimensional kernel on this space iff L lies there, i.e. H=S (equal cardinalities and even h). Thus the dimension of the difference space is h−1−e.

Project alternating forms to the quotient by the line L in the linear-form space. Each difference vanishes. The common projected base form Q_i0 is the complete-graph quadratic form on H without i0, because adding e_i0 wedge L removes exactly the incident edges. Its matrix rank is 2 floor((h−1)/2). Since i0 occurs in L, the quotient map is injective on the span of H without i0; this rank is unchanged on the quotient.

Suppose k decomposable wedge generators span all Q_i. If their projected span has dimension r, it has a basis chosen from those projected decomposables. The common projected form, with rank 2 floor((h−1)/2), requires at least floor((h−1)/2) of them by rank subadditivity; so r≥floor((h−1)/2). The original span's kernel under projection has dimension at most k−r but contains the independent difference space of dimension h−1−e. This proves the stated lower bound, including the h=2 swap case where it is zero.

For attainment, symplectically eliminate Q_i0 itself, which has the same complete-graph rank, into exactly floor((h−1)/2) decomposable products. Add a basis of h−1−e products for the differences L wedge (e_i+e_i0). Express all desired Q_i by elimination in these shared products, restoring every Boolean diagonal as a linear term. R and T_s z enter only linearly. Each product can be computed and retained in a temporary bit, used by CNOT into appropriate high digits and uncomputed in a reversible implementation if the inputs are retained. Such uncomputation adds actual gate uses and scratch; the sharp theorem prices the stated shared-product computation, not the cost of globally in-place reversible circuit synthesis.

## 3. Actual installed E/U chart census and prior controller

Compute h in the actual hyperbolic center coordinates (c=B^T a,b), not the original unsigned coordinate tally or physical endpoint mask weights.

| axis | E h | U h | E product tariff | U product tariff |
|---:|---:|---:|---:|---:|
|1|7|7|9|9|
|2|4|4|4|4|
|3|9|9|12|12|
|4|9|11|12|15|
|5|6|6|7|7|
|6|6|8|7|10|
|7|9|7|12|9|
|8|6|4|7|4|
|9|10|10|13|13|
|10|5|7|6|9|
|11|4|6|4|7|
|12|7|9|9|12|
|13|8|6|10|7|
|14|8|8|10|10|
|15|8|6|10|7|
|16|8|6|10|7|

Each chart's 16 individual nonlinear costs sum to exactly **142**. This is not the XXV catalogue's 112-unit physical nullity price (different contract). The previous 203-pulse signed program from XXV gives 1,813 and 1,831 shared-product uses in E/U respectively if evaluated separately pulse by pulse with no cross-pulse reuse, an attained upper bound only for that program's center carry compilation. No optimality claim for the 203-pulse full computation or signed physical implementation.

Independent script takes the actual 32 mod-four matrices generated by XXIX, derives the linear correction R from each matrix, synthesizes all quadratic outputs using the optimal number of products, and verifies the complete low/high map against direct mod-four matrix multiplication on zero, all basis inputs, all basis-pair sums and 512 seeded arbitrary low inputs with nonzero randomized high carrier labels, per lift. **20,768 checked full transitions, all pass**, after fixing the linear Boolean diagonal x_i contribution when i∈H. This is polynomial exact arithmetic. No native runtime or hardware is claimed. The resulting gate masks and output XOR masks are in carry-receipt.json.

## 4. Why this is load-bearing rather than a detached circuit curiosity

The result ties the native F18 geometry to the actual computational substrate and the additional center phase record. The mod-four carry, which we earlier obtained from the fusion center, becomes an explicitly computed Boolean operation. Its genuine nonlinear degree is two regardless of gauge, with a sharp shared-product tariff rather than arbitrary hand-written transition tables. The same charge operand determines the grade transition, the cochain class, the information left in the fiber, and now the nonlinear carry cost. These are connected laws at distinct interfaces.

In [reducibility](https://github.com/WILLxORxBILLY/obelisk-everything/tree/0735aaabcf90e549eeddc977c720a7e0c41d1d96/new/discovery-feedback), the latest exact combined minimax is 25 operations and some added types reduce it to24 with their use explicitly priced. Here the conditional carry tariff can be used as a new resource axis when selecting allowed center operations, rather than charging only an abstract count of turns. [Native Arithmetic](https://github.com/WILLxORxBILLY/obelisk-everything/blob/64d66c44416c2962a80f2f14241051ec7bfaadcf/new/field-acquisition/PENALTY.md) proved an independent accumulated dimension penalty asymptotic to r. Our carry grows linearly with support h for each native transvection under the restricted Boolean layer; it does not equate dimension to support or prove an unrestricted complexity class result.

The latest [Papers 25](https://github.com/WILLxORxBILLY/obelisk-everything/tree/9eca16ac13b479956596329833822e3af921158d/new/correspondences/25) proves six contacts necessary and sufficient for a heralded coherent comparator trial in its stationary hidden-qubit model, success 1/17 and expected 70 contacts per delivered comparison. Failure is detected before touching the payload. That is a candidate for realizing an actual product gate in an appropriate protected encoding, not yet proof that every AND here has that exact contact price. We must prove the mapping to these classical Boolean linear-form products and return of actual source before multiplying costs. [Integration 34](https://github.com/WILLxORxBILLY/obelisk-everything/commit/4f8f4ffb5fa5bacd963b6026e313eb6ec48e1205) eliminates hidden writer rotations in its two-write memory task but leaves unrestricted 19–64 dimension unresolved. The carry compiler is an explicit restricted realization for a different task, not a resolution of that bracket.

The live act-identity and encounter individuation results are consistent with this scoping: the next relation state is a mathematical transformation even without a supplied elementary physical occurrence. No feed-forward compiler can establish an unobserved act solely by evaluating a formula.

Next: implement the explicit low/high carry map as a native .obl continuation program insofar as the native interpreter supports it, and test actual controlled signed/pair comparators against the exact mod-four transition, including the weak/phase-obscured controls from XXXII. Investigate joint E/U sharing of the nonlinear products under common original grade inputs, and optimize the tariff of a synthesized expanded coherent query menu (XXXIII). Do not conflate this restricted product minimum with exact unrestricted Boolean multiplicative complexity or actual T/Toffoli hardware cost.
