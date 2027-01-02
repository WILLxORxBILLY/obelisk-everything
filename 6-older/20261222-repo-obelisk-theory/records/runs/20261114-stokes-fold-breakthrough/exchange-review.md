# Review of the exchange-law note (tracker #225, third continuation)

Reviewer: starscream (independent refuter, Opus 5.5). Agent-written, 2026-11-14.
Reviewed: `EXCHANGE-LAW.md` and `verify_exchange.py` at commit `bf6a69b6` on branch `claude/stokes-hermitian-cone-c382c2` (tree clean). Context read only: `CYLINDER-AND-FOLD.md`.

## Verdict: pass with changes

No blocking finding. 3 major, 7 minor. Every formula and number in statements 1 to 7 came out the same when I derived it myself: the factor 2 at the first mode, the leading kernel, the continued fraction, the rate root, 0.300, 0.255, 1.732, 1.772, 1.8, 0.026 and the depth kernel. The problems are in the summary layer. The plain words and the table "What is and is not needed" say three things that the statements do not show, and in two places they contradict them. The checks pass and are independent of the claims, but they do not test the 1.772 formula at the stated parameters.

## Findings

### 1. Major: the first "axial symmetry suffices" case contradicts statement 5

*Place.* The plain words: "If the state itself is the same at every angle, one value per depth on each side is all there is". The table, row 1: law "any", state "the same at every angle", least information "one value per depth on each side".

*Evidence.* Statement 5 starts from exactly that kind of state ("a start with no other patterns") with a rate that varies with angle, and shows that the averages are not autonomous. They need a memory term, and without it they miss by 0.026. I reran it: from a level start (a₀ = 1, c₀ = 0.2) with k0 = 0.9, k1 = 0.35, De = 0.7, Di = 1.3, the first angular pattern of a is already 0.052 at t = 0.5. A state that is level at one moment stays level only if the law treats every angle the same.

*Fix.* Row 1 and the plain sentence should read "any law that is the same at every angle (linear or not), with a state that is the same at every angle". Then the state stays level, and one value per depth is enough.

### 2. Major: "the amount at the top of each column" is not enough to make the law autonomous, and is not needed "whenever anything flows back"

*Place.* The plain words, item 2. The table, last row. Statement 7: "So the interfacial information is one number per column, the amount at its top".

*Evidence.* (a) Statement 7 works only a two-cell column. There, the top amount together with the total is the whole state of the column, so the statement holds trivially. In a longer column the top amount changes through the cells below it. I took a three-cell column (e = 0.6, k = 0.8) and two starts with the same top amount (0.4) and the same total (1.0): at t = 1 the top amounts are 0.195 and 0.231. So the top amount and the total do not determine their own future. What does is the whole column profile, or the total plus a memory term. (b) `CYLINDER-AND-FOLD.md` statement 8(b) proves that a return which is the same from every depth keeps the column totals autonomous. So the top amount is not needed "whenever anything flows back". It is needed only when the return depends on where in the column the amount sits, for example a return from the top only.

*Fix.* Item 2 and the last table row should say: when the return comes from the top only, the totals need either the column's profile (for two cells, the top amount) or a memory kernel. A return that is the same from every depth needs nothing more (CYLINDER-AND-FOLD 8(b)). Statement 7's "so" sentence should be limited to two cells.

### 3. Major: the "least information" claims hold inside a one-ring toy model, and the sentence that carries them over to the cone is unproved

*Place.* Statement block preamble: "The depth and the laying only change the constants." The plain words "The least information that makes the law autonomous" and the table, which are phrased for the cone and cylinder.

