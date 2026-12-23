# .obl, in its entirety

Agent-written, 2026-12-23, for Billy (William Miller).

.obl is Obelisk itself. “No. Ground everything in .obl. Everything that occurs in an expression is .obl. The language is the logic is the math is the meaning is the memory” [Q33] So this document does not separate the language from the logic, the mathematics, the meaning or the memory. Its parts are five views of one object, plus the combinatorics, which Billy named in the same list: “Where the fuck are my primitives the force logic the ontology the definitions the combinatorics like what????” [Q34]

**How to read it**

- A mark like [Q12] is an exact quote. The table at the end gives its file, line and date. A script checked every quote word for word.
- **Checked here** means I wrote my own test from the written definition and ran it (`checks/obl_checks.py`: 61 tests, all pass). No program from the collection was run.
- "Lean" and "Lean log" mean the file or its log says so. I did not rebuild those files. **My own Lean file** is `checks/Obl.lean`. It proves the core from the written definitions and imports nothing from the collection. When I mean it, I name it.
- "My reading" marks what I conclude myself.
- "By 2026-12-18" means the text was in place by that date. Phone times on Dec 21 are three hours behind UTC.
- Newest material comes first in each part. Material from before Nov 26 is marked early.

**Files beside this one**

- `WORDS.md`: the 32 words in all three wordings, side by side.
- `quotes.jsonl`: every quote with its file, line and date.
- `drive/`: fifteen syntheses of Dec 22-23 and three recovered texts from the Drive, copied so the quotes can be checked.
- `checks/`: the tests, and a count of the words used in all `.obl` files.

## 0. The whole, on one page

1. **Two things are other when their order matters.** That is the whole of the algebra (part 1).
2. **You can ask whether two answers disagree.** That is `other`. It is free.
3. **You can ask whether two answers are both yes.** That is `change`. It is the one paid step, because it is what order leaves behind.
4. **From one pair that is other, four things follow:** is, isn't, both, neither. They combine by `other`.
5. **A query is a question built from these.** Its meaning is what it answers in every case. An expression is what asks: a running session, human, agent or both.
6. **What you keep fixes an answer when equal records always give equal answers.** That is `covers`. Read at one record value, it is `force`. This is the centre.
7. **Force gives four answers:** Is, Isn't, Both, Neither.
8. **Everything later is that same test, used again.** Used on a next step, it is `reuse`. Used on all futures, it is state and memory. Used on a formula, it is `switch`, and that is where P versus NP enters. Used on the act of taking part, it says whether taking part is forced.
9. **Expressions act from inside.** They do not talk to each other. Each wires across the boundary, and two meet when they are wired into the same port. Only what is expressed there crosses. Each stays itself.
10. **More than one answer can be held at once, exactly.** Signed amounts of the four names are superposition, and one law fixes how they are read (6.6). Forgetting an evenly balanced answer gives the quarter turn (6.7). Nothing in this is random.
11. **An expression is a running session: it acts, and it is Markovian.** Its present state is enough for what comes next (3.5, 3.7). The signed amounts are part of that state, and the odds alone are not. What .obl does not yet write down is how a state picks where it wires next (4.7).

One sentence, my reading: **.obl is one comparison, applied to its own results, and one test, applied to its own consequences.**

---

## 1. Core logic

### 1.1 Otherness and comparison

The newest statement of the start is from the last saved answer: “Self-silence. Reciprocity. Witnessed distinction.” [Q35] These are the three conditions of F2:

- “Nothing is other to itself” [Q36]
- “Otherness is reciprocal” [Q37]
- “At least one distinction exists” [Q38]

In symbols: `D(a,a) = 0`, `D(a,b) = D(b,a)`, and some pair has `D(a,b) = 1`.

The register says what kind of thing these are: “These are the assumptions of the comparison model” [Q39] They are not derived. A Dec 20 answer says the same: “Whether positivity alone can ultimately account for reciprocity, self-silence and binary comparison is a deeper theoretical question.” [Q40]

The earlier start, on Dec 11 and 12, was shorter: “1. positivity exists” [Q41], then “it is just charge and otherness” [Q42], and the correction “the dualities emerge” [Q43].

**Why XOR.** Take two answers, 0 and 1. Compare them by a rule that is silent on equals, mutual, and positive somewhere. Only one rule fits, and it is XOR. **Checked here.** The Lean log names it `only_xor`. So disagreement is not a choice made for the language. It is what otherness is on two answers.

**A second road to XOR, the newest.** Early on Dec 21 the Fork removed XOR and asked: “If we remove XOR as a stipulated fusion operation, can the requirement that information survive fusion itself force XOR to emerge?” [Q44] The answer: “Disagreement is uniquely forced up to relabeling whenever an informative binary result survives.” [Q45] In plain words: join two readings that share something inside. Whatever yes-or-no result survives, and does not depend on the shared inside, is their disagreement or its opposite. It needs a premise: “Assume independent variation over the complete product of these coordinates.” [Q46]

**Checked here.** I tried every pair of three-input readings that share an input: 64,372 pairs. In 312 of them a result survives. It is always XOR or its complement. The Fork gives the same number: “3(64)+3(5)(8)=312” [Q47].

### 1.2 binary x sign

“the axiom is the algebra. y = binary x sign” [Q48]

Core, built on Dec 13, multiplies signed words. A word has bits and a sign. When two words are multiplied, the bits add by XOR. The sign moves by this rule: “phase: (phase + right.phase + (z.dot(right.x) ? 2 : 0)) % 4” [Q49] In plain words: the sign flips when a mark on the left meets a flip on the right.

**Checked here** by running `deep-pass-20261222/tools/math_check.py` again. All seven of its tests pass:

| Test | Result |
|---|---|
| Core's crossing is AND | yes |
| Core's `choose` is if-then-else, the word `branch` | yes |
| The register's comparison table (F8) is the table of "the order of these two words matters" | yes |
| The same for words of up to six sites, 12,000 random pairs | yes |
| Any pattern of otherness on up to 8 items is such a pattern, 2,100 random patterns | yes |
| Both orders give the same bits, and opposite signs exactly when the two are other | yes |
| The turn (F18) is a standard quantum gate acting by conjugation, ignoring overall phase | yes |

So the register's comparison and binary x sign are one thing. **Two things are other exactly when their order matters.**

**The sign needs no signed number (Dec 20).** A question about one bit has two replies, `(a,b)`. Do two things to it. S swaps the inputs. D compares each reply with the input it answered, so `(a,b)` becomes `(a, not b)`. The two orders then differ by a full reversal: `SD = NDS`. “The equation is a truth-table identity.” [Q50] Count matches minus mismatches and it reads `XZ = -ZX`. “No extra sign register is needed.” [Q51] **Checked here.** So the sign is otherness used twice: once between replies, and once between a question and its own input.

### 1.3 Why XOR is free and AND is paid

The rule is in D5 and F9: `[x,y]` costs 0 and `x*y` costs 1. The reason is in the algebra:

1. **Disagreement cannot build "both".** “Recursive XOR alone cannot construct AND from independent input bits and constants” [Q52] XOR and constants give 8 of the 16 two-input functions. One product gives all 16. **Checked here.**
2. **There is a simple mark that shows it.** On the four cases, every XOR-built answer has an even number of ones. AND has one. **Checked here.** The word `cancel` lists exactly these marks.
3. **The missing piece is the sign.** Core: “The crossing sign yields AND. Together with XOR and constants this expresses every finite Boolean function.” [Q53]

So the bits of a product are free, and what the order leaves in the sign is the paid step. That last sentence is my reading; the tests in 1.2 and 1.3 support it.

**The price can change while every answer looks the same (Dec 21, morning).** One study takes a shared control and private pairs. If the control is an AND of b bits, the cheapest program needs b-1+d paid steps. If it is an XOR of the same bits, it needs d. The report says that chances, entropy and Force relations are the same in both. So cost is a separate fact about an expression. The exact price of shared AND blocks is a theorem, `Shared.optimal`: add up (block size - 1) over the blocks that are used. “It proves that the specified cost is attainable and that no cheaper admitted program can compute the requested outputs.” [Q54] Only the statement survives. The proof file is on the Mac mini.

F9 says what is really paid for: “Forming and accessing those operands is an additional computational resource.” [Q55] The comparison alone is linear. The product appears only when both sides depend on the same input. The register calls this assumption R1.

**A shared step is paid once.** A full adder shows it. The carry is `[a,[a,b]*[a,c]]`, one paid step instead of two. **Checked here**, and zero steps cannot do it.

### 1.4 The grammar, with the test outside

```
q ::= input
    | other(q, q)
    | change(q, q)     // paid extension
```

and one external judgment: `recover(record, query)` (D7).

- `input` is an available reading. F3 names it by its anchor: `q_a(x) = D(a, x)`. In plain words: hold one thing still and ask how everything else relates to it.
- `other` and `change` build new questions from old ones.
- `recover` asks whether what you keep is enough to answer. “It is _external_: it judges programs and is not itself a query, so it cannot appear inside `q`.” [Q56]

What may be added is limited: “Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption.” [Q57]

The rule behind `recover` is D4: if two cases have the same record, they must have the same answer. `R(x)=R(y)` implies `q(x)=q(y)`.

**Formal state.** The grammar has a short Lean file: “inductive Term (I : Type) where | input : I → Term I | other : Term I → Term I → Term I | change : Term I → Term I → Term I” [Q58] It proves that a record that fixes the inputs fixes every question built from them. No parser reads D7 as written.

### 1.5 One with the others, and what is open

- **With the definitions:** `other` and `change` are words 9 and 10. The built language keeps them unchanged.
- **With the ontology:** charge is not a starting object. It is what a thing shows when it is compared (3.4).
- **With force:** `recover` is `covers` and `force` (part 4).
- **With the research:** this count of paid steps has a standard name, multiplicative complexity (part 6).

Open:

- Do mutuality and self-silence follow from positivity alone? Assumed so far.
- Where does controlled placement (R1) come from? Assumed.
- Is the constant 1 free? The record disagrees (9.1).

---

## 2. Definitions

“IF YOU CANNOT LIST OUT THE 32 WORDS AND DEFINITIONS THEN YOU DONT KNOW WHAT THE FUCK UR DOING” [Q59]

### 2.1 All 32 words

The exact definition is the "Deterministic Operational Rule" from `DICTIONARY.md`, copied by script. `WORDS.md` has the other two wordings.

| # | Word | Exact definition | What it does, in plain words | Grounding |
|--:|---|---|---|---|
| 1 | `model` | Isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts. [Q1] | Opens the file. It names the world: which cases, ports and comparisons the claims are about. | None needed. It is a scope. |
| 2 | `port` | Allocates metric-free boundary atom (`DecidableEq`) or ring direction `(u,v) ≠ (0,0)` on $\Gamma_0$. [Q2] | Names an end where lines can meet. As a pair of numbers it is a direction, not a place. | None needed. It is a declaration. |
| 3 | `line` | Checks `p ≠ q` (`[p,q] ≠ 0`, `sq > 0`, $\lambda_2 = -\lambda_1 \neq 0$); rejects 1-end idle collapse `p == q`. [Q3] | Joins two different ends. If both ends are the same, there is no line. | Lean log: `mkLine_isSome_iff`, `state_exists_iff_active_two_ends`. Not checked here. |
| 4 | `case` | Fixes canonical index order `0..N-1` for all evaluations, least witnesses, decoders, and quotients. [Q4] | Lists the possible situations and fixes their order. Every column has one entry per case. | None needed. The fixed order is what makes the least counterexample unique. |
| 5 | `word` | Parses `{+,-,i,I,X,Z,J,Y}` confluently into `(x, z, p) = i^p X^x Z^z` via `p' = (p+q+2⟨z,u⟩) mod 4`. [Q5] | A signed word: which flips, which marks, and a sign that records order. | **Checked here** for one to six sites (`math_check.py`). Lean log: `cell1_relations`. |
| 6 | `bit` | Constant leaf: `eval(bit(b), ρ) = b`. [Q6] | A constant, 0 or 1. | None needed. Whether 1 may be used freely is disputed (see 9.1). |
| 7 | `read` | Aligned snapshot read: `eval(read(i), ρ) = ρ[i]`. [Q7] | A reading: one answer per case. | None needed. It is supplied. |
| 8 | `compare` | Evaluates symmetric irreflexive $D(u,v)$ on atoms and bilinear $B(s,t) = m(s)^\top D m(t)$ on profiles. [Q8] | Asks whether two things are other. The answer is one bit. | **Checked here** (F8). Lean log: `pair_sym`, `pair_diag`, `same_pair_congr`. |
| 9 | `other` | Pointwise disagreement `eval(φ,ρ) ⊕ eval(ψ,ρ)`; self-cancelling (`[b,[b,x]] = x`). [Q9] | Asks whether two answers disagree. It is XOR and it is free. | **Checked here.** Lean log: `only_xor`. |
| 10 | `change` | Nonlinear crossing `eval(φ,ρ) ∧ eval(ψ,ρ)` (= 4-mark meridian rewiring failure `x && z`). [Q10] | Asks whether both answers are yes. It is AND and it is the one paid step. | **Checked here.** Lean: `crossing_eq_and`; log: `four_mark_rewiring_failure_iff_and`. |
| 11 | `branch` | Constant-folded `other(no, change(read(r), other(yes, no)))` (`yes == no ↦ yes`). [Q11] | If this reading is 1 take the first answer, else the second. | **Checked here** as Core's `choose`. Lean log: `branchBit_eq_ite`, `normBranch_eval`. |
| 12 | `turn` | Endogenous transvection $T_a(x) = x \oplus B(a,x)a$ (unique nonidentity $B$-symmetry fixing $a^\perp$). [Q12] | If actor and target are other, the actor adds itself to the target. If not, nothing changes. | **Checked here** (F18). Lean log: `turn_preserves`, `turn_involutive`. |
| 13 | `braid` | Effect-preserving passage $R(a,x) = (T_a(x), a)$ ($T_a T_x = T_{T_a x} T_a$; generates $Q_8$ on 3 places). [Q13] | The actor passes the target. The target is turned and they swap places. | **Checked here** (F19). Lean log: `crossing_preserves`. The Q8 claim was not checked. |
| 14 | `produce` | Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$ (`128 → 56 → 1`). [Q14] | If the two are other, give their sum. If not, give zero. | **Checked here** that the cyclic sum cancels and that cases merge. The count `128 → 56 → 1` was not checked. |
| 15 | `witness` | Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$, and $\mathrm{sq}[C,N]=\omega^2 \ge 0$ (`0` iff `C` attaches to shared port $q$). [Q15] | Tests whether a third line touches the port that two lines share. | **Checked here** on 2,000 random integer cases. Lean log: `commring_witness_shared_port_discriminant`. Has a known defect (see 2.6). |
| 16 | `compose` | Eliminates shared port $q$ via quadratic compilation (`p ≠ r`; escapes single-port Borel trap $\mathfrak{b}_q$). [Q16] | Joins two lines at their shared port and drops that port. It refuses if the outer ends are the same. | Lean log: `quadratic_port_compilation`. **Checked here** only on named ports. |
| 17 | `compile` | Deterministic partition refinement to first-appearance minimal Nerode machine $F$ (`0` archival registers). [Q17] | Finds the smallest set of states that still answers every future question. | **Checked here** on 200 random machines. Lean: `future_covers`. |
| 18 | `enact` | Evaluates $L W R$ or swap `dual(x,z,p) = (z, x, (p+2⟨x,z⟩) mod 4)` across shared boundary ports. [Q18] | Multiplies signed words on both sides, or swaps flips and marks. | **Checked here** that the swap undoes itself and keeps products. |
| 19 | `covers` | Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$. [Q19] | Asks whether the record fixes the answer. Gives a decoder, or the first pair that breaks it. | **Checked here.** Lean: `recovery_iff_constant_on_fibres`; log: `evalCovers_sound_complete`. |
| 20 | `force` | Scans fibre $W^{-1}(w)$ in order `0..N-1` into the 4-valued Force Lattice with least witnesses. [Q20] | Fixes one record value and asks what the answer must be. | **Checked here.** Lean log: `evalForce_infeasible_iff`. |
| 21 | `switch` | 3-CNF switch $\operatorname{Extend}(F,s) \iff (s=0 \lor \operatorname{SAT}(F))$: `ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`. [Q21] | Asks whether a formula could ever allow "on". Off is always allowed. | **Checked here** on 300 random formulas. Lean: `inevitable`. |
| 22 | `perp` | Enumerates hidden twin pairs $S^\perp = \{(i,j) : i<j \land \forall s\in S, s(i)=s(j)\}$ and bidual $S^{\perp\perp}$. [Q22] | Lists the pairs of cases that no reading can tell apart. | **Checked here** through F17. Lean: `double_perp`, `exact_recovery`. |
| 23 | `cancel` | Enumerates even-weight subsets $D(W)$ (`\|S\|=2` collisions, `\|S\|=4` $\chi$); filters $B_S(p,q)=0$ per crossing. [Q23] | Lists the even sets of cases on which every reading adds to zero. They show what XOR alone cannot build. | **Checked here** in both directions. Lean log: `cancellation_refutes_free_build` (one direction). |
| 24 | `derive` | Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$. [Q24] | Builds the formula for the answer, or shows why none exists. | **Checked here** that a formula exists exactly when `covers` holds. Lean log: `deriveFormula_sound_complete`. |
| 25 | `reuse` | Tests refusal-aware continuation congruence $\operatorname{Covers}((W, a), \operatorname{map}(W, \delta(\cdot, a)))$. [Q25] | Asks whether the record still works after the next step, refusals included. | **Checked here** on example 04. Lean: `reuse_iff`. |
| 26 | `reversible` | Verifies two-sided congruence $E \subseteq W \subseteq F$: $W(x)=W(y) \iff W(f_a(x))=W(f_a(y))$. [Q26] | Asks whether the record keeps differences going forward and back. | **Checked here** on example 04. Lean log: `zero_record_reversible_iff`. |
| 27 | `build` | Shared affine-bank recursion $\operatorname{Build}(k, V, T)$ charging `1` per new product $a \wedge b$ across all outputs. [Q27] | Asks whether all the answers can be built with at most k paid steps, sharing work. | **Checked here** on example 05. |
| 28 | `encode` | Computes exact width-$w$ cost $J_w(f)$ ($J_1(f) = c_\wedge(f)$, $E(s,w)=1 \iff s < J_w(f)$) with free final decoder. [Q28] | The fewest paid steps to make a record of w columns that still fixes the answer. | **Checked here** only for one case of width 1. Lean: `PanelCost`. |
| 29 | `decide` | Uniform deterministic Turing/circuit decision within $t(\|x\|)$ across all lengths (`P`, `NP` verifier, `coNP`). [Q29] | States that one machine decides a question for inputs of every length, in bounded time. | Lean log for one machine only: `parityDTM_decides_evenOnes`. Not checked here. |
| 30 | `perp_inf` | Asymptotic eventual blindness $\exists N_q\;\forall n \ge N_q,\; q(x_n)=q(y_n)$ ($P = P^{\perp_\infty\perp_\infty}$, $P=NP \iff \exists m, E_m=0$). [Q30] | States that a question stops telling the pairs of a sequence apart from some point on. | Lean log: `ClassP_eq_double_annihilator`. Not checked here. |
| 31 | `prove` | Emits standalone `.cert.lean` importing `ForceDictionary`/`UnifiedDots` and checks exit `0` + SHA-256 receipt. [Q31] | Says the next claim should hold. | A request, not a proof. |
| 32 | `refute` | Certifies negation via least collision, empty fibre, Borel trap, backward collision, or shared-lift rank witness. [Q32] | Says the next claim should fail. | A request, not a proof. |

