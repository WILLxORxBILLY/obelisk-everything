# X2. Independent source check of twenty claims

Date: 2026-11-26. Checker: independent agent, no trust placed in the four research notes.
Every source below was fetched today with `curl -A "research-reader/1.0"` and read from the saved
copy. arXiv PDFs were turned to text with `pypdf` (no `pdftotext` on this machine). Nothing here is
from memory; where a point is my own arithmetic it says so.

Saved copies and scripts (session scratch, not durable):
`/private/tmp/claude-501/-Users-will-Developer-obelisk-v3/032cd83c-539a-41ea-96ac-75eff00f78d4/scratchpad/x2/`
(`dl/` holds the sources, `scripts/kw_check.py` is the numerical check for claims 1 and 3).

Quotations are kept to a few words; the rest is paraphrase.

## Verdicts

| # | Claim | Verdict |
|---|---|---|
| 1 | Shao, TASI lectures: (a) fusion rules, (b) unitary times projector, (c) "no interesting non-invertible symmetry in quantum mechanics", (d) symmetry only at critical coupling, (e) section 8 constraint | CONFIRMED (all five parts) |
| 2 | Seiberg, Seifnashri, Shao: "the co-existence of order and disorder" | CONFIRMED |
| 3 | Own derivation: (1 + η)/2 sends all-up and all-down to one vector and their difference to zero | CONFIRMED (by hand and numerically) |
| 4 | Wikipedia: polarized = pure, unpolarized = maximally mixed, degree = length of the vector | CONFIRMED (wording note: the pages say "½ × identity", not "maximally mixed") |
| 5 | P² = V² + D² (Eberly, Qian, Vamivakas) | CONFIRMED |
| 6 | Bialynicki-Birula: no position operator for massless particles with spin, and the reason | CONFIRMED WITH A CORRECTION |
| 7 | Wikipedia "Chirality (physics)": only left-chiral fermions in the charged weak interaction | CONFIRMED |
| 8 | Dualizable = finitely generated projective; invertible = locally free of rank one | CONFIRMED WITH A CORRECTION |
| 9 | Orientable / oriented; polarizable / polarized | CONFIRMED WITH A CORRECTION |
| 10 | Arıkan: (a) polarization, (b) "channel-specific designs", (c) Z recursion | CONFIRMED (all three parts) |
| 11 | SEP "Formal Learning Theory": characterization theorem; swans example | CONFIRMED |
| 12 | Israeli and Goldenfeld: irreducible automata with predictable coarse-grainings; rule 110 | CONFIRMED (bibliographic note on title and year) |
| 13 | Wikipedia "Schur's lemma" | CONFIRMED |
| 14 | Levin 2019 and 2022: (a) binding mechanism, (b) stand-alone "polarized/polarization", (c) "partially erases" | CONFIRMED (all three parts; two small notes) |
| 15 | Kawecki and Ebert: "local vs. foreign" preferred as diagnostic | CONFIRMED |
| 16 | Li and Bowerman: polarization along a random axis without cues | CONFIRMED (authors add "nonphysiological") |
| 17 | Kant 1768: (a) not in the internal relations of the parts, (b) a lone hand is right or left | CONFIRMED |
| 18 | Aristotle, Metaphysics Θ.9 and De Caelo 2.2 | CONFIRMED |
| 19 | SEP: Lewis's marks of an intrinsic property; Shoemaker's key | CONFIRMED WITH A CORRECTION |
| 20 | Wikipedia "Error threshold (evolution)": Eigen's paradox | CONFIRMED |

**Count: CONFIRMED 16. CONFIRMED WITH A CORRECTION 4 (claims 6, 8, 9, 19). NOT FOUND IN THE SOURCE 0.
CONTRADICTED 0. Sources not reached: none.**

The four corrections, in one line each:
- **6.** The reason is given by the source as a "simple heuristic explanation" credited to Pryce; the
  clause tying the divergence condition to transversality and two-dimensional polarization is the
  physics note's own gloss, not in the source's section 8.
