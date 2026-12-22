# p14-sources-nonequilibrium: Sources far from equilibrium (agent-written, 2026-11-11)

Package scope: a source check for S8 (the frame: held far from equilibrium), R4 (the loop closes,
the interior has a budget) and R10 (charge and discharge). Everything here is agent-written.
Labels follow rule 6 of the brief. Quotes are kept short and exact; page or section is given.

**Was "Incomplete Nature" itself reached? NO.** The Internet Archive holds a lending copy
(`incompletenature0000deac`, access-restricted; its search-inside endpoint returned "Item not
available") and a second item that looks like an unauthorised full upload, which I deliberately did
not open. Google Books was over quota. The book was reached only *secondhand*, through page-cited
quotations in Logan's CC-BY review and précis (2012). Deacon's own open papers were read in full or
in large part (below). Every claim attributed to Deacon in this file comes from those papers, or is
marked as Logan quoting the book with the book's page number.

### Sources actually opened, and how much was read

| Key | Source | Read |
|---|---|---|
| P77 | Prigogine, "Time, structure and fluctuations", Nobel Lecture, 8 Dec 1977 (nobelprize.org PDF, pp. 263-285) | Sections 1-5 and 8 in full (pp. 263-277, 283); pp. 279 and 283 in part; pp. 278, 280-282 (microscopic theory) not returned |
| S44 | Schrödinger, *What Is Life?* (1944), archive.org OCR text | Ch. VI sections 54-60 in full; the Note to Ch. VI in full; Ch. I section 8 (diffusion) and section 10 (the square-root rule) in full |
| DG23 | Deacon & García-Valdecasas (2023), "A thermodynamic basis for teleological causality", *Phil. Trans. R. Soc. A* 381:20220282, doi 10.1098/rsta.2022.0282 (PubMed Central PMC10277768) | Full text, sections 1-8 |
| D21 | Deacon (2021), "How molecules became signs", *Biosemiotics* 14(3), doi 10.1007/s12304-021-09453-9 (eScholarship PDF, CC BY) | pp. 7-11, 13-17, 19 (autogen, work cycle, "Constraint, Work, and Information", five properties, template) |
| L12 | Logan (2012), "Review and précis of Terrence Deacon's Incomplete Nature", *Information* 3(3):290-306 (OCAD repository, CC BY) | pp. 1-10 and 13-16 (secondary; it quotes the book with page numbers) |
| CDS96 | Clar, Drossel & Schwabl (1996), "Forest fires and other examples of self-organized criticality", arXiv cond-mat/9610201 | Sections I, II (A, B, C.1, C.2 and part of C.3), III, IV.A-B, V |
| SS07 | Sinha & Sridhar (2007), "Controlling spatiotemporal chaos and spiral turbulence in excitable media: a review", arXiv 0710.2265 | Sections I-VI |
| GL14 | Ginoux & Letellier (2014), "Van der Pol and the history of relaxation oscillations", arXiv 1408.4890 | Most of the paper (pp. 1-4, 16-28, 31) |
| EV11 | Esposito & Van den Broeck (2011), "Second law and Landauer principle far from equilibrium", *EPL*; arXiv 1104.5165 | Full text |

Tried and not reached: *Incomplete Nature* (above); Deacon & Koutroufinis (2014), "Complexity and
dynamical depth", *Information* 5:404 (MDPI PDF, HTML and archive copies all returned 403 or bot
pages); Scholarpedia entries on FitzHugh-Nagumo and excitable media (the site's TLS certificate has
expired, so I did not fetch them); Lindner et al. (2004) *Physics Reports* (closed access); van der
Pol (1926) in the original (reached only through GL14's quotations); any exergy textbook (Keenan,
Bejan). Firecrawl was not used.

## Verdicts

