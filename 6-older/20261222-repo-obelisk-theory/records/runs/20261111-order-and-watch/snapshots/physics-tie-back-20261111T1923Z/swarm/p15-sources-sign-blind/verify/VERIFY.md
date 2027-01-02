# VERIFY: p15-sources-sign-blind (verifier-written, 2026-11-11)

I am the independent checker. I did not write the package. I read `../RESULT.md`,
`../signblind_checks.py` and `../signblind_checks.out`. I re-ran the package script, wrote a
second script that uses different methods, opened every cited source myself, re-derived each
proof, and checked the labels (rule 6) and rules 7 and 8. I wrote only in this `verify/` folder.

Files here:
- `signblind_checks.out`, `rerun_stdout.txt`: the package script re-run from this folder
  (`cd verify && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python ../signblind_checks.py`).
  Its output is byte-identical to the package's `../signblind_checks.out` (checked with `diff`).
- `independent_checks.py`, `independent_checks.out`: my own script
  (`cd verify && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python independent_checks.py`).
  The methods differ from the package's: the overlap matrix comes from exact strip integrals
  rather than a 2000-bin grid; the responses come from the eigendecomposition; the covariance
  comes from scipy's discrete Lyapunov solver; the mode variances are measured on a new
  200000-step simulation; the Ising quantities come from ring transfer matrices rather than
  enumerating 2^10 states; V<q^2> comes from a 4-state doubled-ring transfer matrix that does
  not use the factorisation it checks; the zero-field value is checked against the closed form
  t^d + t^(N-d) over 1 + t^N. To run the Ising checks on the same instance, I recovered the
  random field and the pattern by replaying the package's random-number draws. Only the draws
  were replayed; none of its computation was reused.

## Outcome per claim

| id | outcome | one line |
|---|---|---|
| C1 | confirmed | Source text matches (CC eqs. 24 to 26, 30 to 32, p. 12; KG eq. 33); P1 correct; m = +0.3575 and q_EA = 0.1923 reproduced by transfer matrix. |
| C2 | confirmed | MA eqs. 1 to 9 say what is claimed, including the eigenvalue bounds [-1/3, 2/3]; P8 correct; the six-point Q is exactly 0. |
| C3 | confirmed with correction | (b), (c) and (d) confirmed. (a) over-attributes: KG says only that the antiferromagnetic ordered state is "staggered"; "plain m stays near zero" is the package's inference, not KG's text. |
| C4 | confirmed with correction | Formulas, identity P2 and quotes confirmed. "(the uniform one)" attached to KG's "cusp" is not in KG; it is [MEMORY]/[INFERENCE]. |
| C5 | confirmed with correction | Quotes confirmed. "A field induces mutual overlap" goes beyond CC p. 23, which says only that q0 = 0 is correct with no field because the states are then symmetric. That clause is [INFERENCE]. |
| C6 | confirmed with correction | P4 to P7 correct and the numbers reproduce. (d) mixes two drive conventions; the corrected statement is below. Irreducibility holds only within one direction theta. The "mode variances as predicted" check was circular in the package; my simulation confirms it independently. |
| C7 | confirmed with correction | Exact integrals give lambda1 = 18.6408 and lambda2 = 4.7289 (ratio 0.2537) for plain, and 9.7771 and 2.2845 (ratio 0.2337) for area-weighted; the package's grid values differ in the 4th decimal; rounded ratios 0.254 / 0.234 unchanged. |

## Sources, opened by me

I read each through the arXiv reader, getting the relevant pages in full, and fetched the two
Wikipedia pages directly.

- [CC] Castellani and Cavagna, cond-mat/0505032, pp. 9 to 13, 17 to 21, 23, 24, 40. Confirmed
  verbatim: the magnetisation "is zero at all temperatures"; the local magnetisations are
  "frozen in different directions"; q_EA (eq. 26); the overlap between states (eq. 30); the
  self-overlap (eq. 32); "the paramagnetic state (unbroken ergodicity) has self-overlap equal to
  zero" (p. 12); q0 = 0 "is always solution ... This is the paramagnetic solution" (p. 18,
  after eq. 58); q0 = 0 "correct in absence of external magnetic field" (p. 23); P(q) = delta(q)
  for T > Ts (p. 24). Caveat: the p. 23 sentence is about the mutual overlap between distinct
  states in the one-step replica-symmetry-breaking ansatz. The package's further clause, that
  under a field "the opposite of order is not reached", is a reasonable reading but is not in
  the text.