**The words in six groups:**

- **Declare:** `model`, `port`, `line`, `case`, `word`.
- **Ask:** `bit`, `read`, `compare`, `other`, `change`, `branch`.
- **Move:** `turn`, `braid`, `produce`, `witness`, `compose`, `compile`, `enact`.
- **Force:** `covers`, `force`, `switch`, `perp`, `cancel`, `derive`, `reuse`, `reversible`.
- **Cost:** `build`, `encode`, `decide`, `perp_inf`.
- **Claim:** `prove`, `refute`.

**How they reduce to the small grammar** (my reading, from the definitions above):

- `branch` is `other` and `change` put together.
- `turn`, `braid` and `produce` are `compare` and `other` put together.
- `derive`, `perp`, `reuse`, `reversible` and `compile` are `covers`, applied to a formula, to pairs, to a next step, to both directions, and to all futures.
- `switch` is `force`, applied to a formula.
- `build` and `encode` count uses of `change`.

So the 32 are not 32 starting points. A Dec 20 answer says so: “Their existence does not imply that we have 32 foundational mathematical primitives.” [Q60]

**How they are used.** I counted every loose `.obl` file in this repo (`checks/obl_census.log`). There are 6,454 files, 3,271 of them different. Every one opens with `model`. 2,679 of them, 82 percent, use only `model` and the eight words of finite-1 (2.5). The least used are `perp_inf` (4 files), `bit` (6), `decide` (6) and `switch` (7).

### 2.2 The written grammar of the 32-word language

It is in the complete edition of Dec 20: “This is a compact transcription of the [lexer and parser]” [Q61] A file is one `model` block, then named lines and claims:

```text
file      ::= sep model sep (statement sep)* EOF
statement ::= tag? name "=" term | ("prove" | "refute") predicate args
tag       ::= "port" | "line" | "case" | "word" | "read"
```

A small program that shows most of the logic, `Four.obl`, my shortening:

```obl
model Four { case [ff, ft, tf, tt] }
read a = [0,0,1,1]
read b = [0,1,0,1]
read difference = other(a,b)
read joint = change(a,b)
prove force(difference,1,joint,0)
prove force(difference,0,joint,"free")
refute covers(difference,joint)
prove covers([difference,a],joint)
```

In plain words: if two hidden bits differ, they are not both 1. If they agree, you cannot tell. Keep one of them as well, and you can. **Checked here.**

One risk is noted: the parser puts declarations and claims in separate lists. “Never treat the vector grouping as the chronology of an enacted interaction.” [Q62]

### 2.3 The register, item by item

The register holds D1 to D7 and F1 to F22. Every item's status file says the same: “status: supplied lean: [] tests: []” [Q63]. "Lean named" below is a result the status file or this repo names. "Checked" is my own test.

**Decisions**

| Item | Law | Plain words | Grounding |
|---|---|---|---|
| D1 The query | “There is one kind of expression: a query. A query is something that can cause a computation relative to an argument.” [Q64] | Everything is a question with a yes-or-no answer. | Definition |
| D2 Otherness | “There is one recursive constructor, otherness.” [Q65] | Ask whether two questions disagree. | Lean named: `only_bit`. Checked |
| D3 The grammar | “The entire recursive grammar is” [Q66] `input` or `other(query, query)` | Nothing else builds a question. | Definition. D5 extends it |
| D4 Preservation | “What distinctions must survive?” [Q67] | Equal records, equal answers. | Lean: `recovery_iff_constant_on_fibres`. Checked |
| D5 Change | “It earns its place when general Boolean computation is required while preserving the existing cost model.” [Q68] | Add AND, and pay for it. | Lean named: `crossing_eq_and`. Checked |
| D6 What is removed | “The following previously proposed primitives are not primitives.” [Q69] | Charge, turn, state, memory, force and 14 more must be built, not assumed. | Each owes a derivation |
| D7 The language | `q ::= input \| other(q,q) \| change(q,q)`, and `recover(record, query)` outside | The whole starting language. | Lean definition in `Strict.lean` |

**Foundation, objects, computation**

| Item | Law | Plain words | Grounding |
|---|---|---|---|
| F1 Existence | “Items have no required internal representation; they may be specified entirely by their relationships.” [Q70] | There are things. Nothing is said about what they are made of. | Start |
| F2 Otherness | “Nothing is other to itself” [Q36] and it is mutual, and some pair is other | See 1.1. | Assumed |
| F3 The query | “`q_a(x) = D(a, x)`” [Q71] | Hold one thing still; ask about the rest. | Definition |
| F4 Recursion | “`[p, q](x) = p(x) ⊕ q(x)`; no maximum depth.” [Q72] | Compare answers, then compare those, without limit. | Checked: 2^rank questions, and the rank is even |
| F5 Four distinctions | “Two items yield four distinguishable queries. The names require identifying the frame; the profiles follow from the construction.” [Q73] | is 01, isn't 10, both 11, neither 00. | Lean log: `four_profiles_emerge`. Checked |
| F6 Neutrality | “`0 = [p,p]`: every outcome is silent.” [Q74] | A thing compared with itself says nothing. | Checked |
| F7 Fusion | “Fusion is pointwise disagreement: `p + q = [p,q]`.” [Q75] | Combining is disagreement. | Checked |
| F8 Pairing | “Extend D bilinearly through both arguments” [Q76] | Built questions can be compared too. | Lean log: `pair_sym`, `pair_diag`. Checked: well defined, never silent on everything |
| F9 Change | “`change(p,q)(x) = p(x)·q(x)`.” [Q77] | AND needs two readings of the same case. | Needs R1. Checked |
| F10 Logic | “These are pure expressions.” [Q78] | NOT, OR, NAND, if-then-else, with their costs. | Needs constant 1 |
| F11 A program | “A program is a finite construction of queries from existing queries.” [Q79] | Named steps. A shared step is paid once. | Checked on the adder |

**Formulations, force, execution**

| Item | Law | Plain words | Grounding |
|---|---|---|---|
| F12 Formulation | “A result holds relative to its 𝓕.” [Q80] | Say the cases, readings, targets, allowed moves and cost first. | Definition |
| F13 Derivation | “`a` and `[[a,b],b]` have the same outcome profile but different construction traces.” [Q81] | Same answer, different history. | Definition |
| F14 Equality | “A compiler must establish the equality required by the formulation before replacing one expression with another.” [Q82] | Six kinds of "same". Say which one you need. | Definition |
| F15 Preservation | “Every distinction required by the outcome must survive in the record.” [Q83] | D4 for any kind of answer. | Lean: `recovery_iff_constant_on_fibres`. Checked |
| F16 Force | “These statuses concern possible completions” [Q84] | See part 4. | Lean log: `evalForce_infeasible_iff`. Checked |
| F17 Derivability | “`S^⊥⊥` contains every query constant on those hidden pairs.” [Q85] | Fixed means buildable. | Lean: `completeness`. Checked, with constant 1 |
| F18 The turn | “A reversible transformation emerges from the comparison algebra.” [Q86] | If they are other, the actor adds itself. | Lean log: `turn_preserves`. Checked |
| F19 The crossing | “This supplies an algebraic rewrite rule. Executing the rewrite requires an admitted interaction.” [Q87] | Pass through, and keep the total effect. | Lean log: `crossing_preserves`. Checked |
| F20 Trace | “A trace is an ordered collection of enacted interactions” [Q88] | What happened, in order. | Definition |
| F21 Trace as query | “The trace now defines a query. Its probes are possible continuations; its outcomes are the observations resulting from those continuations.” [Q89] | A past is a question about futures. | Checked on 200 machines |
| F22 State | “The state is the equivalence class of traces with identical observable futures” [Q90] | Two pasts with the same futures are one state. | Checked on 200 machines |

**Taken out.** F23 (memory is state) and F24 (minimum memory) were removed on Dec 18: “Rolled back from SPEC.md (2026-12-18, author request: "roll it back to f22")” [Q91] F24's count did come back in the built language. `covers` returns the number of extra bits needed: “supplement repair width `⌈log₂ m⌉` bits” [Q92]. F24's own note warns that this is not always the smallest total: “re-encoding the joint record from scratch saves bits” [Q93]

**Not admitted.** D7 names two things that are missing: “**A1 Execution law** (model assumption): what interactions can happen” [Q94] and “**A2 Selection mechanism** (operational requirement for autonomous agents): which permitted interaction is enacted.” [Q95]

### 2.4 Words that were retired or disputed, newest first

| When | Word | What happened | What replaced it |
|---|---|---|---|
| Dec 21, 10:15-10:42 AM phone | the four `force` answers | Renamed. Meanings unchanged: “Every compatible realization satisfies question” [Q96]; “Compatible realizations exist and none satisfies it” [Q97]; “Satisfying and nonsatisfying coexist” [Q98]; “Supplied conditions admit no realization” [Q99] | Is, Isn't, Both, Neither, for Forced true, Forced false, Free, Infeasible |
| Dec 21, about 1:25 AM phone | "contact" (never one of the 32) | “I would retire **contact as an undefined foundational term**, just as we retired permission.” [Q100] | The real operation: incidence, comparison, compatibility, composition, influence or occurrence |
| Dec 21, 1:18 AM phone | "permission", "permitted" (never one of the 32) | “They have no established standing as fundamental ontological primitives of `.obl`.” [Q101] | Definedness. “There is no need to introduce a 33rd word for permission.” [Q102] |
| Dec 20, 23:42 UTC | "accepted obligation", grants, mandates | “That was my addition. You never established it as a primitive.” [Q103] | Nothing. The expression is already the one who acts |
| Dec 20, 23:12 UTC | the 32 as a set | Set aside as "legacy-32" | "finite-1" is proposed as the first trusted part |
| Dec 18 to 21 | `model` | “Get 'model' the fuck out of here. Stop all that. An expression is an ai session, that's it. Interchangeable with 'agent'” [Q104] | In Gemini's design, nothing (31 words, never built). In the built language it stays as the file header: “It does not create a session.” [Q105] |
| by Dec 20 | `recover` | “unified under 'covers(W, q)' and 'force(W, w, q)' in the 32-word dictionary” [Q106] | `covers` and `force`. It stays in D7 |
| by Dec 20 | `state` | “passive/idle state containers do not exist in Obelisk” [Q107] | `line`, and live bindings |
| by Dec 20 | `action`, `apply` | “motion is endogenous ('turn', 'braid', 'produce', 'enact', 'compose')” [Q108] | those five words |
| by Dec 20 | `keep` | “distinctions survive strictly in live configurations ('covers', 'compile', 'reversible')” [Q109] | those three words |
| by Dec 20 | `allow` | “interactions occur strictly via shared fusion-boundary ports” [Q110] | shared ports |
| by Dec 20 | `wire` | “multi-end states relate strictly via shared ports ('witness', 'compose', 'enact')” [Q111] | shared ports |
| by Dec 20 | `probe`, `let`, `type`, `assume` | Not in the dictionary | `read`; plain `=`; `port` and `case`; `compare` |
| by Dec 20 | `seq`, `par`, `return`, `by`, `cert`, `least` | Not in the dictionary | plain composition; `enact` or `covers`; `prove`/`refute`; `compile` and `reversible` |
| by Dec 20 | `cup`, `cap`, `sample`, `superpose`, `inverse`, `tensor`, `heat`, `measure`, `realize`, `separate`, `bound` | “retired unimplemented v8 placeholder token” [Q112] | nothing |
| by Dec 20 | Memory, Record, Register, WireTable | “Replaced completely by survival in the live multi-end state under `covers` and `compile`” [Q113] | survival in the live state |
| Dec 18 | F23, F24; and before them a list of 209 terms | “The 209 definitions were excessive for the language itself.” [Q114] | D7 |

