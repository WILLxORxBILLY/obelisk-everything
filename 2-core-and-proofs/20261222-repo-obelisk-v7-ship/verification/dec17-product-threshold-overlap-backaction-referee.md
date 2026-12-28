# Referee check: `product-all-n`, the Proper Parity threshold, `Overlap`, `BackAction`

17 December. Read-only. All four targets were copied to scratch and hashed; every script and every Lean compile ran on copies. No `lake` was run. Lean files were compiled with plain single-file `lean -j1` against the v7 libraries as built that morning (06:41 and 07:44). The referee read `four.md` personally; four independent readers took one target each.

Since freezing, only `product-all-n/run_checks.py` and `checks.txt` changed in the live folder; every note checked is identical.

## Verdict

- **`four.md`: no error found.** Inequality (3), equivalently (P), holds on four modes for arbitrary eigenbases and every probability vector, so the sharp factor 2 and rate 4 hold for every even density on four modes.
- **`neighborhood.md`: correct as proved, with one scope overclaim.** The edge inequality, factor 2 and rate 4 hold in every dimension when 0.9·I ≤ dρ ≤ 1.1·I. But "(P) holds" is proved only at the density's own spectrum, not for all probability vectors with those weights.
- **`faces.md`, `extension.md`: no error found.**
- **Proper Parity threshold: no error found in the written theorem.** The Lean file proves ingredients only, which the README says.
- **`Overlap` and `BackAction`: compile with standard axioms and no forbidden tactics; the Lean statements back the notes.** `BackAction`'s deepest conclusions rest on imported modules not audited here.

## 1. `fourth-moment-all-n/product-all-n/`

### `four.md` (n = 4, arbitrary eigenbases)

Re-derived by the referee and by a reader:

- **K(P) for a projection on one block.** It lives on the opposite block as a scalar plus a quadratic. Degree 4 has multiplier zero, and degrees 6 and 8 reduce through the volume word. So in a rotated frame its eigenvalues are the entries of Cᵗx (C the 4-cube adjacency, x the diagonal of P).
- **One mixture for all prefixes.** x lies in the hypersimplex, and Ky Fan sums are convex.
- **Profile table.** Exact enumeration of all 512 subsets (`four.py`, integers only, reproduced).
- **Middle-row coupling.** One uniform variable gives E[uv] = min(α, β), so a single mixture of cube matrices dominates every prefix of M.
- **Summation by parts.** F vanishes on the axes and has positive mixed second derivative, so two-dimensional summation by parts turns prefix domination into ΣMF ≤ mixture of cube sums ≤ H(p).
- **Support faces.** The passage to (P) on every support face is correct.

The class is the whole even algebra, which heat preserves, so rate 4 holds on every orbit. Numerics: prefix excess ≤ 1.6 × 10⁻¹³ over 3,000 bases; ΣΔ/D ≥ 2.00015 and Tr(Nρ ln ρ)/D ≥ 4.0009, approached only at Gaussian states.

### `neighborhood.md` (0.9 ≤ dρ ≤ 1.1, every dimension)

- **Correct.** The window edge inequality, and through `density.md` the sharp factor 2 and rate 4. Heat is unital and positive, so it preserves the window. Equality holds exactly for products in a rotated frame.
- **Scope overclaim (lines 5 and 11).** "The edge inequality and (P) hold if …" and "the same is true for (P) with these weights". In `product.md`, (P) means: fixed weights M, every support face and every positive z, i.e. (3) for all probability vectors. The proof gives (3) only for probability vectors inside the window, hence (P) only on the full support at z in the window (for example z equal to the spectrum). Read literally the sentence would settle the open all-dimension problem, since any pair of parity bases is the eigenbasis pair of some density inside the window. The fix is to restrict the (P) clause.
- **Almost no slack.** The two remainder bounds are 0.7719‖H‖² and 0.770‖H‖² (0.7692 with the exact constant). The method closes only for window half-width below 0.1005; every constant checks, rounded the safe way. The inequality itself has large room: no violation was found at half-widths up to 0.95 (n = 5, 6). So the window is an artifact of the proof.

### `faces.md`, `extension.md`

Proved, for arbitrary eigenbases:

- **Equal-weight faces** (ρ proportional to an even projection of rank R, where (P) reduces to a quantum Harper-type edge bound, crossing weight ≤ (R/2)·log₂R):
  - when R ≥ d/4 or R ≤ 5, in every dimension;
  - every R for n ≤ 6, by exact exhaustive enumeration;
  - d/8 ≤ R ≤ d/4 for n ≤ 8, or in any dimension under stated conditions on the quadratic part.
- **Two-level spectra** (zero counted as a level) whenever the smaller multiplicity is in those ranges, including every two-level spectrum for n ≤ 6. Two positive levels plus zero are explicitly excluded.
- Equal weights for general coefficients is labelled open, correctly.

