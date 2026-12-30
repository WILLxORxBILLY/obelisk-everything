# What is forced: Obelisk words as Finster spacetime points

Agent-written, 2026-12-26. Second pass, after `FINSTER.md`. It takes the open questions from that report and puts each one through the Obelisk algorithm.

**Labels.** [Lean] = a theorem in `Forced.lean` or in the first file, `FinsterBridge.lean`. [paper] = my own argument by hand, not machine-checked. [script] = a numerical check, not a proof. [source] = stated in a cited paper.

## Results

1. **The radius is forced.** The first report said that τ is supplied. Two demands fix it at τ² = 2: the record must show which words are other, and the words must have least action. Below 2 the first demand fails. Above 2 the second fails.
2. **The two-cell question is answered: yes.** At τ² = 2, the ten signed words of five mutually other words have the least action of all points with those eigenvalues.
3. **The words are forced.** At that radius, for one and two cells, the *only* least-action sets are full sets of mutually other words, with their opposites and equal weights. I start from arbitrary matrices. Words come out.
4. **This stops at two cells.** With these points, the general lower limit can be reached only for one or two cells. Two cells is spin dimension 2, the case Finster uses for Dirac particles.
5. **The clash of roles is gone at τ² = 2.** On both sides, timelike pairs commute, and pairs that do not commute sit on the light cone. This is a match of pattern, not a theorem.
6. **What is still supplied:** Finster's action, the complex space of dimension 2n, the fixed trace, and the eigenvalues. For two cells the numbers suggest that the eigenvalues are forced too. That is not proved.

None of this derives physics. It concerns small, finite cases of Finster's principle.

---

## Setup

A word P becomes the point x = 1 + τP. For k cells the space is ℂ^{2n} with n = 2^{k−1}. Two points have closed chain xy. If all its eigenvalues have the same size, the pair is spacelike and the action L is 0. If they are real and differ in size, the pair is timelike.

**One exception, everywhere below.** P and −P commute, but that pair is spacelike. So B is always read up to the sign of a word.

**The form 1 + τP is not a free choice** [paper]. Since P² = 1, everything you can build from P alone is α + βP. The fixed trace sets α. Only the radius τ = β/α is left.

---

## Question 1. Is the radius forced?

| Algorithm step | Result |
|---|---|
| Admissible | Points 1 + τP, any τ ≥ 1 |
| Record | The causal class of each pair |
| Required | B: are the two words silent or other? |
| Collision | For τ² < 2, an other pair is timelike. A silent pair is timelike too. The record is the same and B differs. [Lean: `other_timelike`] |
| Repair | τ² ≥ 2. Then every other pair is spacelike. [Lean: `other_spacelike`, `other_critical`] |
| Next demand | The words must have least action |
| Collision | For every τ² > 2, split one word into two halves and tilt them apart. Their costs with all other words stay 0. Their cost with each other drops. The words lose. [Lean: `words_lose`] |
| Forced | **τ² = 2** is the only radius left, for any number of cells. That the words really are least there is proved for one and two cells (Question 2) |

Check by search, one cell [script]:

| τ² | Best found | The six words |
|---|---|---|
| 1.8 | 2.8800 | 2.8800 |
| 2.0 | 2.6667 | 2.6667 |
| 2.1 | 2.7810 | 2.8000 |
| 2.5 | 2.8696 | 3.3333 |
| 3.0 | 2.6667 | 4.0000 |

**A second route gives the same number.** Compare the words only with themselves at other radii τ² ≥ 1. Their action is least at τ² = 2 [Lean: `radius_forced`]. For more than three mutually other words nothing ties [Lean: `radius_unique`]. For exactly three words, τ² = 1 ties.

**Where the force comes from.** The first demand is a choice of record. If the record is the *value* of L and not the causal class, B can be read at every radius [paper]. So the radius is forced *for the causal record*.

---

## Question 2. Are the ten words least on two cells?

**Yes, and one bound covers every n.** Take any finite set of points 1 + √2·U, where U is Hermitian, U² = 1 and tr U = 0 on ℂ^{2n}, with any weights. Then

**action ≥ 8n / (2n + 1).** [Lean: `least_action`]

The value of 2n + 1 mutually other words with their opposites is exactly 8n/(2n + 1) [Lean: `words_value`].

| Cells | n | Mutually other words | Their action | Lower limit | Reached? |
|---|---|---|---|---|---|
| 1 | 1 | 3 | 2.6667 | 2.6667 | yes |
| 2 | 2 | 5 | 3.2000 | 3.2000 | **yes** |
| 3 | 4 | 7 | 4.5714 | 3.5556 | no |
| 4 | 8 | 9 | 7.1111 | 3.7647 | no |