- [KG] Katzgraber, 0905.1629, pp. 9 to 12, 20 to 22. Confirmed: eq. 18,
  chi = (L^d/kT)(<m^2> - <m>^2); eq. 33, the two-replica overlap; "staggered antiferromagnetic
  order is obtained for T -> 0" (p. 9); "the susceptibility shows a cusp at the transition"
  (p. 21, citing an experiment). KG does not say which susceptibility or that plain m is near
  zero (see C3a and C4).
- [BA] Ballesteros et al., cond-mat/0006211, pp. 1 to 5. Confirmed: eqs. 2 to 4 (overlap field,
  total overlap, chi_q = V<q^2>); eq. 8 and "the spin glass susceptibility is simply C^(0)";
  "as signalled by the behavior of the non-linear susceptibility" (p. 1).
- [MA] Majumdar, 0808.1870, pp. 1 to 10. Confirmed: psi(p) = psi(-p) "accounts for the
  indistinguishability of the states p and -p"; the first moment vanishes; Q is the normalised
  second moment (eq. 3); isotropic gives Q = 0; perfect alignment gives e⊗e - I/3; eigenvalue
  bounds (eq. 7); the s, r representation (eqs. 8 and 9).
- [MON] Morita, Ozeki and Nishimori, cond-mat/0508511, read in full. Confirmed: eq. 67 (the
  Mattis Hamiltonian as a gauge transform of the pure one); eq. 72, m = m_cl0(K_p) m_0(K);
  eq. 73, q = m_0(K)^2; three phases for d > 2 (PM, FM, Mattis SG). It is a quantum XY model,
  as the package says; the package's classical Ising version is its own proof (P3), labelled
  correctly.
- [WC] Wikipedia "Curie's law": "It only holds for high temperatures and weak magnetic fields."
  Confirmed.
- [WS] Wikipedia "Spin glass": the glass phase has "a vanishing magnetization m=0 along with a
  non-vanishing value of the two point correlation function"; "both m and q". Confirmed.

## Proofs re-derived

- **P1.** Cauchy-Schwarz gives mean(m_i)^2 <= mean(m_i^2), with equality iff all m_i are equal.
  q_EA = 0 iff all m_i = 0. Correct.
- **P2.** For independent copies with the same measure, <q^2> = (1/V^2) sum_ij
  <s_i s_j>_1 <s_i s_j>_2 = (1/V^2) sum_ij <s_i s_j>^2. Flipping one unit's sign leaves this
  unchanged. Correct. Computed by a different route (doubled transfer matrix): 2.374275,
  matching.
- **P3.** sigma_i = xi_i s_i is a bijection and maps the Mattis energy onto the ferromagnet in a
  uniform field eps. Correct on any graph for the pattern overlap. The plain m = m0 mean(xi)
  needs a uniform <sigma_i>_F, so vertex-transitivity, as stated. Transfer-matrix values:
  m0 = 0.649312, overlap 0.649312, plain m = +0.259725, q_EA 0.421607 in both, and
  sum<s_i s_j>^2 = 39.118760 in both.
- **P4.** Perron-Frobenius (irreducible, nonnegative) gives a simple top eigenvalue and a
  positive vector. A = W A^T with W >= 0 diagonal gives positive semidefinite M. Orthogonality
  to a positive vector forces mixed signs. Correct; the theorem itself is honestly labelled
  [MEMORY]. Condition worth adding [INFERENCE]: under S3/R14, places in different directions
  theta share no surface. Over several directions M is therefore block-diagonal (reducible), and
  the top value is repeated once per direction. "Whole plane moving together" then holds within
  one direction only. The package's C6 sets the loop "in one direction theta", so it is
  consistent, but the condition should be stated wherever the claim is carried to the
  276-cell S7 matrix.
- **P5.** Correct. The response matrix is in fact entrywise strictly positive for g > 0, since
  M is irreducible; computed minima are 1.4e-5 (plain) and 8.8e-7 (area) at g lambda1 = 0.9.
  Top response values reproduced: 0.0536, 0.4828, 5.3109, 53.5922 (package 5.3110, 53.5929:
  the grid-versus-exact difference in lambda1).
- **P6.** C = ACA + sigma^2 I, with solution sigma^2 (I - A^2)^-1 for symmetric A. Correct.
  The Lyapunov solver agrees to 2.6e-15. The package's "mode variances 0.0278 and 0.0104 as
  predicted" were read off the predicted matrix itself (script lines 71 and 72), so as a check
  they were circular. My 200000-step simulation gives 0.0277 and 0.0104, so the claim stands.