- **8.** "Invertible = locally free of rank one" is a definition on Wikipedia's "Invertible module"
  (and it requires finitely generated); the "if and only if" is on "Invertible sheaf". nLab's
  "invertible object" says nothing about modules. And "finitely generated projective = locally
  free" (M R9) is true on Wikipedia's page only over Noetherian rings; the page gives a
  counterexample otherwise.
- **9.** Wikipedia's "Hodge structure" defines "polarized" and uses "polarizable" once without
  defining it. The reading "polarizable = one exists" is not stated on that page.
- **19.** "A lonely object could have it" is not one of Lewis's marks. The entry attributes that test
  to Kim and reports Lewis's objection to it. Lewis's second mark is that the thing has the
  property "in virtue of the way that thing itself, and nothing else, is".

---

## The checks

### 1. Shao, "What's Done Cannot Be Undone: TASI Lectures on Non-Invertible Symmetries"

Source opened: https://arxiv.org/pdf/2308.00747 (v2, 30 Mar 2024, 95 pages).

**(a) η² = 1, ηD = Dη = D, D × D = 1 + η.** Eq. (3.13), section 3.1, stated for the three lines
of the Ising field theory acting on the untwisted Hilbert space. The text adds that D "annihilates
the state |σ⟩" and that no inverse line exists. The same algebra reappears as eq. (6.11).
Verdict: CONFIRMED.

**(b) Lattice operator = unitary times (1 + η)/2; kills all Z2-odd states.** Section 3.3.1.
η = product of X on every site (eq. 3.42). U_KW is defined in eq. (3.46) and called "unitary (and
in particular, invertible)". Eq. (3.48): D = U_KW (1 + η)/2. Next sentence: D "annihilates all the
Z2-odd states". Two things the claim leaves out and the draft should not get wrong:
- U_KW alone is not a symmetry; it fails to commute with H because of one term at the last site.
  The projector is what repairs that.
- The lattice algebra is not the continuum one. Eq. (3.51): D² = ½(1 + η) T with T a one-site
  translation, and the lattice D is 1/√2 times the continuum D on low states (eq. 3.52).
Verdict: CONFIRMED.

**(c) "No interesting non-invertible symmetry in quantum mechanics", and the reason.** Section
2.4.2, last sentence, in those words. The reason given: symmetries generated by topological local
operators (point operators; in d spacetime dimensions these are (d−1)-form symmetries, and quantum
mechanics is d = 1) have no notion of a simple operator. There is "no preferred integral basis", and
one may take any linear combination with complex coefficients. Section 2.4.1 gives the underlying
point: a point operator cannot be used as a defect to twist the Hilbert space, so the rule that
forces non-negative integer coefficients does not apply. Footnote 6 softens the sentence: it is "not
to say that they are not useful"; the notion of non-invertibility is "unclear" there. The same
section calls the projector C = I + η a "trivial" example, and section 5 says 1 + η is "not a simple
operator/defect" because it is a sum of invertible ones.
Verdict: CONFIRMED. This supports the draft's item 10 as written.

**(d) A symmetry of the Hamiltonian only at the critical coupling.** Eq. (3.50): "DH = HD, for
g = 1". Footnote 33 (to eq. 6.10): away from the critical point the Kramers–Wannier map is "not a
duality" of one system but a map from the high-temperature phase to the low-temperature phase.
I also checked it numerically (below): the commutator of D with H vanishes at g = 1 and does not at
g = 0.5 or g = 2.
Verdict: CONFIRMED.

**(e) Section 8.** Section 8.1: for a conformal field theory deformed by a relevant operator that
preserves a line L, if ⟨L⟩ is not in Z≥0 then the low-energy phase "cannot be gapped with a unique
ground state". Scope as stated by the source: 1+1 dimensions; the condition is sufficient, "not
necessary" (an anomalous invertible symmetry has ⟨L⟩ = 1 and is excluded too). For the Ising line,
⟨D⟩ = √2.
Verdict: CONFIRMED.

### 2. Seiberg, Seifnashri, Shao on the lattice symmetry

