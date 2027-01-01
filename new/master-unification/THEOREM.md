# A signed shift can hide a counting problem in exact quantum memory

Two reversible systems agree in classical record count, uniform record entropy, individual shift costs, unphased carrier dimension, observable algebra dimension and worst output-generation rank. Their minimal **joint** signed carriers have dimensions **20 and 28**. With a Boolean circuit as selector, evaluating that dimension is #P-complete under polynomial-time metric reductions.

The missing datum is the group of commands fixing a whole future record, together with its relative phases. Applied to a nonlinear read on the historical compass the rule gives dimension six. The general calculation works for arbitrary finite free actions. The finite group representation ingredients are classical. The proposed contributions are the composed cost law, its quadratic specialization and the matched counting reduction. No claim of external priority. All mathematics beyond the 32 words is adjacent language. [Evidence](README.md) · [Source comparisons](SOURCES.md)

## 1. What is forced

### 1.1 Derive the record before pricing it

Take a nonempty finite ordered bank X, a finite group G acting on the left by reversible everywhere permitted commands, and a read f of finite alphabet. A generating menu suffices by finiteness. No intermediate measurements. Target after word g is f(gx), including the empty word. For a record S test

    S(x) = S(y)  ⇒  f(gx) = f(gy) for every g.

This is the original double perpendicular on bit columns of the attained readouts. Search ordered pairs lexicographically, then words by length and lexicographic order. In a fibre, a Boolean value is forced if attained alone, excluded if only its opposite occurs, ambiguous if both occur and unattained if neither occurs. Exhausting a budget is separate.

Start with f. Split each current class by the successor classes for all generators. Each strict refinement increases the class count, so at most |X|−|im f| strict rounds occur. Induction identifies equality at depth j with agreement on all words of length at most j. Stability extends this to all words. Thus the algorithm computes exactly

    π(x) = (f(gx))_{g∈G},      P = π(X).

It need not materialize G. The quotient action (g·p)(h)=p(hg) is reversible. Over an existing S the least unrestricted supplement alphabet is max_s |π(S⁻¹(s))|. Different profiles within one fibre need different symbols and each fibre can reuse numbered symbols. A formula on S alone never splits a collision. For a set of legal answers the one-step criterion would instead be nonempty intersection on each fibre, followed by common viability.

Put L=|P| and d=ceil(log₂ L). With all binary cuts available, pairs with differing profiles form a complete multipartite demand so d bits are optimal. Exactly 2^d−1 different nonzero difference words are necessary and sufficient even allowing wider covers. If v≠0 is absent, XOR projection with kernel {0,v} shortens a cover without increasing its report count. Iterate to saturation. With one profile the empty record suffices. Only now choose uniform counting. Each profile p has frequency N_p/|X| where N_p=|π⁻¹(p)|. Entropy is log₂|X| minus the frequency-weighted mean of log₂ N_p. This rate also follows by counting fixed-multiplicity strings via multinomial coefficients.

### 1.2 The extra quantum demand

Require the action on X to be **free**. Supply Hilbert basis |x⟩, arbitrary input density matrices and specified monomial unitaries

    U_g|x⟩ = λ(g,x)|gx⟩,    U_g U_h = ω(g,h) U_{gh},     U_e = I.

Here λ and the normalized scalar multiplier ω have modulus one. Associativity requires the cocycle identity. Supply sharp terminal tests of the f colours **and of the spectral projections of generating U**. In the examples the generators are Hermitian involutions. Their spectral readings ask a phase-sensitive question. Permission to issue commands alone does not supply that measurement.

Allow one CPTP encoding, fixed reversible operations on the encoded carrier and one chosen terminal test after any word with exact probabilities on every input. Count total Hilbert dimension D, charging classical flags. For generation alone the output is the full algebra state in direct-sum representation, multiplicities traced out.

