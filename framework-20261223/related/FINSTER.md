# Felix Finster's work and Obelisk

Agent-written, Dec 26, 2026, by a nested research session (Opus 5.6, xhigh effort) that the framework session started at Billy's request. Saved here verbatim from the report it sent back. Its Lean file is `checks/FinsterBridge.lean` (Lean 4.15.0, Mathlib v4.15.0). It matches the SHA-256 the session gave, and the framework session rechecked it: exit 0, 14 theorems, no `sorry`, standard axioms only. Its Python checks and citations have not been rechecked. No repository file was changed by that session.

**Eighth pass from the same session (Dec 28), not rechecked here; its report EIGHT.md went to Billy.** For two cells at κ = 1/8 and any finite set of points with all four eigenvalues free, the action is at least 5.916, 87% of the ten words' value 6.8 (before: 62.5%). Proof as reported: a kernel of 558 numbers whose positivity is checked in exact fractions, plus a computer proof of the pair inequality on about 187,000 cells covering every case, with a rounding bound; the case used is in Lean (Cells.lean, 10 theorems, no `sorry`). Not machine-checked: the split into pieces of U(4), the pair inequality from FOUR.md, the rounding estimate, and the step that joins the parts. It does not prove that the words are least among all points; that stays open.

**Seventh pass from the same session (Dec 27), not rechecked here; its report SEVEN.md went to Billy.** For two cells and any finite set of points with all four eigenvalues free, the action is at least 17/4 at κ = 1/8, which is 62.5% of the ten words' value 34/5 (before: about 41%), and at least 61% for all κ from 3/25 to 1/6. Checked in exact fractions by a separate checker; the new inequalities are in Lean (15 theorems, no `sorry`). Not machine-checked: the split into pieces of U(4), and the pair inequality from FOUR.md. It does not prove that the words are least among all points; that stays open. It corrects SIX.md: most of the gap at the worst points comes from a mixing weight that is linear, not from a missing inequality (numerical, single points).

**Sixth pass from the same session (Dec 26), not rechecked here; its files (SIX.md, Derived.lean, exactcheck.py, certificate_3_25.json) went to Billy.** The full minimum with four free eigenvalues is still open. It reports: (1) among finite sets of points 1 + σU with any radius σ ≥ 1 per point, the words have least action for 3/25 ≤ κ ≤ 1/6 (before: 1/7 to 1/6); the certificate is checked in exact fractions and the pair bounds in Lean, but the splitting into U(4) pieces is a paper argument checked by no one else; (2) tr(xy) and tr(xyxy) do not fix the eigenvalues of xy (Lean); adding e3(xy) does (paper); (3) a weight s = ½(1 + cos∠(X, Y)) lies in [0, 1], so mixtures of valid pair bounds are valid by form (Lean); (4) the worst points for the old bounds are derived by hand (Lean for the derivation); (5) two new pair bounds from Turkevich's inequality (Lean) bring the proved share on a list of worst points to 91.7% (numerical).

**Fifth pass from the same session (Dec 26), at Billy's request, numerical only, not rechecked here; its files (FIVE.md, kernelcheck.py, kernel90.json, and FOUR.md with a correction) went to Billy in that session.** The full minimum on two cells with four free eigenvalues is still not proved. At κ = 1/8, where the words have action 6.8: (1) a correction to FOUR.md section 5: on harder lists the old family of bounds stops at about 99% (7.26 of 7.31 at κ = 1/7); sections 1–4 are not affected; (2) with all three cubic invariants of xy and the limits on e2(xy) and e3(xy), 160 hostile finite lists give the words' value again, within 0.0022; (3) one formula for the whole space reaches 97.7% of the words' value, and a fully written-out one reaches 89.7% and passes a check on about 5 million pairs (sampling, not proof); (4) about 250 direct searches found nothing below the words, which is weak evidence. The best floor with a proof is still 38% at κ = 1/8.

**Fourth pass from the same session (Dec 26), at Billy's request, not rechecked here; its files (FOUR.md, EulerLagrange.lean, fourcheck.py) went to Billy in that session.** Setting: two cells, Finster's full space (Hermitian 4×4, trace 4, four free eigenvalues). It reports: (1) a pair inequality, on paper: with the eigenvalue sizes of xy ordered r1 ≥ r2 ≥ r3 ≥ r4, both r1r4 and r2r3 lie between a2b2a2'b2' and a1b1a1'b1'; (2) the ten words satisfy Finster's Euler–Lagrange condition on the full space for 1/8 ≤ κ ≤ 3/8, with equality only at the words for κ strictly inside (paper proof; Lean checks only the final case analysis); (3) at κ = 1/7 any set with less action must have mean tr x² between 10.0 and 27.0 (the words have 12). Still open: whether the words are the global minimum on the full space; numerical support only.

