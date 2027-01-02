# Adversarial review, second look: the cost of the interface at finite accuracy

**tracker #226** (third part). Agent-written, 2026-11-14, by the independent adversary (starscream role), not the
owner. Reviewed: commit `f0041139` on branch `claude/obelisk-breakthrough-ff14e7`, i.e. the changes
`git diff f6d0df17 f0041139 -- records/runs/20261114-finite-accuracy` and the two additions (F3 (e); the worst-case
fits of F4). Scripts and their outputs are in `reviews/adversary/second/`. Each runs with
`/Users/will/Developer/obelisk/package/.venv/bin/python -B <script>` from that folder.

**Verdict: pass with changes (10 findings).**

- **F3 (e) holds in substance.** Steps 1, 2 and 3 survive analytic and numerical attack. Two things are wrong as
  written. The closed formula for Γ is wrong when J < V + 1, a regime that "for every horizon T" covers. The claim
  that the state's cost "grows like the cube of log n" needs the surface row's share at rest π₀ to stay bounded
  below. That is false for no net transport and for transport away, so case 3 of the results page claims an upper
  bound that is not proved.
- **The rewritten results page has two further problems.** It maps the tables to "finer bands" under a scaling it
  does not state; every proved and computed growth in case 2 depends on that scaling. And it says a law of amounts
  cannot oscillate, which is false.
- **The worst-case fits are legitimate and reproduce.**
- **All 15 first-round findings are repaired.**

I reran `run_all.py` at `f0041139`: 74 of 74 checks pass and 12 of 12 planted errors are caught, in 15 s.

## Findings, ranked

### 1. WRONG: the closed formula for Γ in F3 (e) holds only when J ≥ V + 1

*Where:* `STATEMENTS.md` F3 (e), `Γ = (V + 1)(1 + ln(J/(V + 1)))`; `DERIVATION.md`, step 2, "(1/2π)∫B = (V + 1)(1 + ln(J/(V + 1))) = Γ".

*Why.* B(θ) = min(J, π(V + 1)/|θ|) reaches its cap J only on |θ| ≤ θ* = π(V + 1)/J. When J ≤ V + 1, θ* ≥ π, so
B ≡ J on all of [−π, π] and (1/2π)∫B = J. The formula is then smaller than J, and for J < (V + 1)/e it is negative.
The statement says "for every horizon T", and J = ⌈e·R₂T + ln(2/ε)⌉ is small for short horizons, while V + 1 is
large when π₀ is small. Examples at 5 per cent (`attack_f3e.py`, item 3; true value against formula):

| π₀ | R₂T | true Γ | stated formula |
|---|---|---|---|
| 0.05 | 0 | 4.000 | 3.358 |
| 0.01 | 0 | 4.000 | −1.183 |
| 0.01 | 2 | 10.000 | 9.812 |
| 0.001 | 10 | 31.000 | 30.892 |

For transport away at N = 30 on a horizon of 6K moves the formula is negative and the bound on r is not even
defined: `math.log` of a negative number, the error in my first run.

*Consequences.*
- The sampling density B/(2πΓ) does not integrate to one.
- "|a_k| ≤ Γ" is false when the formula is negative.
- Hoeffding then needs the true Γ, so the stated r is smaller than what the proof supports.

*Repair.* Γ = (V + 1)(1 + ln max(1, J/(V + 1))). This is ≥ the true integral, equal to it when J ≥ V + 1, and
≥ J otherwise. Sample with the true normaliser and use this Γ in the bound. Add a check where J < V + 1; the
present checks never reach that regime.

### 2. OVERSTATED: "a power of log n" for a state that may oscillate needs π₀ bounded below

*Where:*
- `STATEMENTS.md` F3 heading: "a state that runs by itself if it may oscillate, cost at most a power of log n".
- `STATEMENTS.md` F3 (e): "With a horizon of crossing times (R₂T of the order of n) r grows like the cube of log n".
- `RESULTS.md` case 3: "Nothing is proved for this case beyond the upper bounds of case 2, which hold here as well".

*Why.* The bound depends on V = 1 + π₀^{−1/2}. It is polylogarithmic only when π₀ stays bounded below as n grows.
That holds for the steady transport toward the surface of table A (π₀ = 1/3), but not for the laws of case 3.
- **No net transport** (all rates 1): π₀ = 1/(2N + 1). The guarantee is 4.7·10⁷·K at N = 10 and 2.9·10⁸·K at
  N = 10⁶, growing faster than the exact count K.
