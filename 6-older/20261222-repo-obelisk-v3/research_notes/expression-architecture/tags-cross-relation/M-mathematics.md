# M. Mathematics and information theory: `polarized`, and the twelve tags against each other

Researcher M. Session date 2026-11-26. Field: mathematics and information theory, with the lines
of von Neumann, Shannon and Wolfram.

Marks. `[read]` = I read the passage in the source named. `[abstract]` = abstract only.
`[summary]` = a secondary summary of the thing. `[memory]` = not checked today; do not treat as
fact. `[derived]` = my own short calculation from `[read]` statements; check it yourself.

## Sources and what was read of each

Primary papers (TeX source from `https://arxiv.org/e-print/<id>`, abstract from `/abs/<id>`):

- **SHAO**: Shu-Heng Shao, "What's Done Cannot Be Undone: TASI Lectures on Non-Invertible
  Symmetries", https://arxiv.org/abs/2308.00747 . Read: abstract; section 1 (Introduction) in
  full; section 2 opening and 2.1; 2.4 "simple defects"; section 3.1 (the Ising lines, their
  algebra, the Euclidean picture); the start of 3.3 (lattice operator); section 5 opening; 6
  opening and 6.2 (half gauging); 8.1 (anomalies and renormalization-group flows). Not read: the
  rest.
- **SN**: Sakura Schafer-Nameki, "ICTP Lectures on (Non-)Invertible Generalized Symmetries",
  https://arxiv.org/abs/2305.18296 . Read: abstract; section 1 (Introduction). Not read: the rest.
- **ARI**: Erdal Arıkan, "Channel polarization: ...", https://arxiv.org/abs/0807.3917 . Read:
  abstract; section I parts A, B, C.4, D (first part); section III; section IV.A with proofs.
- **IG1**: Israeli and Goldenfeld, "On computational irreducibility and the predictability of
  complex physical systems", https://arxiv.org/abs/nlin/0309047 . Read: abstract; the definition of
  coarse-graining; the passage on two kinds of lost information; the rule-110 passage; conclusion.
- **IG2**: Israeli and Goldenfeld, "Coarse-graining of cellular automata, emergence, and the
  predictability of complex systems", https://arxiv.org/abs/nlin/0508033 . `[abstract]` only.
- **SEP-LF**: Stanford Encyclopedia, "Formal Learning Theory",
  https://plato.stanford.edu/entries/learning-formal/ . Read: sections 1.4, 3.1, start of 3.2,
  3.3, start of 4.

Secondary (solid reference pages). `W:<Title>` means `https://en.wikipedia.org/wiki/<Title>`,
`nLab:<page>` means `https://ncatlab.org/nlab/show/<page>`, `MW:<Page>` means
`https://mathworld.wolfram.com/<Page>.html`. For each I read the lead and the sections quoted
below, not the whole article.

W: Polar decomposition; Partial isometry; Von Neumann algebra; Polarization identity; Polarization
of an algebraic form; Pole and polar; Polar set; Dual cone and polar cone; Polar coordinate system;
Geometric quantization; Polarization (Lie algebra); Ample line bundle; Kodaira embedding theorem;
Abelian variety; Hodge structure; Polar space; Pseudovector; Polarization (waves); Unpolarized
light; Jones calculus; Stokes parameters; Bloch sphere; Projection (linear algebra); Projective
module; Projective space; Projective Hilbert space; Projective representation; Invertible module;
Hereditary ring; Hereditary property; Orientation (vector space); Orientability; Chirality
(mathematics); Helix; Adjoint functors; Dual object; Fusion category; Schur's lemma; Irreducible
representation; Irreducibility (mathematics); Kramers–Wannier duality; Polar code (coding theory);
Noisy-channel coding theorem; Data processing inequality; Sufficient statistic; Kolmogorov
complexity; Wave function collapse; Mathematical Foundations of Quantum Mechanics; Measurement in
quantum mechanics; Ergodic theory; John von Neumann; Von Neumann universal constructor; Triple
modular redundancy; Computational irreducibility; Eigenvalues and eigenvectors; Language
identification in the limit; Identifiability; Parametric family; Parametrization (geometry);
Localization (commutative algebra); Local property; Decomposable measure; Coaxial; Concentric
objects; Homothety; Renormalization group; Renormalization; Stable distribution; Self-similarity;
Scale invariance; Attractor; Coherent sheaf; Indexed family; Teleonomy.

nLab: polarization; polarized algebraic variety; dualizable object; invertible object; projective
module; idempotent; non-invertible symmetry; coherence theorem.

MW: CoaxalCircles; Homothetic; Concentric; Collinear; Chiral; Helix; ComputationalIrreducibility;
Eigenvector; Polar; PolarDecomposition; StableDistribution.

---

## Polarized in this field

