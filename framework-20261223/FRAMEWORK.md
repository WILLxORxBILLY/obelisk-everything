# The formal framework of Obelisk, dimension by dimension

> **Status of earlier choices (Dec 31).** Billy, Dec 31: the walkthrough "still treats earlier choices as binding even though you've explicitly said they aren't. I would resolve that by retaining them only as testable hypotheses." So, throughout this folder: **"decision 1" to "decision 4", P1/P2, "all of it", "every run", "only those two", and every other choice of Billy's quoted here are hypotheses H1, H2, …, not rules.** Billy's standing word is "no rules unless i say there is a rule explicitly" (CLAUDE.md). A result that uses one of them holds **if** that hypothesis holds; where a check removed the premise, the text says what happens without it. "Forced" means forced by the math under the premises named, never by a choice of Billy's. Where older text says a choice "fixes", "settles" or "decides" something, read "under that hypothesis".

Agent-written, 2026-12-23. Billy's request for this session: walk through every dimension of the formal theoretical framework of Obelisk.

## How to read this

**Newest first.** The sections *Following the math* through *Where the chain ends* (Dec 24–25) are the newest part of this file. Where a dimension's own *Open* or status notes conflict with them, the chain sections supersede. `CHAIN.md` is their short form, `STATUS.tsv` lists every step with its check, and `NEXT.md` lists the open work.

**Short form, and the live chain:** `CHAIN.md` gives the chain in a few pages, with one line and one check per step. This file's chain section stops near step 50 (Dec 25). `CHAIN.md` runs to step 132 (Dec 29) and is the current text: what happens next, what a view reads, and the supplied list as it now stands. Where the two differ, `CHAIN.md` wins.

**One object.** Obelisk is not a theory plus tools, and not a software build. Billy, Dec 20, 13:33 UTC: "The language is the logic is the math is the meaning is the memory" (WRITE-UP Q30). Each "dimension" below is one face of the same object. Section 5 of every dimension says how that face is the same object as the others, and how it is written in `.obl`.

**Order.** Newest material first inside each dimension. Material from before about Nov 26 is marked early. Who wrote a text carries no weight here. Where two texts differ, I say which formulation is sharper and why, and mark that as my reading.

**Each dimension has six parts.** 1 Formal content. 2 Built from, and what is supplied. 3 Status. 4 Newest form and what changed. 5 Same object, and `.obl`. 6 Open.

**Status marks.**

- **[Lean, source]**: the source says a Lean proof exists. Not rebuilt unless marked.
- **[Lean, here]**: I proved it again in my own Lean file, `checks/Core.lean` (Lean 4.15.0, no Mathlib; compiled with no errors).
- **[written]**: a written proof in the source.
- **[finite]**: a finite or brute-force check in the source.
- **[finite, here]**: I checked it again by brute force in a scratch calculation of my own (`checks/checks.py`, output in `checks/checks.log`; all 12 pass). The tool is Python. Python is not part of Obelisk; it is only my calculator here. Eight of them are now also written in `.obl` (`checks/obl/`, 80 judgments; read its README for what is and is not expressible, and note the evaluator has not run them).
- **[open]**: no proof found.
- **[supplied]**: a premise put in by hand.

I re-ran `deep-pass-20261222/tools/math_check.py` (agent-written, not collection code). All seven checks pass again (`checks/math_check.rerun.log`). No program from the collection was run. I unpacked the three recovery zips into a scratch folder outside the repo. All three matched their SHA256 files.

**Citations.** A quote is followed by its file, line where I have it, and date. `zip!member` names a file inside a zip. Q numbers are the checked quotes of `deep-pass-20261222/claims/WRITE-UP.jsonl`. Ids such as `r3-cost-024` or `ov-fork-005` are checked findings in `deep-pass-20261222/prior-tests/` and `deep-pass-20261222/missing-pass/`. Paths are shortened with:

