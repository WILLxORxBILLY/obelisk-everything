# j3-tensions: the tensions, and consistency across packages (agent-written, 2026-11-11)

Package folder: `/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/j3-tensions/`.
Unfiled exploratory work. Nothing here is the owner's words except text marked [OWNER]; nothing is
adopted. Every wave-1 `RESULT.md` (p01 to p17) and every `verify/VERIFY.md` was read before this
file was written. Where a checker corrected a statement, the corrected statement is the one used here,
and the citation names the VERIFY line. Citations have the form `p06 RESULT l.15` (package, file,
line) and `p06 VERIFY l.122`; all under `.../swarm/`.

Scripts (all in this folder; run each as
`cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`,
output saved beside it as `<script>.out`):
- `j3_surface_split.py` -> `j3_surface_split.out` (T4: the two-sided split and the pressure balance).
- `j3_loop_normalised.py` -> `j3_loop_normalised.out` (T2, T3, R1, S7 in energy-normalised form;
  the approved place domain).
- `j3_narrow_end.py` -> `j3_narrow_end.out` (T5, R3: arrival per unit surface near A, four readings).
- `j3_t1_ledger.py` -> `j3_t1_ledger.out` (T1: build and burn on one energy ledger).

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| T1 build vs burn | RESOLVED: HOLDS UNDER STATED CONDITIONS | [PROVED] identity, [COMPUTED] regimes, [INFERENCE] reading | One store per patch with two terms, build from work taken in and barrier-gated release; over any steady or periodic regime, mean outflux = mean work taken in − mean interior dissipation (J4). Build alone is a ratchet; the release term is a separate law. |
| T2 door and threshold | RESOLVED: opening the door RAISES the threshold | [PROVED] [COMPUTED] | In energy-normalised form the round trip has spectral radius ≤ max ρ ≤ 1 for any passive interior, so switching on needs places that emit more than they get back (a supply) or a store-paid interior release (J2). p06's π²/8 drop below the mirror is a property of un-normalised weightings. |
| T3 bargain vs conservation | RESOLVED | [PROVED] | The bargain's Φ_A is a reflectivity, ρ_s = k̃_s Φ_s / c; its return is linear in I (p01 VERIFY l.31); its matrix G is c times the normalised round-trip operator T of J2; it conserves iff every ρ_s ≤ 1 (with k_x ≤ 1), and is then bounded. R2 survives. |
| T4 pressure balance vs ρ rule | RESOLVED: both hold, exactly, under Kirchhoff reciprocity | [PROVED] [COMPUTED] | Net change of the store is J = (1 − ρ) I − τ Ψ. With τ = 1 − ρ (p13's Kirchhoff tie) J = (1 − ρ)(I − Ψ): the three pressure states are exactly sign(I − Ψ) for every ρ < 1 (J1). With τ = 1 they agree only at ρ = 0. |
| T5 concentrate vs starve near A | RESOLVED: different quantities | [PROVED] [COMPUTED] | Per unit area under the sharp two-arm cast the whole population focuses on A like R²/(4√2(1 − t)); under strip spreading the density tends to R/√2 (finite); per unit height (total band) everything near A tends to zero except the sharp across-arm focus; one far place starves A in proportion to area (J3, p05 N6). |
| T6 removal vs smearing | RESOLVED: neither forced; separable; they factorise when both act | [PROVED] [COMPUTED] [SOURCE] | Two log-slopes in d (total arrival: −γ; sharp share: ln(1 − a)) identify them, for strips on the cone (r ≤ 1); a third, physical back-scatter, falls algebraically; cast-point-only records confound them (p04, p13, p11). |
| T7 roll-downhill vs held away | RESOLVED: both, at different boundaries | [PROVED] [COMPUTED] | The bargain is the closed, relaxational part (gradient flow; bounded under conservation); being held away needs an open boundary (supply far out and the surface's taking-in as sink) or a drive unbalanced around loops; σ > 0 iff s_i/(λ_i π_i) is not constant (p08 T7-c, p17 VERIFY l.130). Cycles need non-gradient dynamics (p14 A2). |
| T8 W8 vs patternless lowest state | RESOLVED: both hold, in different situations | [PROVED] maths, [INFERENCE] reading of W8 | With no field held the minimum is patternless; with a held field the equilibrium is patterned (∝ exp(βΦ)) and the marginal cost at a place falls by (Qu)_i inside a shared cast; the field needs a budget, so without supply the patternless state returns. "Apathy" stays out (settled). |
| X1–X18 | 18 cross-package clashes, each with a reconciled statement | mostly [PROVED] / [INFERENCE] | Same word for different quantities (ρ, barrier, threshold, work, smearing, structure, light direction, far out, T, λ, γ, D, E, Q); different unstated assumptions (two Lorentz forms; return route; place domain h < 1; strip past the base; medium normalisation). |
| J1 Kirchhoff split | HOLDS | [PROVED] [COMPUTED] | J = (1 − ρ)(I − Ψ) exactly when τ = 1 − ρ; 100.000% sign agreement on 200 000 random cases against 80.8% for τ = 1. |
| J2 normalised loop | HOLDS | [PROVED] [COMPUTED] | T = K diag(ρ/k̃) Kᵀ, symmetric, radius ≤ max_x k_x · max_s ρ_s ≤ 1; exactly 1.000000000000 for the lossless mirror on 276 places; 300 random passive interiors never exceed 1; switch-on gain g* = 1/radius ≥ 1. |
| J3 narrow-end densities | HOLDS (computed table and two closed-form limits) | [PROVED] [COMPUTED] | Two-arm: (R² + D²)/(4√2 D); strip-a limit R/√2 (0.7071 at R = 1, 1.4142 at R = 2); p17's feeding count per unit area tends to 1/(2√2) = 0.3536, not to zero. |
| J4 T1 ledger | HOLDS | [PROVED] [COMPUTED] | ⟨F⟩ = ⟨A⟩ − ⟨D⟩ on every periodic orbit or equilibrium; computed residual ≤ 1.3e−3 (window edge), 1e−16 at equilibria. |
| CORE | HOLDS UNDER STATED CONDITIONS (a candidate) | [INFERENCE] with [PROVED] parts | Six definitions and one balance law carry every confirmed claim, with four named closure families and three named readings kept outside the core; the classification of every claim is given. |

## Exact statements

Notation used throughout this file (reserved, to stop the clashes listed in B): ρ_s reflectivity of
patch s (share sent back) in [0, 1]; σ_s energy held as structure beneath s (≥ 0); τ_s share of the
interior's field Ψ_s that passes out; I_s arrival from outside; A_s taken in; Φ_s = τ_s Ψ_s the
interior's field leaving through s; K(x,s) inward medium kernel; K̂(s,x) return kernel; k_x = Σ_s K(x,s);
k̃_s = Σ_x K(x,s); γ removal rate per unit cast length; a switching chance per cell; d = r + h − 1 cast
length; D = 1 − h depth below A (never diffusion; diffusion constant is written D_diff); λ_loss a loss
rate; λ_n an eigenvalue.

### A. The eight tensions

**T1. Work taken in builds structure (R2); a burn consumes it (R6).**
*Reading under which both hold.* One store per patch (or per interior volume element) with two terms
that act on it, written in energy units:

  dS/dt = A − Rel(S, u) − D_int,  du/dt = Rel(S, u) − F,  F = outflux through the surface,

where A = (1 − ρ) I is the work taken in (p01 S2), Rel is a release that is barrier-gated (fast only
past a threshold), D_int ≥ 0 interior dissipation (p13 S2-b: only part of the taken-in energy becomes
durable structure; p14 VERIFY l.675: stored available work rises by at most W − ΔF_eq, and by at most W
over a cycle). Statements:
(a) [PROVED, J4] Over any equilibrium or periodic orbit, ⟨F⟩ = ⟨A⟩ − ⟨D_int⟩. With D_int = 0 and
A = Q b this is p09's C1, ⟨F⟩ = Q⟨b⟩ (p09 RESULT l.29; corrected to a lumped-patch identity whose use as
"the resolution" is [INFERENCE], p09 VERIFY l.33, l.200). [COMPUTED: `j3_t1_ledger.out`, residuals
−1.3e−3 on a cycle (averaging window edge) and ≤ 4e−14 at equilibria, with and without dissipation.]
(b) [PROVED, p07 RESULT l.32; p17 RESULT l.50] Without a release term the store is a ratchet: every
local build law of p07 undoes structure at most at rate λ_loss ρ and never surges; the Lean
`InteriorDynamics.Accretes` is the same ratchet (p17). So R6 is a second law, not a consequence of R2.
(c) [PROVED in model C, p09 RESULT l.28 with p09 VERIFY corrections] Constant build: one equilibrium;
trace < 0 gives a *locally* attracting steady state (not "exactly", p09 VERIFY C2); trace > 0 gives
repeated build-and-release cycles (Poincaré–Bendixson). A single burn-out needs b(0) = 0; under R2's
form b(0) > 0, so with steady supply a patch never burns out for good.
(d) [SOURCE + COMPUTED] The cycle exists only inside a supply window and with release fast against
build (p12 RESULT l.21, Sal'nikov; p14 RESULT l.50); in FitzHugh–Nagumo there is a band
0.3245 ≲ I < 0.3313 where rest and pulsing coexist (p14 VERIFY l.677).
So T1 is two regimes of one account, selected by the supply and the barrier, with the energy books
closed by (a).

**T2. Does opening the door raise or lower the loop's threshold (S7)?**
*Statement* [PROVED, J2]. Let the medium conserve (k_x ≤ 1), let the return run along the same strip
normalised at each patch, K̂(s,y) = K(y,s)/k̃_s, and let the interior be passive: what leaves patch s
is (Bz)_s with B = R + Γ(I − R), R = diag(ρ), Γ ≥ 0 with column sums ≤ 1. Then the round trip
place → arrival → split → back to places is T_B = K̂ᵀ B Kᵀ, its column sums are ≤ k_x ≤ 1, and its
spectral radius is ≤ 1. With Γ = 0, T = K diag(ρ_s/k̃_s) Kᵀ, symmetric and positive semidefinite, with
radius ≤ max_x k_x · max_s ρ_s. A place response e = g(T e + f) switches on (f = 0, g saturating,
p06 S7c) only when g'(0) · radius > 1, i.e. at a place gain g* = 1/radius ≥ 1.
Consequences: (i) opening the door (lowering ρ anywhere) never lowers the threshold, and raises it
strictly when ρ' > 0 everywhere (p06 T2(i), p06 RESULT l.111–125, confirmed p06 VERIFY); (ii) a passive
interior can at most restore the mirror's g* = 1 (computed: 300 random passive interiors, largest radius
1.000000000000); (iii) only an interior that gives back more than it took (store-paid, p01 T3) can push
g* below 1, and then only while its store lasts (p01 R1a: E(t) ≤ E(0)); (iv) g* ≥ 1 means a pattern
switches on only if places send out more than they receive, i.e. under a supply (p01 R1b: growth at
most linear, E ≤ E(0) + P̄t); this is S8's supply, and S7's threshold is where the near-equilibrium
branch loses stability (p14 S8c, p14 RESULT l.43); (v) with any interior drive f > 0 there is no sharp
threshold (p06 S7c). [COMPUTED, `j3_loop_normalised.out`: g* = 1.0000 mirror, 2.0000 at ρ = 0.5,
1.4606 at ρ = t or 1 − t, 1.3247 and 1.6509 at γ = 1, 3; active return 1.5× gives g* = 0.6667.]
*How p06's "π²/8" fits.* p06's weightings (uniform, area, footprint) are not energy-normalised: in the
uniform weighting a place with a long strip sends more in total, so the mirror is not the largest
possible passive return and redistributing between heights can raise λ1 by up to π²/8 (p06 RESULT l.15,
p06 VERIFY l.122). Under the conserving normalisation that drop is impossible. Both statements hold,
for different normalisations; p06's monotonicity in ρ (T2(i)), node counts and merge/split results
(T2(iii)) are statements about the matrix family Ks W R Ksᵀ and carry over, since T is that family with
w_s = 1/k̃_s.

**T3. The bargain's payoff "boosted by Φ_A × I" against conservation (S2).**
*Statement* [PROVED, p01 RESULT l.17, l.19, corrected by p01 VERIFY l.29, l.31]. Under c = κ, interior
output zero, return along the same strip, T = 0, the bargain's flow is the ledger's place flow with
reflectivity ρ_s = k̃_s Φ_s / c. Its return per patch is k̃_s Φ_s I_s, linear in I; the quadratic Φ I² is
the payoff of the functional F, not a returned flow. Its gain matrix is G = K diag(Φ) Kᵀ = c · T with T
the normalised round trip of J2 (identity checked to 1.4e−17, `j3_loop_normalised.out`). The bargain
conserves iff every lit ρ_s ≤ 1, given the medium budget k_x ≤ 1; then λ_max(G) ≤ c and every trajectory
is bounded for every T ≥ 0. A return larger than arrival is conserving only as release from the store.
R2 survives: with r continuous and non-decreasing and interior output growing with structure, a patch
under steady arrival has one globally attracting structure σ*(I), increasing in I (p01 RESULT l.22;
continuity added by p13 VERIFY l.158). The cooperative form Φ I²/(1 + Φ I) is a valid conserving return
but a new, super-linear model, not the bargain at small I.

**T4. The "pressure balance" (I against Φ_A) against the owner's rule with ρ.**
*Statement* [PROVED, J1]. The general conserving split at a patch is (out, in) = [[ρ, τ], [1 − ρ, 1 − τ]]
(I, Ψ) (p01 RESULT l.46), with Ψ the interior's field reaching the patch from beneath. The store beneath
changes at J = in − Ψ = (1 − ρ) I − τ Ψ (no dissipation, no lateral flow).
(a) τ = 1 (p01's candidate, Φ = Ψ): J = (1 − ρ) I − Φ; the three pressure states coincide with sign(J)
iff ρ = 0 (when Φ > 0); in general the outside pushes in only when I > Φ/(1 − ρ) and never at ρ = 1
(p01 RESULT l.20, p01 VERIFY l.32; the identification of "pressure balance" with sign(J) is [INFERENCE]).
(b) τ = 1 − ρ (Kirchhoff reciprocity, p13 RESULT l.15, conditions: linear, reciprocal, local
equilibrium): J = (1 − ρ)(I − Ψ). For every ρ < 1 the three states are exactly I = Ψ (balanced),
Ψ > I (interior leads, the store drains), I > Ψ (exterior pushes in); ρ only sets the rate. At ρ = 1
the patch is sealed both ways. So the other assistant's pressure balance is exact once its Φ_A is read
as Ψ, the field arriving from beneath, and the surface is reciprocal. [COMPUTED: 100.000% agreement on
200 000 random (I, Ψ, ρ) against 80.776% for τ = 1, `j3_surface_split.out`.]
(c) The conservation line I + Φ_A = R + T holds as I + Ψ = (ρ I + τ Ψ) + ((1 − ρ) I + (1 − τ) Ψ): R is
everything leaving outward, T everything entering the store.
Whether the surface is reciprocal is open: S8's far-from-equilibrium frame may void Kirchhoff (p13
RESULT l.15).

**T5. Near A: "a small area concentrates energy" against R3 ("far out lands little").**
*Statement* [PROVED closed forms, COMPUTED table, J3; p05 RESULT l.19 and l.94–110 with p05 VERIFY l.38].
Four different quantities, each with its own answer:
(a) One place, per unit surface, under a spreading beam: bounded by 2e/(Ω d²) at every height; no
concentration near A (p05 N4(a), N6(i)).
(b) One place, in total on a near-A target: at most density × area, so the narrow end starves in
proportion to its area (p05 N6(ii)); under S3 alone this fails (a place at height h ≥ 1 − ε lands half its
emission within ε of A at every departure, p05 N1).
(c) All places together, per unit true surface, uniform population, R the outer radius: sharp two-arm
cast gives (R² + D²)/(4√2 D), diverging at A (focusing of the across arms on the axis); strip spreading
(each place spread evenly over its strip, part below the base not counted) gives a finite limit R/√2;
counting places whose strip covers the point (p17's feeding region) gives a finite limit 1/(2√2) =
0.3536 per unit area. [COMPUTED: `j3_narrow_end.out`, e.g. R = 1 at t = 0.999: 176.78, 0.7094,
0.3536.]
(d) Per unit height (the whole band), the feeding region and strip-spread arrival tend to zero at A
(p17 RESULT l.51: ring-weighted feeding area (1 − (1 − t)²)(1 − t)/2); the sharp two-arm arrival per
unit height stays finite (R²/4 · 2π, from the across arms).
Hence p17's "patches near A receive little from anything" is true per unit height and false per unit
area; section 3's "small area concentrates" is true per unit area only under the sharp two-arm cast (or
for near places, d < d*(h) ≈ 0.8(1 − h)/β under spreading, p05 VERIFY N4(c)); R3's "far out lands
little" is true of one far place in total, given a medium that spreads or loses (p05 N3, N4; the
smeared-walk exception is a thin layer of depth about 0.25/λ at A, p05 VERIFY l.38).

