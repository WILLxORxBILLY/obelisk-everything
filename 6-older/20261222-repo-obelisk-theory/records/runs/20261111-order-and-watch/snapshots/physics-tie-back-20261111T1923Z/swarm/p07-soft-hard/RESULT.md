# p07-soft-hard: Soft surface, hard surface (R2 and the building half of T1)

Agent-written, 2026-11-11. Scratch work, unfiled. Every number below comes from a script in this folder,
run as `cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`;
the outputs are saved next to each script (`*.out`). Folder:
`/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p07-soft-hard/`.

Scripts: `p07_local.py` (one patch: all local laws, steady states, the constant-return calculation, the
catalyst versions, the confound), `p07_height_departure.py` (height and departure), `p07_fronts.py`
(lateral spreading, fronts, the gap test, fronts on the cone).

The owner's words this rests on: W17 and W20 (quoted in the brief, section 2). In particular [OWNER] W20:
"whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the
interior structure"; [OWNER] W17: "doing "work" on a region of the cone that is as yet not replete with
supporting structure may be a catalyst for changing that supporting structure somehow. i really do not
know how and do not want to make leaps that are quacky".

## Verdicts

| id | claim (short) | verdict | label | one line |
|---|---|---|---|---|
| P07-1 | A soft patch sends back little, so the outside must emit more there for the same return (R2, first half) | HOLDS UNDER STATED CONDITIONS | PROVED | Under the S2 form, return R needs arriving R/rho; the surplus R(1-rho)/rho is exactly what the patch takes in. |
| P07-2 | Work taken in builds structure (W20): simplest law and its bookkeeping | HOLDS (as a construction, not derived) | PROVED, COMPUTED | drho/dt = kappa W - lam rho gives the exact book rho(t)-rho(0) = kappa * (work taken in) - lam * (time integral of rho). |
| P07-3 | Steady states and their stability | HOLDS | PROVED, COMPUTED | No loss: fully hard is the only rest state and attracts. With loss: one rest state kappa I/(kappa I + lam), globally stable at rate kappa I + lam. |
| P07-4 | The least-structured patches change first and fastest | HOLDS UNDER STATED CONDITIONS; FAILS for any self-reinforcing build law (repaired version holds) | PROVED, COMPUTED | True at equal arriving flux when the yield of structure per unit work does not rise too fast with structure (exact criterion given). Under a catalyst it is reversed: the softest patches lag. |
| P07-5 | Hardening spreads along the surface as a front | FAILS AS STATED; REPAIRED VERSION HOLDS | PROVED, COMPUTED, MEMORY | Plain saturation has no front at all. A true front exists only if the build law reinforces itself and structure is shared between neighbouring patches; speed 2 sqrt(D (kappa I - lam)). Lighting alone can make a sweep that looks like a front. |
| P07-6 | Hardening time against height (surface per unit height 2 pi (1-h), times sqrt 2 for the slant) | HOLDS UNDER STATED CONDITIONS | PROVED, COMPUTED | Time depends only on flux per unit area. At equal power per unit height, time and total work both scale as (1-h): the narrow end near A hardens sooner and more cheaply. |
| P07-7 | Hardening time against the departure of the lighting places | HOLDS UNDER STATED CONDITIONS (two media give different laws) | PROVED, COMPUTED | Removal: time grows as exp(gamma d). Smearing: at the cast points time grows as (1-a)^-(d-1); in the strip's middle only as sqrt(d). Far places stop hardening the cast points. |
| P07-8 | What the outside pays meanwhile, if it insists on a fixed return | HOLDS UNDER STATED CONDITIONS | PROVED, COMPUTED | Total surplus emission while hardening from rho0 to rho1 equals (rho1 - rho0)/kappa exactly, and the time is [G(rho1)-G(rho0)]/(kappa R), G(x) = -ln(1-x) - x. |
| P07-9 | The "catalyst": work on soft ground speeds its own later structuring | HOLDS UNDER STATED CONDITIONS (two exact versions exist; neither is derived from the model) | PROVED, COMPUTED | Version K1: structure speeds the building of structure. Version K2: work leaves a trace that speeds later building. Both give a lag then a rapid rise. Plain saturation is the opposite (past work slows later change). |
| P07-10 | What distinguishes a catalyst from plain saturation in data | HOLDS | PROVED, COMPUTED | The S-shaped curve alone does not: an outside that emits more as return grows gives an S-curve with no catalyst. The decisive measure is structure gained per unit work taken in; then priming, hysteresis, fronts and the gap test. |
| P07-11 | T1, building half: building and slow loss in one law | HOLDS UNDER STATED CONDITIONS | PROVED, INFERENCE | One law covers building (kappa W > lam rho) and slow undoing (kappa W < lam rho). It never produces a surge. The stored amount rho/kappa per unit area is the store a burn would have to draw on; the burn itself needs a separate release term. |
| P07-12 | A side finding for S3: mirror reflection does not send the return back to the place that cast | HOLDS | PROVED | A down arm reflects outward, level at its landing height, away from its source. "Return to the source" needs a rule the model does not yet state. |

