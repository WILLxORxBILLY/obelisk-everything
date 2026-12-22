# W4 / C11 attack: composing readings across windows

**Wave 4 (attack). Target:** dossier `deep-pass/W3/C11.md`, Lean `lean-test/Obelisk/Deep/F8.lean`.
**Status: PROPOSED research review. Nothing here is Obelisk theory.** CANON section 0 binds. The finalist's files were not edited.

**Verdict: REPAIRABLE as a clarifying note. It is not a breakthrough. Score after attack: 3/10.**

The Lean is clean and correct. It rebuilds with exit 0, has no `sorry`, and uses only the standard axioms. The statements match the dossier, apart from the points in section 4. But the core theorem is a known result: the monotone Cauchy equation restricted to an interval. The cylinder "boundary" fact was already recorded in the approved formalization and in W1. The gluing calculus follows from the definitions. Two "closed" claims overreach, and the hypothesis has no falsifier that tests nature beyond what the definitions already give.

---

## 1. Ruling conflicts

| # | Finding | Rulings | Severity |
|---|---|---|---|
| RC1 | **Claims an open item is closed.** The dossier calls the normalization formula "structurally resolved" (open_items_closed) and the meaning of the cylinder cutoff "closed as mathematics". §12 keeps both open: "No formula is selected" (S45), and "Open research does not authorize an invented … result merely to finish the record". The split into "linear on the range" and "not linear on the range" holds for any function, so it resolves nothing. It is true only because of ADDED composition, ADDED richness and an ADDED range. | S45, §12 | medium |
| RC2 | **Reads meaning into the ruler's words.** "This makes [the] phrase 'a chosen cutoff' exact" and "gives exact content to 'the cylinder is a chosen cutoff'". S45 records that phrase as the ruler's own words; giving it a meaning is a reading, not a ruling (rule 1). The in-house reading already exists. `Residual.lean` T10d (approved encoding, S52) says the candidate is "not bounded" outside the room, "which is why the cylinder is a chosen cutoff". The dossier's composition-based reading is an extra one, and it ties a cutoff to composition, which S45 never mentions. The text also names the ruler ("Will's cylinder candidate"); S34 item 8 asks for attribution by ruling number. | S45, S34 item 8, rule 1 | medium |
| RC3 | **"Inadmissible under A11 as approved" sets two approved items against each other.** A11's domain "∀ x" (the `Normalization` structure) is an encoding choice approved in S52. The prose of S20/S45 says only "stays in [−1, 1]", with no domain. T10, approved in the same S52 encoding, already states that the candidate "satisfies A11 on gaps within the cylinder". So option (ii) of C3 ("read A11 on the range") is not a new reading; it is T10's existing one. Presenting the S45 candidate as "never admissible" could tell the ruler that his candidate breaks his own rule. Stated correctly, it is a question about the encoding: should `Normalization` be total on ℝ or on the reachable changes? That question is real and worth putting, but it is a question about the encoding, not about the theory. | S20, S45, S52, T10 | medium (framing) |
| RC4 | `CrossIncompatible` is a second "checked first" flag beside G02. It is labelled as proposed, which is acceptable. L2 betweenness constrains received L2 values, so it sits on the S44/G14 line ("receives L2 … never computes it"). Correctly flagged by the dossier. | G02, S44 | low |
| RC5 | **A duty placed on applications.** C6 says that applications "must declare" whether their n composes and what type their L2 is. §8 lets each application declare its measurement. A new obligation is an ADDED rule and is not labelled as one. | §8, S44 | low |
| RC6 | **A scale fixed from the data.** The composing scale must satisfy K > R, where R comes from the invocation's container, so n depends on the geometry of the invocation. This is not an A computation (S41 is untouched) and selects no formula. It is a choice of normalization scale made after seeing the gap range, and it makes L3 values incomparable across invocations. It is not labelled. | S45, rule 5 | low–medium |

**No conflict found:** no driving law is used (S27). No A is set or computed (S41). No drawing rule is selected; the container is ADDED. The cylinder stays a candidate. "Feedback" is not used.

## 2. Hidden laws and assumptions not labelled ADDED

