# Register update for candidates C001 to C003, C007 to C009 and C017 to C018, and one new candidate

Agent-written, 2027-01-01 (UTC). This updates seven entries of the 137-headline register at `2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md` (by the Codex coordinating lane, 31 December) and adds one entry, X01. Each entry gives the exact source, what an independent check found, countermodels, originality, and the open obligations.

The Dec 31 register lists only the overlap with the paper that posed each question. The Dec 20 frontier audit and the Dec 21 Portfolio (`4-outside-problems/20261222-repo-obelisk-research-20261220/`, `frontier-audit-20261220/` and `conversation/Portfolio.md`, both agent-written on those days) had already found priority collisions for two of the three papers. The Dec 31 register does not carry them. Those earlier verdicts are treated here as leads to check, not as evidence, because they come from the same family of sessions.

Status words: *superseded* (a public result covers the claim and predates it); *known* (the claim is in prior work); *known kind* (the method or form is standard, the instance may be new); *new as far as checked* (not found in the works listed); *open*. Evidence roles: written proof (whose), our script check (this folder), Lean (reported by the source; not rebuilt here), native `.obl` (none for all three papers).

---

## C001 to C003. 24-cell contextuality (Dec 19, paper 01)

**Source.** `d92abba42:4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-01-24cell-contextuality/main.tex`: Theorem 1 at line 40 (preparation and universal threshold λ* = 1/2, pair-mixture equivalences spanning 19 dimensions, an 8-ontic-state model, |Λ| ≥ 8 at λ = 1/2); Theorem 2 at line 53 (measurement noncontextuality at λ = 1 with 8 ontic states, no outcome-deterministic model); Theorem 3 at line 61 (frame hierarchy {1, 3/4, 2/3, 1/2}, the two-qubit lift (I + λ v·e)/4 with e = (XX, YX, ZX, IY), robustness of magic max(1, 2λ), parity-oblivious multiplexing (2 + λ)/4 > 5/8 iff λ > 1/2). The question came from Hance, arXiv 2609.10078.

**Earlier verdict (lead).** Dec 21 Portfolio, `conversation/Portfolio.md:343`: "The full preparation threshold had already been publicly proved in October. The smaller hidden-state realization remains potentially valuable." Also line 138.

**Independent check.** Pending (dossier `c24cell/`).

---

## C007 to C009. Fermionic multi-entropy (Dec 19, paper 03)

**Source.** `d92abba42:.../paper-03-fermionic-multi-entropy/main.tex`: Theorem 1 at line 40 (determinant formula); Theorem 2 at line 52 (rational witnesses, non-vanishing in every partition and both parity sectors); Theorem 3 at line 61 (the (1,1,1) closed form, sharp bounds, zero locus, purity collision); Theorem 4 at line 70 (reduction and sharp bounds when one party has one mode); Theorem 5 at line 78 (a non-Gaussian negative witness; GM₃ of both signs). The question came from Camargo and Nishida, arXiv 2609.30754, §6.

**Earlier verdict (lead).** Dec 20 frontier audit, `frontier-audit-20261220/field/M12.md:3`: "The finite-mode witness is correct and answers the literal question in Camargo–Nishida §6, but the equal W calculation predates that question." It credits the W value to Gadde, Krishna and Sharma (arXiv 2206.09723).

**Our own check (this folder).** The paper's Theorem 1 agrees with an independent state-vector contraction in six partitions, including three where no party has one mode: largest difference 2.7·10⁻¹⁵ over 150 random states (`checks/detform.log`). This is a script check, not a proof; the Dec 20 audit found the paper's bridge from determinant to contraction incomplete.