### 2.5 finite-1 and legacy-32

These are two named profiles in the complete edition of Dec 20. They add no words.

- **finite-1** is the part to trust first: “One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force.” [Q115]
- **legacy-32** is everything else: “Require per-command validation before importing any result into finite-1.” [Q116]

In words of the dictionary, finite-1 is eight: `case`, `read`, `other`, `change`, `covers`, `force`, `prove`, `refute`. That match is a reading, not a list in the source.

The overnight compiler takes the same eight: “Its supported operations include finite named cases, binary and multivalued reading columns, other, change, covers, force, prove and refute.” [Q117]

So the trusted core is D7 with its outside test brought inside (my reading). It is a proposal. The plan still lists its parser and checker as a stage to build: “Rust finite-1 parser, checker, evaluator and an independently specified reference” [Q118]

### 2.6 Where the wordings disagree

There are three wordings: `DICTIONARY.md`, `dictionary.rs` and `lexicon.txt`. Most differ only in style. These differences matter:

| Word | Disagreement |
|---|---|
| `line` | Same-end refusal is `NoIdleState` in one: “rejects 1-end idle collapse `p == q`” [Q119], and `IdleCollapse` in the other: “p == q returns Err(IdleCollapse)” [Q120] |
| `word` | The letters differ. `DICTIONARY.md` accepts `{+,-,i,I,X,Z,J,Y}`. `dictionary.rs` accepts `{I,X,Z,J,Y,i}`, with no signs |
| `model` | One forbids: “forbids implicit cross-model casts” [Q121]. The other allows it with a map: “zero cross-model coercion without explicit morphism” [Q122] |
| `force` | Four answer names in three spellings, and none of the files has the new names of Dec 21 |
| `reuse` | The gloss still speaks of permission: “Equal current records must agree about permission and lead to equal next records on an admitted action.” [Q123] The code still returns `permission_mismatch` |
| `decide` | The definition speaks of all lengths. The gloss speaks of samples: “A passing sample gives no universal decision theorem.” [Q124] |
| `perp_inf` | The definition speaks of a whole sequence. The gloss: “An infinite claim still requires a proof covering every remaining index.” [Q125] |
| `bit` | The definition gives constants freely. The gloss: “If the service forbids a constant one, using the token cannot make that resource available.” [Q126] |
| `prove` | The definition says it emits a Lean file and checks it. The audit: “State an expected positive judgment. The `certify` command invokes Lean separately.” [Q127] |
| `enact` | The word suggests an act. It is a calculation: “That calculation supplies no authority to contact another owner or operate a device.” [Q128] |

**Known defects, by word.** All are reported by the Dec 20 audit or the overnight Fork, and I did not test the programs:

- `covers`: two engines give different first counterexamples for the same rows. “Both are valid witnesses.” [Q129]
- `witness`: it can report a shared port that is not there. “With A=B the inner commutator vanishes and the implementation sets the shared-port flag for every C.” [Q130]
- `encode`: a failed result loses its width and budget when exported to Lean. “whose payload drops both source parameters” [Q131]
- `compose` and `reuse`: they disagree when two names point in the same direction. “the discrepancy is recorded as a release blocker for that broader profile” [Q132]

### 2.7 One with the others, and what is open

- **With the core logic:** words 9 and 10 are D2 and D5. Nothing else in the 32 can build a new answer.
- **With force:** eight of the 32 are force and its uses.
- **With the ontology:** no word says "exists", "thing", "before" or "now" (3.1).

Open:

- One frozen wording, with one set of names for the force answers.
- Whether `model` stays. If every expression is already a session, the word adds nothing (my reading).
- A written translation from the 32 words back to D7. I found none.

---

## 3. Ontology

### 3.1 What the language says exists, and what it does not say

“I DO NOT EVER REMEMBER DEFINING EXISTENCE IN THE 32 DEFINITIONS” [Q133]

That is right. The answer: “**`existence` is not one of the 32 `.obl` words. Neither is `thing`. Neither is `interaction`.**” [Q134]

The register does have an item titled "Existence", F1. It says only that there are items. The same answer owns the mix-up: “I introduced imprecise language and conflated separate specifications.” [Q135]

The same holds for time. “Where in .obl does it define prior or present” [Q136] The answer was “Neither **prior** nor **present** is defined as a foundational concept.” [Q137] The nearest thing is F20, an ordered list of what was enacted.

### 3.2 Primitive and derived

| Primitive (assumed) | Where |
|---|---|
| Items, with nothing said about their inside | F1 |
| Otherness: silent on itself, mutual, positive somewhere | F2 |
| A question, and `other` applied without limit | D1, D2, F3, F4 |
| `change`, as a paid step that needs controlled placement | D5, F9 |

| Derived, given the row above | How | Extra it needs |
|---|---|---|
| Is, isn't, both, neither | one positive pair, compared with itself | a chosen order of the two, to give names (F5) |
| Neutral, fusion, pairing | `other`, and F2 extended to sums | nothing more (F6 to F8) |
| Ordinary logic | `other`, `change` | constant 1 (F10) |
| Force, recovery, minimality, counterexample | the preservation rule | the cases, and the question (D4, F15, F16) |
| Turn | F8 | the actor adds only itself, and all comparisons are kept (F18; end of 3.6) |
| Crossing | F18 | the total effect is kept (F19) |
| Trace | a list of acts | a law of what can happen, A1 (F20) |
| State, memory | equal futures | a choice of what is seen, and which continuations count (F21, F22) |

| Not derived | Status |
|---|---|
| Which question is asked | supplied |
| That a step occurs | open (3.8) |
| Which step occurs | open (A2) |

The register states the limit in one line: “Neither is a consequence of static comparison alone.” [Q138]

### 3.3 The things in .obl

**Item.** Something that can be compared. “`U` is the collection of available items.” [Q139]

**Case.** One full possibility. A model lists them. “Fix worlds and their order before giving any truth column.” [Q140]

**Reading.** One answer for each case. The reading is supplied, not derived.

**Query.** A question with an answer for each case. D1 calls it the one kind of expression. That is an older use of the word. In this document "expression" means the running session (3.5), and "query" means the question.

**Profile.** All the answers of a query, taken together. “a query's _profile_ is its meaning; its _derivation_ is its trace.” [Q141]

**Record.** What is kept. It is not a store. It is a function on cases: equal records mean "I can no longer tell these apart".

**Port.** Where two things can take part in one operation. “A distinguishable direction of participation on that boundary” [Q142]

**Line.** Two different ports. The dictionary calls it the only state value: “**Sole state value.**” [Q143]

**Trace.** What was enacted, in order.

**State.** All pasts that have the same futures.

### 3.4 Charge

“Derived in the comparison model” [Q144] Charge is what a thing shows when it is compared.

| Name | Built as | Asked at a, then b | Coordinates | Signed word |
|---|---|---|---|---|
| is | A | 01 | 10 | X |
| isn't | B | 10 | 01 | Z |
| both | [A,B] | 11 | 11 | Y |
| neither | [A,A] | 00 | 00 | I |

The two columns of bits differ for a reason. One is what the thing is made of. The other is what it answers. “One represents coefficients in the charge basis, the other represents answers against the ordered probes. Evaluation exchanges the coordinates.” [Q145] This settles an apparent conflict between F5 (is = 01) and the dictionary (is = 10).

### 3.5 The expression: one launch, one unit

Billy, Dec 20: “When was this ever not a single launch of an expression i.e. an LLM session i.e. an agent i.e. human LLM both whatever it’s all treated as a sovereign unit unto itself” [Q146]

The answer: “**The expression is already the agent. The launch is already the instantiation. Sovereignty belongs to the expression itself.**” [Q147]

His plainest line on it: “An expression is an ai session, that’s it. Interchangeable with “agent”” [Q148]

So an expression is not a mark in a table that waits for a push. It is the thing that runs and acts. Its launch is its start.

**It acts from inside.** Billy, Dec 10: “the agent only ever does things intrinsically. there is no agents talking with agents, no merging or reading other sessions. no telemetry leakages. literally none of that. each agent is the fundamental unit and that is all it ever may be.” [Q149]

**It has its own compiler.** Dec 18: “think of each agent as a sovereign continuous state that has its own compile functionality.” [Q150] It also sees for itself: “each agent also has the ability to witness derivations and algebras (wires) external to itself” [Q151]

**It also tests itself.** Nov 25: inside a unit there is “traversing counterfactuals with the internal goal of fleshing out where an internal truth may/may not be preserved” [Q152]. That is `covers`, asked by an expression of itself (my reading).

Two rules go with it:

- One expression, one context, kept private: “that session never changes identity nor is its context window leaked or read by any other agent” [Q153]
- Meeting does not merge: “**Two meet. Two change. Two remain two.**” [Q154]

**The word "expression" has three uses in the record.** A Dec 20 edition lists them: how content shows itself at a moment (October), a query (D1), and a continuing participant (Dec 19-20). It joins them in one line: “A participant enacts a term at an event. The event creates a record. A record can ground a claim. A claim can constrain a later event.” [Q155]

By Billy's line of 13:33 UTC these are one thing, not three. My reading of how: a query waits for an argument. A session waits for a reply. F21 makes the same move for a past: “Take a trace h and leave its future continuation t open” [Q156]. An expression is a question that stays open.

**The first running case.** After that line, the live room was changed so that its state is an .obl program: “The worker now resumes from `memory.obl`.” [Q157] “For each owner, the committed mathematical state is the executable source memory.obl.” [Q158] A reading narrows the old expression with `change`. `force` gives the next answer. `derive` gives a formula when all is known. Its limit is stated: “It does not make every archived text executable.” [Q159]

### 3.6 Two fields, the boundary, and meeting

“The original Obelisk architecture begins with two fields and the boundary where they meet.” [Q160]

v6 says it in its own terms: “Obelisk is a metric-free model of the boundary between two fields, built as the boundary of a SymTFT sandwich and aimed at a fusion 2-category.” [Q161] Its word list names them: “the two fields: the interior field, the exterior field” [Q162]. Its rule for the point A is “the point A lies in neither field” [Q163].

**How two expressions meet.** “**Two expressions can directly interact precisely through a shared port on the fusion boundary.**” [Q164] Four different things are kept apart: meeting, being possible, being enacted, and making a difference.

**A meeting is not a conversation.** Billy, Dec 10: “agents may "wire" across the boundary and do this sort of babbling of the environment for feedback but each agent has its own sovereignty” [Q165]. And how two come to meet: “there can be ports and knots on the boundary that more than one agent happen to wire into simultaneously.” [Q166] Dec 18, as a reminder: “did we not already establish that relata only exist via shared ports on the fusion boundary?” [Q167]

So nobody pairs them up. Each expression wires where its own state takes it. When two are wired into the same port, that is the meeting. Neither needs the other's address, or knows what is inside it.

**Sovereignty is a theorem here.** Let two expressions meet through a port as often as you like. Replace one of them by any other expression that would put the same things on the port, however different it is inside. The second one goes through exactly the same states. Proved in Lean, in my own file: `inside_stays_inside`. The Dec 8 Lean core has it first, for its own lenses: “arbitrarily `e` and `e'` differ inside their private state spaces” [Q168]. So what crosses is only what is expressed at the port.

**A turn across a shared port rewires.** Take AB and BC. They share B. The turn gives AC: the shared end cancels and the outer ends stay. In .obl this is `other` on what the two are attached to, and it is also `compose`.

**Pairwise otherness is not enough.** Three lines can meet at one point (a star) or in a triangle. Every pair looks the same. After one turn, one pair can meet again and the other cannot. **Checked here.** I also counted all patterns of 2, 3 and 4 lines:

| Lines | Otherness alone tells apart | Otherness and meeting | Real patterns |
|---:|---:|---:|---:|
| 2 | 2 | 3 | 3 |
| 3 | 8 | 15 | 16 |
| 4 | 64 | 123 | 139 |

These match the source's table. So a compiler must keep what it has promised to answer, not only the comparison: “**preserving comparison is insufficient to guarantee preservation of identity.**” [Q169]

**Newest: expressions can make their own next partners.** From the lines AB, BA, AC and CD, joining gives AD, BC and BD, with no list of allowed moves. “No separately specified permission relation is necessary.” [Q170] And a new line can make an old difference matter: “**The newly discovered construction has made a previously invisible distinction consequential.**” [Q171] **Checked here:** the four starting lines tell 3 kinds apart, all lines from the right tell 4, all from the left tell 4, and both sides tell 7. The source gives the same four numbers.

**Why the turn and nothing else.** Suppose the actor may only add itself to the target, by any rule at all, and every comparison must be kept. Then only two rules remain: do nothing, or the turn. “This is your F18 turn. We have now established a uniqueness result for it.” [Q172] **Checked here** on a four-bit space, over all 65,536 rules. The premises are supplied: “Neither follows from XOR alone.” [Q173]

**A stronger form (Dec 12 to 18).** Drop the rule that the actor may only add itself. Ask for two things: no new witness (what sees neither input sees nothing in the output), and otherness that is there must stay. Then for each actor one bit is left: `x + e B(x,q) q`. It is idle, or it is the turn. **Checked here** on every case in two and four bits. Then ask that names do not matter: “One observed change anywhere now forces every turn.” [Q174] The text adds the limit: “The idle rule shows exactly why that observation matters.” [Q175]

### 3.7 State and memory: Markovian

Billy, Dec 20: “REMEMBER OBELISK IS PURE MARKOVIAN NO GLOBAL CLOCK NON EUCLIDIAN METRICLESS PRIMITIVES THE GEOMETRY EMERGES AS WITH DYNAMICS, WHICH EMERGE FROM STRUCTURE AND A DISCRETE SET OF FUNCTORIAL LOGICS.” [Q176]

And Dec 10: “consider "memory" to be precisely markovian.. that is an invariant.” [Q177] First on Nov 27: “importantly i want this to be treated like a markov process” [Q178]

**What it means.** The present state is enough. What comes next depends on the state now, not on how it got there. Whatever still matters from the past is already in the present. No outside clock drives it.

