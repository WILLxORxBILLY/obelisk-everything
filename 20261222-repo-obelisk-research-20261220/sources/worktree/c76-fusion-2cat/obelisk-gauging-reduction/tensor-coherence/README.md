# C76 under tensor coherence

**One coherent interaction on two copies of the same free wire detects C76.** In the quaternion chart, return 2 means C76. Return 6 or −2 means zero twist. The sign choice for lifting the central half-turn to exchange wires can remain unknown. The old four-wire diagonal insertion collides throughout the new menu.

This is an operational result. All 16 interactions in the multiplicative menu have trivial scalar tensorator class on either fusion law. Observing only that class loses the distinction.

[Lean proof](TensorCoherence.lean) · [Guarded comparison](Probe.lean) · [Main kernel log](coherence.txt) · [Guard log](probe.txt) · [Exact replay](verify.py) · [Signed results](verify.txt) · [Unsigned results](magnitude.txt) · [Audit](replay.log)

![Shared translation, mixed gate, cyclic return and the two conditions for closure](cycle.png)

## Problem and choices

The unknown t is zero or C76 on a fixed two-site quaternion boundary with an odd central crossing. Keep the seed giving the unlabelled free wire R, induction, restriction, adjunction and canonical monoidal comparisons, composition, matched duals, cyclic rotation on a closed word, and averaging over **one shared** translation of that word. Close by the signed trace of the resulting matrix. The starting record includes all finite continuations of the [previous collision language](../naturality/README.md). Common scalar coefficients and processing are allowed. The proof carries that entire obstruction forward in this file.

Remove the right to insert arbitrary polynomials in stabilizer actions. Admit an invertible natural endomorphism J of the binary product as a physical operation. It acts identically when either argument is the unit. Test the strong requirement that J is multiplicative separately for composition in either argument, including exchange objects. On a simple pair the product is simple, so a complex-linear natural endomorphism acts by a scalar j(a,b). Inclusions and projections extend it to sums, acting trivially on multiplicity spaces. With the associators understood, the two equations are

    j(ab,c) = j(a,c) j(b,c)
    j(a,bc) = j(a,b) j(a,c).

They imply the ordinary tensorator equation

    j(a,b) j(ab,c) = j(b,c) j(a,bc).

Consequently the positive one-use conclusion also holds for the weaker tensorator requirement alone. The enumeration, unsigned lower bound and class obstruction use the stronger two equations. General pentagon solutions need not be multiplicative in each slot. This study concerns the pointed boundary endomorphism category, with its equivariant maps. It makes no claim that natural transformations can be synthesized by the canonical adjunction alone.

## Classification before searching

The guarded law on the eight simples has labels (n,e) with n modulo four and e modulo two. Its product is

    (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e+f mod 2).

Write x = n mod 2. The guarded central half-turn z acts by (−1)^x on this simple on both sites. The proof of grades in Probe checks the actual phase function and both grade laws. The neutral generator r and exchange generator M obey rM = Mr³. In a commutative cancellative phase group this forces the images of r and r³ to coincide. Thus r² is killed, every image has square identity and the phase factors through (x,e). TC.factors proves the cancellation directly. In complex phases the two square roots of one are ±1.

The complete sign menu therefore consists of four bits. For the pair of grades (x,e) and (y,f) the exponent is

    p x y + q x f + r e y + s e f   modulo 2.

Here r in the formula is a coefficient. Codes are printed in p,q,r,s order. TC.exactly proves uniqueness and existence, TC.coherent proves the tensorator law and TC.census counts the menu. The earlier reflection fails on three copies of the neutral generator. On those inputs its phase at (1,1) is positive, at (2,1) positive and at (1,2) negative. TC.old_fails checks both failures.

![All 16 coherent sign rules and possible returns](codes.png)

## A gate without an index lookup

Use **0100**. On a composable pair A,B apply the central involution Z to A if the endpoints of B differ. Keep B unchanged. This rule is defined on every block. No experiment selects an exchange summand, a simple line, a helper index or an individual translation. In the reduced chart Z acts on a free tag by left multiplication by z = −1. The central element is the unique nonidentity square in the cyclic stabilizer. Only the coherent joint operation is supplied. The decoder needs no multiplication table.

Intertwiners commute with Z and preserve endpoints. Z acts diagonally on a composite because its multiplier vanishes, and the offsets of two successive arrows add modulo two. These facts give the two tensor laws directly. The gate is a self-adjoint involution. TC.central, natural, on_wires and closed_maps record the wire and intertwining identities. The full sign rules satisfy the laws on simples by TC.bi. The symmetric rule **1000** works as well. It changes the sign only when both central eigenvalues are negative.

The mixed operation has a two-product decomposition, identity times the same-site projector plus Z times the exchange projector. This decomposition describes the operation and grants no independent access to those projectors. A single product with both unit laws is trivial. TC.pure_trivial and rank_two verify the sign version. For arbitrary nonzero scalar factors u(a)v(b), the two unit conditions separately force u and v to be constant.

## Why the new closure works

The previous diagonal circuit traces a regular helper and acts on an equal-endpoint detector pair. Only identity and the half-turn occur in either slot of a multiplicative interaction there. The coefficients of quarter-turns 1 and 3 vanish. TC.old_blind uses the previous exact criterion to prove the collision for every code.

Instead form a loop RR. Cyclically shifting the cut of this two-wire loop exchanges the positions of two identical R wires. It does not permute copy factors independently of their payloads. In the signed chart a shared translation g takes a wire a of offset e to ga with sign (−1) raised to t e X(g) X(a), where X(i)=1, X(j)=0. Site shift Y has Y(i)=0, Y(j)=1. The two wires a,b have common offset e = Y(a) XOR Y(b).