- **Transport away**: π₀ ≈ 2^{−N}, Γ is capped at J ∝ K, and the guarantee grows like K² up to logarithms.

(`attack_f3e.py`, item 4, computed with the true Γ.) So in case 3 only F3 (b), the forecast table, has a
polylogarithmic upper bound. For states nothing better than the exact count is proved.

*Repair.* Add "for laws whose share of the surface row at rest stays bounded below as bands are added" to the F3
heading and to F3 (e). In RESULTS case 3, say that only the forecast-table bound carries over.

### 3. OVERSTATED: the case 2 conclusions depend on a scaling that is not stated

*Where:* `RESULTS.md`, "The answer", case 2: "The same depth is cut into finer bands, the time allowed is fixed, and
amounts are carried toward the surface at a steady speed … Then the cost keeps growing", with its three bullets and
the proved lower bounds. The section 4 table, case 2 column.

*Why.* Table A keeps a = 2, b = 1 and takes the horizon 2N. Read as finer bands at a fixed time, that is rates
proportional to N with (a + b)/(a − b) fixed. The physical spread per unit time, (a + b)h² with band width
h ∝ 1/N, then goes to zero like 1/N, so the front sharpens as the bands get finer. The proved bounds need exactly
this:
- **F2 (c):** its √m needs δ = s·√((a + b)/((a − b)m)) → 0.
- **F3 (c):** its p ∝ √((a − b)M/(a + b)) needs the same ratio to stay fixed.

If instead the same depth is cut finer with the physical spread held fixed (a − b ∝ N, a + b ∝ N²), δ stays
constant and p stays constant, so neither lower bound grows. The owner's own measures also flatten
(`attack_case2_scaling.py`; D = 0.05, horizon two crossings):

| N | 16 | 32 | 64 | 128 |
|---|---|---|---|---|
| singular values above 0.1, this scaling | 6 | 7 | 7 | 8 |
| singular values above 0.1, table F | 5 | 7 | 9 | 12 |
| above 0.01, this scaling | 12 | 14 | 15 | 15 |
| above 0.01, table F | 11 | 14 | 18 | 23 |
| mean-square-best table at 5 %, this scaling | 12 | 15 | 18 | 22 |
| mean-square-best table at 5 %, table A | 11 | 15 | 20 | 28 |

The case 3 mapping (table B, rates fixed, horizon N²) is the diffusive scaling and is correct as stated.

*Repair.* State in case 2 that the spread per band is held fixed, so the physical front sharpens like 1/√n. Say
that with a fixed physical spread nothing in case 2 is proved, and the computed counts grow more slowly.

### 4. WRONG: "one that does not oscillate, as a law of amounts cannot"

*Where:* `RESULTS.md`, end of "The answer": "What is expensive is asking the observer to be a state of a particular
kind: one that runs by itself, and above all one that does not oscillate, as a law of amounts cannot." The same
idea closes "What F3 says" in `DERIVATION.md`.

*Why, first part.* A law of amounts can oscillate. A Markov state that is not reversible can have complex rates:
amounts moving round three places at rate 1 have rates −3/2 ± i·√3/2. The depth chain of a paired law (steps −2,
−1, +1) is not reversible either. F2 covers reversible Markov states and laws of links on smaller or coarser boards,
not laws of amounts in general. STATEMENTS F2 (c) and section 2 say this correctly; the results page does not.

*Why, second part.* That a state "that runs by itself" is expensive is not proved. F3 (e), under the condition of
finding 2, gives states the same polylogarithmic order as tables. Running by itself costs about a factor of two
only in the computations (6 against 9, 10 against 22).

*Repair.* "… above all one that does not oscillate, as a reversible law of amounts (every law of links on a smaller
or coarser board) cannot". Say that the cost of running by itself is computed (about twice the table), not proved.

### 5. CHECK-GAP: the 129-band worst-case fits cite a file that is not in the commit

*Where:* `STATEMENTS.md` F4 cites `worst_case_tables_128.txt`. The numbers 10 (5 per cent) and 20 (1 per cent) at 129
bands appear in F4 (a), in the two tables of RESULTS ("6, 7, 8, 10"; "10, 13, 16, 20"), in "four to twelve times
smaller" and in "three or four at 1 per cent".

