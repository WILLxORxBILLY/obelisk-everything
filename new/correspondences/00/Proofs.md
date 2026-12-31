# What survives aggregation?

[Source keys](Sources.md) · [Frontier](README.md) · [Executable controls](check.py)

The new claim here is the two-number bound with a stability certificate in §2. This is a deduction from the existing research, without a priority claim. Sections 1 and 3–4 give independent proofs for dependencies. Logs in this file are natural. Divide by log 2 for bits.

## 1. From the question bank to information

**Inputs.** A finite classical tree of attained labels, with probabilities. Conditional on parent i the child j prepares a complex density matrix ρᵢⱼ on a common finite-dimensional space. Write σᵢ for its conditional average. There are k ≥ 2 fixed self-adjoint involutions Γᵣ anticommuting in pairs. This adds a state preparation and operators to F8. A collection of incompatible readings on unrelated cases does not give this model.

Write Γ(x) = Σ xᵣΓᵣ. It squares to ‖x‖²I. Conjugation by another axis reverses each generator, so each has trace zero. The trace inner products of distinct axes vanish by cyclicity. Thus the expectation vector a of any state has norm ≤ 1 by testing Γ(a). Conversely

$$C(a)=(I+\Gamma(a))/d$$

is a state with those expectations for every point of the unit ball in dimension d of the representation. For a ≠ 0 the two spectral multiplicities are equal by trace zero. Put

$$F(x)=\log 2-h((1+\sqrt{x})/2)
 =\sum_{l\ge1}\frac{x^l}{2l(2l-1)}.$$

Here h is binary entropy in nats. Expand the derivative in the radius and integrate from zero, using convergence at one. Then S(C(a)) = log d − F(‖a‖²). See Ball for the ordered-ring result with the sum-of-squares hypothesis, Bank and Bridge for the real table implementation.

For a child let a be its expectation vector, b = E[a | i], u = ‖b‖², z = ‖a‖² and w = E[z | i] − u = E[‖a−b‖² | i]. Write χ for the information in the quantum system about the child conditional on the parent. Thus χ = E D(ρᵢⱼ ∥ σᵢ), with Umegaki relative entropy. We have

$$\chi\ \ge\ E[F(z)-F(u)]\ \ge\ E[F(u+w)-F(u)].\tag{1}$$