**Second pass from the same session (Dec 26), at Billy's request, not yet rechecked here.** It corrects five points of this report:
1. "The radius τ is supplied" is superseded. If the record is the causal class and the words must have least action, only τ² = 2 is left. Below 2, other and silent pairs are both timelike; above 2, the words are not least (Lean: `words_lose`).
2. The two-cell question at τ² = 2 is answered yes, with eigenvalues fixed: action ≥ 8n/(2n + 1) for all points 1 + √2·U with U² = 1 and tr U = 0 on ℂ^{2n} (Lean: `least_action`). 2n + 1 mutually other words reach it, and that many exist only for n = 1, 2. Two steps (the two-projection theorem and a Clifford dimension fact) are on paper.
3. For one and two cells the minimizers are only such word sets, with opposites and equal weights (paper, key step in Lean).
4. The boundedness term is now included for 0 ≤ κ ≤ 1 + 1/(2n), eigenvalues fixed (Lean).
5. "Roles reversed" is resolved at τ² = 2 as a pattern match only: other pairs sit on the light-cone edge, where arXiv:2004.11785 also expects commutators not to vanish.

Still open: three cells; two cells with free eigenvalues. Still supplied: Finster's action, the complex space of dimension 2n, the fixed trace. Its files (FORCED.md, Forced.lean, check_forced.py) went to Billy in that session.

**Third pass from the same session (Dec 26), at Billy's request, not rechecked here.** Two cells, points 1 + σU with U² = 1 and tr U = 0 on ℂ⁴, with the radius σ ≥ 1 left free. For 1/7 ≤ κ ≤ 1/6 the action is at least 16/5 + (144/5)κ, and the ten signed words at σ² = 2 reach it. For κ < 1/6, any measure that reaches it has σ² = 2 at every weighted point. So the radius follows from least action alone, with κ supplied (Lean, `FreeRadius.lean`, exit 0, no `sorry`; the two-projection theorem is used on paper). Not proved: points with four different eigenvalues (numerical support only). This replaces "supported conjecture" in its FORCED.md, Question 4, for the free-radius family only. Its files (FREE.md, FreeRadius.lean, numcheck.py) went to Billy in that session. They are too large to send by message (FreeRadius.lean is 111,998 bytes). To check a copy (bytes, sha256): FreeRadius.lean 111998 af828cfea8078069013e793442990e35bfe62ab04394bd25a00ab5db4bd60a2b; Forced.lean 42377 f0fb6a81e5c6313e6e98306a6c72f9f8489a638318d703ee724449d1908bae93; FREE.md 6443 9f575b04b7704725eaf55ca4768deba1573169e52cfdc935dc214519d25fcc61; FORCED.md 13292 8ff59a79ba2d31bae2cf172bad96155d62d6dd1e171ad0ae601c2544b3ce9ba5 (the session's current copy; Billy's earlier copy differs by one note). Recheck with Lean 4.15.0 and Mathlib v4.15.0.

## The answer in one paragraph