**T6. Removal against smearing.**
*Statement* [PROVED + COMPUTED, p04 RESULT l.19, l.120; p13 RESULT l.23; p11 RESULT l.29].
(a) Neither is forced; they are separate parameters. With removal the same for both headings they
factorise: arrival at strip index k = e^{−γ d} P_a(K = k) (p04 Prop. 4).
(b) For a place whose strip lies on the cone (r ≤ 1) with known (or equal) emission: ln(total arrival)
has slope −γ in d and ln(share on the two cast points) has slope ln(1 − a); the pair identifies the
medium. Cast-point records alone cannot separate smearing at a from removal at γ* = −ln(1 − a).
(c) For r > 1 the total under pure smearing also falls with d if what lands below the base is not
counted (one of the owner's open cases; p04 VERIFY l.122). The test must be run on r ≤ 1 strips or
state its case.
(d) A physical scattering medium also scatters backward: then the far-side total falls roughly like 1/d
(asymptotically, p13 VERIFY l.162), a third signature between "holds" and "falls exponentially".
(e) A fineness signature: removal fades every fineness at the same envelope rate γ (p11 VERIFY l.119);
smearing fades coarse detail like ξ²(1 − a)/(8a), with a ceiling −ln(1 − 2a)/2 per cell for fine detail
(p11 RESULT l.29). (f) Spectral: smearing's content sits on a space-like shell after the decay factor is
removed (p03 F5, corrected p03 VERIFY l.277).

**T7. The bargain as roll-downhill-to-rest against S8 (held away from rest).**
*Statement* [PROVED, p08 RESULT l.23–25 with p08 VERIFY l.43; p14 RESULT l.53 with p14 VERIFY l.680;
p17 VERIFY l.130].
(a) The bargain is a gradient flow: F falls, and if c > q1 there is one rest state, reached from
everywhere, with zero net flow at every place (detailed balance). If c < q1, F is unbounded below and
runs away from far enough along the top mode; a metastable rest exists when T > q1 − c in the one-mode
reduction. Under conservation (T3) c ≥ q1 always holds, so the conserving bargain always relaxes.
(b) A gradient flow cannot pulse (p14 A2); bounded runs settle, unbounded ones diverge.
(c) Held away from equilibrium means a steady state in which some flow does not balance its reverse:
σ > 0 iff s_i/(λ_i π_i) is not the same at all linked places (p08 T7-c). This needs either a supply
with a sink, or a drive that is not balanced around closed loops (p17 VERIFY l.130: a directed 4-cycle
carries current 0.25 with no supply or sink; the two-cast walk is such a directed rule).
*Reading under which both hold:* the bargain (or any F) is the Lyapunov function of the closed part at
a fixed field and fixed boundary; S8's frame is the open system around it: supply far out or from the
surface's sending-back, sink at the surface's taking-in and at the background. On a closed reversible
lattice everything settles (Lean `LatticeDynamics.collect_run_tendsto`, p17 RESULT S8); pattern that
lives needs the open boundary.

**T8. W8 ("low energy = within a shared cast") against S8 ("the lowest state is patternless").**
*Statement* [PROVED maths, p08 RESULT l.33, p17 RESULT l.48; reading [INFERENCE], p08 VERIFY l.54].
(a) No field held: the minimiser is patternless (equal at every place).
(b) A field held fixed: the equilibrium is patterned, ∝ exp(βΦ) (Lean `drift_settled_log_gradient`),
not sameness; in the bargain the marginal cost of intensity at place i, ∂F/∂u_i, falls by exactly
(Qu)_i, the part of the cast it shares with expressed places, and the rest value of u_i rises strictly
with (Qu)_i. [OWNER] W8 "seeking a low energy state is actually the tendency towards being WITHIN the
cast of a cone that is sharing the same space" holds in this sense [INFERENCE: the reading].
(c) The field is the interior's output and needs a budget: with no supply it runs down (p08 S8-d) and
(a) takes over.
"Which is apathy" is removed in all three packages that met it (p08 S8-e, p14 S8a', p17 S8); activation
is given from outside (brief rule 8).

### B. Places where packages disagree, use one word for two quantities, or rest on unstated assumptions

Each item: the clash, then the reconciled statement.

**X1. Two Lorentz forms on the same half-plane.** p03 S4 makes down and across the light directions
(η = 2 dr dh): the arms are null, the surface is space-like, the cast is a family of uncoupled 1+1 planes
per θ (p03 RESULT l.25; the confinement comes from the field law having no θ derivative, not from the
form, p03 VERIFY l.270). p03 S5, `WedgeLorentz` and p16 use G = E² − |P|² from A: the surface is null,
the down arm time-like, the across arm space-like, 2+1 dimensions. p17 RESULT l.44 flags this.
*Reconciled* [PROVED, p03 F2: G(Rv) = η(v), R the 45° turn]: they are two structures, not rivals. η
governs how a cast propagates outside (per θ); G governs how contributions add as vectors from A (the
energy reading). A statement must name its form. Neither is adopted (S5's six choices, p03 RESULT l.28).
Under G every place is space-like and carries no rest energy (p03 W12.5); so p16's order test, which
sprinkles records *inside* A's cone, tests an order among things read as interior points (pattern
totals), not an order among places.

**X2. What returns to a place.** The brief's "a place gets back from exactly the strip it lights";
p01 and p08 build their return along the same strip; p02 S3f, p07 P07-12 and p17 S3(g) say otherwise.
*Reconciled* [PROVED, p02 RESULT l.20, p02 VERIFY l.36, p17 VERIFY l.84]: three readings, enumerated.
(i) Two arms only, mirror reflection: x receives reflected light only at its two cast points, and it is
other places' light; never its own unless d = 0. (ii) The whole right angle cast (R-wedge), mirror:
reflected light reaches x from exactly its strip, mostly others' light; its own light only from the
foot at height h − d/2. (iii) A return that retraces the arms, is diffuse, or is a telegraph walk with
reversal: x gets its own light back along the strip. p01's and p08's "return along the same strip"
(K̂ ∝ K) is reading (ii) or (iii), not (i). Under S6(b)'s forward-only walk a reflected share leaves and
never returns (p13 VERIFY l.163).

**X3. What a place's value depends on.** p17's restatement of S4 ("on data at its two cast points
only") is wrong; corrected (p17 VERIFY l.97, p03 RESULT S4.2): on the surface the rule needs values and a
transverse rate; a place's value is half the sum of the values at its two cast points plus half the
transverse rate summed over its strip. The strip is the place's domain of dependence; this supports
reading (ii)/(iii) of X2 for the wave reading.

**X4. "ρ" for four quantities.** Reflectivity (p01, p05, p06, p13); the supporting structure itself
(p07, where ρ ∈ [0, 1] is both); the step correlation 1 − 2a (p04 Prop. 2); a surface radius (p02 S3e).
*Reconciled:* structure is an energy σ ≥ 0; reflectivity is ρ = r(σ) with r continuous, non-decreasing,
values in [0, 1]. p07's laws are written in ρ-coordinates: p07 M0 dρ/dt = κ(1 − ρ)I with stored amount
E = ρ/κ is the case r(σ) = κσ (capped at 1); p01 uses r(σ) = σ/(σ + σ_h). Every p07 result is a
statement about the induced flow of ρ.

**X5. "Structure" in different units.** p01: σ per patch, energy. p09: σ per unit volume, released
energy Q per unit structure. p07: E = ρ/κ per unit area. *Reconciled:* stored energy = Q σ_p09 = σ_p01
= ρ/κ (per patch after integrating over the volume or area beneath it); work taken in builds structure at
rate b = A/Q in p09's units (so p09's ⟨F⟩ = Q⟨b⟩ is ⟨F⟩ = ⟨A⟩).

**X6. "Barrier" for four quantities.** p09 u*: the level of mobile energy that shifts a piece of
structure; p10 Theorem 6: stirring "lowers the barrier from u* to u* − s/λ_loss", which is the *gap*
from the stirred background to u*; p10 Theorem 7: ΔU, the potential barrier between the cold and the
unstable state, falling like (s_c − s)^{3/2}; p12: the Arrhenius constant E, which preheating does not
change; p10 Definition 2: a per-cell surface amount b. *Reconciled R8* [PROVED in each model]: stirring
or preheating below threshold leaves the barrier level (u*, E) unchanged and lowers the gap and the
potential barrier, so a smaller concentrated push suffices; stirring that lifts the whole region past
threshold ignites it alone (p12 RESULT l.20; p10 RESULT l.31–32, with p10 VERIFY l.722: the narrow-push
threshold falls faster than linearly). "Lowers the barrier" is wrong only if it means the level.

**X7. The ignition criterion in R6.** p09: a front exists without loss iff Λ = Qσ0/u* > 1, "exactly
'gives out more than it took to shift it'" (p09 RESULT l.24); p12: "every exothermic event does that;
the threshold is collective" (p12 RESULT l.15). *Reconciled* [PROVED]: per-unit release exceeding the
push is necessary, not sufficient. p09's Λ compares the energy density a burnt region releases with the
level its neighbours need; it is already collective. With loss the condition is √Λ ≥ 1 + √(2 λ_loss/k),
a rate balance, which is p12's form; ignition of a slice needs σ > σ_c ∝ λ_loss (p09 M5, Semenov's
δ = 1/e in p12). And W21's threshold requires threshold-type release; under KPP-type release any seed
spreads (p12).

**X8. Where a burn catches and where it stops (R7).** p09: base-lit burns reach h_reach > h_q in all
12 runs and reach A when surface loss is weak; h_q is a lumped *lower estimate*, not a bound (p09 VERIFY
l.24, l.131); ignition threshold σ_c ∝ 1/(1 − h) is lowest at the wide end (p09 M5); with fixed per-area
supply, cycling at one height implies cycling above it (p09 C4). p12: a front stalls at a definite h*;
in the full cone the critical steady solution peaks on the axis at z ≈ 0.35 (lossy base) or at the base
(insulated), δ_c ≈ 12.3 and 5.69 (p12 VERIFY C16); with an adiabatic surface the front reaches A.
*Reconciled* [COMPUTED in two models]: with release per volume and loss per lateral area, the burn
catches low (the wide end, or the lower axis), does not fade, and stops at a definite height that lies
between the lumped estimate and A; it reaches A when surface loss is weak or the surface reflects. The
cycling statement of p09 C4 is a different quantity (onset of build-and-release, not ignition) and does
not contradict it. Conditions both packages need and the record lacks: a loss law for energy leaving
from inside (p17 RESULT l.55; p12: S2 as written covers outside-to-inside only).
*Link to T4* [PROVED given p09 M5 and τ = 1 − ρ; relevance INFERENCE]: under Kirchhoff reciprocity the
out-coupling of interior energy at a patch is 1 − ρ, so β ∝ (1 − ρ) and σ_c ∝ (1 − ρ): a hardened patch
holds its released energy in and becomes combustible at less stored structure.

**X9. "Smearing" with three measures.** p04: landing variance d(1 − a)/(4a), falling with a; p10: cell
entropy, greatest at a·d ≈ 1.5–3.3, re-concentrating at large a (a = 1 lands on one middle cell);
brief S6 and p11 C3 (restricted to a < 1/2): more switching smears more. *Reconciled* [PROVED + COMPUTED,
p10 RESULT l.28]: for a below about 1.5/d to 3.3/d all three agree; beyond it entropy falls while variance
keeps falling; any claim about "more smearing" must name its measure and the range of a·d.

**X10. "Work" for four quantities.** p01 A_s (energy taken in, first law); p07 W = (1 − ρ)I (same);
p13 S2-b and p14 A5: only part of the taken-in energy is durable structural change, bounded by
W − ΔF_eq (by W over a cycle); p10: the work *content* of an arrival (θ × relative entropy against a fixed
reference, or the amount above a per-cell barrier). *Reconciled:* "taken in" is booked in full on the
interior's ledger (W20's "absorbed energy is work" as a booking statement); its durable part changes σ;
the rest is D_int, which must leave somewhere (p14 R4b: enumerated outlets (a) low-grade emission through
the surface, (b) an interior bath, (c) none, then no steady state). p10's work is a property of an
arrival before the split, and R5's "concentrated arrivals restructure" is p10's barrier work.