## Exact statements

**Setting.** A surface patch s (height h, direction theta) has supporting structure rho(s,t) in [0,1].
Energy arrives at it at rate I(s,t) >= 0 per unit area. Surface rule S2 in the candidate form (section 3c of
the brief; the form is the other assistant's, the rule in words is [OWNER] W20): sent back R = rho I, taken
in W = (1 - rho) I. Write kappa > 0 for the structure gained per unit of work taken in (the yield), and
lam >= 0 for a slow loss of structure. All laws below are my constructions [INFERENCE], offered as the
simplest candidates; none is the owner's and none is approved.

- **M0 (plain saturation):** drho/dt = kappa (1 - rho) I.
- **M1 (plain saturation with loss):** drho/dt = kappa (1 - rho) I - lam rho.
- **General local law:** drho/dt = kappa y(rho) (1 - rho) I - lam rho, with yield factor y >= 0. M0 and M1
  have y = 1.
- **K1 (self-reinforcing, "seeded"):** y = eps + rho, with eps > 0 a small seed yield (C1 in the scripts).
- **H2 (cooperative):** y = eps + rho^2.
- **K2 (work leaves a trace):** a hidden trace q >= 0 that is not structure and changes nothing the outside
  sees: dq/dt = a W - b q; drho/dt = kappa (eps + q) W - lam rho (C2 in the scripts).
- **Lateral coupling (for fronts):** drho/dt = D Laplacian(rho) + [local law], with the Laplacian taken
  along the surface (structure seeps between neighbouring patches at rate D). This is an added assumption;
  nothing in the model supplies it.

**P07-1.** Assume S2 in the candidate form. A patch with structure rho > 0 returns R only if I = R/rho
arrives. Compared with a fully hard patch (rho = 1), the surplus is R(1-rho)/rho, and that surplus equals the
work taken in, W. A patch with rho = 0 returns nothing whatever arrives. If the medium keeps a share T_out(d)
of what a place emits (T_out = exp(-gamma d) under removal), the place must emit R/(rho T_out).

**P07-2.** Under the general local law with any measurable I(t) >= 0:
rho(t) - rho(0) = kappa * integral_0^t y(rho) W dt' - lam * integral_0^t rho dt'.
Under M0 and M1 (y = 1) the structure built equals kappa times the work taken in, minus the loss. Writing
E = rho/kappa for the stored amount per unit area: dE/dt = W - (lam/kappa) rho. Under M0 with constant I,
1 - rho(t) = (1 - rho0) exp(-kappa I t), and the total work taken in on the way to rho = 1 is (1 - rho0)/kappa,
however large I is.

**P07-3.** For constant I > 0 and initial values in [0,1]:
(a) [0,1] is invariant under M0, M1, K1, H2, and under K2 with q(0) >= 0.
(b) M0: rho = 1 is the only rest state and attracts every start (it also does under time-varying I when
integral I dt diverges).
(c) M1: unique rest state rho* = kappa I/(kappa I + lam); rho(t) = rho* + (rho0 - rho*) exp(-(kappa I + lam) t).
At rest the work taken in, W* = lam I/(kappa I + lam), exactly offsets the loss: kappa W* = lam rho*. As
I grows, W* tends to lam/kappa: a hard patch costs a fixed upkeep.
(d) K1 with eps > 0, lam >= 0: exactly one rest state in (0,1), globally stable on [0,1]. With eps = 0,
rho = 0 is also a rest state, and the hard state 1 - lam/(kappa I) exists and is stable exactly when
kappa I > lam (a threshold on arriving flux).
(e) H2 can have two stable rest states. For kappa = lam = 1, eps = 0.01 there are three rest states for I in
[3.840, 5.595] (soft, middle unstable, hard), and sweeping I up and back down traces a hysteresis loop:
up, the patch stays soft until I passes about 5.6; down, it stays hard until I falls below about 3.84
[COMPUTED: `p07_local.py`, section 9].

**P07-4.** Two patches under the same arriving flux I(t) and the same local law never change order
(rho_a(0) < rho_b(0) implies rho_a(t) < rho_b(t) for all t). The softer one changes faster at every
moment, for every pair, exactly when f(rho) = kappa I y(rho)(1-rho) - lam rho is decreasing, i.e. when

  y'(rho) (1 - rho) <= y(rho) + lam/(kappa I)  on the range of rho in play.

For M0 and M1 this holds (y' = 0), and the gap between them shrinks as exp(-(kappa I + lam) t). For K1 it
fails for rho < (1 - eps)/2 - lam/(2 kappa I): there the softest patches change slowest. Repaired statement:
*at equal flux and constant yield, the least-structured patches change first and fastest; under a
self-reinforcing yield, the patches with intermediate structure change fastest and the least-structured
lag.* With unequal flux the order is set by the flux as much as by structure, and the statement has no
general form.

**P07-5.** (a) For the plain laws (M0, M1) with uniform I and lateral coupling, there is no travelling
front: any solution of the form rho = U(x - ct) whose two ends have limits has both limits equal to the single
rest state. Every patch hardens on its own clock, whatever its distance from hard ground.
(b) For K1 with eps = 0 and coupling D, a front invading soft ground exists. Its speed c must satisfy
c >= 2 sqrt(D (kappa I - lam)) (PROVED below); started from a localised hard seed, the front runs at that
minimum speed ([MEMORY]: Fisher 1937; Kolmogorov, Petrovsky and Piskunov 1937; Aronson and Weinberger 1978;
confirmed numerically to within 1 to 3 percent, [COMPUTED]).
(c) For K1 with a seed yield eps > 0, the front is visible only out to about c * t_lag from the hard seed,
where t_lag = ln((0.5+eps)/(0.5 eps))/(kappa I (1+eps)); beyond that every patch hardens on its own at
t_lag [COMPUTED].
(d) For H2 inside its two-state window, the front moves only when I is high enough; at lower I it stalls
or retreats (the soft state wins) [COMPUTED].
(e) Without any lateral coupling, a sweep that looks like a front still appears whenever the arriving flux
varies across the surface: the half-hardening line sits where ln 2/(kappa I(s)) = t. Example: if every
landing height gets the same power per unit angle, I is proportional to 1/(1-h), half-hardening time is
proportional to (1-h), and a hardening line moves down from A toward the base at a constant speed
kappa c0/(sqrt 2 ln 2) in height, where c0 is the power per unit angle per unit height [PROVED, COMPUTED].

**P07-6.** Fix a local law. Hardening time depends on height only through the flux per unit area. The
surface area per unit height is 2 pi sqrt 2 (1 - h) (the brief's 2 pi (1-h) times the slant factor sqrt 2,
a constant that changes no scaling). Then: (a) at equal flux per unit area, time is the same at every
height; (b) at equal total power per unit height spread around the band, I = P_h/(2 pi sqrt 2 (1-h)) and
the half-hardening time under M0 is ln 2 * 2 pi sqrt 2 (1-h)/(kappa P_h), proportional to (1-h);
(c) the total work needed to harden a band of unit height from rho0 to 1 is
(1 - rho0) * 2 pi sqrt 2 (1-h)/kappa, also proportional to (1-h). Under K1 the lag scales the same way,
t_lag proportional to 1/I(h).

**P07-7.** A place at (r,h) with departure d = r + h - 1, 0 <= d <= h, lights the strip of its meridian
between heights h - d and h (S3). The case d > h, where the down arm passes below the base, is left open
(the owner's open question about casts that land on "nothing") and is not treated. On a lattice with n = dN
cells:
(a) removal: the two cast points each get half of exp(-gamma d) of the emission, so half-hardening time
there is proportional to exp(gamma d) times the local area factor (1 - landing height);
(b) smearing (two-cast walk, switch probability a between steps, nothing lost): each cast point gets
exactly (1-a)^(n-1)/2 of the emission, so time there is proportional to 2 (1-a)^-(n-1); the middle of the
strip gets a share that falls only like 1/sqrt(n): 1/share at the centre approaches
sqrt(2 pi n (1-a)/(4a)) (3.76 sqrt(n) at a = 0.1; computed 3.83 sqrt(n) at n = 64).
Far places, under smearing, harden the middle of their strip and almost never the cast points.

**P07-8.** Suppose the outside insists on a fixed return R from a patch, so it emits I = R/rho (no loss,
M0). Then the time to go from rho0 to rho1 is [G(rho1) - G(rho0)]/(kappa R) with G(x) = -ln(1-x) - x, and
the total surplus emission over that time equals (rho1 - rho0)/kappa exactly: everything the outside paid
beyond what it got back went into the structure. Over a band of unit height the surplus is that times
2 pi sqrt 2 (1-h). With loss, the patch settles where kappa (1-rho) R = lam rho^2, and the outside then pays
a permanent surplus lam rho*/kappa per unit area.

**P07-9.** "Work on soft ground speeds its own later structuring" has two exact versions.
K1: structure built helps build more (yield y(rho) increasing). K2: work taken in leaves a trace q that is
not structure, returns nothing, and raises the yield while it lasts. Both give, under steady flux from soft
ground, a lag and then a rapid rise: K1 has its fastest change at rho = (1-eps)/2 (no loss), and the lag to
half-hard is ln((0.5+eps)/(0.5 eps))/(kappa I (1+eps)), which grows as ln(1/eps). Plain saturation is the
reverse of a catalyst: under M0 every bit of past work lowers the later rate. K2 matches the owner's words
most literally (the work is the catalyst); K1 is the version in which the catalyst is the structure itself.

**P07-10.** In a record of rho(t) alone, an S-shaped curve does not show a catalyst: plain saturation with
an outside whose emission grows with the return it gets (I = I0 + beta rho) also gives an S-curve
(computed: fastest change at rho = 0.495 for I0 = 0.02, beta = 2), while structure per unit work taken in
stays exactly kappa. The measures that separate the versions are listed under Testable hypotheses.

**P07-11.** Within the building half: drho/dt > 0 exactly when kappa y W > lam rho. Building and undoing
are two signs of one law. Under M1 the store E = rho/kappa per unit area never exceeds 1/kappa, and undoing
proceeds at most at rate lam rho, with no surge. A burn (R6), which releases structure faster than it was
built and sends it out through the surface, cannot come from this law. It needs a separate release term
with a barrier; the store E is what that term would draw on. One reading under which both sides of T1 hold:
building is the regime kappa y W > lam rho and slow undoing the regime below it; a burn is a third regime
added by a release term, switched on past a threshold in E.

**P07-12.** At the 45 degree surface, with outward normal (1,1)/sqrt 2 in the (r,h) plane, the mirror image
of the down direction (0,-1) is (1,0). So the down arm of a place at (r,h), which lands at (r, 1-r), comes
back level and outward at height 1 - r < h, and never reaches its source. Likewise the across arm, landing at
(1-h, h), goes back straight up at r = 1 - h < r. "A place gets back from exactly the strip it lights" (S3)
holds only if the return retraces the arms (a retro-reflection), which is a further rule.

## Proofs and computations

**Invariance (P07-3a).** Each right-hand side is locally Lipschitz in rho (and q). At rho = 0 it equals
kappa y(0) I >= 0 (y(0) = eps, eps, 1, or eps + q >= 0). At rho = 1 it equals -lam <= 0. A trajectory leaving
[0,1] would have to cross 0 going down or 1 going up, which these signs rule out (the standard sign
condition for invariance of an interval under a Lipschitz scalar ODE). For K2, at q = 0, dq/dt = aW >= 0, so
q stays non-negative. ∎

**Bookkeeping (P07-2).** Integrate drho/dt = kappa y W - lam rho from 0 to t. With y = 1 and lam = 0 under
constant I, the equation is linear in (1 - rho): d(1-rho)/dt = -kappa I (1 - rho), giving the exponential.
The total work taken in is integral_0^infinity (1-rho) I dt = (1 - rho0) integral_0^infinity I e^(-kappa I t) dt
= (1 - rho0)/kappa. Numerically: closed form matches the integrator to 5e-11; absorbed totals 2.0, 1.0,
0.5, 0.25 for (kappa, rho0) = (0.5,0), (0.5,0.5), (2,0), (2,0.5), exactly (1-rho0)/kappa
[COMPUTED: `p07_local.py` sections 1-2]. ∎

**Rest states (P07-3b-d).** M0: f(rho) = kappa I (1 - rho) vanishes only at 1, and 1 - rho(t) =
(1 - rho0) exp(-kappa integral I) tends to 0 when integral I diverges. M1: f is affine with slope
-(kappa I + lam) < 0, so the stated solution is exact and the rest state unique and globally stable.
Numerical check: rho(200) = 0.83333333, 0.5, 0.75 against rho* for (I, lam) = (1, 0.2), (0.2, 0.2),
(3, 1); W* = lam rho*/kappa in each case [COMPUTED: section 3]. K1: f(rho) = kappa I (eps + rho)(1 - rho)
- lam rho = -kappa I rho^2 + (kappa I (1 - eps) - lam) rho + kappa I eps. The product of the roots of this
quadratic is -eps < 0, so exactly one root is positive; since f(0) = kappa I eps > 0 and f(1) = -lam <= 0,
that root lies in (0,1] and f changes sign from + to - there. A scalar autonomous ODE with one rest state
where f changes sign from + to - has that state globally attracting on the invariant interval. With
eps = 0 the roots are 0 and 1 - lam/(kappa I); f'(0) = kappa I - lam, so 0 is unstable and the hard root
stable exactly when kappa I > lam. Numerical: roots 0.5096, 0.0145, 0.0098 with negative slopes
[COMPUTED: section 8]. H2: computed by root-finding over a grid of I and by sweeps [COMPUTED: section 9];
I did not prove the window's endpoints in closed form. ∎

**Order and speed (P07-4).** Order: two solutions of the same scalar ODE drho/dt = F(rho, t), F locally
Lipschitz in rho, cannot meet (uniqueness), so they cannot cross. Speed: at a common time, the softer patch
is faster for every pair exactly when F(., t) is decreasing in rho; F' = kappa I [y'(1 - rho) - y] - lam,
which gives the criterion. For M1, d(rho_b - rho_a)/dt = -(kappa I + lam)(rho_b - rho_a). For K1, F' > 0 iff
rho < (1 - eps)/2 - lam/(2 kappa I). Numerical: initial rates 1.0, 0.78, 0.45, 0.12 for rho0 = 0, 0.2,
0.5, 0.8 under M1 (I = 1, lam = 0.1); order kept and gaps shrinking at all 2001 sample times; under K1 the
rate against structure is a hump with its peak 0.255 at rho = 0.5 [COMPUTED: sections 4, 6]. ∎

**No front for plain laws (P07-5a).** Lemma: let U be C^2 with U, U', U'' bounded, U monotone with limits
U(+-infinity) = b, a, solving D U'' + c U' + f(U) = 0 with f continuous. Then f(a) = f(b) = 0. Proof: U' is
integrable (U monotone and bounded) and uniformly continuous (U'' bounded), so U' -> 0 at both ends
(Barbalat's lemma). Integrate the equation over [n, n+1]: D (U'(n+1) - U'(n)) + c (U(n+1) - U(n)) +
integral_n^{n+1} f(U) = 0. The first two terms tend to 0; the integral tends to f(b) by continuity. So
f(b) = 0, and likewise f(a) = 0. ∎ Under M0/M1 with uniform I, f is affine with a single zero, so a = b: no
front. Directly, v = rho - rho* solves v_t = D v_xx - (kappa I + lam) v, so
v(t) = exp(-(kappa I + lam) t) (heat kernel * v(0)): far from the seed every patch relaxes at the isolated
rate. Numerical: arrival of rho = 0.5 at x = 20, 50, 100, 150 all 0.70 (isolated formula 0.6931) and all
0.76 with lam = 0.2 (formula 0.7636) [COMPUTED: `p07_fronts.py` section A]. ∎

**Minimum front speed (P07-5b, necessity).** Let U > 0 with U(xi) -> 0 as xi -> +infinity solve
D U'' + c U' + r U (1 - g(U)) = 0, where r = kappa I - lam > 0 and g(U) -> 0 as U -> 0 (for K1 with eps = 0,
f(U) = kappa I U (1-U) - lam U = rU - kappa I U^2). Set V = U exp(c xi/(2D)) > 0. Then
V'' + Q(xi) V = 0 with Q = r(1 - g(U))/D - c^2/(4D^2). If c^2 < 4 D r, Q(xi) -> r/D - c^2/(4D^2) > 0, so
Q >= q0 > 0 for all large xi. By Sturm comparison with W'' + q0 W = 0, whose solutions vanish in every
interval of length pi/sqrt(q0), V has a zero in every such interval, contradicting V > 0. So
c >= 2 sqrt(D (kappa I - lam)). ∎ That fronts at exactly this speed exist and are selected by localised
seeds is [MEMORY] (the classical results named above; I did not open them). Numerical: measured speeds
1.963, 0.994, 0.976, 1.387 against 2.000, 1.000, 1.000, 1.414 for (D, I, lam) = (1,1,0), (0.25,1,0),
(1,0.25,0), (1,1,0.5); the slow approach from below is the known logarithmic delay of such fronts
([MEMORY]). With kappa I < lam nothing beyond the seed hardens [COMPUTED: section B].

**Seeded, bistable, gap and cone runs (P07-5c-e).** Seeded K1, arrival of rho = 0.5 at x = 5, 10, 20, 40,
80: eps = 0.01: 2.67, 4.43, 4.6, 4.6, 4.6 (isolated lag 4.58); eps = 1e-4: 2.86, 6.08, 9.21, 9.25, 9.25 (lag
9.21); eps = 1e-8: 2.87, 6.13, 11.78, 18.5, 18.51 (lag 18.42) [COMPUTED: section C]. The front governs
roughly the first c * t_lag of distance (rough agreement only; I did not derive the crossover exactly).
H2 (lam = 1, eps = 0.01): I = 4.0 no advance; 4.5, 5.0, 5.5 give speeds 0.311, 0.631, 0.957 [COMPUTED:
section D]. Gap test: cutting one bond at x = 100 stops the K1 (eps = 0) front completely (no arrival
at x = 101 by t = 120; rho = 0 at x = 150), while plain saturation hardens both sides at 0.69
[COMPUTED: section E]. The proof is one line: past the cut, rho = 0 is a solution of the decoupled
subsystem with zero initial state, and solutions are unique. On the cone (axisymmetric, slant coordinate
s = sqrt 2 (1-h), Laplacian (1/s)(s rho_s)_s, D = 1e-4): fronts climbing toward A and descending toward the
base move at 0.0196 and 0.0194, against 0.0200 on a flat line [COMPUTED: section F]. With I proportional to
1/(1-h) and a soft level of 1e-12, the region near A hardens by itself before the climbing front arrives
(arrival at h = 0.894: 2.69; at h = 0.646: 9.44; at h = 0.364: 17.28; the front from the base reaches
h = 0.222 at 15.5): the sweep from A down meets the front from the base [COMPUTED: section F].

**Height and departure (P07-6, P07-7).** The area statement is geometry: the surface r = 1 - h has slant
element sqrt 2 dh and circumference 2 pi (1-h). (b) and (c) follow from M0's half-time ln 2/(kappa I) and
P07-2. Pseudo-front: with I(h) = c0/(sqrt 2 (1-h)), t_half(h) = ln 2 sqrt 2 (1-h)/(kappa c0), so the line
moves at constant speed kappa c0/(sqrt 2 ln 2) = 1.0201 for c0 = kappa = 1 [COMPUTED:
`p07_height_departure.py`]. Cast-point share under smearing: a unit that ends on a cast point never
switched; after the first step there are n - 1 switch chances, so its probability is (1/2)(1-a)^(n-1) per
end. ∎ Checks: (1-a)^(d-1) = 0.7290, 0.2059, 0.0013 at d = 4, 16, 64, matching the walk and the brief's
S6(b) numbers; middle half 0.271, 0.522, 0.838 [COMPUTED]. The centre asymptotics is the central limit
for a persistent walk (displacement variance n(1-a)/a, so down-step count variance n(1-a)/(4a)) [MEMORY
for the theorem; COMPUTED ratio 5.50, 4.56, 4.10, 3.91, 3.83 for n = 4..64, approaching 3.76]. A table of
half-hardening times by height of the place, departure and landing point is in
`p07_height_departure.out` (example: a place at h = 0.6, d = 0.3: removal with gamma = 2 gives 0.0143 at
the across point and 0.0250 at the down point; smearing with a = 0.1 gives 0.166, 0.291 and 0.116 at the
centre).

**Constant-return demand (P07-8).** With I = R/rho: drho/dt = kappa R (1 - rho)/rho, so
dt = d rho * rho/(kappa R (1 - rho)), and rho/(1-rho) = 1/(1-rho) - 1 integrates to -ln(1-rho) - rho = G.
Surplus: I - R = I - rho I = W, so integral (I - R) dt = integral W dt = (rho1 - rho0)/kappa by P07-2. ∎
Numerical: times 2.794449, 2.691820, 3.705170 match the formula; surplus = absorbed = 0.8, 0.6, 0.45 =
rho1 - rho0 [COMPUTED: `p07_local.py` section 5].

**Catalyst (P07-9, P07-10).** K1 closed form: 1/((eps+rho)(1-rho)) = (1/(1+eps))[1/(eps+rho) + 1/(1-rho)],
giving t(rho0 -> rho1) = ln[(eps+rho1)(1-rho0)/((eps+rho0)(1-rho1))]/(kappa I (1+eps)). The fastest
change is where d^2 rho/dt^2 = f'(rho) f(rho) = 0, i.e. f' = 0, at rho = (1-eps)/2 when lam = 0. ∎
Numerical: inflection at rho = 0.4500, 0.4950, 0.4999 for eps = 0.1, 0.01, 1e-4; half-times 2.2591,
4.5792, 9.2097 against the formula 2.2590, 4.5792, 9.2096; the lag scales as 1/I (4.518, 2.259, 1.130 for
I = 0.5, 1, 2 at eps = 0.1) [COMPUTED: sections 6-7]. K2 priming (eps = 0.01, a = 1, b = 0.2): a work pulse
of length 0.3 leaves rho = 0.0457 and trace q = 0.286. Time to half-hard under steady flux: unprimed
1.2947; a control with the same rho and no trace 1.2730; the primed patch 0.9947, 1.0809, 1.1652, 1.2328,
1.2675, 1.2729 after gaps 0, 2, 5, 10, 20, 40. The advantage fades as exp(-b * gap) and vanishes into the
same-structure control. Under K1 two patches with the same rho always behave identically [COMPUTED:
section 10]. Confound: plain M0 with I = 0.02 + 2 rho gives an S-curve with peak rate at rho = 0.495, yet
rho divided by cumulative work taken in is exactly 1.0 at t = 5, 10, 20 [COMPUTED: section 11].

**Mirror reflection (P07-12).** v - 2(v.n)n with v = (0,-1), n = (1,1)/sqrt 2 gives (0,-1) + (1,1) = (1,0).
For v = (-1,0): (-1,0) + (1,1) = (0,1). ∎

## Testable hypotheses

All can be tested in a synthetic world in which structure under each patch, arriving flux and returned flux
are logged. None has been run on real records.

1. **Return price.** Measured: returned over arriving flux at each patch, against the structure beneath it.
   Predicted: the ratio equals rho (S2 form), and arriving minus returned equals the measured change in
   structure divided by kappa (P07-2). Refuted by: a patch whose structure changes with no work taken in
   (lam = 0 case), or by surplus not matching structure gained at constant yield. Synthetic: yes.
2. **Softest first (plain) against softest last (catalyst).** Measured: rate of structural change at
   equal arriving flux, against current structure. Predicted under plain saturation: a falling straight
   line (kappa I (1 - rho) - lam rho). Under a catalyst: a hump. Refuted (for plain) by a rising stretch at
   low structure. Synthetic: yes.
3. **Yield per unit work (the decisive catalyst test).** Measured: change in structure divided by work taken
   in, binned by current structure and by work taken in over the recent past. Plain: constant kappa. K1:
   rises with structure. K2: at equal structure, rises with recent work and decays with time since. Refuted
   (for any catalyst) by a flat yield in every bin. Synthetic: yes; real records need a way to measure work
   taken in that is independent of structure, which the model does not yet supply.
4. **Priming.** Measured: time to half-hard after a short pulse of work, a gap tau, then steady flux,
   compared with a never-worked patch of the same structure. K2 predicts an advantage that fades as
   exp(-b tau); K1 and plain predict none. Synthetic: yes.
5. **Hysteresis.** Measured: structure at rest while arriving flux is ramped slowly up and then down. H2
   predicts a jump up at a higher flux than the jump down. Plain and K1 predict one curve both ways. Refuted
   by a single curve. Synthetic: yes.
6. **Fronts and the gap test.** Measured: arrival time of half-hardness against distance from a hard seed
   under uniform flux; then repeated with lateral coupling cut along a line. Self-reinforcing law with
   coupling: arrival time grows linearly with distance at speed 2 sqrt(D (kappa I - lam)), and the cut stops
   the front. Plain law: arrival time flat, unaffected by the cut. Lighting-driven sweep: arrival time set
   by local flux, unaffected by the cut. Synthetic: yes.
7. **Height.** Measured: half-hardening time and total work taken in per unit height, at equal power per
   unit height. Predicted: both proportional to (1-h). Refuted by a flat or rising profile toward A.
   Synthetic: yes.
8. **Departure.** Measured: hardening time at a place's cast points and at its strip's middle, against its
   departure. Removal: both rise as exp(gamma d) and the middle never hardens. Smearing: cast points as
   (1-a)^-(d-1), middle as sqrt(d). This also separates removal from smearing (T6). Synthetic: yes.

## What rests on what

- Everything rests on S2 in the candidate form R = rho I, W = (1 - rho) I (brief section 3c, not the
  owner's form) and on [OWNER] W20 for the rule that work taken in changes the structure. That rho rises
  with work (rather than changing in some other way) is my reading of W17 and W20 [INFERENCE].
- The local laws, the yield kappa, the loss lam, the seed yield eps, the trace q and the lateral coupling D
  are all my added assumptions. None is supplied by the model or by the owner.
- P07-6 and P07-7 rest on S3 (cast geometry) and on S6 (removal or smearing). Neither medium is adopted.
  P07-7 excludes places with d > h (down arm below the base), the case the owner left open; it is
  enumerated, not decided.
- P07-5(e) and the cone runs use "equal power per unit angle at every landing height", an assumption about
  where the places are, not a result.
- P07-9 rests on [OWNER] W17's "catalyst" words, read two ways. The owner said he does not know how; both
  versions are offered as testable options, not as his claim.
- P07-11 touches R6 and R10 only at the interface (the store E = rho/kappa). The burn itself is outside
  this package.
- P07-12 bears on S3's sentence "A place gets back from exactly the strip it lights" and on R1, which
  presuppose that the return reaches the place that cast.
- Approved text consulted: `/Users/will/Developer/obelisk/theory/CURRENT-POSITION.md` line 259 [APPROVED,
  as an open conjecture]: "Work changes a shared object or environment, and that change affects subsequent
  work." The K1 and K2 versions are specific forms of that conjecture. I deliberately did not relate kappa to
  the density line of section 5 (line 195), which the brief says to leave alone.

## Not done

- The classical front results (existence and selection of the minimum speed, the logarithmic delay) are
  from memory; I did not open the papers. Only the speed bound is proved here; the rest is computed.
- H2's two-state window was found numerically for one parameter set; no closed-form condition. The H2
  front's change of sign was located only between I = 4.0 and 4.5; I did not determine whether it stalls or
  retreats at 4.0.
- No two-dimensional runs on the full cone surface (around theta as well as up the meridian), and no run
  coupling the outside's emission dynamically to the return (the S7 loop) beyond the one confound example.
- The crossover distance between front and spontaneous hardening in seeded K1 (about c * t_lag) is a rough
  estimate, not derived.
- No return-path rule: I priced the outside's effort per unit returned at the patch, not at the place,
  because the model does not say how the return reaches the place (P07-12).
- Nothing here is checked in Lean, and no claim has had an independent review.
