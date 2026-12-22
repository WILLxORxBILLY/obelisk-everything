# VERIFY: p07-soft-hard (independent check)

Agent-written by the checker, 2026-11-11. I did not write the package and I am not its owner. I wrote only in
this folder (`.../swarm/p07-soft-hard/verify/`).

## What I did

1. I read the shared brief, `RESULT.md`, and the three scripts `p07_local.py`, `p07_height_departure.py`
   and `p07_fronts.py`.
2. I re-ran all three scripts with the venv Python (`PYTHONDONTWRITEBYTECODE=1`). Each new output matches
   the saved `*.out` byte for byte (`diff` found no difference). The re-run outputs are
   `verify/rerun_p07_local.out`, `verify/rerun_p07_height_departure.out` and `verify/rerun_p07_fronts.out`.
3. I wrote my own script, `verify/v07_check.py` (output in `verify/v07_check.out`). Command:
   `cd verify; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python v07_check.py`.
   It uses different methods from the owner's scripts:
   - for the single-patch laws, a fixed-step RK4 that I coded myself, instead of scipy LSODA;
   - for the H2 fold points, a closed form I derived (below), instead of root counting on a grid;
   - for the H2 stall flux, the equal-area condition;
   - for front speeds, the growth rate of total structure (the "mass method") with implicit diffusion
     (a banded solve), instead of arrival-time fits with an explicit scheme;
   - for the two-cast walk, exact path counting over runs and a Monte Carlo run with 400,000 walkers,
     instead of a forward recursion.
   While writing the script I had a bug: a loop variable overwrote a global. I fixed it before taking any
   number used here.
4. I worked through every proof by hand (notes below).
5. Sources. `RESULT.md` opens no published source. Its front literature (Fisher; Kolmogorov, Petrovsky and
   Piskunov; Aronson and Weinberger) is labelled `[MEMORY]`, which is honest. I tried to confirm it:
   - One web search tool was out of credits.
   - One paper search returned only unrelated machine-learning papers.
   - I opened the arXiv abstract page of van Saarloos, "Front propagation into unstable states"
     (cond-mat/0308540, Phys. Rep. 386, 29, 2003), abstract only. It confirms the concept of pulled fronts
     whose asymptotic speed equals the linear spreading speed v*, and a universal power-law approach of the
     transient speed. It does not state the formula 2 sqrt(D r) on the abstract page. So the formula and the
     logarithmic delay remain `[MEMORY]`.
   - I checked the two lines quoted from the approved text: `theory/CURRENT-POSITION.md` line 259 ("Work
     changes a shared object or environment, and that change affects subsequent work.") and line 195 (the
     density line). Both are quoted correctly.

## Outcomes by claim

**P07-1 (the outside pays more at a soft patch): confirmed.**
- The arithmetic holds: I - R = R/rho - R = R(1 - rho)/rho = (1 - rho)I = W.
- The statement is correctly conditioned on the candidate form of S2, and the form is correctly attributed
  to the other assistant.

**P07-2 (bookkeeping): confirmed.**
- The integral identity is immediate.
- My RK4 run, carrying the absorbed work as an extra state variable, gives 2.00000000, 0.25000000 and
  0.80000000 against (1 - rho0)/kappa. The third case uses I = 50, which confirms "however large I is".

**P07-3 (rest states and stability): confirmed with one correction.**
- (a) Invariance follows from the boundary signs (a Nagumo-type condition).
- (b) and (c) hold. RK4 gives rho(200) = 0.83333333, 0.5 and 0.75, with W* = lam rho*.
- (d) Correction. The exact statement says K1 with eps > 0 has "exactly one rest state in (0,1)". With
  lam = 0 that rest state is rho = 1 (my run gives a root of 1.000000 for I = 1, lam = 0). The corrected
  statement: *exactly one rest state in (0,1]; it lies in (0,1) when lam > 0 and is rho = 1 when lam = 0;
  it is globally attracting on [0,1].* The proof paragraph in `RESULT.md` already says (0,1].
- (d), case eps = 0: at the hard root, f' = lam - kappa I, so the root is stable exactly when kappa I > lam.
  Confirmed.
