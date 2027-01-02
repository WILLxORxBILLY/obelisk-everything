# Register update for candidates C001 to C003, C007 to C009 and C017 to C018, and one new candidate

Agent-written, 2027-01-01 (UTC); corrected after the independent audit X1 (`audit-X1/X1.jsonl`), which also led to the Dec 21 Atlas entries added below. This updates seven entries of the 137-headline register at `2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md` (by the Codex coordinating lane, 31 December) and adds one entry, X01. Each entry gives the exact source, what an independent check found, countermodels, originality, and the open obligations.

The Dec 31 register lists only the overlap with the paper that posed each question. The Dec 20 frontier audit and the Dec 21 Portfolio (`4-outside-problems/20261222-repo-obelisk-research-20261220/`, `frontier-audit-20261220/` and `conversation/Portfolio.md`, both agent-written on those days) had already found priority collisions for two of the three papers. The Dec 31 register does not carry them. Those earlier verdicts are treated here as leads to check, not as evidence, because they come from the same family of sessions.

Status words: *superseded* (a public result covers the claim and predates it); *known* (the claim is in prior work); *known kind* (the method or form is standard, the instance may be new); *new as far as checked* (not found in the works listed); *open*. Evidence roles: written proof (whose), our script check (this folder), Lean (reported by the source; not rebuilt here), native `.obl` (none for all three papers).

---

## C001 to C003. 24-cell contextuality (Dec 19, paper 01)

**Source.** `d92abba42:4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-01-24cell-contextuality/main.tex`: Theorem 1 at line 40 (preparation and universal threshold λ* = 1/2, pair-mixture equivalences spanning 19 dimensions, an 8-ontic-state model, |Λ| ≥ 8 at λ = 1/2); Theorem 2 at line 53 (measurement noncontextuality at λ = 1 with 8 ontic states, no outcome-deterministic model); Theorem 3 at line 61 (frame hierarchy {1, 3/4, 2/3, 1/2}, the two-qubit lift (I + λ v·e)/4 with e = (XX, YX, ZX, IY), robustness of magic max(1, 2λ), parity-oblivious multiplexing (2 + λ)/4 > 5/8 iff λ > 1/2). The question came from Hance, arXiv 2609.10078.

**Earlier verdict (lead).** Dec 21 Portfolio, `conversation/Portfolio.md:343`: "The full preparation threshold had already been publicly proved in October. The smaller hidden-state realization remains potentially valuable." Also line 138.