1. **Recorded gaps lie in [0, R].** `gap_mem_container` bounds the true residual volume. But `ChainAdditive` and `CycleNeutral` quantify over **record values**, and G13/S44 leave record accuracy to each application. The bridge from container to records needs accurate records (T11) or a direct bound on recorded values. Neither is stated or labelled. Without it, an inaccurate record can fall outside [0, R], or even below 0, and then "composition forces the line" says nothing about it.
2. **Agreement of the outer records.** `Chained.reading_iff` assumes `D.gapStart = D₁.gapStart` and `D.gapStop = D₂.gapStop`, and `L3_glue` assumes the same. The dossier labels only the agreement at the shared middle moment (D2).
3. **The cylinder as container** needs every state space of the invocation to have radius ≤ 1. A7 gives only 0 ≤ h ≤ 1, so this is a drawing-rule-type constraint. D5 covers containers in general; the cylinder instance needs it said explicitly.
4. **"One invocation" is not encoded.** `WindowData` has no invocation field. `Chained` asks only for the same `axiomA`, the same `L1` function and contiguous windows. The dossier's D1 says "inside one invocation (A3)". This mismatch is harmless but should be stated.
5. **The container is stronger than needed.** It is labelled ADDED, but the Lean main theorem `compose_tfae` takes any `R > 0` and never mentions a container. Only a uniform bound on recorded gaps is used. A geometric region holding every state space is surplus strength, and it brings in volume-of-union questions that A8 avoids.
6. Richness (ADDED 7) is labelled. Note that it is built into the definition of `ChainAdditive`, which quantifies over all triples in [0, R]. So the "forces the line" direction holds by definition once richness is granted.

## 3. Language

- No "feedback". No human-only vocabulary in proposed statements ("sites", "reach-type", "agent" per S48 and "closure" all extend to any system).
- The proposed statements say "Will's cylinder candidate" or "Will's candidate". Use "the S45 cylinder candidate" (S34 item 8).
- "Reach-type L2: two sites, each active in one half" is acceptable, but the example is application measurement (§8), not theory.

## 4. Lean audit

- **Rebuilt:** `leancheck.sh Obelisk/Deep/F8.lean` gives `EXIT_STATUS=0` (re-run 2026-10-11 by this attack).
- **`sorry`:** 0. A grep finds none; there is no `axiom`, `opaque`, `unsafe` or `native_decide`.
- **`#print axioms`:** all 21 printed theorems use exactly `[propext, Classical.choice, Quot.sound]`.
- **Do the statements match the dossier?** Yes, with notes:
  - `locAdd_iff_linear`: matches T-a exactly.
  - `compose_tfae`: matches T-b, but its hypothesis is just `0 < R`. "Inside a container" is interpretation, not part of the theorem (see 2.5).
  - `no_saturated_extension`, `cylinder_not_admissible`, `exists_extension`, `composing_never_full`, `cylinder_unique`, `chain_compose`, `gap_mem_container`, `nsum_*`, `L3_glue`: match.
  - `Chained.class_eq`: proved through `off_all`, which rests on the `cut` field every `WindowData` carries (A4 is built into the type). The "local constancy of the class" is therefore A4 applied to the whole window, not an independent fact.
  - `Chained.reading_iff`: the left-to-right direction is a projection (`r.2.2.1`). The right-to-left direction transfers the other three conditions. That "L2 is the only datum that does not glue" follows directly from S44/G14: L2 is received per window.
  - `CycleNeutral` asks every value of `g : ℕ → ℝ` to be in range, not only the first k + 1. This is harmless, since any finite trajectory extends as a constant.
- **Can the hypotheses be satisfied (non-vacuity)?** Yes.
  - `squashN` and `exists_extension` give admissible normalizations.
  - `cylinderRange` gives a `RangeNorm`. With `cylinder_composes` and `locAdd_of_linear`, the hypotheses of `cylinder_unique` are met (this is not packaged as one lemma).
  - `model_chained` and `model_readings` give chained Readings.
  - `CrossIncompatible` never fires in a `WindowData` model. Only `reach_not_between` is shown, on bare reals. Minor.
- **No vacuity found.** The theorems are true and not vacuous. Their weakness is triviality (section 5), not soundness.

## 5. Triviality

**Judgment: trivial in substance.** The core is a known result under a new name, and the rest follows from the definitions.

- **T-a (`locAdd_iff_linear`)** is the classical restricted Cauchy equation with monotonicity. For an interval I ∋ 0, every solution is either c·x or has a dense graph, and monotonicity excludes the dense case (arXiv:1007.0714, verified through search summary). arXiv:1905.12751 covers f on [0, a] with f(x) = f(a)x/a. Proving it from scratch in Lean is genuine work, but the result is not new.
- **K > R strictly** is one line: x/R reaches 1 at R, and strict monotonicity beyond R then breaks the bound.
- **The cylinder is not admissible** (`cylinder_not_admissible`). Already in house: the `Residual.lean` T10d docstring (approved formalization) and W1 L03-c (c4, saturation ⇒ cylinderNorm).
- **The four-way equivalence** consists of routine reductions, and holds only because of monotonicity plus richness.
- **Class gluing** (`class_eq`, `cut_union_iff`) is A4 restated: L1 is constant on the union exactly when it is constant on both pieces with the same value.
- **"L2 is the only datum that does not glue"** is S44/G14 restated.
- **Betweenness bracketing V:** multiplying an inequality by a sign.
- **Cut dependence under a curved n** is the obvious consequence of nonlinearity. The "chain drift" label is an analogy.
- **What is genuinely specific** is small: the interplay of n's total domain (as encoded) with the cylinder. That is an encoding question (RC3), not a new law.