**Orbit theorem.** For each orbit O of profiles choose p in O. Put K=Stab(p), n=|O| and N=N_p. Let r run over irreducible projective representations of K of multiplier ω restricted to K and a_r be their dimensions. There is one observable block per (O,r) with matrix size and physical multiplicity

    d_{O,r} = n a_r,          m_{O,r} = (N/|K|) a_r.

Consequently

    D = Σ_O n Σ_r a_r,        dim_C A = |G| L,
    Q = max_{O,r} d_{O,r}/m_{O,r} = |G| / min_p N_p.

At b≥1 copies and trace-distance tolerance 0≤ε<1 the worst attainable output requires minimum generating input rank max(1,ceil((1−ε)Q^b)). The phase cancels from Q. The same cancellation can fail for D.

**Proof.** The spectral projections generate command unitaries. Conjugate colour projections by words and multiply the ones corresponding to a profile. This gives its fibre projector E_p. Conversely each read is a sum of such projections. Covariance reduces products to the span of E_p U_g. Distinct (p,g) have disjoint matrix support by freeness and each is nonempty. Thus the dimension is |G|L.

Compress to one fibre. Exactly K survives between copies of E_p. Its free action splits the N points into N/|K| regular orbits. The basis U_k|x₀⟩ on each identifies the operators with twisted left multiplication. This proves faithfulness and counts regular copies. The finite complex twisted group algebra is a matrix direct sum by the unitary regular realization and finite-dimensional C*-structure. In the regular representation M_a acts on its a columns, giving multiplicity a and Σ a²=|K|. Choose transporters from p to each fibre of O. Restricted to E_p they give partial isometries V_i with V_i* V_j=δ_ij E_p. All corners are V_i (E_p A E_p) V_j*. This gives the claimed matrix amplification and orbit-stabilizer gives the ratio.

Let Φ be the unital CP adjoint of any exact encoder. Each requested sharp projection P has a carrier effect B with Φ(B)=P by equality on all states. Since 0≤B≤I,

    P = P² ≤ Φ(B²) ≤ Φ(B) = P.

In a Stinespring dilation Φ(X)=V*(X⊗I)V the equality forces (I−VV*)(B⊗I)V=0 by its squared norm. Thus B intertwines and Φ is multiplicative on the algebra generated by the effects. This gives a surjection of a carrier subalgebra onto A. Each simple summand of A needs at least one defining copy in the carrier. Conversely erase inter-sector coherences, trace out each multiplicity and keep the direct sum. Every U_g belongs to A and its representing matrices act unitarily for every word. This attains Σd_i. The inverse command undoes conjugation. The encoder need not be reversible.

For generation, input rank R gives sector rank at most R m_i by partial trace. Conversely partition each block's spectral decomposition into packets of at most m_i vectors and purify each packet into its multiplicity space, preserving its weight. Combine equal packet indices across blocks in a direct sum and sum the outer products. Only max_i ceil(rank σ_i/m_i) input vectors are needed. At b copies the maximum ratio is Q^b. A uniform target in a maximizing sector has at least 1−R/Q^b mass outside the achievable sector support, witnessed by a projector. Conversely truncate each normalized block to its R m_i largest eigenvalues and renormalize at fixed block weights, using product multiplicities. Lost fraction and trace distance are at most max(0,1−R/Q^b). Apply the packet construction. This is the earlier S1/block theorem specialized to these multiplicities. ∎

**Binary version.** For G elementary abelian let β give the commutator sign. If rank(β restricted to K)=2s_K then

    D = |G| Σ_O 2^(−s_K).

Rephase a basis to involutions, put the commutator in symplectic normal form and pair anticommuting generators. Each pair gives M₂, each radical generator two scalar choices. Products are independent by regularity. Thus a_r=2^s_K for all |K|/4^s_K blocks. This concerns a 2-cocycle. It does not detect every higher twist.

### 1.3 Explicit nonlinear family