**How the proof works.** A pair U, V has n angles, with cosines c₁…c_n. L is a function of these cosines. I found a quadratic expression that is never above L. Its average over all pairs has a floor, by one Cauchy–Schwarz step. The floor is the bound.

**What Lean does not check.** Lean takes the cosines as given, through two trace identities. The fact that any such pair has them is the standard two-projection theorem. I used it on paper, and compared both sides on 800 random pairs (largest difference 10⁻¹²) [script].

**The boundedness term no longer blocks this.** Finster's full principle adds κ·(Σ|λ|)². With the eigenvalues fixed, the same bound and the same words hold for every 0 ≤ κ ≤ 1 + 1/(2n) [Lean: same theorem].

---

## Question 3. Must the least-action set be words?

**Yes, for one and two cells at τ² = 2, with the eigenvalues fixed** [paper, with the key step in Lean: `rigid`]. If the bound is reached:

1. In each pair, all n cosines are equal, and the common value is −1 or at least 0.
2. The weighted average of the points U is zero.
3. Then each U comes with its opposite, and every cosine is 0, 1 or −1. [Lean: `rigid`]
4. Cosine 0 means UV = −VU. So the points are mutually other, with opposites.
5. The bound then needs 2n + 1 of them, all with the same weight.

So the set is unique, up to a change of basis. Equal weights are forced too. That agrees with step 46, where the only weighting that respects the comparison is uniform.

**Why only one and two cells.** The space ℂ^{2n} holds 2n + 1 mutually other involutions only if 2ⁿ divides 2n [standard fact, used on paper]. That leaves n = 1 and n = 2 [Lean: `only_one_and_two`].

**Three cells: open.** The words have 4.5714. My 32 searches with 14 to 20 points found nothing lower; the best was 4.5716. But the proved limit is 3.5556, and a stronger method of the same kind (linear programming, up to degree 6) gives only 3.5912 [script]. So there is no proof either way.

---

## Question 4. Can the eigenvalues be free?

So far the eigenvalues were fixed at 1 ± τ. Now let them vary, with the trace fixed and the multiplier κ present.

**One cell: no.** The words at τ² = 1 have the same action at κ = 0 and less for every κ > 0 [paper]. So on one cell the radius needs the causal record of Question 1.

> **Update, later the same day.** For points 1 + τU with every radius free, this is now proved for 1/7 ≤ κ ≤ 1/6. See `FREE.md`. The case of four different eigenvalues is still open.

**Two cells: the action itself appears to choose τ² = 2** [script, conjecture].

- The words at τ² = 2 have action 3.2 + 28.8κ. At τ² = 1 they have 4.8 + 19.2κ. The two are equal at κ = 1/6.
- I searched points a + b·Γ with all radii and weights free. At κ = 0.035, 0.05, 0.07 and 0.1 the best result was the words' value to four digits. Every τ² came out as 2.0. I had not put 2 in.
- I also tested the condition for a minimum against every admissible 4×4 point, with free eigenvalues. It holds at κ = 0.03, 0.05, 0.08, 0.12 and 0.16.
- It fails at κ = 0 and 0.01. At κ = 0.02 the search found 3.587, below the words' 3.776. So the window is about 0.03 < κ < 1/6.

> **Correction, 2026-12-30.** The lower end is not 0.03. A set of sixteen points has less action for every κ below 7/172 ≈ 0.0407. My search missed it. See `TWELVE.md`. The same holds for the window in the table below.

**Status.** This is a supported conjecture. Searches over all points at once got stuck, so they are weak evidence. The minimum repair is one supplied number: κ in that window.

---

## Question 5. Are the roles really reversed?

The first report said that they are: for Finster spacelike pairs are inert, while in Obelisk other pairs are the active ones. That mixed two questions, "does the pair add to the action?" and "does one move the other?". The second question is the one that matches B, and Finster has an answer to it.

| | Finster, as the regularization goes to 0 [source: arXiv:2004.11785] | Words at τ² = 2 |
|---|---|---|
| Timelike | A point's operator commutes with those in its open future, up to a vanishing error (Theorem 5.2) | Silent pairs. They commute exactly |
| Light cone | Expected not to vanish: "an explicit example is the commutator … if z and z̃ are lightlike separated" (remark ii) | Other pairs. They do not commute |