*Why.* `git ls-files` at `f0041139` has no `worst_case_tables_128.txt`. The 1 per cent entry is, by the coordinator's
note, from a scratch run judged on the coarser grid and unconfirmed.

*Repair.* Commit the file when the run ends and replace 20 with its result, or mark both entries as unconfirmed.

### 6. UNCLEAR: "falls below the number of depths only beyond about 10^11 depths"

*Where:* `STATEMENTS.md` F3 (e); `RESULTS.md` section 2: "until the board has more than about 10^11 bands".

*Why.* With the stated inputs (5 per cent, R₂T = 6K, π₀ = 0.3), 4r + 1 first falls below K at K = 2^35 ≈ 3.4·10^10
depths; on a decimal grid the first K is 4.0·10^10 (`attack_f3e.py`, item 4). F3 (b) crosses at 2^36 ≈ 6.9·10^10
depths. In bands (about K/2) both are 2 to 3.5·10^10, not 10^11. "A horizon of 6K moves" is R₂T = 6K, which is
3K moves at rate R. The check only brackets the crossing between 10^6 and 10^12.

*Repair.* "About 4·10^10 depths". Say depths or bands consistently, and say R₂T.

### 7. UNCLEAR: what the fits were judged on

*Where:* `STATEMENTS.md` F4 (h): "The worst-case fits are judged on a grid 4 times finer than the tables'".

*Why.* That is true of `worst_case_table.py` (fit on 1, judged on 16 points per 1/R). It is not true of
`fitted_state.py`, which fits on 1 point per 1/R and is judged on 4, the tables' own grid. The numbers survive
anyway (`attack_fits.py`):
- *Fitted states*, judged on 4, 16 and 64 points per 1/R at N = 16 and 32, change by at most 10⁻⁴.
- *Fitted tables*, with the rule between grid points taken by linear interpolation and judged on 64 per 1/R, stay
  within ε (0.0087 at 1 per cent, N = 16).

*Repair.* Say what each fit was judged on.

### 8. UNCLEAR (minor): three sentences

- **RESULTS, "A picture":** "A forecast table needs fewer still: 8" follows "computed on 129 bands", but the 8 was
  computed at 17, 33 and 65 bands (F4 (f)).
- **RESULTS, case 1:** "This is proved for every law of the second part, and the observer can even be a law of the
  same kind on a smaller board". The second half is proved only for laws the same all along the surface and for
  level laws (F1 (b)).
- **DERIVATION, step 2:** "S_j = Σ_{i ≤ j} e^{−iiθ}" uses i both as an index and as the imaginary unit.

### 9. CHECK-GAP: the F3 (e) checks cannot see findings 1 and 2

The four chains in `check_encoding.py`, block F3 (e), mix fast (toward 1.5 to 3, away 0.3 to 1.2) and have J ≫ V + 1.
No check has a small π₀ or a short horizon, so a wrong Γ in that regime passes. `worst_case_table.py` finds the
least r by bisection, which assumes that success is monotone in r. That is fine for an upper bound, but "the least r
at which this procedure succeeds" is then the r the bisection lands on.

*Repair.* Add a slow-mixing chain and a short-horizon case to the F3 (e) block. Mine are in `attack_f3e.py`,
items 1 and 2: an inside that carries amounts away, a fast-leaving surface row, no net transport, transport away.

### 10. UNCLEAR: missing from "What is not claimed"

`STATEMENTS.md` section 2 should add:
- that F3 (e)'s polylogarithmic growth needs π₀ bounded below (finding 2);
- that the growth in case 2, proved and computed, is for the scaling with the spread per band fixed (finding 3);
- that nothing is proved for Markov states that are not reversible ("Markov states in general" is there; the
  results page contradicts it, finding 4);
- that the 129-band fits are unconfirmed (finding 5).

## Verdicts

**F3 (e): stands, with the corrections of findings 1, 2, 6 and 9.**