Take all (x,t) with x=(a,b) in V=F₂^(2m), t one further bit, m≥1. Read f=t+q(x) with q=a·b, all additions binary. Let B be the polar of q. Permit translations in an h-dimensional subspace H of V, leaving t unchanged. This is a case action, distinct from the quantum realization. It can be implemented by fixed F18 actors on an affine bank. Choose coordinates with the first h vectors spanning H, embed the 2m+1 coordinates along the first members of hyperbolic pairs, add all dual members to the origin. The comparison with every first member is one throughout the bank, so its transvection is precisely its flip. Only the first h need be offered. Dual comparisons read back coordinates. This implementation uses 4m+2 dimensions, with supplied origin and stock. A specified displacement needs exactly its Hamming weight in the basis menu. See [native controls](native/README.md) for smaller constructions.

The empty read gives z=f. Comparing its result after k to z and the known q(k) forces u(k)=B(x,k). Each independent basis direction supplies one new bit. Thus

    π(x,t)(k)=z+q(k)+u(k),     (z,u) ∈ F₂ × H*.

All profiles occur equally, since B is nondegenerate and t is free. The force test first fails on equal z with differing u, repaired by exactly h additional bits, or exactly h further binary command queries even adaptively in the worst case when z is given. A persistent bank can walk to the basis positions, reading nondestructively and paying for the traversed flips. With resets to the origin between queries the outward and reverse cost is 2h flips. A single nonzero translation makes the future sign orthogonal to the constant and current sign under uniform counting. On their span the conditional-averaging F09 defect P−P U* P U P for translation U is the projector onto the current sign. Every such single defect has rank one regardless of h.

The label count is 2^(h+1), critical report count 2^(h+1)−1, uniform entropy h+1 and residual raw entropy 2m−h. There are 2^(2m−h) inputs per profile. For the explicit profile output in derivative coordinates the minimum number of shared ANDs with free affine operations is m. The upper bound computes the m products once. For the lower bound restrict a putative s-gate circuit successively so each product becomes affine, killing one nonconstant affine operand when necessary. The remaining affine subspace has dimension at least 2m+1−s and its direction space is isotropic for the polar of f. The latter has maximum isotropic dimension m+1, hence s≥m. This prices explicit output. An arbitrary free decoder changes the problem, as in [the joint mask result](history/MaskSigns.md).

**Quadratic price formula.** Let R=rad(B restricted to H), j=dim R and 2s=rank(β restricted to R). With sharp signed translation generators in the quantum service,

    D = 2^h (2^(j−s)+2^s),        Q = 2^(2h−2m).

In particular, for m=h even, compare a nondegenerate H with an isotropic H of the same dimension and commuting lifts. The former costs 2^(h+1), the latter 2^h(2^h+1), at identical classical entropy, critical width, explicit AND minimum, operator dimension and pure-input generation. The ratio is unbounded. On the isotropic H a full rank twist lowers the latter cost to 2^(1+3h/2) while retaining the same Q. Such signs exist by putting a triangular bilinear lift on each free orbit.

**Proof.** Translation by k sends (z,u) to (z+q(k)+u(k), u+B(k,−)|H). Thus the stabilizer is the kernel on R of the linear form ℓ=q|R+u|R. Each ℓ occurs on 2^(1+h−j) profiles and is invariant under translation. At zero it gives two orbits with K=R. Each nonzero ℓ gives a single orbit with K=ker ℓ. If ℓ is nonzero on rad(β|R), the hyperplane projects onto the full nondegenerate quotient so s_K=s. There are 2^j−2^(2s) such forms. The remaining 2^(2s)−1 nonzero forms give a hyperplane in that quotient and lose one pair, so s_K=s−1. At s=0 this last class is empty. Summing the weights proves D. The fibre size proves Q. Both are computable in polynomial bit time by binary elimination on explicit bases and forms. ∎

