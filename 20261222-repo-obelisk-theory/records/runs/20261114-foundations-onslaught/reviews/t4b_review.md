# Review of T4b (collective memory from memoryless places)

Reviewer: independent; I did not write the piece. Inputs: `OUT/work/t4b/T4B_RESULTS.md`, `OUT/work/t4b/t4b_verify.py`. My files: `OUT/checks/t4b_independent.py` (written from the results file before reading the owner's script), `t4b_tissue_long.py`, `t4b_h4_probe.py`, `t4b_adv_sweeps.py`, `t4b_mutant_1.py` to `t4b_mutant_7.py`, and their `.out` files.

Checked numbers show the arithmetic is right. They do not show that any model here is Will's theory, and the piece says as much itself.

## Verdict: pass with changes

The mathematics that carries weight holds under independent recomputation. That covers the growth-rate formula, the finite-box onset, the window [4.7094, 4.8603], the subcritical/supercritical split, the loop affinities, and the 1024/1024 count at g = 0.1. The owner's script reproduces its printed output exactly (47/47; a diff against the results file shows no differences). The problems are in the wording and in the checks:

- One headline sentence contradicts the piece's own agent result.
- "The measured loops always contain it" is false for 8 of the 24 sweeps.
- The travelling non-reciprocal state holds only at the one parameter set that was tuned for it.
- "10 of 1024" depends on the integrator.
- The test behind "refuted" would also "refute" the density law, which does have a window.
- Three of seven planted errors went through the owner's checks.

## Findings (most severe first)

**F1 (major; H2.3, first paragraph "the measured loops always contain it", task wording "every one of 24 noisy sweeps loops around it").** The 8 sweeps at rate 1e-2 have down-jumps at 4.81 (7 sweeps) and 4.72 (1 sweep). Both values lie inside the window [4.7094, 4.8603], so those loops do not contain it. H2-7 passes only because it swaps in a different limit for drops from two domains (the two-domain onset 5.1516) in place of kappa_d. Evidence: the owner's own table, lines 177 to 184 of the results file, and the "two-domain drops: max 4.8100" printed by H2-7.
*Correction:* "The 16 sweeps at rates 3e-3 and 1e-3 contain the one-domain window. At rate 1e-2 the system came down on the two-domain branch, which has no window, and dropped at 4.72 to 4.81, inside the one-domain window but below that branch's own end (5.1516)."
In the owner's favour: with the owner's noise convention, 20 fresh sweeps at rates 3e-3 and 1e-3 with noise up to 1e-3 (100 times the owner's largest) all contain the window (down-jumps 4.29 to 4.52, up-jumps 4.94 to 5.72; `t4b_adv_sweeps.out`).

**F2 (major; first paragraph, sentence 1: "In all three systems ... the same parameters admit two (or very many) resting states, and which one you see depends on the route taken").** The paragraph before it names the three systems: the density law, the memoryless agent model and the tissue. For the agents, the piece's own H3.4 finds no demonstrated bistability: lag only, with loop area -0.025 at the slowest sweep. The headline therefore asserts for the agents what H3 failed to show.
*Correction:* "In the density law and the tissue ..."; then state separately that the agents show only rate-dependent lag.

**F3 (major; H3.4 "refuted in this fixture", H3-6-NEG).** The test (mean area at 4000 sweeps per step < 0.5 times the area at 40) cannot tell lag from bistability. The density law, which has a genuine window of two stable states, also passes it. Its loop area fell from about 0.42 at rate 1e-2 (owner) to 0.094 at rate 1e-4 (mine, same law, same noise convention, eps 1e-8). That is a ratio of 0.22 over the same two decades.
In a finite noisy system a quasi-static loop shrinks with slowing in any case, so a shrinking loop refutes nothing. The fair reading of the data is the one the results body itself gives: "not supported here", with lag shown and bistability not shown.
My rerun with a different algorithm (parallel sub-lattice Glauber moves), a new seed and a second size agrees in trend:
- L = 24: areas 0.526, 0.360, 0.095 at 40, 400 and 2000 sweeps per step.
- L = 48, 688 agents: areas 0.521, 0.268, 0.128 at 40, 400 and 1500 sweeps per step.

So the larger grid did not rescue the loop at these times either. "Refuted in this fixture" is narrow in scope, since the paper's claim concerns the paper's own model, which was not run. It is too strong in kind.
*Correction:* table status "not supported at these sweep times (lag shown; bistability neither shown nor excluded)". Replace the 0.5 criterion with a comparison against a reference that is known to be bistable.

**F4 (major; H4.2 table and first paragraph: "shows a state that travels for ever and returns to itself after one period").** The travelling state was found at one parameter set, kappa12 = 6, kappa21 = -2, and the task says these parameters were tuned. I re-typed the owner's law and changed only the couplings:
- (3, -1): still non-reciprocal and linearly oscillatory (rates 0.0111 +- 0.0213i). Late phase speed -1.2e-6, rms dphi/dt 9e-5: a still pattern, not a travelling one.
- (6, 2): non-reciprocal with real linear rates (0.0111, double). It slows to rms 1e-4.

The oscillatory instability itself needs (T/phi0 - kappa12)(T/phi0 - kappa21) < 0 at this level state, from the 2 by 2 matrix. Non-reciprocity alone is not enough. "For ever" was checked over t = 700 to 1300, about one period.
*Correction:* "at kappa12 = 6, kappa21 = -2, a state that travelled at constant speed over t = 700 to 1300 and closed after one period. At (3, -1) and (6, 2) the run comes to near rest." Part (b), no free energy of this form for any non-reciprocal pair, is general and correct.

**F5 (minor, headline number; H5.4, first paragraph "10 of 1024 survive at g = 1").** The count depends on the integrator. Newton plus Jacobian eigenvalues for every sign pattern on the open 10-cell chain at g = 1 gives 8 stable resting states that keep their pattern: the two uniform states and kinks after cell 4, 5 or 6, each with either sign. LSODA to t = 200, 2000 and 1e5 also gives 8. The owner's RK4 (dt 0.02) and my RK45 give 10. The two extra patterns, -++--++--+ and +--++--++-, are mapped to themselves by reflection plus sign flip. Rounding keeps them on a non-attracting symmetric set. The qualitative claim stands. Intermediate couplings by Newton: 178/1024 at g = 0.25, 28/1024 at g = 0.5.
*Correction:* "8 of 1024 sign patterns are stable resting states at g = 1 (10 keep their sign to t = 200 under RK4, two of them on a symmetric saddle set)".

**F6 (minor; H3.2 "extrapolate to its threshold within 3 percent"; disclosed rewrite of H3-3 and H3-4).** The 3 percent is a single realised number with no error bar. A Monte Carlo on the owner's printed 1/S values and standard errors gives:
- extrapolated threshold 4.76, with 68% interval [4.51, 5.11] and 95% interval [4.33, 5.64];
- the 95% interval contains both the density-law threshold 4.900 and the exclusion-corrected closure 4.343;
- 53% of the draws fall within 10% of 4.343. The 10% tolerance of H3-4 therefore does not distinguish the two closures.

H3-3 passes at 1.98 standard errors against a tolerance of 2.5, chosen after the first run, and the measured slope is 52% steeper than predicted.
These checks were rewritten after a first run gave 6.94, and the final claims are still honest only because the text calls them "weak". The table's "within 3 percent" should read "consistent within errors with the RPA threshold and with the exclusion-corrected one; this does not discriminate between them".

**F7 (minor; disclosure).** The results file discloses after-the-fact changes only for H3-3 and H3-4. No disclosure for the H4 parameters or for H4-8 appears in it. F4 shows the H4 travelling state depends on the parameters. For H4-8 any tuning is harmless: I checked the integer-multiple law on 12 random instances (rings and open chains, 4 to 7 sites, 1 to 2 agents of each kind, rational couplings, rational T) and on a symmetric case with two A and two B agents (212 loops, all exactly 0). All hold exactly.

**F8 (minor; weak checks found by mutation).**
- H4-8 checks only "multiple of 4". With the rate exponent doubled (affinities -48 to 48) it still passes. It never checks that the unit is (kappa_AB - kappa_BA)/T and not a multiple of it. My own enumeration has |4| present, so the unit is right.
- H2-2's tolerance of 0.02 cannot tell the scheme onset (4.86016) from the continuum one (4.86060). It also lets a 15% error in the Gamma k^2 term through on the one-domain branch (4.87504 against 4.86016). That mutant was caught only by the two-domain branch.
- H5-11 asserts only fewer than 256 survivors. With g = 0.3 planted in place of 1 it passes, and the printed label still says "at g=1".
- H1-5, cited for the finite-box onset, tests only the long-wave limit (L = 2000, +-0.05) and cannot see the finite-box term.
- H1-3 compares two formulas, not a measurement.
- H1-4 prints "dt=0.02 / dt=0.01" but computes with dt = 0.04 / 0.02.

The claims themselves hold: my bisection on Jacobian eigenvalues gives 4.860284 against the formula's 4.860284 (finite differences), and 4.860601 against 4.860601 (spectral). The spectral case also holds at L = 5, 10 and 40, and with nu = 1.5 (3.960601 against 3.960601).

**F9 (minor; H2.5 and the first paragraph's shuffle sentence).** The claim stands as a counterexample. Over 200 fresh shuffles at kappa = 4.7848, 134 went to the level state and 66 returned to a one-domain state. A shuffle sends the system to either outcome, so the sentence should describe the owner's shuffle as one instance, not as what a shuffle does.

## What held (independent numbers)

- **Growth rates.** Jacobian eigenvalues of my re-implemented scheme against sigma_h differ by at most 2.4e-9 (N = 32, nu = 0), 1.6e-9 (nu = 1.5) and 8.2e-9 (N = 64). An exact Fraction check gives sigma = 0 at kappa = T/m + Gamma k^2.
- **Finite-box onset** kappa = T/m + Gamma (2 pi/L)^2: exact for the spectral discretisation at L = 5, 10, 20 and 40. For the finite-difference scheme it is T/m + Gamma lam_k1. The brief's T/m (4.7619) is wrong for any finite box, as the owner says.
- **Window, by a different method** (amplitude continuation with Newton on even profiles, minimum of kappa(a)): kappa_d = 4.70933, 4.71228 and 4.71301 at N = 32, 64 and 128 (owner: 4.70936, 4.71228, 4.71302). Difference ratio 4.05. Spectral N = 64 gives 4.71325 (owner extrapolates 4.7133). The branch starts at 4.86026 (owner 4.86016 to 4.86028). On the two-domain branch (one domain on L = 10) the fold equals the start, 5.15164, so it is supercritical, as claimed.
- **Long relaxations from both sides** (BDF, t = 4e4), from the segregated state and from the level state plus a 1e-4 ripple:

  | kappa | from segregated, S | from level, S |
  |---|---|---|
  | 4.6993 | 0 | 9e-16 |
  | 4.7193 | 0.137 | 2e-15 |
  | 4.7848 | 0.175 | 6e-13 |
  | 4.855 | 0.198 | 9e-7 |
  | 4.865 | 0.201 | 3.7e-3 |

  Both resting states are stable inside [4.7094, 4.8603] and nowhere else.
- **Loop affinities.** Ring of 6, two A agents and one B, with (3, -1): 60 states, 108 links, 49 loops, 33 nonzero, all multiples of 4 (the values depend on the cycle basis). The reciprocal case gives all 0. Stationary currents: 2.2e-16 reciprocal, 4.4e-3 non-reciprocal (with my kappa_AA).
- **Tissue at g = 0.1:** 1024/1024 stable (Newton plus eigenvalues; ring as well).
- **Boundary reset:** it regrows at the block centre (16-21 gives 19; 15-22 gives 19; 17-22 and 18-21 give 20). The regrown position is set by what remains, as claimed.
- **Forced block:** at g = 0.1, forced blocks of width 1 to 6 all persist. At g = 0.3, widths 1 and 2 regenerate. At g = 1, all widths regenerate. So H5-4's "false" holds at g = 0.1 and is coupling-dependent.
- **Proofs read:** the H1.3 gradient form and its discrete identity, the H1.1 linearisation, and the H4.3 affinity argument, which rests on AB contacts being a state function. I found no gap. The H4.2(b) rescaling argument excludes only constant rescalings, which matches "of this form". H2.5 is Picard-Lindelöf on an open set and is correct for the deterministic law.
- **Quotations:** the CURRENT-POSITION.md line 37 sentences and W-090 appear verbatim in the repository.

## Mutation table

| # | planted error | caught by |
|---|---|---|
| 1 | kappa_s = T/m + 1.15 Gamma lam (wrong finite-box term) | H2-2, but only through the n = 2 branch; the n = 1 error of 0.0149 is under the 0.02 tolerance |
| 2 | kappa_s uses the continuum (2 pi n/L)^2 in place of the scheme's lam | NOT CAUGHT (47/47) |
| 3 | kappa_eff = kappa + nu phi0 (factor 2 dropped) | H1-2 |
| 4 | lattice log-rate dU/T in place of dU/(2T) (every affinity doubled) | NOT CAUGHT (47/47; values -48 to 48 still "multiples of 4") |
| 5 | tissue coupling sign flipped (anti-diffusive) | H5-3, H5-8 |
| 6 | H5-11 run at g = 0.3 while still labelled g = 1 | NOT CAUGHT (78/1024 < 256) |
| 7 | spurious antisymmetric term added to mu (obstruction becomes -16) | H4-5 |

## What I did not check

- H6.1 and H6.2 (interface thickness).
- H1-7 and H1-8 beyond reading the code.
- H2-11 (sweep state against the Newton state).
- H4-1 (reciprocal slowing) beyond reading.
- The H5.5 mapping onto the approved sentences, beyond confirming that the quotations are exact. Which reading is right is a question of meaning, and I take no side.
- Whether the H1 and H4 laws match the cited paper; I did not read the paper.
- Agent runs at 4000 sweeps per step (my slowest were 2000 at L = 24 and 1500 at L = 48, with steps of 1.0 in kappa', not 0.5).
- The two-domain behaviour of the density law at rates below 1e-2.