*Evidence.* The model treats a(θ), the outside's value at the interface ring, as a variable that spreads round the ring at its own rate De. Under Archimedes' map, a(θ) is a boundary value of the outside's 3-D field. How it changes depends on the bulk beside it and on the rings at other depths. Likewise, carrying along the inside couples columns at different distances from the centre line, and so different depths. Nothing in the note shows that rings at different depths decouple, and in general they do not, so "only change the constants" is a modelling assumption stated as fact. What does carry over, by the same Fourier argument as statement 3, is this: for any linear law that treats every angle the same, in the bulk and at the interface alike, the angle-averaged fields have a law of their own. But they are averaged fields over (r, D) and the column profiles, not "one value per depth". Similarly, the kernel 8 k1² e^(−(D + 2k0)τ), the continued fraction and the numbers 1.732 and 1.772 belong to the toy model, not to the cone.

*Fix.* Say plainly that statements 3 to 7 are about the one-ring toy model (and the two-cell column). Replace "the depth and the laying only change the constants" with the robust statement above. Word the plain-words answer as "in a model where ...".

### 4. Minor: statement 2's "so ... exactly the pair of angle averages" is a choice, not a consequence

*Evidence.* The step is right for fields that are continuous at the centre line, but for those every pattern other than the average is zero, so "the value is the average" is trivial. If the field jumps, it has no single value at the centre line, and taking the average as "the" reduced value is a convention. It is a natural one, since it is the projection that removes every pattern that jumps, but other choices exist (for example the limit from θ = 0).
*Fix.* Say "the natural reduction (dropping every pattern that jumps) keeps exactly the angle averages".

### 5. Minor: the claim that angle variation "always" slows the exchange is true but has no proof in the note

*Evidence.* The claim is true in the model of statement 6, and the note can add the proof. With equal spreading the difference obeys d′ = (D ∂θθ − 2k(θ)) d, whose operator is symmetric. From a level start, d₀(t) = Σ p_j e^(−μ_j t) with p_j ≥ 0 and Σ p_j μ_j = 2k0. By Jensen's inequality d₀(t) ≥ e^(−2k0 t) at every time, not only for the long-time rate, and the slowest rate is ≤ 2k0 by the Rayleigh quotient. It needs the level start. I also checked 300 random cases with De ≠ Di (k0 in [0.1, 2], k1 ≤ k0/2): the worst value of d₀(t) − e^(−2k0 t) was +1.4 × 10⁻⁸, so the claim held in every case. The check that the note cites (EX-03, mutant ME-c) tests only the sign in one formula.
*Fix.* Add the two-line proof and its conditions: equal spreading, a level start.

### 6. Minor: unstated conditions on the rate and the start

The formula ½[(D + 4k0) − √(D² + 32 k1²)] needs k(θ) ≥ 0, that is k0 ≥ 2|k1|. At k1 = 1.0 (k0 = 0.9, D = 1.1) the exact slowest "rate" is −0.79, so d grows. The memory law with no extra forcing term needs a start with no other patterns. Statement 5 says so, but the plain words and the table do not.

### 7. Minor: the worked case behind 0.026 does not say its start

0.026 depends on the start. I get 0.0265 from (a₀, c₀) = (1, 0.2), which is the start EX-02 uses, but 0.033 from (1, 0) and 0.0033 from (0.5, 0.4). Add "from a₀ = 1, c₀ = 0.2".

### 8. Minor: 1.732 is the truncated root, not the rate

The exact slowest rate (60 modes) is 1.7310. The root of the one-step truncation is 1.7315. The note's "up to k1⁴" covers this, but giving 1.731 for the full law would avoid the reader taking 1.732 for it.

### 9. Minor: what the checks do not test

(a) The fast-spreading test in EX-03 runs only at D = 400. There it cannot tell 2k0 − 8k1²/(D + 2k0) from 2k0 − 8k1²/D: my planted error P6 survived. So 1.772 at D = 1.1 is untested arithmetic. It is right (I get 1.77241), and the "right only when spreading is fast" sentence is right too: Markov's k1² coefficient is 8/(D + 2k0) against the true 8/D. (b) EX-03 compares the claimed rate with *any* eigenvalue of the full law, not with the slowest exchange rate. That is weak, though no wrong rate I planted got through. (c) The kernel is tested at three delays (0, 0.3, 1). (d) Statement 1's "checked on the model: EX-02" checks only that the toy's exchange is antisymmetric. Nothing machine-checks statement 1's geometry or statement 2. Both are by hand, and the note should not suggest otherwise.