## 6. Hypothesis HY-C11

- **(a) "No container":** close to definitional. Under S48 an agent's pattern returns to its reference when disturbed. Unbounded growth of the gap range across periods would mostly mean the system is not an agent in S48's sense, so the falsifier largely tests the classification. The dossier calls it "the only falsifier that tests nature".
- **(b)** is a theorem (`chain_compose`). It can fail only through record disagreement, a measurement fault, as the dossier admits.
- **(c)** is arithmetic about the declared n: A/(1+A) − A/(1+A/m) < 0 for m > 1 (checked). It tests the declaration, not the system.
- **"One window per period reads 0"** holds for every n (n(0) = 0) and is already HY4.

**Result:** CANON test 4 is met only formally. HY-C11 adds little beyond HY4.

## 7. Prior art (5 web searches of 10 used)

| Source | Overlap | Verified |
|---|---|---|
| arXiv:1007.0714 (Lovász-extension axiomatizations): for an interval I ∋ 0, a Cauchy solution on I is c·x or has a dense graph; monotonicity or one-sided boundedness forces c·x | exactly T-a (`locAdd_iff_linear`) | yes (search summary of the paper's statement) |
| arXiv:1905.12751 (Gleason-type theorems from Cauchy's equation): f on [0, a], additive where defined, plus regularity ⇒ f(x) = f(a)x/a, by extension to ℝ (Ostrowski/Kestelman) | T-a on [0, R] | yes (statement); which regularity conditions are listed was not seen |
| Aczél & Dhombres, *Functional Equations in Several Variables* (CUP 1989), ch. 2 and ch. 9 (additive functions bounded on sets) | the textbook home of restricted Cauchy | partly (the book exists; the relevant theorem was not seen) |
| Rapidity and relativistic velocity addition: v ⊕ w = tanh(artanh v + artanh w) (mathpages kmath691, arXiv physics/0611192) | the n-sum with n = tanh: a quasi-sum with a bounded generator | yes (rapidity additivity); the quasi-sum framing is derived |
| Index-number circularity and chain drift: Fisher's index fails circularity; chained indexes drift (Diewert, IMF CPI Manual ch. 7 and test-approach DP; MPRA 63833; Bortkiewicz's critique of chain drift) | cycle neutrality = circularity; cut dependence = chain drift | yes (summaries) |
| In house: `Residual.lean` T10d docstring; W1 L03-dynamics-c (c1–c4); HYPOTHESES.md HY4 | the cylinder boundary, return neutrality ⇒ line (target), per-period zero | yes (read) |

## 8. Required repairs

1. **Restate novelty.** T-a is the known monotone restricted Cauchy theorem (cite 1007.0714 and 1905.12751). T-h and the saturation identification are already in `Residual.lean` T10d and W1 L03-c. The contribution is the Lean proof plus a clarification, not a new law.
2. **Withdraw both "closed" claims** (normalization formula; meaning of the cylinder cutoff). Mark them "clarified; still open (S45, §12)".
3. **Do not give meaning to the ruler's words.** Replace "gives exact content to 'the cylinder is a chosen cutoff'" with "one mathematical reading, beside T10d's". Attribute by ruling number ("the S45 cylinder candidate").
4. **Reframe RC3 as an encoding question for the ruler:** "Should n be required to satisfy A11 on all of ℝ (the `Normalization` structure) or on the changes that can occur (T10's wording)?" Both are inside the S52 encoding, so the candidate is not "inadmissible under the approved theory".
5. **Label as ADDED:**
   - recorded gaps lie in [0, R] (or record accuracy, T11);
   - agreement of the outer records;
   - cylinder-as-container (all state spaces of radius ≤ 1);
   - a scale K fixed per invocation from its container;
   - the C6 declaration duty.
6. **Weaken the container** to "a uniform bound R on the recorded gaps of the invocation". That is what the Lean uses. Alternatively, prove in Lean that container plus accurate records gives recorded gaps in [0, R].
7. **Either encode the invocation in `Chained` or drop "one invocation"** from the formal statement of D1.
8. **Hypothesis:** say that (a) is near-definitional under S48 and that (b) and (c) test conventions only, and merge with HY4. Or replace it with a falsifier that tests a system property, for example whether recorded gap ranges of agent-type systems are bounded independently of the drawing rule.
9. **Optional Lean:** a packaged non-vacuity lemma for `cylinder_unique`, and a `WindowData` model in which `CrossIncompatible` fires.

## 9. Score

3/10 after attack. Rigor 9/10. Novelty 2/10. Moves the theory 3/10: it closes a W1 Lean target and sharpens an encoding question. Testability 2/10. Ruling fit 6/10: the framing must be repaired.