**Dec 21 Atlas (in the collection; added after audit X1).** The Atlas graded the 24-cell material on Dec 21:
- `new-in-1.69GB-version.zip!12-sprint30h/Atlas-gradebook-chronology.md:136`: "B60 single-frame threshold3/4, C59 noisy carrier uniqueness failure". The same line grades "B60 classical any two frames" (Theorem 3's first part), and a calibrated eight-setting Bell test, whose results are not claims of paper 01.
- `Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Atlas-arc.md:33`: "noisy alternative preserves observations/affine equiv, sharp prep necessary".
- `Atlas-gradebook-chronology.md:133`: the hyperbit-extension results, with "Hance commutator test prior; priority unresolved".

So the Atlas had already found the lift's failure under noise, and had graded the one-frame threshold.

**Independent check** (dossier `c24cell/`, by an independent checker with its own exact-fraction simplex code; replayed here: all eight scripts exit 0 and every log reproduces except a run time).
- *What holds.* Preparation and universal (simplex-embedding) thresholds are both exactly 1/2. The 282 pairwise relations span all 19 dimensions. The 8-state model works for 0 < λ ≤ 1/2. At λ = 1/2 every universal model needs at least 8 ontic states (the checker's own proof plus exhaustive exact search), and at λ = 1 every measurement-noncontextual model needs at least 8 (proved by counting facet contacts). The frame hierarchy {1, 3/4, 2/3, 1/2} holds. The robustness of magic is max(1, 2λ) (66 exact LPs with checked duals), and the (4,1) parity-oblivious multiplexing score is (2 + λ)/4 against an LP-recomputed ceiling of 5/8. 133 exact checks, no failure (`c24cell/DOSSIER.md` §2).
- *What fails or needs a fix.* The "unique lift" of Theorem 3 is false for every fixed λ < 1: adding a small multiple of ZI to every lifted state keeps all states valid and all statistics identical. It is true at λ = 1, with a proof that needs no rank assumption. At λ = 0 the 8-state model is measurement contextual if equivalences are read operationally; a one-state model works there. The outcome-determinism obstruction uses only four of its "six" equations, and three two-effect relations suffice (certified exhaustively). The minimum universal model is not unique (two symmetry classes, 27 supports); the minimum measurement-noncontextual model at λ = 1 is unique up to symmetry (the three dual 16-cells).
- *Citation and pin errors.* The `schmid2021characterization` entry points to an ecology paper in Physical Review X; `selby2024linear` should be PRL 132, 050202. main.tex line 36 says "after Theorem 4"; in Hance v1 the questions follow Theorem 6 and Eq. (2). The Dec 31 register cites Hance "lines 123 and 190"; in the v1 source they are lines 182 and 284.

**Originality** (the checker read the primary sources, including the October file itself).
- *Preparation threshold 1/2: superseded.* The October record is a public Lean file, `the-omega-institute/trureturing`, `D5/S3/QuantumContext/HanceTwentyFourCellThreshold.lean`, commit `8fb81fccf2887daa3f5aea28369130002676660e` (git author date 10 Oct 2026): for real λ and any measurable ontic space, a preparation-noncontextual model exists iff λ ≤ 1/2, with a 24-state model. The upper bound alone is a known kind since Spekkens et al., PRL 102, 010401 (2009). This confirms the Dec 21 Portfolio verdict from the primary file.
- *Universal threshold 1/2:* known kind, a one-line corollary of the October model. *Measurement noncontextuality at λ = 1:* known (Spekkens 2005, §VIII.B). *Determinism obstruction and parity-oblivious multiplexing:* known kind.
- *New as far as checked in outside works:* the 8-state compression, both minimum-count bounds and the classification of minimal models; the 19-dimension pairwise span; the 3/4 one-frame threshold; the magic value max(1, 2λ); the repaired lift uniqueness at λ = 1; and, beyond main.tex, that the one-frame fragment's universal threshold is 1/2, not 3/4.
- *Already in the collection:* the Dec 21 Atlas graded the 3/4 one-frame threshold (B60), and it recorded the lift's failure under noise (C59). The checker's counterexample (adding εZI) is an independent confirmation of that finding, not a new one. The Codex Observer lane had both halves earlier the same day, with a different countermodel: lift uniqueness holds at p = 1 with fixed effects and fails for 0 < p < 1 (add t v₁W₁₂₃₄/4 with 0 < t² ≤ 1 − p²), in Observer 46's `Synthesis.md` (`3a051b633:new/observer-composition/quantum/descent/Synthesis.md:60`, committed 21:25 UTC Jan 1, 73 minutes before this dossier; reader R57, record R57-15).

**Open obligations.** An independent push timestamp for the October commit (the GitHub API was blocked for that repository); journals and non-English sources; the Lean build; the parts of the earlier draft outside main.tex.

**Section 4.1 reading (the checker's, marked as a reading).** For λ ≤ 1/2, `covers` is Determined, with the 8-state model as certificate. For λ > 1/2 it is a Collision: the even- and odd-parity mixtures of the 16 tesseract states share one record, so a noncontextual model gives them one ontic mixture, which caps bit recovery at 5/8 while the table gives (2 + λ)/4. `force` on outcome determinism with measurement noncontextuality gives Neither, with three relations as least witness. The minimum repair for determinism grows the response alphabet from {0, 1} to {0, 1/2, 1}; the minimum for compression is 8 ontic states. The lift passes uniqueness at λ = 1 and fails after composing with the noise, an instance of the register's warning that a pass before composition says nothing after it.

---

## C007 to C009. Fermionic multi-entropy (Dec 19, paper 03)

**Source.** `d92abba42:.../paper-03-fermionic-multi-entropy/main.tex`: Theorem 1 at line 40 (determinant formula); Theorem 2 at line 52 (rational witnesses, non-vanishing in every partition and both parity sectors); Theorem 3 at line 61 (the (1,1,1) closed form, sharp bounds, zero locus, purity collision); Theorem 4 at line 70 (reduction and sharp bounds when one party has one mode); Theorem 5 at line 78 (a non-Gaussian negative witness; GM₃ of both signs). The question came from Camargo and Nishida, arXiv 2609.30754, §6.

**Earlier verdict (lead).** Dec 20 frontier audit, `frontier-audit-20261220/field/M12.md:3`: "The finite-mode witness is correct and answers the literal question in Camargo–Nishida §6, but the equal W calculation predates that question." It credits the W value to Gadde, Krishna and Sharma (arXiv 2206.09723).

**Dec 21 Atlas (in the collection; added after audit X1, which found that an earlier line here said the Atlas does not mention this family).** The Atlas graded paper 03 and its extensions (`Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md`):
- *The (1,1,1) results.* The sharp three-mode extremum is graded B71, "with external novelty still under assessment" (lines 9-21, 33).
- *One-bit recovery.* It is graded B67 (line 34), and it comes from "a particularly relevant Obelisk recovery theorem" in a worktree: "Exactly one additional bit is necessary and sufficient for recovery." (lines 25-27).
- *The one-mode theorem.* Graded B65, moved from C65 "following independent verification" (lines 64, 70).
- *Rank two.* Sharp bounds at cross-covariance rank two are graded A75. The Atlas's statement (`new-in-3.26GB-version.zip!14-sprint30j/Atlas-native-rate-crosswitnesses.md:32-34`) covers "any two parties" of a pure tripartite fermionic Gaussian state, with "All parties arbitrarily large"; it is a review argument whose proof text is not recovered.
- *Other bounds.* A "Sharp maximally mixed subsystem bound" (B60) and a "Rank-dependent mixed-marginal bound" (B60) are listed (lines 61-68).
- *Open.* "The unrestricted sharp bound at arbitrary cross-covariance rank remains open." (line 78).
- *Prior overlap.* The W-state calculation "has prior overlap" with an outside paper (line 47).

The deep pass's own register already lists three of these entries (`deep-pass-20261222/claims/O-atlas.jsonl:29`, `:32`, `:35`).

**Proved (2027-01-02).** Theorem 1 now has a complete proof (`THEOREM-1-PROOF.md`), under stated conventions.

**Our own earlier check (this folder).** The paper's Theorem 1 agrees with an independent state-vector contraction in six partitions, including three where no party has one mode: largest difference 2.7·10⁻¹⁵ over 150 random states (`checks/detform.log`). This is a script check, not a proof; the Dec 20 audit found the paper's bridge from determinant to contraction incomplete.

**Independent check of the min = 1 claims and the witnesses** (dossier `fermion/`, by an independent checker; four of its eight checks replayed here with identical logs).
- *Every stated number is right.* W, the Bogoliubov state, the two-fermion Slater state, the Majorana dimer, the Bell pair, the (2,1,1) witness (ratio 16807/15979) and the GM₃ values −(1/6) log 2 and (1/12) log(2187/196) were recomputed in exact arithmetic by two routes: the explicit four-replica sum, and Tr[(R†R)²] with R the realigned ρ_AB (`fermion/check_witnesses_exact.log`).
- *The (1,1,1) closed form holds* in both parity sectors with arbitrary phases, checked symbolically by two routes; every definite-parity three-mode state is Gaussian (`fermion/check_111_symbolic.log`).
- *The sharp (1,1,1) bounds hold, by a different method:* all critical points of the ratio on the simplex, certified complete with exact roots. The maximum ½ log(125/81) occurs only at weights (1/3, 1/3, 1/3, 0), that is at W up to particle-hole flips and phases. The zeros are exactly the biseparable states and the equal-weight dimer. The dimer is a stabilizer state (H⊗H⊗H applied to GHZ; a closed three-site Kitaev ring).
- *Party reordering:* a one-line proof on fixed-parity sectors (the block-swap sign is a product of local phases).
- *Theorem 1:* now proved (`THEOREM-1-PROOF.md`). *Theorem 4:* numerical support only. Theorem 1 matches the direct contraction to 5·10⁻¹⁵ on ten partitions with a one-mode party; an adversarial optimizer reaches 0 and ½ log(125/81) on those partitions but never crosses either. The section's cross-family check adds partitions with no one-mode party for Theorem 1 (`CROSS-FAMILY.md` §2).
- *What is overstated.* "All core theorems are machine-checked": the general bridges are prose, the Lean padding theorem covers only the even sector, and a Lean lemma called "sharp" (9/11) is not sharp (the true minimum is 2√2 − 2). The bibliography gives a wrong title and author name for arXiv 2609.30754. The bosonic collapse attributed to a December paper is already in 2609.30754 §4.
- *Countermodels.* Over all three-qubit states, parity mixing allows GM₂ down to −0.1371. Over three modes every definite-parity state is Gaussian, so there parity superselection is what gives GM₂ ≥ 0. At four modes parity alone does not suffice: the paper's (2,1,1) witness has definite parity and GM₂ < 0. The upper bound appears to hold for all three-qubit states, at W (`fermion/check_qubit_controls.log`).

**Originality** (the checker's lookups in the primary sources, not rechecked here except Liu et al.). The headline, that fermionic Gaussian GM₂ is nonzero, is known: Liu, Zhang, Ohyama, Kusuki and Ryu (arXiv 2410.08284, Oct 2024; PRB 112, 125160) compute the same quantity (their κ) as nonzero for free-fermion Gaussian states by a Majorana covariance method (checked here). Iizuka and Nishida (arXiv 2502.07995, Feb 2025) give GM₂(W) and the GM₃ values; Harper et al. (arXiv 2506.10396) give an exact Ising two-site value. So the Camargo-Nishida §6 question was answered before it was asked. The determinant formula is known kind (Liu et al.; Berthière-Parez 2023). An equivalent general closed form, the canonical-purification determinant, is in Liu et al. (App. C) and in arXiv 2612.38483 (§4.1, 23 Dec 2026); it equals paper 03's det K′ identically (`THEOREM-1-PROOF.md`, section 1; audit X3, finding X3-12). Paper 03's specific 2N × 2N form, and its first complete proof (`THEOREM-1-PROOF.md`), are new as far as checked. New as far as checked in outside works: the (1,1,1) closed form, bounds, zero set and maximizer classification (C008; graded B71 by the Dec 21 Atlas); the bound with a one-mode party (Theorem 4; not yet fully proved); the negative-GM₂ witness of non-Gaussianity (elementary). The within-Gaussian purity collision with a one-bit repair (below) is already in the collection: the Dec 21 Atlas records it as an Obelisk recovery theorem (B67). The Dec 20 M12 verdict is accurate in what it cites but missed Liu et al. 2024, the Iizuka-Nishida values and the §4 precedence. A competitor is announced: Tasuki (arXiv 2611.34715 v2, 14 Dec 2026) cites an unpublished paper on a graded fermionic contraction that restores additivity.

**Obligations, updated Jan 2.** Theorem 4's bounds for a one-mode party, 0 ≤ GM₂ ≤ ½ log(125/81), are now proved: Theorem 1 (`THEOREM-1-PROOF.md`), the written reduction of Theorem M in `CROSS-FAMILY.md` with continuity and density, and paper 03's own Lean inequalities in four real numbers, rebuilt here (`lean-rebuild/`). The general reduction (M_A, M_B, M_C) → (M_B, M_B, 2M_B) has a written proof too (Theorem M′) on the dense set where Y has full column rank; for the inequalities, continuity covers the rest, and when M_A < M_B pure uncorrelated modes can be added to A. The construction and its Loewner bound are paper 03's own; what is added here is a second proof, the composition, the singular boundary and the restriction M_A ≥ M_B (audit X4, no mathematical error; findings X4-01 and X4-14). Still open: an exact reduction at singular S, which the bounds no longer need (audit X3, finding X3-03). The proof of the Atlas's rank-two claim (A75), which is not recovered.

**Section 4.1 reading (the checker's, marked as a reading).** On 498 (1,1,1) cases with S = the three purities and T = Z, covers returns Collision(41, 43). The least twin is (a, b, c) = (−1/2, −1/4, ∓1/4), with Z = 121/1024 against 153/1024. Adding the single bit sign(ε·abc) makes the record determined: a minimum repair of one bit. The Dec 21 Atlas records the same repair, from the collection's own recovery theorem (see above), so this reading confirms it independently.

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

**Dec 21 Atlas.** No entry found. The recovered Atlas files were searched by name and by formula: Bell rigidity, quadratic Bell, Haug, the conjecture's authors, idempotence, Frobenius, identical copies, quadratic constraint. The Dec 21 Portfolio verdict above is the only Dec 21 mapping.

**Open obligations.** A full proof of N2; a proof of the all-pure theorem beyond n = 4 that does not lean on Haug's S4; the Lean build (not attempted); the mixed case under the conjugated law.

**Section 4.1 reading (the checker's, marked as a reading).** With `other` as XOR (free) and `change` as AND (paid), affine equations plus core-frame swaps give a Collision; `change` nodes repair it at a price of 1 (one stabilizer) or 5 (two) at n = 2; admitting swaps from all frames repairs it at no cost (N1). Force on "the origin is outside the support" gives Is at n = 2 and Both at n = 3.

---

## X01 (new). Fermionic Gaussian multi-entropy: GM₂ ≥ 0 and its exact zero set when any party is maximally mixed (Lemma F, Theorems G and H)

**Statement and proofs.** `CROSS-FAMILY.md` in this folder, corrected after the independent audit X1 (`audit-X1/X1.jsonl`: 3 high, 6 medium and 13 low findings, 11 confirmations; the referee's scripts are in `audit-X1/mine/`).

**Proved (written proofs, mine; each confirmed by the referee).**
- *Lemma F*, a matrix inequality: det(I + MMᵀ) ≤ det(I + A) det(I + M) whenever the symmetric part P of M satisfies 0 ⪯ P ⪯ I and A is the antisymmetric part. The proof uses a block Hadamard conjugation, Sylvester's identity, and the fact that the Cayley transform of A is orthogonal. Every step was checked numerically; the referee re-derived every step and found no counterexample in 3,000 cases.
- *Theorem G*: GM₂ ≥ 0 whenever any one party's marginal is maximally mixed, in every tripartition, with any mode numbers. It widens that paper's own special case, where two parties are maximally mixed.
- *Proposition B* (a non-negative stratum of every size) and *Proposition D* (GM₂ = (t²/2)‖Y‖²_F + O(t⁴) under covariance scaling).
- *Theorem C* (unconditional): GM₂ = 0 on Majorana-pairing (Clifford ∩ Gaussian) states in every tripartition, because fermionic reordering is Clifford and the tripartite stabilizer collapse applies.

**Proved after the first audit (written proofs, mine; audited in X2, `audit-X2/X2.jsonl`: every step re-derived, 2 medium and 7 low findings on reading and credit, all applied).**
- *Theorem H, a sharp converse:* on the strata of Theorem G and Proposition B, GM₂ = 0 exactly when the state is two-party decomposable. That is, after local orthogonal changes of Majorana basis, its covariance is a direct sum of blocks that each involve at most two parties. Equivalently (the referee's proof): Γ_ABᵀΓ_AC = Γ_ABΓ_BC = Γ_ACΓ_BCᵀ = 0. Otherwise GM₂ > 0. With A maximally mixed this is simply: Y is a partial isometry. It answers, within Gaussian states and on these strata, the structure-theorem question posed in arXiv 2410.08284, §V.
- *The "if" direction holds for every state:* every two-party-decomposable state has GM₂ = 0. A pure A–B block has orthogonal U = −(I − W)(I + W)⁻¹ and contributes exactly 1.
- *Proposition D′*: for the weak-correlation form Q(Y) = ½ tr(Yᵀ(I − X)⁻¹Y(I + W)⁻¹), the symmetrized matrix of 2Q has eigenvalues (1 − ωξ)/((1 + ω²)(1 + ξ²)) ≥ 0. So GM₂ > 0 whenever A and B are weakly but not zero correlated. The expansion and the positivity argument are the referee's (X1-11); the written proof and the lower bound are added here.
- *Proposition H′* (added after X2; not yet audited): with A maximally mixed, GM₂ grows linearly off the zero set. If B is maximally mixed too (paper 03's special case), GM₂ ≥ ‖P − P²‖_F / 4 with a sharp constant, proved. For general W, a constrained search converged to the same constant 0.2500 in six partitions.
- *Checks* (`checks/zeroset.log`): state vectors, which do not use Theorem 1, on 52 zero-set cases, 36 positive cases and 20 decomposable states with odd and even shares; the referee's own state vectors on 132 decomposable states. A constrained search inside stratum (a) is only a control of the proved case.

**Withdrawn or restated after the audit.**
- The earlier "Theorem A" is paper 03's own Schur formula (`main.tex:46-49`), restated in one variable U. New in it are only the identity U + Uᵀ = −2S, the bound S ⪯ YᵀY and det(I − U) ≥ 1. That ‖U‖ ≤ 1, and so S ⪯ I, is already in paper 03's Lean package (`GeneralBounds.lean`, `schur_block_contraction`; finding X2-02).
- The "second proof" of the stabilizer collapse is the Akella-Gadde-Pandey count (arXiv 2601.16258, §V.A) in Pauli coordinates, not a different method.
- The link to the Bell-rigidity family was nominal; no result of paper 07 or of Haug is used.
- Parity superselection is not a separate premise: Gaussianity implies it.
- The step 9 outcome "Reduce" and the "Unify" claim are withdrawn.

**Countermodels (exact).**
- *Without Gaussianity* (definite parity only): the paper's (2,1,1) witness, ratio 16807/15979 > 1, so GM₂ < 0.
- *Without fermionic structure:* generalized GHZ qubit states, ratio 45060625/38272753 > 1. Negativity outside the Gaussian class is already known (arXiv 2507.15262; arXiv 2410.08284).

**Originality.**
- *Lemma F, Theorem G, Propositions B and D:* not found in the outside works checked (arXiv 2410.08284, 2507.15262, 2509.00593, 2601.16258, 2607.06050, 2610.26814, 2611.34715, 2612.15680, 2612.23129). The referee also found no prior proof of fermionic Gaussian GM₂ ≥ 0.
- *Theorem G and the collection:* the Dec 21 Atlas lists a "Sharp maximally mixed subsystem bound" (B60) whose statement and proof text are not recovered. Theorem G may have an in-collection precursor, and their relation is unresolved.
- *Theorem C:* known kind. The tripartite stabilizer collapse is due to Bravyi, Fattal and Gottesman (2006) and, explicitly, Akella, Gadde and Pandey (arXiv 2601.16258, Jan 2026). Eriksson's Zenodo deposit (17 Dec 2026, not peer-reviewed) extends it to all party numbers and prime dimensions. The Dec 21 Atlas graded an all-party factorization A81.

**Open obligations.**
- *Conjecture E:* GM₂ ≥ 0 for every pure fermionic Gaussian state. Evidence: 360 adversarial restarts, and the referee's scale-free search to (6,6), minimum 5.4·10⁻⁸. The Dec 21 Atlas claims the case of cross-covariance rank ≤ 2 (A75, proof not recovered), and records the arbitrary-rank case as open. A proof must use the contraction link between Γ_BB and the A-side blocks: with Γ_BB decoupled, the ratio exceeds 1.
- *Paper 03's Theorem 1:* proved on 2027-01-02 (`THEOREM-1-PROOF.md`); an independent audit of that proof is open.
- *Conjecture E\* (the equality case):* GM₂ = 0 exactly on the two-party-decomposable states. It is proved on the strata of Theorem H and, by the fermion dossier, at (1,1,1). The referee's global search in seven partitions up to (3,2,2) found no zero off the decomposable states. It also suggests a quantitative form: GM₂ ≥ T²/48, where T = ‖Γ_ABᵀΓ_AC‖ + ‖Γ_ABΓ_BC‖ + ‖Γ_ACΓ_BCᵀ‖. If true, GM₂ is a faithful witness of three-party blocks among Gaussian states, while it is identically 0 on qubit stabilizer states.
- *The Atlas's four-party entries* ("Complete 105-matching classification", B60; "Strict positivity of binary replica contraction", B60; `new-in-3.26GB-version.zip!14-sprint30j/Atlas-native-rate-crosswitnesses.md:28-30`): statements not recovered.
- *The Atlas's B60 entry:* very likely paper 03's own Lean theorem `maximally_mixed_factor_bounds` (both A and B maximally mixed), which Theorem G widens; its proof text is not recovered.

**Evidence roles.** Written proofs: mine, re-derived by the referee. Script checks: this folder's `checks/` and `audit-X1/mine/`. Lean: none. Native `.obl`: none.
