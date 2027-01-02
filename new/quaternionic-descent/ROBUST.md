# Noisy rigidity from a product of two nonsplit cells

[Integration 30](https://github.com/WILLxORxBILLY/obelisk-everything/tree/e37c88049b6289e2d25350993ea6556d6049fd6f/new/integration/report-30) derives a perfect hidden game and asks about unrestricted imperfect devices. Here is an explicit stability theorem, with a sequential entropy consequence and an [interferometric continuation](BYPASS.md). The coefficient is conservative. The point is a dimension-independent bound with **linear infidelity**. The proof uses pairs of hidden readings throughout. It constructs the isometries, including their signs.

### 1. What the test forces

Use the generated [bank](NATIVE.md). Positive production on the original eight profiles gives 120 actors. The first interacting pair 1,2 and first interacting singular pair 6,33 perpendicular to them span the first cell. Split off its perpendicular. As in Integration 30.1 the five nonzero singulars in each half are a simplex. Any four are independent and their sum over all five is zero. Edges are pair sums, exactly the ten actors per half. The set H of 100 hidden masks is the Cartesian product of the two edge lists, added across the split. All have q=0. The line list consists of triples x,y,x+y in H. They commute, with product sign (−1)^η(x,y) from [bank.py](bank.py).

Send Alice a uniform line and Bob a uniform one of its three masks, with no other incidence information. Demand three signs of the prescribed product and agreement on the queried sign. Use arbitrary finite separated real or complex measurements, arbitrary shared state with purification ψ, no communication or query leakage. Bad parity always loses, so locally remap every bad triple to a valid one. The bounds concern this corrected measurement. Use local projective dilations on common enlarged spaces with pure local ancillas. All questions can be dilated separately on those spaces by extending each measurement isometry to a unitary. No projectivity on the input support is assumed.

**Theorem.** If the loss is at most ε, there are local isometries V_A,V_B exposing one 16-dimensional system on each side. For V=V_A⊗V_B and Π the projector onto a standard maximally entangled pair on them tensored with unrestricted auxiliary space,

    ‖(I−Π)Vψ‖ ≤ 48√ε,                ‖ΠVψ‖² ≥ 1−2304ε.

There are fixed real matrices J_h on these factors with the original section. In root mean square over the Bob questions h,

    ‖V B_h ψ − J_h^(Bob) Vψ‖_rms ≤ 40√ε.

For Alice's marginal A_{L,h} compared to the same extracted Bob action the bound is 42√ε over incidences. Consequently on replacing Vψ on the right by a normalized projected vector, either tested side is within 110√ε of its own ideal action. The statement on observables concerns their action on the tested state. It specifies neither a post-measurement instrument nor the behavior off the state.

At zero error this independently extracts the full matrix factor, including both M₂(ℍ) subalgebras over the reals. Extracted matrices act on a single real 16-space, with no choice of imaginary axis. See [memory](MEMORY.md) for the scalar changes. Four entangled binary pairs in the complex model are forced by the tests. The conclusions need no particular dimension bound on the apparatus.

### 2. Pair geometry

For every grade g put F_g = {x∈H : x+g∈H}. Join x and u in this fiber when t=x+u belongs to H. This is a direct product of two ordinary graphs, with adjacency the tensor product. The following table gives one half, listing adjacency eigenvalues with multiplicities in parentheses.

| g in the half | Size | Degree | Spectrum |
|---|---:|---:|---|
| zero | 10 | 6 | 6, 1(4), −2(5) |
| charged | 6 | 3 | 3, 1, 0(2), −2(2) |
| nonzero singular | 6 | 4 | 4, 0(3), −2(2) |

These are the line graph of K₅, the triangular prism and the octahedron. For an edge g the admissible edges share just one endpoint with it. For a vertex g the admissible edges avoid it. In the latter case addition by g takes the opposite edge on the remaining four vertices. Thus the stabilizer of g acts transitively on F_g. The degree-normalized spectral gap of each product is **at least 5/9**. The largest possible second eigenvalue is the product of two −2/3 values.

Any F_g and F_k meet in at least nine positions. In one half, two different missing vertices leave three edges. A star-pair condition for an edge and a vertex exclusion leave at least three. Two edge conditions sharing an endpoint allow the edge between the two outer vertices and two from the common endpoint. Disjoint edge conditions allow four. Equal conditions and the unrestricted case are immediate. Multiplication gives nine. [Replay](robust.py) checks the spectra and all 65,536 intersections, with equality in 14,400 cases.

The product of the two vertex permutation groups acts transitively on incidences by permuting the two triangles and their matching. It preserves all unsigned choices used below. Reorientation of the section changes no norm bound. We use this symmetry for averaging **the error coefficients**, without symmetrizing the devices.

### 3. A two-line transport estimate

Write e_{L,h}=‖(A_{L,h}−B_h)ψ‖ and e=2√ε. The incidence RMS of e_{L,h} is at most e by the binary disagreement formula. All operators in a single Alice line are commuting reflections with the correct signed product. Use a representative A_h of least error for each h, so its RMS is also at most e. In fact any fixed choice with this RMS works.

Define for y=x+g

    N^B_{g,x} = (−1)^η(x,y) B_x B_y,      N^A_{g,x} = (−1)^η(x,y) A_x A_y.

The order matters. On an edge x,u of F_g let v=u+g. There are lines L=(x,u,t), M=(y,v,t). On ψ, convert B_x B_y into B_u B_v with the required sign as follows.

1. Replace B_y by A_{M,y}, then split the latter into A_{M,v} A_{M,t} with its line sign. Commute Alice past Bob.
2. Replace A_{M,t} on ψ by B_t. Now contract B_x B_t on ψ to signed B_u by transferring t then x to line L, using its exact product, then returning u.
3. Replace A_{M,v} on ψ by B_v after commuting it past B_u.

Only the six incidence errors of the two lines are charged, with repetitions allowed. Every substitution takes place on ψ behind an isometric prefix. The two signs multiply to (−1)^[η(x,y)+η(u,v)] by bilinearity and q(t)=0. For uniform g, uniform x in its fiber and uniform neighbor u, each charged incidence is uniform by symmetry. Thus the RMS edge difference of N^B ψ is at most 6e by Minkowski.

Let D_g be the mean of the N^B_{g,x} over x. Applying the ordinary graph Poincaré inequality componentwise gives

    rms ‖(N^B_{g,x}−D_g)ψ‖ ≤ 6e / √(2γ),      γ=5/9.

Indeed mean squared edge difference equals twice the normalized Laplacian form. The difference of two independent uniform choices in the same fiber therefore has RMS at most 6e/√γ. Both estimates average over uniform g. They also hold for adjoints, since taking adjoints exchanges x and x+g up to the fixed sign (−1)^q(g).

### 4. The extraction

Use a uniform slot i in 1,…,900, the least common multiple of the fiber sizes 36,60,100. For each g choose x(g,i) enumerating F_g equally often. On each party define the isometry

    V_D ξ = (1/√(256·900)) Σ_{g,i} |g,i⟩ N^D_{g,x(g,i)} ξ,       D=A,B.

For the pair of output labels (g,i),(k,j), choose an auxiliary uniform z∈F_g∩F_k. Replace the Bob pair (at k) by the one ending in z. This costs 6e/√γ on average in RMS because it acts on ψ before the commuting Alice pair. Conditional on k the new pair is uniform, independently of j, by averaging g and using the stabilizer of k. Now commute Bob to the left. Transfer the original Alice pair to its reversed Bob pair on ψ at cost 2e by moving the last letter first. Both letters are marginally uniform over H. Replace this adjoint pair by the adjoint of the pair ending in z, at cost 6e/√γ again.

The two central B_z factors cancel literally. The result is the signed Bob pair for k+g starting at k+z, multiplied by (−1)^[q(g)+η(k,g)]. This sign follows by multiplying J_k J_g*. Conditional on k+g that starting point is also uniform by stabilizer transitivity. Replace the pair by D_{k+g} at cost 6e/√(2γ). The target is independent of the auxiliary z. Orthogonality of the output labels turns the RMS bound into a vector estimate. Vψ is within

    (2 + 12/√γ + 6/√(2γ))e < 24e

of the vector with those same label weights and coefficients (−1)^[q(g)+η(k,g)]D_{k+g}ψ. Interpret strict inequalities involving e as non-strict at zero.

On either grade register let P_x be the transpose of right multiplication by J_x on the grade basis. Then (P_x f)(g)=(−1)^η(g,x) f(g+x) and P_x P_y=(−1)^η(x,y)P_{x+y}. The target vector is fixed by P_h⊗P_h for all h in H by direct substitution. These real symmetric generators span the full algebra under products since H+H is the whole grade space. Each side's regular model is sixteen copies of the real simple degree-16 module by matrix units. Use real orthogonal identifications making the two copies identical. In that basis a fixed vector has every coefficient matrix commuting with the entire simple algebra, hence is in the range of Π. Conversely the standard pair is fixed. Orthogonal projection now proves the state bound. Normalizing the projection costs at most √2 times the residual when measuring distance from the original unit vector (use any normalized target if the projection vanishes).

For Bob's operator estimate compare the coefficient N^B_{g,x} B_h with signed N^B_{g+h,x(g+h,i)}. Choose u uniformly in F_g∩F_{g+h}, independent of the slot. Put y=u+g. Transfer h to Alice's line (y,h,y+h), change the first pair to the one beginning at u, then contract B_y against that Alice marginal by transferring y and returning y+h. The three line charges together cost at most 3e. Change the resulting pair at g+h to its specified slot. Both changes cost at most 6e/√γ each, since averaging over uniform h in H gives the same independent uniform marginals within each fiber. This uses the permutation symmetry again. The sign is (−1)^η(g,h). Total cost (3+12/√γ)e is below 20e. The Alice conclusion follows by consistency, transpose on the maximally entangled pair and the state estimate.

### 5. Memory, entropy and the price of a write

Put d=min(1,2304ε). Any Schmidt-rank-r vector has squared overlap at most r/16 with a normalized vector in Π, by the largest Schmidt coefficient bound. Apply this across either local cut with purifying environment on the other side. The original local dimensions are at least ⌈16(1−d)⌉. More strongly the input entropy on either side obeys

    S ≥ max(0, 4 − 10d) bits.

Pad the squared Schmidt coefficients by zeros and group the sorted list in blocks of 16. Drop zero-mass blocks. Let w be a block mass and p its normalized list. Every target vector has its squared Schmidt coefficients repeated in groups of 16. Singular value trace inequality followed by Cauchy–Schwarz bounds the squared overlap by Σ w F(p) where F(p)=(Σ√p_j)²/16. For 0≤s≤4,

    s² ln(s²) − s² + 1 ≤ (10/3)(s−1)².

The ratio to (s−1)² is increasing, by Taylor's integral remainder since the second derivative 4+4 ln s increases. Use continuity at zero and one. At four its value is (16 ln16−15)/9 < 10/3. Take s=4√p_j and average. This yields 4−H(p) ≤ (20/(3 ln2))(1−√F(p)) ≤ 10(1−F(p)). Sum over blocks and retain the nonnegative entropy of the block index. Local dilations preserve input spectra.

The **order** of both the residual and the entropy loss is sharp. Take a nonzero singular g in one half and use the normalized pair with coefficient matrix (I+tJ_g)/(4√(1+t²)), 0<t<1. Keep the original measurements. Precisely 40 hidden masks anticommute with J_g (four incident edges times ten). Hence ε=(2/5)t²/(1+t²). The best extracted squared fidelity is exactly 1/(1+t²), by the same block bound and direct overlap. Entropy loss is 1−h₂(1/2+t/(1+t²)), asymptotic to 2t²/ln2. No uniform little-o improvement in ε for infidelity or entropy, or in √ε for vector distance, is possible.


Apply this to [Integration 30.3, Theorem 4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e37c88049b6289e2d25350993ea6556d6049fd6f/new/integration/report-30/03-price.md). Keep closed unitary writes, passive Bob, the specified history-independent requests and exact destination. Allow arbitrary imperfect incidence strategies. Even one fixed reachable history with game loss ≤ε gives the initial Alice entropy bound since each word preserves that spectrum. With T writes and L=1 or 2 destinations,

    D_A ≥ ⌈2^max(0,4−10d) (120L)^T⌉,           D_B ≥ ⌈16(1−d)⌉.

The argument also gives a noisy-service bound. Let return at equality be ≥p, false return ≤f, and r=(1+255f)/256 < p. The same lower bound holds with 120 replaced by 2^D₂(p‖r) where D₂ is binary relative entropy in bits. At every write pick a uniform grade x and destination independently and use an actor pair summing to x. In the guarded case choose a silent guard among 1,2,3 since the three hits sum to zero. Thus the command loads x for both prior vertices with one unitary. Conditional on a destination the 256 images ρ_x of the prior mean have the same entropy as that mean. Against their average, the equality test for x separates ≥p from ≤r. Data processing gives at least D₂(p‖r) bits of relative entropy per image. Averaging gives precisely the increment in mean entropy before adding the destination. Perfect destination readout makes the latter supports orthogonal, adding log₂ L. Telescope and bound by log₂ D_A. At p=1, f=1/225 the factor is 120.

In particular for T≥1 and the exact service (p=1, f=1/225), throughout the nonzero noise interval

    0 ≤ ε < min(1/36864, log₂(N/(N−1))/23040),      N=16(120L)^T,

the exact simultaneous minima are still N and 16 by integrality and the peer's perfect strategy. The interval is sufficient. Its endpoint and the unrestricted intermediate-score curve are open.

### 6. Audit

[robust.py](robust.py) uses the replayed produce expressions from [native-bank.obl](native-bank.obl), squares all 256 native words, executes all 10,000 ordered hidden differences and products in the Rust interpreter and checks them against the independently generated table. [bridge.json](bridge.json) records an ordered representative for every mask, its sign, multiplicity, lines and generated program hashes. [bridge.obl](bridge.obl) keeps the twin test as a standalone specimen. The proof uses classical graph analysis and Hilbert-space mathematics outside the language. [Erasure](ERASURE.md) treats missing equations in the exact presentation.
