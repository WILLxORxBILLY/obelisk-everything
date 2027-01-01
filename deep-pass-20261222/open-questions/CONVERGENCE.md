# Convergence to equal weight, worked on as far as it goes (Dec 31; corrected after audit N10; sections 5 and 6 added after Billy's "Try the 5-mark proof")

Agent-written, 2026-12-31 (UTC). Billy: "Force convergence next". This takes the Open item in `../STATE.md` ("Still open: convergence from every start is checked, not proved"), which the sweep (`OPEN-SWEEP.md`) found open in the collection as well. Checks: `../tools/convergence_check.py` (sections 1 to 4) and `../tools/basin_check.py` (sections 5 and 6), logs beside them. Audits: `../audit-20261228/N10.jsonl` on sections 1 to 4 (17 findings: 1 high, 4 medium, 12 low) and `N11.jsonl` on sections 5 and 6 (16 findings: 3 medium, 13 low); all applied here.

**Answered (Dec 31, night round; `../BACKFILL-20261231.md` §8; corrected after audit N14).** The question this page works on was taken up by the collection's framework lane on Dec 27 in `framework-20261223/checks/pending/Settle.lean` on the Codex base (a folder the backfill hashed but never searched for this item; also on `claude/obelisk-framework-walkthrough`; Lean for the ratio steps, the limit on paper), answered in Lean on Dec 30 by `EveryRound.lean` (branch `claude/obelisk-framework-walkthrough`), and answered in writing, with actual counts for both processes, by the entropy lane's Report 37 (Dec 31). The quantity is the largest share ratio between positively compared meanings: every way of making one meaning pairs off with a way of making its partner, the two differing by one positive comparison, so under the share map and in repeat rounds the ratio never rises (in the round process the kept start can raise it for a round), and on connected families told apart by comparison with more than 3 meanings it falls to 1. Given each process's ingredients, both processes reach equal weight from every such start. Its steps are checked here on the deep pass's own processes (`../tools/ratio_potential_check.py`). The sections below stay correct (the basin of §5 and the certificates of §6), but they are no longer the general answer, and §3's search for a monotone quantity missed the restricted ratio.

## The question
- **The share map.** Both the session's round process and repeat rounds approach one map on shares, once new items swamp the old ones. The new share of a meaning m is proportional to the sum, over the positive pairs {p, q} of the family with p + q = m, of the product of their shares.
- **The map is a limit.** That the processes follow it in the limit is the ledger's S6: "A session-supplied approximation: heuristic, checked against the exact process on only two 4-item starts, not proved" (`../PREMISE-LEDGER.md` l.82). (Dec 31, night: derived in the connected regime by Report 37, A.3, written; `../BACKFILL-20261231.md` §8.)
  - Neither process follows it exactly. Repeat rounds keep the old counts, and the round process adds cross terms with older items.
  - One-round deviations shrink fast: on the path of 4 they are 7 × 10^−3, 2 × 10^−4 and 3 × 10^−7 (audit N10).
- **What sections 1 to 4 study is the map itself.** Convergence of the map from every interior share vector would give the processes' convergence only through S6. Section 6 works on the exact processes and does not use S6.
- **The map rests on choices.** It exists only given the session-built processes: the round process with S0 to S6, readings W and I, and premise P2, or repeat rounds with `ENLISTMENT.md` §5's ingredients, both with counts per meaning (S2). None of these is forced.
- **The claim worked on:** from every interior share vector, on every connected family with more than 3 meanings, the shares tend to equal weight. At 3 meanings, unequal shares swing for ever between a split and its reciprocal, and equal shares stay put.