- `SPEC/` = `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/` (Billy's register; in place by Dec 18).
- `FND/` = `1-obl-language/20261222-repo-obelisk-obl-foundations/`.
- `V6/` = `2-core-and-proofs/20261222-repo-obelisk-v6/` (repo copy; `THEORY.md` is dated "As of 15 December 2026").
- `OV:` = `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!`; `OV1.69:` and `OV3.26:` = the two additions zips. These are overnight sessions of Dec 21 (00:40 to about 13:49 UTC), rebuilt from screen recordings. Phone time is UTC minus 3 (WRITE-UP, `pt-latest`).

**Drive files, read in full on Dec 23.** Cited as `DRIVE:<name>` with the file's Drive modified time (UTC). None is in the repo yet; every primary source they cite is. Newest first:

- `DRIVE:PUBLIC` = `PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md`, Dec 23 21:15 (the newest; nothing newer by Dec 24 12:20 UTC).
- `DRIVE:ROUTING` = `ROUTING-AND-RELATIONAL-QUOTIENT.md`, Dec 23 20:52.
- `DRIVE:MULTICUT` = `MULTI-CUT-COMPLEXITY-AND-ADMISSION.md`, Dec 23 20:24.
- `DRIVE:RECURSIVE` = `RECURSIVE-MEMORY-AND-OBSERVATION.md`, Dec 23 19:52.
- `DRIVE:OVERLAP` = `OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md`, Dec 23 19:30.
- `DRIVE:FIVE` = `FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md`, Dec 23 19:23.
- `DRIVE:GAMMA` = `GAMMA-FROM-RETENTION-TO-SELECTION.md`, Dec 23 18:56 (with `Codex-Obelisk-gamma-retention-selection-and-growth-20261223.zip`).
- `DRIVE:CROSSINGS` = `CROSSINGS-CONTINUITY-AND-ADMISSION.md`, Dec 23 18:42.
- `DRIVE:WITNESS` = `WITNESS-TO-AUTONOMY-AND-COST.md`, Dec 23 18:19.
- `DRIVE:RECEIVER` = `RECEIVER-HANDOFF-20261223.md`, Dec 23 11:20.
- `DRIVE:PROOFBANK` = `PROOF-BANK-AND-MEMORY-LAW.md`, Dec 23 03:49.
- `DRIVE:TRAJECTORY` = `RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md`, Dec 23 02:52.
- `DRIVE:EXECUTION` = `EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md`, Dec 23 01:28.
- `DRIVE:PREHISTORY` = `HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md`, Dec 23 00:50.
- `DRIVE:SPINE` = `THE-OPERATIONAL-SPINE.md`, Dec 22 23:06.
- `DRIVE:MAP` = `BREAKTHROUGH-READING-MAP.md`, Dec 22 21:15.

All ten are readings of archived source files from Billy's sealed research repository (`obelisk-research-20261220` at `9eed5b7d`), checked by hash, plus fresh finite replays. They add many exact results, listed below under each dimension as **Drive, Dec 22–23**. The nine Dec 23 afternoon and evening files are the newest material in the whole record. The last five (19:23 to 20:52) recover older primary studies, Dec 17 to 20, that the overnight work rested on.

## Contents

The starting list, in order:

1. Foundation: otherness and comparison
2. Algebra: binary × sign, the symplectic form, the charges, the turn, the crossing
3. Logic: Force, the four answers, Unknown, the two readings
4. Preservation and recovery: the test
5. Formulation, derivation, equivalence, determinism
6. Trace, state, memory
7. Composition: fusion, ports, two fields and their boundary
8. Geometry: the cone chart, the metric condition, curvature, the light cone
9. Cost and complexity
10. Entropy, information, energy, orthogonality
11. Dynamics: execution, selection, what happens next
12. Physics readings
13. The language as the framework
14. The method

Dimensions the starting list missed (found here):

15. Symmetry: what a symmetry fixes, no record can tell apart
16. Identity and sovereignty
17. Communication and direction between expressions
18. Conservation, continuation and disclosure
19. Gauge, holonomy and cohomology
20. Generation versus execution
21. Probability and weights
22. Time and order

Then: the whole in one picture, what I could not check, the missed dimensions in one list, and the contradictions.

---

## 1. Foundation: otherness and comparison

**1. Formal content.**

The register's foundation, verbatim: "Obelisk is a language for constructing queries, determining which distinctions matter, and computing what must survive an interaction. Everything begins with otherness. The fundamental mathematical operation is comparison. The fundamental computational problem is preservation. The fundamental resource is the ability to construct a distinction that was previously expensive or inaccessible." (`SPEC/_layers/01-foundation.preamble.md:3`, by Dec 18).

- **F1.** `U` is a collection of items. "Items have no required internal representation; they may be specified entirely by their relationships." (`SPEC/F1/text.md`).
- **F2.** `D : U × U → {0,1}` with `D(a,a) = 0` (nothing is other to itself), `D(a,b) = D(b,a)` (otherness is mutual), `∃a,b: D(a,b) = 1` (at least one difference exists) (`SPEC/F2/text.md`).
- **F3.** `q_a(x) = D(a, x)`. A question is otherness read from one fixed item, the anchor `a`. "a leaf `input` is named by its anchor `a`." (`SPEC/F3/text.md`).
- **F4.** `[p, q](x) = p(x) ⊕ q(x)`, with no depth limit. In plain words: two questions combine into the question of where they disagree.
- **D1 to D3.** One kind of expression, the query `q : X → {0,1}`; one constructor, `other`; the grammar `query := input | other(query, query)` (`SPEC/D1`, `D2`, `D3`).

Consequences stated in F4 [finite]: D is the adjacency matrix of a simple graph. The number of distinct queries is `2^rank(D)`, and "`rank(D)` is always **even** and ≥ 2" (`SPEC/F4/text.md`). I checked the even rank on 3,000 random tables [finite, here].

Why XOR and not another rule. The only bit table that is symmetric, silent on the diagonal and positive somewhere is XOR. This is `only_xor` in `FND/fundamental-9d56c052/lean/Fundamental.lean:30` [Lean, source]. I proved it again [Lean, here]. Plain words: once otherness is mutual and self-silent, "do they differ" is the only way two answers can combine.

**2. Built from, and supplied.**

- Built from: nothing earlier. F1 and F2 are the start.
- Supplied: the items, the anchors, and one positive pair. "These are the assumptions of the comparison model; anything below must account for further assumptions." (`SPEC/F2/text.md`). A single silent item satisfies F1 (`pt-start-010`).
- **The constant 1.** The register disagrees with itself (see Contradictions, C1). D5: "constants are available as inputs" (`SPEC/D5/text.md:19`). F4 says the D5 claim "is **an additional assumption** under F1–F4, to be stated" (`SPEC/F4/text.md:15`). F4's own check: the constant 1 is reachable on the complete graph K_n exactly when n is even. I confirmed this for n = 2 to 8 [finite, here]. F5 adds: on a positive pair, `[A,B]` is the constant 1 on that pair only; "Globally `[A,B]` was constant on all of U in 453 of 1809 valid trials (25%), so a global constant remains an assumption." (`SPEC/F5/text.md`).

**3. Status.** Every register item's `status.yaml` says `status: supplied`, `lean: []`, `tests: []` (for example `SPEC/F2/status.yaml`). The listed earlier evidence for F2 is "`recursive-otherness/Terms.only_bit`". The facts above are register cell checks [finite] plus `only_xor` [Lean, source; Lean, here].

**4. Newest form, and what changed.**

- Dec 21, overnight (UI about 1:00 AM): otherness is read again as **parity of shared incidence**. "Given the recovered geometry, suppose comparison must be binary, alternating, bilinear and independent of arbitrary endpoint names. There are exactly two possibilities in this model. - Everything is silent. - Comparison is the parity of shared incidence. A single positive encounter eliminates the first possibility." (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:396`). Plain words: if things are their ports, two things are other when they share an odd number of ports. "Bilinear" and "name-free" are premises (`pt-supplied-022`).
- Dec 20, unified edition: "Existence alone permits a single silent item. A positive comparison still permits many items." (`FND/obl-unified/Read.md:30`).
- Earlier statements of the start (Dec 11 to 13): "it is just charge and otherness" (Q10, Dec 12); "y = binary x sign" (Q51, Dec 12); "1. positivity exists", "two alternatives", "the dualities emerge" (`3-studies/otherness/common-29199/Result.md`, quoting Dec 11). "These formulations are historically related. Their complete mathematical equivalence remains an open foundational question." (`mp-peer-023`, Dec 20).
- **A different start in v6.** "Obelisk is a metric-free theory of the boundary between two fields. It starts from four distinctions (is, is not; both, neither) and two dualities, each exchanging one pair." (`V6/THEORY.md:11`, Dec 15). See dimension 7 and Contradiction C3.
- Early (Oct to Nov): "the only real approach at the outset is to deterministically define a discrete set of "things" that are not A" (Q57, Nov 16 or 17).

**5. Same object, and `.obl`.** Otherness is the comparison `compare`, and `other` is its recursion. In `.obl`:

```obl
compare = [[0, 1], [1, 0]]
q_neutral = other(a, a)
```

(both from `FND/obl-unified/Read.md:715` and `:724`). Dimension 2 shows that otherness is exactly "the order of two signed words matters". Dimension 4 shows that the anchor question `q_a` is the simplest record.

**6. Open.**

- Deriving one positive pair, or any anchor, from something smaller.
- Equivalence of the four starting statements (otherness; charge and otherness; binary × sign; two fields and four distinctions) (`mp-peer-023`).
- The global constant 1.

---

## 2. Algebra: binary × sign, the symplectic form, the charges, the turn, the crossing

**1. Formal content.**

- **F7, fusion.** "Fusion is pointwise disagreement: `p + q = [p,q]`." The profiles form `V = span_{F2}{D(a,-) : a ∈ U}`, with `|V| = 2^r` (`SPEC/F7/text.md`).
- **F8, comparison of built questions.** `B(Σ r(a_i), Σ r(b_j)) = ⊕ D(a_i, b_j)`. On the four-charge plane, `B(u,v) = u1·v2 ⊕ u2·v1`. "(V, B) is a symplectic space over GF(2) of even dimension r (F7)." (`SPEC/F8/text.md:25`). Plain words: comparison extends to every built question, and it is a perfect pairing in which nothing pairs with itself.
- **F5, the four charges** from one positive pair: is `A` (0,1), isn't `B` (1,0), both `[A,B]` (1,1), neither `[A,A]` (0,0) (`SPEC/F5/text.md`).
- **D5 and F9, the paid step.** `change(p,q)(x) = p(x)·q(x)`. "XOR + constants give exactly the 8 affine functions; adding one product gives all 16." (`SPEC/D5/text.md`) [finite; finite, here]. F9 names what makes the product possible: "scaling an axis by an input-dependent bit (`p ↦ pA`). That is a controlled operation, not a consequence of F1–F8. Listed as assumption **R1 (controlled placement)**." (`SPEC/F9/text.md`).
- **F18, the turn.** `T_a(x) = x + B(a,x)a`, with `T_a² = I` and `B(T_a x, T_a y) = B(x,y)` (`SPEC/F18/text.md`). Plain words: if a and x are other, x takes a on; if not, x is left alone. Doing it twice undoes it, and it keeps every comparison. "The involution law therefore rests exactly on **self-silence** `B(a,a) = 0`" On the charge plane the three turns "generate all 6 permutations of {is, isn't, both}".
- **F19, the crossing.** `T_a T_x = T_{T_a(x)} T_a`, and the braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂` [finite] (`SPEC/F19/text.md`). Plain words: an actor can pass a factor and turn it, and the total effect stays the same.
- **Core's binary × sign.** Core multiplies signed words. Bits add by XOR, and the sign moves when order matters: "phase: (phase + right.phase + (z.dot(right.x) ? 2 : 0)) % 4)" (`3-studies/apps-and-tools/earlier/obelisk-core/Sources/Sign.swift`, Dec 13; Q156).

**The joining theorem, checked.** Two signed words are other exactly when their order matters. Both orders give the same bits, and their signs are opposite exactly when the two are other. The F8 table is exactly the table of "does order matter" in Core's product. Every pattern of otherness is such a pattern. Core's crossing is AND, and its `choose` is if-then-else. The turn F18 is conjugation by `(I + iP_a)/√2`, ignoring overall phase. All [finite, here], by `deep-pass-20261222/tools/math_check.py` re-run today. The turn laws (involution, keeps B, linear, crossing identity, the six permutations) are [Lean, here] on the charge plane.

**2. Built from, and supplied.** F7 from F4 and F6; F8 from F2 and F7; (Dec 30, step 184, Maldacena session, `checks/OneRule.lean`, rebuilt here, `one_rule` with no axioms: that a made thing compares by the sum, which F8 puts in as "Extend D bilinearly", is forced once comparison is symmetric with nothing other to itself (F2), what [u, v] is to w depends only on what u and v are to w, by one table everywhere (decisions 3 and 4), and the first made thing is really new (decision 2); of the 16 tables only the sum is left; `checks/obl/56a_one_rule.obl`, 11 judgments, each flip refused; `checks/OneRuleScan.py` on all 43 linked starts of 2 to 4 items. That the answer may read only what u and v are to w is that session's reading of "only those" for three things.) F18 from F8; F19 from F18. Supplied: R1 for the product, a frame (an ordered positive pair) for the names, and the constant 1 for full Boolean reach.

**3. Status.** All register items `supplied`. Earlier evidence listed: `Cell.all_four`, `Terms.unique`, `alternating`, `fusion`, `Cell.pairing`, `Obelisk.BinarySign.crossing_eq_and` "(no axioms)", and for F18 and F19 "`Comp13.universal_symplectic_transvection_ybe` (any char-2 CommRing, alternating symmetric B; propext only)" (`SPEC/F*/status.yaml`). In the collection: `turn_preserves`, `turn_involutive`, `crossing_preserves`, `four_profiles_emerge`, `turn_order_matters` in `FND/fundamental-9d56c052/lean/Fundamental.lean:108-206` [Lean, source].

**4. Newest form, and what changed.**

- Dec 20, 20:50 UTC, and `FND/obl-a1-a2-derivation/Findings.md:13`: the turn is **forced** as the only nontrivial change under stated conditions. "Either f is zero or f=b. Both work. This derives the F18 turn as the unique nonidentity map within these constraints, even allowing arbitrary nonlinear selectors." The conditions: the actor adds only itself, and every comparison is preserved across the whole carrier [written; Lean for the selector step, per source].
- Dec 21, UI about 1:00 AM: a signed, fermionic form. With Clifford generators, `E_ij = γ_iγ_j`, `E_ij² = −I`, `E_ij E_jk = E_ik`. "The shared interior endpoint disappears from the product." Conjugation by `(I+E_ij)/√2` "implements the recovered endpoint exchange when signs are forgotten." (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:415-441`). This is my check's statement again, in another basis.
- Caution on words. In Core, "crossing" is AND. In the register, the crossing F19 is an actor passing a factor (`mp-register-003`).

**5. Same object, and `.obl`.** In my reading, this is the one structure every other dimension uses. Comparison is the symplectic form. Charge is a one-site signed word. The turn is a Clifford symmetry. Free XOR and paid AND is the cost of dimension 9. The sign is the record of order of dimension 22. In `.obl`:

```obl
word w_j = word("X", "Z")
order_ab = turn(b, turn(a, a))
reg_p2 = braid(reg_id, [0, 1, 1, 0, 1, 1])
```

(`FND/obl-unified/Read.md:696, 743, 752`). The dictionary rule for `word`: "`(x, z, p) = i^p X^x Z^z` via `p' = (p+q+2⟨z,u⟩) mod 4`" (`FND/fundamental-9d56c052/DICTIONARY.md`).

**Drive, Dec 22–23.**
- **The crossing rule is forced among XOR-and-substitution terms.** "The pure two-variable language of XOR and substitution has 16 possible term functions. Independent exhaustive replay finds exactly two obeying repeated-question preservation and invertibility in partner: passive exchange and $F(x,y)=x\oplus s(x\oplus y)$. Only the latter is active." This "yields the existing crossing rule $2x-y$ modulo four in the designated chart." (`DRIVE:GAMMA` §1). Plain words: once a step must keep the repeated question and be undoable, only one active rule is left.
- **Limit.** "No signed exchange phase follows from the field predicates alone." (`DRIVE:GAMMA` §1). The half-law pair "is a construction from the supplied contact and strict function substitution, not a consequence of bare positivity or a forced emission."

**Primary sources behind the Drive summary** (all in the collection; the Drive zips hold byte-identical copies).
- **The crossing derived** (`3-studies/otherness/gamma-logic-01a2913b/Report.md`, Dec 20 by folder): in the pure language of two question variables with XOR and substitution s, require a repeated question to stay itself, reversibility in y, and some change. "Then necessarily F(x,y) = x ⊕ s(x ⊕ y)." "In the official chart is = 0, neither = 1, is not = 2, both = 3, this is precisely 2x−y mod 4." "No spectral phase, harmonicity or equivariance was used to select F." Plain words: the existing crossing is the only active, undoable rule in that language.
- **The two fields alone do not force emission.** "These equations allow an identity update with one constant report at every site. Even a mandatory visit to Γ changes nothing in this example. It is an exact countermodel to compulsory emission from these invariants." (same file, §1).
- **The half law at Γ** (`3-studies/otherness/gamma-half-01a2913b/Report.md`). With N² = 0 and NL + LN = I, the unique return is M = LNL, and an idempotent readout of B = N + M must be Q = (I ± B)/2 with PQP = P/2: "In particular the coefficient was fixed by idempotence." The half holds exactly when the outgoing test respects the inputs' common symmetry. Without it, a one-parameter family gives PQₐP = (1 + a)P/2.
- **The signed lift is forced, its central sign is not.** "The signed lift is forced to anticommute." But between the split case and the quaternion case: "The three-axis symmetry alone leaves this bit free." "**The discriminating experiment is to compare XY with YX against a shared sign reference.**" (`3-studies/otherness/gamma-logic-01a2913b/Report.md` §5).

**The sign from two replies** (`3-studies/otherness/axiom-return-1220/Result.md`, Dec 20 by folder). From one two-answer question, with swap S, comparison D and reversal N: "SD = NDS                 SDSD = N". "**The second operation in the signed product is D.**" On net counts this gives "X² = Z² = I,   XZ = −ZX,   (XZ)² = −I." "No extra sign register is needed." Plain words: the anticommuting pair is built from reply-swapping and reply-comparing; it is not assumed.

**The turn is classified, its firing is not** (`3-studies/exchange-and-witnesses/admissible-operations/README.md`; `DRIVE:MULTICUT` §4). Require no new witness outside span(q,x) and preservation of positive comparisons. Then "For each q there is exactly one bit e(q) such that" "F_q(x) = x + e(q) B(x,q) q." The bit e(q) is free: "the idle rule remains admissible without motion" (`DRIVE:MULTICUT` §4). Plain words: the algebra fixes what a turn is; it does not make it happen.

**6. Open.** That bare comparison forces the signed lift (binary × sign); `pt-start` found no proof. Deriving R1 (answered Dec 31, chain step 216, Maldacena session, `checks/PaidStep.lean`: R1 is the turn F18, done by the input itself; that it is done stays supplied. Products also come from comparing two things that both carry the input, with no turn by it: chain step 220, `checks/ManyProducts.lean`, so acts and the register's count of products are within no bound of each other). The register's Pauli reading is marked "not yet source-checked" (`SPEC/F8/text.md:27`); my check confirms it.

---

## 3. Logic: Force, the four answers, Unknown, the two readings

**1. Formal content.**

- **F16, Force.** For a kept value r, the compatible cases are `F_r = {x : R(x) = r}`, and `R=r ⊩ q=y ⟺ F_r ≠ ∅ ∧ ∀x ∈ F_r, q(x)=y` (`SPEC/F16/text.md`). Plain words: an observation forces an answer when some case fits it and every case that fits gives that answer.
- **The four answers** are the set of compatible answers, `q(F_r) ⊆ {0,1}`: ∅ Infeasible, {0} Forced false, {1} Forced true, {0,1} Undetermined. "A checker that runs out of resources reports **unknown**." "Unknown is a property of the checker under C, not of (R, r, q)" (`SPEC/F16/text.md:13`).
- **The opening example**, [Lean, here]: "Someone tells you that two hidden bits disagree. Can both be one? You can answer **no** without knowing either bit." (`FND/obl-unified/Read.md:7`). Disagreement 1 forces "both one" false; disagreement 0 leaves it free.

**2. Built from, and supplied.** From F15 (dimension 4). Supplied: the case set X, the record R and the question q (the formulation, dimension 5). For Unknown, a resource bound "measured in deterministic units (evaluation steps, cases examined), never wall-clock time" (F16).

**3. Status.** F16 cell 30 [finite]: "`R ⊢ q` iff no retained value r is Undetermined." The Lean dictionary has `evalForce_infeasible_iff` (`FND/fundamental-9d56c052/lean/ForceDictionary.lean:463`) [Lean, source]. My Lean file proves the opening example [Lean, here].

**4. Newest form, and what changed.**

- **Newest names (Dec 21, UI 10:15 to 10:42 AM):** "| Is | Every compatible realization satisfies question | | Isn't | Compatible realizations exist and none satisfies it | | Both | Satisfying and nonsatisfying coexist | | Neither | Supplied conditions admit no realization |" (`OV3.26:13-sprint30i/T02-language-memory-reconstruction.md:26`). And: "Force decision checks P=∃x C(x)∧Q(x), N=∃x C(x)∧¬Q(x)." (same file, line 15). Plain words: Force reads two bits, "is there a yes-case" and "is there a no-case".
- Dec 22, 23:06 UTC, Drive synthesis: Neither "marks infeasibility, not an unknown truth" (`r3-four-025`).
- **Force is the centre of the language.** Dec 21, UI midnight: "**You can’t adequately explain how** `.obl` **works without defining Force Logic.**" and "I confused **mathematical reducibility with explanatory dispensability.**" (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:9, 15`).
- **Force on taking part.** "**Force Logic now determines when participation itself is forced, when abstention is forced, when either remains possible, and when no admissible local response exists.**" (`ov-chain-004`, Dec 21 UI after 1:07 AM).
- **Force before probability.** "Free does not necessarily mean maximum entropy. A question whose possibilities occur in a 999-to-1 ratio is still free." (`OV:06-sprint30b/Fork-0527-to-0547-reconstruction.md`, UI 5:47 AM).
- **Two readings of the four names.** As profiles (F5) they are two replies of a question at two probes, and they combine by XOR, with neither as zero. As Force answers they are "yes-case exists" and "no-case exists", and they combine by union (add a case) or intersection (add a condition). "There is no relabeling that preserves both operations. Every set united with itself stays itself. Every profile fused with itself becomes zero." (`FND/obl-unified/Read.md:105`, Dec 20). The register itself says the names "must not be identified", and its proposed map "is **not** a bijection" (`SPEC/F16/text.md:29`).
- **Billy's two opposed pairs** (Nov 12; Dec 9; Dec 20, 23:13 UTC, `r3-four-013`): is against isn't, and is both against is neither (`FND/obl-unified/Read.md:40-41`). "Swapping the two replies exchanges the first pair. Swapping and complementing exchanges the second." "The two permutations commute. Only the first fixes 00. The second therefore needs more than linear turns, all of which fix zero." (`FND/obl-unified/Read.md:40-69`). My reading, from `r3-four`: on the Force answers, the first map is asking the negated question, and the second exchanges union with intersection. That is why one design orders the answers from Free down and another from Infeasible up.

**5. Same object, and `.obl`.** Force is the test (dimension 4) read at one record value. `covers` is Force at every value. In `.obl`:

```obl
read a = [0,0,1,1]
read b = [0,1,0,1]
read difference = other(a,b)
read joint = change(a,b)
prove force(difference, 1, joint, 0)
prove force(difference, 0, joint, "free")
refute covers(difference, joint)
```

(`OV:01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md:168-177`, Dec 21; same program in `FND/obl-unified/Read.md:153-160`, Dec 20).

**Drive, Dec 22–23.**
- **Force on a tuple fixes its joint support.** "all Boolean force answers on a tuple exactly characterize its joint attained support, provided singleton predicates are available. Marginal {free,free} can't distinguish support {00,11} from {01,10}; XOR is forced 0 versus 1." (`DRIVE:CROSSINGS` §2). Plain words: Force on each bit alone loses correlations; Force on the pair keeps them.
- **Knowing, being able, gaining.** A Lean file separates `Knows`, `Can` and `Gains`: "L98 proves gain iff sender knows and occupied receiver does not". Knowing which keys an actor knows "suffices to detect new knowledge in the stated family, but is not sufficient to preserve admission." (`DRIVE:PREHISTORY` §4).

**6. Open.**

- One frozen text for the names. The dictionary texts do not carry the Dec 21 names (`r3-words`).
- "Undetermined", "Free", "Underdetermined" and "Both" name the same status in different texts.
- The register's own proposed map of charges to answers (F16) differs from the Dec 21 names. See Contradiction C2.

---

## 4. Preservation and recovery: the test

**1. Formal content.**

- **D4 and F15.** `R ⊢ q ⟺ ∀x,y, R(x)=R(y) ⇒ q(x)=q(y)`, equivalently `Δq ⊆ ΔR`, equivalently `q = g∘R` (`SPEC/F15/text.md`). Plain words: a record keeps a question exactly when two cases that look the same in the record never need different answers. Every difference the answer needs must survive in the record.
- **The proof.** `recovery_iff_constant_on_fibres` (`FND/sources/obelisk-v7/core/Obelisk/Recovery.lean`): "A decoder is required only on readings that can occur." I proved the same statement in my own words [Lean, here].
- **A "no" is a result.** If the test fails, the least pair in `Δq \ ΔR` is the witness. F15 asks that the checker return "the least pair of `Δq \ ΔR` under a fixed order on X".
- **F17, determination equals derivation.** `S ⊢_derive q ⟺ q ∈ S^⊥⊥`, where `S^⊥` is the pairs every s in S cannot tell apart. In the register's boxed form, determination ⟺ finite derivability, under finite X, finite S, constant 1 and R1 (`SPEC/F17/text.md`). Plain words: a question is fixed by what you read exactly when you can build it from what you read. "Without the constant, the closure falls short of `S^⊥⊥` in 324 of 400 cases", so the constant "is a load-bearing assumption" (`SPEC/F17/text.md:12`). I reproduced this: equal in 300 of 300 random cases with the constant, short in 233 of 300 without [finite, here].
- **Minimality.** "the coarsest sufficient record for q is the partition by q itself" (F15). For a set of questions, the partition by joint answers (D4).

**2. Built from, and supplied.** From D1 only; it needs no algebra. Supplied: X, R, q. For F17: the constant 1 and R1.

**3. Status.** D4 and F15 list "`Obelisk.recovery_iff_constant_on_fibres`" (K7); F17 lists "`LogicOfSigns.completeness` (finite S: Derives S b ↔ b ∈ Perp.close S)" (`SPEC/F17/status.yaml`). v6 holds it with "Proofs unchanged; only imports changed" (Q16). The dictionary proves `evalCovers_sound_complete` and `deriveFormula_sound_complete` (`ForceDictionary.lean:540, 677`) [Lean, source]. My checks: [Lean, here] for the theorem; [finite, here] for F17.

**4. Newest form, and what changed.**

- Dec 22, 23:06 UTC (Drive): "The actual minimal predictive state is the range of F, not the size of X, a geometry's ambient dimension, or a scalar entropy. If all initial compatible states have the same target answer then it is forced." (Q102).
- Dec 21, UI 7:43 AM, the governing test: "We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional distinction that would force the answer." (`ov-beal-002`).
- Dec 21, UI midnight: three views of one property. "**Force** examines one observed record." "**Covers** examines all attainable records." "**Recovery** establishes that an answer can be reconstructed from the record." (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:122-124`).
- **F24 rolled back.** F24 gave the least supplement to a frozen record, `K = max_r |q(R^{-1}(r))|`, with `⌈log₂ K⌉` extra bits. Its own note: "In 84 of 400 cases, `⌈log₂|R|⌉ + ⌈log₂ K⌉ > ⌈log₂|{(R(x), q(x))}|⌉`: re-encoding the joint record from scratch saves bits." (`SPEC/archive/F23-F24-rolled-back.md:38`). Billy had F23 and F24 removed on Dec 18 (Q117). I reproduced the effect: 114 of 400 random cases [finite, here]. The built word `covers` still returns this width when it fails (`gap-providers-001`).
- The unified edition restates the supplement exactly: "If V is fixed, the least unrestricted private alphabet has size max over attained v of the number of different H values among cases with V = v." (`FND/obl-unified/Read.md:314`).
- Lineage, earlier: Dec 12 glossary (Q1); Dec 13 Core runs it as `finite` (Q69); Oct 27 the question "what the next moment depends on" (Q65, early).

**5. Same object, and `.obl`.** This is the test of the method (dimension 14), the meaning clause of the one object ("an answer is fixed exactly when it can be built from what is kept"), and the base of memory (dimension 6). In `.obl`: `prove covers(read_a, which_item)`, `refute covers(silent_read, which_item)`, `prove derive([r_a, r_b], v_both)`, `prove perp([r_a, r_b])` (`FND/obl-unified/Read.md:794, 883, 827, 813`).

**6. Open.** Which minimality the method means: the register's coarsest record, or the working method's least added distinction (F24, rolled back). The cost of finding a derivation (dimension 9).

---

## 5. Formulation, derivation, equivalence, determinism (F12 to F14)

**1. Formal content.**

- **F12.** `𝓕 = (X, S, T, 𝒜, C)`: admissible cases, available queries, required outcomes, permitted constructions and interactions, resource accounting. "Assumptions are no longer global: constant availability, R1, finiteness, the execution law and selection are _components of a formulation_. A result holds relative to its 𝓕." (`SPEC/F12/text.md`).
- **F13.** "`a` and `[[a,b],b]` have the same outcome profile but different construction traces." "a query's _profile_ is its meaning; its _derivation_ is its trace." "_No silent rewriting._" (`SPEC/F13/text.md`).
- **F14.** Six equalities: syntactic, extensional, mechanical, trace, resource, contextual. "A compiler must establish the equality required by the formulation before replacing one expression with another." Determinism is itself an equality: "same program and inputs ⇒ outputs extensionally equal **and** traces equal under trace equality, across runs and machines." (`SPEC/F14/text.md`).

**2. Built from, and supplied.** From F1 to F11. Everything put in by hand lives in 𝓕. This is where "supplied" has its formal home.

**3. Status.** Definitions; F13 cell 22 [finite]. Determinism: proved for the small question language (Q23); "Not established for the axioms alone" (Q25); refuted for "the saved state alone always forces one direction before the next request" (Q24).

**4. Newest form, and what changed.**

- Dec 20: a sixth field E, the required equality: "Attach E in the versioned envelope of the five-field formulation." (`FND/obl-unified/Read.md:1240`).
- Dec 21, UI after 10:24 AM: "We can now reconcile deterministic execution with genuinely unresolved alternatives without introducing randomness, a global scheduler, or an arbitrary choice of realization." (`ov-chain-007`). The update keeps every compatible case: `U' = {u ⊕ s | u ∈ U, s ∈ S}` (`OV3.26:13-sprint30i/T02-language-memory-reconstruction.md:20-22`).
- Dec 20 unified edition: "A deterministic answer can be “free”, “refused” or “unknown”." (`FND/obl-unified/Read.md:515`).

**5. Same object, and `.obl`.** The formulation is the `model` frame of a `.obl` file: `model Four { case [ff, ft, tf, tt] }` (`FND/obl-unified/Read.md:153`). The dictionary rule for `case`: "Fixes canonical index order `0..N-1` for all evaluations, least witnesses, decoders, and quotients." (`DICTIONARY.md`). That fixed order is what makes witnesses deterministic.

**6. Open.** O14.1, where E lives. Whether `model` is a word at all (dimension 13). Determinism from the axioms alone.

---

## 6. Trace, state, memory

**1. Formal content.**

- **F20.** `h = a₁a₂⋯aₙ`; traces form the free monoid over admitted actions.
- **F21.** `Q_h(t) = view(ht)`; `h ∼ h' ⟺ ∀t, Q_h(t) = Q_{h'}(t)`. "This is the Myhill–Nerode construction; the D4 "State" row is now a theorem, not a definition." (`SPEC/F21/text.md:12`).
- **F22.** `State = Trace/∼`; `Q_{ha}(t) = Q_h(at)`. "Determinism of state update is a theorem, not an assumption." Open: "the stronger claim that every recursively generated comparison query necessarily enacts itself as a trace" (O22.1). **Status of O22.1 (Dec 26, pointed out by the Lincoln session; quotes checked here):** the collection already answers it. "The Query Enactment Theorem" says of itself: "This is a finite, binary, deterministic answer to the two readings of [O22.1](../../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md). Weak realization is possible, simultaneously for all queries in an XOR-closed space, by one supplied law. Static necessity fails." (`4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-paper-discovery-20261220/works.csv`, line 8879; excerpts in `.../obelisk-results-20261220/passages.csv`, lines 7767–7769; the study itself, `obelisk-v6-wt/lowrank-three-reduction/query-enactment/`, is on Billy's computer and not here, so its proof is not checked). `3-studies/whole-picture-and-reviews/synthesis-29078/four.md`, line 21, notes that its update rule is assumed, not derived from D. So: strong reading, no (D6; blueprint section 07; that theorem); weak reading, yes, under a supplied law; open, which law holds (A1, A2). The later realizations (`TraceReading.lean`, `checks/pending/F22Record.lean` and its kin) add to the weak reading; they are not its first answer. **Answered Dec 26, under stated premises (Lincoln session, audited; Lean rechecked here):** read with F21, a trace is a query through a view. With the view *is y other to what the trace made of it?*, every query built by `other` from the start items is the query of some trace of turns by start items, for any table and any size (`TraceReading.every_query_is_a_trace`); for two silent items the trace is "a, then c" (`silent_pair_is_a_then_c`). If every turn's result has a present item with its meaning, every present y is taken to a present y' and is other to it exactly when the query says yes (`under_a_law_that_performs_everything`). This holds on both sides of step 79's fork: when `noCopy` stops, the record is already closed under every turn (`BothLaws.stopped_is_closed`). The difference left is that under `noCopy` the item reached may have got its meaning another way. Not forced by comparison alone: a law may do nothing (D6). Supplied: the view (F21 leaves it to the formulation) and that turns are performed at all. [Lean, core: `checks/TraceReading.lean` (the auditor's), `checks/BothLaws.lean`; both hash-matched and rechecked here] The session's audit (`AUDIT5.md`, sha256 `9749e173…`, relayed, not stored here) also lists the earlier studies that settle weaker forms (`3-studies/exchange-and-witnesses/enactment-3e80/Proof.md`, `formation-3e80/Report.md`).
- Plain words: a history is a question about the future. Two histories are the same state when no allowed future can tell them apart. The smallest memory is the number of such classes.

**2. Built from, and supplied.** From F15 applied to traces. Supplied: the admitted actions (A1) and `view`.

**3. Status.** F21 and F22 cell 39 [finite]; listed earlier evidence: "`ObeliskSearch.memory_iff`, `Dynamics.Consolidation.coarsest_closed`, `Interface.Component.equiv_coarsest`, `ClosureMemory.quotient`" and "`Comp13.universal_continuation_congruence_iff`" (`SPEC/F22/status.yaml`). The right congruence `h ∼ h' ⇒ ha ∼ h'a` is argued in full in `FND/conversation/main.md` (section "XII. The Markovian proof", Dec 20, 23:55 UTC).

**4. Newest form, and what changed.** Newest first.

- **Description is not storage** (Dec 23, 03:49 UTC, Drive): "a bounded description does not imply bounded storage, and zero entropy for a fixed seed/tick does not imply finite predictive state." (Q167).
- **Memory at every length** for the guarded crossing. "**Two preparations have identical replies for every finite request word exactly when their final cuts and all within-block tables agree.**" (`FND/obl-settlement-20261220/contacts/Theorem.md:9`) [written; census through 7 sites]. Its table of distinct futures (7, 50, 788, 26,282, 1,771,437, ...) I reproduced from its recurrence for n = 3 to 7 and 10 [finite, here]. "It is not a derivation of that family from naked comparison." (Q139).
- **Growing precision.** "Growing precision with Markovian update; finite local operations no history operand need not imply bounded information." (`OV3.26:13-sprint30i/T02-language-memory-reconstruction.md:115`).
- **Memory from interaction** (Dec 21, UI 1:00 AM): "**An expression’s memory is the structure of distinctions that its possible interactions can still expose.**" (`ov-chain-009`). The contact law `b_p(T_a x) = b_p(x) ⊕ β(p,a)b_a(x)`: "a contact changes what you can observe precisely through the distinction carried across a crossing." Required states grow 2, 4, 8, 16 as more neighbours may act (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:287-310`).
- **Replacing memory** (Dec 21, UI 12:53 AM): `L(L(A)) = L(A)` and `L(L(A) ∪ B) = L(A ∪ B)`; "A proposed replacement $R$ preserves the entire continuing ability of $A$, across every possible future addition of expressions, exactly when" L(R) = L(A). (same file, lines 195-219) [Lean, source].
- **The compression defect** (Dec 21, UI 6:48 AM): `D = PT²P − (PTP)² = PT(I−P)TP = L*L`. "**The minimum number of additional linear dimensions required to preserve repeated application of this distinction is exactly the rank of its compression defect.**" For N answer words with positive weight, `rank D = N − 1` (`OV:01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md:261-311`) [written; 12 supporting Lean results per source]. I checked `rank D = N − 1` on 200 random supports [finite, here].
- **memory.obl** (Dec 20): "For each owner, the committed mathematical state is the executable source memory.obl." A new state is the old source plus new lines (`FND/house-29203/network/sovereign/Runtime.md:11`).
- **Memory without a history operand** (Dec 21): "The present structure contains whatever differences still matter to its possible continuations." (`OV:01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md:90`).
- **The memory class is the quantum state.** "For a specified experiment, the irreducible predictive object is the class of histories with the same future answers. If all projective tests of a pure quantum system are allowed, that class is a ray. A wave function is a choice of coordinates for it. A smaller control menu can require less. A controller with memory can require more." (`3-studies/exchange-and-witnesses/wave-function-01a288f9/synthesis-final/output/pdf/Obelisk-Foundations.pdf`, page 1; date unknown, Dec 18 to 20 by its session). Its own limit: "The strongest unconditional conclusion here is the recovery criterion. The strongest physical claim remains conditional." (page 15). The density-matrix step is a "Conditional theorem for d = 4 and 16" (page 12).
- Earlier: Dec 17, "Two distinguishable histories can merge while preserving every future distinction." (Q106). F23 "Memory is state" was withdrawn Dec 18; its text: "**state is the minimal memory.**" (`SPEC/archive/F23-F24-rolled-back.md`).

**5. Same object, and `.obl`.** Memory is the test (dimension 4) applied to all futures. In `.obl` it is the word `compile`, the "minimal Nerode machine", and `reuse`, "refusal-aware continuation congruence" (`DICTIONARY.md`):

```obl
q_turn_a = compile(profiles, v_both, [turn(A)])
refute reuse(profiles, v_both, [turn(A)])
```

(`FND/obl-unified/Read.md:780, 836`). In the runtime, memory is the `.obl` source itself.

**Drive, Dec 22–23.**
- **Merge law, Dec 17 source.** "Two histories can merge iff their profiles P(h) of all permitted future answers agree; minimum exact memory states = card(image P). No entropy, physical price, encoding or probability enters this count." (`DRIVE:PREHISTORY` §1).
- **The memory law with a frozen record.** "The minimum unrestricted labels are max over attained r of the number of distinct T rows at r" and "A new label computed solely from r can never distinguish an already-collided pair." (`DRIVE:PROOFBANK` §2). This is F24 restated with the full future row T.
- **All loss happens at the first step.** For returns along positive paths: "All transport loss is already in the initial projection; the images of these projections transport reversibly." (`DRIVE:GAMMA` §2).
- **Fusion versus history, counted.** On the three-point plane, of 4,096 assignments, "Exactly 12 crossing-compatible assignments: eight retain history and reject fusion, four accept fusion and erase history." (`DRIVE:GAMMA` §2). Plain words: in this finite model you can keep history or fuse, not both.
- **Common core.** Path updates factor as $P_{xy}=e_y d_x$; "a positive return on M_x equals identity iff the embedding e_x is onto." (`DRIVE:CROSSINGS` §2).
- **The crossing quotient, by depth.** For the guarded crossing on six slots, classes grow 1, 32, 317, ... to "26,282 classes" at depth 16; "Inputs 712 and 728 coincide through depth 14, first separate at depth 15". "Depth 15 and width 15 are different quantities." (`DRIVE:CROSSINGS` §1).
- **Two closures for quantum records.** $L_0\subseteq V\subseteq C^*(V)_{sa}$: "a physical device may require coherence that no present observation explicitly asks for." (`DRIVE:PREHISTORY` §2).
- **Partition versus cover.** "exact single answer admits a partition, shared legal choice can require a cover." (`DRIVE:WITNESS` §2).
- **Unbounded futures from a supplied law.** The countdown oscillator: "Distinct diagonal states therefore have different future words." It "is a supplied transition law and unbounded state" (`DRIVE:WITNESS` §3).
- **Fixed rank, unbounded futures.** "A stationary finite full state carrier cannot have infinitely many distinct deterministic future words." Growth needs a supplied allocation: "no free rank-only infinite memory." (`DRIVE:GAMMA` §7).

**Primary sources behind the Drive summary.**
- **First Mark Theorem** (`3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md`): with any memory, even infinite or quantum, if silence acts as identity and every F19 crossing is an equality of the port update, then "For fixed starting profile x, the final profile y and the single Boolean m indicating whether any turn fired determine the complete memory transformation." Plain words: after any run, only where you ended and whether anything fired matter.
- **Common Core Theorem** (`3-studies/whole-picture-and-reviews/concordance-3e80/Report.md` §3): "A positive return can distinguish itself from inactivity exactly at the legal memory values outside the image of the common core."
- **Cover law** (`3-studies/whole-picture-and-reviews/concord-29159/README.md`): a history machine succeeds iff there are sets $C_m$ with $x\in C_{i(x)}$, $g(m)\in\bigcap_{x\in C_m}P(x)$, $T_a(C_m)\subseteq C_{\delta(a,m)}$. "Requiring memory to factor through the present world restricts this to partitions." In the full-permutation family the minima are 2, n and n+1 for static, history and current-world memory.
- **The boundary law** (`3-studies/exchange-and-witnesses/boundary-29078/Read.md` §1): "On a finite domain the minimum unrestricted number of new labels is max over attained r of the number of distinct T rows at r." And: "Extra time or random coins independent of the hidden history cannot restore exact recovery."

**Drive, Dec 23 evening.**
- **A complete prediction record can miss every event.** For the pair scanner, "Even on any given full original R, every event sequence of length d occurs". Costs: "With R(w) available, first d event bits need 2^d tags"; reconstructing R(w) from R(C^d w) needs 3^d; R(w) and events need 6^d (`DRIVE:RECURSIVE` §1; source `continuation-readout/whole-theory`).
- **Indivisible readings from an injective rule.** Under Rule 90, "no single stochastic divider can transport the middle observation to the end on these preparations." "The underlying rule is injective on finite support by Laurent polynomial multiplication; the loss is observational." (`DRIVE:RECURSIVE` §3; source `3-studies/memory-and-records/endogenous-285a9/Bridges.md`).
- **Learning a record costs differently from storing it.** A fixed run needs binomial(d, ⌊d/2⌋) preparations; an adaptive design needs "≤d+floor(d²/4)" (`DRIVE:RECURSIVE` §4).
- **Scalar prediction versus physical memory.** "Reading L₀ suffices for every future probability exactly when L₀ = V." (`3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/session-synthesis/Synthesis.md`). An exact physical memory must keep the operator algebra: "For A=⊕ M_dj, the stated unassisted memory dimension is Σd_j, not dim V." (`DRIVE:ROUTING` §5).
- **A restored endpoint is weaker than a return.** The old 414-write exchange "restored labels but left borrowed history affected in 153 visible starts"; the 1,610-word construction restores all hidden states (`DRIVE:ROUTING` §1).
- **Full next-menu recording forces exponential state.** "Unrestricted branching then requires 2^(n−1) states for fixed first result at length n. A finite reversible system cannot supply this under unbounded branching" (`DRIVE:ROUTING` §2).

**6. Open.** O22.1 (does a query enact itself; for its status, answered in the collection in both readings, see F22 above). The physical step from memory class to density matrix beyond d = 4 and 16. Pricing the storage of a delayed mark (dimension 11).

---

## 7. Composition: fusion, compete and compose, ports, two fields and their boundary

**1. Formal content.**

- **XOR is forced by fusion** (Dec 21, UI 12:35 to 12:53 AM). For readings `f(a,h)`, `g(b,h)` that both depend on a shared interior h, an informative bit built from them that does not depend on h must be `k(x,y) = x ⊕ y ⊕ k(0,0)`, and `f(a,h) = F(a) ⊕ u(h)`, `g(b,h) = G(b) ⊕ u(h)` (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:161-177`) [Lean, source: "All three theorems report zero axiom dependencies"]. I checked the finite case with two values each: only XOR and its complement survive [finite, here]. Premise: private and shared parts vary independently (`pt-supplied-020`).
- **Shared ports.** "Two expressions can directly interact precisely through a shared port on the fusion boundary." (`FND/conversation/main.md:1910`, Dec 20, about 23:48 UTC). In v6: "Two exterior elements share exactly one port" iff [A,B] ≠ 0 and [A,B]² = 0, and then the shared port is ker [A,B] (C5, `V6/THEORY.md`) [Lean, source].
- **The architecture.** "**The boundary carries the interaction. Each sovereign expression carries its own continuation.**" (`FND/conversation/main.md:2165`). For a port p: `m_i = act_{i,p}(s_i,u_i)`, `(r_i) = Φ_p((m_i), j_p)`, `s_i' = upd_{i,p}(s_i,u_i,r_i)`; "No participant needs other private state" (`OV3.26:13-sprint30i/T02-language-memory-reconstruction.md:214`).
- **Two fields and their boundary.** "The original Obelisk architecture begins with two fields and the boundary where they meet." (`FND/conversation/main.md:1922`, Dec 20, 23:55 UTC). v6: "Obelisk is a metric-free model of the boundary between two fields, built as the boundary of a SymTFT sandwich and aimed at a fusion 2-category." (`V6/OPEN.md:3`).
- **v6 main theorem.** From four distinctions on a projective line and two dualities, "these force a harmonic quadruple and two anticommuting involutions" X and Z. The remainder `D = ρ − hω` satisfies `4 det D = (1−h)² − x² − z²`, and every locked invariant is a sign stratum of D: interior = positive definite, boundary Γ₀ = rank one, exterior = indefinite, apex A = zero (`V6/THEORY.md`, "The main theorem") [Lean, source; tagged JOIN].
- **Compete and compose** (early, Dec 8 to 9, v4): "**Dual Modes of Interaction:** Expressions may both **compete** and **compose**." (`r3-architecture-035`). Two expressions with the same two ends compete; two that chain through a middle one compose (Q61).

**2. Built from, and supplied.** XOR-from-fusion: from F2 and "survive fusion" plus independence. v6: from System P (four points on a line, projectivities, positivity, comparison with ω, a chart), "Stated choice" each (`V6/THEORY.md`, Axioms). Ports: from the port model of v6 or from incidence.

**3. Status.** Fusion theorem [Lean, source; finite, here]. v6 sandwich: "Lean checks π|_H = 0, the nonzero class and the double-coset count; the 2-category is not built." (C26, CITED). Compete has no law: "I found no law, built or written as final, for who competes, wins, survives or dies." (`r3-architecture`).

**4. Newest form, and what changed.**

- Dec 21, UI 12:53 AM, the chain, drawn as a column of arrows in the source: Distinction, then Shared computational boundary, then Fusion, then Surviving consequence, then New available expression, then Further interaction (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:236-250`).
- Dec 21, UI 12:53 AM: "the closure theorem concerns a fixed, additive family of local operations. Destructive transformations, measurement disturbance, changing permissions and noncommuting interactions require their corresponding continuation semantics." (line 255).
- Dec 21, UI 1:24 AM: "**For the directed-line fragment, the expressions themselves can generate the complete family of composition tests needed to determine which distinctions must survive.**" (`ov-fork-010`).
- Dec 21: ports can be recovered from outputs alone (six anonymous readings, four junctions; `OV:02-current/Midnight-foundation-excerpts-sprint30.md:367-390`).
- The incidence identity `yᵀ(Mᵀx) = (My)ᵀx` and its two kernels: ker Mᵀ is "Different underlying realities producing the same available observations", and ker M is "Different constructions producing the same observable conclusion"; "alternative proofs are related by combinations of closed cycles" (`OV:01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md:19-55`).
- "Meeting, admissibility, enactment and influence are kept apart. A shared port does not mean anything ran" (`mp-lastturns-007`).

**5. Same object, and `.obl`.** `other` is fusion; dimension 2 is its algebra; dimension 6 is what must survive it. In `.obl`: `port [a, b]`, `line e_ab = compose(e_ac, e_cb)`, `w_star = witness(e_cs, e_ac, e_cb)` (`FND/obl-unified/Read.md:673, 771, 766`). `compose` "Eliminates shared port $q$ via quadratic compilation" (`DICTIONARY.md`).

**Drive, Dec 23 evening.**
- **Completed crossings do not give intermediate order** (`3-studies/exchange-and-witnesses/overlap-order-01a2915b/Proof.md`): "The universal implication fails." "Table 13 requires an extra bit for either fixed order. Table 21 permits both." The chain price is exact: $N_{records}=d^kq^{n-2k}$, $M_{max}=\mu^k$, $w=\lceil\log_2\mu^k\rceil$, so "extra memory exactly multiplicative across isolated seams" (`DRIVE:OVERLAP` §2, §8).
- **One good local reading is not compositional correctness.** "For heterogeneous laws the reading is BᵢAⱼ, not the conjunction of their individual good properties." (`DRIVE:OVERLAP` §3).
- **Reciprocal passage needs two sectors** (`3-studies/exchange-and-witnesses/reciprocity-01a290db/Report.md`): "all asymmetric transfers can be realized exactly when **each of two classes contains an admitted contact**." Of 4,096 permission masks, 3,969 are complete (`DRIVE:OVERLAP` §4).
- **Formation versus recurrence.** "Formation permits every connected graph in the stated model." Two local conditions force the four-cycle $O(y,h)\to D(y,h')\to O(y,h')\to D(y,h)\to O(y,h)$; "Exact recurrence is not an automatic clock or ability to stop" (`DRIVE:FIVE` §2).

**6. Open.**

- The fusion 2-category itself (T4 in `V6/THEORY.md`: a 2-category "with the following properties" is a target).
- Joining the register's binary space to v6's two fields; for the cone step the record says the boundary part "is supported only as data on both sides, with no statement that joins them." (`gap-geometry-008`).
- A law for compete.

---

## 8. Geometry: the cone chart, the metric condition, curvature, the light cone

**1. Formal content.**

- **The cone chart of the test** (Dec 21, UI 6:48 AM). Split a signed bit X into its mean, the part the record explains and the rest: `1 = d² + V + U`. Put `r² = d² + U`; then `0 ≤ d ≤ r ≤ 1`, "Exactly the scalar inequalities of the Obelisk cone–cylinder chart" (`OV:02-current/Fork-load-bearing-excerpts-sprint30.md:82-106`). On the cone `r = d`: "Every attained record forces the answer". Outside: "At least one distinction remains unresolved". On the cylinder `r = 1`: "The record is independent of the binary answer". I checked `1 = d² + V + U` and the inequalities on 500 random records [finite, here]. The source calls the match "proposed" and "operationally testable".
- **One distinction, two places.** "**The same maximally entropic distinction occupies the perimeter or the center according to what is recoverable through the record.**" (same file, line 143).
- **When there is a geometry at all.** Describe each case by all its future answers; "Equality means indistinguishability under all future participation." (`3-studies/exchange-and-witnesses/metric-29078/Read.md:9`). Then "There is one positive inner product on V preserved by every action." (line 24) exactly when "For every a and every distinct x,y in X, δ(Aⁿx,Aⁿy) does not tend to zero." (line 21). "Exact recovery alone does not produce this inner product; the no-asymptotic-coalescence condition is the sharp additional hypothesis in this formulation." (Q163, Drive, Dec 23). Plain words: angles exist exactly when repeated action never makes two different cases merge. I checked the study's examples: `M = [[1,1],[−2,−1]]` has `M² = −I` and keeps `[[2,1],[1,1]]`; the echo test's determinant, trace and boundedness rule [finite, here].
- **v6 geometry.** The locked primitives: apex A at (r=0, h=1), boundary `r = 1 − h`, two fields meeting along Γ₀, cells by two setpoints (`FND/sources/obelisk-v7/core/Obelisk/Primitives.lean`). With Y = iXZ, "the strata are the causal classes of Minkowski space and the boundary is the future light cone" (`V6/README.md`).
- **Curvature as holonomy.** Under a stated transport choice (μ = 1), "a star of three cells is flat", and around any triangle of cells the holonomy has H² = −1 (C67, `V6/THEORY.md`) [Lean, source; JOIN].
- **The chart is forced** under four conditions: linear, respects interior and boundary, commutes with the swap, reads the axis as ω (C86, `V6/THEORY.md`) [Lean, source].

**2. Built from, and supplied.** The chart: from a signed bit, a record and squared lengths, plus a weighting. The metric: from future profiles, a menu of words and bounded readings, plus no coalescence. v6: System P's stated choices. Holonomy: a transport choice.

**3. Status.** Chart [written; 15 Lean supporting results per source; finite, here]. Metric criterion [written; `Metric.lean` checks algebra steps per source; finite, here on examples]. v6 [Lean, source].

**4. Newest form, and what changed.**

- Dec 21: Billy's note that the cone is derived; a Dec 22 survey reads it as combinatorics, then sign, then cone, "as a fusion 2-category boundary" (`gap-geometry-007`, `-008`). The last step has no joining statement.
- Dec 21, UI 7:29 AM: "The geometry is representing consequences of the distinctions and their composition. It supplies no independent dynamics." (`ov-fork-016`). Billy, UI 4:57 AM: "The geometry will never "establish" any "dynamics"" (Q134).
- Dec 21, crossing levels: "the full two-level frontier": `3721U ≥ 3t(64t − 61)` (`OV:02-current/Fork-load-bearing-excerpts-sprint30.md:271`) [written].
- **Slope 1:** the source says it is stipulated in `Primitives.lean`; chain step 9 settles C4. The slope is derived from pooled comparison counts, and only the real completion is supplied.
- Early: Oct 22, a given 45 degree cone (`gap-geometry-046`); about Dec 9, "there is no cone" (`gap-geometry-043`).

**5. Same object, and `.obl`.** The chart is a picture of Force (dimension 3): cone = forced, cylinder = blind. Unfurling: `ds² = dd²/(1−d²) + (1−d²)dφ²`; "The first coefficient is exactly the binary Fisher information." (`OV:02-current/Fork-load-bearing-excerpts-sprint30.md:156-164`). In `.obl`: `read onceBit = other(mark,target)`; `read twiceBit = other(onceBit,target)` (lines 22-24), the program the chart is computed from. The v6 word `witness` computes a squared commutator that is zero exactly when a line attaches to a shared port (`DICTIONARY.md`, word 15).

**Drive, Dec 22–23.**
- **Reversal clock.** For a legal edge, a reversing polynomial exists "exactly by absence of an odd zero-sum dependency". The quadratic "fails exactly 36→123 and 48→111, and the cubic reverses all 70." For amplitudes on reversing edges, "grade operator Γ and transfer T anticommute" (`DRIVE:PROOFBANK` §3).
- **Six readings with an error bound.** "Equality of six scores iff w=±v; exact error certificate 3D ≤ S ≤ 6D where D=‖v−w‖²‖v+w‖². Both constants attained." (`DRIVE:TRAJECTORY` §4).
- **Set retractions are not projections.** The common-core factorization "is a meaningful earlier link to the overnight projection/return compression defect, but set retractions are not orthogonal Hilbert projections." (`DRIVE:CROSSINGS` §2).

**Primary source.** "A Boolean polynomial of degree at most d reverses on every edge iff no odd collection of legal edges has D_d sum zero." (`3-studies/exchange-and-witnesses/clocks-29078/Read.md`). Plain words: a reversal clock of a given degree exists exactly when no odd set of moves cancels.

**The cone from pooled replies** (`3-studies/otherness/axiom-return-1220/Result.md` §3 on). Pool pair counts $A=\sum a_i^2$, $B=\sum a_ib_i$, $D=\sum b_i^2$. Then "t=A+D,   x=2B,   z=A−D" and "t²−x²−z²=4(AD−B²)." "A zero record is the apex." "Real closure gives exactly t≥√(x²+z²). The real completion is extra." The same algebra gives back the three regions: "A nonzero boundary form gives a square-zero action. Strict interior gives negative square and exterior positive square." Plain words: the cone is the shape of pooled comparison counts; it is not postulated. Limit: "The derivation does not make every operational permission a consequence of existence."

**6. Open.** The fusion 2-category step. Whether recoverable distinctions force a causal light cone ("The entire sequence has not been established", `r3-physics-009`). Curvature as gravity (dimension 12). The angle of the chart versus the oriented azimuth: "There is still a genuine identification problem" (`VERBATIM-LOAD-BEARING-EXCERPTS.md:393`).

---

## 9. Cost and complexity

**1. Formal content.**

- **Cost model.** `other` costs 0, `change` costs 1, each distinct product once (F9, F11). "At width one, this equals multiplicative complexity." (`r3-cost-023`, Dec 18). Plain words: the cost of a function is its least number of AND gates when XOR is free.
- **The full adder** needs exactly one paid step: `carry = [a,[a,b]*[a,c]]`; "Zero changes cannot suffice because carry is nonlinear." (`SPEC/F11/text.md`). Why one is needed, [Lean, here]: every XOR-with-constants function has even weight on the four-row square, and AND has odd weight.
- **The shared cost theorem** (Dec 21, UI 8:36 AM): `MC(AY) = Σ_{i: A_·i ≠ 0} max(m_i − 1, 0)` as an `IsLeast` statement `Shared.optimal` (`OV:01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md:554-579`) [Lean, source, screen-reported]. Also `Shared.protectedCost`: `MC(F,G) ≥ r + p` from an irreducible denominator `2^p`.
- **Force and SAT.** "The switch is forced false precisely when the formula is unsatisfiable." (`r3-cost-024`, Dec 18; first Dec 12). So "An efficient all-input decision of switch forcedness would also decide SAT by complementing its answer." (`r3-cost-040`).
- **P versus NP as an orthogonality statement.** `P ≠ NP iff ∃ L ∈ NP, ∃ (xᵢ,yᵢ) ∈ P⊥∞, ∀ i, L(xᵢ) ≠ L(yᵢ)` (`3-studies/computation/pnp-foundations-map/README.md`, section 3). In Lean: `ClassP_ne_ClassNP_iff_orthogonal_sequence` and `ClassP_eq_ClassNP_iff_panel_entropy_zero` (`FND/fundamental-9d56c052/lean/StandardComplexity.lean:1436, 1456`); their logged axioms are `propext, Classical.choice, Quot.sound` (`StandardComplexity.log:14-19`) [Lean, source]. Plain words: P differs from NP exactly when some NP question can tell apart pairs that every fixed P question eventually cannot.
- **The critical binary exponential.** "In every cover of width $d$, all nonzero words appear.": `min |r(W)| = 2^d − 1` (`3-studies/memory-and-records/minimum-recovery/critical-cover/README.md`) [Lean, source: `Saturation.lean`]. I checked it on 60 random graphs [finite, here]. For graphs, `d = ⌈log₂ χ(G)⌉`.
- **Three charges.** "One binary distinction is insufficient. Two independent binary distinctions recover all four charge states." (`r3-cost-052`) and "Three nonneutral charges suffice. Two provably cannot implement NAND" (`r3-cost-051`), Dec 12.

**2. Built from, and supplied.** From D5 and F9 to F11; R1 and the constant 1 are supplied. The SAT link uses the standard NP-completeness of 3-SAT.

**3. Status.** Adder [finite; Lean, here for the parity step]. `Shared.optimal` is "a source recovery obligation" (`r3-cost-002`, Drive, Dec 22): reported checked on screen, file not found. P versus NP: "This is a *characterization*, not a proof of P≠NP." (`ov-chain-017`). 31-AND target S₄: "Odd accepting parity forces s≥31" (`r3-cost-028`); no 31-AND circuit and no proof of 32 (`r3-cost-027`) [open]. HC₄ between 9 and 14 [open].

**4. Newest form, and what changed.**

- Dec 22, 23:06 UTC (Drive): "This E is the declared Boolean obstruction index, not automatically measured Shannon entropy or a physical equality." (`r3-cost-001`) and "A polynomial-time interval algorithm isn't a solution for arbitrary SAT predicates." (`r3-cost-003`).
- Dec 21, UI 10:42 AM: polynomial bounds "for the specified computations. They do not establish a universal polynomial-time theorem for arbitrary mathematical predicates." (`ov-chain-019`).
- **Three costs, not one** (`r3-cost`): gates (AND count), requests ("We charge one per request including restoration", `r3-cost-020`), and memory (the least record).
- Dec 21, the strict-access count forces the Fano plane: "seven does **not** follow from primality; it follows from number of nonzero vectors in three binary dimensions with parity constraints" (`OV:01-previous/Beal-arc.md`, B08 section) [written].
- Dec 13: the two compiled force procedures need at least 2^m steps on one family; "It leaves the question about all possible algorithms open." (Q132).

**5. Same object, and `.obl`.** Cost is the algebra (dimension 2): order leaves a sign, and the sign is the paid step. In `.obl`: `prove switch(1, [[1, 1, 1], [-1, -1, -1]])`, `refute build([x2, y2], [xy2], 0)`, `prove encode([bx, by_w, bz], xyz, 3, 0)`, `prove decide(...)`, `prove perp_inf(...)` (`FND/obl-unified/Read.md:808-869`).

**Drive, Dec 22–23.**
- **A positive-turn selector cannot be injective.** On a rank-eight frame, with $c(x)=\sum_{i<j}M_{ij}x_ix_j$ and $q=c+\mathrm{parity}$, "Each basis positive turn flips c and preserves q." Maximum matching "gives exactly 240 of 255 distinct outputs. Deficit 15 preparations, **not 15 bits**." (`DRIVE:GAMMA` §3).
- **Degree four.** For one extra recovery bit in the live controller, "exact recovery with one extra bit has **minimum raw Boolean degree four**." (`DRIVE:GAMMA` §4).
- **Costs depend on the task.** Simultaneous Boolean task costs "2,5,12,22 for n=3,4,5,6 in the stated access model" (`DRIVE:TRAJECTORY` §3). HC₄ slot model: "minimum 18 slots, six optimal unions" (`DRIVE:CROSSINGS` §4). A restricted HC₄ continuation needs six products: "not a general lower bound for arbitrary circuits or for P versus NP." (`DRIVE:PROOFBANK` §5).
- **Order-convex differences.** For records that are order ideals, $\{A\triangle B\} = \mathrm{Conv}(P)$, so "all 2^m difference patterns are attained iff height(P)≤2". "State count, difference saturation, and weighted entropy must not be equated." (`DRIVE:PREHISTORY` §6).

**Drive, Dec 23 evening.**
- **What one AND costs depends on the model.** "hit(x,y,z)=x XOR z XOR (x XOR y)(y XOR z)"; "uv=hit(u,0,v) XOR u XOR v." "A single trace, endpoint, observed rank and shared circuit cannot be priced interchangeably." (`DRIVE:MULTICUT` §1; source `3-studies/computation/multi-cut-complexity/`).
- **Disjoint cubics.** "J1=J2=2m, J3=2m−1 for m≥2", with the decoder uncharged (`DRIVE:MULTICUT` §1).
- **HC4 and HC5.** HC4 quartic rank 30 against a cap of 28; "The target HC5's corresponding quartic contraction rank is *14*, so the HC4 rank test does not generalize by increasing size." S4 gives "a scalar 31-gate lower bound by the usual AND degree model" (`DRIVE:MULTICUT` §2–3).
- **Order costs work, not time.** For mixed pairs a decreasing potential $P=\sum w_i m_i$ gives exact maxima "3,15,54,174,537" for 2–6 pairs; "No elapsed time assumption" (`DRIVE:FIVE` §3).
- **Reciprocal passage circuit.** "≥11 shared ANDs"; "This is finite multiplicative complexity. It is not a general lower bound on runtime or circuit depth." (`DRIVE:OVERLAP` §4).

**6. Open.** P versus NP. S₄ at 31 or 32. HC₄. Billy's hypothesis "it does up to the point of the binary critical exponential" (`r3-cost-050`).

---

## 10. Entropy, information, energy, orthogonality

**1. Formal content.**

- **One quantity** (Dec 21, UI 6:48 AM). For an answer with probability p inside a record value, put `m = 1 − 2p` and `δ = 1 − m² = 4p(1−p)`. Then, in the source's table: Force is δ = 0, "precisely when an answer is forced"; Freedom is δ > 0, "precisely when both answers occur"; orthogonality of compared signs and maximum binary Shannon entropy are both δ = 1; the probability of a failed reconstructed return is δ/2 (`OV:02-current/Fork-load-bearing-excerpts-sprint30.md:65-76`). And `I − W² = ((1−m²)/2)[[1,−1],[−1,1]]`.
- **Orthogonality is entropy, made exact.** The largest conditional entropy of Q given R, over fair pairs x, y with Q(x) ≠ Q(y), is 0 if recovery is possible and 1 if recovery fails (boxed in `OV:06-sprint30b/Fork-0527-to-0547-reconstruction.md`, UI 5:47 AM). "That is why the statement *orthogonality is entropy* has genuine mathematical content, provided we retain the full pairing, question and probability law." (`r3-cost-059`).
- **Many differences, little entropy.** "the critical binary exponential can be fully saturated while the Shannon entropy of the surviving information grows only logarithmically in the critical width." (`r3-cost-012`, Dec 20, 13:11 UTC).
- **Three aims.** "Exact force, entropy reduction and successful prediction are three distinct optimization problems that can diverge enormously inside the same underlying system." (`ov-beal-014`).
- **Energy.** "False as a universal identity. Equal entropies can conceal opposite energetic configurations." (`r3-physics-015`); hidden energy orthogonal to the readings has "an exact mathematical formulation through conditional expectation and the existing involution fold." (`r3-physics-016`), Dec 20.
- **Temperature** (v6): "its inverse temperature is its Hilbert distance `log((1 + r)/(1 − r))` from ω" (C44, `V6/README.md`) [Lean, source; JOIN].

**2. Built from, and supplied.** From Force and a probability law. The weights are supplied: "**Weights are part of the premise.**" (Q113).

**3. Status.** The δ table and the sphere [written; Lean for supporting results per source]. "This was automated screening followed by targeted contextual reading" (`VERBATIM-LOAD-BEARING-EXCERPTS.md:532`). Energy answers [written, scoped]. "| Maximum entropy universally equals minimum physical energy | Unestablished |" (`r3-physics-021`).

**4. Newest form, and what changed.**

- Dec 22, 23:06 UTC: the P-versus-NP entropy is a declared obstruction index, not Shannon entropy (`r3-cost-001`).
- Dec 21: "Force comes before probability: a free answer is not yet an entropy value" (WRITE-UP, `ov-fork-018`).
- Dec 21: identical averages, different Force: two `.obl` expressions agree on every averaged curvature, entropy and influence, yet `prove force(x,0,f,0)` and `prove force(x,0,g,"free")` (`VERBATIM-LOAD-BEARING-EXCERPTS.md:487-503`). "The compression defect remembers where the unresolved distinctions live. Its average forgets where they live." (line 513).
- Dec 12, 14:42 UTC: "Every fixed question eventually becomes blind to the distinction." (`r3-cost-054`, early December).

**5. Same object, and `.obl`.** Entropy is the Force answer weighted. Free means positive entropy; forced means zero. In `.obl`, `prove perp_inf(...)` is the "eventual blindness" form, and `force` returns the free or forced status that the entropy then weights.

**Drive, Dec 23 evening.** "at p=.01 about .080793 bits" of conditional report entropy, while the domain-level opposite-pair score "is one regardless of the selected weights". A deterministic oscillator gives "unbounded state distinctions in a deterministic run whose seed-conditioned entropy is zero." (`DRIVE:RECURSIVE` §2; source `3-studies/whole-picture-and-reviews/audit-observation-29159/README.md`). Plain words: state count, entropy and orthogonality are three different numbers.

**6. Open.** Billy's "grand unification of entropies" (`r3-cost-013`) as one theorem. A universal energy statement. Where the weights come from.

---

## 11. Dynamics: execution, selection, what happens next

**1. Formal content.**

- **D6 amendment.** "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone." (`SPEC/D6/text.md:27`).
- **D7, the two admissions.** "**A1 Execution law** (model assumption): what interactions can happen" and "**A2 Selection mechanism** (operational requirement for autonomous agents): which permitted interaction is enacted." The form: "Selection must be a total function of the agent's record with a fixed, specified tie-break. Probabilistic selection is admissible only as an explicit seed in the record." (`SPEC/D7/text.md:39`).
- **A1, in part.** The turn is the unique nonidentity change under its conditions (dimension 2). "This derives the F18 turn as the unique nonidentity map within these constraints" (`FND/obl-a1-a2-derivation/Findings.md:13`).
- **Symmetry gives silence.** "Yet deterministic exchange symmetry forces silence." (`r3-asks-007`, Dec 20, 12:52 UTC). "An intrinsic deterministic rule must commute with every relabeling that preserves B. The symmetry Tₓ fixes x, so it fixes F(x)." (`Obelisk-Foundations.pdf`, page 3).
- **The stabilizer criterion.** "**A deterministic anonymous selector exists on a preparation orbit iff its permitted menu contains an action fixed by that preparation's stabilizer.**" (`FND/obl-settlement-20261220/foundations/FOUNDATIONS.md`, section 3) [written].
- **The quarter turn from least memory** (Dec 21, UI 9:58 AM). For a binary reading where both values can repeat, "The smallest adequate predictive record has four states. The minimizing observable sequence is uniquely determined up to its starting position: 001100110011..." with `T(a,b) = (b, 1⊕a)`, `T² = −I`, `T⁴ = I`. "It still requires a selection principle, namely minimizing sufficient predictive memory." (`VERBATIM-LOAD-BEARING-EXCERPTS.md:767-803`). I checked the uniqueness of 0011 [finite, here] and the order 4 [Lean, here]. Without full reachability it fails: "**Maximal entropy, force and reversibility alone do not select the quarter turn. Reachability across the entire pair space does.**" (`OV:05-sprint30-completion/Beal-morning-supplement.md`).

**2. Built from, and supplied.** A1 and A2 are not built; they are admissions. Every candidate rule below is supplied.

**3. Status.** A1 and A2: "not admitted" (WRITE-UP register table). The Seventh Participant: 18 Lean theorems per source (`FND/participation-trace/selector/README.md`). Twin study: finite, with Lean for named parts.

**4. Newest form, and what changed.** Newest first.

- Dec 23, 01:28 UTC (Drive): "The exact earlier user demand about what must actually happen is not satisfied just because there is a unique visible effect." (Q138).
- Dec 22, 23:06 UTC: enactment and selection "is not implied by any of the first five" layers (Q101).
- Dec 21, UI about 1:07 AM: "The principal outstanding challenge is closing the remaining gap between an available interaction and self-directed enactment" (`ov-chain-005`).
- Dec 21, 00:40 UTC, the last saved question: "**When several distinctions can be supplied, does the expression's existing construction force which one is enacted next, or is the complete collection of available interactions itself the required result?**" (`FND/conversation/main.md:3976`). Same answer: "I would withdraw the suggestion that the architecture generally requires an independently supplied direction bit." (line 3954).
- **Three tie-breakers in the record**, each with something supplied:
  1. A direction rule on the present graph, the Seventh Participant. "**A send can create the contact that uniquely qualifies for the next send.**" "Seven is the minimum size of a connected fixed graph supporting an endless fresh handoff under any deterministic anonymous present-graph policy" (`FND/participation-trace/selector/README.md`). But: "The forward and reverse laws are individually deterministic. The existing primitives do not choose between them." (`FND/conversation/main.md:3159`).
  2. A history mark, the twin study: "An equivariant deterministic selector supplied only swap-invariant inputs must give them the same answer. A scalar pulse cannot select exactly one." (`3-studies/exchange-and-witnesses/compose-contact-29199/Join.md:34`). "The snapshot three enacted sends back contains exactly one of the two edges to D." (line 36). Rule: `take(x,D) = change(ready(x,D), other(b,m(x)))` (line 38). "This regenerates the mark for the next fork." (line 40). "Neither an external name nor an arbitrary tie-break appears in the local rule." (line 42). Still supplied: the pulse b, readiness, and a host that "schedules transactions, retains history" (line 20).
  3. A third witness: "an observer whose entire accessible information consists of the relative distinction between these participants cannot detect that the encounter occurred." (`r3-asks-035`).
- **The bounded seed.** Billy, Dec 20, 12:35 UTC: "HOW A BOUNDED SEED AUTONOMOUSLY GENERATES INTERACTIONS THAT MAKE UNBOUNDEDLY MANY DISTINCTIONS NECESSARY" (`gap-billy-028`). Answer, 13:01 UTC: "**We have a constructive answer to the bounded-seed question, under explicit assumptions.**" (`r3-physics-027`); "A finite deterministic closed system with \(N\) complete states can have at most \(N\) different autonomous futures." (`r3-physics-029`); "Its rule, seed and supply of cells are inputs." (`r3-physics-030`).
- **"No scheduler" is not about the process (corrected Dec 26).** An earlier version of this file listed "NO SCHEDULER. ZERO SCHEDULING." (`r3-architecture-024`, Dec 20) here as if it were a rule for firing. In context it is Billy telling an AI to stop an hourly job and work straight through (`7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5`, line 1322, message 86; checked here; the Lincoln session's audit caught the same misreading). Do not use it as a premise. The runtime line "No network delivery, background polling, scheduler or publication occurs." (`r3-architecture-010`) is about the agent runtime, not the firing rule either.
- **Occurrence versus consequence.** "With the same probes, values, comparison, permission relation and deterministic conditional updates, a service that receives no invocation can have the empty trace. A service invoked once can have a one-step trace. A rule requiring one of those behaviors is an extra premise." (`FND/obl-a1-a2-derivation/Findings.md`). Repeating an observation kept "exactly the same possible answers while producing a distinct history" (Q125).
- Early: Oct 23, "we don't have a dynamics algorithm or anything" (Q120). Oct 29, "the theory stays silent on motion" (Q121).

**5. Same object, and `.obl`.** My reading: the two branches of the 00:40 question are the forced and free cases of one Force judgment applied to taking part (`ov-chain-004`). The twin rule is written in the D7 words alone (`change`, `other`). In `.obl`, the dictionary word `enact` evaluates signed words or a swap across shared boundary ports (`DICTIONARY.md`, word 18), and its unified-edition note: "That calculation supplies no authority to contact another owner or operate a device." (`FND/obl-unified/Read.md:783`).

**Drive, Dec 22–23.** These are the sharpest results on what happens next.
- **One continuing actuator needs 29 classes.** In the live seven-port controller, "29 classes suffice and are necessary for **one indefinitely continuing actuator**. 24 classes have a unique action, five have two: 32 policies. This is conditional compulsion when a record identifies two cases, not universal nature choosing minimum memory." (`DRIVE:GAMMA` §4).
- **A larger reversible record cannot choose.** "The branch-independent reversible supplement advances identically whichever allowed action is taken. Hence a larger record of that type cannot select between the alternatives" (`DRIVE:GAMMA` §5).
- **Selection follows a declared criterion.** With the extra obligation to keep source identification, one stationary policy remains; "That preservation obligation was extra, not D4 alone." And: "selection follows only after declaring the criterion." (`DRIVE:GAMMA` §5).
- **Uniqueness of the actor is a symmetry statement.** "actor uniqueness iff the only hidden translation d is zero." (`DRIVE:EXECUTION` §IV).
- **Complete present state does not fix the act.** A Lean file "proves even complete present state (machine, observation and all future response data) cannot determine which enabled action occurs if enabled directions differ." (`DRIVE:PREHISTORY` §4).
- **Every query can be enacted by some trace.** $Q_h(g_i)=B(x,i)=q(i)$ for all i, "$\forall q\,\exists h\,\forall i$". "This is a concrete query-enactment theorem, not a theorem that an autonomous execution selects h." (`DRIVE:PREHISTORY` §3).
- **Concurrent moves.** "only three of 924 interleavings of six alternating turns per side work" (`DRIVE:GAMMA` §6).
- **A takeover needs a past witness.** In the seven-participant relay, "H was the unique qualifying witness at E's earlier action", and three added vertices are necessary "for this fixed old graph, chosen prefix and immediate takeover predicate" (`DRIVE:WITNESS` §1).
- **A derived profile does not admit itself.** "This derived ninth profile is already algebraically present in the first eight-dimensional space." "A roster supplied by the compiler is not a derivation of enlistment." (`DRIVE:CROSSINGS` §5).
- **The crossing opens a later request but does not choose it.** "a crossing opens a later request that was not readable from immediate permissions. It does not choose the request or create a new independent variable." (`DRIVE:CROSSINGS` §1).

**Primary sources behind the Drive summary** (Dec 20 by folder; all in the collection).
- **29 classes** (`3-studies/otherness/gamma-necessity-01a2913b/Report.md`): "On the original degree rule, asking the current record to enact one continuing interaction forces a unique coarsest partition of 97 viable preparations into 29 classes." Example: "G is compulsory if this permissible identification is made." Limit: "There is no unconditional claim that nature minimizes memory."
- **A built-in phase, no clock.** On every legal edge the phase n advances by one: "n(t)=n(s)+1 mod 4 on every legal edge". "No global clock, Euclidean basis, angle or history register was added." (same file §3).
- **Reciprocal composition does not select** (`3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md`): "Every one of the 32 controllers composes with every one of the 1,680 reversible supplements." "Applying D4 to a query and demanding that the query be preserved wherever possible are logically different." With that added obligation the choice is "**I E H H I**, zero-based policy 23"; with the composed all-length obligation plus the permission record, "only the F policy simultaneously attains both minima".
- **Repeating the crossing** (`3-studies/exchange-and-witnesses/gamma-joint-01a2913b/Report.md`): "Repeating the actual ordered F19 crossing admits zero of the 119 viable first moves through the next crossing." On any finite graph with the same guard, "a receiver has **at most one** partner for which the ordered F19 crossing can repeat indefinitely." Choosing the least wiring extension gives "original controller **31**. This last result is a conditional selection theorem."
- **D4 cannot move an empty menu** (`3-studies/exchange-and-witnesses/gamma-growth-01a2913b/Report.md` §8): "D4 can require an occurrence under a named target and menu. It cannot make an empty menu advance."
- **D4 does not recover the sender** (`3-studies/otherness/gamma-reduction-01a2913b/Report.md`): "The sender selected by the linked contact rule **cannot** be recovered universally from D4."

**The quarter turn appears as a reply cycle** (`3-studies/memory-and-records/context-1220/Cycle.md`, Dec 19 to 20). On three sites with the existing crossing, consecutive agreement replies obey "(a,b) ↦ (b,¬a)", giving "(0,0) → (0,1) → (1,1) → (1,0) → (0,0)." This is the quarter turn of dimension 9, found before the overnight work. Limit: "We recovered the action of a composite. We did not recover permission to execute its factors separately." And: "knowing every future answer to one question can still leave an agent unable to act."

**Checked here** [Lean, mine: `checks/Cycle.lean`, exit 0]. On all 48 mixed-parity triples with middle pivot and B(a,b) = (2a − b, a) mod 4: the enabled edges are exactly those at the minority site, and every allowed contact gives c′ = 1 − c and m′ = m ⊕ c. My reading of "a pair agrees" is *some two of the three labels are equal*. Also checked: on wiring 0, 75 by F, 109 by I and 197 by E all reach 254, the collision behind "Unlabelled inversion is impossible."

**A copy forces wiring** (`3-studies/otherness/wiring-01a290db/Report.md`). "Formation alone allows every connected graph on three named sites. Recurrent use with two copies continuously present forces two specific contacts." The proof is a counting rule: "A deterministic map is injective on its periodic states."

**Checked here, Dec 23** [Lean, mine: `checks/Gamma.lean`, `checks/Wiring.lean`, Lean 4.15.0 core, exit 0, logs beside them]. From the raw wiring tables in `gamma-necessity-01a2913b/Report.md`, for both wirings: 97 viable preparations, 119 continuing edges, pair counts 9,409 → 2,815 → 981 → 777 → 765 → 761 → 761, exactly 29 classes, 24 with one common send and five with two, so 32 policies. The phase law n(t) = n(s) + 1 mod 4 holds on all 256 legal sends in each wiring. Also proved: of the 16 XOR-and-substitution terms, exactly two keep a repeated question and are invertible, and only F(x,y) = x ⊕ s(x ⊕ y) is active; in the chart this F is 2x − y mod 4 on all 16 pairs; and SD = NDS, SDSD = N on two replies.

**6. Open.** A2: whether the expression's own construction forces which step occurs. A1 as a law, not a form. Where the twin study's pulse comes from. O22.1.

---

## 12. Physics readings

**1. Formal content, by topic.** Each is a reading under stated premises.

- **Quantum.** The F8 table is the Pauli commutation table (dimension 2) [finite, here]. The turn is Clifford conjugation [finite, here]. A ray is the memory class under all projective tests (dimension 6). Fixed-detector minima: to identify a charge, m−1 actors; to recover every response coordinate, m+1 (`Obelisk-Foundations.pdf`, pages 13 to 14) [written]. Quantum memory: `D_T = 2^{b−r}`, where r is half the symplectic rank of the readable distinctions (`4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md`, section 8) [written; finite check of 1,072 cases per source].
- **Fields.** v6: two fields as sign strata of one remainder (dimension 7). Tunnelling: "the forbidden region is the exterior stratum" (C74).
- **Gravity.** v6, T3: Jacobson's equilibrium is matched "term for term" under a cited Bisognano–Wichmann state; "Still open: the step from the balance on every cut to" the Einstein equation G_ab = 8πG T_ab, "(Jacobson's, cited)" (`V6/THEORY.md`, T3) [CITED]. Five observer velocities recover 19 of 20 curvature components (`r3-asks-025`, Dec 12). "Gravitational backreaction does not follow from the proposed exchange axiom." (`r3-physics-032`).
- **Light cone.** "C14. An interior generator gives a light cone." (`r3-physics-010`) [Lean, source; JOIN]. Not derived from recoverable distinctions (`r3-physics-009`).
- **Indivisible processes.** "Signs, not fusion, make indivisibility." (C52, `V6/THEORY.md`) [Lean, source; NEW]. "No one stochastic map on those columns can give both returns." (`r3-physics-036`). "No framework built from non-negative or order data yields indivisible memory, a time orientation or the `Q₈` class." (`V6/OPEN.md:4051`).
- **Non-invertible symmetry.** The fold is the condensation defect, `C = 1 + η`, `C² = 2C` (C45). "The broad claim that non-invertible symmetry itself forces persistent memory is false at the channel level." (`r3-physics-039`).
- **Causal order.** "The graph returns. The occurrences remain causally ordered." (`r3-physics-003`). "A strict causal order on individual matchings invariant under all relabelings must be empty." (`r3-physics-006`, Dec 11).

**2. Built from, and supplied.** Each reading adds: a sign or phase, a scale, an instrument, a law or a cited physical postulate. "The record proves such things once the law, the probe and the weights are given." (WRITE-UP, my reading shared with `r3-physics`).

**3. Status.** As listed per item. The sources deny having derived a causal cone, curvature, a time unit or a universal decay law (`gap-results-042`, `-045`).

**4. Newest form.** Dec 21, UI 7:43 AM: "a universal decay law cannot follow from F18 alone." (`ov-beal-004`). Dec 21: "The overarching objective is to discover how much mathematics and physics the existing definitions force before we supply any of the familiar structures ourselves." (`ov-beal-009`).

**5. Same object, and `.obl`.** My reading: each physics thread has one shape. Keep a record, ask a question, and a hidden sign, phase or history makes two cases collide; a new contact repairs it. That is the test (dimension 4). In `.obl`, `word` carries the sign, and `enact` evaluates signed words across ports.

**Drive, Dec 23 evening.**
- **A quantum-versus-Pauli dimension gap.** Eight signed commuting-row constraints on 25 involutions give "d_unitary=64, d_central=d_Pauli=128" (`DRIVE:ROUTING` §4; source `3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/finite-gap/Proof.md`).
- **A Bell-sector cycle from one current rule.** "Reversibility forces g depend only on u; two constant rules give Klein four, two conditional rules cyclic four." "This is a measurable sector cycle, not a global complex scalar or a promise of whole-system recurrence." (`DRIVE:OVERLAP` §6).
- **The cone, again.** "Invariant quadratic form unique up to scale does not imply unique invariant norm." The binary stage menu "does NOT generate every rational projective transformation"; "2I+X has determinant 3." (`DRIVE:OVERLAP` §5).

**Drive, Dec 23 21:15.** The public-record ceiling: with stabilizer memory and exact public reporting, the visibility multiplier lies between 4ε² + 2ε(1 − 2ε)^(n−1)/(n − 1) and 4ε² + 2ε(1 − ε)^(n−1)/(n − 1). It tends to 4ε², against 4ε(1 − ε) for unrestricted memory. "This is not a general bound on any quantum memory architecture." (`DRIVE:PUBLIC` §1).

**6. Open.** Every derivation of a physical law, unit or event from bare comparison.

---

## 13. The language as the framework

**1. Formal content.**

- **D7, the trusted grammar.** `q ::= input | other(q, q) | change(q, q)` "// paid extension", and one external judgment `recover(record, query)`. "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." (`SPEC/D7/text.md`).
- **The 32 words** of the built dictionary, Lean `dict_exact_32_unique_tokens` (`ForceDictionary.lean:769`) [Lean, source]. The full list with definitions is in WRITE-UP, "Reference: the 32 words".
- **finite-1**, a proposed trusted slice: "One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force." (WRITE-UP, quoting `obl-complete-edition/Blueprint.md:308`). Plain words: D7 with the test brought inside as `covers` and `force`.
- **Count.** The working tree holds 6,454 `.obl` files, 3,271 distinct by content (counted here by SHA-256; the brief's 3,282 may include files inside zips, which I did not count).

**2. Built from, and supplied.** D7 from D1 to D6. The 32 words were built by Antigravity and Codex beside D7 (`mp-editions-002`).

**3. Status.** D7: a 24-line Lean definition (Q76), no parser. The Rust `obelisk-lang` runs finite tables. finite-1: "a stage still to be built" (`r3-architecture-017`).

**4. Newest form, and what changed.**

- Dec 21, UI 12:19 to 12:35 AM: the midnight compiler accepts "finite named cases, binary and multivalued reading columns, other, change, covers, force, prove and refute" (`ov-fork-011`); the same eight as finite-1.
- Dec 21, UI 1:18 AM: "There is no need to introduce a 33rd word for permission." (`ov-fork-008`); "contact" retired as an undefined starting term (`ov-fork-024`).
- Dec 20, 23:17 UTC: "And calling the 32 words “the entire language” was itself imprecise." (`ov-chain-003`).
- Billy on `model`: "Get 'model' the fuck out of here. Stop all that. An expression is an ai session, that's it. Interchangeable with 'agent'" (`mp-after-016`). The 31-word design was never built (Q20).
- Dec 20, 13:33 UTC: "The language is the logic is the math is the meaning is the memory" (Q30). Early, September: "language is a convention to communicate meaning, it isn't the meaning itself." (Q63).

**5. Same object.** The eight finite-1 words are the whole object in small: `case` and `read` are the cases and record; `other` and `change` the algebra; `covers` and `force` the test and the logic; `prove` and `refute` the two verdicts. Memory is a `.obl` file (dimension 6).

**Drive, Dec 22–23.**
- A receiver replay checked recovered `.obl` programs with an independent parser: "Across 175 recovered .obl paths it verified 525 force judgments", matching "the original reported **33,492 output bit comparisons**, in 168 force judgments." No native interpreter was run there either (`DRIVE:WITNESS` §4).
- Compiler defect, preserved: a historical certificate "widened budget zero to budget one"; "The emitted certificate is evidence of a failure, not a proof of the false statement." (`DRIVE:WITNESS` §2).

**Drive, Dec 23 evening.** Compiler cautions preserved in the sources: "The earlier evaluator passed a zero-budget request whose generated certificate wrongly attempted a one-gate impossibility. Lean rejected it" (`DRIVE:OVERLAP` §7).

**6. Open.** A parser for D7. One frozen dictionary text (three wordings exist, `r3-words`). Whether `model` stays. Defects marked as release blockers: `covers` returns different least collisions in two engines; `compose` and `reuse` disagree on one direction (`r3-words`).

---

## 14. The method

**1. Formal content.**

- **The test, as six steps** (Dec 18, 19:23 UTC): "1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition." (Q35).
- **The four questions** (v7 `CANON.md`, Dec 17 or later): "What is forced? Give the theorem and the smallest premises used. Remove each disputed assumption in turn and record whether the conclusion survives." "What is supplied? Name each choice." "What is the minimum repair?" "What is the next irreducible reduction?" (`FND/sources/obelisk-v7/CANON.md`; Q4 to Q7).
- **The procedure.** Dec 13, 19:10 UTC: "ALGORITHM IS THAT PROCEDURE" (Q130), the procedure "that reads both outcomes" (Q129), meant "in its entirety" (Q127, Q128).
- **Billy's orders.** Dec 20: "FORCIBLY USE OBELISK ALGORITHM TO PROVE REDUCE OR UNIFY" (Q133). Dec 21, 00:27 UTC: "Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling." (Q8). "NO NEW NATIVE RULES." (`gap-billy-016`).
- **The discipline** (Dec 21, UI 7:43 AM): every result records "existing definition, constituent expressions, dependency edges, supplied assumptions, retained record, query, force judgment, counterexample, minimum repair, verification." (`ov-beal-008`).

**2. Built from.** It is the test (dimension 4) turned on claims, with the formulation (dimension 5) recording what was supplied.

**3. Status.** A way of working, not a program. Core runs the test as one operation, `finite` (Q69).

**4. Newest form.** Dec 21, UI 7:43 AM, the governing test (dimension 4). Earliest: Sept 22, "algorithmically loop through that process" (Q54, early).

**5. Same object, and `.obl`.** The method is Force applied to the work itself. In `.obl`, `prove` and `refute` are the two outcomes: "A successful refutation is a positive research result." (`FND/obl-unified/Read.md:881`).

**6. Open.** Whether "minimum repair" means the coarsest record (register) or the least supplement (F24, withdrawn).

---

## 15. Symmetry: what a symmetry fixes, no record can tell apart (missed by the starting list)

**1. Formal content.**

- "A reusable record Q fails to determine the orientation χ precisely when some nonzero simultaneous frame turn fixes Q everywhere." (Q164). Replay: "The 184 unresolved menus coincide exactly with the menus fixed by some nonzero frame turn: 180 fixed by exactly one, 4 fixed by all three." (Q165, Dec 23 Drive).
- "A new label computed solely from r can never distinguish an already-collided pair." (Q166).
- The stabilizer criterion of dimension 11. The Echo Theorem: "If exactly one opening direction has two fixed endpoints, the next graph either has no such direction or has only the very same send, which restores the original graph." (`FND/participation-trace/selector/README.md`) [Lean, source].

**Drive, Dec 22–23.** "when an ambiguity subspace H of dimension k is in the radical of the internal alternating pairing U, every generated comparison probe using only U is blind to H." Separating it needs "at least k independent comparison directions." (`DRIVE:PROOFBANK` §2).

**2 to 6.** Built from the test plus a symmetry group; supplied: the group and the menu. Status [finite; written]. Newest Dec 23. Same object: symmetry is why A2 is open and why a repair must be a new read. Open: a general theorem joining the frame-turn result to selection. In `.obl`: no word names a symmetry; `refute` with a collision is how a fixed pair shows up.

## 16. Identity and sovereignty (missed)

**1. Formal content.**

- "**The expression is already the agent. The launch is already the instantiation. Sovereignty belongs to the expression itself.**" (`r3-architecture-001`, Dec 20, 23:42 UTC). "An expression's sovereignty over itself does not give it sovereignty over another expression." (`r3-architecture-004`).
- "**preserving comparison is insufficient to guarantee preservation of identity.**" Six readings, three comparison classes (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:445-457`).
- "No expression using only these local operations can universally certify individual addressability across arbitrary unknown connected organizations." (connected double cover; `OV3.26:13-sprint30i/T02-language-memory-reconstruction.md:82`).
- "Two meet. Two can change. Two remain two." (`VERBATIM-LOAD-BEARING-EXCERPTS.md:114`).

**Drive, Dec 23 21:15.** The invariant crosscheck gives an exact identity criterion. Let K(x, y) hold when the complete comparison rows of x and y differ and B(x, y) = 0. Then "A B-row decoder from a K-row exists iff each positive pair has a distinguishing probe outside the two endpoint profiles, equivalently K(K(B))=B." Under positive-pair closure, "failure occurs iff an isolated triangle of profiles exists." "Here profiles are not physical individuals; repeated rows do not identify positions." (`DRIVE:PUBLIC` §4; source `invariant-crosscheck/`). This sharpens step 31: when a name can be recovered from comparisons is itself a recovery test, applied to the rows.

**2 to 6.** Supplied: the launch. Status: settled by ruling, plus finite counterexamples. Newest Dec 21. Same object: an expression is a query (meaning) and a sovereign continuing unit (memory); "Keep those uses typed." (`FND/obl-unified/Read.md:455`). Open: whether the two uses are one.

## 17. Communication and direction between expressions (missed)

**1. Formal content.**

- Direction of new information: with K(A) the questions A forces, A can give B new answers on exactly `K(A) \ K(B)` (`VERBATIM-LOAD-BEARING-EXCERPTS.md:138-151`). Census: of 6,561 ordered pairs, 2,384 allow productive interaction both ways (`FND/conversation/main.md`, Dec 20).
- Minimum one-way message: inputs may share a message exactly when their relative rows `D_l(r) = F(l,r) ⊕ F(l,r₀)` coincide; "every rectangular loop formed between them must have zero parity" (`OV:02-current/Midnight-foundation-excerpts-sprint30.md:491-495`) [Lean, source: `Message.lean`].
- Local viability: `R_ij ← R_ij ∩ (R_ik ∘ R_kj)` converges to the global pairwise answers "within this fragment" (same file, line 467).
- Games: "CHSH is the negative square" (C59); Kelly value of a shared port (C54) (`V6/THEORY.md`).

**2 to 6.** Built from Force plus a transfer rule. Status [Lean, source; finite]. Same object: communication is Force across a port. Open: beyond binary and pairwise.

## 18. Conservation, continuation and disclosure (missed)

**1. Formal content.**

- "**The pair (T,P′) has exactly the distinctions of P.**" For reversible questioning, transcript plus next state equals the starting state (`FND/obl-settlement-20261220/contacts/Theorem.md`, "A conservation law"; `FND/obl-final-20261220/Conservation.lean`, "No axioms reported").
- Disclosure: `Δq ⊆ ΔV ⊆ ΔP` and `ΔH ⊆ Δ(V,S)`; "A public view exists exactly if P preserves q." (`FND/obl-unified/Read.md:310-314`).
- Continuation: "If each transfer preserves every promised observation and maps each allowed successor to another related state, induction preserves the promise through any finite chain." (`FND/obl-unified/Read.md:530`).

**Drive, Dec 22–23.** Dec 20 release contract: "require W→L, (R,L)→Q, (R,Q)→L. If R can be lost, substitute constant R, giving L↔Q". Minimum storage rose "from 87 to 102 bits" under that rule (`DRIVE:PREHISTORY` §8).

**2 to 6.** Built from the test with two records. Status [Lean, source for conservation]. Newest Dec 20. Same object: the test run twice, for the receiver and for the custodian. Open: costs of acquisition.

## 19. Gauge, holonomy and cohomology (missed)

**1. Formal content.**

- Binary Wilson loop: `a'(x,y) = a(x,y) ⊕ g(x) ⊕ g(y)`, `W(γ) = (−1)^{⊕ a(e)}`; "discrete gauge structure follows interchangeability/transport, equation of motion still assumes specified minimum-exchange mechanism." (`T02-language-memory-reconstruction.md:66-71`).
- Holonomy H² = −I on triangles (C67). An anomaly no abelian subgroup sees, on Q₈ and on Q₈ × ℤ/2 (C63, C76, `V6/THEORY.md`) [Lean, source].

**Drive, Dec 23 21:15.** A signed word count decides a norm criterion. The marked anticommutation graph records which requested involutions anticommute, and an exact signed tally of words gives a finite test. "It characterizes asymptotic G→0 across graph sequences, not an efficient algorithm or an individual state's norm." (`DRIVE:PUBLIC` §2). The sign is again the cocycle of step 39.

**2 to 6.** Supplied: a transport choice; cited theorems for the sandwich. Same object: the sign of dimension 2 is the 2-cocycle of the sandwich, "Their sign is a nontrivial 2-cocycle" (`V6/THEORY.md`, section 1). Open: the fusion 2-category.

## 20. Generation versus execution (missed)

**1. Formal content.** "the cheapest way to generate something can be far from the cheapest way to run it reversibly" (`gap-portfolio-005`). The reversible memory rate: `lim (log₂ D_T)/T = log₂ max ρ(R)` (spectral radius); the Fibonacci example gives `log₂((1+√5)/2) ≈ 0.694` bits per update while "The system continues to have only 32 observable classes." (`4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md`, sections 5 to 6) [written; "proposed theorem"].

**2 to 6.** Supplied: reversibility, the command ensemble. Status: written, not reviewed ("Written arguments, not reviewed", WRITE-UP). Same object: memory (dimension 6) under a reversible law. Open: the general stateful theorem.

**Drive, Dec 22–23.** "At the cited three-bit weak signal 0.0001, Wyner cost ~0.000291 bits; running that optimizer with arbitrary selectable labels costs ~1.859151 bits/update, while a different generator gives a feasible execution upper bound 0.004664." (`DRIVE:EXECUTION` §VI).

## 21. Probability and weights (missed as a separate dimension)

"**Weights are part of the premise.**" (Q113). "Probability | Require specified weighting mechanism" (`T02-language-memory-reconstruction.md:126`). "Change the weighting and the effect vanishes" (`pt-supplied-007`). Same object: weights turn a Force answer into an entropy value (dimension 10). Open: whether combinatorics of interaction fixes multiplicities ("how feasible multiplicities emerge from the combinatorics of interactions themselves", `VERBATIM-LOAD-BEARING-EXCERPTS.md:483`).

## 22. Time and order (missed as a separate dimension)

"REMEMBER OBELISK IS PURE MARKOVIAN NO GLOBAL CLOCK" (`r3-asks-012`, Dec 20). "event index identifies occurrence not global clock" (`T02-language-memory-reconstruction.md:213`). "Static evaluation supplies no clock." (`FND/obl-unified/Read.md:1172`). The sign of two signed words records which came first; it does not choose (dimension 2). Billy on this organizing effort only: "we'll have very different treatment on how we even think about a clock" (`CLAUDE.md`). Open: what fires.

---

**Drive, Dec 23 evening.** Order is a priced resource, not time: an exact decreasing potential bounds the cost of a legal continuation with "No elapsed time assumption" (`DRIVE:FIVE` §3); the overlap chain price is "an additive *cut* resource, not dynamical time, rank, thermodynamic entropy, or a general algorithm for physical permission" (`DRIVE:OVERLAP` §2).

## Following the math: the chain, step by step (Dec 24)

Billy asked me to follow the math and logic. This section does not survey the archive. It runs the derivation from the smallest otherness to what happens next. Each step says what is forced, what is supplied, and how I checked it. Every check is mine, in Lean 4.15.0 core, exit 0, with logs beside the files: `checks/Chain.lean`, `checks/Cone.lean`, `checks/Gamma.lean`, `checks/Wiring.lean`, `checks/Cycle.lean`, `checks/Core.lean`.

1. **One other pair gives the four distinctions.** Two points, other to each other. Their profile space is GF(2)² with B((a,b),(c,d)) = ad ⊕ bc. B is alternating, symmetric and nondegenerate. Name the four profiles by the FourStates rails: is = 10, isnot = 01, both = 11, neither = 00. Then is, isnot and both are pairwise other, and neither is silent to all. The swap of the two points preserves B, exchanges is and isnot, and fixes both and neither. *Forced* once the pair is given. *Supplied:* the pair. [Chain.lean, step 1]
2. **The constants.** Self-comparison gives 0 for free: r ⊕ r = neither. The constant 1 is a separating question compared with its own swap: is ⊕ s(is) = both. In general the all-ones row is in the XOR span of K_n's rows exactly when n is even (checked n = 2 to 8). The basic pair is K_2, so there 1 is derived. *Supplied* only when the comparison graph fails that parity. [Chain.lean, step 2]
3. **The crossing is AND, and the turn obeys the crossing law.** B is built from AND, and AND comes back from B: AND(u,v) = B((u,0),(0,v)). The turn T_a(x) = x ⊕ B(a,x)·a satisfies T_a T_x = T_{T_a x} T_a on every input. [Chain.lean, step 3; Core.lean]
4. **The turn's form is forced; its firing is not.** Under "no new witness" and "positive comparisons survive", each controller admits exactly two maps, the identity and the turn. Checked by exhaustive search in dimension 2 (3 controllers) and dimension 4 (15 controllers): 2 maps each. Both always pass and are distinct, so they are exactly those two. *Supplied:* the bit e(q), whether the turn fires. [Chain.lean, step 6]
5. **The only active, undoable rule is 2x − y.** Of the 16 XOR-and-swap terms, exactly two keep a repeated question and are invertible, and only F(x,y) = x ⊕ s(x ⊕ y) acts. In the chart it is 2x − y mod 4 on all 16 pairs. [Gamma.lean]
6. **Charge is otherness on the rails.** In chart labels, fusion a ⊕ b ⊕ 1 is exactly XOR of rails, with unit neither. [Chain.lean, step 4]
7. **The four Force answers are the four subsets of {0,1}, in two readings.** Force over a set of worlds returns the rail (can answer 1?, can answer 0?). Read as status sets, the FourStates rails give is = forced true, isnot = forced false, both = free, neither = no world; pooling worlds is OR of rails, and fusion is XOR of the same rails. F16 reads a label instead as a row, the question's values on two points; its status is then the image of the row, so is and isn't both go to free, both to forced true and neither to forced false. I proved both tables. They are different maps from the same GF(2)², and the passage from row to status is the image map, two-to-one. F16 is right that rows and statuses must not be identified. [Chain.lean, steps 5 and 5b]
8. **The sign comes from two replies.** Swap S, compare D and reverse N satisfy SD = NDS and SDSD = N. On net counts X² = Z² = I and XZ = −ZX. [Gamma.lean; Cone.lean]
9. **The cone is the shape of pooled counts.** With A = Σa², B = Σab, D = Σb², t = A + D, x = 2B, z = A − D: t² − x² − z² = 4(AD − B²), and AD − B² equals the Lagrange sum Σ_{i<j}(a_i b_j − a_j b_i)², so it is never negative. The boundary is reached exactly when all replies lie on one line. The zero record is the apex. Checked on 18,076 pooled lists. *Supplied:* the real completion. [Cone.lean]
10. **Memory is the test.** A question can be recovered from a record exactly when it is constant on the record's fibres. [Core.lean, `recover_iff`] *With hidden memory, the test becomes a cover* (added Dec 26). The cover law of dimension 6 has two cases. Memory that the present world fixes is a partition of the worlds, and the least one is this test. Memory that may be hidden is a cover: sets of worlds that share an allowed answer, and that every move carries into each other. The sets may overlap. My reading: this is the question whether a quantum state is real or is knowledge. If each hidden state sits under one word-state, the state is real, and it can be recovered from the hidden state. If the sets overlap, the state is knowledge. The PBR theorem says that independent cells break every overlap (`related/PUSEY.md` §2.4). For one cell I checked every set of word-states: only the 6 single-state sets survive two independent copies. [`checks/SignBitScan.py`; the cover law itself is `3-studies/whole-picture-and-reviews/concord-29159/Cover.lean`, not rebuilt here]
11. **What happens next needs a supplied criterion.** On the seven-port receiver, one continuing actuator needs exactly 29 classes, in both wirings, and a mod-4 phase advances by one on every legal move. A larger reversible record cannot choose between actions. Three declared criteria pick three different policies (C17). *Supplied:* the wiring, the criterion, and whether anything fires. [Wiring.lean; Cycle.lean]

**Continuing into orthogonality, entropy and geometry** [Lean, mine: `checks/Geometry.lean`, exit 0].

12. **Otherness is orthogonality, and gives the half law.** Take the 9 symmetric two-qubit signed words with square I. For every pair: they are other (anticommute) exactly when the compression of one onto an eigenspace of the other is zero, E b E = 0 with E = (I + a)/2. The same pairs are exactly those where PQP = P/2 for P = (I + a)/2, Q = (I + b)/2: the half law of `gamma-half-01a2913b`. Every other pair commutes, and fails both.
13. **Orthogonality is maximal entropy.** For an answer with probability p, put m = 1 − 2p and δ = 4p(1 − p). Then δ = 1 − m², δ = 0 exactly when the answer is forced, and δ = 1 exactly when p = 1/2, that is, m = 0: the compared signs are uncorrelated. By step 12, an answer read on an eigenstate of an other word has m = 0, so δ = 1: a fair coin, one full bit. Checked exactly for every p = k/N, N up to 63.
14. **Entropy is recovery.** On a fair pair with Q(x) ≠ Q(y), the conditional entropy of Q given R is 1 bit if R(x) = R(y) and 0 otherwise. So its maximum over pairs is 0 exactly when Q is recoverable from R. Checked for every Q and R on four points. This is "orthogonality is entropy" made exact, and it is the recovery test of step 10.
15. **The cone chart is total variance.** For a signed bit with record R: d = E[X], V = Var(E[X|R]), U = E[Var(X|R)]. Then 1 = d² + V + U, and with r² = d² + U, 0 ≤ d² ≤ r² ≤ 1. The bit is on the cone (U = 0) exactly when every attained record value forces it. Checked exactly on all 4,096 weightings with three record values. So the cone is Force (step 7) and recovery (step 10) drawn as geometry. A fair bit sits at the centre (r = 0) when the record recovers it, and on the perimeter (r = 1) when the record is blind to it: "The same maximally entropic distinction occupies the perimeter or the center according to what is recoverable through the record."
16. **The metric is Fisher information, which is 1/δ.** The first coefficient of the unfurled chart, 1/(1 − m²), equals the binary Fisher information Σ(∂_m P)²/P. Checked exactly for every m = k/N, N up to 39. So the geometry's metric is the reciprocal of the entropy quantity of step 13: distances are long where answers are nearly forced, short where they are fair.
17. **Temperature is Hilbert distance.** Gibbs weights e^{±β/2} give m = tanh(β/2), so β = log((1 + m)/(1 − m)), the Hilbert distance from the centre to m. Checked in floating point for β from −3 to 2.9.
18. **Equal entropy can hide opposite energy.** p and 1 − p have the same δ and opposite m. Checked exactly. So entropy alone does not fix energy, as `r3-physics-015` says.

**What steps 12 to 18 add to the logic.** Otherness, orthogonality, maximal entropy, failed recovery and the cone's perimeter are one condition seen five ways: two answers that the record cannot tell apart. Force (δ = 0), recovery (max entropy 0), the cone (U = 0) and the Fisher metric's blow-up are one condition seen four ways: the answer is fixed. The probability p, and so every entropy value, is supplied: "**Weights are part of the premise.**" Force, recovery and the cone's position do not need it.

**Reducing symmetry, composition and cost to the one test** [Lean, mine: `checks/Reduce.lean`, exit 0]. Billy asked me to force these three through the Obelisk algorithm itself: state the question, apply the recovery test, and compute the quotient that the test forces. Each one reduces to the test of step 10.

19. **Symmetry is recovery.** On a finite set, Q is recoverable from R exactly when Q is unchanged by every permutation that leaves R unchanged. The reason: R's fibres are exactly the orbits of the group of R-preserving permutations. Checked for every Q (2 values) and R (3 values) on 4 and on 5 points, against all 24 and all 120 permutations. A smaller group gives only one direction: recoverable implies invariant, but the trivial group leaves every Q invariant while many Q are not recoverable. So the frame-turn criterion of dimension 15 (Q164: "A reusable record Q fails to determine the orientation χ precisely when some nonzero simultaneous frame turn fixes Q everywhere.") is the special case where the frame turns move points around each fibre of the record. *Generalization:* *a symmetry the record cannot see* and *a distinction the record cannot recover* are one statement.
20. **Composition is recovery of the future.** The crossing B(a,b) = (2a − b, a) mod 4 acts on the left pair and the right pair of a triple, and the sensor is x = y. The least memory for every composed continuation is the coarsest partition that refines the sensor and is respected by every crossing: two triples share a state exactly when every continuation gives the same reply. That is the recovery test with the whole future row as the question. My computation from the bare rule gives the source's numbers exactly: 6 states on the 48 mixed triples, 5 with one crossing alone, 10 on all 64 triples; and of the 64 binary sensors on the six states, 56 keep all six, 6 give three and 2 are constant (`3-studies/otherness/gamma-logic-01a2913b/Report.md` §4). *Generalization:* the merge law, the Myhill–Nerode states of F21 and F22, and the boundary law ("max over attained r of the number of distinct T rows at r") are this one computation. *The hidden version* (added Dec 26). For two cells of signed words the futures split into 60 pure word-states, and the count is the same without the sign. The least cover is not the same. Without the sign, one hidden point sits under 15 of the 60, and 16 points are enough. With the sign, one hidden state sits under at most 5, so at least 12 are needed. The bound uses only which answers are possible, so exact weights may need more. The true least number is open, between 12 and 60. For n cells the hidden memory needs at most 2n bits without the sign, and at least about n²/2 with it (cited: Karanjai, Wallman and Bartlett, arXiv:1802.07744). So the least memory is the number of futures when the record fixes the memory. If the memory may be hidden, the sign bit decides how close to that count it must stay. [`checks/SignBitScan.py`]
21. **Cost is the number of fired crossings.** With otherness (XOR) and constants free, the only charged operation is AND, which is the crossing (step 3). For two inputs, 8 functions cost nothing and 8 cost one AND: D5. For three inputs, 16 cost nothing, 112 cost one and 128 cost two, and no function needs three. Cost k means: k products must be added to the record before the question becomes derivable by XOR alone. That is F17 (determination equals derivation) with a price on each added record. *Generalization:* every cost result in dimension 9 (one AND, disjoint cubics, HC4 and HC5, the reciprocal-passage circuit) counts fired crossings under a stated access model.

**What steps 19 to 21 add.** Symmetry, composition and cost are not three more dimensions beside recovery. Symmetry is recovery seen from the group, composition is recovery of the future row, and cost is the number of crossings needed before recovery by XOR succeeds. With steps 12 to 18, every dimension of the framework that I have put through the test (algebra, logic, memory, geometry, entropy, orthogonality, symmetry, composition, cost) is the one comparison B and its one test, read at a different level. Two things stay outside the test and are always supplied: whether a turn fires, and the weights. Steps 22 to 28 show that physics adds exactly four more supplied items and no new structure.

**Forcing the dynamics** [Lean, mine: `checks/Dynamics.lean`, exit 0].

22. **The dynamics is the group of turns, and the group is forced.** In one other pair the turns generate a group of order 6, and in two pairs a group of order 720: Sp(2,2) and Sp(4,2), every map that preserves comparison. Every turn preserves B. The orbits on profiles are exactly two: zero, and everything else. So the only quantity that every turn conserves is whether there is a distinction at all. This is step 19 applied to time: what all moves leave fixed is what no record built from moves can tell apart.
23. **Charge is conserved for exactly the charged actors.** A charge is a quadratic refinement q of B: q(x ⊕ y) = q(x) ⊕ q(y) ⊕ B(x,y). For all 16 charges on two pairs, the turn by a conserves q exactly when a = 0 or q(a) = 1. The conserving turns generate a group of order 120 with 3 orbits for the 10-charge form: the charge levels zero, uncharged and charged. For the 6-charge form they generate a group of order 36 with 4 orbits, not the full charge-preserving group of order 72. That is the known exception in characteristic 2, where reflections do not generate O⁺(4,2). So there the dynamics conserves charge and one more split among uncharged profiles. *Reduction:* charge conservation is not an added law. It is which actors may fire. *Added later on Dec 26:* it does not even depend on that. When a charged pair fires, the meaning it makes is charged, so from a charged start nothing else ever acts. [Lean, every size, no axioms: `every_made_meaning_is_charged`, `checks/WhatFiringMakes.lean`; `CHAIN.md` step 61]
24. **The group does not choose the word.** Turns by other actors never commute; turns by silent actors always do. So a history is a word in the group, and the order of other actors changes the outcome. Nothing in steps 1 to 23 picks the word. This is the firing gap of step 4, now seen as order. On the seven-port receiver it becomes exact (step 11): 29 classes are forced, and the remaining choices are supplied.

**Forcing the physics** [Lean, mine: `checks/Physics.lean`, exit 0, exact Gaussian integers].

25. **The turn is a quantum gate.** With U_a = I + i·H(a), conjugation U P U† sends the word of profile p to a multiple of the word of profile T_a(p), for every one of the 15 × 16 two-qubit pairs. So F18's profile turn is exactly the Clifford action.
26. **Otherness is anticommutation, and the trace rule gives one half.** H(a)H(b) = −H(b)H(a) exactly when B(a,b) = 1, for all pairs. For every other pair, tr(PQ) = tr(P)/2: a test read against another test is a fair coin (steps 12 and 13). The trace rule was listed as supplied. *Corrected later on Dec 26:* it is decision 3, no priority, applied to readings. A turn done twice sends w to −w, so a reading that no turn changes is 0 on w. [Lean, every size: `unchanged_reading_is_zero`, `checks/UnchangedReading.lean`; `CHAIN.md` step 64]
    - **26a. The sign is one global bit** (added Dec 26). Let w(x, y) say whether swapping the words x and y leaves a trace. Assume four things. It adds up over products, as any central sign does. A word leaves no trace against itself. A word silent to everything leaves no trace. Every turn keeps w the same. Then w is nothing everywhere, or w is B everywhere. [Lean, every size, `sign_is_one_bit`, `checks/SignBit.lean`; also by scan, where of 32,768 candidates on three cells exactly these two survive, `checks/SignBitScan.py`] Both cases exist. Spekkens' toy theory has the first and qubit words have the second, so B and the turns cannot decide it. One trace of order between any two words forces the sign law for all of them. *Reduction:* this is step 45 again. A choice that respects relabelling is one global bit, there for firing and here for order. Step 8 sets the bit when it compares a reply with its own input. `arbitrary_lifts_anticommute` sets it when it takes the four distinctions as linear directions. *Corrected later on Dec 26:* this assumes that every turn is admitted. For a smaller menu of actors, the bit is shared only along a chain of admitted actors, each other to the next. So there is one bit for each connected piece. [Lean, every size, `one_bit_per_piece`, `checks/TwiceTurn.lean`] On all 31,232 spanning two-cell menus the number of possible order-traces is exactly 2 to the number of pieces. [`checks/TwiceTurnScan.py`] Two cells could differ, one with a sign and one without, until an admitted turn crosses between them.
    - **26b. The menu rule** (added Dec 26). With the bit on, B alone says which menus of words are classical. Set aside the words that are silent to the whole menu. A fixed table of answers exists exactly when silence is transitive on the rest. This is Kirby and Love's criterion (arXiv:1904.02260 and 2002.05693). The smallest pattern with no table is four words: a is silent to b and to c, b and c are other, and a is other to some d. [Lean, every size, for no table: `menu_has_no_table`, `checks/SignBit.lean`, from the sign law alone; both directions on all 32,767 two-cell menus and 6,000 sampled three-cell menus: `checks/SignBitScan.py`] Of the 32,767 two-cell menus, 1,571 are classical, and the largest has 7 of the 15 words. The proof builds the Mermin–Peres square out of those four words.
    - **26c. A turn done twice leaves the order sign** (added Dec 26). Let a turn act on words so that it keeps products, leaves its own actor alone, sends a word x other to the actor t to t·x, and leaves the central square x·x alone. Let ω be the trace of order, x·t = ω(t·x). Then the turn done twice sends x to ω·x, and done four times it leaves nothing. [Lean, every size, no axioms: `twice_leaves_the_sign`, `four_times_nothing`, `checks/TwiceTurn.lean`] F18's law T_a² = I is about labels. So the bit of 26a is the question whether a turn done twice is the same as nothing.
        - *Whether it fired.* On labels the state cannot show that a turn fired, because the turn undoes itself. The First Mark study says that a reversible memory which ignores silent comparisons and obeys the exact crossing law cannot remember a return. With the bit on, words can: for a known actor, a known start and a shared sign reference, the present state tells firings apart mod 4, and labels tell them apart mod 2. They escape the First Mark theorem because the crossing law is no longer exact when turns are named by labels alone. If it were exact, the double turn would leave no sign. [Lean: `exact_names_leave_no_sign`; finite: for one cell none of the 8 orientations of the actors makes it exact, `checks/TwiceTurnScan.py`] The braid law stays exact, and so does the crossing law with signed names. I did not show that this is the only reversible way to remember a firing.
        - *The quarter turn.* Any reading that the sign flips obeys s(i+2) = not s(i) along one repeated turn, so it reads 0, 0, 1, 1. [Lean, every size, no axioms: `one_turn_reads_the_quarter_turn`] On labels this reading needs three independent, connected actors and a fourth participant (`checks/firing/Necessity.lean`). Both results stand: the first reads the sign, and the second reads labels.
    - **26d. Who acts on whom flips the sign** (added Dec 26). If a and x are other, the turn of x by a and the turn of a by x give the same label a ⊕ x. On signed words they give opposite words. [Lean, every size, no axioms: `roles_differ_by_the_sign`, `checks/TwiceTurn.lean`] By steps 51 and 52 every positive pair fires with no priority. Each pair then adds a word and its opposite, and the two cancel. In three rounds from two starts the labels grow from 2 items to 144 and from 5 to 4,613, and the net signed count is still only the start. [`checks/TwiceTurnScan.py`] In the bare frame the bit cannot show, because items are compared through labels and the signs cancel. It can show only in a formulation that supplies a direction. *Corrected later on Dec 26:* this step first said that a priority would also do, and that the question of the double turn is Billy's choice. A priority alone is not enough, and in the bare frame the answer is forced (step 26e).
    - **26e. In the bare frame, a turn done twice is the same as nothing; this is forced** (added Dec 26, after Billy asked to force it with the Obelisk algorithm). The full run is in `related/Forced-twice.md`. Every comparison after the trace a, a reads the same as after no turn. So by F21 and F22 the two traces are one state. [Lean, every size, `twice_is_the_same_state`, `checks/NoDirection.lean`] I removed each premise in turn. The answer rests on decision 2 (compare through profiles) and decision 4 (present state only). It does not need decision 1 or decision 3. It does not make the sign contradictory. It says that the bare record cannot read it.
        - *The least repair.* To make the two traces differ, one bit must be kept, and there are exactly two kinds. A bit that treats x and x + a alike either forgets the double turn or merges two states; the merging one is a mark, which says that the turn fired and stays 1. A bit that can be undone must treat x and x + a differently. So it picks a side, and no rule that looks the same after the turn by a can do that. [Lean, every size: `same_on_both_sides_forgets`, `no_side_means_a_mark`, `reversible_bit_picks_a_side`, `no_invariant_side`] This holds for one bit. A count mod 4 needs two bits and picks no side. [Lean: `count_mod_four_tells`]
        - *A sign is a direction.* Give each item one word. If order leaves a trace, then u before v and v before u need different signs. [Lean, every size, no axioms: `sign_is_a_direction`] The trace u, v, u swaps u and v, so no direction between them survives if both may act. [Lean, every size, no axioms: `own_turns_swap`, `both_act_no_direction`] Given B, the sign is free. On F5's frame one `change` builds it and none does not. Read both ways round and joined, it gives back B. [`.obl`: `checks/obl/07_direction.obl`]
        - *Only a cycle survives.* Let every word square to one, which the i of step 28 allows. If a leads to b, then b leads to a + b, and a + b leads to a. [Lean, every size, no axioms: `direction_is_a_cycle`] On two cells there are 60 other pairs and 2^60 ways to direct them. Only 2^10 survive, and each is a sign renaming of any other. [`checks/NoDirectionScan.py`]
        - *Link to step 47.* At each target x the direction holds for exactly one of the pair a, a + x. [Lean, never both, every size: `direction_picks_one_actor`; exactly one, two cells: `checks/NoDirectionScan.py`] So a formulation that supplies the sign also has step 47's bit. The reverse does not hold.
    - **26f. The order sign is the order of firing** (added Dec 26, after Billy asked to follow the math on step 47). The full run is in `related/Order-is-the-sign.md`. A trace of turns leaves a net move g.
        - *The exact condition.* The net move gives a direction at every crossing exactly when it leaves no item where it was. If no item stays, let M v be the item whose displacement is v, and let s(u, v) = B(u, M v). Then s(u, v) ⊕ s(v, u) = B(u, v), so the two halves differ at every crossing. If an item y stays, the turn by y respects g and swaps an other pair, so nothing read from g directs that pair. [Lean, every size, no axioms: `half_of_B`, `gives_step47_bit`, `half_respects_symmetry`, `fixed_item_loses_direction`, `checks/OrderIsTheSign.lean`; all 6 moves on one cell and all 720 on two: `checks/OrderScan.py`]
        - *What the half says.* Let each independent actor fire once. Then s(b, a) = 1 exactly when b is other to a and a fired earlier. Words multiplied with a running count of s obey the sign law. [Lean, every size: `reads_other_and_earlier`, `half_makes_signed_words`; all 20,160 ordered frames on two cells: `checks/OrderScan.py`] So the sign needs no new primitive once the order is kept. That physical words are these words remains a reading.
        - *How many turns.* One turn leaves its own actor in place, so it is never enough. An item silent to every actor that fired also stays. So it takes as many turns as there are independent items: two for one pair. [Lean, every size: `one_turn_fixes_its_actor`, `silent_to_all_stays`; that this many suffice: `checks/OrderScan.py`] On one pair the record is one bit, the least possible, and it settles all three crossings. [`checks/obl/09_order_is_direction.obl`, 48 judgments]
        - *What the record had.* For one pair, the Dec 21 conversation reads the order of two turns from the move they leave (`main.md:3411`), and `3-studies/exchange-and-witnesses/frame-query-01a290db/Result.md` gives the condition for one pair. New here: every size, the sign, step 47 and firing order as one item. The mathematics is close to the known Wall form (arXiv:1607.02590, read as a search summary only).
27. **The light cone.** det(tI + xX + yY + zZ) = t² − x² − y² − z², checked on all 2,401 integer points in [−3, 3]⁴. The pooled counts of step 9 give the real slice y = 0; the complex scalar adds y. A Hermitian 2 × 2 table is positive exactly on the future cone. Every unitary conjugation keeps the cone, so by step 19 the cone cannot tell one history from another: "The geometry will never "establish" any "dynamics"" (Q134) is step 19 applied to the cone. *Added later on Dec 26:* the complex scalar need not be put in. In a frame grown from one charge plane by one disclosure, keep any one made item J. Exactly three uncharged words stay silent to J, their product is J up to sign, and they give this same form. Without a kept item there are five. [`checks/GrowScan.py`, all 10 choices of J; `CHAIN.md` step 62]
28. **The one physical bit the math leaves free in one cell, unless no axis is preferred.** Corrected Dec 25 (see *The chain inside the existing Obelisk core*): with no preferred axis, the existing core's `noPreferred_forces_q8` forces the quaternion case. Take two other tests, Z and X. The real lifts generate 8 elements, of which 2 square to −I (the dihedral case). The lifts by i generate 8 elements, of which 6 square to −I (the quaternion case). The two have the same projective action and differ only in the central sign. The math does not choose between them, and comparing XY with YX against a shared sign reference decides it (`3-studies/otherness/gamma-logic-01a2913b/Report.md` §5).
    - **From two cells on, i is forced** (added Dec 26). Let the sign bit of step 26a be on, and let every turn act on the signed words and leave the centre alone. Then the centre holds an i with i² = −1. The reason is short. The turns carry any charged word to any other, so all charged squares agree up to a central square. Two different silent words x and y have (xy)² = x²y², so every charged square is itself a central square. Two other words p and q have (pq)² = −p²q², so −1 is a central square. With only ±1 in the centre this is impossible. [Lean, every size, no axioms: `i_is_forced`, `no_real_only`, `checks/SignBit.lean`] One cell escapes because it has no two different silent charged words.
    - **The one-cell condition does not carry over.** On two cells all 16 choices of which words square to −1 have no preferred axis, so that condition selects nothing. None of the 16 is kept by every turn. [`checks/SignBitScan.py`] The condition that works at every size is that every turn acts on the signed words. This gives an i. It does not give the full complex numbers or a continuous phase.
    - **When every turn acts** (added Dec 26). The condition above does not hold in the worlds the chain has reached, because firing makes only charged items and only they act. [Lean, every size: `every_made_word_squares_to_the_sign`, `made_by_firing_is_not_central`, `checks/WhatFiringMakes.lean`] It does hold among the items silent to a kept charged item J. There, exactly one of m and m ⊕ J is charged, and the i is J itself. [Lean, every size: `kept_item_pairs_charged_with_uncharged`, `kept_item_gives_square_one`, `checks/Disclosures.lean`; `CHAIN.md` steps 61 and 62]
    - **No sign reference on a pair that fires** (added Dec 26). If the turn by t carries x to t·x and keeps the square of x, then t squares to the sign. So both start words of a pair that fires square to −1, and so does their product: the quaternion case. In the dihedral case two of the three words could not act. [Lean, every size: `charged_word_squares_to_the_sign`, `checks/UnchangedReading.lean`; `CHAIN.md` step 64]

**What steps 22 to 28 add.** The dynamics is forced as a group and free as a word. Physics was said to enter through four supplied items, and nowhere else. *Corrected later on Dec 26:* none of the four is a separate item (`CHAIN.md` step 64). The four were: a complex scalar (which turns the cone's real slice into the light cone and allows continuous phases; the i that words of two cells or more need is not supplied, it follows from the sign bit once every turn acts, step 28; corrected later on Dec 26: a complex scalar is a kept item once one trace is disclosed, so it is not a separate item, `CHAIN.md` step 62), the trace rule (which turns the half law into probability one half), a generator with a time (which turns a word into an evolution), and a shared sign reference (which makes the central sign of one cell observable). The sign law itself needs one more supplied bit, whether order leaves a trace, which enters earlier, at step 8 (step 26a). Everything else in this physics is the one comparison B: anticommutation once that bit is on, the Clifford action, conservation of charge, the cone.

**Forcing the language** [Lean, mine: `checks/LangId.lean`, exit 0].

29. **What D7's grammar can say is forced.** D7 is `q ::= input | other(q, q) | change(q, q)`. With `other` alone, n inputs give the 2^n linear functions. With `other` and `change` they give exactly the functions that are 0 on the all-zero case: 8 of 16 for n = 2, and 128 of 256 for n = 3. That is self-silence, other(q, q) = 0, at the level of the language. Add the constant of step 2 and every function is expressible: 16 and 256. So the trusted grammar is complete exactly up to the constant, and the constant is C1 again.
30. **Meaning is derivation.** On a finite case bank, `covers(R, q)` (q is a function of the record R) holds exactly when q is derivable from R's columns and the constant by `other` and `change`. Checked for every two-column record and every question on 4 cases, and every one-column record on 8 cases. Without the constant it fails exactly when q is 1 on a case where every column of R is 0. This is F17 (determination equals derivation) in full on finite banks, and with step 21 it prices the derivation: the number of `change` words is the cost.

**What steps 29 and 30 settle.** C14 asks whether language is a convention for meaning or the meaning itself. Both are right, at two levels. Which term names a function is convention: many terms give one function. Which functions can be named is forced: exactly the determined ones, the meanings. So in finite-1, "The language is the logic is the math is the meaning is the memory" (Q30) is exact: memory is R, meaning is `covers`, the language is `other` and `change`, the logic is `force`, the math is the span. C8 (31 or 32 words) is convention in the same sense. The forced core is `other`, `change`, the constant and the test.

**Forcing identity** [Lean, mine: `checks/LangId.lean`, exit 0].

31. **Identity is recovery of the name.** A port is known to others only through its row of D. Two ports have equal rows exactly when they are silent to each other and swapping them is a symmetry of D. Checked on every comparison graph with 4 and 5 nodes. So a name can be recovered from comparisons exactly when no such swap exists. This is step 19 applied to names, and it is why "preserving comparison is insufficient to guarantee preservation of identity."
32. **Two remain two.** A turn keeps the actor's comparison with its partner, fixes the actor, and never sends a distinct partner to zero or onto the actor. Checked on all two-pair profiles. "Two meet. Two can change. Two remain two."
33. **Sovereignty is one bit.** An expression's own turns reach at most one other value of a partner, x ⊕ B(a, x)·a, and fix the expression itself. All actors together reach every nonzero profile from every nonzero profile. So one expression's reach over another is exactly whether it fires; moving another anywhere else needs other actors. That is "An expression's sovereignty over itself does not give it sovereignty over another expression.", made exact.
34. **Addressability cannot be certified locally.** Colour refinement, the most any local reading can learn, gives every node the same colour on the 6-cycle and on two disjoint triangles. No local procedure can tell a node which of the two organizations it is in. This matches "No expression using only these local operations can universally certify individual addressability across arbitrary unknown connected organizations."

**What steps 29 to 34 add.** The language is the test written out: what it can say is what can be recovered, and what it costs is the number of crossings. Identity is the test applied to names: a name survives exactly when no symmetry swaps it, an expression controls itself fully and another by one bit, and no local reading can certify the whole. Neither adds new structure.

**Forcing communication, conservation and gauge** [Lean, mine: `checks/CommGauge.lean`, exit 0].

35. **What one expression can tell another.** Let K(R) be the questions a record forces. Then |K(R)| = 2^(number of fibres of R). Sending answers can give B exactly K(A) \ K(B), the source's direction law. Sending the record gives K(A ∪ B) \ K(B), which can be strictly more: if A holds one bit and B the other, their XOR is forced jointly and by neither alone. Over all 256 ordered pairs of one-column records on 4 cases, answers flow both ways in 168, one way in 28 + 28, and neither way in 32. *Reduction:* communication is the recovery test run on the receiver's record before and after the message.
36. **The least one-way message is the number of distinct rows.** Alice holds l, Bob holds r, and Bob must output F(l, r). A message works exactly when Alice's row F(l, ·) is a function of the message: the recovery test with the row as the question. The least message size equals the number of distinct rows for all 512 tables on 3 × 3. The source's relative-row criterion is this test with rows compared up to a shared reference column.
37. **Conservation is injectivity with a transcript.** An update keeps every distinction exactly when it is injective. A non-injective update keeps them only if it also emits a transcript, and the least transcript alphabet is its largest fibre. Checked for all 256 maps on 4 states. This is "**The pair (T,P′) has exactly the distinctions of P.**" in its general form, and it is the boundary law and the overlap price again: "The largest attained fibre, not nominal rank, governs supplemental alphabet size." (`DRIVE:OVERLAP` §8). A turn needs no transcript, because its bit B(a, x) is already recoverable from the next state.
38. **Gauge invariants are exactly the loops.** Put labels a(e) in GF(2) on edges, and let a gauge change add g(x) ⊕ g(y). Two labellings are gauge-equivalent exactly when every cycle has the same parity, the Wilson loop. The number of classes is 2^(E − V + 1): 2, 4 and 8 on the triangle, the square with a diagonal, and K4, counted both by orbits and by loops. *Reduction:* the Wilson loops are the recovery of the gauge class (step 19 with the gauge group as the symmetry).
39. **The crossing sign is a nontrivial 2-cocycle, and it is B.** For real words w(x, z) = X^x Z^z on two qubits, w(a) w(b) = (−1)^{c(a,b)} w(a ⊕ b). The sign c obeys the cocycle law on all 4,096 triples, and its antisymmetric part is the comparison: c(a, b) ⊕ c(b, a) = B(a, b). Since B ≠ 0, c is not symmetric, so it is not a coboundary. So "Their sign is a nontrivial 2-cocycle" names B itself, read as a sign, and the holonomy H² = −I and the quaternion case of step 28 are this cocycle around a loop.

**What steps 35 to 39 add.** Communication is the recovery test on the receiver. Conservation is the recovery test on the past, with the transcript as its price. Gauge is the recovery test on a symmetry group, and its curvature is the comparison B as a sign. None adds structure.

**Forcing generation, probability and time** [Lean, mine: `checks/GenProbTime.lean`, exit 0].

40. **Running reversibly costs the growth of histories.** By step 37, a non-injective update must emit a transcript. Over T steps the transcripts are the distinct histories, counted by powers of the predecessor matrix, so the reversible rate is log₂ of its spectral radius. In the source's Fibonacci example (no two marks in a row) the number of histories is exactly F(T + 2), checked for T up to 29 by matrix powers and up to 15 by direct count, and log₂ F(62)/60 = 0.698 against log₂ φ = 0.694. The current state still has only two classes. So generating the present costs one bit, and running it reversibly costs about 0.694 bits per update, without bound: "the cheapest way to generate something can be far from the cheapest way to run it reversibly". *Reduction:* generation is recovery of the present; execution is recovery of the past (step 37), and their prices differ by the growth of the fibres.
41. **Probability: what the test forces and what it leaves.** (a) Invariance forces the uniform table: (tI + xX + zZ)/2 is fixed by both X and Z exactly when x = z = 0, so with trace one it is I/2. (b) Between other tests the trace rule forces ½ (steps 12, 26). (c) At other angles nothing forces the weight: (1 + t)/2 and (1 + t³)/2 both give 1, 0 and ½ at t = 1, −1, 0 and both satisfy f(t) + f(−t) = 1, yet give ¾ and 9/16 at t = ½. (d) Rational weights come from counts, a share of replicated batches (step 9); irrational weights are the real completion. *So* the weights are forced exactly at the forced points (0, ½, 1, by Force and by symmetry) and supplied everywhere between. That is the exact extent of "**Weights are part of the premise.**" *Added later on Dec 26:* for a pool of replies against a port the weights in between are counts. Add up the squared brackets [q, w]² over the replies w. The result is never below 0, reads only the record A, B, D of step 9, and adds up to the whole with the count for the opposite port. With t for the cosine, that is (1 + t)/2, so the rival (1 + t³)/2 of part (c) is not a count. The pool stays supplied. [Lean, every size: `checks/Ports.lean`; `CHAIN.md` step 78] For the words alone, see `CHAIN.md` step 67.
42. **A clock is a derived quantity, and its period is forced.** A phase with n(t) = n(s) + 1 mod m on every legal send exists exactly for moduli that divide every cycle's net length. On wiring 0 of the seven-port receiver, over all 256 preparations and every legal send, m = 1, 2 and 4 work and every other m up to 12 fails. So the mod-4 phase of step 11 is the finest clock the dynamics carries, and it comes from the dynamics: "REMEMBER OBELISK IS PURE MARKOVIAN NO GLOBAL CLOCK".
43. **Order is counted, not timed.** The three pairwise-other turns of one pair give 3 different results over their 6 orders; three mutually silent turns give 1. The number of distinct outcomes is what an order costs to record, and by step 39 its sign is the cocycle B. An event index names an occurrence, not a time.

**What steps 40 to 43 add.** Generation and execution are the test on the present and on the past. Probability is forced at exactly the points the test forces, and supplied between them. Time is a phase the dynamics carries, with its period forced by the cycles, and order is the count of outcomes that depend on it. None adds structure.

**Attacking the firing gap** [Lean, mine: `checks/Firing.lean`, exit 0, in 1, 2 and 3 pairs]. Every dimension leaves the same thing unforced: whether a turn fires, and which. Here I force it as far as the comparison allows, using the strongest law the comparison itself supplies, name-independence.

44. **The crossing law is name-independence.** T_a ∘ T_q ∘ T_a = T_{T_a q} as maps, for all a and q. So relabelling by any turn carries the rule *turn by q* to the rule *turn by the relabelled q*. A firing bit that respects the comparison must be constant on orbits.
45. **So the firing freedom is one bit.** The turns act transitively on nonzero profiles, so a name-independent firing bit is constant: either nothing ever fires, or every enabled turn can. The per-actor freedom, 2^(4^k − 1) menus, collapses to one global bit: whether anything happens. This is "One observed change anywhere now forces every turn." (`3-studies/exchange-and-witnesses/admissible-operations/README.md`), checked.
46. **No name-independent rule can choose which actor fires.** At a nonzero target x, the enabled actors are the 2^(2k − 1) profiles other to x. The turns that fix x already move any enabled actor to any other. So a rule that respects the comparison cannot pick one deterministically, and the only invariant weighting is uniform, 1/2^(2k − 1). *Consequence:* the comparison alone yields either no event or a uniform mixture over enabled actors. That is the second forced point of step 41: weights are forced by symmetry exactly here.
47. **A record of profiles can narrow the choice to two, never to one.** Mark profiles in the record and keep only the turns that fix the marks and x. With one mark m other to x, exactly two actors are fixed: m and m ⊕ x. With two marks, the number of fixed actors is 0, 2 or 4 over all 3,375 cases, never 1. The reason holds for any number of marks: every turn that fixes x commutes with a ↦ a ⊕ x = T_x(a), so fixed actors come in pairs. The two left are themselves other to each other, and their sum is x. So the bit is a direction between two others. *Corrected later on Dec 26 (step 26f):* this step first said that no record of profiles can supply that bit. A marked item m does tell a from a ⊕ x, by plain comparison, at every target other to m, and not at a target silent to m. The order of firing tells them apart at every target. What always remains is a rule that says which of the two to use, because every rule has a partner. [Lean, every size, no axioms: `step47_pair_is_an_other_pair`, `mark_tells_pair_apart`, `silent_mark_does_not`, `partner_rule`, `checks/OrderIsTheSign.lean`]

**What steps 44 to 47 settle.** The firing gap is now exact. It has three parts:
- one global bit: whether anything happens;
- a symmetry-breaking record, which the comparison cannot supply (otherwise only a uniform mixture);
- a direction at each crossing, which the order of firing supplies (step 26f).

So the gap is a genuine primitive. It cannot follow from B, because B's own symmetries act transitively on every choice it would have to make. This also settles C12 (below).

**Attacking the candidate laws** [Lean, mine: `checks/Selection.lean` (Mathlib, every size, standard axioms only) and `checks/Candidates.lean` (core, wiring 0)]. The record offers several laws for what fires. Each is put through the exact form of the gap from steps 44 to 47.

48. **No law built from the comparison alone can choose.** The turn by the target x itself fixes x and moves every enabled actor a to a + x (`no_invariant_choice`). With any marks added, invariant choices come in pairs, so a unique choice never exists (`never_unique`). Both are proved for every size. So any candidate that does select must bring in a datum the comparison lacks.
49. **What each candidate forces, and what it brings in.** On the seven-port receiver the named wiring already breaks the symmetry, so laws can select there. My recomputation from the bare graph, wiring 0, gives 119 continuing edges, 29 classes and 5 tied classes:

| Candidate law | What it forces | What it leaves or needs | Source |
|---|---|---|---|
| Least memory (coarsest record) | 24 of 29 classes | 5 binary ties, 32 policies; it does not select | `gamma-necessity-01a2913b`; my `Wiring.lean` |
| Preserve a unique source wherever possible | I, E, H, H, I on the 5 ties (policy 23), recomputed here: identified sets {}/{70,85,86,93}, {150}/{}, {172}/{164,172}, {}/{176,184}, {}/{216} | misses 220; a 30-class repair is then unique; needs the direction from source to target and the obligation "wherever possible" | `gamma-reciprocal-01a2913b`; my `Candidates.lean` |
| The same law reversed in time (preserve a unique target) | nothing: every send already has a unique target | it never selects | my `Candidates.lean` |
| Composed obligations at every probe length, plus the permission record | the F policy, 34 joint classes; recomputed here: obligations 32/20/12/6/4/3 (77), 48 compliant policies with 2/16/30 at 33/34/35 classes, R refines 13 → 27 → 33, and only the F policy reaches both minima | needs a known probe length and two obligations | `gamma-reciprocal-01a2913b`; my `Fpolicy.lean` |
| Least wiring extension that lets the crossing repeat | controller 31 (recomputed) | needs the least-extension choice, made per preparation | `gamma-joint-01a2913b`; `checks/Extension.lean` |
| Repeat the ordered crossing | on any graph, at most one partner | on wiring 0, zero of 119 first moves (recomputed); no move at all | `gamma-joint-01a2913b`; `checks/Extension.lean` |
| A history mark renewed by a returning cycle | which mark carries the record | still needs a supplied pulse | `GAMMA` §2, `port-holonomy-3e80` |

**The last two rows, recomputed** (Dec 25) [Lean 4.15.0 core, mine: `checks/Extension.lean`, exit 0, log beside it]. I took the definitions in `gamma-joint-01a2913b/Report.md` §§2–4 and rebuilt the ten-port graph: the eight ports with their comparison rows, the receiver D with its contact mask, and D's leaf A. Checks:
- **The graph is right.** The source's degree guard (*adjacent; the receiver has a degree-one neighbour; exactly one common neighbour of smaller degree than the actor*) gives the wiring's own legality table on all 256 masks × 8 senders.
- **Repeat the crossing.** After a → D, the repeat is D → a. It is admitted on **0 of the 119** viable first moves. Every one fails the same check: a has no degree-one neighbour. This is the source's reason: "a first crossing cannot give its actor a leaf."
- **Least wiring extension.** The deficits are h(z) = max(0, bound − outside degree), with added ports = 2 + max h and added links = 3 + Σh. Events by added ports (5, 6, 7) are [56, 58, 5] forward only and [37, 75, 7] both ways. At preparation 150, E has deficits 4 4 3 2 2 2 0 0 (6 ports, 20 links) and G has 4 3 3 2 2 2 0 0 (6, 19). All of these are exactly the source's numbers.
- **The selection.** All 18 preparations with more than one send have exactly one least candidate under the rank order. In the five tied classes the choices are E/I → I, E/G → G, E/H → H, G/H → H and F/I → I, the source's policy 31. The same choice also minimizes added links at every preparation.

So every row of the candidate table is now recomputed. None remains source-only.

**Kernel proofs of the finite results** (Dec 25; `checks/DynamicsKernel.lean`, `checks/GenProbTimeKernel.lean`, `checks/ReduceKernel.lean`, logs beside them). Most finite results in my Lean files were `#eval` printouts: compiled evaluation, which the kernel does not check. Each `#eval` whose value the kernel can decide within 10 minutes is now also a theorem `… = value`, proved by `decide +kernel`, with no `native_decide`. 14 now are:
- step 22: every turn preserves the comparison;
- step 23: the charge refinements;
- step 24: other turns do not commute, silent ones do;
- step 40: histories are counted by the Fibonacci numbers;
- step 41: the exact fraction checks and the conjugation signs;
- step 43: the two order counts, 3 and 1;
- step 19: with only the trivial group, invariance holds and recovery fails;
- step 20: the quotient sizes 6, 5 and 10, the inverse laws, and the cost counts for two inputs.

Each uses at most the axiom `propext`, and eight use none. The rest stay `#eval`: they are too heavy for the kernel (Wiring's 97-state fixed point, the 720-element group closure, the larger cost counts), use floating point, or have no decidable equality (Fpolicy, Candidates). For those, the evidence is compiled evaluation of my own definitions. The source counts they reproduce are listed with each step.

**The 29 classes, as kernel theorems** (Dec 25; `checks/WiringCert.lean`, log beside it). The receiver's fixed points are too heavy for the kernel to recompute, so I gave them as certificates:
- the 97 viable masks, with a death round for each of the other 159;
- the class of each mask, with a death round for each of the 8,648 pairs across classes.

The kernel checks the certificates in about one minute. Two theorems then turn the finite checks into the definitions:
- `w0_viable_greatest` (and `w1_…`): every set of masks in which each member has a legal send into the set lies inside the stated 97. Those 97 are closed themselves, so they are exactly the preparations that can continue forever.
- `classes_greatest`: every relation on viable masks that is closed under joint continuation lies inside "same class". "Same class" is closed itself (`closed2_ok`), so it is exactly the limit of the source's pair refinement.

From these, `class_counts` gives:
- 29 classes and 761 related pairs, matching the source's 9,409 → … → 761;
- 24 classes with one common send and five with two, product 32 controllers;
- 119 continuing edges (`w0_counts`).

The finite checks use only `propext`; the two "greatest" theorems use the three standard axioms. So the source's central receiver result for wiring 0 (`gamma-necessity-01a2913b` §§1–3) is now proved in the kernel, not just evaluated.

**Step 21 for three inputs, as a kernel theorem** (Dec 25; `checks/CostCert.lean`). The kernel builds the 16 affine functions and the one-AND set as 256-bit masks and counts them: 16 functions of cost 0 and 112 of cost 1. Each of the other 128 functions gets an explicit circuit f = l ⊕ (p ∧ q), with p, q and l affine in the inputs and in g = a ∧ b. The kernel checks every circuit, and checks that none of these functions lies in the one-AND set. So the cost spectrum [16, 112, 128] is proved, with axiom `propext` only. The 720-element group closure in `Dynamics.lean` stays an `#eval`. Its content, that the turns generate the whole symplectic group, is proved for every size in `checks/Symplectic.lean`.

**Fpolicy and Candidates, as kernel theorems** (Dec 26; `checks/PolicyCert.lean`, log beside it). This file imports `WiringCert`, so the viable set, the send (`sc_eq`) and the class map it uses are the ones proved there. The large tables are given as packed literals. The kernel checks each against the one-step equation that defines it: the reach masks, the unique-source masks, the permission-record labels (checked as partitions, so the numbering cannot matter), the free choices and the obligation masks. The theorems are:
- `candidates_table`: 119 edges; the five tied classes with their members and two sends; which members each send identifies; and the preferred send in each: I, E, H, H, I.
- `fpolicy_obligations`: composed obligations by length 32, 20, 12, 6, 4 and 3, 77 in all; nine free masks; 768 policies.
- `fpolicy_good`: exactly 48 policies meet every obligation, and they are listed.
- `fpolicy_classes`: of these, 2 have 33 operating classes, 16 have 34 and 30 have 35.
- `record_ok`: the record refines 13 → 27 → 33 and then stays.
- `fpolicy_minima`: the two 33-class policies choose F and I at preparation 77, with joint counts 34 and 35. The least joint count is 34. Only policies choosing F reach it, and the one with 33 classes reaches both minima.

Every theorem uses axiom `propext` only. One modelling step is mine: a policy acts as the default table, changed at its nine free masks. That is what *a policy chooses at the free masks* means, but I did not prove it equal to the per-mask `pick` for all 768 policies. With this, every finite receiver result in the chain is now a kernel theorem.

**Step 20's sensor count, as a kernel theorem** (Dec 26; `checks/SensorCert.lean`). The question: for each of the 64 binary sensors on the six classes of mixed-parity triples, how many states does the least memory need? The least memory is the coarsest partition that refines the sensor and that both crossings and their inverses respect. The certificate gives each partition, with a separating word for every pair of parts: one or two crossings, after which the two triples read differently. The kernel checks three things for every pair of triples: the partition is stable, it refines its sensor, and the word separates. The lemma `coarsest` proves that no stable refinement of the sensor can then merge two parts. So each given partition is exactly the least memory. The base memory for the sensor x = y has 6 classes (`base_ok`). Over the 64 sensors, 56 need all six states, 6 need three and 2 need one (`sensor_counts`), as `Reduce.lean` computed. The finite checks use `propext` only; `coarsest` uses `propext` and `Quot.sound`.

50. **The verdict.** Every candidate that selects adds one explicit datum the comparison does not contain: a direction of time with a preservation obligation, a probe length, or a least-extension choice. Reversing time turns the source law into a law that selects nothing, so its selection comes from the direction. The three that select pick three different policies (C17). By step 48 none of them can follow from B alone. *So the firing gap is a genuine primitive.* Whatever selects the next act is supplied, and the record's candidates are three different ways of supplying it.

**Proved for every size** [Lean with Mathlib v4.15.0, mine: `checks/AllSizes.lean`, exit 0; `#print axioms` shows only `propext`, `Classical.choice` and `Quot.sound`, no `sorry`]. The finite checks above stop at a size. These ten theorems remove the size bound for the steps they cover:
- **Step 2, every n:** the constant is in the XOR span of K_n's rows exactly when n is even (`constant_in_Kn`).
- **Step 9, every list of replies:** t² − x² − z² = 4(AD − B²) (`cone_identity`) and (Σ ab)² ≤ (Σ a²)(Σ b²) (`cone_nonneg`), so pooled counts always lie in the cone.
- **Step 12, every ring where 2 is a unit:** if A² = 1 and AB = −BA then (1 + A)(1 + B)(1 + A) = 2(1 + A), that is PQP = P/2 (`half_law`).
- **Steps 13 and 16, every probability:** 4p(1 − p) = 1 − (1 − 2p)² (`delta_eq`), and the Fisher coefficient is 1/(1 − m²) (`fisher_eq`).
- **Step 19, every type, finite or not:** Q is constant on R's fibres exactly when every permutation preserving R preserves Q (`recover_iff_perm_invariant`).
- **Step 39, every biadditive sign:** the cocycle law (`cocycle`).
- **Step 44, every GF(2) module with a symmetric alternating form:** the crossing law T_a T_q T_a = T_{T_a q} (`crossing_law`).
- **Step 47, every such module:** a turn by an actor silent to x commutes with adding x (`turn_add_silent`), so for every size, a record of profiles leaves invariant choices in pairs and never singles out one.

**Proved for every size, second pass** [Lean with Mathlib v4.15.0, mine: `checks/AllSizes2.lean` and `checks/Classify.lean`, exit 0; `#print axioms` shows only the three standard axioms, no `sorry`]. These close the steps that were still bounded:
- **Step 4, every finite dimension:** under "no new witness" and "positive comparisons survive", every controller acts on nonzero targets as F(x) = x + (e·B(x, q))·q for one bit e (`turn_classification`). The proof follows the source: outputs lie in span{x, q} (by duality), are nonzero, fix q, fix every silent target, and move every positive target by the same bit.
- **Steps 22 and 45, every dimension, finite or not:** two turns carry any nonzero profile to any other (`turns_transitive`). So a firing bit that respects relabelling is one global bit (`one_global_bit`). Only nondegeneracy is used.
- **Step 23, every charge:** the turn by a conserves q exactly when q(a) = 1 or a is silent to everything (`charge_conserved`).
- **Step 30, every case bank and record:** a question is a function of the record exactly when it is a term in the record's columns, the constant, `other` and `change` (`meaning_is_derivation`, via `every_function_is_a_term`). This is F17 for every size.
- **Step 37, every finite map:** a transcript that keeps all distinctions needs at least the largest fibre (`transcript_lower`), and the rank of each point inside its fibre achieves it (`transcript_exists`).
- **Step 38, every finite graph:** two edge labellings are gauge-equivalent exactly when every cycle has the same Wilson loop (`gauge_iff_loops`).
- **Step 46, every dimension:** the turns by actors silent to x carry any enabled actor to any other (`enabled_transitive`), so no rule that respects the comparison can choose which enabled actor fires. Only nondegeneracy is used.

- **Step 22, every finite dimension: the turns generate the whole symplectic group** (`checks/Symplectic.lean`, `turns_generate_symplectic`, standard axioms only). Every linear map that preserves a nondegenerate symmetric alternating form on a finite-dimensional GF(2) space is a finite product of turns. The proof follows the README's sketch. Pick p and r with B(p, r) = 1. Two turns send g(p) back to p (step 45). Two turns by actors silent to p send the image of r back to r (step 46). What is left fixes p and r, so it acts on W ∩ p^⊥ ∩ r^⊥, which is smaller, and induction on the dimension finishes. The projection v ↦ v + B(v, r)·p + B(v, p)·r replaces any appeal to complements. So the dynamics of step 22 is exactly the symplectic group, in every size: the group of turns is every map that preserves comparison.

- **Step 38, the count, every finite connected graph** (`checks/GaugeCount.lean`, `gauge_class_count`, standard axioms only). The number of gauge classes of edge labellings is exactly 2^(E − V + 1). The proof: on a connected graph the gauge changes that do nothing are exactly the constants (`ker_delta`), so by rank–nullity the gauge changes span a space of dimension V − 1, and the quotient has dimension E − V + 1. With `gauge_iff_loops`, this says that the Wilson loops carry exactly E − V + 1 independent bits: the number of independent cycles.

**What is still checked only by size, and why.** The remaining finite checks are counts about particular objects, not claims with a size parameter: the 29 classes and the mod-4 phase of the seven-port receiver (steps 11, 42), the six-state crossing quotient (step 20), the AND-cost tables for n = 2 and 3 (step 21), the group orders 6, 720, 36 and 120 (steps 22, 23), and the Fibonacci example (step 40). Every general statement behind them is now proved for every size.

**Rooted in `.obl`** (Dec 24, after Billy asked how the chain is rooted in the language: `chain-obl/README.md`). The core steps are rewritten as `.obl` judgments, using only the 32 dictionary words, and run by `obelisk-lang`: **13,006 judgments in 11 files, all satisfied.** The steps run in `.obl` are 1, 3, 4 (form), 6, 7, 8, 10, 21, 24, 26, 28, 30, 31, 32, 33, 35, 37, 38 (loops), 39, 43, 44, 46 and 47; steps 19, 29 and 36 are partly in it. The geometry, entropy, probability, physics matrices, group classification, all-size quantifiers and the seven-port receiver lie outside the language: no word or judgment states them. Two findings:
- In `.obl` the constant is primitive, since `build` and `derive` include 1.
- In `.obl` the program text supplies what fires, since no word chooses a turn.

Files 01, 03, 04, 24 and 31 use `compare` and `turn` through my stand-in `obelisk-core`, which passes all 40 shipped-example judgments. They must be rerun against the real crate.

**Proved about `.obl`'s own Lean definitions** (`checks/OblBridge.lean`, rebuilt from the untouched collection file by `checks/build_obl_bridge.sh`). `ForceDictionary.lean`, the language's kernel dictionary, compiles in full under Lean 4.15 with Mathlib. The one change is replacing `import UnifiedDots` with `import Mathlib`, plus the one name it uses from there, `Covers`, copied verbatim. All ten of its own theorems check, including `evalCovers_sound_complete` and `deriveFormula_sound_complete` (steps 10 and 30, proved by the language itself). On top of its definitions, `pairD`, `turnProfile`, `produceProfile`, `otherProfile` and `SignedWord.mul`, I proved these for every number of ports and cells, with every symmetric D whose diagonal is silent:
- `pairD_symm` and `pairD_self`: the comparison is symmetric and silent on the diagonal (step 1).
- `turn_involution`: the turn undoes itself (steps 4 and 33).
- `crossing_law`: T_a T_q T_a = T_{T_a q} (steps 3 and 44).
- `turn_by_target`: the turn by the target moves every enabled actor a to a + x (steps 46 and 47).
- `produce_symm`: produce is symmetric.
- `mul_assoc`: the word product is associative, so its sign is a cocycle (step 39).
- `sign_antisymmetry`: two words' signs in opposite orders differ exactly when their comparison is 1 (steps 8 and 26).

The first seven use only `propext` and `Quot.sound`, with no `Classical.choice`, matching the dictionary's own standard. `sign_antisymmetry` now uses no axioms at all (Dec 25): it reduces to a finite table of 4 phases × 4 phases × 2 × 2 dot bits (`sign_core`), which the kernel decides. So the core of the chain is now proved about the language's definitions, not about my encodings.

**The chain inside the existing Obelisk core** (Dec 25; `checks/ExistingBridge.lean`, `checks/build_v6core.sh`). Billy asked me to follow the theorems and proofs that existed before me. The existing core is `2-core-and-proofs/20261222-repo-obelisk-v6/core`: 955 files, Lean core only. I built it, from a copy outside the repo, with its declared toolchain, Lean 4.36.0. **It builds in full: 1,914 jobs, 0 errors.** Its 7,464 guard entries pin each declaration's exact statement and axioms with `#guard_msgs`, so a clean build means every one checks exactly as recorded. The source has no `sorry`, no `axiom` of its own, no `native_decide` and no `implemented_by`. The axioms used are only `propext`, `Classical.choice` and `Quot.sound`, and 729 declarations use none.
- **The chain's objects are the core's objects.** Proved in `ExistingBridge.lean`: fusion is the core's `fuse`, which is XOR of rails. The two dualities are its `d1` (swap) and `d2` (complement after swap). The chain's crossing (2x − y mod 4, x) is its `Bq`. The chain's derived rule F(x, y) = x ⊕ s(x ⊕ y), in rails, is its `sq4`.
- **Core theorems that already prove chain steps:**
  - step 10: `Obelisk.recovery_iff_constant_on_fibres`;
  - steps 3 and 44, in chart form: `FourStates.B_braid`;
  - step 5, order 4: `FourStates.B_order`;
  - step 1: `FourStates.dualities_match` and `otherness_eq_chiB`;
  - step 38: `FourStates.holonomy_gauge_invariant`;
  - steps 4 and 5: `signed_turn_classified`;
  - steps 9 and 15: `ChartForced.chart_forced`;
  - steps 7 and 8: `DictionaryForced.dictionary_forced`;
  - step 41: `OneBitHarmonic.one_bit_harmonic`.
- **The core already settles three open points, under its stated assumptions.** It starts from two invertible linear swaps on a 2D span (`DistinctionFrame`):
  - **The signed lift is forced to anticommute** (`arbitrary_lifts_anticommute`). This closes dimension 2's open item, *that bare comparison forces the signed lift*, given the frame.
  - **C4: the cone is derived.** `constitutive_four_det` gives 4·det = (1 − h)² − (x² + z²). `constitutive_primitives_emerge` recovers the primitives' apex, interior, lateral interface, exterior site, cone and cells, by the doc comment's description "without assuming `r = 1 - h`". This agrees with chain step 9.
  - **Step 28's central sign is forced by "no preferred axis".** `noPreferred_forces_q8`: a quadratic refinement of the comparison with no preferred element is exactly the cone refinement, the quaternion one. So the sign is free only if a preferred axis is allowed (the dihedral case has one). I correct step 28 and the list of supplied items accordingly: what physics supplies there is the condition "no preferred axis", or equivalently the complex scalar. **Corrected Dec 26:** this is a one-cell result, and the two conditions are not equivalent beyond one cell. On two cells every central-sign choice has no preferred axis. What forces i there is that every turn acts on the signed words (step 28).
- **The firing gap, already in the core.** `FourStates.no_equivariant_merge`: no symmetric merge commutes with both dualities. It has the same shape as steps 46 to 48, a law that respects the symmetries and cannot choose.

**The existing Analysis layer** (Dec 25; `checks/AnalysisBridge.lean`, `checks/build_v6root.sh`). The v6 root package adds `ObeliskV6.Analysis`: 259 files on Mathlib v4.36.0, with its guard files. I built it from a copy outside the repo, with Mathlib required at the revision Physlib pins (no Analysis module imports Physlib). **Every module builds with 0 errors,** including `KrylovPBHCertTen`, a 21 MB kernel certificate for the size-10 two-sheet condition (1,316 s). `ObeliskV6.lean`, which imports every layer, builds. The only error is the guard aggregator's import of the Physlib smoke test, which I left out; by its own comment the smoke test "is not a result". So the whole existing v6 corpus builds under its own pins.

**The studies' own proofs** (`checks/study_sweep/`). Against this corpus I compiled the 331 `.lean` files in the 25 study folders the chain cites. 94 compile with no errors and no `sorry`, and one more (`gamma-logic`) compiles once its missing `one-law/Other.lean` import is added. They include:
- the half law (`gamma-half`);
- the cone from two replies (`axiom-return-1220`);
- the First Mark Theorem (`port-holonomy-3e80`);
- all four `gamma-necessity` files;
- the reply cycle (`context-1220`), and the `wiring`, `clocks`, `interference`, `five` and `endogenous` proofs.

The other 236 fail on missing names or cannot resolve an import. They mostly need v7 core modules that are not in the collection: `Obelisk.Readings.*`, `OneLaw`, `BinarySign`, `ExchangeSelectors`, `PanelCost`. None of the failures is a proof step that compiles and turns out false. The existing Analysis layer already proves the chain's geometry and entropy steps, on the reals:
- **Step 16, word for word:** `FormEntropy.fisher_binary`: (1/2)²/((1 + m)/2) + (−1/2)²/((1 − m)/2) = 1/(1 − m²), the binary Fisher information.
- **Step 13:** `FormEntropy.det_state`: det ρ = (1 − (x² + z²))/4, so the chain's δ = 1 − m² is 4·det ρ. `spectral_function_of_det`: every spectral quantity is a function of the determinant.
- **Step 15:** `FormEntropy.boundary_iff_equal`: the boundary is an equality of entropies.
- **Step 17:** `FormTemperature.one_quantity` and `BoostTemperature.beta_is_distance`: the Hilbert distance from the centre is the log-odds log((1 + r)/(1 − r)), the boost rapidity and the inverse temperature. `HilbertDisk.hilbert_triangle`: it is a distance.
- **Step 12:** `FaithfulOneBit.one_bit_faithful`: one bit of collision gain on a faithful state holds exactly when the compression P(2Q − 1)P is zero.
- **Step 27:** `BlochBall.factor_through_r`: the three-direction ball reduces to the real slice.

So steps 12, 13, 15, 16 and 17, which I had checked myself, were already proved in the existing core over the reals, in the same form.

**The Palomar packages** (`checks/build_palomar.py`, `checks/build_palomar.log`). These are the four outside problems in `2-core-and-proofs/20261222-repo-obelisk-palomar`: `hc4-nine`, `parity-wyner`, `rectangular-harper` and `two-port-visibility`. All 18 of their modules compile under their own pins, Lean 4.36.0 and Mathlib v4.36.0. Every `Solution` theorem uses only the standard axioms. That they build is all I checked. I did not check that each `Solution` states exactly what its `Challenge` asks.

**Related work: Turok and Pusey** (Dec 26). At Billy's request, two nested research sessions compared Obelisk with outside programmes. Their reports are in `related/`, saved verbatim. `related/TUROK.md` covers Neil Turok's work. It finds four exact but small mathematical matches and no shared physical claim. The strongest match is now a Lean theorem against the existing core (`checks/TurokBridge.lean`, run by `build_v6root.sh`). Read a port (u, v) as the size a = a₀·u/v of a universe with radiation, vacuum energy and curvature. Then `exchBoth` is the Boyle–Turok mirror through the bang, a ↦ −a, and `exchIs` is their duality a ↦ a₀²/a, which swaps the bang (`is`) with the infinite future (`isNot`). Each maps solutions of ȧ² = (r − 3κa² + La⁴)/3 to solutions with the same time (`mirror_solution`, `duality_solution`). This holds only for that background, with no ordinary matter. `related/PUSEY.md` covers Matthew Pusey's work. The two meet exactly at the sign. B without signs is Spekkens' toy theory, which is classical underneath, so B alone does not force the signed lift. Section 2 lists that question as open. A later section closes it with `arbitrary_lifts_anticommute`, given the frame of linear directions. The toy theory shows the frame is needed: without it the answer is no. The sign premise is now on the supplied list in `CHAIN.md`. With the sign law (step 26), one identity, (A₁A₂)(B₁B₂) = −(A₁B₂)(B₁A₂), rules out any fixed table of answers for two cells: the Mermin–Peres square. I rechecked it in Lean (`checks/SignSquare.lean`; the identity uses no axioms). The same identity gives the two-copy case of the PBR theorem once a hidden state and independent preparation are added. Obelisk itself treats the state as neither real nor knowledge: it is a class of histories with the same future.

`related/LINCOLN.md` covers Don Lincoln's work. Lincoln's central question is why there are three generations, and Obelisk does not answer it: the report found no Obelisk claim that it does. The one exact contact concerns a single generation. With five mutually other items, step 2 gives exactly 16 derivable readings and no constant. Those are the 16 states of one generation in the 1970s grand unified scheme, and the missing constant is the left–right imbalance. The session first said the five, the 3 + 2 split and the charge rule are all supplied (`checks/Lincoln.lean`, rechecked here). It then corrected this. On two other pairs, any four mutually other profiles force the fifth, and every five-set splits 2 + 3 across the pairs (`checks/Five.lean`, rechecked here). So what is supplied is a second other pair and the charge rule. Nothing in the chain forces a second pair: performing comparisons never leaves the first. The report also finds two no-go facts. Words with signs alone never give the strong force's SU(3). And loops of ±1 cannot tell matter from antimatter. By Lincoln's standard, the first number Obelisk would have to produce is 3, from premises that do not contain it.

`related/FINSTER.md` covers Felix Finster's causal fermion systems, at the level of definitions. Write a word P as Finster's point 1 + τP. For τ² ≥ 2, two words are other exactly when their points are spacelike, and silent exactly when they are timelike, apart from P with −P. So B is Finster's causal relation on these points. At τ² = 2, the six signed words of one cell (±X, ±Y, ±Z) minimize his causal action: the octahedron of Finster and Schiefeneder. More generally, among word points the action selects sets of 2k + 1 mutually other words. The file `checks/FinsterBridge.lean` matches the session's hash, and I rechecked it here: 14 theorems, no `sorry`. The limits:
- the radius τ is supplied;
- the roles are reversed: spacelike pairs are inert for Finster, while other pairs are the active ones in Obelisk;
- the action cannot choose what fires, because every turn preserves it;
- Finster's gauge group, generations and gravity come from a chosen input vacuum and have no Obelisk counterpart.

**The firing gap, Dec 26.** Two other sessions record four decisions Billy made on Dec 24–26 (branches `claude/modest-ramanujan-xt1cwm` and `claude/charming-lamport-jwhw0a`). From these they derive that every positive comparison fires and that no step is the last. I reran their eight Lean files here (`checks/firing/`), and all compile with no `sorry`. `witnessed_performs_every_positive` uses no axioms. `CHAIN.md` steps 50–55 now state the firing rule on these theorems, with the four decisions as named premises. One question stays open (my reading): turns by actors that are other to each other do not commute, so firing every positive pair still needs an order. **Step 56, Dec 26.** Forced by the chain's own test: a firing adds only the sum of two existing meanings, so the process never leaves the span of its start (Lean, every frame, no axioms; `.obl`, 379 judgments, all satisfied). From step 1's one pair the world stays three meanings for ever. How many pairs there are is therefore a fact about the start, not about the process. Every result that uses two or more pairs works in a supplied larger start: the square, the forced i, one generation, the seven-port receiver. **Steps 57 and 58.** After the first step the constant is never derivable (no profile is other to x, y and x + y), so decision 1 settles C1: the constant is primitive. And the weights are the start's too: from the minimal start the counts never settle, and from one item per meaning they stay equal (`checks/StartFixesWeights.lean`, which rechecks the other session's measure result). The single supplied datum behind the frame, the weights and the number of pairs is the start. **Step 59.** A deeper search of the register resolves how a second pair can arise. F13's open point O13.1 says that in the pure fragment nothing observable separates an item from a trace with the same profile, and that the distinction "becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)". Billy's earlier choice (hypothesis) 2 says a trace is compared through its profile. So in the pure fragment there is one pair. Once an admitted interaction discloses a trace, its reader is a new anchor, and the frame has two pairs. The other session's section 15b shows that the quarter turn then exists from the witness alone (`checks/firing/Grown.lean`, rechecked). The open datum is therefore A1: does any admitted interaction disclose a trace? **Step 60, by the algorithm.** Decision 1 needs "did a step happen" retained, but the fired and frozen worlds have the same comparisons. No query can retain it: an F3 query is additive (F8), so it cannot read 1 on a trace with profile u + v and 0 on u and v (`checks/WitnessIsRecord.lean`, no axioms). The register's records are not queries (F15's R is any function; F20's trace is a sequence). So the witness is a record, and in the bare register one pair is forced. A second pair needs the formulation's `view` (F12, F21), which is A1. **Step 63.** Going through the supplied list item by item, the bare process reads only two of them: the start (one other pair) and decision 1 (a step has happened). The constant, the order record, the symmetry-breaking record and the real completion are never read by anything it makes. The criterion and the weights are derived. The physics items need a formulation (`checks/BareCore.lean`, with `PairLaw`, `Net` and steps 57–58). **Related: Maldacena (Dec 26).** A nested session found one exact contact with holography: in codes made of words, Obelisk's recovery test (constant on fibres) is the same statement as entanglement-wedge reconstruction, in every finite dimension, and the entropy of a cut is the number of other pairs the cut leaves (`checks/Wedge.lean`, rechecked here). These facts use B only, so they are not evidence of anything quantum, and they hold no gravity, area response, time or finite temperature. It reads step 59's second pair as a second cell, a ledger, which one turn by the trace entangles with the first (`checks/Cuts.lean`). Report: `related/MALDACENA.md`. Its proposal to supply *the division into cells* fails under Force: one named cell forces its complement in every dimension, and the start and the order of disclosure name the cells (step 65, `checks/CellsForced.lean`, `checks/CellsCount.lean`). **Step 67 (restated Dec 27 in the register's terms).** A table that is non-negative on every joint answer of every full set of silent readable words (with a kept i) need not be a pool (a record built from replies, Σ w w†): on one cell and on two cells there are exact witnesses whose form is negative (`checks/MenuWords.lean`, no axioms; `checks/TablesNotPools.lean`, Mathlib). The gap closes where a table is the record of a pool, which for one pair is what steps 78 and 80 count and bound; for two cells it stays open. Born's rule and Gleason's theorem appear only as a comparison. **Sharpened Dec 26 (step 79):** the firing rule *every positive comparison fires* follows from decisions 1, 3 and 4 only when decision 3 is read as P2 (the law uses no anchor beyond the pair). Read as *nobody is singled out*, it does not: a choice-free law that reads the whole record (as D7 allows) can look at the company and stop (`checks/LawFork.lean`). So the two readings of decision 3 are different premises; which holds is open in the definitions. Steps 75 and 77 (Dec 26, approved by Billy) add the general forms: the comparison table is everything the comparison can say, and what is made without choosing is a sum (`checks/Invariants.lean`). **Related: Ellis (Dec 26).** A nested session found one exact contact: Ellis's coherent higher level (the same next higher state for every lower state in a class) is Obelisk's recovery test applied to the next level-state, and Obelisk's memory is the coarsest such level that answers a question (`checks/Levels.lean`). With an undoable law on finitely many states no coherent level has an arrow of time, so Ellis's arrow must come from below. The bare run grows by inclusion, as his evolving block universe does, but has one future (`checks/Growth.lean`). Weak causal power (Definition 1) is recovery; strong causal power conflicts with the bare frame. Step 76's undoable asking conflicts with his contextual collapse. Report: `related/ELLIS.md`.

**A firing adds an item in the bare register (Dec 28, CHAIN step 83).** Billy: "This is something that is not decided on but dictated by the math and logic." Run as the algorithm: both readings give the new item the meaning T_a(x) = x + a; they differ only in whether x stays. The bare register only builds; removal ("consumption") is something a formulation may supply (F13, F18), and D7 says any addition must justify itself. From one x and one y both readings survive, so the least added distinction picks adding. From three mutually other items, replacing reads the order or merges, and adding does neither, so it is forced by collision. First written as "decision 2 is not a choice"; corrected the same day after the Pusey session showed four of the first arguments did not carry it. [Lean, core: `checks/FiringAdds.lean`; `.obl`: `chain-obl/83_firing_adds.obl`; the argument is mine]

**Where the chain ends.** Every dimension of the framework has now been forced through the one comparison B and its one test (steps 1 to 50, 32 Lean files of my own, plus two bridges into the existing core, all exit 0; every step that has a size parameter is proved for every size). Each is the test read at a different level: algebra, logic, memory, geometry, entropy, orthogonality, symmetry, composition, cost, dynamics, physics, language, identity, communication, conservation, gauge, generation, probability and time. The supplied items, collected:
- the first other pair;
- the constant, where the parity of the comparison graph fails (step 2);
- whether anything fires: one global bit (steps 4, 45);
- a record of which actor fired first (step 26f). It was listed as two items: the order sign, and one orientation bit per crossing pair (step 47). As the sign, it is whether order leaves a trace: one global bit, or one per connected piece if only some actors are admitted (step 26a). It is the question whether a turn done twice is the same as nothing (step 26c). With it off, the words are Spekkens' toy theory; with it on, the sign law holds everywhere;
- a symmetry-breaking record, or else a uniform mixture over enabled actors (step 46);
- the criterion that selects among allowed actions (step 11);
- the weights between the forced points (step 41); for a pool of replies against a port they are counts (`CHAIN.md` step 78);
- the real completion (step 9);
- for physics: nothing more, once a formulation says how many traces are disclosed, what is kept and which actor is picked (`CHAIN.md` step 64). The trace rule is decision 3 applied to readings; a generator with a time is a picked actor, which is the criterion; the one-cell sign reference follows from acting (step 28; the existing core's `noPreferred_forces_q8` reaches the same case from no preferred axis); the complex scalar is a kept item, and with the real weights of step 9 it gives the light cone (step 27) and continuous phases (step 62). In a start with several charge planes, a silent set can give both a kept item and a disclosure (`CHAIN.md` step 68).

Everything else is forced.

**The logic of the whole chain.** Steps 1 to 10 are forced once one other pair and its questions are given. Every step after the pair adds no new primitive: the constants, the crossing, the turn, the charge, the sign and the cone are all the one comparison B read at a different level, and the Force answers are the same GF(2)² read as attainable-answer sets. What is never forced, at any step, is *that something happens*: the bit e(q) in step 4, the real completion in step 9, the criterion in step 11, and the weights behind every entropy value in steps 13 to 18. The record says the same thing in each dimension; the chain shows it is one gap, the firing of the turn.

## The whole, in one picture (my reading)

Two things are other exactly when their order matters. That is checked here against Core's own product rule. Combining is free, by XOR, and XOR is the only possible way. The sign that order leaves is the one paid step, AND. From that algebra come the four charges, the turn and the crossing.

A record keeps a question exactly when equal records never need different answers. Force reads this at one record value and gives four answers. Determination is derivation. Memory is the same test over all futures; in the full quantum case its class is a ray. Geometry is a chart of the same test: the cone is "forced" and the cylinder is "blind". An inner product exists exactly when nothing is ever merged. Cost is the AND count, and reading Force on compact inputs decides SAT.

What is still supplied, in every dimension, is what happens next: which step, in what order, with what weight. Full symmetry gives silence. A record cannot tell apart what a symmetry fixes. The nearest candidate law picks from a history mark that a returning cycle renews, and it still needs a supplied pulse. The newest Drive work (Dec 23) makes this exact in one live model: one indefinitely continuing actuator needs exactly 29 record classes; a larger reversible record cannot choose between allowed actions; and a unique selection appears only after a preservation criterion is declared (`DRIVE:GAMMA` §4–5).

---

## What I could not check

- **Lean from the collection:** only `ForceDictionary.lean` (the `.obl` kernel dictionary) was compiled, with one documented change; its ten theorems check (`checks/OblBridge.lean`). Every other "[Lean, source]" in this file is the source's word, not my check. My own Lean checks are listed in the chain sections.
- **Overnight material** is rebuilt from screen recordings. 121 gaps remain open in the Drive v11 count (Q92); this repo's v10 says 177 of 891 (Q91). Clipped text was not filled in.
- **The `.obl` evaluator needed a stand-in.** `obelisk-lang` depends on `obelisk-v8/rust/crates/obelisk-core`, which is not in the collection, the sealed research repo or GitHub (probably on the Mac mini). With Billy's permission I built it in scratch against a stand-in for the two items it imports (`checks/obl/receipts/obelisk-core-STANDIN.rs`) and ran my eight `.obl` files: **80 of 80 judgments satisfied**, receipts in `checks/obl/receipts/`. None of the files declares `compare`, so no judgment touches the stand-in `Space`; only its JSON `receipt` wrapper is used. The Drive receiver replay ran 525 force judgments with an independent parser (`DRIVE:WITNESS` §4).
- **The Drive files** were read in full through the Drive connector on Dec 23 (sixteen Markdown syntheses, listed under the citation key). Their zips are extracts of Billy's sealed repository `obelisk-research-20261220` at `9eed5b7`. I cloned that commit and matched all 15,974 of its files by git blob hash: every one is already in this collection, byte for byte. So the theory sources inside the Drive zips are here, and the main ones are now cited directly. What the zips add beyond that is the recovery team's replay scripts, receipts and crosswalks, which I did not fetch. The v11 master (15 parts, 11.3 GB) was not opened. Drive quotes were copied from the Drive text and could not be checked by script against a local file.
- **`Shared.optimal`**, the shared-cost Lean theorem, is reported checked on screen; its file is not in the collection (`r3-cost-002`).
- **v6** (6 MB `WALL.md`, 12,016 theorems claimed) was read through `THEORY.md`, `README.md` and parts of `OPEN.md` only.
- **Not reached:** the Dec 21 Codex Cloud tasks (text not in the collection, `pt-latest-001` to `-004`); the Mac mini's newer work (offline); `5-conversations` dossiers beyond the master and the two additions zips; `6-older` beyond quoted lines; most of `4-outside-problems`.
- **The 3,282 `.obl` count** of the brief: I count 3,271 distinct in the working tree; I did not count `.obl` files inside zips.
- **The frame-turn replay** (Q164, Q165) and the twin study were not re-run; I had no definitions file outside the Drive.

## Dimensions the starting list missed

1. **Symmetry** as its own dimension: what a symmetry fixes, no record tells apart; the stabilizer criterion for selection (dimension 15).
2. **Identity and sovereignty**: the expression is the agent; comparison does not keep identity (16).
3. **Communication and direction**: K(A) \ K(B); minimum one-way message; local viability; games (17).
4. **Conservation, continuation, disclosure**: transcript plus next state equals the start; privacy as nested records (18).
5. **Gauge, holonomy, cohomology**: binary Wilson loops; anomalies no abelian probe sees (19).
6. **Generation versus execution**: reversible memory rates (20).
7. **Probability and weights**, which every entropy and every chart needs and none derives (21).
8. **Time and order**: occurrence index without a clock (22).
9. **Inside listed dimensions:** the compression defect `PT(I−P)TP` (memory); the memory closure `L(L(A)) = L(A)` (memory); the quarter turn from least memory (dynamics); the Fano plane forced by strict access (cost); the critical cover theorem as a recovery theorem (cost); the chart is forced, C86 (geometry); temperature as distance from ω, C44 (entropy).

## Where the record contradicts itself

- **C1. The constant 1.** D5: "constants are available as inputs" (`SPEC/D5/text.md:19`). F4: an "additional assumption" (`SPEC/F4/text.md:15`). F17: "load-bearing" (`SPEC/F17/text.md:12`). F5: a local constant only. **Settled by the math (chain step 2):** 0 is always derived; 1 is derived exactly when the XOR span of the comparison rows contains the all-ones row (K_n: n even; the basic pair: yes). D5's "available as inputs" is the supplied case. No conflict once the comparison graph is named. **Dec 26, step 57:** in the process, the first step settles it. Once x, y and x + y all exist, no profile is other to all three, so the constant is never derivable again (`checks/ConstantAfterStep.lean`, no axioms). With Billy's earlier choice (hypothesis) 1 the constant is primitive, as `.obl` has it.
- **C2. Four names to four Force answers.** Register F16 proposal: is and isn't map to Undetermined, both to Forced true, neither to Forced false (`SPEC/F16/text.md`). Dec 21 naming: Is = forced true, Isn't = forced false, Both = free, Neither = infeasible (`T02-language-memory-reconstruction.md:26`). The register itself says the names "must not be identified". **Decided by the math (chain step 7):** both namings are correct maps, for two readings of the same four labels. Read as status sets (the FourStates rails, whose meet and join are intersection and union of attainable answers), is = forced true: the Dec 21 naming. Read as rows of a question on two points, the status is the row's image, and is and isn't both give Undetermined: the F16 table. So which name applies depends on whether a label is a row or a status. FourStates' meet and join treat labels as statuses.
- **C3. Where it starts.** Register: "Everything begins with otherness." v6: "It starts from four distinctions (is, is not; both, neither) and two dualities" (`V6/THEORY.md:11`). Equivalence is open (`mp-peer-023`). **Settled by the math (chain step 1):** the four distinctions are the profile space of the smallest otherness, one other pair, and the two dualities are its swap and complement. Both starts name one object.
- **C4. Is the cone's slope derived?** v7 Primitives: "The shape of the boundary is derived from these invariants, not assumed" (`Primitives.lean:17`). v6 README: "`Primitives.lean` stipulates the ordered boundary `r = 1 − h` (slope 1 in its own unit)" (`V6/README.md:11`). My reading: the cone shape (a ray from A) is derived; the slope 1 is stipulated. **Settled by the math (chain step 9):** the cone, slope included, is derived from pooled comparison counts (axiom-return-1220, Dec 20; my check on 18,076 cases). Only the real completion is supplied. `Primitives.lean` itself states the boundary; the derivation lives in the Dec 20 study, not in that file.
- **C5. "Crossing".** Core: crossing is AND. Register F19: crossing is an actor passing a factor (`mp-register-003`). **Settled by the math (chain step 3):** one object at two levels. The crossing sign is B, built from AND, and AND(u,v) = B((u,0),(0,v)); F19's crossing is the braid law of turns gated by that B.
- **C6. Charge.** Dec 12: "it is just charge and otherness" (Q10). D6: charge is not primitive. **Settled by the math (chain step 6):** fusion charge is XOR of the rails, unit neither. Charge is otherness on the rails, not a separate primitive, so D6 and "just charge and otherness" agree.
- **C7. Is the turn a law?** F18: "not yet a law" (`SPEC/F18/text.md:22`). Dec 20: the turn is derived as the unique change, under conditions (`Findings.md:13`). Not a strict contradiction: the second derives the form, not the occurrence. **Settled by the math (chain step 4):** the form is forced (two maps per controller, identity and turn, checked in dimensions 2 and 4); the firing bit e(q) is free. F18's "not yet a law" is right about firing; the Dec 20 derivation is right about form.
- **C8. Number of words.** 32 built; 31 designed and never built; Billy named no count.
- **C9. Grants.** The Grand Plan: "Active coordination needs a valid grant." (`r3-architecture-028`). Dec 20, 23:42 UTC: the grant and mandate layer withdrawn as the AI's own addition (`r3-architecture-003`).
- **C10. Recovery as the centre.** Dec 21, 00:15 UTC: "I made the mathematics of recovery, retention and transfer the organizing principle of the whole undertaking." called a mistake (`r3-architecture-032`). Dec 22 syntheses organize around keeping and cost again (`O-newest-002`).
- **C11. Proof status of `Shared.optimal`.** Dec 21: "now formally proved in Lean, end to end" (`ov-beal-015`). Dec 22: "remains a source recovery obligation" (`r3-cost-002`). The Dec 22 spine adds that the late names were "not found among 813 distinct archived Lean source objects" (`DRIVE:SPINE` §III).
- **C12. Direction.** Dec 20, earlier: the architecture needs a supplied direction bit. Dec 21, 00:40 UTC: "I would withdraw the suggestion that the architecture generally requires an independently supplied direction bit." (`main.md:3954`). **Settled by the math (chain steps 26f and 47):** both statements hold, each in its own setting. When no order is kept, a direction at each crossing has to be supplied, as the Dec 20 statement says. Once two different turns have fired in a known order, the move they leave holds the direction, as the Dec 21 withdrawal says (its own argument, `main.md:3411`, is this one for one pair). Where the record names its ports outright (as on the seven-port receiver), the symmetry is already broken. In every case a rule must still say which of the two actors to use, and that is the selection criterion (C17).
- **C13. Gap counts.** 177 of 891 open (v10, in repo) versus 121 (v11, Drive). Same gaps, newer count.
- **C14. Language.** September: "language is a convention to communicate meaning, it isn't the meaning itself." (Q63). Dec 20: "The language is the logic is the math is the meaning is the memory" (Q30). **Settled by the math (chain steps 29 and 30):** terms are convention, and the set of nameable functions is forced: exactly the determined ones. Both statements hold, at two levels.
- **C15. Geometry and dynamics.** Nov 22 hope that the cone invites quantum field theory (`gap-geometry-044`) versus Dec 21: "The geometry will never "establish" any "dynamics"" (Q134).
- **C17. Which controller is selected depends on the declared criterion.** On the same seven-port receiver: preserving one-send source identification picks policy 23 (I E H H I); the composed all-length obligation with the permission record picks the F policy; the least wiring extension for repeatable crossing picks controller 31 (`3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md`, `gamma-joint-01a2913b/Report.md`). Not a contradiction of fact, but three supplied criteria, three different "selected" next acts.
- **C16. F24's own count.** The register reports re-encoding wins in 84 of 400 cases; my independent random draw gives 114 of 400. Not a contradiction of the claim (it is a sampled rate), but the rate depends on the sampling.