**The actual compass cut.** In the source convention, three off-diagonal readings −2Kᵢⱼ and two differences of diagonals are obtained by second derivatives of cosines. This uses calibrated geodesic deviation at one event, parallel initial velocities, orthonormal frames and proper time. In bivector order 01,02,03,23,31,12 impose R₂₅=−R₀₃−R₁₄ (zero based). Use rest, the three 5/4,3/4 boosts and (2,1,1,1) with the archived spatial frame. [The exact calculation](verify.py) gives consecutive ranks 5,10,14,17,19 and 20 with the rest trace (opposite sign to relative volume acceleration). The retained determinant is −9685512225/4194304. For any four independent directions as basis the three all-distinct pair entries give two independent Bianchi-compatible directions unseen by any corresponding tidal contraction. Scalar curvature adds a third angular null direction. Continuity of minors handles dependent quadruples. This proves the four-velocity bound under this protocol.

Take the last three inverse columns of [the retained matrix](data/compass.json) with binary coefficients (a,b,t). The first four observers recover none, the fifth reads a,b, the trace t. All 160 historical bits match. The added nonlinear read is **postprocessing after calibrated acquisition**, without any claim to obtain t from angles. The shifts operate on the encoded register. A constant scalar offset changes t while preserving every angle, so angle-only data cannot implement f. Each of the three raw columns is essential to compute f on this bank. With coordinate error bounded in absolute value by η, thresholding works uniformly for η<1/2. At η=1/2 two cases differing only in t can have identical reports. This bound uses the normalized retained entries, with no claim about detector noise before calibration.

| available shifts | least record | first failure of f alone | nonzero reports | bits | D | Q |
|---|---|---|---:|---:|---:|---:|
| none | f | none | 1 | 1 | 2 | 1/4 |
| a | f,b | rows 0 and 2 | 3 | 2 | 6 | 1 |
| a,b | f,b,a | rows 0 and 2, then 0 and 4 after b is kept | 7 | 3 | 8 | 4 |

Rows use binary abt from zero. For one shift, b=0 gives two fixed profiles, each splitting into two scalar sectors. For b=1 the profiles exchange, giving one M₂ block twice represented. Hence 4+2=6, a direct obstruction to a single Pauli-space power-of-two rule. The raw affine demand is different again. With only affine record bits on (a,b,t), every nonzero translation changes f somewhere, forcing all three bits already at horizon zero. The table permits a paid product.

### 1.4 Matched counting obstruction

**Construction.** Let F be a Boolean circuit with n explicit input wires x. Take all (x,y,b,t), where y,b,t each range over H=F₂², values 0,1,2,3 in binary. The command k adds k to b. Read

    f(x,y,b,t) = (x,y,z),      z = t + M_{F(x),y} b.

Use the following columns in order of images of 1 and 2. Equivalently R cycles 1→2→3→1 linearly, and L_y(k) is zero for k in {0,y}, y otherwise.

| y | A, F=0 | columns | B, F=1 | columns |
|---:|---|---|---|---|
| 0 | 0 | 0,0 | I | 1,2 |
| 1 | I | 1,2 | L₁ | 0,1 |
| 2 | R | 2,3 | L₂ | 2,0 |
| 3 | R² | 3,1 | L₃ | 3,3 |

On the case basis take U₁ flipping the low bit of b, U₂ flipping its high bit and multiplying by (−1) to the low bit of b. They square to identity and anticommute. The command action by conjugation is still the binary group. A supplied controlled order comparison detects the commutator −I in interference with identity. Comparing endpoints alone cannot. Use plain flips for the unsigned control.

