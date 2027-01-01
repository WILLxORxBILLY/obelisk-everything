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

**Independent check of the min = 1 claims and the witnesses.** Pending (dossier `fermion/`).

---

## C017 and C018. Quadratic Bell rigidity (Dec 19, paper 07)

**Source.** `d92abba42:.../paper-07-quadratic-bell-rigidity/main.tex`: Theorem 1 at line 30 (every quadratic Bell constraint of a pure state reduces to stabilizer and subsystem-purity constraints); Corollary 2 at line 35 (Boolean collapse, T² = T); Proposition 3 at line 40 (ideal dimensions; a c = 1 witness (1, 2, 2, 3i)/√18). The conjecture came from Aguilar, Jerbi, Eisert and Bittel, arXiv 2609.27565.

**Earlier verdict (lead).** Dec 21 Portfolio, `conversation/Portfolio.md:341`: "Complete priority collision. Tobias Haug's September 22 preprint already proves the intended classification ... The local manuscript also uses the wrong two-copy distribution in its definition." The proof sketch is in `frontier-audit-20261220/field/Rigidity.md`.

**Our own observation.** Line 26 defines the distribution on ψ ⊗ ψ*. That equals 2⁻ⁿ⟨ψ|P_q|ψ⟩², so q = 0 is always in the support, and no constraint with c = 1 can hold. Proposition 3's c = 1 witness can only work for identical copies ψ ⊗ ψ, where the probability is 2⁻ⁿ|⟨ψ*|P_q|ψ⟩|². For that witness, Σψᵢ² = (1 + 4 + 4 − 9)/18 = 0, so q = 0 has probability 0. This agrees with the Dec 21 Portfolio's "wrong two-copy distribution".

**Independent check.** Pending (dossier `bellrig/`).

---

## X01 (new). Genuine Rényi-2 multi-entropy of fermionic Gaussian states: reduction, non-negative stratum, Clifford ∩ Gaussian zero set

**Statement and proofs.** `CROSS-FAMILY.md` in this folder.
- Proved (written, mine): Theorem A, an exact reduction of the paper 03 determinant to det(I + UUᵀ) / (det(I + WWᵀ)^½ |det(I − U)|), given the paper's Theorem 1; Proposition B, GM₂ ≥ 0 on the stratum where U is symmetric, any mode numbers; Proposition D, positivity at high noise; Theorem C, GM₂ = 0 on Majorana-pairing (Clifford ∩ Gaussian) states in every tripartition.
- Known parts: Theorem C's qubit form is the stabilizer collapse (Eriksson, Zenodo 10.5281/zenodo.25405040, 17 Dec 2026; the Bravyi-Fattal-Gottesman normal form).
- Countermodels: without parity superselection, generalized GHZ states give GM₂ < 0 (exact ratio 45060625/38272753); without Gaussianity, the paper's (2,1,1) witness (ratio 16807/15979).
- Open obligations: Conjecture E (GM₂ ≥ 0 for every pure fermionic Gaussian state; 360 adversarial restarts with parties up to five modes found no counterexample); Lemma F (a matrix inequality that gives Conjecture E when one party's marginal is maximally mixed; proved when P and A commute; no violation found up to size 10); a proof of paper 03's Theorem 1.
- Originality: Theorem A, Propositions B and D and Lemma F were not found in the works checked. Conjecture E is open as far as checked.
- Independent adversarial audit: pending (`audit` of X01).