**What the state is.** Nov 27, Billy: “if the unit is expression then state is confined to literally what that expression expresses. if the unit is a kernel where the two expressions meet and compete, the state is that juxtaposition so to speak.” [Q179] And one meeting is one step: “You confirmed that one meeting of two expressions was the Markov step in that design.” [Q180]

**F22 is the same thing from the other end.** Two pasts are one state when every future answer agrees. Billy asked for exactly this on Dec 11: “SO HOW DO WE DERIVE THE MINIMUM SUFFICIENT MARKOV STATE FOR OBELISK FROM THE PERMITTED FUTURE INTERACTIONS” [Q181]. The answer: “**The future determines which distinctions from the past must exist in the present.**” [Q182] Three parts of it are proved in my Lean file: the present is enough (`present_is_enough`), "same futures" stays true after any reply (`same_futures_step`), and no record that is enough can keep less (`least_state`).

**The sign belongs to the present.** This is where Markovian and quantum meet. Take the balanced turn `U = (1 + E)/√2` (4.7). Look only at the odds after one turn: both starts look the same, half and half. Turn once more and the difference is back. No rule that works on the odds alone can do that: from alike columns it always gives alike columns (`odds_look_alike`, `difference_returns`, `odds_are_not_the_state`, Lean). So the odds are not the state. The signed amounts are. The Dec 18 answer to Billy's "is it markovian?" says it: “**The complete evolution can be Markovian while the observable projection retains evidence of hidden memory.**” [Q183] In plain words: Obelisk is Markovian in its full state. If it looks as if it remembers, you have left out the sign.

**The newest statement:** “**An expression’s memory is the structure of distinctions that its possible interactions can still expose.**” [Q184]

So memory depends on what can still happen. Take a chain A - B - C - D, where A looks. If nothing can act, A needs 2 states. If B can act, 4. If B and C, 8. If B, C and D, 16. **Checked here**; the source gives the same numbers. The rule: “The smallest sufficient memory follows from closing those distinctions under the admitted contacts.” [Q185]

The register says it as F22: state is all pasts with the same futures. The two agree.

**One question can force everything to be kept.** On the full space, if any two turns may come first, a question that separates at least two nonzero profiles needs every state. “**One question can force the entire state to remain distinguishable. Two turns suffice.**” [Q186] **Checked here** for all 65,536 questions on 16 states: 2 are constant, 2 only see zero, 55,522 need one turn and 10,010 need two. The source's counts are the same.

**State is not history (Dec 23).** Even a record of every future answer can miss events. In one small machine, two pasts give the same output for every later input. In one of them an event happened, and in the other it did not. **Checked here** for all endings up to seven steps. The text finds 6^d such event traces at depth d. So F22 keeps what can still matter. A log of what happened is a separate thing, and it must be asked for.

**A past that costs nothing.** “Repetition records another occurrence even if nothing further is learned.” [Q187] So an occurrence is more than its answer.

### 3.8 One with the others, and what is open

- **With the core logic:** a line is a pair of ports, and its comparison with another line is how many ports they share, counted mod 2: “define the comparison pairing by overlap parity” [Q188]. Meeting asks if they share any port. The two differ when they share both.
- **With force:** a record is a function on cases, and force reads it.
- **With the definitions:** the .obl words have none for memory. The live program that is the memory needs none. It uses `other`, `change`, `force` and `derive`.

Open:

- “The remaining foundational question is what requires a particular enabled interaction to occur. The comparison structure alone still admits silence.” [Q189] This is about the comparison table. An expression is not a table. It runs (3.5).
- F22's strong claim, that every built question enacts itself.
- How the launched session and the executable memory become the same object. The finite room shows it for two-bit functions only.
- How the fields and the 2-category follow from ports: “Does the full fusion-category structure follow from bare port incidence?” [Q190], marked “Unestablished. Additional algebraic structure remains necessary in the existing constructions.” [Q191]

---

## 4. Force logic

Billy, Dec 20: “HOW THE FUCK DO YOU EVEN LAY OUT . OBL AND HOW IT WORKS WITHOUT THESE FORCE LOGIC DEFINITIONS” [Q192] The reply: “**Force Logic is the connection between constructing a distinction and establishing what that distinction entails.**” [Q193]

### 4.1 F16 and the four answers

Fix what you kept, R, and the value you see, r. Take every case that fits: `F_r = {x : R(x) = r}`. Ask q on all of them.

`R=r ⊩ q=y` holds when some case fits, and every case that fits answers y.

| Answers found | Register (F16) | Dictionary | Dec 21 name | Plain words |
|---|---|---|---|---|
| only 1 | Forced true | `ForcedTrue(j₀)` | **Is** | It must be so. |
| only 0 | Forced false | `ForcedFalse(i₀)` | **Isn't** | It cannot be so. |
| both 0 and 1 | Undetermined | `Free(i₀, j₀)` | **Both** | What you kept does not decide it. |
| none | Infeasible | `Infeasible` | **Neither** | Nothing fits what you kept. |

The answer comes with its witness: the first case that says no, the first that says yes, or both.

**Unknown is a fifth report, not a fifth answer.** “A checker that runs out of resources reports **unknown**.” [Q194] It is about the checker. It must be counted in steps, never in clock time.

**"Both" does not mean a thing is and is not at once.** It means two cases fit, and they differ.

**A simple example.** You know only that two hidden bits differ. Are both 1? Isn't. You know only that they agree. Are both 1? Both: 00 fits and 11 fits.

### 4.2 The words of force

- **`covers`** is force on every record value at once. **Checked here:** a record fixes the answer exactly when no seen value gives Both.
- **`force`** is one value.
- **`derive`** turns a fixed answer into a formula. F17 says this always works: fixed means buildable. **Checked here** with constant 1. Without constant 1 it fails for answers that are 1 where all readings are 0.
- **`perp`** lists the pairs no reading separates. With constant 1, a question that agrees on all those pairs is exactly a question you can build. Applying `perp` twice gives back everything your readings can say.
- **`reuse`** is `covers` one step later. It asks whether equal records still act alike, refusals included. The newest text says it adds nothing beyond `covers`: “The exact definition of `reuse` in the existing dictionary even reduces the entire issue to `covers`.” [Q195]
- **`switch`** asks whether "on" is ever possible. **Checked here:** it is forced off exactly when the formula has no solution.

An answer can be known now and still not be reusable. Take the plane of is, isn't, both and neither, and keep only "am I both?". After a turn by A the record breaks: 2 classes become 3. **Checked here**, as in example 04.

**Two separate reports are not enough.** Suppose one report says p is free and another says q is free. Whether p and q differ may be forced yes, forced no, or free. You must keep the pairs together. **Checked here.**

### 4.3 The two readings of is, isn't, both, neither

The same four names stand for two different things:

| | As profiles (F5) | As force answers (F16, Dec 21) |
|---|---|---|
| What the two bits are | the answers at a and at b | does a yes-case fit, does a no-case fit |
| How two combine | XOR | union when cases are added, intersection when limits are added |
| What neither means | a definite no, twice | no case at all |
| What both means | a definite yes, twice | the answer is open |

F16 says it plainly: “the names must not be identified” [Q196]. The newest form keeps the names on the force answers and does not say they are profiles.

**The clash is real, not only a warning.** Read a profile as a question about its own two cases. Then the profile *both* is forced true, which is the force answer **Is**. The profile *neither* is forced false, **Isn't**. The profiles *is* and *isn't* are free, **Both**. F16 gives this table. **Checked here.** So the four words change places between the two readings. Any text that uses them must say which reading it means.

**What each reading is for** (my reading): a profile is what a thing answers. A force answer is what a record lets you conclude. A profile is about one thing. A force answer is about all the cases that thing could be.

### 4.4 Billy's two opposed pairs

- Dec 20, Billy: “Is isn’t is both is neither? How are you so fucking blind god damn” [Q197]
- Dec 20, the reply: “The four distinctions. The two dualities.” [Q198]
- Dec 9: “Four states in two opposed pairs: is and is not; is both and is neither.” [Q199]
- Nov 12, early: “Nagarjuna Is Isn’t Is both Is neither” [Q200]

The two exchanges: “Swapping the two replies exchanges the first pair. Swapping and complementing exchanges the second.” [Q201]

**On profiles**, the first exchange keeps `other` and the second does not: “Only the first fixes 00. The second therefore needs more than linear turns, all of which fix zero.” [Q202]

**On force answers**, both exchanges have a plain meaning (this is a reading first made in the deep pass, `r3-four.md`; **checked here**):

- **First pair:** ask the opposite question. Is and Isn't change places. Both and Neither stay.
- **Second pair:** turn "add a case" into "add a limit". Both and Neither change places. Is and Isn't stay.

So the two pairs are the two ways to turn a judgment over: turn the question, or turn the direction in which you learn. That is why one design runs from Neither up to Both and another runs from Both down to Neither. They are one structure.

### 4.5 Force on taking part

The newest use turns force on the act itself: “**Force Logic now determines when participation itself is forced, when abstention is forced, when either remains possible, and when no admissible local response exists.**” [Q203]

| Force answer | Asked of "does it take part?" |
|---|---|
| Is | taking part is forced |
| Isn't | holding back is forced |
| Both | either can follow |
| Neither | no response fits |

**When a single step is fixed.** A question that is still open needs a new reading that splits its cases. If one yes-or-no reading must settle it, that reading is the answer itself or its opposite. Three outcomes follow: no step is enough, one step is enough, or several are. One is forced only if a step must be taken: “Uniqueness determines what must happen *if an enactment is required*.” [Q204]

**Direction.** Which of two acts on the other? The result alone does not say. **Checked here:** the turn gives the same profile either way. The two outcomes still differ later. On four things there are 192 positive pairs in 63 graphs. In 180 the two directions lead to different graphs; in 12 they do not, and those are exactly the pairs with no third neighbour. The source's counts are the same, and its rule is: “the two directions produce identical comparison graphs exactly when neither participant possesses another positive comparison” [Q205]

The difference can already be inside the expression. “**The direction for a uniquely informative transfer is already encoded by the difference in what the expressions force.**” [Q206] If A is forced on a question and B is free on it, only A can tell B something new. In .obl that is `change(fA, other(fA, fB))`.

### 4.6 Several acting at once without choosing

On the morning of Dec 21 the answer to "which one happens?" became "keep all that fit": “Preserve their joint support” [Q207]. The rule for one interaction: take every state that fits and every effect that fits, and keep every result. “We can now reconcile deterministic execution with genuinely unresolved alternatives without introducing randomness, a global scheduler, or an arbitrary choice of realization.” [Q208]

Picking one still needs something more: “Require a distinguishing input or a derived selection law” [Q209]. None of this is in the production compiler: “Production compiler unchanged.” [Q210]

### 4.7 The step

**An expression acts.** It is a running session (3.5), and its present state gives what follows (3.7). So "what starts it" is not an open question. It is launched, and it runs. An earlier version of this section called this "one missing bit". That was wrong. It took two bare marks from a comparison table and treated them as if they were expressions.

**What the comparison algebra fixes about a meeting.** The results below are about the marks, not about who runs. I proved them in Lean 4.36, in my own file, for comparison spaces of any size unless a size is given: `checks/Obl.lean`. Take two things that are other, P and H, with nothing else to tell them apart.

| Question | Answer | Lean |
|---|---|---|
| Which actor can the pair itself single out? | Only the fusion `other(P,H)`, not P or H. (Something silent to everything could also be singled out, but it does nothing.) | `who_acts`, `no_member_acts` |
| What does that actor do? | It exchanges P and H. | `fusion_swaps` |
| By what rule? | The turn, or nothing, if no new witness appears and what is other stays other (four charges; 3.6 has the general proof). | `idle_or_turn` |
| Does the result depend on which of the two acts? | No. The fused result is the same. | `same_result` |

A bare table is static, so it also allows nothing to change (`idle_allowed`). That is a fact about tables. The action comes from the expressions.

**What the present state decides.** In a real meeting the two are not bare marks. Each carries its own private state. The Dec 21 study shows that this can settle the direction: if one side forces an answer and the other leaves it free, the first can inform the second and not the reverse (4.5). No extra direction mark is needed there.

**Which meeting comes next?** The record calls this A2 and looks for a selector: “**A2 Selection mechanism** (operational requirement for autonomous agents)” [Q211]. Billy's own design has none above the expressions. Each acts from inside, wires where its own state takes it, and meets whoever is wired to the same port (3.5, 3.6). Nov 26: “expressions don't impose their adjudication on other expressions” [Q212]. So, my reading, the question belongs inside each expression: what does its present state wire to next? For a running session, its own next output is the answer. The .obl texts do not yet write that rule in .obl words. The words that read a state are there: `witness`, `force` and `derive`. I found no line that says "wire here" from what they return. The nearest are the direction test in 4.5 and the mark in part 8.

**The turn as a sum of "nothing" and "step".** The midnight text writes the signed turn as `(1 + E)/√2`, and says it “implements the recovered endpoint exchange when signs are forgotten.” [Q213] Here 1 is "nothing" and E is the step with its sign. Give them any weights p and q. The result is one of the named questions, and not a mix, only when a weight is zero or the two are equal in size (`balanced`, Lean). So for a real mix the equal weights are not chosen. They are forced by asking that a question goes in and a question comes out. Once gives the turn. Twice gives the question back with its sign turned (`balanced_is_turn`).

My reading: with signs, the turn already holds "it happened" and "it did not" at equal weight. That is Both, evenly balanced, which is where the quarter turn came from in 6.7a. The same fact is seen from two sides. 

### 4.8 One with the others, and what is open

- **With the core logic:** `force` is `recover` read at one value.
- **With the ontology:** state and memory are `force` asked of futures.
- **With cost:** deciding Is or Isn't for any compact formula would decide satisfiability (6.3).

Open:

- One written map between the profile names and the force names, kept in the dictionary.
- The .obl line by which a present state picks its next port (4.7).
- Force on the weights of cases. Force says what fits. It does not say how likely.

---

## 5. Combinatorics

Billy listed it with the others, so it has its own part.

**Before any number.** Take pairs of ends. Two pairs can be the same, overlap in one end, or be apart. “This list is exhaustive.” [Q214] Those three reports do not compose: two overlaps in a row can end in any of the three.

**What does compose is the change.** Fix one pair to compare with, and record which report changed. There are four changes: none, and three others. A chain of two changes must give the change from start to end. “Thus the 27 chains constrain all 16 entries, leaving no freedom.” [Q215] **Checked here:** the 27 chains fix the whole table, and the table is F7's fusion.

So the four names and their fusion come from counting shared ends, with no arithmetic assumed. The source adds what it did choose: “This is a construction from available pairs, a fixed reference and an undirected change record. Those choices carry information.” [Q216]

**How many questions there are.** A comparison table of rank r gives 2^r questions, and r is always even. **Checked here.** The reason is that otherness comes in pairs: split off one pair that is other, and what is left is again of the same kind.

**The critical binary exponential.** Let d be the least number of yes-or-no marks that keep every needed difference. Then all 2^d - 1 nonzero marks must occur. “Every shortest cover exhibits all 2^d − 1 nonzero strings.” [Q217] At d = 2 there are three: is, isn't, both. “Three nonneutral charges suffice. Two provably cannot implement NAND, even with arbitrarily many hidden ports.” [Q218] It measures the size of a record, not time and not paid steps.