### 10. Minor: what the law looks like on the half ball's side, and the cylinder

On the half ball's side, the exchange is a sink spread along a line. An interface element √2 D dθ dD goes to a tube element ε dθ dD, so the flux per unit tube area grows like √2 D/ε. Conservation is unaffected, but this is worth one sentence beside CYLINDER-AND-FOLD statement 7, which gives area ratios only for the dome constructions. Also, Archimedes' map exists only for the cylinder, which W-092 ("No cylinder. No need for it") leaves out of the model. The note does say W-092 is unchanged. The plain-words answer should say once that it is about the cylinder setup asked about, not about the model.

## Leakage, adoption, maps

Nothing is presented as adopted, approved, as Will's theory or as a chosen law. The header and the "does not establish" section say so, and the laws are called examples. Neither map is changed. Statement 1 reads A's image by the direction of approach, which is a reading of the unchanged map. My own check confirms it: ρ = √(r² − D²) → 0 as r → D while θ and D are kept. No application leaks in. The one modelling assumption treated as fact is finding 3.

## Planted errors (in a copy, `scratchpad/refuter3/ve_copy.py`)

| Planted | Result |
|---|---|
| P1 kernel × (1 + k1), wrong at order k1³ | caught (EX-03) |
| P2 memory time D + 2k0 + 0.01 | caught |
| P3 rate shifted by +5 × 10⁻⁴ | caught |
| P4 depth kernel decaying at 2e + k | caught (EX-04) |
| P5 fast rate with D + 4k0 | caught |
| P6 fast rate 2k0 − 8k1²/D | **survived** (finding 9a) |
| P7 rate 2k0 − 8k1²/D in place of the root | caught |
| P8 kernel + 3 k1⁴ constant | survived (allowed by "terms of order k1⁴"; not a defect) |
| P9 depth kernel × 1.001 | caught |

The six mutants in the script are all caught as it reports.

## What I ran

- `verify_exchange.py` at `bf6a69b6`: 4 of 4 checks pass, 6 of 6 planted errors caught, exit 0, under a second.
- My own scripts, written before I read `verify_exchange.py` (`/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-stokes-hermitian-cone-c382c2/fa4dbc12-50bb-4a1c-addf-69a05a54b4f2/scratchpad/refuter3/mine.py`, `mine2.py`, `col3.py`):
  - Statement 1's limit.
  - Statement 4 (0.300, 0.255).
  - The full law in complex Fourier modes (40 modes): conservation to 2 × 10⁻¹³, the plain-law miss 0.0265.
  - The difference chain derived by hand. In cosine modes it is d₀′ = −2k0 d₀ − 2k1 U₁ and U₁′ = −γ₁U₁ − 4k1 d₀ − 2k1 U₂, which confirms the factor 2 at the first mode and 8k1².
  - The continued fraction, derived by hand.
  - The exact slowest rate against the truncated root and the Markov rate at k1 = 0.025 to 1.0.
  - The kernel error ratios: 4.0 per halving.
  - The Jensen bound.
  - Statement 7 numerically (9 × 10⁻⁹).
  - The three-cell counterexample.
- `plant.py` (nine planted errors in a copy).

## What I did not check

- That the request quoted at the top is Will's typed words. No ledger entry for it exists in the repo; only the note and the commit message say "typed".
- `CYLINDER-AND-FOLD.md` beyond reading statements 1, 4, 7 and 8, which were reviewed before (`cylinder-review.md`).
- Cases with De ≠ Di beyond the 300-case random test.
- Laws that are not linear, beyond statement 4's number. The table's "no finite set in general" has no statement or check behind it. It is plausible, since a product of patterns m and n feeds patterns m ± n, but it is unproved.
- No Lean is involved. I ran no repository checks (`make check` and the others).

REVIEW: pass with changes (10 findings: 0 blocking, 3 major, 7 minor)
