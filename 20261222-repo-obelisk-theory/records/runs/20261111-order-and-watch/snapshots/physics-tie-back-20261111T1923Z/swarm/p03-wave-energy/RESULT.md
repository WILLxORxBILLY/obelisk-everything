# p03-wave-energy: the wave reading and the energy reading

Agent-written, 2026-11-11, scratch package of the validation swarm. Unfiled exploratory work; no
tracker, no ledger. Nothing here is the owner's wording except text marked [OWNER].

Scripts (all in this folder, run with `cd` here and
`PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`):
`s4_dalembert.py` (output `s4_dalembert.out`), `s5_energy.py` (output `s5_energy.out`),
`fourier_telegraph.py` (output `fourier_telegraph.out`).

Conventions. Meridian half-plane at a fixed direction theta, coordinates (r, h): r distance from
the axis, h height. Surface Sigma: r + h = 1. A = (0, 1). Depth D = 1 - h. A place p = (r, h)
with r + h > 1. Down landing p_dn = (r, 1 - r); across landing p_ac = (1 - h, h); common arm
length d = r + h - 1. Mirror point p* = (1 - h, 1 - r) (reflection of p through the line of Sigma).
"Law region" = places where both arms land on the surface: 0 <= r <= 1, h <= 1, r + h >= 1 (this
is what `RightAngleLaw.lean`, `law_iff`, line 171, proves for the agent's encoding; read, not built).

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| S4-geom | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | With down and across declared the two light directions (form eta = 2 dr dh in each meridian plane), the two cast points are exactly the end points of d'Alembert's interval, the lit strip is exactly the domain of dependence of the place, and the law region is exactly the domain of dependence of the surface. |
| S4-formula | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | d'Alembert's formula itself needs a second, separate choice: that the field obeys phi_rh = 0. Then phi(p) = half the sum of the surface values at the two cast points plus half the integral of the transverse rate over the strip; with any other law having the same light directions (mass, damping) the strip is the same but the weights are not. |
| S4-lattice | HOLDS | [PROVED] [COMPUTED] | On the lattice, phi(i+1,j+1) = phi(i+1,j) + phi(i,j+1) - phi(i,j) holds exactly, its solutions are exactly F(i) + G(j), it equals the continuum solution at lattice points with no discretisation error, and it gives three exact readings: mirror form, one-sided strip form, and the Courant-number-1 leapfrog. |
| S4-theta | HOLDS | [PROVED] | The cast geometry of S3 (each place lights only its own theta) forces the wave reading to be a family of uncoupled 1+1 planes: no non-degenerate 3D Lorentz metric has past cones confined to a meridian plane. |
| S4-mirror | HOLDS | [PROVED] [COMPUTED] | Reflection through the surface maps the law region one-to-one onto A's meridian section (interior and surface), preserves eta and reverses its time direction. |
| S5-kin | HOLDS | [PROVED] [COMPUTED] | In the form G = E^2 - |P|^2 on vectors from A: inside = time-like = a rest frame exists, surface = null, outside = space-like; m^2 = 2 E1 E2 (1 - cos alpha); sums of null vectors are time-like unless all parallel; rest energy is super-additive; elastic transfers are space-like. |
| S5-ident | NOT A THEOREM (model choice; enumerated) | [INFERENCE] | Six separate choices turn those theorems into a reading of the model: the form G with speed 1, depth as energy, across as momentum, landings as null contributions, additivity, and the energy weight of a contribution. None is forced by the cone. |
| S5-place | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Under the energy reading a place is space-like; its two landings are null on one generator, energies r and 1 - h; their gap is the arm length d, and s^2 (the `sep` of `WedgeLorentz.lean`) = E_dn^2 - E_ac^2. One place carries no rest energy. |
| W12 | HOLDS UNDER STATED CONDITIONS (as formulated here) | [PROVED] [COMPUTED] | Under the energy reading with additive contributions: a pattern's total lies in A's cone, inside it exactly when the pattern lands on at least two directions; every interior point is such a total; two interior points are equivalent under the cone's symmetry group exactly when their rest energies match; a balanced ("cone-like") pattern totals onto A's axis with all its energy as rest energy. Rest energy belongs to the pattern, never to a place. |
| F-dual | FAILS AS STATED; REPAIRED VERSION HOLDS | [PROVED] [COMPUTED] | The emission picture and the energy picture are not Fourier duals. They are the same plane carrying two Lorentz forms related by a 45 degree rotation (G after rotation = eta). The Fourier statement that holds: free emission has spectrum on the dual light cone, which in rotated frequency coordinates reads E^2 = p^2; a mass term puts it on E^2 - p^2 = m^2. In 3D no Fourier duality exists, because the theta direction carries no wave dynamics. |
| F-tele | HOLDS UNDER STATED CONDITIONS, CORRECTED | [PROVED] [COMPUTED] | Scattering (telegraph equation, the two-cast walk) does move wave content off the cone, but not inside it. In position space it moves the content strictly inside the lit strip and never outside. In frequency space it spreads the content over the whole plane, and once the overall decay is removed it sits on a space-like (tachyonic) shell. A positive mass needs a restoring term, not scattering. |

## Exact statements

### S4. The right-angle cast as the wave equation's solution formula

**Definitions.** In each meridian half-plane put the quadratic form eta(v) = 2 v_r v_h on
displacements v = (v_r, v_h). Call v causal if eta(v) >= 0 and future-directed if, in addition,
v_r >= 0 and v_h >= 0 (so time grows away from the surface). Null directions: v_r = 0 (vertical,
the down arm) and v_h = 0 (horizontal, the across arm). Coordinates tau = r + h - 1 (time since
the surface; tau = d at a place) and xi = h - r (position along the surface). Then
d_r d_h = d_tau^2 - d_xi^2, so phi_rh = 0 is the 1+1 wave equation with speed 1 in (tau, xi). The
surface Sigma is tau = 0, a space-like line for eta.

**S4.1 (causal geometry; conditions: down and across are eta-null).** (a) For a place p, its past
causal cone is the quadrant {r' <= r, h' <= h}. It meets Sigma in exactly the closed strip from
p_dn to p_ac, and the two end points of that strip are where the two null rays from p meet Sigma.
In (tau, xi) the strip is the interval [xi - d, xi + d] on tau = 0, which is d'Alembert's interval.
(b) Within the quadrant r, h >= 0, the future domain of dependence D+(Sigma) of the surface
segment is exactly the law region {r <= 1, h <= 1, r + h >= 1}. (c) A place q lies in p's cast
triangle (the closed region bounded by p's two arms and its strip) exactly when q's strip is
contained in p's strip.

**S4.2 (d'Alembert; extra condition: the field obeys phi_rh = 0, C^2 on the law region).** With
f = phi on Sigma and q = d phi / d tau = (phi_r + phi_h)/2 on Sigma, as functions of xi:

phi(p) = (1/2) [ f(xi_dn) + f(xi_ac) ] + (1/2) * integral from xi_dn to xi_ac of q(sigma) d sigma,

where xi_dn = 1 - 2r and xi_ac = 2h - 1 are the surface positions of the two cast points. The
value at p depends on surface data on the lit strip only, and on the surface values only at the
two cast points. It depends on the cast points' values alone exactly when the integral term is
zero, for example when q = 0 on the strip.

**S4.3 (other laws with the same light directions).** For phi_rh + (m^2/4) phi = 0 the value at p
is still fixed by data on the same strip, but through the Riemann function
R = J0(m sqrt((r - r')(h - h'))), which weights the whole strip and not only its ends.

**S4.4 (lattice; condition: lattice spacing 1/N, surface i + j = N).** For a lattice field phi(i, j):
(a) phi(i+1,j+1) - phi(i+1,j) - phi(i,j+1) + phi(i,j) = 0 for all i, j if and only if
phi(i,j) = F(i) + G(j) for some F, G. (b) Every continuum solution F(r) + G(h), sampled at lattice
points, satisfies the lattice rule exactly, with no discretisation error. (c) Mirror form: for
every lattice place p in the law region, phi(p) + phi(p*) = phi(p_dn) + phi(p_ac). (d) One-sided
strip form: phi(i,j) = phi(i, N-i) + sum over m = N-i, ..., j-1 of [phi(N-m, m+1) - phi(N-m, m)],
which uses only the strip's points on the two diagonals i + j = N and N + 1 (the lattice version of
"value and transverse rate on the strip"). (e) In the lattice coordinates (n, k) = (i + j, j - i)
the rule is the leapfrog scheme phi(n+1,k) = phi(n,k+1) + phi(n,k-1) - phi(n-1,k) at Courant
number 1.

**S4.5 (theta).** No non-degenerate Lorentz metric on a 3D region has every past causal cone
inside the meridian plane of its vertex. So if each place lights only its own direction theta (S3),
the wave reading is a family of separate 1+1 planes indexed by theta, with the degenerate form
2 dr dh and no theta term.

**S4.6 (mirror).** The map p -> p* = (1 - h, 1 - r) sends the law region one-to-one onto A's
meridian section {r >= 0, h >= 0, r + h <= 1}. It fixes Sigma pointwise, preserves eta, and
exchanges future and past. It sends a place's cast triangle onto the triangle inside A that lies
beneath the same strip. In 3D (times theta) the points with h = 1 (the top disc) all go to the
axis: (r, 1, theta) -> (0, 1 - r). Elsewhere the map is one-to-one.

**S4.7 (energy transport in the wave reading).** If phi_rh = 0, then phi_r^2 is constant along
every vertical line and phi_h^2 along every horizontal line. So the "down" energy component
reaches the down landing unchanged, and the "across" component reaches the across landing
unchanged, with no loss on the way. (This energy is the field's, a different notion from S5's
"depth as energy".)

### S5. The energy reading

**Definitions.** Read each point of the model as a vector K = (E, P) from A, with E = D = 1 - h and
P = r (cos theta, sin theta). Put G(K) = E^2 - |P|^2. A's cone is C = {E >= |P|}; the model's solid
cone is C cut at E <= 1. Interior C° = {E > |P|}, surface E = |P|, outside E < |P|. A
contribution is a null vector k = E_k (1, n_k) with E_k > 0 and n_k a unit horizontal vector. The
rest energy of K in C is M(K) = sqrt(G(K)).

**S5.1 (theorems of special-relativistic kinematics, given the form G).**
(a) K in C° if and only if some linear map preserving G and C (a Lorentz transformation fixing A)
carries K onto A's axis, as (M, 0, 0): a rest frame exists. A non-zero null K has no rest frame. A
space-like K has no frame with P = 0, but it has one with E = 0 (a pure transfer).
(b) For two contributions, G(k1 + k2) = 2 E1 E2 (1 - cos alpha), with alpha the angle between n1
and n2.
(c) For contributions k_1..k_n: G(sum) = sum over i < j of 2 E_i E_j (1 - n_i . n_j). The sum is in
C, and it is in C° exactly when at least two n_i differ.
(d) Super-additivity: M(K1 + K2) >= M(K1) + M(K2) for K1, K2 in C.
(e) For two states of the same rest energy M0, the transfer q = p1 - p3 has G(q) <= 0 (space-like
or null).
(f) The surface r = D is G-null exactly because the light speed in G is set equal to the cone's
slope, 1.

**S5.2 (choices, not theorems).** To read the model this way one must choose: (i) the form G, with
speed 1; (ii) depth as energy; (iii) across as momentum; (iv) that what a place sends to a surface
point is a null vector in that point's direction; (v) that contributions add as vectors (that
energy-momentum is conserved); (vi) the energy weight E_k of a contribution (for example the
landing depth D_s, or intensity times D_s, or intensity alone). Calling time-like points "stored
(rest) energy" is a seventh choice of words. Nothing in the cone forces any of them. W3 is
consistent with (ii) and (iii) without selecting them: [OWNER] "what the coordinates fundamentally
represent is gradients of energy."

**S5.3 (one place).** Under the reading, a place p is space-like, because G(p) = (1 - h)^2 - r^2 < 0
when r + h > 1. Its two landings are null vectors on its own generator theta, with energies
E_dn = r and E_ac = 1 - h. Then E_dn - E_ac = d, E_dn^2 - E_ac^2 = r^2 - D^2 = s^2 = d (d + 2D)
(R13; `WedgeLorentz.lean` `sep`, line 104), and G(landing_dn + landing_ac) = 0.

### W12. "Energy equivalence" shared by A's interior and cone-like patterns

[OWNER] W12: "consider that the A cone interior is its foundation of energy equivalence and that it
has that in common with any cone-like pattern observed in expressionspace".

**Formulation (agent's; conditions S5.2 (i) to (v), with any weights (vi)).** Take an emission
pattern: a finite family of places, each landing contributions on the surface along its own
direction. Its total is K = sum of its contributions. Call two interior vectors energy-equivalent
when some Lorentz transformation fixing A carries one onto the other.

**W12.1.** K lies in A's (unbounded) cone. It lies inside exactly when the pattern lands on at least
two different directions theta, and then M(K)^2 = sum over pairs of 2 E_i E_j (1 - cos(theta_i -
theta_j)).
**W12.2.** Every interior point (E, P) of the model's cone (E <= 1) is the total of a two-member
pattern of surface points whose energies add to E <= 1, for instance two members of energy E/2 at
directions theta_P +- arccos(|P|/E).
**W12.3.** Two interior vectors are energy-equivalent if and only if they have the same rest energy
M. So the equivalence classes inside A are exactly the level sets D^2 - r^2 = M^2 (hyperboloid
sheets), and every pattern with at least two directions belongs to exactly one class, M(K).
**W12.4 ("cone-like").** A pattern is balanced about A's axis (sum of E_i n_i = 0, for example a full
ring of equal contributions, which is the shape of a cone's cross-section) exactly when its total
lies on A's axis, and then M = E: all its energy is rest energy. Every pattern with at least two
directions is balanced about A's axis in its own rest frame.
**W12.5 (no inside).** Under the reading every place is space-like and every contribution is null.
Neither carries rest energy. Rest energy exists only for patterns, and it exceeds the sum of the
members' rest energies (S5.1 d). Places, contributions and patterns all keep their status under
Lorentz transformations, so this does not depend on the frame.
**W12.6 (with S3).** A single place, or any pattern confined to one direction theta, has M = 0. A
pattern split between theta and theta + pi has M^2 = 4 E_theta E_(theta+pi). Rest energy is set
wholly by the pattern's spread around the axis.
**Cases enumerated, not legislated.** If the energies add to more than 1, the total K lies below the
base, outside the model's truncated cone. The ray from A through K still runs through the interior
and meets the base at |P|/E < 1. Whether such totals mean anything in the model is open; this
package imposes no rule.

**W12-eta (second exact sense; condition: the interior carries the same wave field as the
outside).** If the interior field obeys phi_rh = 0 and joins the outside field at the surface with
matching value and rate (full transmission), then by S4.6 and S4.7 the energy that crosses the arms
of a place's cast triangle equals the energy that crosses the arms of the mirror triangle inside A,
and phi(p) + phi(p*) = phi(p_dn) + phi(p_ac). Under S1 (two different fields meeting at the
surface) or under any reflection rho > 0 (S2) this equality does not hold. It is stated only as
the limiting case.

### F. The Fourier claim and the telegraph claim

**F1 (support).** If phi is a tempered solution of phi_rh = 0, its Fourier transform is supported on
{k_r k_h = 0}. In the coordinates E = k_r + k_h and p = k_r - k_h this set reads E^2 = p^2. For
phi_rh + (m^2/4) phi = 0 the support is {E^2 - p^2 = m^2}, which lies strictly inside E > |p| on its
positive branch.
**F2 (what the two pictures really share).** On the same meridian plane, with R the rotation by 45
degrees, G(Rv) = eta(v). The emission picture and the energy picture are one plane carrying two
Lorentz forms that differ by a rotation. The frequency variable E is conjugate to tau (distance from
the surface, i.e. the cast length), not to depth below A. Any natural identification of the
frequency plane with the position plane (Euclidean or eta) puts the spectral null set along the cast
directions, not along A's surface; reaching A's cone takes the extra 45 degree turn.
**F3 (3D).** Under S4.5, a solution family phi(r, h, theta) = F(r, theta) + G(h, theta) has Fourier
support {k_r k_h = 0} times all angular frequencies: a pair of planes, not a 2+1 cone. A 2+1 Fourier
duality with A's cone is therefore impossible under S3.
**F4 (telegraph, position space).** For T (u_tautau - u_xixi) + u_tau = 0 (speed 1), and for its
lattice form, the two-cast walk with switching chance a, everything starting at a place arrives in
|xi - xi_p| <= tau, which is inside the lit strip. Nothing lands outside it, and the total is
conserved.
**F5 (telegraph, frequency space).** The causal Green function's transform 1/(T (k^2 - w^2) - i w)
is non-zero on the whole real (w, k) plane, so content lies off the cone on both sides. It
concentrates on the cone as T grows (no scattering). Put u = e^{-tau/(2T)} w: then
w_tautau - w_xixi - w/(4T^2) = 0, which is Klein-Gordon with m^2 = -1/(4T^2) < 0. Its real
frequencies lie on w^2 = k^2 - 1/(4T^2), outside the frequency cone. On the lattice the same holds
exactly: after removing the factor sqrt(1 - 2a), cos Omega = (1 - a) cos k / sqrt(1 - 2a) >= cos k,
so |Omega| <= |k|.

## Proofs and computations

**S4.1.** (a) eta(v) >= 0 with v_r, v_h <= 0 is the past quadrant; the past causal cone of p is
{r' <= r, h' <= h}. It meets r' + h' = 1 where r' in [1 - h, r], which is the segment from p_ac to
p_dn. Its end points lie on the boundary rays r' = r (down) and h' = h (across). In (tau, xi):
p_dn has xi = (1 - r) - r = 1 - 2r = xi_p - d, and p_ac has xi = 2h - 1 = xi_p + d. (b) Along any
past causal curve r + h does not increase. Let p be in the law region and suppose a past causal
curve from p first reaches the boundary r = 0 or h = 0. At that point r' + h' = h' <= h <= 1 (or
r' <= r <= 1), so by continuity the curve met r + h = 1 at or before that point, with 0 <= r', h'
<= 1, that is, on the segment. Conversely, if r > 1 the all-down ray reaches h = 0 at (r, 0), where
r + h > 1, without meeting the segment, and if h > 1 the all-across ray reaches r = 0 at (0, h) the
same way; so p is not in D+(Sigma). (c) q = (r', h') with r' <= r and h' <= h has strip
[1 - r', h'], which lies inside [1 - r, h], and conversely. Checked on the lattice:
`s4_dalembert.py` section 6, 0 mismatches on 6400 points. That check only tests the two extreme
paths; the argument above is the proof.

**S4.2.** phi_rh = 0 gives phi = F(r) + G(h), which is the classical d'Alembert form in (tau, xi).
Substitution gives the formula; its end points are xi_p -+ d, the cast points by (a).
`s4_dalembert.py` section 5: 200 random places, the end points asserted equal to the cast points,
max |formula - phi| = 8.9e-16.

**S4.3.** Put s = ab with a = r - r' and b = h - h', and f(s) = J0(m sqrt s). Then
d_a d_b f(ab) = f' + s f''. With z = m sqrt s, this is (m^2/4)(J0'' + J0'/z) = -(m^2/4) J0 by
Bessel's equation, and R = 1 on a = 0 and on b = 0. Section 7: finite-difference residual 1.3e-8.
The lattice massive rule with unit data on both arms gives -0.675 at (24, 24), where the massless
rule gives 1. So the ends alone no longer fix the value.

**S4.4.** (a) Write Delta_h phi(i, j) = phi(i, j+1) - phi(i, j). The rule says Delta_h phi(i+1, j) =
Delta_h phi(i, j), so Delta_h phi(i, j) = g(j) does not depend on i. Summing over j gives
phi(i, j) = phi(i, 0) + sum over j' < j of g(j') = F(i) + G(j). The converse is direct. (b) The
identity is algebraic in F and G. (c) F(r) + G(h) + F(1-h) + G(1-r) = [F(r) + G(1-r)] + [F(1-h) +
G(h)]. (d) G(j) - G(N-i) telescopes over m from N-i to j-1, and each step
G(m+1) - G(m) = phi(N-m, m+1) - phi(N-m, m). (e) Centred at the lattice point (i, j), the stencil
points (i+1, j+1), (i, j+1), (i+1, j), (i, j) are (n+1, k), (n, k+1), (n, k-1), (n-1, k) up to
relabelling. Computed exactly in integers, `s4_dalembert.py` sections 1 to 3: residual 0, converse
residual 0, mirror failures 0 of 861, one-sided failures 0.