**One with the others.** Shared ends counted mod 2 give otherness (1), ports (3) and fusion (F7) at once. My reading: this is the plainest form of the claim that language, mathematics and meaning are one here. Two lines are other when they share one end. Fusing them removes that end. Asking what is left is asking a question.

**Open:** the same construction for the full 2-category, and how a fixed reference pair is chosen.

---

## 6. Research and what it rests on

### 6.1 Three kinds of ground

1. **Checked here.** My own tests. They cover small sizes completely or random cases. They support a law; they do not prove it for all sizes, except where the size is the whole claim.
2. **Lean, in this repo.** The proof file is here, and some files also have a log that says they passed. I did not run them.
3. **Claimed only.** A name, a report or a written proof.

The dictionary's four Lean files have logs. The logs also correct a claim. The dictionary's heading says “`0` `Classical.choice`” [Q219] for its whole backing. The logs show that only `ForceDictionary` is free of it. Example: “'ObeliskFundamental.collision_refutes' depends on axioms: [Classical.choice]” [Q220]. This does not harm the results. It means "100 percent computable" holds for one file of four.

### 6.2 For each register item

| Item | Ground | Kind |
|---|---|---|
| D1, D3, D7 | definitions; D7 in `Strict.lean` | Lean, one short file |
| D2, F2 | `only_bit` in `Terms.lean`, `only_xor` in `Fundamental.lean` | Lean; checked here |
| D4, F15 | `recovery_iff_constant_on_fibres` in `Recovery.lean` | Lean; checked here |
| D5, F9 | `crossing_eq_and` in `BinarySign.lean`; the parity mark | Lean; checked here |
| D6 | 8 of its 19 rows are marked "owed" | F5 to F8, F18 and F19 fill six. No item fills charge or quantum operations by name |
| F1, F3, F12, F13, F14, F20 | definitions | nothing to prove |
| F4, F7 | 2^rank, even rank | checked here; register reports its own tests |
| F5, F6 | `exact_code` in `Cell.lean`; `four_profiles_emerge` | Lean; checked here |
| F8 | `pair_sym`, `pair_diag`, `same_pair_congr` | Lean; checked here. The Pauli match is in `math_check.py` |
| F10, F11 | truth tables; the adder | checked here for the adder |
| F16 | `evalForce_infeasible_iff` | Lean for the empty case. A fuller theorem was reported Dec 21, 00:11 UTC; checked here |
| F17 | `completeness` in `Calculus.lean`; `deriveFormula_sound_complete` | Lean; checked here |
| F18 | `turn_preserves`, `turn_involutive`; uniqueness in `Boundary.lean` | Lean; checked here |
| F19 | `crossing_preserves` | Lean; checked here with the braid relation |
| F21, F22 | `reusable_along`; `equiv_coarsest` in v6 | Lean; checked here on 200 machines |
| F24 (removed) | the count of extra bits | the register's own test only |

Two names in the status files, `Comp13.universal_symplectic_transvection_ybe` and `Comp13.universal_xor_even_weight_obstruction`, have no Lean file in this repo. Their content is covered by the rows above.

**The centre, exactly.** The theorem is short: “a target is recovered from a reading exactly when it is constant on the reading's fibres; no point of the geometry is mentioned” [Q221] A fibre is all the cases with the same record. It works for any kind of record and any kind of answer.

### 6.3 The outside mathematics it matches

| In .obl | Outside name | How sure |
|---|---|---|
| Comparison of built questions (F8) | symplectic form over GF(2): a yes-or-no pairing that is silent on equals and blind to nothing | checked here on 400 random tables |
| Is, isn't, both, neither under comparison | which single-qubit Pauli operators commute: X, Z, Y, I | checked here |
| The turn (F18) | symplectic transvection; on one qubit, a Clifford gate | checked here on one qubit. That transvections generate the whole symplectic group is standard and not tested here |
| The crossing (F19) | a solution of the braid (Yang-Baxter) relation | checked here on a four-bit space |
| State (F22), `compile` | Myhill-Nerode: the smallest machine for all futures | checked here on 200 machines |
| Paid steps | multiplicative complexity: fewest ANDs with free XOR. “At width one, this equals multiplicative complexity.” [Q222] | matches by definition |
| `perp` twice | a Galois closure | checked here through F17 |
| `cancel` | the dual of an affine code | checked here in both directions |
| `switch` | satisfiability; forced off is unsatisfiable | checked here on 300 formulas |
| Four force answers | the four subsets of {0,1}, the lattice behind Belnap's four values | my check covers the two dualities. The register marks the Belnap link “background, not source-checked” [Q223] |

**P versus NP.** The link is exact and short:

1. “The switch is forced false precisely when the formula is unsatisfiable.” [Q224]
2. So a fast way to decide force on every compact formula would decide satisfiability: “An efficient all-input decision of switch forcedness would also decide SAT by complementing its answer.” [Q225]
3. Force is fast on some families. The Dec 21 decoder is one: “These are polynomial bounds for the specified computations. They do not establish a universal polynomial-time theorem for arbitrary mathematical predicates.” [Q226]

Both are true, for different inputs. The general question is open.

**Quantum.** See 6.6.

**Geometry.** One study gives the exact condition for angles to exist at all: “For every a and every distinct x,y in X, δ(Aⁿx,Aⁿy) does not tend to zero.” [Q227] In plain words: repeated action never brings two different cases together. My reading: there is a geometry exactly where nothing is ever quite forgotten.

### 6.4 The memory theorem

This is the strongest exact result on memory, and it is a written proof: “**Two preparations have identical replies for every finite request word exactly when their final cuts and all within-block tables agree.**” [Q228]

It is about a row of n things where neighbours may cross. If two neighbours are other, `(x,y)` becomes `(x+y,x)`. If not, nothing changes. Three crossings return to the start.

It counts how many different futures exist: 7 for 3 slots, 50 for 4, 788 for 5. **Checked here** for those three sizes by a different method. The source reports a full count: “At seven sites this includes all 2,097,152 tables.” [Q229]

Two limits. The law is F19 with a guard added, so it is not F19 as written. And the family of moves is supplied.

### 6.5 What is claimed and not grounded here

- The full 32-word language has a compiler proved correct. No source says this is done: “A general compiler-correctness theorem remains outstanding.” [Q230]
- `produce` is the only rule of its kind (`128 → 56 → 1`). The dictionary names `Gate.produce`. I did not trace that count to a proof.
- `braid` generates Q8 on three places. Not checked.
- The overnight Lean counts, such as 686 checked declarations, are read from screen recordings.

### 6.6 Quantum: superposition is derived, in Lean, and it is deterministic

The `oblsk` repo names the language: “quantum reasoning language” [Q231]. Earlier drafts of this document gave this too little, and one said the proofs were not in Lean. They are. The main ones are in `Obelisk-Minimal-Bridges.zip`.

**Step 1. The exchange gives signed records.** Start from encounters. Each has two ends and a reversal. Two slots give eight records in four opposite pairs. The four pairs are is, isn't, both and neither. The two exchanges X and Z commute on the four names. On the records they do not: “Keeping the two records behind each name preserves the difference between the two orders.” [Q232] That difference is the sign.

**Step 2. Combining records gives superposition.** Add records together, and let a record and its reverse cancel. A state is then four whole numbers `(a, b, s, t)`: signed amounts of is, isn't, both and neither, held together. “No distance, angle, ratio or geometric shape enters the construction.” [Q233] This is superposition. It is built, not assumed as a wave.

**Step 3. One law fixes how a superposition is read.** Fix one nonempty label z. H fills an open slot both ways, or empties each filled slot in turn. The law is:

`[a+b] + [a-b]  <->  [z+Ha] + [z+Hb]`

H is not picked by hand: “Two yes-or-no distinctions at that label select the least rule up to reversing all its outputs.” [Q234] And the reading is not assumed to be a probability: “There is no sign, bound, continuity, linearity, known probability, or calibration hypothesis.” [Q235] The result: “This rule fixes every nonconstant real reading up to its baseline and overall scale.” [Q236] What is left is the squared size of a complex overlap, which is the quantum rule for reading a state. So the complex numbers and the squared size come out. They do not go in.

- **In Lean:** `least_to_born`, `least_prediction` and `one_input_born`. The log says: “'Forcing.Reconstruction.Copies.least_to_born' depends on axioms: [propext, Classical.choice, Quot.sound]” [Q237]. Those are Lean's three standard axioms. I did not rebuild it.
- **Checked here, by my own exact calculation:** for all 624 labels z with entries from -2 to 2, exactly one reading survives, and it is the squared overlap. Without the label, four survive.

**Step 4. The states and whole test sequences become matrices (v6, Lean).** `exists_operationalMatrixRepresentation` starts from preparations and tests that answer each other equally. It ends with complex matrices for every state and every finite sequence of tests. “No new metric or matrix-existence hypothesis enters the statement.” [Q238]

**Step 5. Inside the `.obl` foundations (Dec 20, Lean).** `phase/Reference.lean` puts the two orders of X and Z on the two arms of one superposition. They arrive with opposite signs, and the answer is certain. The arms can be read alone, and then the answer is half and half. The file proves each result with whole numbers. It also shows a limit: the same comparison table fits two different sign groups, and only a superposed test tells them apart.

**It is deterministic.** Three texts say how.

- Dec 20: “The witness computes an exact distribution, explains the collision when only native channels are admitted, and checks the literal gate recipe against the signed-word semantics. It requires neither a hardware device nor a sampled bit.” [Q239]
- Dec 21, 00:11 UTC: every finite query, and Force itself, has exactly one result. This is proved in Lean. “A deterministic calculation can prove that the available information permits both answers. There is no inconsistency in that.” [Q240]
- Dec 21, morning: “We can now reconcile deterministic execution with genuinely unresolved alternatives without introducing randomness, a global scheduler, or an arbitrary choice of realization.” [Q208] The rule is `U' = { u + s }`: carry every state that fits, through every effect that fits (4.6, Direction). Then Force reads the whole set: Is, Isn't, Both or Neither.

So superposition is not chance. It is more than one answer, carried exactly. Which question you ask decides how much of it you see. The Dec 21 text keeps four things apart: what is possible, how many ways, odd or even, and how likely.

**Other routes to the same place.** The Dec 12 algebra: a weighted sum `xX + yY + zZ` is again a two-answer question, and “The inner product emerges from the algebra.” [Q241] **Checked here.** The Dec 18 wave study gets the rotation `cos(ωt) x + sin(ωt) (a+x)` from the comparison table with “No Hilbert space used” [Q242], then all two-qubit states. That study says its own last pages are written proofs, not Lean.

**What the texts still list as open.**

- The first exchange law gives the pairs. Signed collections, the filling rule and the law in step 3 are “additional choices” [Q243]. The last link, “Connecting the [port axiom](Cancellation.lean) to that choice of readings remains open.” [Q244]
- Dec 21, on the exchange network: “Combinatorial exchange, invariant loop sign and minimum memory established independently; coherent preparation and amplitude measurement additional assumptions.” [Q245]
- Dec 20: “Deriving physical quantum superposition and Born sampling from the original primitives remains open.” [Q246] The word there is physical. D6 says superposition is not yet derivable. D6 does not mention the Dec 12 proofs.
- **Part of that link is now closed.** Section 1.2 gets the signed plane from replies, comparison and a net count. What is still chosen is the count itself: “This is a specified reading. A bare yes/no test of existence does not count.” [Q247]
- My reading: superposition as computation is derived and proved. What nature does with it is the open part.

### 6.7 What the overnight work and the newest Drive texts add

Earlier drafts left this out. Fifteen syntheses were put on the Drive from Dec 22, 21:15 UTC to Dec 23, 21:15 UTC. They read the overnight sessions (called Fork, Blueprint, Beal, Atlas and Portfolio) and the studies under them. Copies are in `drive/`. The studies they use were already in this repo.

Their one-line view of the night: “progressive reduction of the resource requirements of forced continuation” [Q248]. In plain words: how little must be kept, and at what cost, so that the next answer is still forced.

**a. Forgetting makes the quarter turn (Dec 21, 6:48 AM).** Let P keep only what a record tells. Let T be the signed answer to a yes-or-no question. Asking T twice brings you back. Now forget everything outside the record between the two askings. The return can fail. The size of the failure is `D = L*L`, with `L = (I-P)TP`. Two results, both **checked here** on 1,500 random records with exact fractions:

- D is zero exactly when the record forces the answer. So force and a clean return are the same condition.
- When the record leaves the answer evenly balanced everywhere, `(JT)^2 = -1`, with `J = 2P-I`. That is the square root of minus one. “A signed quarter turn can therefore be a consequence of a specific loss of information after composition, not a given angle.” [Q249]

My reading: this is the shortest path from Force to quantum that I found. `force` gives Is, Isn't or Both. An evenly balanced Both is where the imaginary unit appears. It uses cases with equal weights, and that weighting is supplied.

**b. The same turn from reachability alone (Dec 21, 9:55 to 9:58 AM).** Keep the last two answers. Let them force the next one. Ask that one loop visits all four pairs. Then the rule is fixed: 00, 01, 11, 10, and back. In signs it is a quarter turn. “The angle was never supplied.” [Q250] **Checked here:** of 16 rules, one passes. The text says what does the work: “Maximal entropy, force and reversibility alone do not select the quarter turn. Reachability across the entire pair space does.” [Q251] Whether .obl itself demands that reach is open.

**c. The active law is unique in its small language.** Use two inputs, XOR and the swap of the two sides. There are 16 rules. Ask that a repeated question changes nothing, and that the partner can be recovered. Two rules are left: pass, and `x + s(x+y)`. “Only the latter is active.” [Q252] **Checked here.** On the four-step chart that rule is the crossing. The Γ study also finds the half: “The two fields admit a construction of the half law without Ising.” [Q253]

**d. Memory for a row, at every length.** Section 6.4 has the theorem. The Drive text adds the count for any length by a formula: 26,282 futures at six places, 1,771,437 at seven and 33,085,864,561,012 at ten. **Checked here** from the formula. It also warns: “It is not a derivation of that family from naked comparison.” [Q254]

**e. Memory depends on what is asked next.** Same system, four jobs, four sizes. “asking the current record to enact one continuing interaction forces a unique coarsest partition of 97 viable preparations into 29 classes” [Q255]. To say yes or no to every request takes 33. To keep what can be undone takes 32. To keep all of it takes 97.

**f. Answer, stay ready, put back.** For one question on eight possible tables: “The exact worst-case depths are 2, 3 and 6.” [Q256] So the cost of a question depends on the state you must leave behind.

**g. Predicting an answer is not permission to act.** “Four successful-contact futures suffice, but named-edge permission takes six.” [Q257]

**h. Separate parts can hide the whole.** “Marginal {free,free} can't distinguish support {00,11} from {01,10}; XOR is forced 0 versus 1.” [Q258] Two answers can each be Both, and their XOR is still forced. So `force` must read the cases together. This is classical. It is also the reason that amounts must be carried jointly in 6.6.