Source opened: https://arxiv.org/pdf/2401.12281 (v2, 17 May 2024), "Non-invertible symmetries and
LSM-type constraints on a tensor product Hilbert space".

The phrase appears once, p. 48, section 4.2 ("LSM-type constraint"): the D symmetry "forces the
co-existence of order and disorder", with a citation to O'Brien and Fendley 2018. Context: the
argument that a finite-range Hamiltonian commuting with D is invariant under gauging the Z2
symmetry; gauging exchanges the ordered and the disordered phase; so one ordered phase alone, or one
disordered phase alone, is incompatible with D. The least a gapped system can have is two ordered
states and one disordered state. If D is slightly broken with Z2 kept, the degeneracy lifts, so the
D-invariant gapped theory sits at a first-order transition between the two phases. The abstract
states the overall result: no unique gapped ground state; the system is either gapless or gapped
with three (or a multiple of three) ground states.

One caution for the draft: the phrase describes the gapped alternative only. The other alternative
is gapless (the critical Ising chain), where there is no order to co-exist with.
Verdict: CONFIRMED.

### 3. Own derivation: what (1 + η)/2 does to "all up" and "all down"

Source for the definitions: Shao eq. (3.42) and (3.48), as in claim 1. The calculation is mine.

Write |U⟩ for all spins up and |D⟩ for all spins down in the Z basis. η flips every spin, so
η|U⟩ = |D⟩ and η|D⟩ = |U⟩. Let P = (1 + η)/2.

- P|U⟩ = (|U⟩ + |D⟩)/2 and P|D⟩ = (|D⟩ + |U⟩)/2. The same vector.
- P(|U⟩ − |D⟩) = (|U⟩ − |D⟩ + |D⟩ − |U⟩)/2 = 0.

So yes to both. Since U_KW is unitary, the full operator D = U_KW·P also sends the two states to one
vector and their difference to zero. The common image has length 1/√2, not 1.