**S4.5.** For a non-degenerate Lorentz metric g in 3D, the set of time-like vectors at a point is a
non-empty open cone in R^3. An open set contains vectors with v_theta != 0, and following one of
them leaves the meridian plane while staying causal. So the vertex's past causal cone, and its
intersection with the surface, spans a range of theta. That contradicts S3. Hence the cast
structure is given by the degenerate form 2 dr dh, one plane at a time. [PROVED]

**S4.6.** The map is an involution; the image conditions h* = 1 - r >= 0, r* = 1 - h >= 0 and
r* + h* = 2 - r - h <= 1 are exactly r <= 1, h <= 1 and r + h >= 1. Its differential is
(v_r, v_h) -> (-v_h, -v_r), so eta is preserved and the signs of both components flip. Section 9:
0 disagreements on 2e5 random points.

**S4.7.** d_h (phi_r^2) = 2 phi_r phi_rh = 0 and d_r (phi_h^2) = 0.

**S5.1.** (a) For K in C° put beta = P/E, with |beta| < 1. The standard boost with velocity beta
maps K to (M, 0, 0). Lorentz maps preserve G and the sign of E on causal vectors, so a null vector
stays null and has no image with P = 0, and a space-like vector stays space-like. For space-like K,
boosting along P with velocity E/|P| < 1 gives E = 0. (b) G(k1 + k2) = (E1 + E2)^2 - |E1 n1 +
E2 n2|^2 = 2 E1 E2 (1 - n1 . n2). (c) Expand the square; each pair term is >= 0, with equality
only for parallel directions. (d) The reverse Cauchy-Schwarz inequality K1 . K2 >= M1 M2 for future
causal vectors gives M(K1 + K2)^2 = M1^2 + M2^2 + 2 K1 . K2 >= (M1 + M2)^2. (e) G(q) =
2 M0^2 - 2 p1 . p3 <= 0 by the same inequality. (f) The null cone of E^2 - c^{-2} |P|^2 has slope c,
and the model's cone has slope 1. Computed, `s5_energy.py` sections 1 to 5 and 8: errors at most
1.4e-14; 0 violations of (d) in 2e4 pairs; max G(q) = -6.9e-5 in 2e4 samples; boost to the axis
correct to 1.5e-15.