Every step re-derives, including the 2×3 split behind R ≤ 5. The exact scripts are exhaustive and reproduce. The reader recomputed the key bounds independently, including a brute force over all C(32, 6) subsets. No excess above 2.8 × 10⁻¹⁴ was found for n = 2 to 6.

Context: a quantum cut can beat the classical cube slightly (n = 6, 2×5 cut: 7.000027 against 7), still well below the proved bound.

The recursive step in `extension.md` uses `four.md` as its base case; both are now checked.

### Reproducibility

In an isolated copy `run_checks.py` stops at its hash audit, because its manifest lists files in the parent folder. Every script it runs reproduces its receipt byte for byte when run on its own. The live `run_checks.py` has changed since freezing.

## 2. `minimum-recovery/threshold/` (Proper Parity)

Setting: a hidden word in {0,1}^d is learned from n adaptive questions, each answered falsely with probability p. Δ is the reduction in the best worst-case error from adding one parity question over s coordinates.

| Claim | Written | Lean | Referee's check |
|---|---|---|---|
| Δ > 0 ⇔ 2 ≤ s < d, n ≥ d + 3, (d, n) ≠ (3, 7) | full proof | not stated | re-derived both directions; exact brute force over all strategies at four p for d = 2 (n ≤ 12), 3 (n ≤ 11), 4 (n ≤ 9), spot cases at d = 5; all agree. Δ = 0 at (3, 7); Δ > 0 at (3, 6), (3, 8), (3, 9), (4, 7) |
| First gain p(1 − 2p)(1 − p)^(d+1) | proved | `sharp`: polynomial algebra only | exact match, d = 3, 4, 5 |
| s = d gives zero gain at every horizon | walk-reversal proof | `reversal`: the walk identity for all lengths | proof correct (factor 2 from one extra departure from 0); brute force Δ = 0 in every case |
| Greedy optimality | proved in writing | `exchange`: abstract induction; its four hypotheses not instantiated for the model | hand arguments for the hypotheses are correct |

The Lean file compiles with warnings as errors and standard axioms, with no forbidden tactics. The d = 3 histograms are checked by kernel computation. The README's scope paragraph says correctly that the headline theorem is not in Lean. The risk is only a later citation as "Lean-verified".

Minor: `verify.py` needs Python 3.10 or later (stated in the README; under 3.12 it matches the log); the two recovery-theorem uses are near-trivial and concern the noiseless case only; one construction is called the attainer "precisely" where only "an attainer" is shown. Section 5 (several-question menus) was not checked.

## 3. `odd-routing/Overlap` and `topological-twist/BackAction`

### `Overlap`

The whole 15-module chain compiles with no errors or warnings and standard axioms (some theorems use none).

Every main claim of the note matches a theorem:
- reversibility, and exactly one active source;
- live handoff, continuous sharing, every loan returned;
- 8 transfers per 7 encounters, period 7, the encounter table;
- the parity identity, the recovery criterion, and one bit as the minimum repair.

The finite claims were rebuilt in Python: the 64-entry move table matches Lean's, the inverses hold on all 16³ states, and all 1,024 transfer cases check.

Not in Lean: two counts (39 writes per round; colour alternation over all 8 transfers), both confirmed in Python, and one interpretive sentence.

### `BackAction`

The 79-line file and its 71-module chain compile with standard axioms.

It matches the note on:
- six-probe pass if and only if a common law;
- minimum 16 states if passing, 32 otherwise;
- fewer than six words never suffice;
- the forced-response table and the information-loss theorem;
- the hidden idle bit, the readable-iff-contrasts criterion, and the zero-feedback control.

"Passing forces the quaternion table and C76" comes from imported theorems (`boundary`, `sharp`, `end_iff`). They are kernel-checked, but their meaning was not unfolded in this pass. The name C76 never appears in Lean; the conclusion is `Matches f twist`.

Minor points:
- "arbitrary real multipliers" in the note are rationals in Lean;
- "the extra bit can stay idle" appears only inside a proof;
- the note's "graph" and "cyclic stabilizer" hypotheses have no named Lean counterpart;
- the four-state command-only device is in a separate file that was not compiled;
- the 672/96/576 counts come from a script that was not run.

### Scan

- No `sorry`, `admit`, `native_decide`, axiom declarations, `implemented_by`, `unsafe` or `extern`.
- `decide +kernel` is used on finite statements of up to about a thousand cases.
- Heartbeat and recursion limits are raised widely in the import chains, up to 800 million heartbeats in one upstream module.

## Limits

- Optimizations are multi-start local searches, mostly n ≤ 6.
- The exact certificates were replayed with the authors' code; the readers' own checks are partly floating point.
- `obstruction.md` was only replayed.
- Upstream definitions of the twist chain (`Decorates`, `Blind`, `Gauge`, `boundary`, `sharp`, `end_iff`) were not unfolded. That the registered `twist` is C76 was taken on the repository's naming.
