# Obelisk from the foundations

**What survives a comparison, what must be kept for the next comparison, and what does it cost to build one object that can answer all of them?** Those are three distinct mathematical questions. The sessions repeatedly found that a solution to one can fail the next. The most useful reduction is an exact rule for when distinctions can be merged, followed by a calculation of the cost of putting the surviving distinctions in one system.

Here is a result of doing that calculation across the five sessions. In the 32-input star problem, 48 of the tests each need only six core coordinates. Two can cost **10, 12 or 14** together. Four always fit in 28. Exactly **2,400 sets of five require all 32**. The same formula gives the minimum Hilbert dimension of a faithful signed-word representation of the corresponding forced space. The two costs are linked by a proof below. The result concerns affine product factors with specified moments and an associated operator algebra. It supplies no unrestricted circuit lower bound.

[Try the 48 tests](Book.html#X2) · [Proof, all counts and circuit correction](Correction.md) · [From the first distinctions to the cone](Boundary.md) · [Source and checking method](Method.md)

## 1. Keep the direction of implication

“Positivity exists”, “two alternatives”, “there exist fields”, “it is just charge and otherness” and **“the dualities emerge”** occurred in different requests and corrections. T014 rejected attributing the stronger unique-other premise to the user. The statement “a positive instance exists” can hold on a singleton. A named other need not be available. A two-element object does emerge when one can distinguish empty from occupied subsets of an inhabited carrier. The binary object is then a quotient of possible observations. It is a mistake to transfer its cardinality back to the original carrier.

Write the two entries of a response table as bits. There are four responses. The exchange of arguments switches the two nonconstant tables, and that exchange followed by complementation switches the two constants. Each operation leaves the other's pair fixed. There is a charge, unique up to a unit when required to be odd under the constant exchange, proportional to the number of positive entries minus one. Averaging gives \(r+h-1\). Setting this to zero says the two constants balance. It also says the channel commutes with exchange, the fair input stays fair, and the radial and vertical setpoints coincide with the point itself. This is an exact bridge from counting to the two fields, under the empirical coordinate map.

In general the empirical point leaves one degree of freedom. A population consisting of half identities and half flips, and another of half of each constant, have the same central point. Apply the same sampled map twice. One population returns the input and the other loses it. The missing correlation is the count of tables positive in both entries. This one example already separates an instantaneous chart, a transition rule and a retained memory. [Derivation and entire counting fibre](Boundary.md) · [T001–T084](T/Chapter.md)

Three more structures can now enter independently.

* **Directions.** Realize the four responses on a projective line with the two specified projectivities. Three normalized points force the fourth at −1. The lifts exchange in opposite orders with a minus sign. Alternatively equal next-port probabilities within each sharp sector force a scalar anticommutator, and the unbiased case forces the minus sign. This operational proof leaves multiplicity free.
* **Positivity.** Compare a normalized positive form with its removable invariant share. The lifted square law gives \(4\det D=(1-h)^2-r^2\). A maximal removable share of \(1-r\) is the vertical setpoint. The radial setpoint fixes the level instead. Linearity under mixtures, the axis and swap make the meridian chart unique up to positive scale. A curved homogeneous counterexample survives when mixtures are omitted.
* **Composition.** A tensor product, a gluing rule for boundaries, a word in a group and a causal circuit each specify different legal composites. The phase, energy, access and timing rules have to be carried along. This is why the cone can have an operational realization, a response interpretation on two-forms and a fusion interpretation with different hypotheses.

[The complete boundary argument](Boundary.md) derives the projective, operational and quadratic routes, ports over different fields, the light cone, stabilizer entropy, Majorana records, dynamics and games. [The geometry synthesis](Weave-geometry.md) derives the sign lift, fusion, twists, boundaries and nonabelian tests, including where the extra identifications enter.

## 2. A reduction that works before choosing any algebra

Let X be the possible preparations and let a record r answer some questions about them. A target f can be recovered exactly from r precisely when
\[
r(x)=r(y)\ \Longrightarrow\ f(x)=f(y).
\]
Necessity follows by decoding. For sufficiency assign each attained value its unique answer. For many targets intersect the equivalence relations. To retain only what can be calculated separately from **either** of two records, take the equivalence generated by their union. The first operation keeps the distinctions that at least one test sees. The second keeps only distinctions neither source needs help to recover.

There is a useful preservation theorem behind these two operations. If Z is a state set acted on by commands and every record kernel is preserved by every command, intersections are preserved directly. A chain of equalities generating the union relation maps to another such chain, so the generated equivalence is preserved too. Both resulting quotients therefore carry commands. When commands may be refused, encode permission as a reply and include its effect in the trace. Discarding refusal can destroy this proof.

Given a present reply r and deterministic actions, the coarsest stable adequate equivalence is equality of all future replies \(r(wx)\), with w ranging over all allowed words, including the empty one. Prepending a command proves stability. An adequate machine that merged a distinguishable pair would have equal states just before producing different answers. Recording the class attains the bound. For adaptive policies reading only those replies, induction gives identical choices on equal histories. This controls **which** states can be separated. Selecting the shortest experiment or paying for a controller is a different optimization.

For one finite time law F, now require the quotient motion to be injective. Every equality \(F^k x=F^k y\) forces equality of the recorded initial states by cancellation. The union of these increasing kernels is itself an equivalence with injective quotient action. This gives the finest surviving reversible record. In T084 six shapes per phase reduce to two and then one while the nine phases keep advancing. Thus 54 states become 18 and then 9. One can keep the original shapes only by carrying additional history. In the opposite problem of implementing an irreversible step with a retained tag, distinct predecessors of each output need distinct tags. For many commands using one tag, color the graph of pairs ever merged by a command. This proves exactly why a largest-fibre bound can cease to suffice.

These statements connect **recovery, permission, future equivalence, irreversible loss and reversible simulation**. The equations also expose their limits. A compact sufficient record can be inaccessible to the agent who needs it. Even if accessible, the shortest distinguishing word need not support exact restoration. [Acquisition through implementation](Weave-record.md) includes propagation, matching lower bounds, seven noisy replies, quantum compression, formation and shared Boolean writes. [Port language and implementation](R/Chapter.md) covers the ternary law, substitution, evaluator obstruction, contextual silence, clean lowering, and the Rust, Swift and Lean evidence.

## 3. At the signed level the cost of combining questions becomes exact

For a word of binary directions \(v_1,\ldots,v_k\) with alternating comparison B, the external comparison against w is \(B(\sum v_i,w)\). Reversing the word interchanges every pair, giving sign exponent \(\sum_{i<j} B(v_i,v_j)\). Concatenating two histories adds their external profiles, and adds to their internal parities the further cross-term \(B(s_1,s_2)\). Thus external queries can lose internal order. Changing the lift can also change squares without changing B. The dihedral and quaternion choices witness this directly.

At eight ports, even subsets modulo complement leave six binary directions. A matching supplies a compatible half-dimensional space. The overlap of two matching spans is given by unions of alternating components, losing one dimension to complement. There are 30 bosonic maximal spaces and only 24 from the neutral matchings in the selected frame. Restriction to that frame would erase six boundaries. The positive and negative moves of the pairing model, the planar projection \(PQP=P/2\), the fusion equation \(N^2=1+\psi\) and the unbiased two-channel selection all lead to a square of two **with their respective normalization and closure assumptions**. The recurrence of that number is explained by the two channels and the normalized overlap, and the extra junction data determines which realizations are compatible.

### One theorem connecting circuit moments and quantum memory

Let V be a nonsingular alternating binary space of dimension n. For a subspace W put
\[
R=W\cap W^\perp,\quad h=\dim R,\quad 2q=\dim W-h.
\]
The following three constructions have a common numerical invariant.

| Required object | Sharp value |
|---|---:|
| Smallest nondegenerate subspace containing W | \(2q+2h\) binary dimensions |
| Smallest faithful complex representation of the full signed-word algebra on W | \(2^{q+h}\) Hilbert dimensions |
| Smallest affine product core for the moment tests below, with forced space W | \(2q+2h\) binary coordinates |

**Proof for the completion.** Split q unit-paired planes off W. What remains is R. In any nondegenerate extension each linear functional on R must be realized by pairing with some direction, since functionals extend to the full space and the form identifies vectors with covectors. W contributes none of those functionals. At least h new directions are necessary. In the orthogonal complement of the q planes choose partners pairing with a basis of R by the identity matrix. The resulting remaining block has matrix
\[
\begin{pmatrix}0&I_h\\I_h&C\end{pmatrix}.
\]
It is invertible regardless of C. This attains the bound inside V.

**Proof for the representation.** Use the complex twisted word algebra with independent word basis, and commutation given by B, as in C108. Rephase the generators to square to one. A radical basis gives h independent central signs. Their Fourier projectors are all nonzero because the word basis is independent. They divide the algebra into \(2^h\) sectors. Within each sector the q paired generators give q copies of X and Z. Their products span the full \(2^q\) by \(2^q\) matrix algebra by using diagonal projections and flips. The count \(2^h4^q=2^{\dim W}\) leaves no other blocks. A faithful representation needs every sector and at least one copy of each defining matrix representation. Taking exactly those copies attains \(2^{q+h}\). Fixing one central character, identifying central signs, or allowing only one state changes the question.

**Proof for the core.** Let the target Boolean table f have odd mass over the binary field. Write E for parity summation. Center affine readings and put \(H(u,v)=E_f[uv]\). Assume H nonsingular. For each plane test \(Q_i\) with normals \(a_i,b_i\), require \(E_f[Q_i]=E_f[Q_i u]=0\). Take B to be H and define
\[
N_i=\{u:H(u,a_i)=H(u,b_i)=0,\quad
E_f[Q_iuvw]=0\text{ for all affine }v,w\},\qquad
W=\sum_i N_i^\perp .
\]
Seek one invertible affine change of coordinates and a product \(F(x)G(y)\) with all planes using only x, matching the global moments through two and conditional moments through three. Each factor has odd mass. Centering kills cross pairs, so the two coordinate spaces are mutually perpendicular and nondegenerate. A centered tail term in a conditional cubic either occurs alone from the tail and has zero mean, or leaves at most one core argument and hence zero conditional core sum. The tail therefore lies in \(\bigcap_iN_i=W^\perp\). The core is a nondegenerate extension of W.

Conversely choose a minimum extension and marginalize f onto it by XOR over all other coordinates. This preserves every core-only test. On each symplectic tail pair use support 01, 10, 11. This has odd mass, zero first parities and pair parity one. Their product restores the missing global pair matrix and leaves the required mixed conditional terms zero. This attains the completion price. Thus
\[
\boxed{d_{\rm core}=\dim W+\dim\operatorname{rad} W
=2\log_2 D_{\rm faithful}.}
\]
The representation on the right is constructed from the measured alternating form. It is a mathematical realization of the same linear data. It does not presume the Boolean circuit is a quantum device.

### Why overlap can increase the bill

For two forced spaces U and W write \(h(A)=\dim\operatorname{rad}A\). The excess over separate prices is
\[
d(U+W)-d(U)-d(W)
=h(U+W)-h(U)-h(W)-\dim(U\cap W).
\]
The last term removes genuine overlap. The first three terms price the change in required partners. Orthogonal direct sums add. Two individually isotropic lines with nonzero pairing cost two each but cost only two together. Conversely a direction newly central in the sum can require an extra partner. The complete index of C108 sees the increase in algebra dimension, while the representation also sees the center. For one independent direction the radical goes up or down by one. In the former case the faithful register doubles. In the latter a classical sign acquires a conjugate operator at unchanged total dimension. Both steps have complete index two.

For the actual five-test example the forced dimensions are \(5,9,14,19,24\). The radical dimensions are \(1,1,2,3,8\). The core sizes are \(6,10,16,22,32\), so the associated faithful spaces have \(8,32,256,2048,65536\) levels. The last step adds five forced directions and also five required partners. **Eight independent directions remain invisible to every final contraction, yet no pair can be removed.** This is precisely the distinction between silence to a test and a factor one can detach.

The [corrected calculation](Correction.md) gives the masks, the full 24,176-plane distribution, an independent global cubic obstruction and the plane-by-plane exhaustion. [The common construction proof](Weave-proof.md) gives the small 49-point example and a second pair of matched controls. [Radical flags](../../obelisk-v7/research/v7/session-review-2026-12-16/Flags.md) and [the later source status](../../obelisk-v7/CONTINUE.md) give the general one-direction evolution.

## 4. What changes when observers must agree

For a finite group acting on sites by right multiplication, a sensor f has left stabilizer \(H=\{h:f(hz)=f(z)\ \forall z\}\). Equality through every right continuation is exactly equality of the cosets \(Hx\), by substituting \(z=xg\). If contexts may multiply also on the left, only the intersection of the conjugate stabilizers stays invisible. This is the connection from the Rust and Lean contextual test to the calibrated experiment. A new left frame can expose a distinction hidden from all right pulses.

For two observers with invisible subgroups H and K put \(D=H\cap K\), \(J=\langle H,K\rangle\). The joint answer is \(Dx\) and their greatest separately recoverable common answer is \(Jx\). These are the intersection and generated-equivalence rules from section 2 in a concrete form. Under uniform preparation, write \(\Delta=|J|/|HK|\). A single J-class contains \([J:D]\) attainable reply pairs out of \([J:H][J:K]\) possible marginal combinations. Thus \(1/\Delta\) is the attainable fraction. Counting uniform labels gives residual mutual information \(\log_2\Delta\). Uniform averaging first over K and then H places probability on HK, while full forgetting is uniform on J. Their worst trace distance is \(1-1/\Delta\), even with a reference system. The signed sum of the two averaging laws bounds it above, and a single site basis state attains it.

To **generate** those reports independently given a shared source, let b be the size of the largest Cartesian box of attainable tuples in the joint support \(\Omega\). In a uniform experiment with transitive coordinatewise symmetries, the exact Wyner cost is
\[
\min I(\text{reports};Z)=\log_2|\Omega|-\log_2 b .
\]
Each conditionally independent law given Z lives in a legal box. Thus its entropy is at most \(\log_2 b\). Translate a largest box by one common uniform group element and let observers draw independently inside their translated sides. Transitivity makes the result uniform. This proves attainment. The formula allows any number of observers. On even parity every proper marginal is uniform but every box is a point, so the common cost is \(n-1\) bits. With full-support noise the box test alone has zero power. The conditional bias product and convex-envelope calculation in [Governor](G/Chapter.md) gives the weighted C68 law and its transition instead.

The calibrated 48-site group gives three different tests of this theorem.

* The sign and named charge together separate all sites with independent local reports. Two sign frames also separate all sites, yet now the common signal has one bit, residual mutual information is \(\log_2(8/3)\), joint generation costs four bits and the two forgetting procedures differ by \(5/8\).
* Hold every subgroup order involved in the two-record calculation fixed. In two matched examples both residual informations are one bit and both errors are \(1/2\). Their largest boxes have areas eight and twelve, so their shared-source costs are \(\log_2 6\) and two bits. Counting dimensions and even the mutual information missed the arrangement of the admissible pairs.
* At the level of the installed law and receiver code, the 512 attainable pairs form two full \(16\times16\) blocks, each pair with three preimages. One bit is exactly the common information under the specified uniform sampling. The receiver code still needs five bits to predict every receiver trace.

[Group and channel proof](IndexTheorem.md) · [Matched controls](Weave-proof.md) · [All 1,225 ordered subgroup pairs](Book.html#X1)

## 5. The quantum and topological cases test the same temptation

A single Majorana pair reports one sign. Eight endpoints at fixed total parity have 64 operator directions. The identity and the 28 pair directions leave 35 quartics. Changing the sign of \(P_{01}P_{23}\) in the state leaves every individual pair mean unchanged while reversing the two-pair correlation. The difference is in the common kernel of the single tests. Granting a joint measurement shrinks that kernel. For a run of adjacent tests with scalar anticommutators the sandwich identity instead collapses every next probability to the latest sign and the chosen pair of ports. The distinction is the algebra of permitted records. Parity by itself gives no Markov guarantee.

The entropy problem asks for another quantitative relation. For the stated hopping H and definite-total-parity pure state, the target is \(n\ln2-S(B)\le n-\langle H\rangle\) in nats. The balanced reference converts the state calculation into an even-amplitude inequality. The heat-flow derivative of energy minus entropy deficit is \(-2Q\). Integration to the scalar limit is sufficient when the pointwise sign is available. Dropping the orientation of eigenspaces in an intermediate logarithm can break the bound used in that argument. The inherited written work reaches eight modes through estimates and finite certificates. The unrestricted higher-mode problem and the general mixed problem are separate. [A001–A019 and its counterexamples](G/Chapter.md) keep the hypotheses and failed strengthenings attached.

For the nonabelian twist in C76, restrictions to proper subgroups of the specified group can all be trivial while the four-cocycle pairs with a signed shuffle cycle to give \(-3/2\), nonzero modulo integers. This is a global witness. Inserting a central element and demanding one compatible junction table is stronger than asking for independent trivializations. The recorded seven-boundary test and three-boundary compatibility counts in the later fusion study concern the **glued boundary data**. A local restriction and a joint compatibility experiment ask different questions. C110 uses another particular operation, transgression of a three-cocycle on an elementary binary group. Its commutation form has even rank \(2q\), and the irreducible block has size \(2^q\). The flux index is \(4^q\). Here a central character is fixed. Section 3 demanded a faithful representation with every central character. This difference accounts for the extra factor \(2^h\) in the dimension there. [Twists, pairing, Majoranas and the precise hypotheses](Weave-geometry.md) · [December 17 corrected studies](../../obelisk-v7/ledgers/dec17.md)

## 6. Construct a machine and charge for the right operation

In Governor, equal service, recurrence, reciprocal participation and a continuing execution leave different selector families. For example 127 gives participation and ordered recurrence while missing the two specific observation conditions. With the selected 32 laws and allowed cyclic interventions the five-bit receiver code has reversible updates and a separating word. Every code is attainable. The Latin-square inverses explain why the same trace can nevertheless belong to sixteen different laws at unknown starts.

With an additional calibrated marker and the initial sample counted, early access to the current receiver permits six contacts. Using only earlier replies requires seven, and a fixed command schedule requires nine. Identification plus restoration of the actual site raises those costs to eight, ten and forty under the respective protocols. These numbers price contacts, including the advance in the return problem. They exclude cleaning a controller or building the marker. For shared command broadcast the 14-start collision cover sharpens the earlier 18-lane witness. Prices change once again if the question concerns a reusable bank of Boolean forecasts. Fixed pulses on the site have affine span seven including the constant. Five feedback steps already span all 48 dimensions. A bank growing by at most one direction per paid AND needs at least 41 new directions, and the recorded construction attains them.

[Prediction and formation](G/Chapter.md) · [Timing and broadcast](../grand-synthesis-1218-c/Calibration.md) · [Exact restoration](../grand-synthesis-1218-c/Return.md) · [Shared forecast costs](../grand-synthesis-1218-c/Construction.md)

Two further controls are valuable here. Under independent binary noise p, the seven-read problem on three bits has minimax success \((1-p)^7(1+7t+8t^2)\) for \(t=p/(1-p)\), \(0<p<1/2\). The bound counts possible correct leaves of **any** adaptive binary question tree. The attaining rule needs only individual coordinates. Additional tests need not improve the optimum. And the two historical counts of 56 have different causes. Three independent letters chosen from six signed probes yield 56 multiplicity patterns by stars and bars. On an eight-dimensional binary alternating space the equivariant operations producing a third nonzero profile in a distinct-input orbit number \(2^3(4^2-3^2)=56\). The first argument uses exchangeability of likelihood products, the second stabilizers of ordered pairs. Equality of counts gives no map respecting their operations. [Record proof](Weave-record.md) · [Both 56s, with the symmetry obstruction](R/Chapter.md)

## 7. From the event gate to the unresolved complexity question

Crossing two controlled signed generators returns the sign \((-1)^{ab}\). Under the explicit write convention this implements an AND. With constants, XOR and fan-out free, a program begins at the affine span \(V_0\) and adds \(V_{i+1}=V_i+\langle a_i b_i\rangle\) with both operands in \(V_i\). Topological order proves necessity, and choosing one new product per step gives the converse. A collection of targets must belong to the **same** final span. An encoder may instead present a small vector to a free decoder, provided the target is constant on that vector's fibres. The number of distinct target values alone forgets the steps needed to write the encoder.

A precise way to test a proposed final space U is to start at \(V_0\subseteq U\) and repeatedly adjoin all products of currently present forms that belong to U. Every legal intermediate stays in the iteration. Conversely one can add a basis of each layer's new directions by selecting actual products from the previous layer. Therefore minimizing \(\dim U-\dim V_0\) over spaces whose closure reaches the target gives the gate price. A small ambient span with failure of this generation test has no corresponding program. Even a tempting lower bound using the polar rank of the quadratic truncation fails. The Boolean reductions of a product of three affine forms give a rank-six quadratic part in only two gates, as shown in P017 and R022.

For the full activation template \(M=8\binom m3\), the highest squarefree coefficient is the parity of satisfying activation masks. Bit translations act on these masks. Every nontrivial orbit has even size and the only satisfiable fixed mask is empty. Thus the degree is M. Inlining a gate backward raises the multilinear degree bound by at most one. The four-variable case consequently requires at least 31 ANDs. At equality the operands and every prefix are tightly constrained. P047 uses modular dimension on compatible subspaces to force an intersection even with rank slack. On a four-cell word, a multiplier whose selected cells have even cardinality and zero XOR of four distinct labels must select none or all. Overlapping words force equal multiplier values on their common clusters. This reaches actual operands.

At the pinned cut the completed projection counts total **6,577,216 exclusions in 13,794,256 tested-family positions**, with 7,217,040 left in the two families. The all-bank implication has the inherited normalization and rank-five conditions. The ongoing P048 count is excluded. A projection exclusion is smaller in scope than eliminating a whole prefix type. The 31-gate rival from L123, repaired to shift 29, meets the pair tests and exceptional cancellation but fails two conditional cubics. For a stronger exclusion the global cubic centroid calculation kills all nontrivial affine product splittings without prescribing the plane. P026's nonlinear translation explains exactly where that argument ends. An arbitrary circuit may mix coordinates during its construction. The missing statement must apply to every such operand sequence.

The infinite question also has its own quantifiers. A fixed pair of distinct inputs is separated by a polynomial singleton test. For countably many tests let a sequence of opposite-answer pairs agree **eventually for each test**, with the threshold allowed to depend on the test. If every finite prefix fails to determine SAT, choose an opposite-SAT collision for that prefix. This produces the sequence. Conversely any finite determining panel defeats such a sequence by taking the largest threshold. Since polynomial-time tests are closed under a fixed finite Boolean decoder, the existence of the sequence is equivalent to failure of a polynomial SAT decision. The equivalence supplies neither that sequence for all prefixes nor a uniform polynomial decider. The 32-input calculation solves a restricted finite minimization problem.

[Exact force, graph gadgets, coefficients and translations](L/Chapter.md) · [Circuit derivations and the all-bank proof](P/Chapter.md) · [The corrected witness](Correction.md)

## 8. What remains after reduction

A comparison gives an answer. Equality across a specified menu gives a quotient. Composition determines which further answers that quotient must preserve. A signed lift retains internal structure that a bare comparison can miss. A common implementation has to realize all the answers using one set of available operations.

The calculable distinction is between **what can be forgotten** and **what can be detached**. The eight silent directions in the five-plane witness cannot be detached because every pairing among them vanishes. A compatible coordinate block needs partners. In the quantum word algebra those same directions are central signs that need separate sectors. In the group experiment, locally plausible answers cannot be generated independently unless they fit inside a legal product of replies. In the circuit problem, products witnessing different tests must be available in one ordered bank. The algebra of the particular model decides which common construction exists. This is where the five sessions constrain one another most sharply.

The book keeps all five derivation chapters, the three cross-readings, earlier worked experiments, the turn records, the complete C1–C110 text, historical formulations, guarded statements, full registered source modules and the compiled dependency graph available separately. [Evidence and coverage](Method.md) distinguishes source claims from new deductions and finite replays.