**Proof of the first step without a physical spin projection.** For each child-parent pair separately choose two orthonormal directions spanning a and b, extending a line or zero space as needed. Their generators anticommute. Decompose into the ± eigenspaces of the first and use the second generator to identify the two spaces. The pair becomes Z and X tensored with an identity. Trace out the multiplicity space. Average each resulting qubit with its complex conjugate in this basis. Relative entropy cannot increase under the partial trace or this averaging, by data processing, joint convexity and invariance under simultaneous conjugation. These are standard finite-dimensional facts, e.g. [Wilde, Quantum Information Theory, ch. 11](https://arxiv.org/abs/1106.1445). Tensoring the result with maximally mixed multiplicity leaves the relative entropy unchanged and gives exactly C(a), C(b) in the pair basis. The argument permits a different plane for each term. Averaging D(C(a) ∥ C(b)) gives the first difference by linearity of C and the entropy identity. Supports are nested because each child has positive conditional weight. Jensen gives the second inequality. Canonical children realize equality in the first step. In the second, strict convexity gives equality exactly at constant z within each parent.

For known parent radii and fixed total V = E w, the Bank / Energy result uses a level t with E(max(u,t)−u) = V. Continuity gives existence. Minimizing F(y)−F′(t)y on [u,1] gives y = max(u,t), and the linear terms cancel on averaging. At t = 0 or 1 the constraint forces the indicated y. Thus the sharp price is E[F(max(u,t))−F(u)]. A balanced displacement of length √(y−u) perpendicular to b realizes the child vectors and the canonical preparations attain the price. This presupposes freedom to choose the children.

## 2. Two retained numbers and a quantitative equality test

Suppose the report retained only U = E u and V = E w. Write B = 1−U and, when B > 0, r = V/B. Necessarily 0 ≤ V ≤ B. The sharp universal minimum is

$$\boxed{\chi_{\min}=B F(r)}.\tag{2}$$

Take it to be zero at B = 0. Moreover, with q = w/(1−u) off u = 1 and zero there,

$$12(\chi-B F(r))\ \ge\ E\big[\operatorname{Var}(z\mid i)+u(1-u)(2q-q^2)+(1-u)(q-r)^2\big].\tag{3}$$

**Proof.** For integer l ≥ 1 and 0 ≤ u,q ≤ 1,

$$(u+(1-u)q)^l-u^l\ \ge\ (1-u)q^l.$$

Both sides vanish at q = 0, and the derivative of the left side dominates since u+(1−u)q ≥ q. Use this term by term in (1), then apply Jensen to q with parent weights proportional to 1−u. This proves (2) as a lower bound. Keep the entire l = 2 contribution at each of the three inequalities. Conditional Jensen loses Var(z | i). The polynomial inequality loses u(1−u)(2q−q²). Weighted Jensen loses E[(1−u)(q−r)²] after restoring total weight B. The coefficient is 1/12. All remaining losses are nonnegative. This proves (3).

**Attainment and rigidity.** If V > 0, equality forces q = r wherever u < 1, hence u ∈ {0,1} almost surely, and constant z within each parent. Conversely spend mass U on a unit parent with one identical child. Spend B on a zero parent whose two equiprobable children have opposite vectors of length √r. Canonical states attain the bound including V = B. Any such radius conditions suffice for equality for canonical ensembles. General ensembles additionally need zero average relative entropy loss in §1. When V = 0 unchanged canonical children suffice at any parent radii. At B = 0 all w vanish. The two-number experiment optimizes over parent laws, unlike the fixed-profile price.

**Test against an overclaim.** Take U = V = 1/2. Equal old squared radii would cost F(1)−F(1/2), strictly above F(1)/2 by strict convexity. The preceding mixture attains the smaller number. Thus replacing unknown parent radii by their average can overcharge. Conversely (3) gives a falsifiable penalty from any measured nonzero spread of child squared radii within a parent. With V > 0 and excess ε, for instance, E[u(1−u)] ≤ 24ε/r + 48ε/r² by splitting at q = r/2 and using (3) on each part.

**F15 boundary.** V = 0 exactly when the vector query factors through the parent on all attained children. Positive mass and the sum of squares prove both directions. It need not imply χ = 0. Take Γ = (X,Z) and equiprobable opposite Y eigenstates. Both expectation vectors are zero and χ = log 2. Even canonical data do not promise an authenticated coupling to the physical source. Substitution of a second preparation with identical labels leaves all label checks intact.

## 3. Which projection is a channel?

Let E be the complex-linear Hilbert–Schmidt projection onto the span of I and the Γᵣ. On states it is C(a), hence positive and trace preserving. It is completely positive exactly when the span is an algebra. Indeed a unital completely positive map fixing a unitary G obeys E(GM) = G E(M). To see this write it as W*π(·)W with W an isometry (finite Stinespring dilation). The squared norm operator of (I−WW*)π(G)W is I−E(G)*E(G) = 0. Apply also to G* and take adjoints. Hence the range must contain the generator products. Conversely a unital matrix *-algebra is a direct sum of full matrix blocks tensored with multiplicities. Its trace projection pinches the blocks and replaces each multiplicity by its maximally mixed state, a channel.

For k = 2, Γ₁Γ₂ is nonzero and orthogonal to the span. For k ≥ 4 it is again orthogonal, since any trace of three distinct generators changes sign under conjugation by a fourth. For k = 3 the product can only be a multiple of Γ₃, necessarily ±iΓ₃ by squaring. That relation suffices for algebra closure and means a single handedness on the entire representation. A direct sum of both handednesses fails. For X,Z the map is (M+Mᵀ)/2. On the second half of the unnormalized Bell projector it gives (Bell projector + swap)/2, with quadratic form −1 on |01⟩−|10⟩. This is the Ancilla witness. A positive representation of every individual point does not authorize this operation on an unknown entangled input.

## 4. PairFold acquisition dependency, independently checked

Use Walk, Plan and Precision with n ≥ 3 ordered bins, m = n−1 cuts numbered from zero, known initial margins, noiseless cumulative larger-endpoint readings at known ticks. A tick chooses one of four directed moves with probability 1/4, holds a blocked move and sorts. We observe ensemble masses. A single realized trajectory has a different observation law.

For the difference of two triangular tables with equal margins use the symmetric lift W = (D+Dᵀ)/2. The cut double prefixes H of W are symmetric and initially zero on the diagonal. Their upper off-diagonal entries are half the triangular prefixes X. Every X is possible as a signed difference by summing the alternating unit squares with upper left corners (a,b), a < b. Add sufficiently small multiples to an interior table for physical witnesses. Each square has zero margins and a single nonzero triangular prefix. Thus dimension p = m(m−1)/2 is necessary on open fibres.

Summing the reflecting one-coordinate Laplacian through cut i leaves just the next entry minus the current one, a second difference of prefixes. Zero margins give zero exterior prefixes. Hence H advances by (AH+HA)/4 for path adjacency A, and its diagonal is the cumulative larger-endpoint difference. The 4ᵗ-scaled row at cut i on coordinate ab counts grid paths from (i,i) to (a,b) in t steps. Symmetry cancels the factor two. First visibility of a nonzero X is the least separation b−a in its support under the full bank. Earlier paths cannot reach it. At that tick the least occupied a on the nearest band is isolated by cut a, with coefficient one. The corner (0,m−1) forces deadline m−1.

**Stationary installation at this deadline.** The published Plan installs cuts 0 through ⌈m/2⌉−1. Read all at each tick 1 through m−1, omitting the last at even ticks for odd m. This is a fixed installation with scheduled omissions. At least ⌈m/2⌉ sites are needed even with all ticks read, since ⌊m²/4⌋ opposite-parity coordinates can only be read at the ⌊m/2⌋ odd ticks. Rank also requires p readings. Under deterministic adaptive selection from these same taps, follow the transcript of an interior point and perturb in its kernel for the same lower bounds.

**Independent determinant argument for Plan.** Sort columns by D = a+b and rows by D = t+2i. Larger column sums are unreachable. In block D the columns a run from L = max(0,D−m+1) to R = ⌊(D−1)/2⌋. Rows i run from I = max(0,⌈(D−m+1)/2⌉) through min(R,⌈m/2⌉−1), excluding the last installed cut when m is odd and D even. Substituting D < m or D ≥ m shows the upper end is I+R−L in both cases (for the latter use L−I = ⌊L/2⌋). Thus each block is square. Its entries are monotone path counts

$$\binom{D-2i}{a-i}=\frac{\binom Da}{(D)_{2i}}\prod_{j=0}^{i-1}(a(D-a)-j(D-j)),$$

with falling factorial and zero for a < i. Strip the nonzero row and column factors and the common first I factors, valid since I ≤ L ≤ a < D/2. What remains evaluates consecutive monic polynomials of degrees 0 through R−L on strictly increasing nodes a(D−a). The Vandermonde determinant is nonzero. Therefore exactly p scalar readings suffice. This deadline claim does not minimize sites if a later release is permitted. See Precision for the one-site spectral test and noise prices.

The six-bin peer and tape use different cut origins. The check compares the full signed row matrix after a one-place index translation, independently propagates positive masses and tests the inverse. Matrix agreement alone does not prove which operands actually touched the device.
