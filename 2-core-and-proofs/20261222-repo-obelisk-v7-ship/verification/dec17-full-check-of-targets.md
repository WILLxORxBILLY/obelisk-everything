# Full check of what to target, Dec 17 (about 03:30)

Eleven independent readers. Three searched the literature, two checked every paper an adviser (Gemini) cited against the paper and against the repository, three refereed mathematics in the repository, one audited the Lean code, one read the latest sessions, and one mapped the whole body of work from the review files. Every referee is an AI agent. No human specialist has read anything. None of the Dec 16–17 mathematics is in the Lean registry.

## Verdict by target

| Target | What is checked | What is open or wrong | Standing |
|---|---|---|---|
| Constant-1 entropy inequality on even fermionic elements | Six modes re-derived by two readers. Seven modes: no degree-four part; degree ≤ 4; two further degree families. All n: degree ≤ 4; bounded largest eigenvalue. Three literature searches found nothing in print. Optimisation on 5 to 13 generators found no violation of the remaining odd inequality | All n. Gross 1972 and 1975 unread after two attempts. One error found in `stationary-heat` (below) | First target |
| C68 (Wyner common information, noisy parity) | Kernel-checked Lean. Two literature searches: not in print for n ≥ 3 | The draft states uniqueness of the transition point; Lean proves existence only. No stated open problem asks for it | Ready after that fix |
| 64-against-128 dimension separation | The gap theorem in `Contract.md` re-derived step by step: correct. Both constructions and both lower bounds recomputed independently | One constructed instance, a factor of two. Zero-error and finite-dimension assumptions | Real, small |
| Stabilizer ceiling 16.83% against 23.80% | Both numbers recomputed. Constants not found in print | Written deductions. Mechanism known | Real, small |
| Fusion tables for Q8 × C2 with the degree-four twist | The class is kernel-checked non-zero and trivial on abelian subsets. The formula paper (arXiv 2611.40806) exists and has no such example | Nobody has computed whether the twist changes any table | Concrete next computation |
| Lean "3+1D sandwich" as described by the adviser | Nothing of that description exists in the code | No 2-category in Lean; no link from the twist to an index; the cone statement is open with ten failed routes | Not a near target |
| The adviser's twelve "collisions" with 2025–2026 open problems | All but one paper exists | None is a case where the repository directly advances a stated open problem | Not targets |

## What the entropy inequality would give, if proved for all n

- A norm bound of order n^(q/4) for every even-degree-q Majorana polynomial, uniform in n and q, within a factor about 1.085^q of the value Hastings and O'Donnell conjecture (arXiv 2110.10701, Conjecture 4.13). Carlen–Lieb's constant gives only the trivial n^(q/2). The asymptotic form is already proved (Linz 2402.05818; Anschuetz et al. 2408.15699) for n large relative to q; a bound uniform in both was not found. It would not prove the conjecture itself.
- Relative-entropy decay at rate 4 for every parity-preserving state under the fermionic heat flow, against the known rate 2. Rate 4 is optimal.
- The Majorana memory constant bound moves from 1.91227 to 1/ln 2 = 1.4427.
- It does not affect the SYK papers opened: they use hypercontractivity over the random couplings.
- Nearest prior result to cite: Królak 2010, a halved constant on a different sector (one generator, non-self-adjoint).

## Errors and corrections found in this check

1. **`research/v7/stationary-heat/README.md` (commit `3fd8f533`), section 3.** The branch for p ≥ 1/4 asserts r²/4 ≤ u^(4/3). False: at p = 1/4 the two sides are 0.578 and 0.397. The correct exponent is 2/3, which changes the threshold from below 4 to 5.67. The pointwise claim Q ≥ 0 is unproved for n = 4 and 5 in a window above p = 1/4. The checker's final assertion certifies the wrong constant. The entropy inequality on the family is unaffected. It looks repairable (ranges overlap in floating point).
2. **The adviser's 02:41 prompt.** One of its two routes, a helper fourth-moment inequality, fails at ten generators with ratio 1.08 on a commuting element (one reader's in-memory calculation, not saved; the adviser's own saved tests show the ratio climbing 0.667, 0.823, 0.955).
3. **`THEORY.md` line 1259** tags the "3K gates against 2^(3K) cosets" statement as new. Both counts are standard for a quadratic form equivalent to inner product. The matching 3K upper bound is prose; Lean has a 3K lower bound and an 8K circuit.
4. **`verify_gap.py`** ends by printing "Exact unrestricted 64. Exact central 128." It checks constructions and ranks only. The harvest ledger recorded that line as a pass.
5. **C68 draft:** uniqueness stated, existence proved.

## Why the adviser's larger programmes do not hold as stated

- **"Exponential compression" is impossible in the memory-dimension model.** From the file's own bounds, a central device never needs more than twice the qubits of an unrestricted one. Only one factor of two is in hand.
- **NP-hardness:** "rank ≤ 2 iff 3-colourable" is true and is Peeters' 1996 argument. It does not make the minimum central dimension hard without a reduction that does not exist yet.
- **The "index jump":** in the formula paper the natural dimension of these 2-categories does not depend on the twist, so a dimension-type index cannot see the anomaly.
- **The four-rung hierarchy:** no file states it, "rung" and "probe" are undefined, and the stabilizer and 64-against-128 results use ordinary qubits and spin directions, so they do not belong on a fermionic rung.
- **"0 findings":** the index used (Emergent Mind) extracts problem statements from arXiv in its own wording; a finding is an unreviewed user post. In the sample checked it was faithful once, wrong about the paper once and misattributed once.

## Real open questions in print that the small results touch

- Zamora, arXiv 2611.26705: whether magic gives only a constant-factor advantage "for non-Pauli measurements is an open question". The stabilizer ceiling supplies an exact ceiling and a point above it.
- Frembs, arXiv 2609.16490: how Pauli solutions relate to arbitrary solutions of binary constraint systems is delimited, not closed. The 64-against-128 instance would be a first quantitative gap, if it fits that framework.
- Budroni et al., arXiv 2102.13036: minimal memory to simulate contextuality. The 16-state minimum is an exact answer for a different, smaller table.

## Known results to credit

Essential cohomology and Q8 × Z/2 (Adem–Karagueuzian 1997); anomalies undetected by proper subgroups in degree three (Yu, arXiv 2105.02231); the orthoplex bound for the d(d+1) threshold; Peeters 1996; Barrington 1989; the Yu–Oh set.

## Limits of this check

- The digest of side sessions for 01:46 to 02:20 was overwritten during the check; those sessions were reconstructed from their files and commits, without their prompts or final answers.
- Not refereed: the Twenty-Four Dimension Theorem; section 4 of `linear-cubic.tex` (thin margins); the borrowed step in `thirteen-odd` section 3c.
- Gross 1972 and 1975, Peeters 1996, Samorodnitsky 2008 and Kiukas–McNulty–Pellonpää 2022 were not opened in this check.
