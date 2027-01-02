# Verification of p01-surface-rule (the surface rule and the ceiling)

Verifier-written, 2026-11-11. I did not write the package and am not its owner. Everything below is
my own check of `../RESULT.md`, `../ledger.py`, `../hardening.py`. Labels follow brief rule 6.

Files in this folder:
- `rerun_ledger.py`, `rerun_hardening.py`: byte copies of the owner's scripts, re-run here.
  Outputs `rerun_ledger_out.txt`, `rerun_hardening_out.txt` are **identical** (`diff` empty) to the
  owner's `ledger_out.txt` and `hardening_out.txt`. [COMPUTED]
- `check.py` (output `check_out.txt`): my independent script, written from the statements in RESULT.md,
  not from the owner's code. Different methods throughout: power iteration for spectra, adaptive
  `solve_ivp` (RK45/LSODA, rtol 1e-10) instead of fixed-step RK4/Euler, root-finding for steady states,
  quadrature for the solid angle, `brentq` for the single patch, 2000 random kernels for the P7
  inequality, 100 random states for the P6 identity.
  Command: `cd <this folder> && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python check.py > check_out.txt`.

## Outcomes

| claim | outcome | one line |
|---|---|---|
| S2 (ledger identity) | confirmed | P1 re-derived; every term accounted; independent integration closes the ledger to 6e-14 (B1) to 3e-13 (B5). |
| S2-form (rho split) | confirmed | P1 never uses the form of R_s, only R_s + A_s = I_s, R_s, A_s >= 0; so any rho in [0,1], depending on anything, is admissible. |
| R1 verdict ("fails as stated, repaired holds") | confirmed with correction | Correct that the surface rule alone bounds nothing (B6). But the stated "exact extra assumption" for a uniform bound (Loss >= delta E) is sufficient, not necessary; see below. |
| R1a, R1b | confirmed | Immediate from P1. Non-negativity invariance rests on a standard result labelled [MEMORY], honestly. |
| R1c | confirmed with correction | Proof correct. "Needs one extra assumption, Loss >= delta E" overstates: the weaker condition "losses at least match the supply whenever E >= E1" already gives E(t) <= max(E(0), E1). |
| R1d | confirmed | Re-derived P4 line by line. |
| R1e(i) bargain unbounded above threshold | confirmed | P5 re-derived (Jensen step correct); I supply the elementary proof of the Perron-Frobenius part it cites from memory. |
| R1e(ii) correspondence | confirmed | P6 term-by-term identity re-derived; numerically 4.4e-16 on 100 random states. |
| R1e(iii) / R1-bargain bounded under conservation | confirmed with correction | Holds, but P7 uses the medium budget k_x <= 1 (sum_s K(x,s) <= 1); the verdict's "no extra assumption" should read "given the medium budget k_x <= 1 and the identification of R1e(ii)". |
| R1-demo numbers | confirmed with correction | All reproduced; the table line "settles at 10.45" is slightly loose: 1.5x asked boost settles at 10.4017, 10x and 1000x at 10.4509 (the body text "10.40-10.45" is right). |
| T3 | confirmed with correction | Main resolution (Phi_A acts as a reflectivity, rho_s = k~_s Phi_s / c <= 1) holds. The side claim that R = Phi I^2/(1 + Phi I) "equals the bargain's Phi I^2 for small I" mixes two things: under the package's own correspondence (P6) the bargain's return per patch is linear in I. |
| T4 | confirmed with correction | Algebra correct. "Coincide iff rho_s = 0" needs "when Phi_s > 0"; label of the identification should be [INFERENCE], not [PROVED]. |
| STRUCT | confirmed | M1-M5 are reasonable minimal conditions; honestly labelled [INFERENCE]; the area-proportional-to-(1 - h) remark checked. |
| R2-check (single patch) | confirmed | Closed form re-derived; brentq and solve_ivp from both sigma(0) = 0 and 50 agree to 6 decimals. |
| 3(d) | confirmed | Quadrature reproduces every solid-angle number; naive area/(4 pi d^2) exceeds 1 below d = a/2. |
| C2 numbers B1-B6 | confirmed with correction | Reproduced; the owner's values are those of forward Euler at dt = 0.01 (0.001 for B3, B6), so transient values differ from the exact flow by up to 0.12% (e.g. B1 E(5) = 14.778 Euler vs 14.788 adaptive; B6 E(10) = 5377 vs 5383). Every qualitative claim and every steady value is unchanged. |
| Sources | could not check / nothing to check | The package opened no published source and says so. The one [APPROVED] citation (CURRENT-POSITION.md line 61, d = r - (1 - h)) I opened: confirmed. The [OWNER] W20 quote matches the brief verbatim. |
| Rule 6 labels | confirmed with correction | Honest overall; [MEMORY] items flagged. Two corrections: T4's [PROVED] covers only the algebra; the reading of the pressure balance as the sign of J is [INFERENCE]. "Exact statements" items carry no per-item labels; they inherit from the verdict table, which is acceptable but thin. |
| Rules 7 and 8 | confirmed | No "people/humans/voters/coalitions", no "activation" at all, no cylinder, no "a place has an inside", nothing legislated about casts landing on nothing (places whose down arm passes below the base are left out and said to be not legislated), no "lost at the surface" third option (losses are booked in the medium, the surface split has exactly two parts). |