**Independent check of the min = 1 claims and the witnesses** (dossier `fermion/`, by an independent checker; four of its eight checks replayed here with identical logs).
- *Every stated number is right.* W, the Bogoliubov state, the two-fermion Slater state, the Majorana dimer, the Bell pair, the (2,1,1) witness (ratio 16807/15979) and the GM₃ values −(1/6) log 2 and (1/12) log(2187/196) were recomputed in exact arithmetic by two routes: the explicit four-replica sum, and Tr[(R†R)²] with R the realigned ρ_AB (`fermion/check_witnesses_exact.log`).
- *The (1,1,1) closed form holds* in both parity sectors with arbitrary phases, checked symbolically by two routes; every definite-parity three-mode state is Gaussian (`fermion/check_111_symbolic.log`).
- *The sharp (1,1,1) bounds hold, by a different method:* all critical points of the ratio on the simplex, certified complete with exact roots. The maximum ½ log(125/81) occurs only at weights (1/3, 1/3, 1/3, 0), that is at W up to particle-hole flips and phases. The zeros are exactly the biseparable states and the equal-weight dimer. The dimer is a stabilizer state (H⊗H⊗H applied to GHZ; a closed three-site Kitaev ring).
- *Party reordering:* a one-line proof on fixed-parity sectors (the block-swap sign is a product of local phases).
- *Theorem 1 and Theorem 4:* numerical support only. Theorem 1 matches the direct contraction to 5·10⁻¹⁵ on ten partitions with a one-mode party; an adversarial optimizer reaches 0 and ½ log(125/81) on those partitions but never crosses either. The section's cross-family check adds partitions with no one-mode party for Theorem 1 (`CROSS-FAMILY.md` §2).
- *What is overstated.* "All core theorems are machine-checked": the general bridges are prose, the Lean padding theorem covers only the even sector, and a Lean lemma called "sharp" (9/11) is not sharp (the true minimum is 2√2 − 2). The bibliography gives a wrong title and author name for arXiv 2609.30754. The bosonic collapse attributed to a December paper is already in 2609.30754 §4.
- *Countermodels.* Over all three-qubit states, parity mixing allows GM₂ down to −0.1371; parity superselection is what gives GM₂ ≥ 0. The upper bound appears to hold for all three-qubit states, at W (`fermion/check_qubit_controls.log`).