**S5.3.** G(p) = (1 - h)^2 - r^2 < 0 because r > 1 - h >= 0. The landing energies are their depths,
r and 1 - h. Then E_dn - E_ac = r + h - 1 = d; r^2 - D^2 = (r - D)(r + D) = d (d + 2D); and both
landings point along n_theta. Section 7: 5000 random places, all space-like, errors <= 3.3e-16.

**W12.1 to W12.6.** W12.1 is S5.1 c. W12.2: with E1 = E2 = E/2 and n_(1,2) at theta_P +- beta,
cos beta = |P|/E, the sum is (E, |P| n_P) (section 4, error 5e-16). W12.3: boosts take K to
(M, 0, 0), and rotations about the axis then act trivially, so same M implies equivalence; Lorentz
maps preserve G, so equivalence implies same M. W12.4: P = 0 if and only if K is on the axis, and
then G = E^2 (section 6: rings of 2, 3, 7 and 64 contributions all give M = E_total). The
rest-frame statement is W12.3 applied to K. W12.5 is S5.3 and S5.1 d. W12.6 is W12.1 with
alpha in {0, pi}. Section 2: six members in one direction give G = 1.8e-15.

**F1.** The transform of phi_rh is -k_r k_h phi^. A tempered distribution u with P u = 0 for a
polynomial P is supported on {P = 0}. Then (E^2 - p^2)/4 = k_r k_h. With the mass term,
k_r k_h = m^2/4 gives E^2 - p^2 = m^2, and E = k_r + m^2/(4 k_r) > |k_r - m^2/(4 k_r)| for k_r > 0.
`fourier_telegraph.py` sections 1 and 2: spectral power off the axes 2.6e-32 of total; the mass
shell is checked inside the cone.
**F2.** With R the 45 degree rotation, (R v)_r = (v_r - v_h)/sqrt 2 and (R v)_h = (v_r + v_h)/sqrt 2,
so G(R v) = (R v)_h^2 - (R v)_r^2 = 2 v_r v_h (`s5_energy.py` section 9, error 3e-15). In
e^{i(k_r r + k_h h)}, k_r r + k_h h = E (r + h)/2 + p (r - h)/2, so E is conjugate to (r + h)/2,
that is, to tau. Under G, the down arm direction (0, -1) has G = +1 (time-like) and the across arm
(-1, 0) has G = -1 (space-like). In the energy picture the casts are not light rays.
**F3.** Transform in r, h and theta separately; theta enters only as a parameter.
**F4.** Each walk step changes xi by exactly +-1 and tau by 1. `fourier_telegraph.py` section 5:
a = 0.1, tau = 30, mass outside 0, total 1 to 1e-12, mass at the two ends 0.0471 = (1 - a)^(tau-1)
for a half/half start.
**F5.** The substitution is direct: T u_tt + u_t = e^{-t/2T} (T w_tt - w/(4T)). Lattice: the step
matrix is M(k) = diag(e^{-ik}, e^{ik}) [[1 - a, a], [a, 1 - a]], with trace 2(1 - a) cos k and
determinant 1 - 2a. Dividing by sqrt(1 - 2a) gives determinant 1 and eigenvalues e^{+-i Omega}
with cos Omega = (1 - a) cos k / sqrt(1 - 2a). Because (1 - a)^2 > 1 - 2a, cos Omega > cos k when
both are real and cos k > 0 (and symmetrically near k = pi), so |Omega| <= |k|. Section 4: for
a = 0.05 and a = 0.2 the space-like inequality holds on every k with real Omega (3866 and 3358 of
4001 k values; the rest are overdamped), and every |eigenvalue| <= 1 for k != 0. At k = 1,
Omega^2 = 0.9982 against the continuum 0.9975 (a = 0.05), and 0.9580 against 0.9600 (a = 0.2).
Section 3 (continuum density, box |w|, |k| <= 20) found: the density is positive everywhere; the
weight within 0.2 of the cone rises with T (0.954 at T = 32, origin cut 0.5). The split between
inside and outside depends on how much of the neighbourhood of the origin is cut out (strictly
inside 0.03 to 0.44, strictly outside 0.31 to 0.96 across the runs). So no claim is made about which
side holds more. The robust statement is "spread to both sides, and in the w variable on the
space-like shell".