**Why other pairs are on the light cone at τ² = 2** [paper]. The closed chain has the single eigenvalue 1, but it is not the identity: (xy − 1)² = 0 and xy ≠ 1. This is the exact border between timelike and spacelike. Tilt the two points toward each other by any amount and L becomes positive.

**Verdict.** At τ² = 2 the assignments agree. Above 2, other pairs are strictly spacelike and still do not commute, and this agreement is lost. The table compares a finite model with a continuum limit. It is a match of pattern, not a theorem that joins them.

---

## Question 6. Does "every positive comparison fires" give Finster's gauge algebra?

I read "fires" as: if two words are other, their product is added as a new word. Start from the 2k + 1 mutually other words and fire everything.

| Cells | Start | After firing | All words |
|---|---|---|---|
| 1 | 3 | 3 | 3 |
| 2 | 5 | **15** | 15 |
| 3 | 7 | 28 | 63 |
| 4 | 9 | 45 | 255 |

It closes in one step [Lean: `firing_closed`; counts by script]. The counts are the dimensions of so(2k + 2) for two cells or more.

**Exact contact on two cells.** The 15 words span su(4). Finster and Gresnigt build the same space from five mutually anticommuting matrices and get "spin(6) ≃ su(4)", with gauge group U(1) × SU(4) [source: arXiv:2609.24888, §5.4.1].

**Limits.**
- This is not the Standard Model group U(1) × SU(2) × SU(3).
- The general pattern is known mathematics: "Full classification of Pauli Lie algebras", arXiv:2408.00081.
- Firing and least action agree only on one cell. On two cells, firing takes the set from 5 words to 15 and raises the action from 3.2 to 9.0667 [script]. So the two rules pull in different directions. Neither one implies the other.

---

## Step 6. Repeat after composition

Adding a cell turns the 2k + 1 words into {X, Z} plus Y ⊗ (each old word). That adds two each time: 3, 5, 7, 9 [paper]. The words' action per n is 8/(2k + 1), and it falls. The lower limit per n is 8/(2n + 1), and it falls much faster, because n doubles with each cell. They meet at one and two cells and then separate for good. **Composition is what breaks the match.**

---

## Forced and supplied

| Item | First report | Now |
|---|---|---|
| Form 1 + τP | "natural" | Forced by P² = 1 and the trace [paper] |
| Radius τ² = 2 | Supplied | Forced by the causal record and least action [Lean; one and two cells] |
| Two cells least | Open | Yes, eigenvalues fixed [Lean + standard fact] |
| Uniqueness | Open | Yes for one and two cells [paper + Lean] |
| Equal weights | Not discussed for general points | Forced for one and two cells [paper] |
| Boundedness term | Not treated | Included, eigenvalues fixed [Lean] |
| Roles | Reversed | Agree at τ² = 2; pattern match |
| Eigenvalues on two cells | Supplied | Conjecture: forced for about 0.03 < κ < 1/6 [script] |
| Finster's action | Supplied | **Still supplied** |
| Complex space of dimension 2n | Supplied | **Still supplied** |
| Fixed trace | Supplied | **Still supplied** |

## Next irreducible reduction

1. **Prove the free-eigenvalue case on two cells.** Then only κ is supplied, not the radius. This is the best next target.
2. **Settle three cells.** Find one set below 4.5714, or a stronger lower limit.
3. **Attack the action itself.** Nothing here explains why the quantity to minimize is Finster's L. It is the largest supplied item left.

---

## Checks

- `Forced.lean`: 24 theorems, Lean 4.15.0 with Mathlib. Exit code 0, no `sorry`, only the three standard axioms. The file lists its two paper-only steps at the top.
- `check_forced.py`: recomputes the angle formula, the action table and the radius table in about 30 seconds. Its short searches stop slightly above the values in the radius table, which come from longer runs.
- The searches in Questions 3 and 4 come from separate scripts in the `py` folder.
- I have not looked for earlier proofs of the 8n/(2n + 1) bound beyond the papers in the first report. I do not claim that it is new.
- The repository is unchanged.

## Sources

- F. Finster, J. Fröhlich, M. Oppio, C. F. Paganini, "Causal Fermion Systems and the ETH Approach to Quantum Theory", arXiv:2004.11785.
- F. Finster, N. G. Gresnigt, "Constraints for Physical Gauge Groups Coming from the Causal Action Principle", arXiv:2609.24888.
- G. Aguilar, S. Cichy, J. Eisert, L. Bittel, "Full classification of Pauli Lie algebras", arXiv:2408.00081.
- The definitions of F, L and the constraints are cited in `FINSTER.md`.