**Originality** (the checker's lookups in the primary sources, not rechecked here except Liu et al.). The headline, that fermionic Gaussian GM₂ is nonzero, is known: Liu, Zhang, Ohyama, Kusuki and Ryu (arXiv 2410.08284, Oct 2024; PRB 112, 125160) compute the same quantity (their κ) as nonzero for free-fermion Gaussian states by a Majorana covariance method (checked here). Iizuka and Nishida (arXiv 2502.07995, Feb 2025) give GM₂(W) and the GM₃ values; Harper et al. (arXiv 2506.10396) give an exact Ising two-site value. So the Camargo-Nishida §6 question was answered before it was asked. The determinant formula is known kind (Liu et al.; Berthière-Parez 2023); its exact closed form is new as far as checked. New as far as checked: the (1,1,1) closed form, bounds, zero set and maximizer classification (C008); the bound with a one-mode party (Theorem 4; not yet fully proved); the negative-GM₂ witness of non-Gaussianity (elementary); a within-Gaussian purity collision with a one-bit repair (below). The Dec 20 M12 verdict is accurate in what it cites but missed Liu et al. 2024, the Iizuka-Nishida values and the §4 precedence. A competitor is announced: Tasuki (arXiv 2611.34715 v2, 14 Dec 2026) cites an unpublished paper on a graded fermionic contraction that restores additivity.

**Open obligations.** A complete proof of Theorem 1 (the determinant formula) and of Theorem 4 (the reduction to the normal form and its singular boundary).

**Section 4.1 reading (the checker's, marked as a reading).** On 498 (1,1,1) cases with S = the three purities and T = Z, covers returns Collision(41, 43). The least twin is (a, b, c) = (−1/2, −1/4, ∓1/4), with Z = 121/1024 against 153/1024. Adding the single bit sign(ε·abc) makes the record determined: a minimum repair of one bit.

---

## C017 and C018. Quadratic Bell rigidity (Dec 19, paper 07)

**Source.** `d92abba42:.../paper-07-quadratic-bell-rigidity/main.tex`: Theorem 1 at line 30 (every quadratic Bell constraint of a pure state reduces to stabilizer and subsystem-purity constraints); Corollary 2 at line 35 (Boolean collapse, T² = T); Proposition 3 at line 40 (ideal dimensions; a c = 1 witness (1, 2, 2, 3i)/√18). The conjecture came from Aguilar, Jerbi, Eisert and Bittel, arXiv 2609.27565.

**Earlier verdict (lead).** Dec 21 Portfolio, `conversation/Portfolio.md:341`: "Complete priority collision. Tobias Haug's September 22 preprint already proves the intended classification ... The local manuscript also uses the wrong two-copy distribution in its definition." The proof sketch is in `frontier-audit-20261220/field/Rigidity.md`.

**Our own observation.** Line 26 defines the distribution on ψ ⊗ ψ*. That equals 2⁻ⁿ⟨ψ|P_q|ψ⟩², so q = 0 is always in the support, and no constraint with c = 1 can hold. Proposition 3's c = 1 witness can only work for identical copies ψ ⊗ ψ, where the probability is 2⁻ⁿ|⟨ψ*|P_q|ψ⟩|². For that witness, Σψᵢ² = (1 + 4 + 4 − 9)/18 = 0, so q = 0 has probability 0. This agrees with the Dec 21 Portfolio's "wrong two-copy distribution".

**Independent check** (dossier `bellrig/`, by an independent checker; replayed here: all scripts OK, 63 of 63 source pins verified).
- *The definition.* Under line 26's conjugated-copy law the c = 1 witness fails: its support is all 16 labels, so it has no quadratic constraint at all. Both primary papers, and the manuscript's own script and Lean comments, use identical copies, under which the witness is exact (`bellrig/DOSSIER.md` §1.2, §2.8).
- *The mathematics under identical copies.* Exact kernels of all degree-at-most-2 constraints for 1,817 pure states (n = 1 to 4, both laws, exact cyclotomic arithmetic): no counterexample to idempotence (T² = T on stabilizer-free states), product cuts, the Boolean algebra, or the dimension count (`bellrig/check_pure.log`). The Frobenius-pigeonhole proof of T² = T is valid, but the Lean file proves only the finite F₂ algebra; the quantum premises are supplied as hypotheses. Proposition 3's ideal dimensions are confirmed by a different method.
- *What fails.* The witness under the paper's definition. "Combination" read as plain sums with partial swaps from the core frame only: fails for every state with a stabilizer (the least case, |00⟩ with x₁ + x₀x₁, is Haug's x₁x₂ point). Line 53 says the script verifies the stabilizer reduction and spanning; the script contains neither, and its docstring promises checks it does not run. The Lean witness theorem checks four integer identities, not the constraint on the support.
- *Countermodels.* As above; also 12 three-qubit states with ψᵀψ = 0 but no c = 1 constraint (N3 below).

**Originality.** C017's stabilizer-free part: superseded by Haug, arXiv 2609.27128 v1 (22 Sep 2026, 22:39 UTC), Theorem 1 and Appendix C; posted about 10 hours before the Aguilar-Jerbi-Eisert-Bittel conjecture (arXiv 2609.27565 v1, 23 Sep 2026, 08:48 UTC), which is the only paper the manuscript cites. States with stabilizers: a short corollary of Haug's Lemma S1. C018: superseded by Haug's Lemma S2 and Theorem S4; the Frobenius route is a valid alternative proof. Proposition 3's ideal dimensions: in neither paper; peripheral. The Dec 21 Portfolio verdict is confirmed on both counts; the Dec 20 Rigidity.md is confirmed with two refinements (its x₁x₂ remark holds only for core-frame swaps; "origin overlap zero does not certify c = 1" is true for n ≥ 3 and false at n = 2).

**New results of the checker (not in either paper as far as checked).**
- *N1 (proved, written proof in `bellrig/DOSSIER.md` §2.4, checked on all 2,142 pairs for n ≤ 3):* if u is a stabilizer label and [u, w] = 1, the partial swap of span{u, w} equals the affine stabilizer equation of u times ([w, ·] + κ(w)). So plain sums suffice for every pure state once partial swaps from every Clifford frame are allowed; the manuscript's word "combination" is salvageable this way.
- *N2 (mixed states, identical copies; the case the manuscript leaves open; checked, proof sketched):* the support depends only on the range of ρ; the exact constraints are the affine stabilizer equations plus partial swaps with pure marginals; the cuts form a Boolean ring whose top element is present exactly for pure states. No violation over 7,779 ranges at n = 2 and 48 at n = 3. The proof sketch relies on Haug's Theorem S4 and follows the same route as Rigidity.md line 33, so its idea is not independent of that lane. Aguilar et al. state their conjecture without a purity restriction; Haug treats pure states only.
- *N3:* at n = 2 a c = 1 constraint exists exactly when ψᵀψ = 0 (classical: the Hill-Wootters magic basis in a Clifford frame); at n = 3 that condition is not sufficient (12 explicit countermodels).

**Open obligations.** A full proof of N2; a proof of the all-pure theorem beyond n = 4 that does not lean on Haug's S4; the Lean build (not attempted); the mixed case under the conjugated law.

**Section 4.1 reading (the checker's, marked as a reading).** With `other` as XOR (free) and `change` as AND (paid), affine equations plus core-frame swaps give a Collision; `change` nodes repair it at a price of 1 (one stabilizer) or 5 (two) at n = 2; admitting swaps from all frames repairs it at no cost (N1). Force on "the origin is outside the support" gives Is at n = 2 and Both at n = 3.

---

## X01 (new). Genuine Rényi-2 multi-entropy of fermionic Gaussian states: reduction, non-negative stratum, Clifford ∩ Gaussian zero set

**Statement and proofs.** `CROSS-FAMILY.md` in this folder.
- Proved (written, mine): Theorem A, an exact reduction of the paper 03 determinant to det(I + UUᵀ) / (det(I + WWᵀ)^½ |det(I − U)|), given the paper's Theorem 1; Proposition B, GM₂ ≥ 0 on the stratum where U is symmetric, any mode numbers; Proposition D, positivity at high noise; Theorem C, GM₂ = 0 on Majorana-pairing (Clifford ∩ Gaussian) states in every tripartition.
- Known parts: Theorem C's qubit form is the stabilizer collapse (Eriksson, Zenodo 10.5281/zenodo.25405040, 17 Dec 2026; the Bravyi-Fattal-Gottesman normal form).
- Countermodels: without parity superselection, generalized GHZ states give GM₂ < 0 (exact ratio 45060625/38272753); without Gaussianity, the paper's (2,1,1) witness (ratio 16807/15979).
- Proved later the same day: Lemma F, a matrix inequality (written proof; every step checked numerically), and from it Theorem G: GM₂ ≥ 0 whenever any one party's marginal is maximally mixed, in every tripartition (given the paper's Theorem 1).
- Open obligations: Conjecture E in general (GM₂ ≥ 0 for every pure fermionic Gaussian state; 360 adversarial restarts with parties up to five modes found no counterexample); a proof of paper 03's Theorem 1.
- Originality: Theorem A, Propositions B and D, Lemma F and Theorem G were not found in the works checked. Liu et al. (arXiv 2410.08284) is the key prior art for the quantity and its covariance method; they conjecture a positive bound only for topological ground states. Conjecture E is open as far as checked.
- Independent adversarial audit: pending (`audit` of X01).