**X11. "Threshold" for seven quantities.** Loop switch-on g·radius = 1 (S7, J2); ignition σ_c (p09 M5;
the W21 reading); front existence √Λ ≥ 1 + √(2ℓ) (p09 M1); push threshold (p10 T6, T7); hard state
κI > λ_loss in p07 K1 (eps = 0); cycle onset trace = 0 (p09 C2), Hopf (p12 E6, p14); Semenov δ = 1/e.
Each claim must say which.

**X12. "Far out."** At fixed height, far out means large r; past r = 1 the down arm lands below the base
(an open case of the owner's) and the strip runs past the base. p05 N1: under S3 alone "far out" can only
mean "low", not "departed"; p04 VERIFY l.122: R9 for total arrival under smearing turns on how the
past-base share is counted; p05 VERIFY: bounded populations mix height and departure (composition
effect). *Reconciled:* every far-out statement fixes the height and states r ≤ 1, or names its case for
r > 1 (not counted / counted on the base disc / other), without choosing one.

**X13. The place domain.** p06 (276 places) and p15 (78 places) include the row h = 1; the approved text
says "The cell domain is height < 1" ([APPROVED] `theory/CURRENT-POSITION.md` l.27, quoted in p11 and
p17). p06's irreducibility argument uses the place r = h = 1. *Reconciled* [COMPUTED,
`j3_loop_normalised.out`]: without the top row there are 253 places; the overlap graph stays connected
(True), so S7b/C6 still hold; p06's uniform ratio moves from 0.25107 to 0.25117; the conserving mirror's
radius stays 1.000000000000; the top surface cell next to A is lit by no place (p11 C2c: the apex is read
by no place). R14's exception "two places at height 1 share A" (p02) disappears in the approved domain.