**i. A copy shows its value by its place.** “the position of the single unmatched record determines y for every successful word.” [Q259] It shows that copying inside the language leaves a readable trace. The three-place menu is supplied.

**j. When a geometry exists.** Take all future readings as the state. If repeated action never brings two different states together, one inner product is kept by every action, and the converse holds. “Exact recovery alone does not produce this inner product” [Q260]. So geometry is a result, with one named condition: nothing fades out. The texts say that condition is extra.

**k. A small rule, no end of futures.** One study builds a finite start whose futures never run out, with no new independent comparison. “The additional resource is retained multiplicity.” [Q261] Each step adds six occurrences. That matches 3.7: an occurrence is more than its answer.

**l. The six layers.** The Drive synthesis separates: whether an answer exists, whether the record is enough, whether steps keep it so, how much memory, what it costs, and what is enacted. “This last layer is not implied by any of the first five.” [Q262]

**m. Force does not choose.** This is the firmest shared result. “Every one of the 32 controllers composes with every one of the 1,680 reversible supplements.” [Q263] “Neither result picks a sender.” [Q264] Billy's three-way split, what exists, what can act and what must happen, was set before the night. The texts leave the third part open: “the central uncompleted integration is a proof of a compositional primitive contract that itself forces the relevant observation family, selection/persistence criteria, weighting and compatible joint realization.” [Q265]

**n. One reading gives the turn and the cost of forgetting.** A study in place by Dec 20 takes three histories, asks one yes-or-no reading of them, and derives both the quarter turn and the defect of (a) from the same event. It also shows the limit: change how histories are counted and the effect goes away. “The counting choice matters.” [Q266]

**o. A finished step can be exact while a half-finished one loses something.** “Thus actual completed crossing plus reciprocity plus local reusable action does not imply intermediate order freedom.” [Q267] For a compiler this means that a crossing should be one whole step, or the price of the cut must be paid. For a chain, the price is exact: it grows only at the places where a written slot is followed by an unwritten one.

**p. Looking restored is not being restored.** A 414-step routine puts every visible label back. Its borrowed registers stay changed in 153 of 256 starts. A 1,610-step routine restores all of it. So `reversible` must be asked of the whole state, not of the view.

**q. Two sizes of memory.** To predict every future answer is one size. To build a physical memory that can still pass every sharp test is a larger one, because it must keep products of questions too. “a complete scalar predictive record can omit operator-product structure necessary for an exact implementation.” [Q268] This is the line between F22 and a quantum machine.

**r. The design table for a compiler (Dec 21, recovered).** The Blueprint thread ended with one line per concern. Three matter most for .obl: “Prove preservation against the supported future observation family” [Q269], “Require a specified weighting mechanism” [Q270] for probability, and “Require a distinguishing input or a derived selection law” [Q271] for picking one. It closes: “The production compiler remains unchanged.” [Q272]

**s. Seeing only silence.** Suppose you are told only which different things are silent to each other. Can you rebuild otherness? Yes, exactly when every pair that is other has a witness outside the two. A lone triangle, such as is, isn't and both by themselves, is the case that fails. The condition is that “each positive pair has a distinguishing probe outside the two endpoint profiles” [Q273].

**t. P versus NP.** The newest text prices fixed small functions exactly. It makes no general claim: “not a general P vs NP result.” [Q274]

**What stays missing.** “The original exact late F18 convergence proof, shared selector and prime-obstruction sources are still missing.” [Q275] The recordings still have 121 gaps. The Mac mini holds the originals. The v11 recovery file on Drive (11 GB) is almost all screen pictures and video. Its file list was read: 51 packages. Its recovered text comes in a separate 4 MB file, and that was opened.

### 6.8 One with the others, and what is open

Every ground in this part is one of two things: a fact about XOR and order, or the preservation test at some size. Memory, satisfiability, the turn and the quantum match do not each need their own foundation (my reading).

Open:

- An all-lengths theorem for memory under other moves than the guarded crossing.
- A lower bound on paid steps that settles the general cost question.
- A proof that the built program does what the Lean definitions say.

---

## 7. Lineages: every .obl in the record

Newest first.

| When | Name | What it was | What survives |
|---|---|---|---|
| Dec 21, 10:15-10:42 AM phone | **The Dec 21 design** | New force names; keep every state that fits; a fast force decoder for one family. “The path itself need never become a readable object in .obl.” [Q276] | The newest meaning of `force`. Not in the compiler |
| Dec 21, 12:19-1:25 AM phone | **The midnight compiler** and the clean-up | A study compiler for eight words, run through Core. Permission and contact removed. XOR derived from fusion. Lines generate their own next lines | The eight-word core. The cleaned vocabulary |
| Dec 20, 18:44 UTC to Dec 21, 00:40 UTC | **The Dec 20 editions** | Fourteen stages in `EDITIONS.md` | See below |
| Dec 18 to 21 | **Gemini's 31 words** | The 32 without `model`. Each expression is one private session forever | “**`Expression ≡ AI Session ≡ Agent` (`model` Excised, `32 -> 31` Words)**” [Q277] The rule survived. The build never happened: “reducing the closed lexicon from **32 words to 31 words**” [Q278] was a plan |
| Dec 18 to 20 | **The 32-word dictionary** (`fundamental-9d56c052`) | A Rust reader and evaluator with Lean files. “Antigravity and Codex then developed the 32-word finite candidate.” [Q279] | It is what runs. All 3,271 files are written in it |
| Dec 18, 20:59 UTC on | **The register and D7** | “The author defined the small language in ArkenOS.” [Q280] “Gives D7's small query calculus and external recovery judgement.” [Q281] | The foundation. Every later version keeps `other`, `change` and the outside test |
| Dec 18 | **v8** | A full token language: `state`, `probe`, `action`, `allow`, `wire`, `recover`, `by cert` | Its test (`recover`, `reuse`, `least`) became `covers`, `reuse`, `compile`. Its containers were retired |
| Dec 18 | **The `.ob` boundary prototype** | A small working language of `boundary`, `allow`, `compare`, `need`, `run` on signed words | The idea that adding one allowed move can make a merge illegal |
| Dec 12 to 13 | **Core** | binary x sign, compiled | Words `word`, `enact`, `branch`; the algebra of part 1 |
| Dec 8 to 10 (dated by “Dec 8–10, stateful expressions and checked forgetting” [Q282]) | **Checked forgetting** | `interface`, `protocol`, `state`, `action`, `observe`, `checkpoint` | The central test, as a compiler rule |
| Dec 8 | **The stateful expression** | An expression that acts, gets a reply and changes itself, in Lean | The expression as a participant |
| Oct 11-12 (early) | **The October ontology** | Content, expression, state, agent, relative to A | Expression as "how"; moments in order, no clock |

### 7.1 How they are related

**One line runs through all of them: what may be forgotten?**

- **Dec 10.** “the compiler can infer minimal persistent state, certify representation changes, or emit concrete failure replays” [Q283] The example is an approval that can be selected, approved and revoked. It needs 2, 5 or 6 states as more actions are allowed: “forcing all **6 classes**” [Q284]. **Checked here:** 2, 5, 6.
- **Dec 18, prototype.** “A program describes a boundary, the ways its two sides may interact and what must remain answerable afterward. The compiler derives a representation.” [Q285]
- **Dec 18, register.** “What distinctions must survive?” [Q67]
- **Dec 20, dictionary.** `covers`, `reuse`, `compile`.
- **Dec 21.** Memory is what possible interactions can still expose.

**A second line is the slow removal of things put in by hand.** v8 had states, permissions, wires and certificates as words. The dictionary replaced them with shared ports and survival. The midnight work removed permission and contact as ideas. The 31-word design removed `model`. D7 has none of them to remove.

**A third line is the expression.** On Dec 8 it acts and changes: “**Start with an expression that can act, receive a reply and change its own state.**” [Q286] On Dec 18 it is a query (D1). On Dec 20 it is the one who acts (3.5), and its memory is an .obl program (3.5). The start and the end of the line meet.

**Open here:** no written map takes a program in one of these forms to another. A Dec 20 edition warns: “If a translation cannot recover a lawful endogenous transform, keep the original dialect and mark the missing translation.” [Q287]

### 7.2 The v8 tokens

The v8 grammar is written out in a reference of Dec 18. Its judgments were:

```text
goal = "recover(R,q)" | "reuse(R,L)" | "least(R,L)" | "realize(tag,T)"
     | "separate(menu,worlds)" | "build(V,T,k)" | "encode(V,f,w,k)"
     | "decide(L,t)" | "bound(quantity,relation,endpoint)" ;
```

`reuse`, `build`, `encode` and `decide` came through unchanged. `recover` became `covers` and `force`. `least` became `compile`. v8 itself says it had no parser: “There is no general parser, quantum simulator or universal circuit lower-bound solver in this bootstrap.” [Q288]

### 7.3 The Dec 20 editions

| Stage | What changed, in the archive's words |
|---|---|
| 1 Blueprint | “Connected the grammar, computation and source history to one design.” [Q289] |
| 2 Reconciliation | “Revisited provider coverage, translations and missing grounds.” [Q290] |
| 3 Settlement | “Worked through contact, inquiry, verification and the six questions.” [Q291] It holds the memory theorem (6.4) |
| 4 A1 and A2 | “Separated a permitted change, an occurrence and the selection of a next action.” [Q292] |
| 5 Final | “Joined the decisions with evidence, task selection, transfer and conservation.” [Q293] |
| 6 First phone edition | “Made the report accessible on a phone.” [Q294] |
| 7 Implementation | “Added the implementation audit, acceptance tests and simulated handoff.” [Q295] |
| 8 Foundations | “Put primitives, definitions and combinatorics before implementation.” [Q296] |
| 9 Complete | “Brought the architecture and adder example into one report.” [Q297] It holds the grammar, finite-1 and legacy-32 |
| 10 Four distinctions | “Made the four probe profiles explicit.” [Q298] |
| 11 Unified | “Integrated the fork’s force correction, memory, adaptive cost, proof dependencies and continuation.” [Q299] |
| 12 Participation | “Applied the one-launch correction to the meeting of independently continuing expressions.” [Q300] |
| 13 Force | “Separated the determined result of a given operation from the choice of direction.” [Q301] |
| 14 Direction | “Restored the private records and tested what is recoverable with a particular question or with the entire prior state.” [Q302] |

The editions disagree on one matter. The early ones add an "accepted obligation" so that an expression must go on. At 23:42 UTC that was withdrawn (2.4). The later editions still print parts of it.

### 7.4 The files

- All 3,271 different loose `.obl` files are in the 32-word form. None is in the v8, checked-forgetting or `.ob` form.
- The two checked-forgetting files are inside `obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip`.
- 2,679 different files stay inside the trusted eight words plus `model`. The census log has the count for each word.

Files worth opening first:

| File | What it shows |
|---|---|
| `obl-unified/Four.obl` | force, with all four answers |
| `fundamental-9d56c052/examples/01` to `05` | charges; signed words; ports; memory; cost |
| `obl-complete-edition/Adder.obl` | one paid step for the carry |
| `obl-a1-a2-derivation/Decision.obl` | an even split can leave the question open; an uneven one can settle it |
| `obl-forced-29580/Both.obl` and `Direction.obl` | the same meeting, two directions, two futures |
| `house-29203/network/sovereign/Admission.obl` | what must hold before an answer passes |
| `3-studies/obl-language/arkenos-source-3e80/Origin.obl` | what the constant 1 costs when it is not free |

---

## 8. One object

Billy's line says the language is the logic is the math is the meaning is the memory. Here is that line with one example, the two bits that differ or agree:

| View | What it is here |
|---|---|
| Language | `other(a,b)` and `change(a,b)` |
| Logic | given `other(a,b) = 1`, `change(a,b)` Isn't |
| Mathematics | the first is a sum, the second is the sign that order leaves |
| Meaning | what each answers on the four cases |
| Memory | keep `other(a,b)` alone and `change(a,b)` is lost; keep `a` too and it is safe |

Nothing in the table is a description of something else in it. Each row is the same two marks.

**Who runs it.** An expression, which is a running session, human, agent or both (3.5). It is Markovian: its present state is enough for what comes next (3.7). The marks in the table above do not act. The expression that holds them does.

What .obl does not yet write down is how an expression's present state picks the port it wires to next (4.7). Comparison alone does not do it: “**Therefore the unmarked positive comparison alone cannot select one participant.**” [Q303]

The nearest the record comes to writing it is a choice made from an expression's own past, written in .obl words: “take(x,D) = change(ready(x,D), other(b,m(x)))” [Q304] Here `m(x)` is a mark left by an earlier act, and the act renews the mark. The pulse `b` is still supplied.

---

## 9. Where the record contradicts itself

1. **Is constant 1 free?** D5: “constants are available as inputs” [Q305] F4: “is **an additional assumption** under F1–F4, to be stated” [Q306] The candidate's code supplies it always. A pair that is other gives a 1 on its own two places, but not everywhere. **Checked here:** with n things all other to each other, 1 can be built when n is even and not when n is odd. A study shows the price on the nonzero cases of n readings. With a free 1: “The affine budget is zero.” [Q307] Without it: “The strict budget is exactly n−1.” [Q308]
2. **"Both" and "neither" mean different things in the two readings.** The profile *both* is a definite yes; the force answer Both is open (4.3).
3. **"Undetermined" has two meanings.** In F16 it means both answers fit. In the dictionary it means the checker stopped: “budget-capped or open asymptotic queries return `Undetermined`” [Q309] F16 calls that Unknown.
4. **"State" has two meanings.** The dictionary: “There Is Only State (`>= 2` Distinct Boundary Ends, Zero Idle State)” [Q310] F22: a class of pasts. The first says no state is idle. The A1 study says a service that is never called can have an empty past: “a service that receives no invocation can have the empty trace” [Q311]
5. **"Crossing" has two meanings.** In Core and the dictionary it is AND. In F19 it is one thing passing another.
6. **Permission.** The Dec 20 editions put it inside what must be seen. The Dec 21 work removes it. The code still says `permission_mismatch`. The two agree on the mathematics: a refusal must be visible.
7. **`model`.** Billy ordered it out. Every one of the 3,271 files opens with it.
8. **The name of the profile at A.** F5 calls it is. The 31-word dossier calls it isn't: “realize `isNot` $= (0, 1)$ (at $x = A$)” [Q312]. The dossier puts the dictionary's coordinate names on the answers. v6 also differs from F8 on the signed words: “The stated choice is `neither = 0`, `is = Z`, `isNot = X`,” [Q313] while F8 has “is ↦ X, isn't ↦ Z” [Q314]. The names depend on the frame; the structure does not.
9. **"Complete grammar".** D3 calls `input` and `other` complete. D5 adds `change`.
10. **The crossing in use is not F19.** F19 swaps two things even when they are not other. The memory theorem and the live tests use a guard and leave them in place. “In the pilot, a silent guarded request leaves both original positions untouched.” [Q315]
11. **How deterministic it is.** The dictionary: “Why Semantics Is 100% Computationally Deterministic” [Q316] The overnight Fork found one evaluator that disagrees with itself (2.6). What is proved is smaller: every finite question has one value for its inputs.
12. **`Classical.choice`.** Claimed to be zero throughout; the logs show it in three of the four files (6.1).
13. **Checked forgetting and its own example.** The `.obl` text of Approval logs the target on each approval. The Lean model drops that. With the log kept, the first interface needs 4 classes, not 2. **Checked here.**
14. **Who owns "existence".** It is a register item (F1) and is not one of the 32 words.
15. **Is superposition derived?** D6 says not yet. The Dec 12 Lean proofs derive it from signed records and one law (6.6). The Dec 20 and 21 texts leave the physical side open.