## What the deep pass had
- **Equal weight is a fixed point:** every meaning of a connected family is produced by the same number of pairs (`CONTRACTS.md` §4).
- **On connected families with more than 3 meanings it attracts nearby:** contraction ratios, proved for the full and edges families (`contraction_ratio_check.py`). At 3 meanings the ratio is 1.
- **Convergence along the process's own paths** was seen from every start checked, and four quantities moved toward equal weight along those paths (`monotone_check.py`).
- **From some shares, each of the four moves the wrong way in one step, already at rank 4.**
  - Audit J-13 found this on the elliptic rank-4 set, from largest/smallest ratios of about 8 to 19 (`audit-20261226/J.jsonl`).
  - `two_step_log_check.log` shows it for the sum of logs on both rank-4 families, also over two steps.
  - The two-step sum of logs falls from a ratio of 44 on edges with 9 marks (`region_counterexample_check.py`).

**Nearest prior art, found in the Dec 31 backfill** (`../BACKFILL-20261231.md` §3.4): report-parity (Codex, Dec 28 to 29, `new/report-parity/operation/UNIFORM.md`) gives a hand proof (not checked here) that under an external uniform choice of ready ordered pairs of individual trees, one act at a time, every parity's share tends to 1/K almost surely from every connected start. It is a different, random process; it does not cover the round process or repeat rounds, and it "does not infer the sampling distribution from symmetry". My earlier searches missed it because it says "approaches the same population share". It names its own predecessor: the framework lane's Lincoln session reports a paper claim T2, equally likely positive pairs and equal limiting shares of meanings, with a Lean lemma `Settle.gap_closes` on gross production counts (corrected after audit N12-08; and Dec 31, night: the file is in this clone, on the Codex base, `framework-20261223/checks/pending/Settle.lean`, and its ratio steps are part of the answer, see the note at the top).

## 1. Edges families: the map is "square the matrix, delete the diagonal"
- **The matrix form.** Edges on n marks have the pairs of marks as meanings, with the parity of their overlap as the comparison. Write the shares as a symmetric n × n matrix X: the share of {i, j} goes in places (i, j) and (j, i), with zeros on the diagonal.
  - The pairs producing {i, j} are {i, k} and {k, j}, for every other mark k. So the new share of {i, j} is proportional to the (i, j) entry of X squared.
  - So the map is: square the matrix, set its diagonal to zero, rescale. Checked exactly on random shares, 5 to 8 marks.
  - At n = 4 the pairs are not the meanings: a pair and its complement have the same profile, and the family has 3 meanings.
- **This covers the smallest connected families.** At rank 4 there are two (`3-studies/otherness/Otherness-Actuality/Zoom/Classification.md` l.13, l.17 and l.19):
  - the elliptic set, which is edges on 5 marks;
  - the full family, which is edges on 6 marks, taken modulo the all-ones vector.

  Every connected start of up to 5 items with more than 3 meanings reaches one of them (checked by audit N10). The hyperbolic set at rank 6 is edges on 8 marks.

## 2. Proved, about the share map: on edges families equal weight is the only interior fixed point
**Theorem.** On edges on n marks, with n = 3 or n ≥ 5: if every share is positive and the share map leaves the shares unchanged, then all shares are equal. (At n = 4, the 3-meaning family, its only interior fixed point is also equal weight.)

**Proof.**
- **Setup.**
  - A fixed point means X² minus its diagonal D equals κX for some positive number κ. The diagonal entry D(i, i) is the sum of the squares of row i, which is positive.
  - X has positive entries off the diagonal, so it has a Perron eigenvector v of length 1 with all entries positive: Xv = λv, with λ > 0 a simple eigenvalue.
- **The diagonal is constant.** Then X²v = λ²v, and also X²v = κXv + Dv = κλv + Dv. So Dv = (λ² − κλ)v. Since D is diagonal and every entry of v is positive, every diagonal entry of D equals λ² − κλ. So D is a constant multiple of the identity.
- **Two eigenvalues.** So X² − κX is a constant multiple of the identity, every eigenvalue of X solves the same quadratic equation, and X has at most two distinct eigenvalues. The other eigenvalue θ fills the remaining n − 1 dimensions, so X − θI = (λ − θ)vvᵀ.
- **Equal weight.** The diagonal of X is zero, so θ + (λ − θ)v(i)² = 0 for every i. So all entries of v are equal, and X is a multiple of the all-ones matrix minus the identity: equal weight. ∎