**X14. Where the supply and the sink sit (S8).** p01: supply P at places, losses in the medium and as
dissipation; p08: the surface's output is the places' supply, the background is the sink; p17: supply far
out, the surface's taking-in as the sink. *Reconciled:* expressionspace has two open boundaries, the
surface (supply through sending-back R + Φ, sink through taking-in A) and the background or far
reservoir. The net direction at a patch is the sign of J (T4). All three set-ups are special cases of the
ledger with different signs of J; all agree that a closed reversible system settles.

**X15. A uniform-in-time bound needs loss.** p01 R1c (corrected: losses at least matching the supply
above some E1, p01 VERIFY l.53) is met under removal (γ > 0, d_min > 0) but not under pure smearing, which
has no medium loss; then interior or place dissipation must carry it. p17's divergent example (k ρ λ > 1)
is a case of places emitting more than they receive (g > 1 in J2), i.e. an unbooked supply.

**X16. Parameter-name clashes** (no content clash once named): T (bargain temperature, telegraph
constant, transmitted share in p13); λ (eigenvalue, loss rate, p05's switching λ = a·N·d, p01's
medium-loss fraction); γ (removal rate, p06's return kernel Γ, p12's time-scale ratio); D (depth,
diffusion, dissipation); E (p01 total energy, p03 depth-energy, p12 Arrhenius constant); Q (p09 release
per unit, p08 overlap matrix); a (switching chance, Nagumo threshold); γ per cell (p11) against per unit
length (p05). The notation block at the head of section A fixes one meaning each.