**Discovery by collision repair.** First retain (x,z). For every k≠0 and either family the four values M_y k permute H. Thus all four successors z+M_y k occur behind each (x,z), equally often under counts. A repair needs at least four symbols even for one such continuation. Appending y is optimal and survives every continuation since (x,y,z) updates by adding M_y k to z. Alternatively one fixed nonzero displacement determines y given x, F and the calibration table. The earlier failure is not solved by learning some formula of (x,z). On the enlarged bank every profile has N=4. The coarse projection averaging over hidden y,b sends the translated z functions to their z-average at fixed x. The F09 defect on (x,z) is therefore identity on the three zero-mean contrasts per x and zero on constants per x, independently of F. It vanishes after repair. This calculation is on counted classical functions.

In [Joint.obl](Joint.obl), x=c is one bit and F(c)=c. The native axes B,D flip the two b coordinates. All c,y,b,t values are built on 14 ports. The reader evaluates the products as actual change and other terms. Comparing each shift difference against c gives least collisions (0,80), (0,96), (0,112). Jointly zero changes for k=1,2 force c=0. A nonzero change leaves both answers possible. Coarse successor collision (0,16) and repaired reversible reuse are checked on all 128 cases. [Receipt](logs/Joint.log). The all-size reduction uses the circuit description, never its exponentially long case listing.

**Counting theorem.** For a fixed x, the full profile count is 16. Across all x the uniform label entropy is n+4, the critical difference count 2^(n+4)−1 and the observable algebra dimension 64·2^n. All blocks have equal size and multiplicity within each block (d_i=m_i) so Q=1 for either sign convention and generation needs only rank one. For any single nonzero k, exactly one y has M_y k=0. That y has four fixed profiles costing 8 with the order-two command and the other three y each give two exchanges costing 4 per y. Thus any separately tested cyclic subgroup costs 20 per x. For k=3 one can rephase the product to a Hermitian involution.

For the whole group let K=ker M_y. The four z labels at y break into |K| orbits. Untwisted they cost 4|K|. Twisted they cost the same except at K=H where the single anticommuting pair halves this value. Hence the following table, in which a number before M denotes distinct simple blocks.

| family | kernel sizes | unsigned D | signed algebra | signed D |
|---|---|---:|---|---:|
| A | 4,1,1,1 | 28 | 4 M₂ ⊕ 3 M₄ | 20 |
| B | 1,2,2,2 | 28 | 12 M₂ ⊕ M₄ | 28 |

The input tag x is retained as an orthogonal sector. Summing gives

    D_unsigned(F) = 28·2^n,      D_signed(F) = 20·2^n + 8·#SAT(F).

In particular the maximum of the separate costs is attained for A and strictly insufficient for B. A request for every **labelled** transition table would reveal M and separate them. The equality is of the indicated costs and coarse response statistics. There is no equality of all experimental data.

**Uniform complexity.** Use an explicit topologically ordered Boolean circuit description, one node per input or gate, specifying the output node. Cost is standard bit time with an output tape. Give invalid encodings value zero. The wrapper is fixed, so mapping F to the experiment takes polynomial time. Subtract 20·2^n from the binary answer and shift right three places to recover #SAT. Counting assignments is #P-complete by the parsimonious circuit construction (unroll a polynomial-time verifier for its polynomial clock on a fixed-length witness). Conversely guess x and a five-bit integer j, accepting iff j<20+8F(x). Exactly D_signed(F) branches accept. This proves #P-completeness **on the wrapper family** under polynomial-time metric reductions with postprocessing. It gives no P versus NP separation.

The compiler may preserve F as an XOR/AND straight-line program. Replace NOT by XOR with one and OR by XOR of both inputs and their product. For one explicit schedule compute four indicators of y using four ANDs, gate each by c=F(x) and its complement using eight ANDs, and gate both linear output coordinates of every matrix by its indicator using 16 ANDs (including zero rows). XOR the contributions with t. This uses exactly 28 additional issued products in three layers with c ready and free affine operations, before optimization. Compute, copy and reverse uses at most twice the total in Toffoli gates with fresh work and free reversible affine operations. The circuit description assumes a constant one, operand sharing and permitted turns as in §1.3. There is no assumption of free synthesis of an optimal quantum compressor.