## Details

### S2 and P1
Re-derived. Summing du_x/dt gives sum P - sum e + sum_s (sum_x K^(s,x))(R_s + Phi_s) - sum D_x; summing
dsigma_s/dt gives sum A_s - sum Phi_s - sum D_s. The Phi terms cancel only because the outward medium
carries Phi_s as well as R_s and the store pays Phi_s; sum (R_s + A_s) = sum I_s = sum_x k_x e_x. The
identity follows. No step fails. [PROVED, re-derived] Independent integration (augmented state with
cumulative loss and supply) closes the ledger to <= 3.3e-13 in all of B1-B5. [COMPUTED, check.py part B]

### R1, the ceiling
- The refutation of "surface rule alone suffices" is sound: B6 (rho = 0.99, medium delivers 1.5x) grows
  from 46.84 to 5383 by t = 10 under adaptive integration. [COMPUTED]
- R1c correction, exact statement that does hold: if sum_x P_x <= P-bar and there is E1 with
  Loss(state) >= P-bar for every state with E >= E1, then E(t) <= max(E(0), E1) for all t >= 0
  (on {E >= E1} the ledger gives dE/dt <= 0). Loss >= delta E is one sufficient form (E1 = P-bar/delta).
  [PROVED: one line from P1] Without any such condition the bound can fail (B5: E 40.01 -> 100.63 from
  t = 50 to 400, late slope 0.1316, reproduced). [COMPUTED]
- R1e(iii) correction: the column-sum step is sum_s K(x,s) Phi_s k~_s <= c sum_s K(x,s) = c k_x, and the
  final "<= c" uses k_x <= 1. With a medium that over-delivers, the bargain with rho <= 1 can again
  exceed threshold. So the exact statement: if k_x <= 1 for all x and Phi_s <= c / k~_s on every lit
  patch, then lambda_max(G) <= c max_x k_x <= c and every trajectory is bounded for all t, any T >= 0.
  Random test: over 2000 random kernels, lambda_max - c max k_x <= 0.000e+00. [COMPUTED]
- Elementary proof of the [MEMORY] parts used in P5/P7 (upgrades them to [PROVED]): for symmetric G with
  entries >= 0 and any unit w, |w|^T G |w| >= |w^T G w|; hence the Rayleigh maximiser can be taken
  non-negative (a non-negative top eigenvector exists) and lambda_max >= |mu| for every eigenvalue mu, so
  lambda_max equals the spectral radius. The spectral radius of any matrix is at most its induced 1-norm,
  the largest column sum. [PROVED] The non-negativity-invariance result for R1a stays [MEMORY].
- P5 numerically: above threshold, the one-step growth rate of v.u never fell below 0.452 (bound 0.25)
  and tends to 0.50000. [COMPUTED]