Audit N10 checked every step and found no earlier copy of the theorem in the collection or the deep pass.

**Beyond edges families.** A fixed-point search found only equal weight on the two non-edges families tested, the elliptic set and the full family at rank 6. That is evidence for those two only. The map also has fixed points on the boundary, for example 1/3 on the three pairs of a triangle of marks, or equal shares on the 6 pairs within 4 marks (audit N10).

## 3. Why these quantities do not prove convergence, even on the smallest families
The quantities tried, one step at a time:
- the sum of log shares and the entropy, both largest at equal weight;
- the sum of squares and the largest/smallest ratio, both smallest at equal weight;
- Φ, the largest eigenvalue squared over the sum of all squared eigenvalues.
  - Φ is at most (n − 1)/n, with equality only at equal weight. *Proof:* the other eigenvalues sum to minus the largest, so their squares sum to at least the largest squared over n − 1. Equality needs two eigenvalues, which gives equal weight as in §2.

What happens:
- **From moderately lopsided shares on 5 marks,** each moves away from equal weight in one step: entropy and the sum of logs fall, the sum of squares and the ratio rise, and Φ falls. The largest/smallest ratios run from 3.7 (the ratio) to 54 (the sum of logs). One step leaves the largest share below 0.4, so nothing concentrates (checked exactly, or to 60 digits; the point of audits J-13 and N10).
- **From very lopsided shares on both rank-4 families** (largest/smallest about 5 × 10^8, the edge of the search box), the first four move away from equal weight too. From the sum-of-logs, entropy and sum-of-squares witnesses, one step puts more than 99% of the weight on one meaning (`tools/data/convergence_witnesses.json`).
- **Two-step versions** of all five fail too, and so does P/|x|³, the usual quantity for this kind of map (audit N10). P sums, over the lines {a, b, a + b}, the product of the three shares, and the share map is its normalized gradient.
- **What this does and does not show.** None of these quantities moves toward equal weight at every step, so none of them proves convergence. That says nothing about what a proof needs.

## 4. The turn version, for comparison
- The collection's Redrawing Theorem proves convergence for the turn version on the full family, with full support (`OPEN-SWEEP.md`, item 13).
- One step of its proof is that the sum of the largest k shares never rises, because the turn version is a mixture of rearrangements. Its proof also needs its cut argument ("**1. A cut cannot lose its crossing controllers too quickly.**").
- The adding map is the turn version without the term that keeps an item when its drawn partner is silent (audit N9). Without that term the map is not a mixture of rearrangements, and the largest shares can rise (§3).

## 5. Proved: an explicit basin around equal weight
This section covers every connected family with a ratio below 1, not only 5 marks.

**Setting.**
- F is a connected closed family (a reach that hangs together). Every meaning w of F is the sum of N positive pairs {u, u + w} inside F, and the 2N members of those pairs are exactly the neighbours of w in the comparison graph A on F (each neighbour u lies in exactly one pair, {u, u + w}).
- ρ is the largest |eigenvalue| of A off the all-ones vector, divided by N. This is the deep pass's contraction ratio (`contraction_ratio_check.py`).
- Write the shares as x_w = e^(e_w)/Z with the e_w summing to 0 (centred log-shares), and |e| for the Euclidean length.

**Lemma.** One step of the share map takes e to e′ with |e′| ≤ ρ|e| + √(N/2)·|e|².