Numerical check, N = 3, 4, 5, 6 sites, with U_KW built from eq. (3.46)
(`scripts/kw_check.py`, run with the repo's `ase` pixi environment, numpy 2.5.5): U_KW unitary to
1e-14; P² = P; |P U − P D| = 0; |P(U − D)| = 0; |P U| = 0.7071; |D U − D D| = 0; [D, H] = 0 at g = 1
to 1e-15, and nonzero at g = 0.5 and g = 2; [U_KW, H] nonzero at g = 1; rank of D is half the
dimension; ηD = Dη = D.

Two limits on what this shows. The states |U⟩ and |D⟩ are the exact ground states only at g = 0,
where D is not a symmetry; at g = 1, where it is, there is no ordered pair. The physics note already
says this. And the result is a fact about the projector (1 + η)/2 alone: it holds for any state and
its η-image, with or without U_KW.
Verdict: CONFIRMED.

### 4. Wikipedia: polarized light and the density matrix

Sources opened (API plain-text extracts):
https://en.wikipedia.org/wiki/Unpolarized_light , https://en.wikipedia.org/wiki/Density_matrix ,
https://en.wikipedia.org/wiki/Bloch_sphere , https://en.wikipedia.org/wiki/Stokes_parameters .

- Pure. "Density matrix", section "Example: light polarization": light polarization is given as
  "an example of pure and mixed states"; a single photon in α|R⟩ + β|L⟩ covers linear, circular and
  elliptical polarization. "Unpolarized light": a Jones vector represents "a pure state of
  polarization".
- Unpolarized. "Density matrix": unpolarized light cannot be written as any such superposition; it
  is a statistical ensemble, and its density operator is ½ times the 2×2 identity. The two
  ensembles (R/L and H/V) are "completely indistinguishable experimentally".
- Length. "Unpolarized light", Poincaré sphere section: fully polarized states lie on the
  unit-radius sphere; partially polarized states lie inside at distance √(S1'² + S2'² + S3'²) from
  the origin. "Stokes parameters": (Ip, 2ψ, 2χ) are the spherical coordinates of (S1, S2, S3), with
  p "the degree of polarization"; the normalized Stokes parameters "correspond to the coordinates of
  the Bloch vector".

Wording note. The words "maximally mixed" are in none of the four extracts. Wikipedia writes the
state as ½ × identity; "completely mixed" is used once, for one photon of an entangled pair. And the
"Bloch sphere" extract never mentions polarization: the link between the two spheres is made on
"Unpolarized light" and "Stokes parameters".
Verdict: CONFIRMED.

### 5. P² = V² + D²

Source key PCT in `P-physics.md` is Eberly, Qian, Vamivakas, "Polarization Coherence Theorem".
Opened: https://arxiv.org/pdf/1712.10046 (v1, 28 Dec 2017; "Optica Memorandum, 2 pages"). Read in
full.

- The relation: eq. (10), P² ≡ D² + V², called "a tight equality" in the abstract.
- Definitions: V = 2|⟨Φa*Φb⟩|/(Ia + Ib) is fringe visibility (eq. 3); D = |Ia − Ib|/(Ia + Ib) is
  distinguishability (eq. 4); P = √(1 − 4 Det W/(Tr W)²) with W the 2×2 coherence matrix of the same
  two components (eq. 7, 8).
- Without P: V² + D² ≤ 1 (eq. 5), from the Schwarz inequality.
- Conditions. A field with two orthogonal components (two slits, or two polarization directions,
  or any two orthogonal modes). Classical statistical optics; the single-photon version is deferred
  to later work. V, D and P must all be computed for the same pair. The identity is plain algebra
  on a 2×2 matrix ("elementary arithmetic").
- The paper says in so many words that polarization "is a two-party property", as the physics note
  reports.

The note's further statement that P does not depend on the chosen pair while V and D do is not
stated in this paper. It follows from P being built from the determinant and the trace; that step is
mine, not the source's.
Verdict: CONFIRMED.

### 6. Bialynicki-Birula: no position operator for massless particles with spin

Sources opened:
- BB05: https://arxiv.org/pdf/quant-ph/0508202 , "Photon wave function". The arXiv copy is dated
  2005 but the title page says Progress in Optics XXXVI, 1996.
- BB09: https://arxiv.org/pdf/0903.3712 , "Why photons cannot be sharply localized".

BB05 section 8: after Newton and Wigner (1949) and Wightman (1962), position operators and localized
states can be defined for massive particles and for massless particles of spin 0, "but not for
massless particles with spin". So the position operator "in the sense of Newton and Wigner" does not
exist for photons. The reason is offered as "a simple heuristic explanation", credited to Pryce
(1948): multiplying the photon wave function by r "destroys the divergence condition (1.6)".
Eq. (1.6) is ∇·F = 0. Also in section 8: even for massive particles two observers in relative motion
"would not quite agree" on the region.

BB09 gives a different, operational reason: sharp localization is impossible under their definition
(energy density and photon number density keep a tail; the electric or the magnetic footprint, not
both, can be sharp, and only for an instant), so a position operator compatible with that definition
does not exist. Eq. (7) shows the helicity operator acting as a non-local integral in position
space; eq. (8) gives the projectors (1 ± χ)/2.

Correction. `P-physics.md` R4 writes the reason as: multiplying by position destroys the divergence
condition, "which is the transversality that makes polarization two-dimensional", tagged
`[read: BB05 §8]`. The first half is in the source. The second half is not: section 8 does not
mention transversality or the number of polarization components. That link is correct physics as
far as I can tell, but it is the note's inference and should be tagged as such. The source also
marks the whole explanation as heuristic; the theorem is Newton–Wigner–Wightman's.
Verdict: CONFIRMED WITH A CORRECTION.

### 7. Wikipedia "Chirality (physics)"

Source opened: https://en.wikipedia.org/wiki/Chirality_(physics) (extract).

Section "Chiral theories": physicists "have only observed or inferred left-chiral fermions and
right-chiral antifermions" in the charged weak interaction. The same section: the coupling of the
charged weak interaction is proportional to the projection operator ½(1 − γ5), which is what breaks
parity. Note the wording is observational ("observed or inferred"), and the page adds that chirality
equals helicity only for massless fields.
Verdict: CONFIRMED.

### 8. Dualizable and invertible modules

Sources opened: https://ncatlab.org/nlab/show/dualizable+object ,
https://ncatlab.org/nlab/show/invertible+object , https://ncatlab.org/nlab/show/projective+module ,
https://en.wikipedia.org/wiki/Projective_module , https://en.wikipedia.org/wiki/Invertible_module ,
https://en.wikipedia.org/wiki/Invertible_sheaf . (nLab has no page "invertible module": 404.)

- Dualizable. nLab "dualizable object", example "dualizable modules": over a commutative ring the
  dualizable objects are "precisely finitely generated projective modules" (citing Dold and Puppe
  1984). nLab "projective module" lists the same equivalence, together with "finite locally free"
  in the sense of a finite cover by localizations. Confirmed.
- Invertible, abstract. nLab "invertible object": a dualizable object whose unit and counit maps are
  isomorphisms. The page says nothing about modules or rank.
- Invertible, modules. Wikipedia "Invertible module": a finitely generated module is "said to be
  invertible if it is locally a free module of rank 1"; then its dual is its inverse under tensor
  product. This is a definition plus one direction. The two-way statement is on "Invertible sheaf":
  on a locally ringed space a sheaf is invertible "if and only if it is locally free of rank one",
  and on Spec R it comes from a rank-one projective module.

Corrections.
1. The "exactly when" for invertible modules is not on the two pages the claim names. Cite
   "Invertible sheaf" for it, and keep "finitely generated" in the statement.
2. `M-mathematics.md` R9 writes "Finitely generated projective = locally free", citing Wikipedia
   "Projective module". That page says a projective module is locally free, and that the converse
   holds for finitely generated modules over Noetherian rings. It then gives a counterexample over a
   non-Noetherian (Boolean) ring: finitely generated, locally free at every prime, not projective.
   The safe statement is nLab's: finitely generated projective = finite locally free on a finite
   cover.
Verdict: CONFIRMED WITH A CORRECTION.

### 9. "-able" against "-ed"

Sources opened: https://en.wikipedia.org/wiki/Orientability ,
https://en.wikipedia.org/wiki/Hodge_structure (extracts).

- Orientability, lead: a space is orientable if a consistent definition of clockwise exists; then
  there are two, and "a choice between them is an orientation". Section on surfaces: with a
  consistent choice made, the surface "is called oriented". Confirmed exactly.
- Hodge structure: "A polarized Hodge structure" consists of a Hodge structure and a non-degenerate
  integer bilinear form Q, called the polarization, with sign and positivity conditions. So
  "polarized" is a structure with a chosen form. Confirmed.
- "Polarizable" occurs twice in the extract: once in the phrase "rational pure polarizable Hodge
  structures" (reporting Patrikis 2016) and once in that paper's title. It is never defined.

Correction. `M-mathematics.md` P8 says mathematics uses "polarizable" for "one exists", tagged
`[read] W:Hodge structure`. The page shows the word in use but does not give that meaning. The
contrast is fully documented on Wikipedia for orientable/oriented only; for polarizable/polarized
the "-able" half needs another source or an inference tag.
Verdict: CONFIRMED WITH A CORRECTION.

### 10. Arıkan, "Channel polarization"

Source opened: https://arxiv.org/pdf/0807.3917 (v5, 20 Jul 2009).

**(a)** Abstract: out of N copies of a channel W one can synthesize N channels such that, as N
grows, the fraction with symmetric capacity near 1 approaches I(W) and the fraction near 0
approaches 1 − I(W). This is a statement about fractions of the family: all but a vanishing share.
Verdict: CONFIRMED.

**(b)** Section I.C.4: "Polar codes are channel-specific designs"; a polar code for one channel may
not be one for another. Section I.D speaks again of a "channel-specific criterion" for choosing the
rows.
Verdict: CONFIRMED.

**(c)** Proposition 5, eq. (26)–(28): Z(W″) = Z(W)²; Z(W′) ≤ 2Z(W) − Z(W)²; Z(W′) ≥ Z(W) ≥ Z(W″).
Equality in the second holds exactly for the binary erasure channel. W″ is the better branch, W′ the
worse.
Verdict: CONFIRMED.

### 11. SEP "Formal Learning Theory"

Source opened: https://plato.stanford.edu/entries/learning-formal/ .

- Theorem, section 3.3: there is a learner that reliably identifies a correct hypothesis from H "if
  and only if" each hypothesis is "a finite or countable disjunction of refutable hypotheses". Proof
  credited to Kelly 1996, ch. 3.3. Setting: H is a finite or countably infinite set of mutually
  exclusive hypotheses that jointly cover the background assumptions; "identifies" means that after
  finitely many observations the learner conjectures the right one and keeps it.
- Example, sections 1.4 and 3.3: "All but finitely many swans are white" against the same for black.
  Neither is falsifiable; a majority rule with a cut-off still settles on the right one; and each is
  the disjunction "at most 1 swan is black or at most 2 …".
Verdict: CONFIRMED.

### 12. Israeli and Goldenfeld

Source opened: https://arxiv.org/pdf/nlin/0309047 (v2, 19 Dec 2003) and its abstract page.

Bibliographic note. The arXiv title is "On computational irreducibility and the predictability of
complex physical systems", dated 2003. The arXiv record shows no journal reference, so I could not
confirm the 2004 journal title or year from what I fetched.

- Abstract: computationally irreducible processes "can be predictable and even computationally
  reducible at a coarse-grained level".
- Rule 110 (p. 4): universal, "and is therefore" irreducible. Two kinds of coarse-graining are
  reported. (i) Onto automata with smaller alphabets outside the elementary family (for supercell
  size 6, 64 states onto 63 symbols; larger reductions at sizes 7 to 11). (ii) Onto rule 0, using
  supercells of five cells: "01010" maps to 1 and every other block to 0. This works because rule
  110 never generates "01010". Rule 0 sends everything to the empty configuration in one step.
- The authors' own weight on it: a predictable coarse-grained dynamics "(however trivial)"; rule 110
  is to their knowledge "the only proven" irreducible elementary rule, so this is the only
  irreducible-to-reducible case between elementary rules they found. They add that non-trivial
  cases can exist in principle (a product of rules 110 and 128).
Verdict: CONFIRMED.

### 13. Wikipedia "Schur's lemma"

Source opened: https://en.wikipedia.org/wiki/Schur%27s_lemma (extract).

Lead: if M and N are finite-dimensional irreducible representations of a group and φ is a linear map
from M to N that commutes with the action, then "either φ is invertible, or φ = 0". The lead states
the group case for finite-dimensional representations; the page later gives versions for algebras
and modules.
Verdict: CONFIRMED.

### 14. Levin 2019 and Levin 2022

Sources opened:
https://www.frontiersin.org/articles/10.3389/fpsyg.2019.02688/full (2019, "The Computational
Boundary of a 'Self'"),
https://www.frontiersin.org/articles/10.3389/fnsys.2022.768201/full (2022, "Technological Approach
to Mind Everywhere"). Counts were made by script on the page text, split at the "References"
heading.

**(a) The binding mechanism.** 2019, the gap-junction passage: cells coupled "into networks via gap
junctions" measure and act on the same data, and "physiological connectivity is the binding
mechanism" for larger unified Selves. The next sentence names bioelectric networks "mediated by gap
junctions". 2022, summary list: gap junctions are "a unique scaling mechanism".
Verdict: CONFIRMED.

**(b) Stand-alone "polarized" / "polarization".**
- 2019, text before References: 0. Compounds only: "depolarizing" 1, "hyperpolarization" 1.
  In the reference list: "polarized" once (the title of a cited 2016 paper on chemotactic cells) and
  "polarity" twice (cited titles).
- 2022, whole page: 0. Before References: "depolarized" 3, "depolarization" 3, "hyperpolarizing" 1,
  "polarity" 1 ("planar polarity of tissues").
So neither word is used by Levin in his own text in either paper. The biology note's "0 times in
each" for main text holds.
Verdict: CONFIRMED.

**(c) "Partially erases".** 2022 only. Summary list: gap junctions wipe "ownership information on
signaling molecules", and this "partially erases the informational identity" of the cellular
subunits. Body: coupling promotes a larger Self by "partially erasing the mnemic boundaries" between
the parts. The 2019 paper has no such phrase (its one "erasing" is about a set point, in the Zen
passage).
Verdict: CONFIRMED. Cite it to 2022, not to both.

Small note, not one of the claims: the biology note counts "gap junction" 9 times in the 2019 paper.
My count on the full text before References is 16 (15 without the acknowledgements). The note read
only some sections. The 2022 counts match mine (32, plus 17 "GJ"; "depolariz-" 6).

### 15. Kawecki and Ebert, "Conceptual issues in local adaptation"

Source opened: https://sonar.ch/documents/299842/files/1_ebert_cil.pdf (the copy the biology note
cites; 17 pages; Ecology Letters 2004, footer "©2004 Blackwell Publishing Ltd/CNRS").

Section "Predictions", pp. 1229–1230. "Local vs. foreign" compares demes within a habitat; "home vs.
away" compares one deme across habitats. The two "will often be simultaneously satisfied" and it is
worth examining both, but the authors do not agree they are equally relevant: the "local vs.
foreign" criterion "should be regarded as diagnostic". Reason given: it bears directly on divergent
selection, which acts on relative fitness within each habitat, while "home vs. away" confounds
selection with differences in habitat quality.
Verdict: CONFIRMED.

### 16. Li and Bowerman, "Symmetry Breaking in Biology"

Source opened: https://pmc.ncbi.nlm.nih.gov/articles/PMC2829966/ (the Europe PMC XML service
returned an error; the PMC page loaded).