Mathematics has no single notion called "polarized". It has about a dozen exact ones. I give each,
then say whether it is a CHOICE made relative to something else or an INTRINSIC property, then how
it bears on the stated meaning of the tag ("having one definite direction, or one handedness,
about an axis, so that how far a given system takes it up depends on how it is aligned with that
system").

### P1. Pole and polar (projective geometry). The root of the mathematical word.

- Definition. Given a conic, each point has a polar line and each line has a pole. The map is
  one-to-one and respects incidence: P lies on line l exactly when the pole of l lies on the polar
  of P. A point lies on its own polar exactly when it is on the conic. `[read]` W:Pole and polar;
  MW:Polar.
- Choice or intrinsic. Relative. The polar of a point is defined only "with respect to" a given
  conic. Change the conic and the polar changes. `[read]` same.
- Edge. It is a duality. It is invertible (apply it twice and you are back). It carries no
  direction and no handedness.
- Bearing. SUPPORTS: "polar" from the start means "the partner of this thing with respect to one
  fixed reference figure". CUTS: the relation is reciprocal and loses nothing. It is the opposite
  of a non-invertible map.

### P2. The polarization identity, and polarization of an algebraic form.

- Definition. The polarization identity writes an inner product in terms of the norm alone. A norm
  comes from at most one inner product. Von Neumann observed that the parallelogram law
  characterizes the norms that do. The identity takes its name from the pole-and-polar
  construction. `[read]` W:Polarization identity.
- More generally, a homogeneous polynomial f of degree d has a unique symmetric multilinear form F
  with F(u,...,u) = f(u), its "polar form". This needs d! to be invertible in the ring.
  `[read]` W:Polarization of an algebraic form.
- Choice or intrinsic. Intrinsic. No choice is made; F is determined by f.
- Edge. Fails in small characteristic. Symmetric: it has no sign and no handedness.
- Bearing. SUPPORTS one clause: polarizing turns a one-argument quantity (how big is x) into a
  two-argument pairing (how does x sit against y). "How far it is taken up depends on alignment"
  is a pairing. CUTS: nothing here is chosen, directed, or relative to a particular system.

### P3. Polar coordinates and the polar form of a number.

- Definition. A point is given by its distance from a reference point, the pole, and its direction
  measured from a reference ray, the polar axis. The sense in which the angle increases is a
  convention (counter-clockwise in mathematics, clockwise in navigation). `[read]` W:Polar
  coordinate system. A complex number is z = u r with r its absolute value and u of unit norm.
  `[read]` W:Polar decomposition.
- Choice or intrinsic. The split into magnitude and direction is intrinsic once the pole is fixed.
  The pole, the axis and the sense of rotation are three choices.
- Edge. At the pole the direction is undefined. `[memory]`
- Bearing. SUPPORTS: this is the plain model of "scale, axis, sense" (test (d) below).

### P4. Polar decomposition of an operator. The sense already inside the repository's model.

- Definition. A square matrix A factors as A = U P with U unitary and P positive semi-definite.
  First given by Autonne in 1902. P is always unique and equals the square root of A*A. U is
  unique exactly when A has full rank. `[read]` W:Polar decomposition.
- For a bounded operator between Hilbert spaces there is a unique factorization A = U P with P
  non-negative and U a partial isometry whose initial space is the closure of the range of P;
  equivalently Ker U = Ker A. U cannot in general be unitary: for the one-sided shift, U must be
  the shift itself. `[read]` W:Polar decomposition; MW:PolarDecomposition.
- A partial isometry is a map that is an isometry on the orthogonal complement of its kernel. Its
  initial space is that complement; its final space is its range. In a C*-algebra the following
  are equivalent: W*W is a projection; W W* W = W; W W* is a projection. `[read]` W:Partial
  isometry. This confirms the head agent's statement.
- Role in von Neumann's operator algebras. |A| lies in the C*-algebra generated by A. U lies in
  the von Neumann algebra generated by A (a weaker statement). A von Neumann paper on polar
  decomposition appeared in 1932. `[read]` W:Polar decomposition; W:John von Neumann.
- How partial isometries relate projections. Two projections E, F in a von Neumann algebra M are
  Murray–von Neumann equivalent when E = u u* and F = u* u for a partial isometry u in M. The
  theory is due to Murray and von Neumann (1936). Unitary equivalence would be the wrong notion:
  it is not additive. `[read]` W:Von Neumann algebra. So a partial isometry is exactly a
  "comparison" of two subspaces that the algebra can see.
- `[derived]` If W is a partial isometry and W = W*, then W W* W = W becomes W³ = W, and W² = W*W
  is a projection. That is the pattern R³ = R, R² = Π in the brief. A swap operator with a kernel
  is a self-adjoint partial isometry.
- `[derived]` P is a function of A*A alone. A*A is the Gram (overlap) matrix of the columns of A.
  So anything about A that the overlap matrix cannot see must sit in U. This is consistent with
  the brief's theorem that the winding number lives only in the polar factor. I did not read that
  theorem.
- Choice or intrinsic. Intrinsic, GIVEN the inner products on the two spaces. The adjoint A* is
  defined through the inner product (`[read]` W:Adjoint functors states the Hilbert-space relation
  ⟨Ty,x⟩ = ⟨y,Ux⟩). So the polar factor is canonical but only relative to the metric of both
  sides.
- Edges. (i) Every operator has a polar decomposition. As a yes/no property "has a polar factor"
  separates nothing. (ii) Left and right decompositions differ: A = U P = P′ U with the same U and
  different positive parts. `[read]` (iii) When A is not of full rank a unitary U exists for
  matrices but is not unique. `[read]` MW.
- Bearing. SUPPORTS: the polar factor is the part of a map that carries "which way" with all
  "how much" removed, and it is defined only against the metric of the receiving system. CUTS: it
  is not a sign, not a handedness, and not a choice.

### P5. Polar set, polar cone, bipolar (convex and functional analysis).

- Definition. Given a pairing ⟨X, Y⟩, the polar of a set A in X is the set of y in Y with
  |⟨a, y⟩| ≤ 1 for all a in A. It lies in the dual space. There are "at least three competing"
  definitions. `[read]` W:Polar set. The dual cone of C is the set of y with ⟨y, x⟩ ≥ 0 for all
  x in C; it reverses inclusion. `[read]` W:Dual cone and polar cone.
- The polar of the polar is the closed convex balanced hull of A (bipolar theorem). `[memory]` for
  the exact statement; `[read]` only that the bipolar theorem characterizes it.
- Choice or intrinsic. Relative to the pairing.
- Bearing. SUPPORTS strongly in one respect: the polar of a thing is literally the set of all
  tests (functionals, "systems") that accept it within a bound. It is non-invertible: passing to
  the polar forgets everything about A except its hull. CUTS: the polar is an object on the
  system side. It is not a property carried by the one thing.

### P6. Polarization in symplectic geometry and geometric quantization.

- Definition. A polarization of a symplectic manifold is a choice, at each point, of a Lagrangian
  subspace of the complexified tangent space, forming an integrable distribution. A real
  polarization is a foliation by Lagrangian submanifolds. `[read]` W:Geometric quantization;
  nLab:polarization.
- Purpose. Geometric quantization has three steps: prequantization, polarization, metaplectic
  correction. The prequantum Hilbert space is "too big". The polarization selects n of the 2n
  variables and keeps only the sections that depend on those. Developed by Kostant and Souriau.
  `[read]` W:Geometric quantization.
- In representation theory, a polarization of a covector f is a subalgebra of maximal dimension on
  which f([X,Y]) vanishes. It is defined "with respect to f". `[read]` W:Polarization (Lie
  algebra).
- Choice or intrinsic. A choice. In general there is "no such canonical choice". `[read]`
  nLab:polarization.
- Edges. Different polarizations can give different quantum spaces; a polarization need not exist
  with the properties wanted. `[memory]`
- Bearing. SUPPORTS: a polarization sorts the variables into the half that is used and the half
  that is not, by a choice made relative to a fixed form. CUTS: no handedness; and the choice is
  made by the quantizer, not carried by the object.

### P7. Polarized variety. Test (a).

- Definition. A polarization of an algebraic variety is a choice of an ample class in its
  Néron–Severi group: an ample line bundle taken up to bundles with trivial topological Chern
  class. `[read]` nLab:polarized algebraic variety.
- Ample. A line bundle is very ample if its sections give a closed embedding into a projective
  space. It is ample if some positive power is very ample. Knowing the ample bundles on X amounts
  to knowing "the different ways of mapping X into projective spaces". `[read]` W:Ample line
  bundle.
- Kodaira. On a compact Kähler manifold a line bundle L is positive exactly when there is an
  embedding into projective space pulling the hyperplane bundle back to a power of L. "Hodge
  manifolds are projective", and conversely. `[read]` W:Kodaira embedding theorem.
- Abelian varieties. A polarization is an isogeny from A to its DUAL variety, symmetric, with an
  ampleness condition; it is "analogous to a positive definite quadratic form". It is principal
  when it is an isomorphism. Polarized abelian varieties have finite automorphism groups. `[read]`
  W:Abelian variety.
- Choice or intrinsic. A choice. One variety can carry many polarizations.
- **Verdict on (a): holds LOOSELY, not exactly.** A polarization is less than an embedding. It is
  a class of ample bundles; an embedding needs a very ample bundle (so in general a power of the
  chosen one) and a basis of sections. What holds exactly is this: a complete variety admits a
  polarization if and only if it is projective (`[derived]` from the two read definitions, ample
  and very ample; `[read]` Kodaira for the complex case). So "polarizable = projective" is exact, and "polarized =
  projective together with a chosen positive class" is exact. The tie between the two words is
  real.
- Further exact point. For abelian varieties the polarization is in general a NON-INVERTIBLE map
  (an isogeny, finite kernel) from the object to its dual. It is invertible only in the principal
  case. `[read]` So here "polarized" already means "equipped with a map to the dual that need not
  have an inverse".
- Bearing. SUPPORTS: polarized = made rigid and placed in a projective setting by one chosen
  positive datum. CUTS: the datum is a positivity, not a direction or handedness.

### P8. Polarized Hodge structure.

- Definition. A Hodge structure together with a non-degenerate integer bilinear form Q that is
  symmetric or antisymmetric according to the weight, vanishes between the wrong pieces, and
  satisfies a positivity condition. Mathematics uses both "polarized" (the form is given) and
  "polarizable" (one exists). `[read]` W:Hodge structure.
- Choice or intrinsic. "Polarizable" is a property. "Polarized" is a structure: a choice.
- Bearing. Same as P7. Note the pair polarizable / polarized. See finding F2 below.

### P9. Polar vector against axial vector.

- Definition. A true vector is "also known as" a polar vector: under reflection it goes to its
  mirror image. An axial vector (pseudovector) picks up an extra sign under reflection; angular
  velocity and magnetic field are examples; the cross product of two polar vectors is axial.
  `[read]` W:Pseudovector.
- Bearing. CUTS AGAINST the stated meaning. In the one place where mathematics and physics use
  "polar" for direction, polar is the opposite of axial. A polar vector has a sense along a line.
  An axial vector has a sense of turning about an axis, which is a handedness. The stated meaning
  of the tag puts "one definite direction" and "one handedness, about an axis" under one word.
  These are two different kinds of object with different behaviour under reflection.

### P10. Polarization of a wave: the mathematics of it. Test (b).

- A fully polarized state is given by a Jones vector, a vector in C² taken up to overall
  amplitude and phase. Jones calculus applies only to light that is "already fully polarized".
  `[read]` W:Jones calculus.
- The Stokes parameters with intensity 1 correspond one-to-one to the closed unit 3-ball of
  density operators on C². Its boundary is the Bloch sphere. The overall phase is lost in passing
  from a Jones vector to a Stokes vector. `[read]` W:Stokes parameters.
- The Poincaré sphere is "also known as the Bloch sphere". `[read]` W:Jones calculus. The pure
  states of a two-dimensional Hilbert space form the complex projective line CP¹; that is the
  Bloch sphere, which maps to the Riemann sphere. `[read]` W:Bloch sphere; W:Projective Hilbert
  space.
- **Verdict on (b): holds EXACTLY** for fully polarized states: the surface of the Poincaré sphere
  is the set of rays of C², which is CP¹. Edge: the solid ball is not a projective space. Its
  interior is the partially polarized states, and its centre is unpolarized light.
- Degree. The degree of polarization runs from 0 to 100%. It equals the length of the vector from
  the centre of the sphere. Partially polarized light is a superposition of a fully polarized and
  a fully unpolarized part. `[read]` W:Polarization (waves); W:Unpolarized light.
- Coherence. Unpolarized light is an "incoherent combination" of two opposite polarizations. A
  single monochromatic wave is a "pure state of polarization". `[read]` W:Unpolarized light;
  W:Polarization (waves).
- Choice or intrinsic. Being fully polarized (pure) is intrinsic to the state. WHICH point of the
  sphere it is, is intrinsic too. How much of it a given analyzer passes depends on both: for a
  projector Π the passed fraction is tr(ρΠ). `[read]` W:Measurement in quantum mechanics (the
  formula). Malus's cosine-squared law by name: `[memory]`.
- Bearing. SUPPORTS the second clause exactly: uptake = a pairing of the state with the system's
  projector. SUPPORTS the tie to "projective": fully polarized = a ray = a rank-one projector.
  CUTS: polarization here is a matter of degree, and the uptake is a property of the pair, not of
  the one thing (see Against A4).

### P11. Channel polarization (Arıkan 2008). Shannon's line. Test (c).

- Definition. From N independent copies of a binary-input channel W one synthesizes N channels
  W_N^(i). As N grows through powers of two, the fraction with symmetric capacity near 1 tends to
  I(W) and the fraction near 0 tends to 1 − I(W). `[read]` ARI abstract and Theorem 1.
- Two parameters. I(W) is the symmetric capacity (rate). Z(W) = Σ_y √(W(y|0)W(y|1)) is the
  Bhattacharyya parameter (reliability). `[read]` ARI I.A.
- One step turns two copies of W into a worse channel W′ and a better channel W″.
  I(W′) + I(W″) = 2 I(W), and I(W′) ≤ I(W″) with equality exactly when I(W) is 0 or 1.
  Z(W″) = Z(W)²; Z(W′) ≤ 2Z(W) − Z(W)², with equality exactly for the erasure channel.
  `[read]` ARI Props 4, 5.
- Fixed points. The limit takes values in {0, 1}, "the set of fixed points" of the one-step
  transformation. `[read]` ARI IV.A.
- Proof shape. Follow a random path down the binary tree of channels. I_n is a martingale. Z_n is
  a supermartingale. Both converge almost everywhere; the limit of Z is 0 or 1; P(I_∞ = 1) = I(W).
  `[read]` ARI Props 8, 9, 10.
- Channel-specific. "Polar codes are channel-specific designs: a polar code for one channel may
  not be a polar code for another." The combining transform is the same for all channels. What
  depends on W is which indices are kept (the information set) and which are frozen. `[read]`
  ARI I.C.4.
- **Verdict on (c).** "Drives each synthesized channel to one of two extremes": holds EXACTLY in
  the limit, for all but a vanishing fraction of indices. At finite N a middle band remains
  (ARI: "erratic behavior for an intermediate range"). "Behaves like a flow with two fixed points":
  holds LOOSELY. It is not one flow. It is a random choice at each step between two maps. For the
  erasure channel these are z → z² and z → 2z − z². `[derived]`: z → z² has 0 attracting and 1
  repelling; z → 2z − z² has 1 attracting and 0 repelling. The only common fixed points are 0 and
  1. The random composition is a bounded (super)martingale and ends at 0 or 1. A conserved
  quantity (total capacity) fixes the proportions.
- `[derived]` The fixed points of z → z² are the solutions of z² = z. That is the equation of an
  idempotent. A projection has eigenvalues 0 and 1 only (`[read]` W:Projection). So channel
  polarization is the passage from N channels with graded values to N channels with the 0/1
  spectrum of a projection.
- Is it an exact instance of "units sorted by one particular system into those it can use and
  those it cannot"? YES, with three conditions stated by the source: only in the limit; the units
  are the synthesized channels, not the original copies; and the sorting is relative to the one
  channel W.
- Choice or intrinsic. Relative to W. Not a property of a single unit: "polarize" is said of the
  whole family.
- Bearing. SUPPORTS: this is the closest exact match in my field to "amenable to THIS system, more
  so than any system". CUTS: nothing has a direction or a handedness; and no individual unit is
  called polarized.

### P12. Polar space (incidence geometry).

- A geometry whose subspaces are projective spaces and which models the totally isotropic
  subspaces of a form. `[read]` W:Polar space (axioms only). Bearing: again "polar" = defined
  through a fixed form; again tied to "projective". No direction.

### What the senses share, and what none of them has

- F1. Every exact sense except P9 needs a FIXED REFERENCE STRUCTURE: a conic (P1), an inner
  product (P2, P4), a pole and axis (P3), a pairing (P5), a symplectic form or covector (P6), a
  complex/algebraic structure (P7, P8), the state space C² and an analyzer (P10), a channel (P11),
  a form (P12). In that respect mathematics SUPPORTS the stated meaning's "given system".
- F2. Mathematics marks the step from "any" to "this" by grammar. Orientable / oriented (W:
  Orientability: a space is orientable if a consistent choice exists; "a choice between them is an
  orientation"). Polarizable / polarized (W:Hodge structure). The "-able" word is a property: a
  structure of the kind exists. The "-ed" word is the thing together with one chosen structure.
  Eleven tags in the grid are dispositions or plain adjectives. `polarized` is the only "-ed"
  word. `[read]` for the two word pairs; the observation about the grid is mine.
- F3. NO exact mathematical sense of "polarization" means handedness. Handedness in mathematics is
  orientation (a choice of which ordered bases count as positive; "the choice is arbitrary";
  W:Orientation (vector space)) or chirality (a figure that cannot be mapped to its mirror image by
  rotations and translations; W:Chirality (mathematics)). The only "polar" word for direction, the
  polar vector, is defined against the axial, handed kind (P9). Handedness enters "polarization"
  only through physics (circular polarization, right or left; W:Polarization (waves)).
- F4. The senses split into three families. (i) A canonical splitting into "how much" and "which
  way": P2, P3, P4. (ii) A chosen positive or half-space datum that makes the object projective or
  quantizable: P6, P7, P8. (iii) A sorting into two extremes relative to a system: P5, P10, P11.
  The stated meaning of the tag draws on (i) for "direction", on physics for "handedness", and on
  (iii) for "how far a given system takes it up".

### Non-invertible symmetries (the route by which the word was reached)

- Ordinary case. By Wigner's theorem ordinary symmetries in quantum mechanics are unitary or
  anti-unitary operators, which have inverses. `[read]` SHAO §1.
- What makes an operator a symmetry at all. The minimum is that it is conserved: it commutes with
  the Hamiltonian. In relativistic field theory this is upgraded: the operator must be
  topological, meaning unchanged under any deformation of where it sits in spacetime. "Topology"
  is the suited-up version of "conservation". `[read]` SHAO §2, §2.1. SN states the same as an
  identification: global symmetries ↔ topological operators. `[read]` SN §1.1.
- What makes it non-invertible. Its composition law is not a group law. Generators fuse as
  a ⊗ b = Σ n_ab^c c, a sum, and an inverse is not required. `[read]` SN §1.1. Such operators
  still give conservation laws, selection rules and constraints on renormalization-group flows.
  `[read]` SHAO §1.
- The Ising case. Three lines: 1, η, D with η² = 1, ηD = Dη = D, D × D = 1 + η. There is no D⁻¹.
  They form the Ising fusion category. `[read]` SHAO §3.1; SN §1.2.
- What the kernel means. D "is a non-invertible symmetry because it has a kernel: it annihilates
  the state" of the spin field σ. In the Euclidean picture, moving D past the local operator σ
  turns it into the disorder operator μ, which is not local: it sits at the end of an η line. D
  acts on the energy operator ε by a sign, as if it were invertible. So the kernel is exactly the
  sector the duality cannot carry across as a local thing. `[read]` SHAO §3.1.
- The lattice version is a unitary times a projector. On the periodic chain the naive duality
  unitary U_KW does not commute with H. The symmetry is D = U_KW (1 + η)/2. "Because of the
  projector" it annihilates all Z₂-odd states. Its square is the projector times a lattice
  translation. `[read]` SHAO §3.3. `[derived]`: D†D = (1 + η)/2, a projection, so this D is a
  partial isometry, and its factorization is a polar decomposition with trivial positive part on
  its initial space. The non-invertible Kramers–Wannier operator and the polar factor of a
  non-invertible map are the same kind of object.
- How it arises from gauging and duality. Gauge a Z_N symmetry in half of spacetime. This gives a
  topological interface between a theory T and its gauged version T/Z_N. When T is isomorphic to
  T/Z_N (self-dual), the interface becomes a defect inside one theory. Then D × D̄ equals a
  "condensation" operator, a sum of the η's. In 1+1 dimensions that sum is 1 + η, "twice the
  projection". `[read]` SHAO §6.2, §5. Kramers–Wannier duality is the Ising instance: it relates
  low and high temperature and "exchanges the order with the disorder operator". `[read]` SHAO
  §3.1; W:Kramers–Wannier duality. General principle: stack with a topological theory, then gauge
  a diagonal symmetry. `[abstract]` + `[read]` SN §1. Gauging a non-abelian finite group gives
  lines labelled by its representations, which fuse by decomposing tensor products: also
  non-invertible. `[read]` SN §1.2.
- Edge that matters for the repository. A sum of invertible operators such as 1 + η is a "cheap"
  non-invertible operator and is ruled out as trivial: it is not simple. "There is no interesting
  non-invertible symmetry in quantum mechanics", because for point operators any linear
  combination is allowed and non-invertibility loses its meaning. `[read]` SHAO §2.4. The
  interesting cases need extended, local structure (lines in a 1+1-dimensional theory, or a
  lattice with a tensor-product Hilbert space and translations).
- Constraints on renormalization-group flows. Symmetries and their anomalies are invariant under
  the flow. `[read]` SN §1. Precise statement proved in SHAO §8.1: if a relevant deformation of a
  1+1d conformal theory preserves a topological line L whose quantum dimension ⟨L⟩ is not a
  non-negative integer, the low-energy phase cannot be gapped with a unique ground state. ⟨L⟩ = 1
  exactly when L is invertible; ⟨D⟩ = √2. Example: the tricritical Ising model deformed by an
  operator preserving a line W with W² = 1 + W ends with two ground states, although no ordinary
  symmetry is left to break. With the Ising category preserved, a gapped phase has a multiple of
  three ground states. `[read]` SHAO §3.1, §8.1.
- Duals without inverses. An object of a monoidal category is dualizable if it has a dual (an
  adjoint, in the one-object 2-category). It is invertible if the unit and counit maps are
  isomorphisms. A vector space is dualizable exactly when finite-dimensional. A module over a
  commutative ring is dualizable exactly when it is finitely generated projective. `[read]`
  nLab:dualizable object; nLab:invertible object; W:Dual object. An invertible module is one that
  is locally free of rank one; its dual is its inverse. `[read]` W:Invertible module. A fusion
  category is rigid: every object has a dual. `[read]` W:Fusion category; W:Dual object. So the
  line D is dualizable and not invertible.
- **F5. Consequence.** In the module setting, "dualizable" and "finitely generated projective" are
  the same notion, and "invertible" is its rank-one case. The founder's two candidate words,
  "non-invertible symmetries" and "projective", name the same mathematical class: things that
  have a dual but need not have an inverse.

### Projection

- Projection: a linear map P with P∘P = P. It leaves its image unchanged. Its eigenvalues are 0
  and 1. Image and kernel are complementary; I − P is the projection the other way. Orthogonal
  projections are the self-adjoint ones; others are oblique. `[read]` W:Projection (linear
  algebra). Confirms the head agent.
- Idempotent in a category: an endomorphism equal to its own square. It need not split into
  "project then include"; when it does it is a split idempotent. `[read]` nLab:idempotent.
- Projective module: one with the lifting property; equivalently a direct summand of a free
  module. Introduced by Cartan and Eilenberg (1956). If e = e² in R then Re is projective. Over a
  local ring, and over a principal ideal domain, projective = free; hence "locally free =
  projective". `[read]` W:Projective module; nLab:projective module. Confirms the head agent, and
  adds: a projective module is the image of an idempotent acting on a free module.
- Projective space: the set of lines through the origin of a vector space. `[read]` W:Projective
  space. Projective Hilbert space: the set of rays; ψ and λψ are the same state; the phase is
  unobservable; for dimension n it is CPⁿ⁻¹. If the space is an IRREDUCIBLE representation of the
  observables, rays are the pure states. `[read]` W:Projective Hilbert space. Confirms the head
  agent.
- Projective representation: a homomorphism into GL(V) modulo scalars; operators multiply up to a
  constant c(g,h). It may fail to lift to a true representation; the obstruction is a cohomology
  class; it always lifts to a true representation of a central extension. `[read]` W:Projective
  representation.
- Choice or intrinsic. A projection needs a choice of complement (the kernel) unless an inner
  product supplies the orthogonal one. Projective space is intrinsic to V. A ray is intrinsic; a
  representative vector is a choice.
- Bearing. Four different things carry the word. "Projector" is a non-invertible map with
  spectrum {0,1}. "Projective module" is the image of such a map on something free.
  "Projective space" is what is left after dividing out scale and phase. "Projective
  representation" is a symmetry that holds only up to that divided-out factor.

### Orientation, chirality, adjoints

- Orientation of a real vector space: an assignment of +1 to one of the two classes of ordered
  bases. "The choice is arbitrary." Any privileged basis determines one. `[read]` W:Orientation
  (vector space). A CHOICE, relative to bases.
- Orientability: a property; a consistent choice exists. The Möbius strip is not orientable,
  though every small piece is. `[read]` W:Orientability.
- Chirality: a figure is chiral if it cannot be mapped to its mirror image by rotations and
  translations. A figure is achiral exactly when its symmetry group contains an
  orientation-reversing isometry. `[read]` W:Chirality (mathematics). INTRINSIC to the figure.
  Which of the two forms is called "right" is a convention. "Handedness (or chirality) is a
  property of the helix, not of the perspective." `[read]` W:Helix.
- Left and right adjoints: F is left adjoint to G when Hom(Fd, c) ≅ Hom(d, Gc) naturally. Named
  after adjoint operators on Hilbert space. `[read]` W:Adjoint functors. A dual object is an
  adjoint in this sense (nLab:dualizable object). An adjoint is a one-sided partner. It is
  determined up to unique isomorphism but is not an inverse.

### Shannon's and von Neumann's lines as statements about non-invertible maps

- Noisy-channel coding theorem (Shannon 1948). For a channel of capacity C and any rate R < C
  there are codes with arbitrarily small error; for R > C there are none. `[read]` W:Noisy-channel
  coding theorem. `[derived]` reading: a noisy channel is a non-invertible map. The theorem says
  it can be made invertible, to any accuracy, on a chosen subset of inputs (the code), up to a
  fraction C fixed by that channel. The code must be chosen for the channel.
- Data-processing inequality. If X → Y → Z is a Markov chain then I(X;Y) ≥ I(X;Z): no processing
  of Y can increase what it says about X. Equality holds exactly when X → Z → Y is also a chain.
  `[read]` W:Data processing inequality. A statistic T is sufficient exactly when the inequality
  is an equality. `[read]` W:Sufficient statistic. Reading: every map is information-non-increasing;
  the maps that lose nothing about X are the "invertible as far as X is concerned" ones.
- Projection postulate. Von Neumann's 1932 treatise gives two processes. Process I, measurement:
  non-causal and irreversible. Process II, unobserved evolution: causal and reversible (unitary).
  `[read]` W:Mathematical Foundations of Quantum Mechanics. The update rule is ρ → ΠρΠ / tr(ρΠ)
  (Lüders). `[read]` W:Measurement in quantum mechanics. So in von Neumann's own scheme the
  encounter of a unit with a particular measuring system is a projection, a non-invertible map,
  and everything else is invertible.
- Mean ergodic theorem (von Neumann). For a unitary U, the averages (1/N) Σ Uⁿ x converge to P x,
  with P the orthogonal projection onto the vectors fixed by U. `[read]` W:Ergodic theory. So a
  projection arises as the average of invertible maps. This is the same construction as SHAO's
  condensation operator, a normalized sum of the invertible η's, which is a projector.
- Reliable systems from unreliable components. Von Neumann, "Probabilistic Logics and the
  Synthesis of Reliable Organisms From Unreliable Components" (1956). Existence, title and year
  `[read]` (OpenAlex record, doi 10.1515/9781400882618-003). Content `[memory]`: components that
  fail independently below a threshold rate can be combined, with redundancy and majority
  "restoring organs", into a system as reliable as desired. Majority voting among three copies is
  `[read]` W:Triple modular redundancy. `[derived]`: three-way majority sends a fraction p of
  correct lines to 3p² − 2p³, with fixed points 0, 1/2, 1; 0 and 1 attract, 1/2 repels. That is
  the same two-extremes shape as (c), with the difference that here the middle fixed point is a
  threshold and nothing is conserved.

### Wolfram's line

- Computational irreducibility: a computation with no substantial shortcut; to predict it one must
  do nearly as many steps as the system itself. Behaviour that is repetitive or nested is always
  reducible. `[read]` MW:ComputationalIrreducibility (citing Wolfram 2002 pp. 739–741);
  W:Computational irreducibility.
- Israeli and Goldenfeld. Computationally irreducible processes "can be predictable and even
  computationally reducible at a coarse-grained level". `[abstract]` IG1. A coarse-graining is an
  IRREVERSIBLE map C with C(f_A^{T·t} a) = f_B^t C(a): run-then-coarsen equals coarsen-then-run.
  The step that loses information is a projection of the alphabet. Rule 110, which is universal
  and so irreducible, coarse-grains to rule 0, which is trivial. Rule 110 is "the only proven"
  irreducible elementary rule, so this is the only proven irreducible-to-reducible case among
  elementary rules; a non-trivial one is exhibited by a product construction. What counts as
  redundant "depends on our choice of coarse description". `[read]` IG1 body. The flows induce a
  hierarchy of rules; the chance of finding a coarse-graining tends to one at coarser scales.
  `[abstract]` IG2.
- Verdict for the tags: `irreducible` and `renormalizable` CAN both hold of one thing. They hold
  at different levels of description, and the bridge between the levels is a non-invertible
  projection chosen by the describer. The proven example is trivial at the coarse level.

### Test (d): scale, axis, sense

- A vector. `[derived]` from P3: a nonzero vector is its length (a positive number), the line it
  spans (a point of projective space), and one of the two senses along that line. So scale, axis
  and sense fix a vector EXACTLY, and nothing else is needed.
- An eigenvector. An eigenvector of T has its direction "unchanged (or reversed)"; it is only
  stretched or shrunk by the factor λ; a negative λ reverses it. `[read]` W:Eigenvalues and
  eigenvectors. So T v = λ v says: v's line is kept (axis), lengths are multiplied by |λ| (scale),
  and the sign of λ says kept or reversed (sense). For a real eigenvalue the three readings are
  exact and exhaust the equation.
- A helix. A circular helix has an axis, a radius, a pitch, and a handedness, and it comes in
  mirror-image left and right forms. `[read]` W:Helix; MW:Helix. Scale, axis and handedness do NOT
  fix it: there are two lengths (radius and pitch) and a starting angle. And a helix's handedness
  is not a sense along its axis: turn a right-handed screw end for end and it is still
  right-handed. `[read]` (handedness is a property of the object) + `[derived]`.
- A conic helix is a spiral on a cone whose distance from the apex is an exponential function of
  the angle. `[read]` W:Helix. `[derived]`: it is carried to itself by a rotation about the axis
  combined with a scaling about the apex. That single curve has an apex, an axis, a scale ratio
  and a handedness.
- **Verdict on (d): holds EXACTLY for a vector and for a real eigen-relation; LOOSELY for a
  helix.** The loose point is that "sense" (polar) and "handedness" (axial) are different data.

---

## Counterparts

| Tag | Counterpart in this field | Exact definition | Source |
|---|---|---|---|
| heritable | (a) hereditary property; (b) the copied description in von Neumann's self-reproducing automaton; (c) what passes down a Markov chain | (a) a property inherited by all subobjects. (b) the machine has a description of itself, a constructor that reads it, and a copier that hands a copy to the offspring. (c) X → Y → Z: Z can hold no more about X than Y does. | `[read]` W:Hereditary property; W:Von Neumann universal constructor; W:Data processing inequality |
| irreducible | (a) irreducible representation / simple module; (b) incompressible string; (c) computationally irreducible process; (d) minimal sufficient statistic | (a) nonzero, with no proper nonzero sub-representation, relative to the algebra A that acts. (b) no description shorter than itself. (c) no shortcut to its outcome. (d) a sufficient statistic that is a function of every other sufficient statistic. | `[read]` W:Irreducible representation; W:Kolmogorov complexity; MW:ComputationalIrreducibility; W:Sufficient statistic |
| teleonomic | (a) attractor of a dynamical system (broad sense); (b) operation "on the basis of a program of coded information" = stored-program construction (Mayr's narrow sense) | (a) a set of states toward which the system tends from a wide variety of starting conditions. (b) von Neumann's description-plus-constructor. | `[read]` W:Attractor; W:Teleonomy (Mayr's words); W:Von Neumann universal constructor |
| coherent | (a) coherent sheaf; (b) coherence theorem; (c) mutual coherence of wave components | (a) a sheaf of modules over a structure sheaf, of finite type, with kernels of finite type. (b) a statement that the diagrams built from the structure maps commute, i.e. the pieces compose consistently. (c) components that can interfere; a single monochromatic wave. | `[read]` W:Coherent sheaf; nLab:coherence theorem; W:Unpolarized light |
| falsifiable | refutable hypothesis (Kelly) | H is refutable with respect to a hypothesis set **H** if, whenever H is false and some other member is true, some finite number of observations falsifies H. | `[read]` SEP-LF §3.1 |
| indexable | (a) indexed family; (b) indexed class of recursive languages (Angluin) | (a) a function from an index set I to a set X. (b) a class of languages given with an enumeration, the setting of Angluin's learnability conditions. | `[read]` W:Indexed family; W:Language identification in the limit |
| parameterizable | parametric family; parametrization | a family of objects "whose differences depend only on the chosen values for a set of parameters"; expressing a state as a function of independent quantities. Parametrizations "are not generally unique". | `[read]` W:Parametric family; W:Parametrization (geometry) |
| corrigible | (a) identification in the limit (Gold); (b) error-correcting code; (c) identifiability | (a) on any presentation the learner outputs only finitely many wrong guesses and then stays on the right one; it "need not be able to announce its correctness". (b) below capacity, errors can be corrected to any accuracy. (c) the map from parameter to distribution is one-to-one. | `[read]` W:Language identification in the limit; SEP-LF §3.3; W:Noisy-channel coding theorem; W:Identifiability |
| localizable | (a) localization of a ring or module; (b) local property; (c) strictly localizable (decomposable) measure | (a) adjoin inverses of a chosen multiplicative set S; at a prime this gives the local ring there. (b) a property that holds exactly when it holds at all localizations, or near every point. (c) a measure that is a disjoint union of finite measures. | `[read]` W:Localization (commutative algebra); W:Local property; W:Decomposable measure |
| renormalizable | (a) block-spin renormalizability; (b) stable distribution; (c) coarse-grainable automaton | (a) after replacing the variables by fewer block variables, the partition function "can be rewritten only in terms of" the new ones "by a certain change in the parameters". Non-renormalizable: an infinite number of new parameters is needed. (b) a combination of two independent copies has the same distribution "up to location and scale parameters". (c) C∘f_A^T = f_B∘C. | `[read]` W:Renormalization group; W:Renormalization; W:Stable distribution; IG1 |
| coaxial | sharing an axis; related: concentric, collinear, homothetic, coaxal circles | Coaxial: several three-dimensional forms share a common axis; "the two-dimensional analogue is concentric". Concentric: share a centre. Collinear: points on one line. Homothetic: related by an expansion or contraction about one point, the homothetic centre. Coaxal circles: centres collinear AND a common radical line. | `[read]` W:Coaxial; W:Concentric objects; MW:Collinear; MW:Homothetic; MW:CoaxalCircles |
| polarized | see P1–P12; nearest three: fully polarized state (a ray), polarized variety (a chosen positive class), polar factor (partial isometry) | as above | as above |

Note on `falsifiable / corrigible / convergent`. Formal learning theory has all three as exact
terms and orders them (R3 below).

Note on `parameterizable` against `identifiable`. Parameterizable: a map from parameter values
onto the family exists. Identifiable: that map is one-to-one, so the value can be recovered from
the object. `[read]` W:Identifiability.

Note on `localizable` against `local`. "Local" says where a property is checked. "Localization" is
an operation that makes chosen elements invertible. `[read]` W:Localization.

---

## Relations

Each entry: the tags; the relation; the evidence; an example.

**R1. `renormalizable` presupposes `parameterizable`. Exact.**
The definition of renormalizable quantifies over an already-declared parameter set: the coarse
theory must be the same form "by a certain change in the parameters". `[read]` W:Renormalization
group. Without declared parameters the definition cannot be stated. Example of parameterizable
without renormalizable: a theory needing "an infinite number of counterterms", hence infinitely
many new parameters. `[read]` W:Renormalization. Row 1, formal → foundational: the later rung adds
something the earlier lacks, and needs the earlier.

**R2. `parameterizable` and `corrigible`: one-way dependence through identifiability.**
"The error can be located in it" is, in statistics, identifiability: different parameter values
give different observable behaviour. `[read]` W:Identifiability. Parameterizable without
corrigible: a non-identifiable model; two parameter settings are "observationally equivalent", so
an error cannot be assigned to a parameter. Corrigible without parameters: the class of all finite
languages is identifiable in the limit from positive data by a learner that guesses the set seen
so far; no parameter structure is used. `[read]` W:Language identification in the limit. So the
two tags of the `formal` column are independent in general, and each has an example without the
other.

**R3. `falsifiable` IMPLIES limit-`corrigible`; the converse fails.**
Theorem: a learner that reliably identifies the correct hypothesis exists if and only if each
hypothesis is a finite or countable disjunction of refutable hypotheses. `[read]` SEP-LF §3.3
(proof in Kelly 1996, not read). A refutable hypothesis is the one-term case. Example of
corrigible-in-the-limit without falsifiable: "all but finitely many swans are white" against "all
but finitely many are black". Neither is falsifiable; a learner still converges to the right one.
`[read]` SEP-LF §1.4. So in this exact sense corrigibility is the WEAKER condition. With a
refutable hypothesis the bold generalizer needs at most one change of mind. `[read]` SEP-LF §4.2.
Convergence does not come with a signal that it has happened. `[read]` W:Language identification
in the limit.

**R4. `falsifiable`, `corrigible`, `indexable` are each relative to a hypothesis class.**
Refutability and verifiability "are not absolute but relative to a set of alternatives".
`[read]` SEP-LF §3. Identification in the limit is said of a class of languages, not of one
language; Angluin's conditions are stated for an indexed class. `[read]` W:Language identification
in the limit. So `corrigible` presupposes `indexable` in this theory (the hypotheses must come as
a countable indexed family), and both presuppose a named class. Example: the regular languages are
not identifiable from positive data; the finite languages are; one finite language belongs to
both classes. `[read]` same, for the two learnability facts.

**R5. `irreducible` and `renormalizable`: compatible, at different levels.**
Evidence: IG1, IG2 as above. Example: rule 110, irreducible, coarse-grains to rule 0. Edge: the
proven example is trivial; the coarse description is chosen; the coarse-graining map is
irreversible. Wolfram's qualification, as reported by MW: when the rules are simple there is
"often still some superficial" regularity. `[read]` MW (the sentence is cut off on the page I
read).

**R6. `irreducible` and the fourth column, through Schur's lemma.**
A map between two irreducible representations that commutes with the action is either invertible
or zero. On one irreducible representation over an algebraically closed field such a map is a
scalar. `[read]` W:Schur's lemma. Consequences. (i) An irreducible unit is taken up by a
symmetry-respecting map either wholly or not at all. Graded uptake is impossible for it. (ii) On
an irreducible unit the map is "multiply by λ": the unit is an eigenvector. Its form is kept and
one number changes. That is `renormalizable` in the simplest case, with |λ| the scale and the line
kept. (iii) A non-invertible symmetry with a kernel needs a REDUCIBLE space: it is a nonzero
scalar on some irreducible sectors and zero on others. In the Ising case D kills the σ sector and
acts by nonzero numbers on the other two. `[read]` SHAO for the kernel; `[derived]` for the
sector reading. So "units sorted by one system into used and unused" is the list of irreducible
sectors on which the system's operator is nonzero or zero.

**R7. `renormalizable`, `coaxial`, `polarized` as scale, axis, sense.**
See test (d). As properties of a similarity transformation the three are independent: a homothety
with positive ratio changes scale only and fixes every line through its centre; a rotation fixes
one axis and changes no scale; the homothety of ratio −1 is "the reflection at the center" and
reverses every direction with no change of scale. `[read]` W:Homothety (the three cases k > 0,
k = −1, and that homotheties preserve or reverse the direction of all vectors); `[derived]` for
the rotation and the independence claim. As properties of ONE eigen-relation T v = λ v they are
not independent: a sense needs a line to be a sense along. Under the stated meaning ("about an
axis") `polarized` presupposes an axis. It does not presuppose that the axis is shared, which is
what `coaxial` says.

**R8. `coaxial` against concentric, collinear, homothetic.**
Coaxial = common axis (a line); defined as the three-dimensional analogue of concentric = common
centre (a point). `[read]` W:Coaxial; W:Concentric objects. Homothetic figures have a common point,
the homothetic centre, through which all lines joining corresponding points pass. `[read]`
MW:Homothetic. Collinear points lie on one line, "sometimes called an axis". `[read]` MW:Collinear.
In plane geometry "coaxal circles" does not mean circles about one axis of rotation: it means
collinear centres plus a common radical line. `[read]` MW:CoaxalCircles. Example joining them
`[derived]`: the circular sections of a cone are coaxial (their centres lie on the centreline)
and homothetic about the apex. A cone is the figure in which "share one axis at every scale" and
"scale about one point" hold together.

**R9. `localizable` and the "projective / invertible" family.**
Localization makes chosen elements invertible. The map R → S⁻¹R is one-to-one exactly when S has
no zero divisors; otherwise what S annihilates is lost. `[read]` W:Localization. Finitely
generated projective = locally free. Invertible = locally free of rank one. `[read]` W:Projective
module; W:Invertible module. So the exact notions behind "projective" and "non-invertible" are
DEFINED by localizing. The later tag's counterpart presupposes the earlier tag's counterpart. That
is the right direction for the ordering.

**R10. `localizable` and `polarized`: local against global. Independent.**
Every space is orientable in the small; orientability can fail around a loop. `[read]`
W:Orientability. Example of local-without-global: the Möbius strip. A chosen orientation or
polarization is exactly the kind of datum that cannot be read off any one small piece. Ampleness
is likewise global: every line bundle is locally trivial, so locally all look alike. `[memory]`
for the ampleness half.

**R11. `coherent` and `polarized` in wave mathematics: the same condition at degree one.**
Fully polarized = pure state = one coherent wave. Unpolarized = incoherent mixture of two opposite
polarizations. `[read]` W:Unpolarized light; W:Polarization (waves); W:Jones calculus. Within this
model "the two components are mutually coherent" and "the degree of polarization is 1" say the
same thing. What `polarized` adds, in the stated meaning, is not this. It is the reference to an
analyzer: where the state sits relative to that analyzer's axis, giving the fraction tr(ρΠ).

**R12. `polarized`, `projective`, `irreducible`.**
Fully polarized states are rays; rays are the pure states when the representation of the
observables is irreducible. `[read]` W:Projective Hilbert space. So "fully polarized" presupposes
irreducibility of the unit under its own observables. Later presupposes earlier.

**R13. `polarized` presupposes `parameterizable` and `indexable`.**
A polarization state is a point on a sphere given by Stokes parameters. `[read]` W:Stokes
parameters. In Arıkan's construction the synthesized channels are indexed 1..N and the sorting is
the choice of an index set. `[read]` ARI. Later presupposes earlier.

**R14. `irreducible` and `heritable`: in tension, in Shannon's line.**
An incompressible string has no description shorter than itself. `[read]` W:Kolmogorov
complexity. Reliable passage
through a noisy channel is possible only at rates below capacity, that is, only with redundancy
added; majority voting needs three copies to mask one fault. `[read]` W:Noisy-channel coding
theorem; W:Triple modular redundancy. Shannon's standard order (first remove all redundancy, then
add back redundancy matched to the channel) is `[memory]`. Example of heritable without
irreducible: a threefold repetition of a message. Example of irreducible that is not reliably
heritable: an incompressible message sent uncoded over a noisy channel at rate above capacity.
Both examples `[derived]` from the read statements. The redundancy that makes a thing heritable is
matched to a particular channel: "polar codes are channel-specific". `[read]` ARI.

**R15. `heritable` and `teleonomic`: independent in the broad sense, not in Mayr's.**
Mayr restricts teleonomic to systems run by "a program of coded information". `[read]`
W:Teleonomy. In von Neumann's automaton one object, the description, is both the program that is
executed and the thing that is copied to the offspring. `[read]` W:Von Neumann universal
constructor. So under Mayr's sense, teleonomic presupposes a persisting coded state, which is what
`heritable` names. Under the broad sense it does not: an attractor needs no stored description.
Example: a damped pendulum reaches rest from many starts. `[derived]`

**R16. `teleonomic`, `renormalizable`, `polarized`: non-invertible maps give a direction.**
Renormalization transformations are "lossy" and need not have an inverse. `[read]`
W:Renormalization group. Along any chain of processing, information about the source cannot
increase. `[read]` W:Data processing inequality. Arıkan's Z is a supermartingale. `[read]` ARI.
`[derived]`: a family of non-invertible maps has a built-in order of composition (it can be run
one way only), a quantity that moves one way, and fixed points it runs toward. A flow to an
attractor, a coarse-graining flow, and a polarizing recursion are three instances. This is the
one formal place where "direction" in the sense of an arrow, as opposed to a handedness, comes
out of non-invertibility itself.

**R17. `renormalizable` and `polarized`: what flows and what cannot.**
Under the flow the parameter values change; the symmetry lines and their anomalies do not.
`[read]` SN §1; SHAO §8.1. A preserved non-invertible line forbids the trivial end point. So the
two tags of the foundational column describe complementary data: the continuous numbers that
change with scale, and the discrete structure that scale cannot change. Polar decomposition says
the same in one line: P carries the scales, U carries the rest.

**R18. `polarized` and `coaxial` as words.**
Polar vector and axial vector are the two opposed kinds (P9). A thing with a sense along a line
and a thing with a sense of turning about a line behave oppositely under reflection.

**R19. `polarized` and `falsifiable` / `corrigible` through projection.**
A measurement by a particular system is a projection; a projection onto a subspace annihilates
exactly the states orthogonal to it. `[read]` W:Measurement in quantum mechanics; W:Projection.
Corrigibility in Shannon's sense is bounded by the capacity of the particular channel. `[read]`
W:Noisy-channel coding theorem. So in information theory the particular system already appears in
the exact counterpart of `corrigible`.

**R20. `coherent` is relative in its sheaf sense.**
"The definition of coherent sheaves is made with reference to a sheaf of rings." `[read]`
W:Coherent sheaf. And a coherence theorem concerns free structures; in a particular algebra some
diagrams may still fail to commute. `[read]` nLab:coherence theorem.

**R21. `heritable` as "hereditary": the mathematical word points a different way.**
In mathematics a hereditary property is one inherited by all SUBOBJECTS (parts), not by later
states or descendants. `[read]` W:Hereditary property. A ring is hereditary when every submodule
of a projective module is again projective. `[read]` W:Hereditary ring. So the mathematical
"hereditary" is closure under passing to a part, and in ring theory it is specifically
"projectivity survives passing to a part". The sense in the tag (persisting to a later session)
has its exact counterpart in von Neumann's copied description and in what passes down a Markov
chain, not in the word "hereditary".

**R22. Rows read left to right.**
- Row 1 (irreducible → coherent → parameterizable → renormalizable). Renormalizable needs
  parameterizable (R1). Irreducible implies indecomposable but not conversely. `[read]`
  W:Irreducible representation. I found no formal relation between irreducible and coherent, and
  none that makes parameterizable need coherent, in what I read.
- Row 2 (heritable → falsifiable → corrigible → coaxial). The step falsifiable → corrigible runs
  the other way in formal learning theory (R3). Coaxial has no counterpart in learning theory that
  I found. The nearest, in my own reading, is convergence of all corrections to one limit.
- Row 3 (teleonomic → indexable → localizable → polarized). Indexed by I; localized at S;
  polarized with respect to a form. In mathematics each of the three is said relative to a named
  external object (F1, F2).

---

## Against

**A1. No exact mathematical sense of "polarized" means handedness or a direction about an axis.**
See F3. The stated meaning is a physicist's meaning (circular polarization). Mathematics calls
that orientation or chirality.

**A2. The stated meaning joins two things mathematics keeps apart.** "One definite direction"
(polar) and "one handedness, about an axis" (axial). W:Pseudovector.

**A3. In its operator sense, polarization is universal and canonical.** Every operator has a polar
factor; it is determined, not chosen (P4). A tag meaning "has a polar factor" holds of everything.

**A4. "How far a given system takes it up" is a property of a pair.** The fraction is tr(ρΠ): it
needs the state and the system's projector, symmetrically (P10). The brief says every tag
describes one expression alone. Only the first clause of the stated meaning (having a definite
state, being pure) is a property of the one thing. The second clause is a relation.

**A5. Polarization comes in degrees.** Degree of polarization runs from 0 to 100% (P10). Arıkan's
polarization is complete only in the limit (P11). A yes/no tag has no exact counterpart here
except "degree equals one".

**A6. In Arıkan's theory no single unit is polarized.** The family polarizes. A single synthesized
channel ends up good or bad for the given W.

**A7. The particular system enters before the twelfth tag.** Falsifiable is relative to a
hypothesis set (R4). Coherent, in the sheaf sense, is relative to a structure sheaf (R20).
Localization is always at a named set or prime (R9). Corrigible is relative to a hypothesis class
(R4) or a channel (R19). Irreducible is relative to the algebra that acts, and to the field
("absolutely irreducible"; W:Irreducibility (mathematics)). Heritable-through-noise is relative to
the channel (R14). The stated meanings of tags 5 and 9 say they name no system. Their exact
counterparts each need one named.

**A8. `falsifiable` is formally stronger than limit-`corrigible`, not weaker (R3).** If the row is
read as each rung adding a demand, formal learning theory has these two in the opposite order.

**A9. `irreducible` and `heritable` pull against each other (R14).** In coding theory, what has
nothing that can be cut is what cannot survive noise.

**A10. Schur's lemma against graded uptake (R6).** If a unit is irreducible and the system's map
respects the unit's symmetries, uptake is all or nothing. "How far ... depends on how it is
aligned" needs either a reducible unit or a map that breaks the unit's symmetry.

**A11. "Non-invertible symmetry" does not apply to a single operator on a state space.** SHAO:
no interesting non-invertible symmetry in quantum mechanics; 1 + η is the trivial, non-simple
case. An operator with R² = Π on a finite-dimensional space is, by that source, the kind of
example the definition is built to exclude, unless the model has extended local structure. On a
lattice the genuine case exists and has the form unitary × projector, with a square that mixes
with translation.

**A12. A polarization can itself be the non-invertible thing.** For abelian varieties it is an
isogeny to the dual (P7). So "polarized" does not sit opposite "non-invertible"; in that setting
it is an instance of it.

**A13. (a) is not exact.** A polarized variety is not a variety with a chosen embedding. It is a
variety with a chosen ample class (P7).

**A14. (c) is not a flow.** It is a random two-branch recursion whose only common fixed points are
0 and 1 (P11).

**A15. `coaxial` and the "centre of gravity" image.** A centre is a point. Sharing a centre is
"concentric" or, for scalings, "homothetic". Sharing an axis is "coaxial", defined as the
three-dimensional analogue. And "coaxal" in plane geometry means a common radical line (R8).

**A16. `parameterizable`: the split into fixed and variable is not unique.** Parametrizations "are
not generally unique". `[read]` W:Parametrization (geometry). Two parametrizations of one family
can disagree about what is held fixed.

**A17. `renormalizable` as a sharp yes/no is disputed in its home field.** In effective field
theory "renormalizability" is called "a misnomer": non-renormalizable terms are suppressed, not
forbidden, and such theories still predict. `[read]` W:Renormalization.

**A18. `coherent` and `polarized` coincide in one exact model (R11).** A tag in the second folder
and a tag in the fourth have the same counterpart in wave mathematics when the degree is one.

**A19. Irreducible and renormalizable together: the proven case is trivial (R5).**

**A20. Teleonomic in Mayr's sense is not independent of heritable (R15).**

---

## Not read

Wanted and not read:

- Shannon 1948 itself. Used W:Noisy-channel coding theorem.
- Von Neumann 1956, "Probabilistic Logics ...". Only the bibliographic record. Its content above
  is `[memory]`.
- Von Neumann 1932, *Mathematische Grundlagen*, and his 1932 polar-decomposition and ergodic
  papers. Used Wikipedia.
- Murray and von Neumann 1936. Used W:Von Neumann algebra.
- Gold 1967 and Angluin 1980. Used W:Language identification in the limit and SEP-LF.
- Kelly 1996, *The Logic of Reliable Inquiry* (the proof of the characterization theorem).
- Wolfram 2002, *A New Kind of Science*, pp. 737–750. Used MW, which cites it.
- IG2 beyond the abstract. SHAO sections 3.2, 3.4, 4, 7, 8.2–8.3, 9. SN after section 1.
- Encyclopedia of Mathematics, "Polarized algebraic variety" (server error). Sijsling, "What is a
  polarization?" (PDF; no reader). Mumford's original definition.
- Wikipedia "Localizable measure space" and "Behavior, Purpose and Teleology" (no such pages).
- Segal 1951 on localizable measure spaces; Wightman 1962 on localizability.
- Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*.

Claims made from memory (each is marked `[memory]` where it occurs):

- The exact statement of the bipolar theorem.
- That the polar angle is undefined at the pole.
- That different polarizations can give different quantizations and that suitable ones may not
  exist.
- Malus's law by name.
- That ampleness is a global, not a local, condition.
- The content and threshold result of von Neumann 1956.
- Shannon's separation of source coding from channel coding.
- NOT used above, but relevant and unverified: (i) the Fredholm index of an operator equals the
  index of its polar factor, and for a Toeplitz operator equals minus a winding number; this would
  be the standard mathematical form of "a winding number that lives only in the polar factor".
  (ii) Massless particles with helicity are not localizable in the Newton–Wigner sense; this would
  be a tension between `localizable` and a handed, polarized object. (iii) A measure space is
  localizable exactly when its L∞ is the dual of its L¹, i.e. a von Neumann algebra.

Statements marked `[derived]` are my own short calculations. None was checked against a source.