**X17. The record and the owner's words.** p17's "most owner words are not yet in the record" is out of
date: W12, W13, W19, W20, W21 are now statements in uncommitted ledger rows 256–267; W6, W7, W8, W9, W11,
W15–W18 are in no ledger row, approval or approved line (p17 VERIFY l.61). Claims still resting on
unrecorded words: S1 (W6), S2 and R2 (W17), R3 (W18), R10 (W11), R14 (W7), R9 (W9), T8 (W8).

**X18. R14 and directions.** p02, p06, p17 agree that through the surface places in different θ never
share (strips of zero angular width); p17 notes this asserts an independence the approved text declines
to claim (`CURRENT-POSITION.md` l.51), and p15's Perron pattern is one-signed only within one θ (p15
VERIFY l.200). *Reconciled:* R14 is a property of S3's zero-width casts; across directions only the
interior can couple (p06 RESULT R14); any spread around the axis would change it. Stated as a condition,
not as independence.

### C. A candidate core

Smallest set found (agent-written; nothing adopted). It fixes only what every confirmed claim needs, and
leaves everything that a claim needs only for itself as a named closure family or a named reading.

*Definitions.*
- **CD1 (geometry, settled).** The fixed cone r = 1 − h, 0 ≤ h ≤ 1, apex A at h = 1; inside is factspace,
  outside is expressionspace; places are fixed spots outside with height < 1 ([APPROVED] CP l.27).