The text: in most physiological situations asymmetry follows cues, either signals from the
environment or landmarks inherited from the system's history. But the cues are not necessarily what
drives symmetry breaking: when "many systems are poised to polarize, asymmetry occurs along random
axes even when the cues are removed". The authors call this random polarization "nonphysiological"
and say it helped expose the amplifying feedback loops.

Two wording points. The word "spontaneously" is not in the text I fetched; the source's phrase is
"random axes" with "cues removed". And the statement is about "many systems" under experimental
removal of cues, not about what cells normally do.
Verdict: CONFIRMED.

### 17. Kant 1768

Source opened: Handyside's 1929 translation, "On the First Ground of the Distinction of Regions in
Space", OCR text from https://archive.org/details/kantsinauguraldi0000john (pp. 26–28 of the book).
Cross-read: https://plato.stanford.edu/entries/symmetry-breaking/ section 2.4 and
https://plato.stanford.edu/entries/kant-mathematics/ section 1. (The entry "Kant's Views on Space
and Time" does not contain the word "incongruent".)

**(a)** Looking at one hand "alone by itself", at the proportions and positions of its parts and its
size, a complete description holds for the other "in every respect". Yet there remains "an inner
difference": the surface bounding one cannot bound the other. That inner ground cannot "depend on
any difference in the mode of connection of the parts" relative to one another. SEP
"Symmetry and Symmetry Breaking" gives the same reading: descriptions of the two hands do not differ
so long as nothing beyond the hand is appealed to.
Verdict: CONFIRMED.