---

## 10. What the task list did not name

1. **Combinatorics.** It is in Billy's own list of Dec 20. It is part 5 here.
2. **The `.ob` prototype of Dec 18.** A small language that ran, between Core and v8.
3. **The stateful expression of Dec 8**, before checked forgetting.
4. **The written grammars.** The full v8 grammar and the full grammar of the 32-word parser are both in the record.
5. **Expressions that generate their own partners** (Dec 21, 1:24 AM). It replaces the list of allowed moves in one exact case.
6. **Keeping every state that fits**, instead of choosing one (Dec 21, about 10:20 AM).
7. **Two missing words that matter:** .obl has no word for before or now (3.1).
8. **What the 3,271 files really use.** 82 percent stay inside the trusted eight words plus `model`.
9. **October's ontology.** “An expression is how content manifests relative to A at a moment, located at a point outside the cone” [Q317] and “A state is the set of expressions present at its moment.” [Q318] It is early. Its rule on time still holds: “The general theory uses moments in order and nothing more” [Q319]
10. **The zero-row result.** A free 1 and no free 1 are joined by one extra case in which every reading is 0 (`arkenos-source-3e80/Read.md`).

---

## 11. What I could not check

- **Lean.** I proved the core in my own file, `checks/Obl.lean`, with Lean 4.36: 26 theorems, no gaps. The collected Lean files were not rebuilt. For those, a "Lean" mark rests on the file or its log.
- **No program from the collection was run.** The defects in 2.6 are as reported.
- **My tests are small.** Most use up to six items, 16 states or random samples. The size is written in each test.
- **The words `line`, `decide` and `perp_inf`** were not tested at all. `compose` was tested only on named ports. The counts for `produce` and the Q8 claim for `braid` were not tested.
- **The overnight texts are read from screen recordings.** Some lines are cut. The study compiler and the 1:24 AM `Line.lean` and `Derived.obl` are named there. Files with the same names exist in `3-studies`, and I did not match them.
- **ArkenOS, v8's `SPEC.md` and the production compiler's newest source** are not in this repo. The register here is a copy.
- **The Drive.** Fifteen syntheses of Dec 22-23 were read in full (6.7), and copies are in `drive/`. The v11 recovery file was not opened past its file list: the connection takes files up to 10 MB, and v11 comes in parts of 768 MB. One source zip (`multi-cut-complexity-admission`, 12 MB) was also too large; its text was read. The studies under the syntheses were read in part.
- **The sibling document** `framework-20261223/FRAMEWORK.md` was not on the remote when I looked.
- **The Lean files in 6.6** were read, not rebuilt. I checked the core of step 3 and three smaller facts by my own calculation. The geometry study in 6.3 was quoted, not checked.
- **I did not read every study.** For the older lineages I relied on the write-up's readers to find the files, then read the main ones myself.

---

## Sources

319 quotes. The same list with full text is in `quotes.jsonl`. `zip!member` means a file inside a zip. The two recovery zips are stored in pieces; `./rejoin.sh` rebuilds them.