| Id | Claim (short) | Verdict | Label | One line |
|---|---|---|---|---|
| S8a | Equilibrium is expression diffused to sameness | HOLDS | SOURCE (S44 §56; DG23 §5) + INFERENCE (the reading for expression) | Equilibrium is the permanent state where every difference is evened out and nothing observable happens |
| S8a' | ...and that is apathy | FAILS AS STATED, REPAIRED | INFERENCE | No source links equilibrium to apathy. Activation is given from outside and its relation to the field is unspecified, so the identification is dropped |
| S8b | Diffusion needs no force | HOLDS UNDER STATED CONDITIONS | SOURCE (S44 §8) | Holds for independent walkers. Net spreading comes only from more walkers on the crowded side |
| S8c | Staying away from equilibrium takes a steady supply and somewhere for disorder to go | HOLDS; the sharpened form is PROVED | SOURCE (P77 §2; S44 §57, Note) + PROVED (A1) | A steady state needs entropy outflow equal to internal production. Being away from equilibrium is necessary for pattern but not sufficient |
| S8d | A regularity over n units wobbles by about 1/sqrt(n) | HOLDS UNDER STATED CONDITIONS | SOURCE (S44 §10; P77 §5) + COMPUTED | True away from thresholds (exponent -0.496). It fails at a threshold (exponent -0.259 at the Schlögl critical point) |
| S8e | A pattern lives on a push from outside and ends with it | HOLDS UNDER STATED CONDITIONS | SOURCE (P77 pp. 267, 273; DG23 §6) + INFERENCE | Holds when the supply is removed entirely. Partial reduction can leave history-dependent states |
| S8f | An agent is two linked processes, each supplying the other's conditions, with a target of its own | HOLDS (as Deacon's thesis, correctly reported) | SOURCE (DG23 §§7-8; D21 pp. 7-10) | Deacon argues this with a model system, not a proof. He adds that each process must also stop the other from reaching its end state |
| R4a | The loop closes: absorbed work changes the innards, the innards set the field, the field shapes the outside, the outside sends energy | HOLDS UNDER STATED CONDITIONS | INFERENCE from S2, W20 | It is a closed two-way coupling once S2 and W20 are adopted. Nothing in the sources forbids it |
| R4b | The interior has a budget: gives out field, takes in work | FAILS AS STATED, REPAIRED (A5) | PROVED under EV11's assumptions | An energy balance alone does not make absorbed energy into structure. Durable change is bounded by the free-energy gain. The rest is entropy produced inside, which needs an outlet |
| R4c | The loop has the shape of Deacon's linked pair | FAILS AS STATED, REPAIRED | SOURCE (DG23 §§3, 6-7; D21 fn. 3) + INFERENCE | A feedback loop is not Deacon's pair. It becomes one only if both sides are self-undermining processes that also halt each other |
| R10a | Slow build and sudden release form a cycle | HOLDS UNDER STATED CONDITIONS | SOURCE (GL14; CDS96; SS07) + PROVED (A2) + COMPUTED | Needs a steady supply, a slow store, a fast release past a threshold, and dynamics that are not one roll-downhill function |
| R10b | That cycle is W11's "pulsating envelope" | HOLDS UNDER STATED CONDITIONS | COMPUTED + INFERENCE | It is a regular pulse only if rebuilding times are narrow. With noisy rebuilding over many places it becomes bursts of all sizes with no period |
| A1 | Entropy balance of an open region | PROVED | PROVED (from P77 eq. 2.2 form) | A steady state requires entropy outflow equal to internal production, at every instant on average |
| A2 | A pure roll-downhill law cannot pulse | PROVED | PROVED | For du/dt = -grad F, F falls strictly along any non-resting run, so there is no periodic orbit. Section 3's bargain as written cannot give R10 |
| A3 | Wobble at a threshold is larger than 1/sqrt(n) | COMPUTED | COMPUTED | Schlögl model, exact stationary law |
| A4 | Diffusive transport over a longer path costs more and has a finite reach | PROVED | PROVED (Fick's law + ideal dilute chemical potential) | Dissipation = k_B J ln(c0/c_d). Reach d_max = D c0 / J. This supports W9 under a diffusive medium |
| A5 | Stored available work is at most the absorbed work | PROVED | PROVED under EV11 assumptions | W - ΔF = T Δ_iS >= 0 |
| A6 | Smearing lowers the concentration of what arrives | COMPUTED (depends on the reference) | COMPUTED + INFERENCE | Entropy of the landing spot rises with d. Measured against the strip, the arrival re-concentrates at its middle |

## Exact statements

**S8a (repaired as S8a\*).** *Definition* (S44 §56, SOURCE): thermodynamic equilibrium is the
permanent state of an isolated system, or of one in a uniform environment, in which "no observable
events occur" (S44 §56). Differences of potential are equalised and temperature is uniform. It is
the state of maximum entropy. DG23 §5 (SOURCE) calls the approach to it "terminal": change toward a
maximum beyond which no further asymmetric change can occur, with no work pulling toward it.
*Reading for the model* (INFERENCE): equilibrium of expressionspace is the state in which
expression has no gradient anywhere outside the cone. Every place carries the same amount and
nothing changes. *Repair:* the clause "which is apathy" is withdrawn from S8. The settled rules
(brief §0.8) make activation given from outside, and its relation to the field and shape
unspecified. No source read here mentions apathy. What survives: "equilibrium is the
patternless, gradient-free state". Whether apathy accompanies it is not a statement the sources
or the approved text support. One caution comes from S44 §56 (SOURCE): final approaches to
equilibrium can be very slow. A state can look settled and still be moving, as in the sugar-water
example. "Looks uniform" is not "is at equilibrium".

**S8b.** *Statement* (S44 §8, SOURCE): diffusion is "in no way due ... to any tendency or force"
driving molecules from crowded to empty regions (S44 §8). Each molecule is knocked about
independently. Net spreading arises only because more molecules sit on the crowded side of any
dividing plane. *Conditions:* the walkers are independent (dilute), and the medium imposes no bias.
In the model, a field that biases steps is exactly such a bias. That is S44 §7's paramagnetism
picture as summarised in threadF, which I did not re-read.

**S8c (sharpened).** *Assumptions:* a region R (here: expressionspace, or the interior)
exchanges energy with its surroundings across a boundary. Its entropy changes as
dS = d_eS + d_iS with d_iS >= 0 (P77 p. 265, SOURCE; EV11 eq. 9, SOURCE). *Statement A1*
(PROVED below): a time-independent state of R that is not equilibrium has d_iS/dt > 0, and
therefore needs d_eS/dt = -d_iS/dt < 0: a steady net outflow of entropy. Supply alone is not
enough. The region must also export the disorder it produces. S44's Note says the same for
organisms: giving off heat is "precisely the manner" of disposing of surplus entropy (S44, Note
to Ch. VI). *Sharpening from P77 (SOURCE, pp. 266-268, 271-272):*
(i) Close to equilibrium (the strictly linear range, constant coefficients) steady states minimise
entropy production and are stable: "the system settles down to the state of 'least dissipation'"
(P77 p. 267). Such a state is held away from equilibrium and still has no pattern.
(ii) "Far from equilibrium" means *beyond that range*. There the excess entropy production can
change sign and the near-equilibrium branch can lose stability (P77 p. 269).
(iii) Instability needs nonlinearity: "autocatalytic steps are necessary (but not sufficient)"
(P77 p. 271).
(iv) Dissipative structures also generally need the system's size to exceed a critical value
(P77 p. 272).
(v) Fluctuations trigger the instability and decide which branch is taken (P77 pp. 267, 272-273).
*Repaired S8c:* the cone's field can hold expressionspace away from equilibrium only with a
steady supply and an entropy outlet. Being away from equilibrium yields only a smooth, stable,
patternless stationary profile until the distance from equilibrium passes a threshold, the
coupling is nonlinear (self-amplifying), and the region is large enough. This is the same kind of
threshold as S7's loop gain, which gives S7 a physical meaning: S7's threshold is the point where
the near-equilibrium branch stops being stable.

**S8d.** *Statement* (S44 §10, SOURCE): physical laws hold within a relative error of order
1/sqrt(n), where n is the number of cooperating units. P77 §5 (SOURCE) gives the same: relative
fluctuations of order N^(-1/2) "whenever the law of large numbers applies". It also says that near
the critical point of the Schlögl reaction the law of large numbers "breaks down" (P77 p. 275).
*Repaired S8d:* a regularity over n units wobbles by about 1/sqrt(n) **away from thresholds**. At a
threshold (critical point) the wobble decays more slowly. In the Schlögl model's mean-field cusp
the computed exponent is -0.26, close to -1/4 (A3).

**S8e.** *Statement* (SOURCE): a dissipative structure is "a giant fluctuation stabilized by
exchanges of energy with the outside world" (P77 p. 267). DG23 §6 says self-organised regularities
are "entirely a consequence of the gradient that drives them" and are self-undermining: they
deplete their own gradient. *Conditions:* when the supply is removed entirely, the region becomes
isolated and goes to equilibrium (second law), so the pattern ends. When the supply is only
lowered, P77 p. 273 notes that systems with bifurcations carry "history": several solutions can
coexist for the same supply. Which one holds depends on the past, so a pattern need not end as
soon as the push falls below the level that created it (INFERENCE from P77 Fig. 4.1; hysteresis
was not computed here).

**S8f.** *Statement* (DG23 §8, SOURCE): "at least two co-dependently coupled self-organizing
processes are both necessary and minimally sufficient" for a locus of teleological causality.
*Content* (DG23 §7; D21 pp. 7-10, SOURCE): each of two self-organising processes (reciprocal
catalysis; capsid self-assembly) produces the other's permissive boundary conditions *and*
prevents the other from reaching its terminal state. The joint system develops toward a "target"
state that is not terminal and returns to it when perturbed (self-repair). *Standing:* this is
Deacon's argued thesis with a molecular model system. It is not a theorem. S8's wording is
faithful to it, provided "supplying the other's conditions" is read to include "halting the
other's run to its end".

**R4a.** *Assumptions:* S2 (arriving = sent back + taken in) and W20 (taken-in energy changes
the interior structure). *Statement:* then each of the four links named in R4 exists, and the
chain is a closed loop: interior structure, then field, then outside emission, then arrival at
the surface, then absorption, then interior structure. INFERENCE: the closure follows directly
from S2 + W20 + the meaning of "field". No source contradicts a two-way coupled open system of
this kind. P77's dissipative structures are such systems, with the coupling running through
boundary conditions (P77 p. 272).

**R4b (repaired as A5).** *Assumptions* (EV11, SOURCE): the interior is a system in contact with
one heat bath at temperature T. Its state is a probability distribution ρ. It can exchange work
with an ideal work source. Its dynamics are Markovian with local detailed balance, or Hamiltonian
with an initially uncorrelated bath. *Definitions:* nonequilibrium free energy F = E - T S
(EV11 eq. 6). Available work of a state relative to equilibrium: F - F_eq = T D(ρ||ρ_eq) >= 0
(EV11 eq. 11). *Statement A5* (PROVED below): if W is the work absorbed by the interior over an
interval, then ΔF <= W, with equality only for a reversible change. The shortfall W - ΔF = T Δ_iS
is entropy produced inside. *Repaired R4b:* the interior's budget has two lines, not one.
Absorbed work is split into (1) a rise in available work stored as structure, at most W, and
(2) entropy produced inside, which by A1 must leave the interior somewhere if the interior is to
stay steady. S2 as written is an energy balance (first law). W20's "absorbed energy is work" is
true of the energy. Only part of it can become durable structure. The rest warms, or stirs, the
interior (this is the precise form of R5's "stirring"). Where the produced entropy goes is not
fixed by the model. Per brief rule 8 I enumerate and do not legislate:
(a) back out through the surface as low-grade, smeared emission (the analogue of S44's "give off
heat");
(b) into a bath belonging to the interior itself;
(c) nowhere, in which case the interior cannot be in a steady non-equilibrium state (A1) and must
drift toward its own equilibrium.
(The withdrawn third option "lost at the surface" is not revived. (a) is a sending-back, and (b)
is inside.)

**R4c (repaired).** *Source content* (DG23 §3, SOURCE): cybernetic negative-feedback regulation
(thermostat, governor) is explicitly *not* Deacon's teleodynamics. D21 fn. 3 (SOURCE), citing
Bickhard: a candle flame is self-maintaining but "not organized to additionally maintain this
capacity" (D21 p. 11). *Statement:* R4's loop, as stated, is a feedback loop and has not yet
been shown to have the linked-pair shape. *Repaired, conditional form* (INFERENCE): R4 has
Deacon's shape if and only if, in addition,
(i) the outside pattern is a self-organising process that would deplete its own drive. Under S2
it loses energy into soft patches, so this is plausible;
(ii) the interior's structure-building would also run to an end on its own, for example if
hardening (rho to 1) stops further absorption, as capsid closure stops catalysis in D21 p. 8;
(iii) each produces the other's conditions *and* halts the other's run to its end. Concretely:
hardened structure sends energy back out, which replenishes the outside's drive. The outside's
concentrated arrivals rebuild structure that would otherwise decay. Hardening ends the absorbing
phase before the outside is drained.
In that case R10's cycle (soft, absorbing, building, then hard, reflecting, inert, then breached
by a burn, then soft again) would match D21's two-phase "autogenic work cycle", with its inert
phase having "a relatively high threshold required to dissipate it" (D21 p. 9). This is a
reading, not a result. Its testable signature is self-repair (H5).

**R10a.** *Assumptions for a build-and-release cycle* (SOURCE + PROVED):
(1) a steady supply. Le Corbeiller describes relaxation oscillation as "a slow charge of a
capacitor, followed by its rapid discharge" (GL14 p. 26). Van der Pol describes "discontinuous
jumps arising each time the system becomes unstable" with period "determined by a relaxation
time" (GL14 p. 26).
(2) A slow storage variable and a fast release variable: time-scale separation. FitzHugh-Nagumo
has fast and slow variables with ratio ε (SS07 §II). The forest-fire model is critical only under
"a double separation of time scales" (CDS96 eq. 1.5).
(3) A threshold. In excitable media there is "a threshold value ... on exceeding which, the system
switches" (SS07 §I).
(4) After release, a recovery period during which a new push has little or no effect (SS07 §I).
(5) Dynamics that are not a single roll-downhill law (A2, PROVED).
*Statement:* under (1)-(5) the cycle exists. In FitzHugh-Nagumo with a = 0.7, b = 0.8, ε = 0.08 it
is excitable for drive I < 0.33 (stable rest; a kick of 0.5 dies, a kick of 0.6 fires one full
excursion and returns). It self-pulses for I >= 0.34 (period 39.5 at I = 0.5, with 11% of the
time spent in fast jumps). COMPUTED (`relax_excitable.py`). In the forest-fire model the
long-run balance is "the mean number of growing trees equals the mean number of burning trees"
(CDS96 eq. 1.2). Build and burn are two phases of one stationary account. This is the source-level
resolution of T1: building and consuming structure are not in conflict, they are the two phases of
one cycle with a balance law.

**R10b.** *Statement:* a cycle of slow build and sudden release gives a *regular* pulse (W11's
"pulsating envelope") **only if the rebuilding times are narrowly spread**. With deterministic
regrowth the forest-fire model "becomes synchronized" into blocks that burn together (CDS96
§II.C.2, SOURCE). With stochastic regrowth and time-scale separation it is self-organised
critical: fires of all sizes, no characteristic period (CDS96 §I.C, SOURCE). COMPUTED
(`forest_fire.py`, L = 128):
- deterministic regrowth: every fire larger than 10% of the lattice; gaps between big fires
  101 steps, CV 0.36;
- jittered regrowth (T ± 30%): 13% of burned area in big fires, gap CV 0.98;
- stochastic regrowth: fire sizes spread over four decades, 45% of burned area in big fires, gap
  CV 0.68.
W11's phrase "in some sort of equilibrium until it's very evidently not" [OWNER, W11] fits the
*excitable* regime best: a stable resting state that a sub-threshold push does not disturb, then
one large excursion (INFERENCE). In source terms that resting state is a stationary state held by
supply, not thermodynamic equilibrium. This is a terminological note, not a reopening.

## Proofs and computations

**A1 (entropy balance; PROVED).** Let S(t) be the entropy of region R, with
dS/dt = σ_e(t) + σ_i(t) and σ_i(t) >= 0 (second law in balance form, P77 p. 265; EV11 eq. 9). A
stationary state has dS/dt = 0, hence σ_e = -σ_i <= 0. If the state is not equilibrium, σ_i > 0:
at equilibrium all fluxes and forces vanish (P77 eq. 2.4), and in the stochastic setting
σ_i = Σ M_ij ρ_j ln[(M_ij ρ_j)/(M_ji ρ_i)] (EV11 eq. 23) vanishes iff detailed balance holds, which
is equilibrium. So σ_e < 0 strictly: a steady net export of entropy. For a periodic, not
stationary, state, integrate over one period: ∫σ_e dt = -∫σ_i dt < 0. QED.

**A2 (a roll-downhill law cannot pulse; PROVED).** Let u(t) solve du/dt = -∇F(u) with F
continuously differentiable. Then dF(u(t))/dt = ∇F·du/dt = -|∇F(u(t))|^2 <= 0. Suppose u is
periodic with period P > 0 and not constant. Then 0 = F(u(P)) - F(u(0)) = -∫_0^P |∇F(u(t))|^2 dt,
so ∇F(u(t)) = 0 for all t, hence du/dt = 0 and u is constant. Contradiction. So section 3's
bargain du/dt = -grad F[u], with Φ_A and every other coefficient held fixed, has no pulsing
solutions. Every run settles (T7 is settled in this direction). *Repair that keeps the bargain:*
keep it as the fast law at fixed structure and add a slow structure variable with its own law
that is not the gradient of the same F. FitzHugh-Nagumo is exactly this. Its fast law is
dv/dt = -∂G/∂v with G = v^4/12 - v^2/2 + (w - I)v, and the slow w obeys dw/dt = ε(v + a - b w).
The pair pulses (computed, above). Check that G falls along the fast law alone: `relax_excitable.py`
part (5), five starts, monotone in all.

**A3 (wobble at a threshold; COMPUTED).** `schlogl_fluctuations.py` (output in
`schlogl_fluctuations.out`). Command: `cd <folder> && PYTHONDONTWRITEBYTECODE=1
/Users/will/Developer/obelisk/package/.venv/bin/python schlogl_fluctuations.py`. Exact stationary
law of the Schlögl second model as a birth-death chain, P(n) ∝ Π λ(m-1)/μ(m). At the critical
point (rate law -(x-1)^3) the relative standard deviation is 0.269 at V = 400 and 0.131 at
V = 6400, fitted exponent -0.259. Off-critical (one simple root) it is 0.111 and 0.028, exponent
-0.496.

**Brusselator thresholds (COMPUTED).** `brusselator_threshold.py`. In the well-mixed system the
first growing mode appears at B = 2.001 for A = 1 (compare 1 + A^2 = 2, MEMORY formula). On a ring
of 64 cells with A = 2, Dx = 1, Dy = 8, the first unstable mode is m = 9 at B = 2.916 (compare the
continuum Turing value 2.914, MEMORY formula). Below it the largest growth rate is negative
(-0.837 at B = 1.5; -0.033 just below threshold): the patternless steady state is stable though
it is not equilibrium. Past the Hopf threshold (A = 1, B = 3) the system settles on one cycle,
X between 0.371 and 3.752, period 7.16, from two different starts: "a chemical clock" (P77
p. 271).

**A4 (diffusive transport: cost grows with path length and reach is finite; PROVED).**
*Assumptions:* a dilute species with ideal chemical potential μ = μ0 + k_B T ln c, Fick's law
J = -D dc/dx, a steady flux J > 0 along a path of length d from a source held at c(0) = c0. These
are standard physics (MEMORY for the two constitutive laws) and an INFERENCE that they model S6's
medium. *Proof:* steady state with no sinks along the path gives constant J, so
c(x) = c0 - J x / D. Delivery needs c(d) >= 0, so d <= d_max = D c0 / J. The local entropy
production per unit length is J·(-dμ/dx)/T = k_B J (-dc/dx)/c = k_B J^2/(D c(x)). Integrating,
Σ = ∫_0^d k_B J^2/(D c) dx = k_B J ln(c0/c(d)) = k_B J ln[c0/(c0 - J d/D)], which is increasing in
d and diverges as d → d_max. QED. *Reading:* under a diffusive medium the dissipation needed to
keep a given flux arriving grows with distance. Beyond a finite distance no steady flux of that
size arrives at all. This is a precise version of W9 [OWNER, W9: "the further away from the cone
all else equal the more work it takes to counteract diffusion"] under these assumptions. It is
independent of S6(a) removal.

**A5 (stored available work <= absorbed work; PROVED under EV11's assumptions).** EV11 eq. 10
(SOURCE, proved there for Markov, isolated Hamiltonian and open Hamiltonian dynamics):
T Δ_iS = W - ΔF >= 0, where W is the work done on the system and F = E - T S its nonequilibrium
free energy. Hence ΔF <= W. By EV11 eq. 11, F = F_eq + T D(ρ||ρ_eq), so the rise in available
work stored in structure is at most W. The difference T Δ_iS is produced entropy, which A1 then
requires to be exported for a steady interior. QED. EV11 point 4 (SOURCE) gives the free-expansion
example: when a confined gas expands freely, all its stored available work is lost to entropy
production. That is diffusion destroying available work with no force involved, consistent with
S8b.

**A6 (smearing and concentration; COMPUTED, reading INFERENCE).** `twocast_available_work.py`,
a = 0.1. It reproduces the brief's S6(b) figures exactly: share on the two cast points is 0.729
at d = 4, 0.206 at d = 16, 0.001 at d = 64, equal to (1-a)^(d-1). The entropy of the landing cell
rises monotonically: 1.39 nats at d = 4, 2.80 at 16, 3.86 at 64, 4.94 at 512. The landing width
grows: std 1.8, 5.1, 11.6 and 33.8 cells. Against a fixed reference region of N cells, the
available-work proxy ln N - H therefore falls monotonically with d. Against "spread evenly over
the strip" (uniform on d+1 cells), the proxy D(P||uniform) is non-monotone: 0.22 nats at d = 4,
0.04 at d = 16, 1.30 at d = 512. Far casts re-concentrate at the strip's middle, because the
width grows like sqrt(d) while the strip grows like d. *Consequence for R5* (another package's
claim, noted only): "far places mostly stir" holds per surface cell, but not relative to the
strip they light. Which reference is right is a modelling choice the source (EV11) does not make.

## Testable hypotheses

All of these can be tested in a synthetic world: a lattice of places outside a 45-degree cone
with an S2 surface rule and a slow rho. None needs real records.

- **H1 (wobble at the loop threshold).** *Measured:* the relative standard deviation of total
  emission over n places, as n grows, at loop gains below, at and above S7's threshold.
  *Predicted:* exponent -1/2 away from threshold; slower decay at threshold (mean-field
  expectation about -1/4, from A3). *Refuted if* the exponent is -1/2 at threshold too.
- **H2 (no pulse without slow structure).** *Measured:* long-run behaviour of section 3's
  bargain with Φ_A frozen, and then with rho evolving slowly by absorbed work. *Predicted:*
  frozen, every run settles (A2 guarantees this, so this is a code check). With slow rho, a
  supply range exists where patches pulse. *Refuted if* no supply value in a full scan gives
  sustained cycles once rho evolves.
- **H3 (pulse regularity depends on the spread of rebuilding times).** *Measured:* the CV of
  intervals between large releases, and the release-size distribution, as the spread of
  rebuilding times varies. *Predicted:* narrow spread gives a regular, synchronised pulse. Broad
  or stochastic spread under time-scale separation gives releases of all sizes with no
  characteristic period (CDS96; `forest_fire.py`). *Refuted if* broad stochastic rebuilding still
  gives a sharp period.
- **H4 (excitable versus self-pulsing).** *Measured:* the response of a patch to pushes of
  graded size at several supply levels. *Predicted:* below a critical supply, the rest is stable,
  sub-threshold pushes die out and supra-threshold pushes give one full release followed by a
  refractory period. Above it, the patch pulses unprompted. *Refuted if* the response grows
  smoothly with push size (no threshold), or there is no supply level separating the two
  behaviours.
- **H5 (self-repair, Deacon's signature, for R4c).** *Measured:* after a hardened patch is
  breached (rho forced down), whether it returns to a similar rho without retuning the outside.
  *Predicted* if R4c's conditions hold: return. *Refuted if* it returns only when the outside
  emission is re-tuned by hand, or never. That would make the loop feedback, not a linked pair.
- **H6 (finite reach under diffusion).** *Measured:* the steady arriving flux against distance,
  for a source of fixed strength in a diffusive medium (S6 without removal). *Predicted* (A4):
  dissipation grows like ln[c0/(c0 - J d/D)], and no steady flux J arrives beyond
  d_max = D c0 / J. *Refuted if* the same flux arrives at any distance at bounded cost.
- **H7 (distance from equilibrium is needed for pattern).** *Measured:* the presence of a
  non-uniform pattern beyond the trivial stationary profile, against supply strength and lattice
  size. *Predicted:* below a critical supply, or below a critical size, only the smooth
  stationary profile appears (P77 pp. 267, 272; Brusselator computation). *Refuted if* a pattern
  appears at arbitrarily weak supply or in arbitrarily small worlds.

## What rests on what

- S8a\* rests on S44 §56 and DG23 §5. The removal of "apathy" rests on brief §0.8 (activation
  given from outside; relation to the field unspecified).
- S8c and A1 rest only on the second law in balance form. The sharpening rests on P77 and is
  independent of the model.
- S8d and A3 rest on S44 §10 and P77 §5. Their relevance to the model rests on S7 (the model has
  thresholds).
- R4a rests on S2 [OWNER W20, W17] and W20. R4b/A5 rest on R4a plus EV11's assumptions (one bath,
  Markov or Hamiltonian). Where the produced entropy goes is open, enumerated (a)-(c).
- R4c rests on R2 (absorbed work hardens a patch, rho to 1), R6/W21 (a burn breaches), and DG23 /
  D21. It is the most speculative item here.
- R10a rests on A2 (so it requires dropping the pure-gradient reading of section 3, which bears
  on T7) and on S2 + R2 for the slow store. R10b rests on R10a plus the spread of rebuilding
  times. The match to W11 rests on the owner's words, W11.
- A4 rests on Fick's law and ideal dilute thermodynamics as a model of S6's medium (not adopted).
  It supports W9 and R9 under that medium.
- A6 rests on S6(b) exactly as the brief states it, and on the choice of reference region.
- None of this uses L3, the cylinder, the old angle test, or the residual/density lines.

## Not done

- *Incomplete Nature* was not read (see top). Its chapters on homeodynamics, morphodynamics,
  teleodynamics, constraint and work are known here only through Logan's page-cited quotes (for
  example, "Constraints don't do work, but they are the scaffolding" (book p. 419, via L12 p. 5)).
  The terms orthograde and contragrade were not found in any source I could open, so their exact
  definitions are not given.
- Deacon & Koutroufinis 2014 and Deacon 2006 (*Biological Theory*) were not reached.
- No textbook exergy source was opened. "Available work" here is EV11's nonequilibrium free
  energy only. The classical exergy expression (U - U0) + p0(V - V0) - T0(S - S0) is MEMORY and
  not used.
- P77 pp. 278 and 280-282 (microscopic theory) were not returned by the reader. The maximum
  entropy production principle mentioned in DG23 §6 was not checked against any primary source.
- Not computed: hysteresis after partial reduction of supply (S8e); a model-specific simulation
  of S2 + slow rho on the cone lattice (H2, H4, H5 are designed but not run); forest-fire results
  at larger L or other seeds (one seed, L = 128, 6000 steps, so the numbers are illustrative);
  the van der Pol period was computed (19.08 at mu = 10; 50.54 at mu = 30, against a leading
  asymptotic (3 - 2 ln 2) mu = 48.41, MEMORY) but not used in any verdict.
- Schrödinger chapters II-V and VII were not re-read.