**Proof.**
- **Split the new log-share.** Before centring, the new log-share of w is log Σ_j exp(s_j), where s_j = e_u + e_v runs over the N pairs {u, v} of w. This equals log N + (the mean of the s_j) + R_w, where R_w = log(mean of exp(s_j − mean)). By Jensen, R_w ≥ 0.
- **The linear part.** The mean of the s_j is (1/N)(Ae)_w, because each neighbour of w lies in exactly one pair. A has constant row sums, so Ae is already centred, and |(1/N)Ae| ≤ ρ|e|.
- **The remainder.**
  - By Hoeffding's lemma, R_w ≤ (max_j s_j − min_j s_j)²/8.
  - Two different pairs have four different members, so by Cauchy–Schwarz max − min ≤ 2|e_nb(w)|, where e_nb(w) keeps only the entries of the neighbours of w. So R_w ≤ |e_nb(w)|²/2.
  - Every meaning is a neighbour of exactly 2N meanings. So Σ_w R_w² ≤ (1/4)·max_w |e_nb(w)|²·Σ_w |e_nb(w)|² ≤ (1/4)·|e|²·2N|e|², and |R| ≤ √(N/2)·|e|².
- **Centring.** Centring is an orthogonal projection, so it does not lengthen R. So |e′| ≤ ρ|e| + √(N/2)|e|². ∎

**The basin.** Let r* = √2(1 − ρ)/√N. If |e| < r*, the factor q = ρ + √(N/2)|e| is below 1. Then |e| shrinks at every step, so q shrinks too, and the shares tend to equal weight at least geometrically. At 3 meanings ρ = 1, and there is no basin.

**Values** (`basin_check.py`, exact; for each family the comparison graph is strongly regular with integer eigenvalues):

| Family | Meanings | N | ρ | r* |
|---|---|---|---|---|
| edges on 5 marks (the elliptic set at rank 4) | 10 | 3 | 2/3 | 0.272 |
| full family at rank 4 (edges on 6 marks) | 15 | 4 | 1/2 | 0.354 |
| edges on 7 marks | 21 | 5 | 3/5 | 0.253 |
| hyperbolic set at rank 6 (edges on 8 marks) | 28 | 6 | 2/3 | 0.192 |
| elliptic set at rank 6 | 36 | 10 | 2/5 | 0.268 |
| edges on 9 marks | 36 | 7 | 5/7 | 0.153 |
| full family at rank 6 | 63 | 16 | 1/4 | 0.265 |

**The ball is small.** For example, on 10 meanings it holds every share vector whose shares all lie within a factor e^0.086 ≈ 1.09 of their geometric mean, and some others.
- Before this, the deep pass had attraction near equal weight only in linear form (the contraction ratios).
- It also had a search that found no widening double step where the geometric mean of the shares is at least about 55% of the equal share (`two_step_region_check.py`, MEASURE l.291), which is not a proof.
- No explicit basin, with a stated radius, was found in the collection, the deep pass or the 22 Codex research branches of Dec 28 to 31 (`research/*`, `codex/*` in this repository). The deep pass had only that some neighbourhood attracts, from the contraction ratios. Searched for "basin", "Hoeffding", "log-sum-exp", "Lyapunov", "region of attraction", "centred log", "log-ratio" and statements of convergence to the uniform law. The collection's convergence proofs are for the turn version and for a map that averages permutations (`Grand150/src/9` l.10006; audit N11).