- **CD2 (cast, reading of W1).** In the half-plane of its direction θ, a place at (r, h) has a down arm and
  an across arm; d = r + h − 1; the down arm lands iff r ≤ 1, the across arm iff h ≤ 1; the strip is the
  surface between heights 1 − r and h. Cases with r > 1 are enumerated, not legislated.
- **CD3 (medium).** An inward kernel K(x,s) ≥ 0 supported on x's strip with k_x = Σ_s K(x,s) ≤ 1, and a
  return kernel K̂(s,x) ≥ 0 with Σ_x K̂(s,x) ≤ 1.
- **CD4 (surface split, S2).** At each patch, (out, in) = [[ρ, τ], [1 − ρ, 1 − τ]](I, Ψ), ρ, τ ∈ [0, 1].
- **CD5 (interior store).** σ_s ≥ 0 (energy as structure); ρ_s = r(σ_s), r continuous, non-decreasing,
  values in [0, 1]; Ψ_s = 0 when σ_s = 0.
- **CD6 (places).** u_x ≥ 0 (energy held); emission e_x ≥ 0, debited, e_x = 0 when u_x = 0.

*Law.*
- **CL1 (balance).** du_x/dt = P_x − e_x + back_x − D_x, back_x = Σ_s K̂(s,x) out_s;
  dσ_s/dt = in_s − Ψ_s − D_s; P ≥ 0 supply, D ≥ 0 dissipation (zero at zero stock); any zero-sum
  redistribution among places or among patches allowed.

*Closure families (each claim names its member; none is in the core):* K-med (removal γ, two-cast walk a,
both, or a back-scattering medium); K-resp (place response e = g(back + f)); K-build (how in_s splits into
durable σ and D_s); K-rel (a barrier-gated release inside, threshold-type); K-τ (τ = 1 or τ = 1 − ρ).
*Readings (outside the core):* the wave reading (η, φ_rh = 0); the energy reading (G and its six choices);
the free-energy work measure.

*Consistency* [PROVED by example]: `../p01-surface-rule/ledger.py` runs B1–B5 are models of CD1–CD6 + CL1
(B6 violates CD3 by design). [INFERENCE] No two items conflict: CD4 and CD3 each conserve, CL1 adds them.

*Classification of the claims* (corrected statements; full list in "What rests on what").
- **Theorems of the core alone:** S2 as a whole-system ledger (p01 P1); R1a, R1b, R1c in p01 VERIFY's
  weaker form, R1d; T4 (a) and (c); N7 (both kinds of work bounded by arrival, p05); J2 (radius ≤ 1,
  g* ≥ 1 for a passive interior); "a surge is paid from the store" (p01 H5).
- **Theorems of CD1–CD2 (geometry only):** S3a–g, R13, R14 for h ≤ 1 (p02, with p02 VERIFY); S3c
  (equal arms only at 45°); R3's repaired S3 half (p05 N1, p17 R3 feeding region); J3 two-arm formula;
  p11 C2c (apex read by no place) and C1' (rank-nullity); p01 3(d) repaired (solid-angle fraction ≤ 1).
- **Theorems of core + a named closure:** T3 and R1e (K-resp linear, return along the same strip); R2 and
  more-lit-ends-harder (r increasing, K-build linear; p01, p13 R2-c with continuity); T4(b) and J1
  (K-τ = 1 − ρ); T2(i)–(v) (K-resp saturating); S6 propositions 1–6 and T6 (K-med; p04, p10 Theorems 1–2,
  p11 C3); N5 (W18 from a bounded-density medium); T1 identity J4 and p09 C1–C3 (K-build + K-rel, lumped
  patch); M1 front and M5 ignition (K-rel, p09); R8 in p10's two models; S8-a, T7-c (p08's recast); A1,
  A2, A5 under their source assumptions (p14).