- **P7.** Correct for the drive the script uses (e_{t+1} = gMe_t + b + noise, mean
  (I - gM)^-1 b). Reproduced with fresh drives and seeds, for example 0.00244 against 0.00244
  and 0.00267 against 0.00267, and 0.00000 with no drive.
- **P8.** The six-point distribution gives second moment I/3, so Q = 0 exactly. Correct.

## Corrected statements

- **C3(a), corrected:** [SOURCE, KG p. 9] with antiferromagnetic coupling the T -> 0 ordered
  state is "staggered". [INFERENCE] Plain m is then near zero while the order sits in the
  staggered pattern.
- **C4, corrected:** [SOURCE, KG p. 21] "the susceptibility shows a cusp at the transition"
  (experimental, citing Cannella and Mydosh). That this is the uniform (linear) susceptibility
  is [MEMORY], not stated in KG.
- **C5, corrected:** [SOURCE, CC p. 23] the mutual overlap q0 = 0 is "correct in absence of
  external magnetic field". [INFERENCE] With a field, the states need not be symmetric and a
  nonzero mutual overlap can be induced, so field-induced order must be separated from
  spontaneous order.
- **C6(d), corrected:** in the loop as written in C6, e = g(Me + b), the common-drive mean is
  ebar = g(I - gM)^-1 b, and the two-copy overlap tends to (1/P) sum_i (g(I - gM)^-1 b)_i^2.
  The package's expression (1/P) sum ((I - gM)^-1 b)_i^2 is right for the script's convention
  e_{t+1} = gMe_t + b + noise, which P7 states. It is zero iff b = 0 in either convention.
- **C6(a), condition added:** M must be irreducible. This holds for the places of one direction
  theta. It fails across directions (no shared surface, R14), where the top value is repeated
  once per direction and no single strictly positive pattern exists.
- **C7, corrected numbers (exact integrals):** plain lambda1 = 18.6408, lambda2 = 4.7289, ratio
  0.2537; area-weighted 9.7771, 2.2845, ratio 0.2337. Perron minima 6.28e-3 and 3.71e-4.
  |corr(v2, height)| = 0.696 and 0.648. The sign of v2 is arbitrary, so "+0.696" carries no
  meaning beyond the magnitude.

## Rule 6 (labels)

The labels are honest overall: nothing recalled is presented as proved. The Perron-Frobenius
statement and the use of <|m|> in simulations are flagged [MEMORY]. The S7 by-product list is
flagged [INFERENCE]. Minor problems:
- C3(a), C4 and C5 each carry one clause labelled [SOURCE] that is really [INFERENCE] or
  [MEMORY] (corrected above).
- Several sentences carry no label: in C4, "A system can respond strongly with no order ...
  chi_SG can diverge while the signed one only shows a cusp"; in C5, "Statement: the
  indifferent state is the one in which ...". These are fair syntheses of the sources plus
  inference and should be marked [INFERENCE].
- "[OWNER-settled, brief rule 8]" is not one of the seven labels. The settled point is the
  brief's paraphrase, not a verbatim owner quote. [APPROVED] with a file and line, or a plain
  reference to the brief, would be correct.
- In the "Testable hypotheses" section, H2 is a theorem of the linear loop, not a hypothesis.
  It is testable only in a nonlinear or noisy-gain variant.

## Rules 7 and 8

- **Rule 7 kept.** The words "people", "humans", "voters" and "coalitions" do not appear. The
  text speaks of units, places and emissions. "Indifferent" is used of the physics state, not
  of a subject.
- **Rule 8 kept.** No definition, formula, measurement method or aggregation of activation is
  proposed. The only mention says that the paramagnet sits beside the settled point "for the
  owner, not this package". "Activation energy" does not appear. No cylinder, no imposed rule on
  casts landing on nothing, and nothing leans on the third level.
- **Rule 5 kept.** Every number traces to the saved script. The script writes its output file
  to the current directory, so I ran it from `verify/` to avoid overwriting the package's file.

## Not checked

- I did not compare the package against the actual 276-cell S7 matrix. The package did not
  build it either.
- I did not open the original Edwards-Anderson (1975) paper or the Newman-Barkema textbook. The
  package does not rely on them except as labelled [MEMORY].