## 6. Proved: both processes converge from every census start whose reach hangs together and has more than 3 meanings, without S6
**Both processes, written exactly.**
- **The round process** (S0 to S5; readings W and I; premise P2; the recursion of `whole_fibre_check.py`'s run(), one trace per pair). The newest items D obey D′ = Q(D) + Bil(C, D), where C counts all older items and Bil(C, D)_w sums C_u·D_v + C_v·D_u over the pairs {u, v} of w. This was checked against `whole_fibre_check.py`'s own run() (taken from the file with ast), exactly, for 8 rounds on all 149 census starts, and by audit N11 for 12 rounds on all 202 starts.
- **Repeat rounds** (`ENLISTMENT.md` §5's ingredients). All items c obey c′ = c + Q(c). This was checked against `enlistment_check.py`'s own repeat_rounds() for 8 rounds on all 126 census starts, and by audit N11 for 12 rounds.
- So each process is the share map plus a nonnegative extra term: Bil(C, D) in the round process, c itself in repeat rounds. Weights are counts per meaning (S2) in both.

**The perturbed Lemma.**
- In centred log-shares, e′ = G(e) + (the centred δ), where 0 ≤ δ_w ≤ (extra term)_w / Q_w ≤ ε·κ(|e|). Here:
  - ε = |C|/|D| in the round process, or 1/|c| in repeat rounds;
  - κ(r) = (M/N)·e^(2√2·r), from max share/(min share)² ≤ M·e^(2√2|e|).
  - Here |C|, |D| and |c| are total counts (sums over meanings), shares sum to 1, and |Q(y)| is the total of Q(y). Only |e| is a Euclidean length.
- So |e′| ≤ ρ|e| + √(N/2)|e|² + √M·κ(|e|)·ε.
- Fix r₁ = 0.9 r*, q₁ = ρ + √(N/2)·r₁, λ(r) = (N/M)·e^(−2√2·r) (then |Q(y)| ≥ λ(|e|)·|y|²), and ε̄ = (1 − q₁)·r₁/(√M·κ(r₁)).
- **The conditions at a round T:**
  - round process: |e_T| ≤ r₁, ε_T ≤ min(ε̄, 1), and λ(r₁)·|D_T| ≥ 2/min(ε̄, 1);
  - repeat rounds: |e_T| ≤ r₁ and ε_T ≤ min(ε̄, λ(r₁)).
- **Why they are enough.**
  - If |e_t| ≤ r₁ and ε_t ≤ ε̄, then |e_{t+1}| ≤ q₁|e_t| + √M·κ(r₁)·ε_t ≤ q₁r₁ + (1 − q₁)r₁ = r₁.
  - Round process: |D_{t+1}| ≥ |Q(D_t)| ≥ λ(r₁)|D_t|². So ε_{t+1} = (|C_t| + |D_t|)/|D_{t+1}| ≤ (1 + ε_t)/(λ(r₁)|D_t|) ≤ min(ε̄, 1), and λ(r₁)|D_{t+1}| ≥ (λ(r₁)|D_t|)² ≥ 2/min(ε̄, 1).
  - Repeat rounds: ε_{t+1} < ε_t²/λ(r₁) ≤ ε_t.
  - So the conditions hold at every later round, the counts grow doubly exponentially, and ε_t → 0. Then |e_{t+1}| ≤ q₁|e_t| + √M·κ(r₁)·ε_t gives |e_t| → 0.

**The certificates** (`basin_check.py`: exact integer counts, then interval arithmetic with outward rounding once counts pass 2000 bits; the last comparisons are made in interval arithmetic too, at 80 digits).

| Census | Starts | Certified | Round of certification |
|---|---|---|---|
| round process, reach hangs together, more than 3 meanings (MEASURE's 65 + 41 + 11 + 32) | 149 | 149 | 5 to 9 |
| repeat rounds, connected start graph, more than 3 meanings (ENLISTMENT's 126) | 126 | 126 | 3 to 9 |
| starts with twins: each round-process census start in turn, each item repeated 1 to 10^k times (k = 1 to 6, random, fixed seed; at least one item repeated; 10 to 4,260,386 items), both processes | 600 | 600 | up to 60 |

For repeat rounds on starts with twins, items of the zero meaning, which never pair and are never made, are left out. (Corrected after audit N11: an earlier draw allowed k = 0, which repeats census starts.)

- **Twins are starts.** An item with the same neighbours as another, and not compared with it, has the same meaning, and the reach does not change. This was checked by building the twin as a graph on one more item, for all 149 starts.
- **Lopsided starts take longer.** The round of certification grows with lopsidedness: up to 9 rounds without twins (the censuses), and up to 60 rounds at multiplicities up to 10^6. `far_region_check.py` had already found this for the map: steps grow with the starting spread.
- **So convergence to equal weight is proved, given each process, for every start of both censuses and for the 600 starts with twins** (1,475 certificates: 149 + 126 + 2 × 600).
  - What converges: in the round process, the newest items' shares, and so the shares of all items, since older items become a vanishing fraction; in repeat rounds, the shares of all items.
  - Every certificate round is at most 9. So the censuses' own computations (the share map run from round 11 or later in `whole_fibre_check.py`, and from round 10 in `enlistment_check.py`) start inside the basin of section 5, and are covered too.
  - The proof runs the exact process up to the certificate round and bounds its deviation from the share map at every later round, so it does not use S6. Each process rests on its named ingredients; none of them is forced.

## Verdict
- **Proved, about the share map:**
  - on every edges family (n = 3 or n ≥ 5), which includes both connected families at rank 4, the only interior fixed point is equal weight (section 2);
  - on every connected family whose ratio ρ is below 1 and whose pairs are as in section 5, every share vector within r* of equal weight, in centred log-shares, tends to equal weight (section 5; constants checked for the seven families in the table).
- **Proved (computer-checked) about the processes, given each process's ingredients:**
  - the round process: S0 to S5, readings W and I, premise P2;
  - repeat rounds: `ENLISTMENT.md` §5's list;
  - both: counts per meaning (S2).

  None of these is forced. From all 149 starts of the round-process census, all 126 of the repeat-rounds census, and 600 starts with twins, the shares tend to equal weight (section 6). The proof does not use S6. Over the census fibre, given the round process, "ends at equal weight, given the reach hangs together and has more than 3 meanings" was ForcedTrue on checks; it is now ForcedTrue with a proof for each start.
- **Checked, not proved:**
  - convergence from random larger tables (the deep pass);
  - a unique interior fixed point on the elliptic set and the full family at rank 6.
- **Answered (Dec 31, night; `../BACKFILL-20261231.md` §8):** convergence from every start whose reach is connected, told apart by comparison and has more than 3 meanings, for both processes, and of the share map on every such family.

  Before that answer this entry read "Open (not proved)": convergence from every start, of any size, and convergence of the share map from every interior share vector on every connected family with more than 3 meanings; nothing found here refuted either. On 5 marks (the 10-meaning family) this page proved the basin |e| < 0.272 (section 5), and convergence of both processes from the 65 round-process and 48 repeat-rounds census starts on that family and from their starts with twins (section 6).
- **What remains for a proof (superseded Dec 31, night).**
  - For each single start, convergence can now be confirmed in finitely many rounds if it holds: run the process exactly until the certificate holds. If some start did not converge, the run would never stop. So this confirms convergence; it does not decide it.
  - What is missing is an argument that covers all starts at once, far from equal weight. The orbit must reach the basin; it must not drift to the boundary or settle into another cycle or recurring set.
  - The max-plus skeleton alone does not pull the shares in (`far_region_check.py`). So such an argument has to use the smaller terms the skeleton drops (my reading, as in `far_region_check.py`: the count of contributing pairs).

## Limits
- Sections 1 to 4 are about the share map, the processes' limit only through S6, a session heuristic. Sections 5 and 6 do not use S6.
- The Lemma needs ρ < 1 and the pair structure of section 5. These were checked for the seven families in the table and for every census reach.
- The certificates use exact integers and mpmath interval arithmetic. Audit N11 recomputed them in another formulation (normalized shares and log-totals, mpmath at 60 digits) and found the same round of certification for every start. They were not checked in a second library.
- The fixed-point search and the witness searches of sections 2 and 3 are numerical; the witnesses are then checked exactly, or to 60 digits.
- The uniqueness proof covers edges families only.