## Testable hypotheses

1. **H-S4a, separability.** Measured: within one direction theta, the field on the place lattice;
   statistic = rms of the mixed second difference over rms of the second differences. Predicted, if
   the right-angle rule is a field law (phi_rh = 0): the statistic is about 0, at the noise level.
   Refuted by a statistic well above noise. Synthetic test: yes. `s4_dalembert.py` section 8: wave
   field 4e-16, wave + 1% noise 0.061, diffusion field with the same boundary values 0.646. The
   statistic separates the two laws.
2. **H-S4b, surface determines the law region.** Measured: prediction error of the strip formula
   (S4.4 d) from surface data on two diagonals, for places inside and outside the law region.
   Predicted: exact inside; outside (r > 1 or h > 1) not determined by surface data. Refuted by
   inside errors above noise. Synthetic: yes.
3. **H-W12, direction spread builds interior.** Measured: in a world that implements S2 with
   additive energy-momentum (S5.2 v), where absorbed contributions settle, as a function of their
   spread over theta. Predicted: single-direction input settles on the surface (M = 0); balanced
   input settles on the axis; in general depth = total energy and offset = |total momentum|.
   Refuted by interior deposition from single-direction input under that rule. Synthetic: yes, but
   it only tests internal consistency, since the rule is built in. On real records it needs a
   mapping of directions and energies that does not exist yet.