### R1-demo and C1 numbers (all reproduced by a different integrator)
lambda_max(G) at Phi = 1: 3.55364 (power iteration and eigvalsh); Phi* = 0.2814; at 0.8 Phi*, root-found
steady sum u = 11.21543 (residual 3.5e-17; the root solver's own flag reads False only on its step
tolerance); at 1.5 Phi*, sum u 33 -> 2.3575e14 by t = 60, growth rate 0.50000; implied rho max 1.2300
and 2.3062; conserving cap: lambda 0.74390 / 0.74733 / 0.74733, max column sum 0.92004, steady sums
10.4017 / 10.4509 / 10.4509; gamma = 0, rho = 1: lambda = 1.000000000000. [COMPUTED, check.py part A]
The owner's side remark that rho <= 1 is sufficient but not necessary (bounded at 0.8 Phi* with rho up
to 1.23) is correct.

### T3, corrected exact statement
What holds: under the P6 correspondence (c = kappa, interior output zero, return along the same strip,
T = 0) the bargain's flow is the ledger's place flow with rho_s = k~_s Phi_s / c, and the bargain conserves
energy exactly when rho_s <= 1 (given k_x <= 1). In that reading the bargain's return from patch s is
k~_s Phi_s I_s, linear in I_s: the "boost by I" in the bargain is nothing but the linear return carrying
other places' arrivals back to each place (the coalition-style discount survives with constant rho). The
quadratic Phi I^2 is the payoff term of the functional F, not a returned flow. So the family
R = Phi I^2/(1 + Phi I) is a valid conserving cooperative return (R/I < 1) but it is a new, super-linear
model, not the bargain's form at small I. Numerically, scaling u by 2 and 4 scales the bargain's total
return by exactly 2.000 and 4.000. [COMPUTED, check.py part F] The transcript of 10 Nov confirms the
bargain's return to place x is Phi_A(s) K(x,s) I(s), linear in I (other assistant's words, line 512 of
the transcript file; not the owner's). The stimulated-release statement and R2's survival are unaffected.

### T4, corrected exact statement
J_s = (1 - rho_s) I_s - Phi_s. If Phi_s > 0, sign(J_s) = sign(I_s - Phi_s) for all I_s iff rho_s = 0
(100 000 random triples with rho in (0,1): 24 949 disagreements; rho = 0: none). If Phi_s = 0 and
rho_s < 1, the two agree for every rho (no disagreements). If Phi_s = 0 and rho_s = 1, the pressure
picture says "outside pushes in" while J = 0. [PROVED, elementary; COMPUTED, check.py part E] The
statement that "pressure balance" means the sign of the net inflow is a reading of an undefined phrase
by the other assistant (I could not open the continuation where it was proposed; only the brief's
summary), so that identification is [INFERENCE]. The conservation-line reconciliation
(I + Phi = (R + Phi) + A) is correct algebra.

### R2-check, 3(d), STRUCT
Single patch: root of phi s^2 + phi s_h s - s_h I = 0 re-derived; brentq and adaptive integration from
s(0) = 0 and 50 give 0.047723, 0.366025, 1.158312, 1.791288, 2.701562, 4.524938 and rho* 0.0455 ... 0.8190,
matching. [COMPUTED, part D] (The owner's script also runs from s(0) = 0 but prints only the s(0) = 50
result, as RESULT says.) Solid angle by quadrature matches the closed form at all six d. [COMPUTED,
part C] A band of the cone at height h has lateral area 2 pi (1 - h) sqrt 2 dh, proportional to (1 - h).
[PROVED, elementary]

## What I did not check
- The "pressure balance" text itself (section 3a, later continuation of the 10 Nov conversation) is not
  in the transcript file I could open; I relied on the brief's summary.
- Non-negativity invariance (R1a) remains [MEMORY], as the owner said.
- Only the owner's single lattice size N = 12 and gamma = 1; my random-kernel tests cover P6 and P7 in
  general, not the dynamics at other sizes.
