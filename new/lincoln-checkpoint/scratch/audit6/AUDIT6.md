# Audit 6: ORDER.md (O1 to O5)

Independent audit, Dec 26, 2026. Nothing in the repository or in `order/` was changed (copies in `audit6/copy/`, checksums of the originals in `audit6/orig.md5`).

Three kinds of evidence are marked:
- **checked**: I ran it.
- **hand**: I worked it out by hand. A machine has not checked it.
- **judged**: a reading of the register.

**Limit.** The shell was blocked partway through, for a reason that had nothing to do with these commands. Everything in section 1 was run before that. After that I could only read and search. My own Lean file (`audit6/Words.lean`) and script (`audit6/words.py`) are **written but not run**.

`SPEC/` means `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`.

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| O1 | holds | Lean, 18,000 runs, and `obelisk-lang` all agree. The firing-bit half is already in port-holonomy-3e80. |
| O2 | holds | Right as stated, for start items only. Add y and "a, y, c" asks "a or c" even for silent a, c. |
| O3 | holds | Degree two is proved for any fixed actors. The "joined" part needs two unstated premises: no isolated item, and only the table's own items act, not their sums. |
| O4 | holds with a change | The theorem is right. But made things need not act: y acting is enough. The query is an `other` of 2^(k−1) questions, not one trace. It does not keep F9's prices. |
| O5 | holds with a change | Only if a turn adds its result and removes nothing. It fails under F18's own wording, "the target changes". |
| Register 1: "R1 is not a further operation … F18's turn supplies it" | holds with a change | No new operation is needed. But R1 is not supplied. It moves into the permission that y acts. T_y(c) = c + c(y)·y is F9's own "scaling an axis by an input-dependent bit". |
| Register 2: "The constant 1 is the comparison of two items that are other" | fails as worded | It is a constant bit, but not a trace question and not a query in F4's sense. It moves OF.1 into the view, and it needs a positive pair among the fixed items. |
| Register 3: "D6 still holds" | holds | Add: that y may act is part of that same law. |

**Most serious problem.** The register line on R1. Its premise is R1 in other words.
- F9 (`SPEC/F9/text.md:24`) defines the resource as "scaling an axis by an input-dependent bit (`p ↦ pA`)".
- The made thing O4 needs, T_y(c) = c + c(y)·y, is exactly that, with the axis y.
- Letting it act on another made thing is "a pairing's result fed back as a new reading" (`SPEC/F9/text.md:25`), which F9 calls "repeated use of R1".
- The algebra is real. What it shows is that R1 can be stated as a permission on turns: "the thing asked about may act". It does not show that R1 comes free.
- In the register's own quantum reading, that permission is the paid resource. And the construction does not keep F9's price of 1 for each `change`.

## 1. Rerun (checked)