**Sharp missing statistic.** Per x let a count zero maps, b₁,b₂,b₃ count maps with the three possible one-dimensional kernels and e count invertibles. Individual fixed-selector counts are a+bᵢ. With these and the number of selectors fixed, changing a by Δ changes all bᵢ by −Δ and e by 2Δ. Thus D_unsigned is fixed and D_signed decreases by exactly 8Δ. Counting selectors fixed by both generators supplies precisely a. Its sum over x suffices and is necessary up to recoverable coding for the total price. At least three selectors are needed for ambiguity since one side must contain all three lines. Delete the common identity from the two families for equality at three. Four is minimal for a full binary selector bank. Two independent commands are minimal for a nonzero alternating sign. One joint yes/no test for simultaneous zero at y=0 separates the two tabulated families at specified x. The total price has 2^n+1 possible values as F varies, requiring n+1 fixed binary places. With F accessible only by evaluations the deterministic exact worst case is 2^n queries, by changing the last unread value. This oracle argument gives no circuit-input time lower bound.

## 2. What is supplied and what breaks without it

* If only terminal colours can be read, the algebra is diagonal on P. Measuring the profile and storing it orthogonally then permuting gives D=L. Any distinct profiles differ on a deterministic answer, forcing orthogonal supports. Already on two points with constant f and a swap, D=1 becomes D=2 when its sign is readable. One point cannot separate these demands.
* For nonfree actions some stabilizer representations can be absent. A singleton with a trivially acting order-two group and identity lift costs one. The regular formula would give two. Use only occurring irreducibles of the fibre representation and their actual multiplicities in the corner proof. See the [native gate example](branches/Feedback.md).
* With only basis inputs the signed shifts have zero expectation even after commands. A classical profile and a fair readout can match them. Full-state sharpness rules out that shortcut.
* A hidden hit log can destroy coherences even after restoring the work register. Neither a Boolean involution nor an orthogonality proof supplies a signed unitary. No space, energy per contact, clock period or law of occurrences follows.
* A stopped case and a case executing a shift twice agree at initial and final labels. In a finite transition graph with explicit idle edges, every maximal execution reaches a designated event iff its avoiding paths encounter neither an original terminal nor a directed cycle. A cycle can repeat forever, while a finite acyclic avoiding path must end or take an event. For forced recurrence impose the test from every reachable state. An enabled event alone cannot pass if indefinite idling remains possible.

## 3. Minimum repairs and costs

The comparison algorithm gives the coarsest quotient and exact supplement in §1.1. For the compass the installed b then a probes attain the supplements. Producing f from raw data costs one product. The four t=0 inputs have odd output XOR, ruling out an affine rewrite. No further products are needed to update the retained record for either basis flip. Absolute energy and latency remain unpriced without a physical law. Operator repair redesigns the original encoder. Already dephased data cannot generally be upgraded.

## 4. Next irreducible reduction

Suppose a word acts isometrically by |x⟩ ↦ λ_x |gx⟩|e_x⟩. Tracing work multiplies output matrix units by the environment Gram entries. Preserving a sharp signed shift on the output requires overlap one on every input pair whose images are connected by the shift after accounting for prescribed phases. Test the real and imaginary two-point superpositions for necessity. Linearity proves sufficiency. For the whole generating menu this means constant environment vectors on each raw command orbit in the matched phase convention. Between distinct orbits the demanded algebra is blind. This is weaker than global erasure. For fresh discarded environments, the per-step condition composes by induction on Heisenberg pullbacks.

**Target.** On the reciprocal F18 compiler, minimize reversible cleanup and retained environmental dimension subject to this orbit condition simultaneously for all logical commands and inverses. First test the nine hit classes of the placed Toffoli against each required orbit. With permanent inaccessible tags differing inside a required orbit the two-point witness rules out exact execution. With controllable tags a cleanup word must respect actual actor availability and authorized reads.