- **Theorems of a reading:** S4 (d'Alembert, lattice rule, under η and φ_rh = 0; p03); S5 kinematics,
  W12.1–W12.6 with the Lorentz group fixing A and M(K) ≤ 1 (p03 VERIFY l.275); C2a, C2b under an elliptic
  interior law ([SOURCE] p11).
- **Computed consequences (one closure instance, numbers):** S7's 0.251 and 0.595 (p06), and 0.25117 on the
  approved domain (J2); p05 N3/N4 tables; J3 table; p06 T2 tables; p07 H2 hysteresis window
  [3.8397, 5.5953] and stall flux 4.1284; p09 reach heights and ignition values; p12 stall heights and
  δ_c ≈ 12.3 / 5.69; p10 composite (far place stirs, near place pushes: 1, 0.750, 0.501, 0.251, 0.101);
  p13 Budyko and Daisyworld; p14 FHN band and forest-fire sizes; p16 order-test rates; p15 C7.
- **Still conjecture:** R10 as W11's pulsating envelope on the model's own coupling (no run joins K-build
  and K-rel on the cone grid); R4 as Deacon's linked pair (C3 not met, p08 VERIFY l.53); R6's "what is left
  has a weaker field"; R11's carry-over to this model's interior law; Kirchhoff reciprocity for a surface
  held far from equilibrium; X8's link (hardened patches more combustible); R5 "far places mostly stir" in
  the model (holds as a share, fails as an amount, p10 RESULT l.30); R12 on real records; any choice
  between removal and smearing; any meaning for the arm length (W2).

## Proofs and computations

**P1 (J1, the split).** With (out, in) as in CD4, out + in = I + Ψ (columns sum to 1). The store beneath
changes at J = in − Ψ = (1 − ρ)I + (1 − τ)Ψ − Ψ = (1 − ρ)I − τΨ. Put τ = 1 − ρ: J = (1 − ρ)(I − Ψ). For
ρ < 1, 1 − ρ > 0, so sign J = sign(I − Ψ). ∎ For τ = 1, sign((1 − ρ)I − Ψ) = sign(I − Ψ) for all I > 0
iff ρ = 0, when Ψ > 0 (p01 VERIFY l.94). `j3_surface_split.py`: 200 000 draws I, Ψ ~ Exp(1), ρ ~ U(0, 1);
conservation residual 1.8e−15 in all three cases; agreement 80.776% (τ = 1), 100.000% (τ = 1 − ρ),
85.591% (τ = 0.5); max |J − (1 − ρ)(I − Ψ)| = 1.78e−15. [COMPUTED]

**P2 (J2, the normalised round trip).** back_y = Σ_s K̂(s,y) out_s, out = B z, z = Kᵀ e (z_s = I_s). So
back = K̂ᵀ B Kᵀ e =: T_B e. Column x of T_B sums to Σ_s (Σ_y K̂(s,y)) (B Kᵀ)_{s x} ≤ Σ_s (B Kᵀ)_{s x}
≤ Σ_t K(x,t) = k_x ≤ 1, using Σ_y K̂ ≤ 1, B ≥ 0 and column sums of B ≤ 1 (B = R + Γ(I − R) has column
sums ρ_t + (1 − ρ_t)·colsum(Γ)_t ≤ 1). The spectral radius of a non-negative matrix is at most its largest
column sum, so radius(T_B) ≤ 1. With Γ = 0 and K̂(s,y) = K(y,s)/k̃_s, (T)_{yx} = Σ_s K(y,s) ρ_s K(x,s)/k̃_s,
i.e. T = K diag(ρ/k̃) Kᵀ, symmetric and positive semidefinite; its column sums are Σ_s K(x,s) ρ_s ≤
max ρ · k_x. ∎ Switch-on (p06 S7c, which needs the response saturating and M symmetric irreducible, and
for non-symmetric T_B the onset 1/radius, p06 VERIFY l.668) at g'(0) = 1/radius ≥ 1.
`j3_loop_normalised.py`, N = 23, uniform footprint over each strip (276 places, 23 cells): k_x = 1 for all
places; |T − Tᵀ| = 1.4e−17; mirror column sums 1.000000000000 and radius 1.000000000000; mirror
λ2/λ1 = 0.73613; p06's uniform M reproduced, ratio 0.25107; radii and g* as quoted in T2; 300 random
passive interiors, largest radius 1.000000000000; all returned at half height 1.000000; active 1.5×,
1.500000. Iterating e ← g T e + 0.01 at ρ = 0.8: g/g* = 0.9 settles at total 27.60, 1.1 reaches 1.09e19
after 400 rounds. Approved domain: 253 places, 22 of 23 cells lit, graph connected, ratio 0.25117,
radius 1.000000000000, λ2/λ1 = 0.73550. [COMPUTED]

**P3 (J3, the narrow end).** Population uniform per unit volume (ring weight 2πr), 0 ≤ h < 1,
1 − h < r ≤ R; true surface per unit height 2π√2 D, D = 1 − t. Two-arm cast at height t: across arms from
places at height t with D < r ≤ R give (1/2)·2π(R² − D²)/2; down arms from places at r = D (≤ 1), heights
t ≤ h < 1, give (1/2)·2π D·D. Sum π(R² + D²)/2; per unit area (R² + D²)/(4√2 D) → ∞ as D → 0. Strip-a: a
place spreads its unit at 1/d per unit height over [1 − r, h]; at height t the contributors are h ≥ t,
r ≥ 1 − t; as t → 1, h ranges over an interval of length D and 1/d → 1/r, so the amount per unit height is
D ∫_0^R 2π r (1/r) dr + o(D) = 2πRD + o(D) and the density tends to R/√2. Feeding count (p17): ring-weighted
area π(1 − D²)D, per unit area (1 − D²)/(2√2) → 1/(2√2). ∎ `j3_narrow_end.py` (dblquad, abs 1e−10): table
in `j3_narrow_end.out`; strip-a at t = 0.999: 0.7094 (R = 1), 1.4167 (R = 2), approaching 0.7071, 1.4142.
[COMPUTED]

**P4 (J4, T1 identity).** With S the stored energy and u the mobile energy above background, the patch
equations of J4 give d(S + u)/dt = A − F − D_int. On a periodic orbit of period P, integrate over a period:
0 = ∫(A − F − D_int); on an equilibrium every term is constant. So ⟨F⟩ = ⟨A⟩ − ⟨D_int⟩. ∎ (For any bounded
solution the same holds for long-time averages, since (S + u)(t)/t → 0 [INFERENCE: written out only for
the bounded case].) `j3_t1_ledger.py` (LSODA, rtol 1e−10; smooth barrier κ = 0.01, B = 5, u_a = 1,
λ_loss = 1, Q = 1): constant build μ = 1 cycles (swing 2.81, peak/median 5.50), residual −1.3e−3 from the
averaging window not spanning whole periods; with δ = 0.05 dissipation, ⟨F⟩ = 0.5399, ⟨D⟩ = 0.4601,
residual −6.5e−5; hardening builds (b = μ s_h/(s_h + σ)) settle at equilibria with residuals ≤ 4.3e−14.
[COMPUTED]

**P5 (T2's monotonicity in the normalised family).** T_ρ' − T_ρ = K diag((ρ' − ρ)/k̃) Kᵀ ⪰ 0 for ρ ≤ ρ'
pointwise; by Courant–Fischer every eigenvalue is non-decreasing in ρ, so the threshold g* = 1/λ1 is
non-increasing in ρ: taking in more (smaller ρ) raises it. This is p06 P6's argument with w = 1/k̃ ≥ 0. ∎

**P6 (X8's link).** p09 M5: σ_c = λ_loss (u_c − u_a)/(Q w(u_c)), linear in λ_loss; in the surface-to-volume
regime λ_loss = 2√2 β/(1 − h). If the interior's energy leaves through a patch with out-coupling τ and
τ = 1 − ρ (K-τ), then β = β0 (1 − ρ) [INFERENCE: identifying p09's surface loss with τ], so
σ_c = σ_c|_{ρ=0} · (1 − ρ). ∎ within those identifications.

The tension resolutions in section A cite proofs and numbers from wave-1 packages; each was re-derived or
re-run by its checker, and the corrected wording is the one used.

## Testable hypotheses

1. **The pressure states follow I − Ψ.** Measured: in a synthetic world with an interior field Ψ_s, the
   sign of the change of the store beneath each patch against sign(I_s − Ψ_s), across patches of different
   ρ. Predicted under K-τ = 1 − ρ: agreement for every ρ < 1; under τ = 1: disagreement growing with ρ
   (about 19% of random cases). Refuted by: a reciprocal synthetic surface where the store grows while
   I < Ψ. Synthetic: yes; it is the test that would select K-τ.
2. **Switching on needs a metered supply.** Measured: in a synthetic world with a conserving medium, the
   onset of a pattern against the place gain and the supply. Predicted: no pattern switches on with
   g < 1/radius ≥ 1 and no supply; above it, total energy grows at most like E(0) + P̄t. Refuted by:
   a self-sustained pattern with no supply and no store-paid release. Synthetic: yes.
3. **Near-A density tells the cast reading.** Measured: arrival per unit area against height, from a
   uniform population of places. Predicted: divergence like 1/(1 − t) for a sharp two-arm cast, a finite
   limit R/√2 for strip spreading, a thin rise of depth about 0.25/λ for the smeared walk (p05 VERIFY).
   Refuted by: a profile matching none. Synthetic: yes.
4. **Mean outflux = mean taken in − mean dissipation.** Measured: over many build-and-release cycles of a
   patch, the three time averages. Predicted: the identity within the window edge. Refuted by: a lasting
   surplus of outflux. Synthetic: yes; on real records only where inflow and outflow can both be metered.
5. **Hardening raises combustibility (conjecture, X8).** Measured: in a synthetic interior with K-τ =
   1 − ρ, the ignition threshold of a patch as its ρ rises. Predicted: σ_c falling like (1 − ρ). Refuted
   by: σ_c independent of ρ under reciprocal out-coupling. Synthetic: yes.

## What rests on what

- Every resolution rests on the wave-1 results as corrected by their checkers (cited inline). The owner's
  words used: W1 (cast), W8 (T8), W17, W18 (T5, R2), W20 (S2: [OWNER] "whatever energy the cone doesn't
  reflect, it absorbs. and absorbed energy is work that then changes the interior structure"), W21 (T1, X7);
  W8, W17, W18 are not in the record (X17).
- T2's normalisation and J2 rest on CD3 (medium budget) and on the return being normalised at each patch
  (Σ_y K̂(s,y) ≤ 1); this is p01's convention. Without it (p06's weightings) the gain absorbs geometry.
- T4(b) and X8's link rest on Kirchhoff reciprocity (p13, [SOURCE] K1 and its conditions), which S8's frame
  may void: open.
- T5 rests on the uniform-population assumption, the readings of where a place's unit lands (enumerated),
  and on not counting what falls past the base (one of the owner's open cases, not chosen).
- T1 rests on a release law with a barrier (K-rel), which no owner word fixes beyond W21's image.
- T7/T8 rest on p08's encodings of the bargain and its recast; the reading of W8 is [INFERENCE].
- The core rests on S2 in the owner's words (W20) and on W1; the ρ form, the closures and the readings are
  agent-written.
- Nothing here defines or measures activation, uses "activation energy" (the word is "barrier"), changes
  the cone, uses a cylinder, the angle test, L3, the residual or density lines, or rules on casts landing
  on "nothing" ([OWNER] "i don't yet want to impose any rule on whether the cast from expressionspace onto
  the cone can't land on "nothing""): cases r > 1 are enumerated each time.

## Not done

- No joined run of build (R2) and barrier-gated release (R6) on the cone grid with lateral coupling: T1 is
  resolved for a lumped patch and by the ledger identity; R10 on the model's own coupling stays conjecture.
- J2 is computed for the uniform footprint only; other conserving footprints (beam, smeared walk) follow
  from the proof but were not run. The non-symmetric passive case is bounded, not characterised.
- J3 assumes a uniform population and ignores the medium; the smeared walk near A is p05's result, not
  recomputed here.
- The Kirchhoff link (X8, hypothesis 5) was proved only inside p09's lumped ignition formula; no
  simulation.
- I did not reopen any source; [SOURCE] items are those the wave-1 checkers confirmed. No Lean was read
  beyond what p17 and its checker quote.
- The candidate core was not tested for minimality by deleting items one at a time; "smallest found" is
  [INFERENCE].