- `Order.lean`: compiles in 7 s. `Made.lean`: compiles. No `sorry`, `native_decide`, `axiom`, `extern` or `implemented_by`. Every `#print axioms` shows only `[propext]`.
- `ask.py`, `chains.py`, `made.py`, `where.py`, `single.py`: same output as ORDER.md says. For example: 18,000 checks with 0 failures; 29 of 29 tables; 74 tables with full span; one pair "5 of 8, exact, all made things: 36".
- `chains.py` and `made_obl.py` rebuild `chains.obl`, `made_chain.obl` and `made_silent.obl` byte for byte. All three exit 0.
- My own controls:
  - y never acts, for every y, in `made_chain.obl`: exit 2.
  - one flipped bit in `chains.obl`: exit 2.
  - So both `.obl` files test what their comments say. The language runs the turns. Python only supplies which terms to build (and, in `chains.obl`, the formula's answers).
- **A control in `made_obl.py` tests nothing.**
  - `bad1.obl` ("y does not act") swaps `turn(turn(y15, c), d)` for `turn(c, d)`.
  - On the chain table, B(a+b+c+d, c) = B(b,c) + B(d,c) = 0. So T_y15(c) = c, the swap changes nothing, and `bad1` exits 0.
  - `bad2` is a real control (exit 2). Neither control is among the files under test or mentioned in ORDER.md.
- `obelisk-lang` runs on the stand-in core (framework README, caveat 1). The `.obl` results must be rerun on the real crate.

## 2. Does the Lean say what the English says?

- **O1.** `asks_step` and `fired_is_chains` say the answer is Σ a_j(y) + Σ_{i<j} N_ij a_i(y) a_j(y).
  - `chains` is defined by recursion: a chain to a either ends with the last act b, or does not use b. That recursion is exactly the parity of forward chains (hand).
  - `chains.py` counts the chains one by one and agrees (checked).
  - Any fixed actors are allowed. Readings need not be independent. Yes.
- **O2.** `other_asks_or`, `silent_asks_xor`, `change_is_order`. Yes.
- **O3.** `degree_two` shows that a 7-term sum (the third difference without the value at 0) vanishes for any word of fixed actors. `three_never` has dual-basis witnesses as hypotheses (B c_i x_j = δ_ij), which is what "independent" means. Yes.
- **O4.** `step` is the displayed identity, with u acting as written. `every_query_is_asked` covers `input | other | change`, which is F9's grammar **without the constant**. It holds for any V with the three laws. Yes.
- **O5.** `all_present` assumes `X u → X v → B u v → X (v+u)`, and X is a set, so nothing is ever removed. The English "performed and kept" leaves out that the **target** is kept too. That matters (see section 5).

## 3. Is the setting faithful to F20 to F22? (judged, with hand facts)

- **F21's shape.** F21 has Q_h(t) = view(ht), "Its probes are possible continuations" (`SPEC/F21/text.md:4,6`). F22's note asks for the converse "under an encoding of probes as continuations" (`SPEC/F22/text.md:15-16`). In ORDER, the probe y is not a continuation:
  - y is the starting thing, and also an actor inside the word.
  - The words depend on the query.
  - There is no fixed prefix h doing work; read as F21, h is the empty trace.
- **Several questions, not one.**
  - A product of k readings is the `other` of 2^(k−1) questions, one per made thing (Made.lean's recursion).
  - On one pair, a·b, a+ab and b+ab are never one question. Of 8 questions, single made things ask only 0, a, b, a+b and "a or b" (single.py exact count, checked; the five named by hand).
  - So even `change` alone needs an `other` across made things.
- **`other` does real work.**
  - By bilinearity, the `other` of the questions is "is y other to the sum of the made things". That sum is a profile (F7), but no turn makes it, and it is not present under O5's law.
  - So either the view must add up several comparisons, or the formulation must allow summing made things. Neither one is a trace.
  - Under O5's law all the made things are present in one history, but then the **view** must choose and sum a set of items that depends on the query.
- **Which reading of F22 does O4 settle?** Neither, as F22 words them.
  - The weak reading was already settled for every generated Boolean query, under an explicit law. Blueprint §07: "One fixed machine … can realize every generated Boolean query on X as a residual observation on encoded continuations" (`3-studies/obl-language/obl-blueprint-20261220/Blueprint.md:288-290`). For F4 queries it is settled in enactment-3e80 (`Proof.md:41,80`).
  - The strong reading is untouched. O5 assumes the law.
  - What O4 really is: a result about F9 and F17. Turns acting on the probe can compute every constant-free query.

## 4. "y may act", R1 and cost

**Is "y may act" in the definitions? No** (judged).
- F18 defines T_a for every a, but says "nothing so far says which turns may occur" (`SPEC/F18/text.md:22`).
- F12 puts R1 and the execution law in the same slot: "`[·,·]`, `*` with R1; **home of A1 (execution law) and A2 (selection)**" (`SPEC/F12/text.md:10`).
- So "y may act" is an 𝒜 permission. ORDER lists it as a premise, which is fair. But the register line then says F18 "supplies" R1.

**Made things never need to act. Only y does** (hand; also `Words.lean`, not run).
- For any x: c(y)·B(y,x) = B(y, T_c(T_y x)) ⊕ B(y, T_c x).
- This uses only self-silence, symmetry and additivity, the same laws as Made.lean.
- O4's step is this identity: by F19, T_(T_y c) = T_y T_c T_y, and a last act by y does not change B(y,·).
- More generally, by F19 every made actor is a word in start items and y. So every made thing is a word over start items and y, applied to a start item or to y.
- So Decision 2's "made things act" adds nothing. One premise is enough: **the thing asked about acts.**

**Is T_y(c) already a controlled placement? Yes.**
- T_y(c) − c = c(y)·y: the axis y, scaled by the input-dependent bit c(y).
- That is F9's R1 word for word, with A = y.
- Even T_c(y) = y + c(y)·c places a controlled operand. That is why start-only traces already get degree two.
- The reconciliation edition says the next step is a separate ability: "A machine that exposes a NAND readout once need not permit that output to control another placement. A feedback or recursive construction claim needs the latter capability." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-reconciliation-20261220/Repairs.md:17`).
- So the premise contains R1, stated as a turn.

**The register's quantum reading speaks against "no further resource"** (judged; ORDER cites F18's Clifford note only for O3).
- F18 says fixed turns are Clifford (`SPEC/F18/text.md:20`).
- D5: "`change` needs a Toffoli (non-Clifford …)" (`SPEC/D5/text.md:44`).
- F9: "Realizing it with input-dependent p,q is a controlled-phase (CZ/Toffoli-class) step" (`SPEC/F9/text.md:27`).
- A turn whose actor depends on the input is an input-controlled Clifford. In that reading, it is the paid step.

**F9's cost.**
- `other` costs 0 and `*` costs 1. "Cost 1 per `*` counts these uses" of R1 (`SPEC/F9/text.md:16,25`). By F11, distinct `*` nodes are counted.
- **O4 does not keep this** (hand, from Made.lean's recursion). Write m(input) = 2, m(other p q) = m(p) + m(q), m(change p q) = m(p)·m(q). Then |asked(change p q)| = m(p)·|asked q|. So:
  - a product of k readings (F9 cost k−1) needs 2^(k−1) made things and 2^(k−1) − 1 turns by made actors;
  - (a1+…+aj)·b (cost 1) needs 2j made things. An `other` inside the left side of a `change` is not free;
  - F11's carry `[a,[a,b]*[a,c]]` (cost 1) needs 9 made things.
- **Turns with y as actor** in O4's trees:
  - (k−1)·2^(k−2) of them as written (12 for k = 4 in `made_obl.py`), or k−1 if each T_y(c) is shared.
  - With sharing, every query whatever needs at most |S| acts by y. So acts by y do not measure cost at all.
- I did not check whether some cheaper construction exists.

**Can one trace with start items and one act by y go past degree two? Yes, to degree four** (hand).
- Take the table of `made_silent.obl` (a–b other, c–d other). The word a, b, y, c, d applied to y asks a + b + ab + αc + αd + αcd, where α = (1+a)(1+b).
- That contains abcd.
- In general, a word with m acts by y asks degree at most 2m+2. Each act by y adds the current question to y's coefficient (degree ≤ 2m after m acts); start acts then add one degree to the β's and one more to the question.
- So a product of k independent readings needs some word with at least ⌈k/2⌉ − 1 acts by y.
- `where.py` tried only "y turns a start item, the result turns another start item". The target there is a start item, which stays at degree two. So it missed this.

## 5. O1 to O5 attacked

- **O1. Holds.** Rerun, and the recursion read by hand. Premises: the actors are fixed items; B is self-silent, symmetric and additive.
- **O2. Holds**, for start items only. With y, "a, y, c" asks a + c + ac for silent a, c (hand).
- **O3. Holds, with premises made explicit.**
  - *Degree two:* proved in Lean for any fixed actors, sums included.
  - *Written proof, converse:* checked by hand. For a shortest chain p0…pk, every chain count is 1. The four intervals 0..k, 0..k−1, 1..k, 1..k−1 contain a pair i<j an even number of times, except for (0,k). It also works for k = 1. It needs no independence.
  - *Dependent readings:* "a chain is needed" fails only for an isolated item. Its reading is 0, so a·f = 0 is asked by the empty `other` even though f is joined to nothing. Smallest case: one pair plus an isolated item.
  - Otherwise it holds on every table (hand). Without a chain, the table splits into blocks. Every trace question is a function of one block's part of y, plus a function of the other's. a·c with a, c non-isolated in different blocks has a nonzero mixed difference, so it is not such a sum.
  - *Sums acting:* if a sum of start items may act, the claim fails. Smallest case: a–b and c–d with actor b+d. Then a, b+d, c is a shortest chain, so the four-interval identity asks a·c across the two parts.
  - So "only start items act" must mean the table's own items, not their sums. enactment-3e80: "Permission to use that sum as an actor is an additional assumption." (`Proof.md:9`).
- **O4. Holds with a change.**
  - Degenerate tables are covered (Lean, any V). If every start reading is 0, every query is 0 and the empty list asks it.
  - The construction covers only the constant-free grammar. Wherever every start reading is 0, every trace question is 0: B(y, T_v w) = B(y,w) + B(v,w)·B(y,v), by induction (hand; `never_one` in Words.lean, not run). So NOT, NAND, equality and the constant 1 are never asked on a probe set that contains such a probe, for example "nothing". That is the same limit F4 queries have (`SPEC/D5/text.md:37`).
  - So O4 does not give F17's completeness. F17 needs the constant, and lists four assumptions, not the two ORDER quotes: "finite X, finite S, constant 1 available, R1" (`SPEC/F17/text.md:17`).
- **O5. Holds only with "nothing is removed".**
  - F18 says "if they compare positively, it changes by a" (`SPEC/F18/text.md:6`). That is a law that replaces the target.
  - Smallest counterexample: one positive pair a, b. Under replacement, the present pair moves (a,b) → (a,a+b) → (b,a+b). At most two of the three made things a, b, a+b are ever present together.
  - O4's step needs u twice (T_c u and T_(T_y c) u). Under replacement, making one removes u. Turns are involutions, so u can be remade later. But then the `other` is taken across times, which needs a record.
  - "Kept" is reading I: "a performed trace is a new item" (framework `CHAIN.md:98`). It is not F18's own wording.

## 6. The constant 1 (judged, hand facts)

- In ORDER's own setting, no trace question "is y other to this made thing?" is the constant 1. Every one is 0 wherever every start reading is 0 (section 5). On probes that are only items, a constant can appear, but only where it already can for F4 queries (F4, F5).
- B(a,b) = 1 for two fixed items that are other is a constant **bit**. Using it as the query 1 needs a view that reports a comparison that does not involve y. That is a new kind of leaf. It is the choice D5 leaves open: "Supplied as a probe, or added to the grammar?" (`SPEC/D5/text.md:48`).
- Against the register:
  - F4: "**an additional assumption** under F1–F4" (`SPEC/F4/text.md:15`).
  - F5: "a global constant remains an assumption" (`SPEC/F5/text.md:17`).
  - F9: "globally still an assumption (OF.1)" (`SPEC/F9/text.md:26`).
  - F17: a load-bearing assumption (`SPEC/F17/text.md:12,17`).
  - The line does not discharge OF.1. It changes what "constant" means.
- **No positive pair.** F2 requires one in U (`SPEC/F2/text.md:9`). But if the fixed items in the formulation (F12's S) have none, then at y = 0 every comparison of any two made things is 0 (made things then lie in S ∪ {y}, all silent). So the constant 1 is not available at all.
- The framework leaves this to Billy: "whether the constant is primitive, as the language treats it, or derived … These are his calls." (`framework-20261223/NEXT.md:13`; also `chain-obl/README.md:51`).

## 7. Earlier work

**ORDER's own citations are accurate:**
- operand: `README.md:17,25`.
- port-holonomy: `Proof.md:72`. Its "or" is the first mark m_x(w) = OR_i B(x,a_i) (`Proof.md:32`). That is a different function from the trace question, and equal to it only for two acts.
- F9 note; F18 note.

**Missed:**
1. **Blueprint §07** already answers F22's weak reading for every generated Boolean query, `change` included, under an explicit law (`3-studies/obl-language/obl-blueprint-20261220/Blueprint.md:288-290`). The same file states R1: "Forming those controlled operands is R1. Bilinearity alone does not supply that ability." (`:62`).
2. **enactment-3e80** treats `change` for F22 by adding comparison vertices: "For paid change or any finite target bank T … d = rank([D; T]) − rank(D)" (`Proof.md:45`). It adds "This extension supplies extra comparisons, not a derivation of their physical availability." (`:49`).
3. **consciousness/activation** shows O4's mechanism in a small case:
   - a turn forms the controlled operand: "The first difference is $u=br$" (`README.md:44`);
   - a second turn feeds it back: "w=B(y,r)B(r,x+y)(x+y)=b(a+b)z" (`:47`);
   - "Two successive turn layers are necessary in the following circuit class." (`:52`).
4. **Repairs.md:17** (quoted in section 4): feeding a result back into a placement is a separate ability.
5. **framework** lists "Deriving R1" as open (`FRAMEWORK.md:188`).
6. **pnp-graph-turns** prices input-controlled turns in AND gates: "The cost counts two-input ANDs …" (`3-studies/computation/pnp-graph-turns/README.md:7-13`). That is the opposite direction (turns priced in products), and it agrees that input-dependent actors are the paid part.
7. **Branch `charming-lamport`**, `beal-pickup-20261223/rooted/Trace.obl:1`: "Performing a against b (positive) gives the trace t = turn(a,b), an item …". This is reading I in `.obl`, the "kept" premise of O5.

**Already there:**
- O1: in part. The firing bits in matrix form are in port-holonomy.
- O2: in part, as first-mark "or" (port-holonomy; `standing-cross-3e80/Report.md:60`).
- O3: the degree-two bound is F9's own note (`SPEC/F9/text.md:25`). The one-layer limit in a small case is in operand and activation. The "joined by a chain" form: not found.
- O4: in a small case in activation and operand. The general form: not found.
- O5: not found as such. It is one line, given reading I and the law "every positive comparison fires" (`CHAIN.md:96-102`).

I could not search the two branches with git after the shell was blocked. Branch reading is limited to what I read before.

## 8. Strongest version that holds

If the thing asked about, y, may act alongside the start items (made things need not act):
- Every query of F4/F9 without the constant is an `other` of finitely many questions "is y other to what the word w made of y?", w a word over start items and y. The step is c(y)·q_w = q_(w,y,c) ⊕ q_(w,c).
- A product of k readings uses 2^(k−1) words.
- On one pair, `change` already needs an `other` of two.
- A word with m acts by y asks degree at most 2m+2.
- Every such question is 0 wherever every start reading is 0.

This realizes F9's R1 by turns, once "y acts" is granted as an 𝒜 permission (F12). It does not remove R1. It does not keep F9's price. It is not Q_h for one trace with probes as continuations.

With start items only: degree two, and products exactly of items joined by a chain. This assumes no isolated items and only the table's own items acting.

## 9. Not checked

- `Words.lean` and `words.py` were written but not run.
- Larger tables and my own machine search, all blocked: whether ⌈k/2⌉ − 1 acts by y per word, or fewer than 2^(k−1) words, are enough; whether my 2m+2 bound is reached for m ≥ 2.
- The real `obelisk-core`.
- Exact wording of Billy's decision 2 in `deep-pass-20261222/STATE.md` on the branch. I quote only the framework's summary of it.