- (e) Confirmed, and I can supply the closed form the package says it lacks. The rest states solve
  I = lam r / (kappa (eps + r^2)(1 - r)). Setting the derivative of the right side to zero gives the
  numerator
  (eps + r^2)(1 - r) - r[2r(1 - r) - (eps + r^2)] = eps - r^2 + 2r^3.
  So the folds sit where **2r^3 - r^2 + eps = 0**.
  - The function g(r) = 2r^3 - r^2 starts at 0, falls to -1/27 at r = 1/3, and rises to 1 at r = 1.
    Hence there are two fold points in (0,1), and so a window with two stable states, **exactly when
    0 < eps < 1/27**, whatever kappa and lam are. This is `[PROVED]` here.
  - The window's ends are lam/kappa times numbers fixed by eps. For eps = 0.01 the fold roots are
    r = 0.113781 and r = 0.478128, giving fluxes 5.5953 and 3.8397. That matches the package's
    [3.840, 5.595] and its hysteresis sweep.

**P07-4 (softest first and fastest): confirmed with a correction of wording.**
- Order preservation (uniqueness) holds.
- The criterion holds: F' = kappa I [y'(1 - rho) - y] - lam <= 0.
- The K1 threshold holds: rho < (1 - eps)/2 - lam/(2 kappa I).
- "Faster" has to be read as the larger signed rate of increase. With loss, a patch above rho* moves down.
  For I = 1, lam = 0.1 (rho* = 0.9091), a patch at 0.99 changes at -0.089 and a patch at 0.95 at -0.045, so
  the harder one changes faster in size.
- Corrected statement: *at equal flux and constant yield, the softer patch always has the larger rate of
  increase; it is also the faster-changing one in size whenever both patches lie below the rest state
  rho\*, which holds for all time for patches that start below it.*
- The repaired catalyst statement (the softest patches lag under K1) is confirmed.

**P07-5 (fronts): confirmed, with two small corrections and one completion.**
- (a) The lemma holds. Barbalat's lemma does not need U to be monotone: U having limits and U'' being
  bounded suffice. The exact statement ("any solution ... whose two ends have limits") should carry the
  regularity hypothesis that U, U' and U'' are bounded. With that added, it holds. The heat-kernel
  argument is correct. The owner's run (flat arrival times of 0.70 and 0.76) is confirmed by re-running.
- (b) I re-derived the necessity proof in full.
  - The substitution V = U e^{c xi/(2D)} gives V'' + [r(1 - g)/D - c^2/(4D^2)] V = 0.
  - Sturm comparison with a positive constant q0 forces V to have zeros, which contradicts V > 0.
  - So c >= 2 sqrt(D (kappa I - lam)). `[PROVED]`, confirmed.
  - My mass-method speeds are 1.9916, 1.0030, 0.9717 and 1.3967, against 2, 1, 1 and 1.4142. They agree
    with the owner's 1.963, 0.994, 0.976 and 1.387 to within a few percent, by a different scheme and
    measure.
  - That fronts at exactly this speed exist and are selected by localised seeds stays `[MEMORY]`. Only the
    abstract-level concept was confirmed from van Saarloos.
- (c) The isolated lag formula is confirmed by RK4 (4.579 and 9.210). "Visible out to about c * t_lag" is
  rough, as the package itself says.
- (d) Completion. The package left open whether the H2 front stalls or retreats at I = 4.0.
  - The equal-area condition (the integral of f from the soft to the hard rest state equals zero) puts the
    stall flux at **I = 4.1284** (kappa = lam = 1, eps = 0.01). The integral is -0.0056 at I = 4.0 and
    +0.0190 at I = 4.5.
  - My front runs give speeds -0.325, -0.152, -0.030, +0.311, +0.630 and +0.959 at I = 3.9, 4.0, 4.1, 4.5,
    5.0 and 5.5.
  - So **at I = 4.0 the hard region retreats** (the soft state wins), at about 0.15 per unit time. The
    package's positive speeds at 4.5, 5.0 and 5.5 are confirmed.
  - The sign rule (the front moves toward the state with the smaller integral of -f) is `[MEMORY]`, but the
    simulation agrees with it independently.
- (e) Confirmed. The speed in height, kappa c0/(sqrt2 ln 2) = 1.0201, comes out of my script. The sweep
  goes from A toward the base.
- The gap test is confirmed with the implicit solver: K1 (eps = 0) stays at 0 to the right of the cut, and
  M1 hardens both sides.
- The cone fronts (0.01963 and 0.01936) are confirmed by re-running. I did not re-simulate them with a
  second method.

**P07-6 (height): confirmed.**
- The area per unit height is 2 pi sqrt2 (1 - h). My numerical slant-length check gives 8.8858, 4.4429 and
  0.8886.