- *Step 1.* The eigenvalues of P = I + W/R₂ lie in [0, 1], by Gershgorin and the factor two. The spectral sum for a
  start on the surface row is right: Σ_j λ^j(1 − λ) ≤ 1 for each λ in [0, 1), the term for λ = 1 vanishes, and
  Cauchy–Schwarz with Σ_k φ_k(0)² = 1/π₀ and Σ_k ⟨φ_k, h⟩² = π(O) gives π₀^{−1/2}·π(O)^{1/2}. The decomposition at
  the first visit holds: before τ the walker stays on its side, so P(τ > j) is monotone with variation ≤ 1. The
  mixture of shifted copies adds nothing at entry because u₀ = h(0) = 0. Starts on the other side have only the
  second term, and the inside's reading is symmetric. On five slow-mixing chains of my own (π₀ down to 4.6·10⁻⁵, up
  to 4·10⁵ steps) the actual variation is at most 1.000, against caps of 2 to 149.
- *Step 2.* The truncation at J is right (tail ≤ ε/2, and |y_j − π(O)| ≤ 1). So are the Fourier identity (the
  integral vanishes for j ≥ J, so the Poisson sum runs over all j and gives exp(R₂t(e^{iθ} − 1))), the summation by
  parts, |sin(θ/2)| ≥ |θ|/π, and the integral when J ≥ V + 1. On my chains, |D|·|sin(θ/2)|/(V + 1) is at most 0.34.
- *Step 3.* Right: the mean, |Re(a_k e^{λt})| ≤ Γ, Hoeffding's 32Γ², the rate bounds (the forecast's 2R₂Γ, and
  g̃'s rate is in fact at most R₂), a spacing that gives ε/4 + ε/4, the 8R₂T(Γ + 1)/ε + 2 points, the 2K pairs,
  and 4r + 1. It is a state in the sense of section 0: one fixed linear encoding, one block-diagonal real law with
  real parts ≤ 0, one fixed reading. Nothing is claimed for an infinite horizon.

**The fits: stand, with findings 5 and 7.**

- *The fitted forecast table* is a legitimate forecast table: the readings E are a fixed linear map on depth
  numbers, the rule at each time is a fixed vector, and it is judged per unit amount on a grid 16 times finer than
  the fit.
- *The fitted state* is a state: the law V^T W V is fixed, and the encoding and reading are fitted once and never
  in time.
- *Reproduction.* At N = 16 and 32 I got exactly the owner's numbers: tables 6, 10, 7, 13; states 9, 12, 12, 17.
  Every quoted number matches `worst_case_tables.txt`, `fitted_state.txt`, `states_without_oscillation.txt` and
  `tables.txt` (D, G), except the two 129-band fits, which have no file.

**The 15 first-round findings: all repaired.**

- *Finding 1.* `states_without_oscillation.py` rebuilds my two families with the same calibration and encoding. Its
  numbers match mine at N = 32 to 256 (39, 71, 123, 215; weighted projection 21 and 39). At N = 16 its finer
  (K, g) grid finds 23 where I had 25.
- *Finding 2.* Repaired, but the rewrite brought in findings 2, 3 and 4 above.
- *Findings 3 to 15.* Checked against the diff and the new check output:
  - 5: the coupling sentence and the three reasons;
  - 6: the 1.05 check;
  - 10: 0.97, 1.20, 1.51, 1.96 with horizons;
  - 11: p;
  - 12: the 2L bands for levels;
  - 13: table D at the r of table A;
  - 14: a > b > 0;
  - 15: the simplex check, the union bound at half count, the planted 2.1 and 3.0, and η₀ computed.

**Rewritten pages: stand, with findings 2, 3, 4, 8 and 10.** The comparison table of section 4 is supported in
case 1. In case 2 it is supported only under the scaling of finding 3 and with π₀ bounded below for the oscillating
row.

## What I tried that did not break anything

- **Step 1 of F3 (e)** on chains built to defeat it: an inside that carries amounts away, a surface row that
  empties fast, both together, no net transport, transport away. This covers both readings and every start.
- **The identity and weight bound of step 2** on the same chains.
- **The Lipschitz and grid arithmetic of step 3**, by hand.
- **The legitimacy of both fits**, including rules interpolated between grid points and a 64-per-1/R judgement.
- **The F1 (b) repair**: the three reasons and the "crosses straight over" sentence.
- **The new checks**: 74 checks, 12 plants.

## What I did not examine

- The 129-band fit runs (still running, per the coordinator).
- `fitted_state.py full` and `worst_case_table.py` beyond N = 32, and `states_without_oscillation.py full`.
- The new prior-art rows (Maurey, random Fourier features), which are from memory with no source opened, as the
  digest says.
- The literature: no web access.
- Level laws and laws whose totals vary with depth, numerically.