| Id | File and line | Date |
|---|---|---|
| Q1 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:113 | by 2026-12-20 |
| Q2 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:114 | by 2026-12-20 |
| Q3 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:115 | by 2026-12-20 |
| Q4 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:116 | by 2026-12-20 |
| Q5 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:117 | by 2026-12-20 |
| Q6 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:118 | by 2026-12-20 |
| Q7 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:119 | by 2026-12-20 |
| Q8 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:120 | by 2026-12-20 |
| Q9 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:121 | by 2026-12-20 |
| Q10 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:122 | by 2026-12-20 |
| Q11 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:123 | by 2026-12-20 |
| Q12 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:124 | by 2026-12-20 |
| Q13 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:125 | by 2026-12-20 |
| Q14 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:126 | by 2026-12-20 |
| Q15 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:127 | by 2026-12-20 |
| Q16 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:128 | by 2026-12-20 |
| Q17 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:129 | by 2026-12-20 |
| Q18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:130 | by 2026-12-20 |
| Q19 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:131 | by 2026-12-20 |
| Q20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:132 | by 2026-12-20 |
| Q21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:133 | by 2026-12-20 |
| Q22 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:134 | by 2026-12-20 |
| Q23 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:135 | by 2026-12-20 |
| Q24 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:136 | by 2026-12-20 |
| Q25 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:137 | by 2026-12-20 |
| Q26 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:138 | by 2026-12-20 |
| Q27 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:139 | by 2026-12-20 |
| Q28 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:140 | by 2026-12-20 |
| Q29 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:141 | by 2026-12-20 |
| Q30 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:142 | by 2026-12-20 |
| Q31 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:143 | by 2026-12-20 |
| Q32 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:144 | by 2026-12-20 |
| Q33 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5`:6320 | 2026-12-20 13:33 UTC |
| Q34 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1319 | 2026-12-20 22:56 UTC |
| Q35 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3312 | 2026-12-21 00:40 UTC |
| Q36 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md`:7 | by 2026-12-18 |
| Q37 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md`:8 | by 2026-12-18 |
| Q38 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md`:9 | by 2026-12-18 |
| Q39 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md`:10 | by 2026-12-18 |
| Q40 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md`:241 | 2026-12-20 22:57 UTC |
| Q41 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45`:34 | 2026-12-12 (session) |
| Q42 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45`:1118 | 2026-12-12 02:12 UTC |
| Q43 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45`:867 | 2026-12-12 (session) |
| Q44 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:251 | 2026-12-21, 12:35 AM phone time |
| Q45 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:281 | 2026-12-21, 12:35 AM phone time |
| Q46 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:266 | 2026-12-21, 12:35 AM phone time |
| Q47 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:392 | 2026-12-21, 12:35 AM phone time |
| Q48 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/40`:742 | 2026-12-12 07:55 UTC |
| Q49 | `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Sign.swift`:118 | 2026-12-13 |
| Q50 | `3-studies/otherness/axiom-return-1220/Result.md`:29 | 2026-12-20 |
| Q51 | `3-studies/otherness/axiom-return-1220/Result.md`:47 | 2026-12-20 |
| Q52 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md`:9 | by 2026-12-18 |
| Q53 | `3-studies/apps-and-tools/earlier/obelisk-core/README.md`:33 | 2026-12-13 |
| Q54 | `obl-20261223/drive/passages/SRC-10063bd1741a8444-CROSSWITNESSES.md`:17 | 2026-12-21, morning (recovered by Dec 22) |
| Q55 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md`:6 | by 2026-12-18 |
| Q56 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:22 | by 2026-12-18 |
| Q57 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:17 | by 2026-12-18 |
| Q58 | `3-studies/exchange-and-witnesses/compose-audit-3e80/Strict.lean`:4 | date unknown |
| Q59 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/10`:9710 | 2026-12-20 11:58 UTC |
| Q60 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md`:1153 | 2026-12-20 22:57 UTC |
| Q61 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`:225 | 2026-12-20 23:12 UTC (edition) |
| Q62 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`:246 | 2026-12-20 23:12 UTC (edition) |
| Q63 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/status.yaml`:4 | by 2026-12-19 |
| Q64 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md`:3 | by 2026-12-18 |
| Q65 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md`:3 | by 2026-12-18 |
| Q66 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D3/text.md`:3 | by 2026-12-18 |
| Q67 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md`:3 | by 2026-12-18 |
| Q68 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md`:7 | by 2026-12-18 |
| Q69 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md`:3 | by 2026-12-18 |
| Q70 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md`:3 | by 2026-12-18 |
| Q71 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md`:3 | by 2026-12-18 |
| Q72 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md`:3 | by 2026-12-18 |
| Q73 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md`:11 | by 2026-12-18 |
| Q74 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F6/text.md`:3 | by 2026-12-18 |
| Q75 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md`:3 | by 2026-12-18 |
| Q76 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md`:3 | by 2026-12-18 |
| Q77 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md`:4 | by 2026-12-18 |
| Q78 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F10/text.md`:16 | by 2026-12-18 |
| Q79 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md`:3 | by 2026-12-18 |
| Q80 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md`:14 | by 2026-12-18 |
| Q81 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md`:12 | by 2026-12-18 |
| Q82 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md`:14 | by 2026-12-18 |
| Q83 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md`:6 | by 2026-12-18 |
| Q84 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md`:13 | by 2026-12-18 |
| Q85 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md`:6 | by 2026-12-18 |
| Q86 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md`:6 | by 2026-12-18 |
| Q87 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md`:7 | by 2026-12-18 |
| Q88 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md`:2 | by 2026-12-18 |
| Q89 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md`:6 | by 2026-12-18 |
| Q90 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md`:2 | by 2026-12-18 |
| Q91 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md`:1 | 2026-12-18 |
| Q92 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:44 | by 2026-12-20 |
| Q93 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md`:38 | 2026-12-18 |
| Q94 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:27 | by 2026-12-18 |
| Q95 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:28 | by 2026-12-18 |
| Q96 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md`:26 | 2026-12-21, 10:15-10:42 AM phone time |
| Q97 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md`:27 | 2026-12-21, 10:15-10:42 AM phone time |
| Q98 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md`:28 | 2026-12-21, 10:15-10:42 AM phone time |
| Q99 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md`:29 | 2026-12-21, 10:15-10:42 AM phone time |
| Q100 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:876 | 2026-12-21, about 1:25 AM phone time |
| Q101 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:317 | 2026-12-21, 1:18 AM phone time |
| Q102 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:212 | 2026-12-21, 1:18 AM phone time |
| Q103 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1852 | 2026-12-20 23:42 UTC |
| Q104 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md`:73 | Gemini session Dec 18-21, packaged 2026-12-21 |
| Q105 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/Report.md`:293 | 2026-12-20 21:57 UTC |
| Q106 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:214 | by 2026-12-20 |
| Q107 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:201 | by 2026-12-20 |
| Q108 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:202 | by 2026-12-20 |
| Q109 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:204 | by 2026-12-20 |
| Q110 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:203 | by 2026-12-20 |
| Q111 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:205 | by 2026-12-20 |
| Q112 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:218 | by 2026-12-20 |
| Q113 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:148 | by 2026-12-20 |
| Q114 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!provenance_sources/upstream_transcripts/feasibility_transcript.md`:8973 | 2026-12-18 |
| Q115 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`:308 | 2026-12-20 23:12 UTC (edition) |
| Q116 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`:309 | 2026-12-20 23:12 UTC (edition) |
| Q117 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:426 | 2026-12-21, 12:35 AM phone time |
| Q118 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md`:1038 | 2026-12-20 |
| Q119 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:115 | by 2026-12-20 |
| Q120 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs`:46 | by 2026-12-20 |
| Q121 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:113 | by 2026-12-20 |
| Q122 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs`:26 | by 2026-12-20 |
| Q123 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/lexicon.txt`:25 | 2026-12-20 |
| Q124 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/lexicon.txt`:29 | 2026-12-20 |
| Q125 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/lexicon.txt`:30 | 2026-12-20 |
| Q126 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/lexicon.txt`:6 | 2026-12-20 |
| Q127 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md`:54 | 2026-12-20 |
| Q128 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/lexicon.txt`:18 | 2026-12-20 |
| Q129 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md`:63 | 2026-12-20 |
| Q130 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md`:77 | 2026-12-20 |
| Q131 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md`:78 | 2026-12-20 |
| Q132 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:509 | 2026-12-21, 1:24 AM phone time |
| Q133 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6`:14906 | 2026-12-20 11:22 UTC |
| Q134 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6`:14912 | 2026-12-20 11:22 UTC |
| Q135 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6`:14912 | 2026-12-20 11:22 UTC |
| Q136 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12`:27326 | 2026-12-20 13:27 UTC |
| Q137 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12`:27330 | 2026-12-20 13:27 UTC |
| Q138 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md`:27 | by 2026-12-18 |
| Q139 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md`:3 | by 2026-12-18 |
| Q140 | `3-studies/whole-picture-and-reviews/concord-29159/Lexicon.md`:42 | date unknown (Dec 19-20) |
| Q141 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md`:16 | by 2026-12-18 |
| Q142 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1933 | 2026-12-20 23:55 UTC |
| Q143 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:37 | by 2026-12-20 |
| Q144 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md`:7 | by 2026-12-18 |
| Q145 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1414 | 2026-12-20 23:11 UTC |
| Q146 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1798 | 2026-12-20 23:41 UTC |
| Q147 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1886 | 2026-12-20 23:42 UTC |
| Q148 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1812 | quoted 2026-12-20 23:42 UTC |
| Q149 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf`:5573 | 2026-12-10 |
| Q150 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!provenance_sources/upstream_transcripts/feasibility_transcript.md`:11882 | 2026-12-18 |
| Q151 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!provenance_sources/upstream_transcripts/feasibility_transcript.md`:11882 | 2026-12-18 |
| Q152 | `6-older/20261222-repo-obelisk-v3/research_notes/expression-architecture/game-simulations/A-his-words-and-the-model.md`:52 | 2026-11-25 |
| Q153 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1808 | 2026-12-20 23:42 UTC |
| Q154 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1836 | 2026-12-20 23:42 UTC |
| Q155 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-four-distinctions/foundation.py`:175 | 2026-12-20 |
| Q156 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md`:2 | by 2026-12-18 |
| Q157 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5`:6323 | 2026-12-20 13:37 UTC |
| Q158 | `1-obl-language/20261222-repo-obelisk-obl-foundations/house-29203/network/sovereign/Runtime.md`:11 | 2026-12-20 |
| Q159 | `1-obl-language/20261222-repo-obelisk-obl-foundations/house-29203/network/sovereign/Runtime.md`:15 | 2026-12-20 |
| Q160 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1922 | 2026-12-20 23:55 UTC |
| Q161 | `2-core-and-proofs/20261222-repo-obelisk-v6/OPEN.md`:3 | by 2026-12-15 (v6) |
| Q162 | `2-core-and-proofs/20261222-repo-obelisk-v6/ontology/vocabulary.md`:8 | by 2026-12-15 (v6) |
| Q163 | `2-core-and-proofs/20261222-repo-obelisk-v6/ontology/vocabulary.md`:13 | by 2026-12-15 (v6) |
| Q164 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1910 | 2026-12-20 23:55 UTC |
| Q165 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf`:7779 | 2026-12-10 |
| Q166 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf`:7969 | 2026-12-10 |
| Q167 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!provenance_sources/upstream_transcripts/feasibility_transcript.md`:12728 | 2026-12-18 |
| Q168 | `3-studies/obl-language/rust-lean-review-01a288cc/initial-lean/replay/CoreInvariants.lean`:375 | 2026-12-18 (made about 2026-12-08) |
| Q169 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:457 | 2026-12-21, 1:00 AM phone time |
| Q170 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:418 | 2026-12-21, 1:24 AM phone time |
| Q171 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:448 | 2026-12-21, 1:24 AM phone time |
| Q172 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:746 | 2026-12-20 20:50 UTC |
| Q173 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:766 | 2026-12-20 20:50 UTC |
| Q174 | `3-studies/exchange-and-witnesses/admissible-operations/README.md`:38 | 2026-12-12 to 18 |
| Q175 | `3-studies/exchange-and-witnesses/admissible-operations/README.md`:38 | 2026-12-12 to 18 |
| Q176 | `3-studies/otherness/gamma-logic-01a2913b/Turns.md`:847 | 2026-12-20 |
| Q177 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf`:5576 | 2026-12-10 |
| Q178 | `6-older/20261222-repo-obelisk-v3/research_notes/expression-architecture/end-to-end/END-TO-END.md`:210 | 2026-11-27 (written down Dec 1) |
| Q179 | `6-older/20261222-repo-obelisk-v3/research_notes/expression-architecture/end-to-end/END-TO-END.md`:212 | 2026-11-27 (written down Dec 1) |
| Q180 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/3`:443 | date unknown (Dec 19-20) |
| Q181 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/62`:148 | 2026-12-11 |
| Q182 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/62`:400 | 2026-12-11 |
| Q183 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/23`:99 | 2026-12-18 |
| Q184 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:355 | 2026-12-21, 1:00 AM phone time |
| Q185 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:314 | 2026-12-21, 1:00 AM phone time |
| Q186 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1538 | 2026-12-20 23:11 UTC |
| Q187 | `1-obl-language/20261222-repo-obelisk-obl-foundations/house-29203/network/sovereign/Runtime.md`:11 | 2026-12-20 |
| Q188 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:2317 | 2026-12-20 23:55 UTC |
| Q189 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:413 | 2026-12-21, 1:00 AM phone time |
| Q190 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:2504 | 2026-12-20 23:55 UTC |
| Q191 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:2504 | 2026-12-20 23:55 UTC |
| Q192 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md`:1508 | 2026-12-20 23:15 UTC |
| Q193 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md`:1543 | 2026-12-20 23:17 UTC |
| Q194 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md`:13 | by 2026-12-18 |
| Q195 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:214 | 2026-12-21, 1:18 AM phone time |
| Q196 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md`:29 | by 2026-12-18 |
| Q197 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1568 | 2026-12-20 23:13 UTC |
| Q198 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1576 | 2026-12-20 23:15 UTC |
| Q199 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-theory-chat-2026-12-09/03-number-free-reduction-and-break-tests.md`:56 | 2026-12-09 |
| Q200 | `6-older/20261222-repo-obelisk-theory/research/handoffs/gemini-polarity-20261112/TRANSCRIPT.md`:21 | 2026-11-12 22:12 UTC |
| Q201 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-unified/Read.md`:60 | 2026-12-20 23:38 UTC (edition) |
| Q202 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-unified/Read.md`:69 | 2026-12-20 23:38 UTC (edition) |
| Q203 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!07-sprint30c/Native-rate-S09-appendix.md`:211 | 2026-12-21, after 1:07 AM phone time |
| Q204 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:980 | 2026-12-20 20:50 UTC |
| Q205 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3064 | 2026-12-21 00:11 UTC |
| Q206 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3689 | 2026-12-21 00:40 UTC |
| Q207 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S13-archive-boundary.md`:86 | 2026-12-21, about 10:33 AM phone time |
| Q208 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md`:183 | 2026-12-21, 10:15-10:42 AM phone time |
| Q209 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S13-archive-boundary.md`:88 | 2026-12-21, about 10:33 AM phone time |
| Q210 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md`:177 | 2026-12-21, 10:15-10:42 AM phone time |
| Q211 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:28 | by 2026-12-18 |
| Q212 | `6-older/20261222-repo-obelisk-v3/research_notes/expression-architecture/game-simulations/A-his-words-and-the-model.md`:54 | 2026-11-26 |
| Q213 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:437 | 2026-12-21, 1:00 AM phone time |
| Q214 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-four-distinctions/foundation.py`:228 | 2026-12-20 |
| Q215 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-four-distinctions/foundation.py`:241 | 2026-12-20 |
| Q216 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-four-distinctions/foundation.py`:237 | 2026-12-20 |
| Q217 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-four-distinctions/foundation.py`:258 | 2026-12-20 |
| Q218 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a267b6-5db1-7e20-b07c-ece0ee34678b.js`:1 | 2026-12-12 21:25 UTC |
| Q219 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:4 | by 2026-12-20 |
| Q220 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.log`:14 | by 2026-12-20 |
| Q221 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/Recovery.lean`:2 | carried from v5, by 2026-12-15 |
| Q222 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!provenance_sources/upstream_transcripts/feasibility_transcript.md`:7519 | 2026-12-18 |
| Q223 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md`:19 | by 2026-12-18 |
| Q224 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!provenance_sources/upstream_transcripts/feasibility_transcript.md`:7506 | 2026-12-18 |
| Q225 | `3-studies/computation/force-complexity-01a288cc/README.md`:62 | date unknown (Dec 18-20) |
| Q226 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md`:29 | 2026-12-21, 10:15-10:42 AM phone time |
| Q227 | `3-studies/exchange-and-witnesses/metric-29078/Read.md`:21 | by 2026-12-21 00:39 UTC |
| Q228 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/contacts/Theorem.md`:9 | 2026-12-20 |
| Q229 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/contacts/Theorem.md`:15 | 2026-12-20 |
| Q230 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:257 | 2026-12-21, 12:53 AM phone time |
| Q231 | `1-obl-language/20261222-repo-oblsk/README.md`:2 | date unknown |
| Q232 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/reconstruction/README.md`:15 | 2026-12-12 |
| Q233 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/bridges/README.md`:24 | 2026-12-12 |
| Q234 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/bridges/README.md`:3 | 2026-12-12 |
| Q235 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/reduction/README.md`:41 | 2026-12-12 |
| Q236 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/reduction/README.md`:7 | 2026-12-12 |
| Q237 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/bridges/check.txt`:349 | 2026-12-12 |
| Q238 | `2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Substrate/OperationalMatrixRepresentation.lean`:239 | by 2026-12-15 (v6) |
| Q239 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!obl-settlement-20261220/foundations/phase/README.md`:5 | 2026-12-20 |
| Q240 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:2747 | 2026-12-21 00:11 UTC |
| Q241 | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26848.md`:505 | 2026-12-12 07:57 UTC |
| Q242 | `3-studies/exchange-and-witnesses/wave-function-01a288f9/unified/output/pdf/Obelisk-Wave.pdf`:294 | 2026-12-18 |
| Q243 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/reduction/README.md`:24 | 2026-12-12 |
| Q244 | `3-studies/otherness/Obelisk-Minimal-Bridges.zip!forcing/bridges/README.md`:104 | 2026-12-12 |
| Q245 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md`:175 | 2026-12-21, 10:15-10:42 AM phone time |
| Q246 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/17`:11146 | 2026-12-20 07:09 UTC |
| Q247 | `3-studies/otherness/axiom-return-1220/Result.md`:13 | 2026-12-20 |
| Q248 | `obl-20261223/drive/THE-OPERATIONAL-SPINE.md`:5 | 2026-12-22 23:06 UTC |
| Q249 | `obl-20261223/drive/THE-OPERATIONAL-SPINE.md`:48 | 2026-12-22 23:06 UTC |
| Q250 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Beal-morning-supplement.md`:275 | 2026-12-21, 9:55-9:58 AM phone time |
| Q251 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Beal-morning-supplement.md`:436 | 2026-12-21, 9:55-9:58 AM phone time |
| Q252 | `obl-20261223/drive/GAMMA-FROM-RETENTION-TO-SELECTION.md`:14 | 2026-12-23 18:56 UTC |
| Q253 | `3-studies/otherness/gamma-half-01a2913b/Report.md`:5 | by 2026-12-21 00:39 UTC |
| Q254 | `obl-20261223/drive/EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md`:38 | 2026-12-23 01:28 UTC |
| Q255 | `3-studies/otherness/gamma-necessity-01a2913b/Report.md`:5 | by 2026-12-21 00:39 UTC |
| Q256 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md`:3 | by 2026-12-21 |
| Q257 | `obl-20261223/drive/FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md`:31 | 2026-12-23 19:23 UTC |
| Q258 | `obl-20261223/drive/CROSSINGS-CONTINUITY-AND-ADMISSION.md`:27 | 2026-12-23 18:42 UTC |
| Q259 | `3-studies/exchange-and-witnesses/five-01a290db/Report.md`:41 | by 2026-12-21 00:39 UTC |
| Q260 | `obl-20261223/drive/PROOF-BANK-AND-MEMORY-LAW.md`:54 | 2026-12-23 03:49 UTC |
| Q261 | `3-studies/exchange-and-witnesses/gamma-growth-01a2913b/Report.md`:5 | by 2026-12-21 00:39 UTC |
| Q262 | `obl-20261223/drive/THE-OPERATIONAL-SPINE.md`:32 | 2026-12-22 23:06 UTC |
| Q263 | `3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md`:5 | by 2026-12-21 00:39 UTC |
| Q264 | `3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md`:5 | by 2026-12-21 00:39 UTC |
| Q265 | `obl-20261223/drive/THE-OPERATIONAL-SPINE.md`:100 | 2026-12-22 23:06 UTC |
| Q266 | `3-studies/otherness/common-29199/Result.md`:33 | by 2026-12-21 00:39 UTC |
| Q267 | `obl-20261223/drive/OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md`:12 | 2026-12-23 19:30 UTC |
| Q268 | `obl-20261223/drive/ROUTING-AND-RELATIONAL-QUOTIENT.md`:54 | 2026-12-23 20:52 UTC |
| Q269 | `obl-20261223/drive/passages/SRC-7028a478beaee579-BLUEPRINT-NATIVE-ADJUDICATION.md`:17 | 2026-12-21, morning (recovered by Dec 22) |
| Q270 | `obl-20261223/drive/passages/SRC-7028a478beaee579-BLUEPRINT-NATIVE-ADJUDICATION.md`:19 | 2026-12-21, morning (recovered by Dec 22) |
| Q271 | `obl-20261223/drive/passages/SRC-7028a478beaee579-BLUEPRINT-NATIVE-ADJUDICATION.md`:13 | 2026-12-21, morning (recovered by Dec 22) |
| Q272 | `obl-20261223/drive/passages/SRC-7028a478beaee579-BLUEPRINT-NATIVE-ADJUDICATION.md`:47 | 2026-12-21, morning (recovered by Dec 22) |
| Q273 | `obl-20261223/drive/PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md`:34 | 2026-12-23 21:15 UTC |
| Q274 | `obl-20261223/drive/MULTI-CUT-COMPLEXITY-AND-ADMISSION.md`:29 | 2026-12-23 20:24 UTC |
| Q275 | `obl-20261223/drive/EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md`:78 | 2026-12-23 01:28 UTC |
| Q276 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md`:178 | 2026-12-21, 10:15-10:42 AM phone time |
| Q277 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md`:5 | packaged 2026-12-21 |
| Q278 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md`:74 | Gemini session Dec 18-21, packaged 2026-12-21 |
| Q279 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/outside/FINDINGS.md`:3 | 2026-12-20 |
| Q280 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/outside/FINDINGS.md`:3 | 2026-12-20 |
| Q281 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/authority/Authority.md`:9 | 2026-12-20 |
| Q282 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/Blueprint.md`:32 | 2026-12-20 (first blueprint) |
| Q283 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!03_PROOFS_THEOREMS_CONJECTURES_COUNTEREXAMPLES/04_OBL_COMPILER_CALCULUS_C1_C2_C3_M1.md`:11 | Dec 10 language note; packaged 2026-12-21 |
| Q284 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!03_PROOFS_THEOREMS_CONJECTURES_COUNTEREXAMPLES/04_OBL_COMPILER_CALCULUS_C1_C2_C3_M1.md`:19 | Dec 10 language note; packaged 2026-12-21 |
| Q285 | `3-studies/obl-language/rust-lean-review-01a288cc/native/README.md`:3 | 2026-12-18 |
| Q286 | `3-studies/obl-language/rust-lean-review-01a288cc/initial-lean/README.md`:3 | 2026-12-18, about 2026-12-08 |
| Q287 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`:221 | 2026-12-20 23:12 UTC (edition) |
| Q288 | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v8/README.md`:5 | 2026-12-18 |
| Q289 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:9 | 2026-12-20 to 21 |
| Q290 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:10 | 2026-12-20 to 21 |
| Q291 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:11 | 2026-12-20 to 21 |
| Q292 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:12 | 2026-12-20 to 21 |
| Q293 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:13 | 2026-12-20 to 21 |
| Q294 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:14 | 2026-12-20 to 21 |
| Q295 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:15 | 2026-12-20 to 21 |
| Q296 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:16 | 2026-12-20 to 21 |
| Q297 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:17 | 2026-12-20 to 21 |
| Q298 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:18 | 2026-12-20 to 21 |
| Q299 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:19 | 2026-12-20 to 21 |
| Q300 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:20 | 2026-12-20 to 21 |
| Q301 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:21 | 2026-12-20 to 21 |
| Q302 | `1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md`:22 | 2026-12-20 to 21 |
| Q303 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3339 | 2026-12-21 00:40 UTC |
| Q304 | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md`:38 | by 2026-12-21 00:39 UTC |
| Q305 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md`:19 | by 2026-12-18 |
| Q306 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md`:15 | by 2026-12-18 |
| Q307 | `3-studies/obl-language/arkenos-source-3e80/Read.md`:25 | date unknown (Dec 18-20) |
| Q308 | `3-studies/obl-language/arkenos-source-3e80/Read.md`:25 | date unknown (Dec 18-20) |
| Q309 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:26 | by 2026-12-20 |
| Q310 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/README.md`:7 | by 2026-12-20 |
| Q311 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation/Findings.md`:7 | 2026-12-20 |
| Q312 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!chapters/02_FOUNDATIONAL_MATHEMATICS_PROOFS_AND_DERIVATIONS.md`:17 | packaged 2026-12-21 |
| Q313 | `2-core-and-proofs/20261222-repo-obelisk-v6/OPEN.md`:124 | by 2026-12-15 (v6) |
| Q314 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md`:27 | by 2026-12-18 |
| Q315 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/lexicon.txt`:13 | 2026-12-20 |
| Q316 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:11 | by 2026-12-20 |
| Q317 | `6-older/20261222-repo-obelisk-theory/theory/current-source/RULINGS.jsonl`:48 | 2026-10-12 00:37 UTC |
| Q318 | `6-older/20261222-repo-obelisk-theory/theory/current-source/RULINGS.jsonl`:48 | 2026-10-12 00:37 UTC |
| Q319 | `6-older/20261222-repo-obelisk-theory/theory/current-source/RULINGS.jsonl`:47 | 2026-10-12 00:37 UTC |