**(b)** "if we conceive the first created thing to be a human hand, it is necessarily either a right
or a left". He then argues that if space were only the outer relations of the parts of matter, the
lone hand would be indeterminate and "would fit either side" of a body, which he calls impossible;
so the difference is grounded in relation to absolute space. The SEP entry confirms that "neither
left nor right" for a lone hand is the relationalist's reply, not Kant's 1768 position.
Verdict: CONFIRMED.

### 18. Aristotle

Sources opened: https://classics.mit.edu/Aristotle/metaphysics.9.ix.html (Ross; the page holds all
of book IX) and https://classics.mit.edu/Aristotle/heavens.2.ii.html (Stocks; Part 2).

- Metaphysics IX, Part 9: whatever can do something is "alike capable of contraries"; "the capacity
  for contraries, then, is present at the same time"; but the contraries, and the actualities,
  "cannot be present at the same time" (example: health and illness). Related passages in Parts 2
  and 5 restrict two-way capacity to rational potencies; Part 9 states it generally in the course of
  arguing that actuality is better than potency.
- De Caelo II.2: he starts from the Pythagoreans' claim of a right and a left in the heaven; holds
  that such distinctions belong only to bodies that are animate and have a principle of movement;
  and concludes that since the heaven is animate it "must also exhibit above and below, right and
  left". The right is where the stars rise. He reverses the Pythagoreans on which hemisphere is
  above and to the right.