For the mixed gate, following translation, interaction and rotation, a return requires

    b = z^e g a,    a = g b,    e = Y(g),    g² = z^e.

The second input b is forced for each g,a. TC.contraction checks this elimination inside the actual sum. Each allowed g has eight starting labels and the shared projector divides by eight. The joint sign reduces to (−1) raised to t e X(g). For e=0, ±1 each contribute +1. For e=1, ±j contribute +1 each, and ±k each contribute (−1)^t. Reversing the lift of Z flips all four exchange contributions. The decoder tests equality to 2.

![Signed contributions and effect of reversing the central lift](returns.png)

For general codes TC.inverse_walsh expands the signs in the two central shifts. The four-term expansion is an evaluation technique. It adds no polynomial operations to the physical menu. TC.branches, sectors and formula give

    return = 2 + 4 (−1)^s (1−t) (p XOR q XOR r).

TC.exact_test proves necessity and sufficiency for this readout via Obelisk.recovery_iff_constant_on_fibres. The signal bit survives the shear x ↦ x+e on both wires. A rule itself fixed by this shear has zero signal by TC.fixed_lift. A choice of either lift with a common decoder is sufficient. Requiring the numerical rule to remain identical under that change is stronger.

## Gauge and unsigned limits

For each code and law, a trivializing cochain with values in quarter turns is

    c(n,e) = p x + (q+r)(n+t e) + 2q x e + s e   mod 4.

TC.gauge checks c(a)+c(b)−c(ab) equals twice the gate bit. TC.class_collision proves that any observation giving all scalar coboundaries the same base reading in both theories collides, even if given the entire menu and the old record. Applying a gate relative to fixed wire closures supplies more information than its class. Coherence alone does not distinguish which physical gate is present.

![Two magnitude measurements using the same unknown lift](magnitude.png)

If only the magnitude of this cyclic return is available, a single code always collides for at least one lift. The complementary codes 0100 and 0101 give magnitudes summing to 8 at zero and 4 at C76. TC.unsigned_lower and unsigned_upper prove the exact two-query minimum for this menu with an unknown **shared** lift. A newly adversarial lift on each call can force magnitude 2 on every query. The bound does not cover all possible measurement circuits.

## Verification and limits of the formalization

* [Probe.lean](Probe.lean) imports Obelisk and directly uses its continuation and guarded transport results. The initial heavier probe with an extra analysis import was stopped under load. The final proof derives both guarded tables from the core reduction for every rational decoration, every embedding and every axis. The new phase and grade test is direct. The [parent analysis guard](../naturality/probe.txt) remains frozen.
* [TensorCoherence.lean](TensorCoherence.lean) contains 191 audited theorems, 40 in TC. The other 151 are carried forward. The probe has ten. Both files passed Lean 4.36.0 separately with `lean -j1 -DwarningAsError=true`. Only propext, Classical.choice and Quot.sound occur. The categorical interpretation of the block equations and the extension to direct sums are written deductions. Lean checks the finite chart, collision language, coherence equations, sums, decoders and lower bounds.
* [verify.py](verify.py) uses the frozen unreduced fibre solver. The free wire phase is the difference of the site cochains evaluated at the original input. A preliminary implementation applied an extra source sign and failed on graph 0145abef, zero twist, boundary coordinate 1. The corrected action uses that difference once. The normalized central lift includes the source-dependent square-root correction in doubled modulus. Both lifts pass the involution and intertwiner equations. The [216 rows](returns.json) cover 4 quaternion graphs × 8 boundary coordinates × 3 axes × 2 twists, plus 24 auxiliary order-16 cases with twice the scale. Rows are group, stabilizer, twist, order and the two lists of 16 raw returns.
* The native [finite replay](checked.json) finds collision rows 0 and 24 and one separating bit. The [raw and magnitude replay](magnitudes-checked.json) checks both lift choices, shifting signed scores by two for nonnegative encoding. The [local recovery tool](magnitudes-recovery.json) agrees. [magnitude.py](magnitude.py) tests all 120 unordered pairs, finding [16 optima](magnitudes-pairs.json). Each native run was repeated with its expected SHA-256.
* The [staged audit](replay.log) includes [19 historical fixtures](replay/fixtures.log) and [15 subsequent controls](prior.txt). For fresh sequential verification run `bash replay.sh` in this folder. Use `python3 -B figure.py` on macOS to regenerate the figures. [Queries](queries.txt) · [Source hashes](sources.sha256) · [Manifest](SHA256SUMS). No builds were run.

## 1. What the record forced

Multiplicativity forces a two-bit grading per input. Exactly eight of the sixteen pairings detect C76 in the cyclic return. The old independent diagonal power criterion misses every one of them.

## 2. What it did NOT force

The idle return is 2 at both twists. Their full canonical records coincide. Even the cohomology classes of all sixteen scalar gates agree. The operational result supplies one coherent coupling, a fixed two-site preparation, matched wire duality, a cyclic cut, a shared average and scalar readout. It assumes neither arbitrary stabilizer polynomials nor a calibrated sign for the lift.

## 3. Exact minimum repair

One physical coherent gate and one signed equality bit are necessary and sufficient. Two free wires attain this bound. No claim is made about universal wire width. With only magnitudes of the specified return, the exact minimum is two queries for an unknown shared lift.

## 4. Next foundational reduction

Remove the physical choice of a lift even up to sign. Require the actual coupling to be fixed under every allowed relabelling. For a single cyclic insertion the shear already kills the signal. Determine whether arbitrary compositions of shear-fixed interactions and canonical operations still collide. The present single-insertion obstruction leaves that question open.