- The scalings in (1 - h) follow from M0's half time ln 2/(kappa I) and from P07-2.

**P07-7 (departure): confirmed with a correction of scope.**
- The cast-point share (1/2)(1 - a)^(n-1) per end is confirmed three ways: by exact path counting, by Monte
  Carlo, and by the formula (0.7290, 0.2059 and 0.0013).
- The middle-half shares 0.2710, 0.5217 and 0.8378 are confirmed by exact counting, and agree with Monte
  Carlo to within 0.001.
- The persistent-walk variance n(1 - a)/a is correct: the step correlation is 1 - 2a, so
  (1 + c)/(1 - c) = (1 - a)/a. The limit 3.760 is right. The approach is slow (5.495, 4.098 and 3.830 at
  n = 4, 16 and 64), so "the middle grows only as sqrt(d)" is asymptotic.
- Scope correction to testable hypothesis 8: under removal, the times at the two cast points rise as
  exp(gamma d) only at a fixed landing height. For a fixed place, the down point's landing height changes
  with d, and the area factor (1 - landing height) changes with it.
- The case d > h is enumerated and not decided, as rule 8 requires.

**P07-8 (constant-return demand): confirmed.**
- The integral of rho/(1 - rho) is -ln(1 - rho) - rho.
- My RK4 times are 2.794449 and 3.705170, equal to the formula.
- The surplus equals the absorbed work, by P07-2.
- The steady surplus with loss, lam rho*/kappa, is correct.

**P07-9 (catalyst versions): confirmed.**
- The partial-fraction closed form is correct. RK4 half-times are 2.2590, 4.5792 and 9.2096.
- The inflection is at (1 - eps)/2.
- K2 priming is reproduced with RK4: rho = 0.04567, q = 0.28646; half-times are 1.2947 (unprimed) and
  1.2730 (control); the primed patch takes 0.9947, 1.1652 and 1.2675 after gaps of 0, 5 and 20.
- It is correctly stated that neither version is derived from the model, and the owner's own caution (W17)
  is kept.

**P07-10 (what tells catalyst from saturation): confirmed and strengthened.**
- The confound is not just similar to K1, it is identical: (1 - rho)(I0 + beta rho) = beta(1 - rho)(I0/beta + rho).
  This is K1 with kappa I replaced by beta and eps = I0/beta.
- My RK4 curves of the two laws differ by exactly 0.0 on [0,20].
- So no record of rho(t) alone can ever separate a catalyst of type K1 from plain saturation with an outside
  that emits more as its return grows. This makes the package's point exact: the decisive measure must
  include the work taken in (structure gained per unit work). `[PROVED]`.

**P07-11 (building half of T1): confirmed.**
- The bound "undoing is at most lam rho" holds for every local law in the package, because every building
  term is non-negative.
- That a burn needs a separate release term is correctly labelled as inference about the interface.

**P07-12 (mirror reflection does not return to the source): confirmed.**
- (0,-1) reflects to (1,0), and (-1,0) reflects to (0,1), computed numerically.
- The level outward ray at height 1 - r < h and the upward ray along r = 1 - h < r both miss the source.

## Rules 6, 7 and 8

- **Rule 6 (labels): kept.**
  - The verdict table labels every claim.
  - The `[MEMORY]` items (the classical front results, the logarithmic delay, the persistent-walk central
    limit) are not presented as proved.
  - All the laws are marked `[INFERENCE]`, as the package's own constructions.
  - Minor: standard theorems used inside the proofs (Barbalat's lemma, Sturm comparison, uniqueness for
    Lipschitz ODEs) are used without a label. That is normal mathematical practice, but strictly they are
    recalled results.
- **Rule 7 (language): kept.** A search of `RESULT.md` and the scripts finds none of the forbidden words
  ("people", "humans", "voters", "coalitions"), no claim that a place has an inside, and no "activation
  energy".
- **Rule 8 (settled points): kept.**
  - There is no definition of activation.
  - There is no cylinder and no reliance on the third level.
  - The density line was deliberately left alone.
  - The cone's shape is fixed.
  - Casts that land below the base (d > h) are enumerated and not legislated.

## Not checked

- I did not re-simulate the cone-surface fronts or the seeded-front crossover with a second method; I only
  re-ran the owner's scripts.
- I could not open the classical front papers (one search tool was out of credits, and the other returned
  nothing relevant). Only the van Saarloos abstract was read.