Verdict: CONFIRMED.

### 19. SEP: intrinsic properties and dispositions

Sources opened: https://plato.stanford.edu/entries/intrinsic-extrinsic/ ,
https://plato.stanford.edu/entries/dispositions/ .

**Lewis's marks.** Section 1 quotes three from Lewis 1983:
1. an ascription of an intrinsic property is "entirely about that thing";
2. a thing has its intrinsic properties "in virtue of the way that thing itself, and nothing else,
   is";
3. "any perfect duplicate" of the thing has it too.

Correction. `F-philosophy.md` (test c) lists the three as: entirely about the thing; any perfect
duplicate has it; "a lonely object could have it". The first two match Lewis's 1 and 3. The third
does not. The lonely-object test is in section 3.1, where the entry says the analysis "is usually
attributed to Kim (1982)", and then reports Lewis's objection to it: a lonely object can have the
property of being lonely, which is not intrinsic. Lewis's own second mark (in virtue of how the
thing itself is) is missing from the note. The draft's "Lewis's three marks" should be restated, or
the third attributed to Kim with Lewis's objection.

**Shoemaker's key.** "Dispositions", the section on whether dispositions are intrinsic: Shoemaker
(1980) considers a key's disposition "to open his front door"; it could be lost with no intrinsic
change in the key if the lock were replaced; so it "would seem" not to be an intrinsic property of
the key. The reply the entry reports: the only genuine disposition is to open locks "of a certain
type", which the key keeps. The entry says that on this reply the predicate about Shoemaker's own
door fails to express a genuine property at all, and that this "is Shoemaker's view"; McKitrick
argues the reply fails and that extrinsic dispositions are common. Confirmed, with that one nuance:
"so it is not intrinsic" is the conclusion of those who use the example against the thesis, not
Shoemaker's own.
Verdict: CONFIRMED WITH A CORRECTION (the Lewis half).