Finster's theory and Obelisk both start from pairs, and they meet at one exact place. Take an Obelisk word P and turn it into one of Finster's spacetime points by writing x = 1 + τP, where τ is a radius. For τ² ≥ 2, two different words are **other** exactly when Finster calls their points **spacelike**, and **silent** exactly when he calls them **timelike**. The one exception is a word and its opposite, which are silent but spacelike. So, up to sign, Obelisk's comparison B is Finster's causal relation on these points. At exactly τ² = 2, the six signed words of one cell (±X, ±Y, ±Z) are also a least-action configuration. Finster and Schiefeneder use that same octahedron as their simplest example. I proved a finite version of this in Lean. The match has three limits. The radius τ is supplied, not derived. The meaning is reversed: in Finster's theory spacelike pairs do not interact, and in Obelisk other pairs are the ones that act. And the action cannot choose what fires, because every Obelisk turn is a symmetry of the action. The large claims of Finster's theory (the Standard Model gauge group, three generations, Einstein's equations) use a specific input vacuum and have no counterpart in Obelisk. I found no claim in this repository that Obelisk derives particles.

**Labels**
- **[source]**: a paper or a repository file says it.
- **[Lean]**: I proved it in the attached file `FinsterBridge.lean`.
- **[script]**: I computed it with my own Python script. That is evidence, not a proof.
- **[mine]**: my own reading or a short argument on paper.

---

# Part 1. Finster's theory

"Textbook" means Finster, Kindermann, Treude (Cambridge University Press 2025, arXiv:2411.06450v2). "2016 book" means *The Continuum Limit of Causal Fermion Systems* (Springer 2016, arXiv:1605.04742v3).

## 1.1 The setup

**Definition** [source: textbook, Def. 5.4.1]. Take a complex Hilbert space H and a whole number n, the *spin dimension*. F is the set of all symmetric operators on H of finite rank that have at most n positive and at most n negative eigenvalues. Take a positive measure ρ on F. The triple (H, F, ρ) is a **causal fermion system**.

- **Spacetime** is M = supp ρ, the set of points where the measure lives. So a spacetime point *is* an operator.
- **The spin space** at x is the image x(H). It has dimension at most 2n.
- **The kernel of the fermionic projector** is P(x,y) = π_x y, restricted to the spin space at y. Here π_x is the projection onto the image of x.
- **The closed chain** is A_xy = P(x,y)P(y,x). It has the same nonzero eigenvalues as the product xy (§5.7).

Nothing else is given. Distance, fields and particles must all be read off from ρ.

## 1.2 Causal structure and action

**Causal structure** [source: textbook, Def. 5.6.1]. Let λ₁, …, λ₂ₙ be the eigenvalues of xy. Then x and y are:
- **spacelike** if all |λᵢ| are equal;
- **timelike** if all λᵢ are real and the |λᵢ| are not all equal;
- **lightlike** otherwise.

**An older definition matters below.** The 2013 paper of Finster and Schiefeneder (arXiv:1012.1589, Def. 1.2) says: timelike if all λᵢ are real; spacelike if all λᵢ are complex with the same absolute value. The 2016 book notes the change in §1.1 and says the new form "seems preferable".

**Lagrangian and action** [source: textbook, (5.35), (5.36)]:

L(x,y) = (1/4n) Σᵢⱼ (|λᵢ| − |λⱼ|)²,  S(ρ) = ∬ L(x,y) dρ(x) dρ(y).

L is zero exactly for spacelike pairs. So spacelike pairs do not enter the action.

**The principle.** Make S as small as possible by changing ρ, with three constraints [source: (5.37)–(5.39)]:
- the total volume ρ(F) is fixed;
- ∫ tr(x) dρ is fixed;
- ∬ (Σ|λᵢ|)² dρ dρ ≤ C (the *boundedness constraint*).

The authors say there "does not seem to be a direct way of deriving or even motivating" this principle from other known principles (§5.6). It is postulated.

**Euler–Lagrange equations** [source: Thm 7.1.1]. Put ℓ(x) = ∫ L(x,y) dρ(y) − s. For a minimizer, ℓ is constant on M and takes its smallest value there.

**Direction of time** [source: (5.41)]. C(x,y) = i tr(y x π_y π_x − x y π_x π_y). Its sign says which point is later. This relation need not be transitive.

**Existence** [source: Thm 12.7.1]. Minimizers exist when H is finite-dimensional. For infinite-dimensional H, "the existence theory has not yet been developed" (§5.6).

## 1.3 Small cases: the action prefers discrete points

**The sphere** [source: textbook §6.1]. Take n = 1, H = ℂ², and fix the eigenvalues at 1 ± τ. Then F is a sphere: x = 1 + τ v·σ, with v a unit vector. The Lagrangian is L = max(0, D), with

D = 2τ²(1 + c)(2 − τ²(1 − c)), where c is the cosine of the angle between the points.

What is proved:
- For τ ≤ √2, every minimizer is "generically timelike", and the least action is 4τ² − (4/3)τ⁴. The octahedron reaches it. (arXiv:1012.1589, §5.1 and Cor. 5.1.)
- For τ > √2, the support of every minimizer has empty interior (same corollary; textbook Thm 6.1.1).
- For τ > √6, the support is totally disconnected, with Hausdorff dimension at most 6/7 (Bäuml, Finster, Schiefeneder, von der Mosel 2019; textbook Thm 6.1.2).
- On a circle, for large enough τ, every minimizer is a finite chain of points given in closed form (arXiv:1012.1589, Thm 4.4).

What is only numerical: that every minimizer on the sphere is a finite set of points once τ > √2.

If τ is free to vary, good configurations are "discrete Dirac spheres": evenly spread points, all pairwise spacelike, with a radius that grows with the number of points. That these are the minimizers for many points is a conjecture with numerical support (Finster, Jonsson, Kilbertus 2025, arXiv:2201.06382). The same paper says "only very few examples of exact minimizers are known".

**A slip in the textbook** [script + mine]. Section 6.1 says the uniform measure on the sphere is also a minimizer at τ = √2. That conflicts with the book's own Exercise 6.3 and with the 2013 paper. The uniform measure has action 10/3. The octahedron has 8/3, which is the minimum.

## 1.4 The continuum limit

The method: start from a chosen vacuum in Minkowski space, smear it on a tiny length ε (the *regularization*), add unknown potentials, and ask which potentials satisfy the Euler–Lagrange equations as ε → 0.

**What goes in** [source: textbook §21.3; 2016 book, Ch. 3–5]:
- the Dirac sea: H is spanned by all negative-energy solutions of the Dirac equation;
- spin dimension 2;
- for the full model, eight sectors with three generations each: one neutrino sector and seven massive ones;
- a regularization of the neutrino sector that breaks left–right symmetry;
- several conditions on the regularization;
- the fermion masses.

**What comes out:**

| Claim | Statement in the source | What is still supplied |
|---|---|---|
| Gauge group | 2016 book, Thm 5.3.2: the effective group is U(1)×SU(2)×SU(3), with the Standard Model couplings | The eight-sector vacuum, plus two assumptions: (i) non-abelian left- or right-handed potentials occur; (ii) the mixing matrices make the free gauge group as large as possible |
| Electroweak Lagrangian | Thms 5.4.1, 5.4.2: it matches the Standard Model after symmetry breaking, without the Higgs field, if c₂ = c₃ = c₄ and M₁ = M₃ | Those relations. Prop. 5.4.3 supports them when the top quark is much heavier than the leptons |
| Three generations | §3.7: with fewer than three, certain poles on the light cone cannot be cancelled. With three they can | A one-sector model. More than three is "underdetermined", not excluded |
| Einstein equations | Thms 4.9.3, 5.4.4: linearized gravity with coupling κ ~ δ² (δ is a second small length). The nonlinear form follows from coordinate invariance, up to higher orders in curvature | δ; scaling conditions; Λ stays free |
| Coupling constants and boson masses | They depend on the regularization | Their values are "currently treated as free empirical parameters" (Ch. 1) |

Finster is direct about the gauge group. Without the extra assumptions there is in general "a finite (typically small) number of possible dynamical gauge groups, leaving the freedom to choose one of them as being the 'physical' one." He adds that the procedure "can be criticized as not deriving the structure of the physical interactions purely from the causal action principle and the form of the vacuum" (§5.3).

On generations he writes: "we shall always choose g = 3, noting that this is the smallest number for which one can compensate the logarithmic poles" (§3.7.9). So three is a lower bound plus a preference for a determined system. It is not a derivation from nothing.

## 1.5 Later developments

- **Linearized fields and conservation laws** (textbook Ch. 8, 9). Conserved quantities are double integrals of L-derivatives, with x inside a region Ω and y outside it. These are *surface layer integrals*. A symmetry of L gives one (Thm 9.2.3). Unitary symmetry gives a conserved inner product, which reproduces the Dirac current in the Minkowski vacuum (§9.4). The antisymmetric second variation gives a **symplectic form** (§9.5):
  σ(u,v) = ∫_Ω dρ(x) ∫_{M∖Ω} dρ(y) (∇₁ᵤ∇₂ᵥ − ∇₁ᵥ∇₂ᵤ) L(x,y).
- **Fermionic signature operator and mass oscillation** (textbook Ch. 15). If solutions of different mass decouple after integrating over time (the *strong mass oscillation property*), then a bounded operator S_m exists for each mass (Thm 15.3.1). It splits the solution space without a choice of time coordinate, and so defines the projector. Rigorous under its hypotheses.
- **Quantum fields.** Finster and Kamran (2022, arXiv:2101.10793) define a quantum state by comparing the system with the vacuum and averaging over unitary identifications. Dappiaggi, Finster, Kamran and Reintjes obtain QED dynamics (arXiv:2410.18045) and then non-abelian fields (2026, arXiv:2607.08488), each in "a limiting case". They model many small fields as random. The perturbation series is treated "on a formal level".
- **Entropy.** Two different definitions:
  - a disorder measure relative to the vacuum (Finster 2021, arXiv:2103.14980, Def. 3.3), proved to be ≥ 0 and zero in the vacuum;
  - the fermionic entropy S = tr η(σ), with η(x) = −x log x − (1−x) log(1−x) (Finster, Jonsson, Lottner, Much, Murro 2025, arXiv:2408.01710, Def. 3.1).

  An area law is proved for the regularized Dirac vacuum (Finster, Lottner, Sobolev 2024, arXiv:2310.03493, Thm 1.1).
- **Collapse** (Finster, Kleiner, Paganini 2024, arXiv:2405.19254). In the non-relativistic limit, with Gaussian random fields, they obtain an effective collapse model compatible with the Born rule. A 2025 preprint says it does not heat matter, up to higher-order corrections (arXiv:2511.06392).
- **Gravity, 2026.**
  - Finster and Krpoun (arXiv:2607.13871, Thm 6.8) assume the support is a smooth four-dimensional manifold. They get Einstein's equations with a source of size O(δ²). They say it is "a-priori not clear" whether parts of that source are matter fields or corrections to the geometry.
  - Finster and Fischer (arXiv:2605.30199, Thms 5.2, 5.4) extend the continuum limit to curved spacetimes. Λ stays free, and G depends on the regularization.
  - A link to quantum gravity for non-smooth spacetimes is called "a challenging open problem".
- **Gauge groups, 2026** (Finster, Gresnigt, arXiv:2609.24888). One constraint is isolated: (A_L − A_R)² must be a multiple of the identity. The paper classifies the Lie algebras that satisfy it. Several groups survive; for 4×4 matrices there are four.
- **Also:** a proposed mechanism for the matter–antimatter imbalance (arXiv:2111.05556, 2408.01189).

## 1.6 Status

**Proved mathematics:** existence in finite dimensions; the Euler–Lagrange equations; the sphere and circle results; the conservation laws; the signature operator under its hypotheses; the area law.

**Derived in a limit, from a chosen input and with free parameters:** gauge group, electroweak Lagrangian, generations, gravity.

**Formal or effective:** the quantum field theory limit and the collapse model. For the perturbation expansion of the projector, the textbook says each order is finite, but "it is unknown whether the power series converges" (Ch. 18).

**Missing:** the Dirac sea is known to be a minimizer only "in a specific limiting case when the ultraviolet regularization is removed" (arXiv:2201.06382, §1). The dynamics of the Higgs-like fields is not worked out.

**Critiques and independent work.** I searched OpenAlex (143 matching works, newest 50 viewed), arXiv and the web. I found no published critique. That does not show the theory has been tested. It may show that few people outside the group have checked it. Most papers have Finster as an author. Papers without him, such as Fischer and Paganini (*Class. Quantum Grav.* 43, 045005, 2026), come mostly from the same Regensburg circle.

The sharpest outside check I found is by machine. Google DeepMind published a Lean 4 formalization of the Fischer–Paganini paper. Its README lists six discrepancies with formal witnesses, such as a wrong power of a constant in one formula, and says the later arguments survive the repairs. These concern that paper, not Finster's core theorems. I read the README and part of the definitions file. I did not build it.

---

# Part 2. How Obelisk relates

## 2.0 What the repository already has

More than for Turok or Pusey. The v6 core has a Finster bridge, and it is sound as far as it goes [source: `core/ObeliskV6/Cited/CausalFermion.lean`, `core/ObeliskV6/Bridges/CausalCommutator.lean`, `ObeliskV6/Analysis/Information/CausalAction.lean`]. It proves, for real 2×2 forms at spin dimension 1:
- F is the exterior plus the boundary of Obelisk's cone of forms (det ≤ 0). The interior is excluded.
- L(adj X, Y) = ½ max(0, q([JX, JY])): the Lagrangian is a commutator size.
- There are no lightlike pairs. The timelike–spacelike border is Obelisk's shared-port relation.
- L/W² = (collision probability of the eigenvalue sizes) − 1/(2n), for every n.

I rechecked the second item on 2,000 random real pairs, and its Hermitian version, 2 max(0, η(x,y)² − η(x,x)η(y,y)), on 4,000 pairs [script]. I did not rebuild the core. The framework README reports a full build.

**Five corrections to the repository's own notes** [mine]:
1. The identity is about the pair (adj X, Y), not (X, Y). On the sphere, adj X is the point opposite X. The twisted version is Lorentz-invariant; Finster's own L is not. My script shows both. Notes that call his causal classes "plane types" should say this.
2. The "four-port action" minimum (32, at the harmonic quadruple) is not the causal action principle. No measure is varied.
3. `OPEN.md` lists as "Next" the real principle on finitely many points, and the complex n = 1 case. The attached Lean file now does both, for τ² ≤ 2 and fixed eigenvalues.
4. The December 10 research notes quote Finster as having no general notion of entropy. That quote is from a 2019 paper. He has since defined two (§1.5).
5. The brief for this session says the repository claims to force particle content. I searched for particle content, generations, gauge group, hypercharge, quarks and the Standard Model. I found only passing mentions and other people's papers. "Boson" and "fermion" in `THEORY.md` are names for the words X, Z and XZ in a toric-code model. They are not particles of nature.

## 2.1 Pairs and causal structure: exact, with a supplied radius

A nontrivial signed word P on k cells is a 2ᵏ×2ᵏ matrix with P² = 1 and trace 0. It has 2ᵏ⁻¹ eigenvalues of each sign. So it is a point of F with spin dimension n = 2ᵏ⁻¹.

**Step A. Raw words: today's definition cannot see B.** For two words,

(PQ)² = (−1)^{B(P,Q)}. **[Lean: `raw_silent`, `raw_other`]**

So the eigenvalues of PQ are ±1 if silent and ±i if other. All have size 1. By the current definition every pair is spacelike, and L = 0 for every pair. B sits in the *phase* of the eigenvalues, and Finster's Lagrangian uses only their *sizes*.

**Under the 2013 definition the match is immediate** [mine]. Silent means real eigenvalues, so timelike. Other means non-real eigenvalues of equal size, so spacelike. That is B, with no radius. The definition was later changed, so this is a remark, not a foundation.

**Step B. Shifted words: B is the causal relation.** Put x = 1 + τP and y = 1 + τQ. In Finster's setting the trace must be a fixed nonzero number, because trace zero gives trivial minimizers. So the shift by 1 is natural there. For **other** words, M = xy satisfies

M² − 2M + (1 − τ²)² = 0. **[Lean: `chain_other`]**

The discriminant is 4τ²(2 − τ²). So:

| Pair | τ² < 2 | τ² = 2 | τ² > 2 |
|---|---|---|---|
| other | timelike, L = 2nτ²(2 − τ²) | spacelike, single eigenvalue 1 | spacelike: not real, all of size τ² − 1 |
| silent, different, not opposite | timelike | timelike | timelike, L = 4nτ² + 2n |
| P and −P | spacelike | spacelike | spacelike |
| same word | timelike, L = 8nτ² | same | same |

The "other" row is **[Lean: `other_spacelike`, `other_critical`]**. The silent case is **[Lean: `chain_silent`]** for real eigenvalues. The L values are derived by hand and checked for every pair on one and two cells at six radii [script].

**Verdict.** For τ² ≥ 2, B is Finster's causal relation on the word points, up to the sign of a word, for any number of cells. It is a finite special case. Three things limit it:
1. **The radius is supplied.** Nothing in Obelisk gives τ. Below √2 the match fails.
2. **The meaning is reversed** [mine]. For Finster, spacelike pairs do not interact. In Obelisk, other pairs are the ones where a turn can act, and silent pairs do nothing. It is the same relation with opposite roles.
3. **The words carry no arrow of time.** Each word point uses all of H, so C(x,y) = 0 for every pair [mine; script: zero at n = 1 when H = ℂ², nonzero in dimensions 3 and 4]. This agrees with steps 42–43, where order is counted, not given.

**Rank-one points** [script + mine]. A pure state |v⟩⟨v| is also a point of F, with n = 1. There L = ½|⟨v|w⟩|⁴, so states are timelike unless orthogonal. The action is then half of a known quantity, the second frame potential. Its least value is 1/(f(f+1)), where f is the dimension of H, and it is reached exactly by *2-designs* (evenly spread families of states; Renes et al. 2004). Obelisk's pure memory states are stabilizer states, and those form such a family for any number of cells (Kueng, Gross, arXiv:1510.02767). I checked 6 states (1/6) and 60 states (1/20). So Obelisk's memory states minimize the causal action *among rank-one points*. They are not the overall minimum: Dirac spheres reach about 0.138, which is below 1/6 [source: arXiv:2201.06382].

## 2.2 Spacetime from a measure, and from records

**Opposite sides of one cone.** Obelisk's states have m ≤ 1 and δ = 1 − m² ≥ 0 (step 13). Finster's points at n = 1 have τ ≥ 1, so 1 − τ² ≤ 0. The two regions share only the boundary, the pure states. So a Finster point off the boundary is not an Obelisk state, and its "δ" is not an entropy. This is the core's `in_F_iff` in other words. Same cone, complementary regions.

**Support is not a viable set.** Finster's M is chosen by a global minimum. Obelisk's viable sets are chosen by which moves are legal and what a record can recover. I found no Obelisk step that varies a measure.

**But a real causal variational principle can be built on Obelisk's words.** Two results:

**Theorem 1 [Lean: `action_ge`, `poly_attains`].** Take p mutually other words Γ₁, …, Γ_p. Consider the sphere of points 1 + τ(v·Γ), v a unit vector in ℝᵖ. There L = n·max(0, D), with D as in §1.3 (by hand). For 0 ≤ τ² ≤ 2, every finite weighted measure on this sphere has action at least 2τ²(2 − τ² + τ²/p) per unit of n. The 2p signed words ±Γₐ with equal weights reach it.

- For p = 3 and one cell, the sphere is *all* of F with those eigenvalues. So for 1 ≤ τ² ≤ 2 the six signed words are a true minimizer of Finster's sphere principle. (Below τ = 1 the points leave F.) That is the 2013 octahedron result, reproved for finite measures.
- For p = 2 it is the real case: ±X, ±Z on a circle.
- For two cells the sphere is only part of F. At τ² = 4 my search found a configuration with less action (5.33 against 6.4), so there the words are **not** minimal. At τ² = 2, six searches found nothing below 3.2, the words' value. That case is open.

**The two facts meet at one radius** [mine]. B is the causal relation for τ² ≥ 2. The one-cell words are proved minimal for 1 ≤ τ² ≤ 2. Both hold at τ² = 2, which is Finster's own critical value. Above it the words can lose: at τ² = 4 the twelve points of an icosahedron have action 8/3, against 16/3 for the six words [script].

**Theorem 2 [Lean: `selection`, `mutually_other_le`, `words_select`, `uniform_attains`].** Now allow only word points, with any weights, at τ² ≥ 2. The least action is 4nτ²/(2k + 1). It is reached by a set of 2k + 1 mutually other words with equal weights, and k cells never allow more than 2k + 1.

This is the Motzkin–Straus theorem on graphs (1965) applied to B. The Lean theorem is about the pair costs. The step from the L table to those costs is by hand: split each weight evenly between P and −P. On paper, the minimizers are *only* such sets, because silence costs strictly more than repetition [mine].

So the causal action selects sets of words that are all other to each other: 3 on one cell, 5 on two, 7 on three.

**A caveat.** Both theorems fix the eigenvalues and use L alone. Finster's full principle also has the boundedness constraint. Written with a multiplier it adds κ(Σ|λ|)², which is not zero for spacelike pairs. I did not treat that term.

## 2.3 Action and selection

**The action cannot decide what fires** [mine, short and exact]. A turn acts on words by conjugation with a unitary (step 25). L depends only on the eigenvalues of xy, so it does not change when x and y are both conjugated. So before and after any turn, the action is the same. No rule built from the causal action alone can prefer one turn over another. This is steps 46–48 again, with the action in the role of the comparison.

**The action has its own firing gap.** The number of largest mutually other sets is 1, 6 and 288 on one, two and three cells. On two cells the turns carry each of the six to every other, and none is fixed by all turns [script]. So the action narrows the choice to an orbit and stops. Finster's gauge theorem has the same shape: the constraints leave a short list, and an extra assumption picks one (§1.4). The shape is an analogy. The cause on the Obelisk side is exact symmetry.

**Billy's rule.** "Every positive comparison fires" is a rule about *acts*. The causal action is a rule about *which points exist*. One link is real: in a least-action set of words, every two words that are not opposite compare positively. So by Billy's rule every pair in it acts, and none is idle. The action does not imply the rule, and the rule does not imply the action.

You can always write a rule as "minimize the number of violations". For Billy's rule that is true and empty. I would not call it a variational principle.

**Cost.** AND count is also a minimum, but over circuits, not measures. It has no Euler–Lagrange equation. Analogy only.

## 2.4 Symplectic form and conservation

**Not the same object.** They share a name and one property: both are alternating and bilinear.

| | Finster's σ | Obelisk's B |
|---|---|---|
| Lives on | variations of a whole measure | labels of words |
| Values | real numbers | 0 or 1 |
| Built from | second derivatives of L, across a surface | whether two words commute |
| Main fact | the same on every surface | kept by every turn |

**A test case where they separate completely** [mine + script]. Take one cell with τ² > 2. If P and Q are other, L stays exactly 0 for all small changes of both points. So the pair adds nothing to σ. The point P and its opposite −P also add nothing, if the eigenvalues are kept fixed as in §1.3. So in that setting σ is identically zero on the six-word spacetime, while B is 1 on every pair of words that are not equal or opposite. If the radius may change, the opposite pairs do contribute. On two cells, other pairs still add nothing while the eigenvalues are fixed, and can contribute when they are not.

**Where a turn does appear.** The turn by P is the end of a smooth unitary path generated by P. By Finster's Noether-type theorem, every such path gives a conserved surface layer integral (textbook §9.4). So on his side a word matches a *conserved current*, not a value of σ. Step 23 (which turns conserve a charge) has the same shape as Noether's theorem. It is not an instance of Finster's theorem.

## 2.5 Generations, gauge group, spin dimension

**One exact contact.** Finster and Gresnigt's constraint asks for spaces of Hermitian matrices in which every element squares to a multiple of the identity. Take the span of some words. For two words:
- if P and Q are other, (aP + bQ)² = a² + b² **[Lean: `clifford_other`]**;
- if they are silent, (P + Q)² = 2 + 2PQ, which is not a multiple of the identity when Q ≠ ±P **[Lean: `clifford_silent`, for the formula]**.

So a span of words meets the constraint exactly when the words are mutually other. The largest size is 2k + 1. That matches their examples: three Pauli matrices for 2×2 and five gamma matrices for 4×4. Theorem 2's minimizers and this constraint pick out the same sets. Both follow from "all eigenvalues of equal size" [mine].

**Everything else, compared bluntly:**

| | Finster | Obelisk |
|---|---|---|
| Gauge group | U(1)×SU(2)×SU(3), from an eight-sector vacuum and two assumptions | ℤ/2 labels on a graph (steps 35–38). No continuous gauge group |
| Generations | At least 3, for solvable field equations; 3 chosen | Nothing |
| Particles, masses | Masses put in; couplings depend on the regularization | Nothing |
| Spin dimension | Chosen: n = 2 for Dirac particles | Word points have n = 2ᵏ⁻¹, set by the number of cells |
| Gravity | Einstein's equations in a limit | Cited, not derived (`FRAMEWORK.md` §12) |

**Do not link the threes.** One cell has 3 mutually other words because 2k + 1 = 3. Finster's 3 comes from counting equations that cancel poles on the light cone. I see no connection.

## 2.6 Entropy, entanglement and the state

**Same formula, mode by mode.** Finster and coauthors use D = (1 + e^{−H})⁻¹ to link the one-particle density D to the modular Hamiltonian H (arXiv:2408.01710, (2.15)). With D = (1 + m)/2 this is H = log((1 + m)/(1 − m)), which is step 17 [script]. Their η is the entropy of Obelisk's two-valued answer with probability D. This is standard Fermi–Dirac statistics. It is a shared textbook fact, not evidence for either theory.

**Same extreme point, different distributions.** L = 0 means the sizes |λᵢ| are all equal, which is maximum entropy for those weights (core, `action_eq_zero_iff`). Step 13 says other words give a fair coin, which is maximum entropy for the *answer*. At τ² ≥ 2 the two conditions pick out the same pairs of words, apart from P with −P. But one entropy is about eigenvalue sizes and the other about probabilities.

**A related reading on their side.** Fischer and Paganini show that L is four times a variance, for a class that includes the Minkowski vacuum. They call the theory "completely relational". That is the closest statement to Obelisk's outlook in this literature [mine].

**The state: no match.** Obelisk's state is a class of histories with the same futures. Finster's state compares an interacting spacetime with the vacuum at one time. The measure ρ holds the whole spacetime at once, so there is no history to merge. The 2021 entropy has no Obelisk counterpart.

## 2.7 What each could give the other

**Obelisk could offer:**
- **Kernel-checked minimizers in small dimensions.** This gap looks real. DeepMind's formalization already has the general definitions: F, the causal classes, L, the action, the constraints and the Euler–Lagrange function. Do not redo them. Its README lists no theorem about minimizers. The attached file has two.
- **Next targets, in order:** the two-cell case at τ² = 2; the circle theorem (Thm 4.4); the icosahedron range; uniqueness in Theorem 2; the boundedness term.
- **A clear statement of where selection stops,** by symmetry.

**Obelisk would have to borrow:** the radius τ; a complex Hilbert space; a measure and its constraints; and, for any physics, the Dirac sea, the regularization and the continuum limit.

## 2.8 Open questions

**Finster's side**
- Existence of minimizers in infinite dimensions.
- Exact minimizers beyond tiny cases, and the Dirac-sphere conjecture.
- How much depends on the unknown regularization; the values of couplings and Λ.
- Why this gauge group rather than another allowed one.
- Dynamics of the Higgs-like fields; convergence of the expansions.
- Checks by people outside the group.

**Obelisk's side**
- Is there any Obelisk reason to pass from P to 1 + τP, and to take τ² = 2? Without one, the match is a fact about two formalisms, not a derivation.
- Are the ten signed words of a mutually other set minimal on two cells at τ² = 2, among all points with those eigenvalues?
- Can the reversal of roles (spacelike is inert, other is active) be explained, or is it a real conflict of meaning?
- Does any Obelisk quantity act as a measure that is varied?

---

# Points of contact

| Point | Finster | Obelisk | Verdict |
|---|---|---|---|
| Raw words | All pairs spacelike, L = 0 | B | **No match** today; exact under the 2013 definition |
| Shifted words, τ² ≥ 2 | Causal relation | B | **Finite special case**; radius supplied, roles reversed |
| Six words, one cell, τ² ≤ 2 | Octahedron minimizer | ±X, ±Y, ±Z | **Same object** [Lean, finite measures] |
| Least action among words | Discrete support | 2k + 1 mutually other words | **Exact theorem** in a restricted setting |
| Clifford condition (2026) | (A_L − A_R)² = c | Mutually other words | **Same condition** on spans of words |
| Lagrangian, n = 1 | L | Commutator size (v6 core) | **Same object**, for the pair (adj X, Y) |
| Cone | det ≤ 0 | States have det ≥ 0 | **Complementary**; only the boundary is shared |
| Pure memory states | Rank-one points | Stabilizer states | **Minimizers among rank-one points only** |
| Selection | Leaves an orbit or a list | Firing gap | **Analogy**; the action cannot see turns |
| Billy's rule | Which points exist | Which acts happen | **Different kinds of rule**; compatible |
| Symplectic form | σ, a real two-form | B over GF(2) | **Different objects**; σ = 0 on the one-cell example with fixed eigenvalues |
| Conservation | Noether-type theorem | Step 23 | **Analogy** |
| Entropy per mode | D = (1 + e^{−H})⁻¹ | Step 17 | **Same standard formula** |
| State | Compared with the vacuum | Same futures | **No match** |
| Gauge group, generations, gravity | Derived in a limit from a chosen vacuum | None | **No match** |

---

# What I checked, and how

- **Lean 4.15.0 with Mathlib v4.15.0**, `FinsterBridge.lean`: 14 theorems, exit 0, no `sorry`, only `propext`, `Classical.choice` and `Quot.sound`. Eigenvalue facts are stated through the polynomial the closed chain satisfies. The file does not define F or a general measure.
- **Python:**
  - every pair of word points on one and two cells, at six radii; raw words on three cells;
  - the counts 1, 6 and 288, and the single orbit on two cells;
  - 400 random starts per case for Theorem 2;
  - seven local searches over two-cell points: six at τ² = 2, one at τ² = 4;
  - stabilizer states; the time function C; icosahedron against octahedron; the uniform measure;
  - the core identity on random pairs; behaviour of L near other and opposite pairs.
- **Not checked:** the v6 core build; the DeepMind build; any of Finster's proofs.
- **Quotes** from the two books and the papers were matched word for word against the arXiv texts [script].
- **How much I read.** Main definitions and theorem statements in both books, and in arXiv:1012.1589 and 2201.06382. Key theorems or sections in 2103.14980, 2408.01710, 2504.19272, 2605.30199, 2607.13871 and 2609.24888. Introductions or abstracts of the rest.
- **Novelty.** I make no claim that Theorems 1 and 2 are new. I did not search for prior statements beyond the sources listed.

# References

**Books**
- Finster, *The Continuum Limit of Causal Fermion Systems*, Springer, Fundam. Theor. Phys. 186 (2016), arXiv:1605.04742
- Finster, Kindermann, Treude, *Causal Fermion Systems: An Introduction to Fundamental Structures, Methods and Applications*, Cambridge University Press (2025), arXiv:2411.06450

**Variational principles**
- Finster, Schiefeneder, Arch. Rational Mech. Anal. 210, 321 (2013), arXiv:1012.1589
- Bäuml, Finster, Schiefeneder, von der Mosel, Calc. Var. 58, 205 (2019), arXiv:1808.09754
- Finster, Jonsson, Kilbertus, Commun. Math. Sci. 23, 2041 (2025), arXiv:2201.06382

**Gravity and gauge groups**
- Finster, Fischer, Lett. Math. Phys. 116, 137 (2026), arXiv:2605.30199
- Finster, Krpoun, Ann. Henri Poincaré (2026), arXiv:2607.13871
- Finster, Gresnigt, arXiv:2609.24888 (2026)

**Quantum fields and collapse**
- Finster, Kamran, Ann. Henri Poincaré 23, 1359 (2022), arXiv:2101.10793
- Dappiaggi, Finster, Kamran, Reintjes, Ann. Henri Poincaré 27, 1885 (2025), arXiv:2410.18045
- Dappiaggi, Finster, Kamran, Reintjes, Lett. Math. Phys. 116, 147 (2026), arXiv:2607.08488
- Finster, Kleiner, Paganini, J. Phys. A 57, 395303 (2024), arXiv:2405.19254
- Finster, Paganini, arXiv:2511.06392 (2025)

**Entropy**
- Finster, Lett. Math. Phys. 111, 129 (2021), arXiv:2103.14980
- Finster, Lottner, Sobolev, Adv. Theor. Math. Phys. 28, 1933 (2024), arXiv:2310.03493
- Finster, Jonsson, Lottner, Much, Murro, Math. Phys. Anal. Geom. 28, 7 (2025), arXiv:2408.01710

**Matter–antimatter imbalance**
- Finster, Jokel, Paganini, Class. Quantum Grav. 39, 165005 (2022), arXiv:2111.05556
- Finster, van den Beld-Serrano, J. Geom. Phys. 207, 105346 (2025), arXiv:2408.01189

**By others**
- Fischer, Paganini, Class. Quantum Grav. 43, 045005 (2026), arXiv:2504.19272
- Google DeepMind, Lean 4 formalization of arXiv:2504.19272, github.com/google-deepmind/formal-papers-2025
- Motzkin, Straus, Canad. J. Math. 17, 533 (1965)
- Renes, Blume-Kohout, Scott, Caves, J. Math. Phys. 45, 2171 (2004), arXiv:quant-ph/0310075
- Kueng, Gross, arXiv:1510.02767 (2015)