4. **H-F, the scattering signature.** Measured: the response of the surface to one lit place, over
   tau, Fourier analysed. Predicted with smearing (S6 b): the k = 0 component is conserved; the
   others decay at the common rate; after removing that rate the frequencies satisfy
   cos Omega = (1 - a) cos k / sqrt(1 - 2a) (space-like); the end-spike weight is
   (1 - a)^(tau-1). With removal (S6 a), the k = 0 component decays. Refuted by mismatch between the
   a fitted from the shell and the a fitted from the end spikes. Synthetic: yes.
5. **H-strip, no arrival outside the strip.** Under any medium built from down and across steps,
   nothing lands outside the lit strip. An arrival outside the strip refutes either the cast
   geometry or the claim that the medium uses only these steps. Synthetic: yes.

## What rests on what

- S4 rests on W1 ([OWNER] "cast a 90 degree angle straight down and straight across to reach two
  points on the cone") and on the cone's 45 degree shape (brief section 0.8). The extra choice of
  eta (down and across as light directions) is the agent's. d'Alembert's formula additionally
  rests on choosing the law phi_rh = 0, which no ruling makes. S4.5 rests on S3 ("own direction
  theta"). The law region and domain-of-dependence identification agrees with `RightAngleLaw.lean`
  `law_iff` (agent's encoding, not approved).
- S5 rests on the identifications S5.2; W3 is compatible with them but does not select them. S5.3
  links to R13 and `WedgeLorentz.lean` `sep` and `lform`; lform is -G as a bilinear form.
- W12 as formulated rests on S5.2 (i) to (v), on S3 (for W12.6), and on W12's own words. It does
  not give any place an inside (brief rule 7); it does not touch activation; it imposes no rule on
  casts landing on nothing (cases enumerated only). W12-eta needs full transmission at the surface,
  which conflicts with S1/S2 except in the limit rho = 0, and so is a limiting case only.
- F-dual corrects an earlier note (threadB, "dual (energy) light cone is the spectral support").
  F-tele corrects the reading "scattering puts content into the interior". It rests on S6 (b) (the
  two-cast walk) and the telegraph equation.
- Tension T6 (removal against smearing): H-F gives a spectral separator (the k = 0 mode).

## Not done

- No Lean. Nothing was built, per brief section 0.1. S4.4 and S5.1 are natural candidates for
  formalisation.
- No published source was opened in this package. The textbook facts (d'Alembert, the Riemann
  function, invariant mass, reverse Cauchy-Schwarz, support of Fourier transforms of PDE solutions)
  are proved here rather than cited. The name "Courant number 1 leapfrog is exact" is [MEMORY]; its
  content is proved in S4.4.
- The discrete massive lattice rule was not compared quantitatively with J0. Its value -0.675 is not
  claimed to match the continuum.
- The continuum spectral split inside versus outside depends on the cutoff and was not resolved.
- W12 has other readings that were not formalised, for example a cone-like pattern meaning a
  place's own 90 degree cast. Under S5 that reading gives M = 0 (W12.6), so it cannot carry energy
  equivalence in this sense.
- The energy weight of a contribution (S5.2 vi) was not chosen. The theorems hold for any positive
  weights.