### 20. Wikipedia "Error threshold (evolution)"

Source opened: https://en.wikipedia.org/wiki/Error_threshold_(evolution) (extract).

Section "Eigen's paradox", attributed to Eigen 1971: without error-correction enzymes the maximum
size of a replicating molecule is "about 100 base pairs"; to encode such enzymes it must be
"substantially larger than 100 bases". The prose just above that list says "perhaps a few hundred
digits", so the page itself is loose about the number. It also lists proposed ways out (the
stochastic corrector model; a relaxed threshold from measured ribozyme error rates).
Verdict: CONFIRMED.

---

## What this means for the draft, briefly

- Items 9 and 10 of `SYNTHESIS-draft.md` (Ising case; "no interesting non-invertible symmetry in
  quantum mechanics") stand on the source as written. For item 9, keep in view that "co-existence of
  order and disorder" is the gapped branch only.
- Item 5 ("has a dual" = finitely generated projective; "invertible" its rank-one case) stands. Fix
  the supporting line in M R9 as in claim 8.
- Item 4 (orientable/oriented; polarizable/polarized) stands for the first pair on the cited page;
  the second pair's "-able" half needs a source.
- Wherever "Lewis's three marks" is cited, restate them (claim 19).
- P R4's reason for "polarized against localizable at zero mass" rests partly on the note's own
  gloss (claim 6); tag that step as inference.
