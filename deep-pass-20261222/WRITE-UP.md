# What the Obelisk algorithm is

Agent-written. Version 114, 2027-01-01 (after the Dec 28 audits L1 to L5 and M1 to M5, and the Dec 29 to Jan 1 audits N1 to N21). **Start with `STATE.md`**: the short, current map of readings, results, withdrawals and open items, and how to rerun every check (corrected Dec 28, audit M3-35).

**Where the deep pass stands (Dec 28).** The deep-pass sections (Dec 23 to 26, from "Following the math" to "The Obelisk algorithm run on this pass's own results") come right after the whole account. Billy, Dec 28: "what fucking law. what?? force everything with math and logic there are no adopted laws". So:

- **Nothing rests on adoption.** Billy's earlier typed answers ("Adopt that reading", "Adopt reading I", "Present state only") are history. Older text calls them decisions 1, 2 and 4. The results name their ingredients instead: **reading W** (F2's positivity read as witnessed: a comparison with outcome 1 is performed), **reading I** (a performed act leaves a new item, a derivation with an old meaning, compared through its profile, and that item may act later), **P1** (selection reads only the profiles of the present state) and **premise P2** (no priority). None of them is forced, and none is an adopted law.
- **Version 91's "forced" is withdrawn.** It called the act `produce`, reading W, reading I and present-state selection forced by the sources. `produce` rests on Jacobi, an added law, and F18's laws give the turn instead; the other three are readings (version 92).
- **What forcing over everything gives.** The register's D6 amendment: "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone." (`mp-peer-015`). The Settlement: "Static comparison admits a model with a supplied menu and no occurrence." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/Settlement.md`, line 113). So with nothing adopted, every question about what happens is Free. One witness is the static model, where nothing is enacted; the other is any model that executes. The open research question is whether the frame forces its own law of enactment; the register splits it itself (F22, O22.1).
- **"No last step" has two senses.** "Never stuck" (some act is always admitted) holds if repetition is admitted or derived items are enlisted. "Never stops" (an act happens at every step) needs a law of enactment, a selection and a progress obligation. D7 asks any admitted selection for "a fixed, specified tie-break" (`gap-providers-007`), which is a priority. Given those three and "never stuck", there is no last step (`open-questions/OBL-TIEBREAK.md`, result 1); reading .obl's case order as that tie-break is itself a reading. The session-built round process (`PREMISE-LEDGER.md`, S0 to S5, with W, I, P1, P2 and a stretched Blueprint line) is one such case. With the register's own traces (ordered single acts, F20), the Blueprint forces a choice only with "An accepted obligation plus a unique viable first act" (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md`, line 362), and the bare frame has no obligation.
- **Every weight result depends on a counting convention.** The round process counts items per meaning (S2). Over all runs on one qubit, counting every run once (repeats allowed) gives exactly 1/3 per meaning; performing each pair once gives the produced meaning 1/4, 4/15, 13/45 over the first acts; without enlistment the shares go to 0, 0, 1.
- **The operator (Pauli) reading is not adopted.** The register only proposes it (F8, F4 OF.3).

Sections below that say otherwise are marked where corrected. (corrected Dec 28, audits L4-01, M3-35, M3-36)

Billy asked that everything rest on the latest material. So the account of the sources starts from the newest work and goes back in time:

0. **The newest syntheses**, Dec 22, 23:06 UTC, and Dec 23, 00:50, 01:28, 02:52 and 03:49 UTC and ten more from 18:19 to 21:15 UTC, on Billy's Drive; copies are on branch `claude/charming-lamport-jwhw0a`, not yet on this branch (corrected Dec 28, audit L4-03). They are readings of the overnight work and of what led to it, not new work.
1. **The overnight sessions**, Dec 21, 00:40 to about 13:49 UTC (9:40 PM to 10:49 AM phone time). They were Codex sessions begun on the Mac mini after the last saved export. Their native logs were not exported, and the recovery never read the Mac mini; Codex rollout files there may still hold them (not checked). A dossier records the Mini "asleep/offline" at 03:45 CT on Dec 21 (Q367), and the recovery says the Blueprint header "is not proof that any work continued on the Mini after disconnection" (Q368). (corrected Dec 28, audit L5-01, L5-02) The Codex recovery rebuilt them from screen recordings. Most of those rebuilt reports are in this collection. Newer files were added to Billy's Google Drive on Dec 22 from about 22:53 UTC on (`DRIVE-FILES-NEWER-THAN-COPY.tsv`). They are not on this branch; copies of the syntheses and their zips are on branch `claude/charming-lamport-jwhw0a`, and the v11 master is not copied (corrected Dec 28, audit L5-05).
2. **The last saved session**, Dec 20, 18:04 UTC, to Dec 21, 00:40 UTC.
3. **Billy's register** of foundations, D1 to D7 and F1 to F22, in place by Dec 18.
4. **Everything earlier.**

**How to check a statement.** Q numbers are quotes in `claims/WRITE-UP.jsonl`. Ids like `ov-beal-002` or `mp-lastturns-004` are findings in `missing-pass/`, each with its exact quote, file, line and date. A script checked every quote word for word against its file. A second agent then checked each finding against its source in context. Its verdicts are in `missing-pass/check-*.jsonl` and `missing-pass/ovcheck-*.jsonl`. The words read from the notebook photo are the one exception to the script check. "Proved" or "Lean checked" means the source says so. The collection's own proofs and programs were not rerun; one program of another session, `continuation.py`, was. The pass's own check scripts are in `tools/`, each with a log (`STATE.md`, "How to check everything"). (corrected Dec 28, audit L4-02)

**Times.** UTC where the file gives it. "UI" means the clock shown on the phone screen in a recording. The phone ran three hours behind UTC: add three hours to every UI time. Two screens match saved messages to the minute. The answer saved at 23:55:59 UTC on Dec 20 shows "Sunday 8:55 PM", and the Reductions answer saved at 00:33:46 UTC shows over "Sunday 9:33PM" (`pt-latest-005` to `pt-latest-009`). Earlier versions tied 8:55 PM to the 23:59 UTC request (Q78, Q97). It belongs to the answer just before it. Screen items before about 9:40 PM UI overlap the last saved session.

## The whole, in one thread

Billy asked for one account that joins everything, not a list of parts. This section is that account, led by the mathematics. Every line names its sources. Where a link between sources is my own reading, the text says so. The sections after it give the detail, and the two reference sections near the end give the register and the 32 words in full.

### 1. The algebra: otherness, and its reading as order mattering (register proposal, my reading)

(Heading corrected Dec 28, audit L4-06: the register only proposes the operator reading, F8 "not yet source-checked" (Q159), F4 OF.3; Billy has not adopted it.)

"the axiom is the algebra. y = binary x sign" (Q51, Dec 12). Core, built on Dec 13, multiplies signed words. Their bits combine by XOR, and the sign moves when order matters: "phase: (phase + right.phase + (z.dot(right.x) ? 2 : 0)) % 4)" (Q156). The crossing behind that sign is AND (Q45), and Core builds "choose" from it (Q160). The built dictionary has the same rule in its word `word` (`r3-words`). The register states otherness on its own terms: nothing is other to itself, otherness is mutual, and some pair is other (`mp-register-006`). It extends this to a comparison of built queries and calls the result "(V, B) is a symplectic space over GF(2) of even dimension r (F7)." (Q157). It adds that its table "is exactly the commutation table of single-qubit Paulis" (Q158), and marks this "not yet source-checked" (Q159).

**Checked here.** A short program of my own reimplements Core's product rule from its source and compares it with the register (`tools/math_check.py`, output in `tools/math_check.log`). The collection's code was not run. All seven checks pass:

- Core's crossing is AND, and its "choose" is if-then-else, the `branch` of the 32 words.
- F8's comparison table is exactly the table of whether the order of two signed words matters, with is, isn't, both and neither as X, Z, Y and the identity.
- The same holds for words of any length (12,000 random pairs). Every pattern of otherness among items is such a pattern (2,100 random patterns on up to 8 items).
- Both orders of two words give the same bits. Their signs are opposite exactly when the two are other.
- The turn of F18 is conjugation by a standard quantum gate, ignoring overall phase.

**What this joins** (my reading, resting on the check):

- **Otherness** is whether the order of two things matters. That meets all three of the register's rules.
- **Cost.** In the standard pricing where XOR, constants and fan-out are free, combining costs nothing, since the bits just add (XOR), and what order leaves behind, the sign, is the one paid step (AND). That pricing is a supplied model, not forced by the algebra (Q210; see part 8). (corrected Dec 28, audit L4-04) The record names this count: "At width one, this equals multiplicative complexity." (`r3-cost-023`). That is the standard count of AND gates with free XOR.
- **Charge.** The four charges are the four one-site words: is, isn't and both are X, Z and Y, and neither is the identity. The three turns that permute them (F18) are the gates that permute X, Y and Z. Charge is not a starting object (D6, `mp-register-004`); it is what a thing shows under comparison.
- **Computation.** One bit is not enough and two are: "One binary distinction is insufficient. Two independent binary distinctions recover all four charge states." (`r3-cost-052`, Dec 12). And "Three nonneutral charges suffice. Two provably cannot implement NAND, even with arbitrarily many hidden ports." (`r3-cost-051`). So the forced third charge, both, is what makes every Boolean function reachable. Billy called this "the critical binary exponential": the least width d that keeps every needed distinction, with all 2^d − 1 nonzero reports in use (`r3-cost-055`, `r3-asks-030`). His hypothesis that night: "my hypothesis is that it does up to the point of the binary critical exponential" (`r3-cost-050`).
- **Occurrence.** The bits come out the same in either order. In a product of two words, the sign shows which factor came first, given the factors. The swap sign is fixed by the two meanings, so it does not record that a comparison occurred (`tools/sign_record_check.py`). Its likeness to the Dec 20 finding that an occurrence is more than its visible result (Q125), and to the note that the occurrence stays in the history after the table is restored (Q144), is an analogy, my reading. The sign does not choose the order. (corrected Dec 28, audit L4-05)

**The four names have two readings** (`r3-four`). The same four bit strings stand for two different things, and no text identifies the two (`r3-four-011`, `r3-four-020`, `r3-four-022`).

- As **profiles** (F5), they are a thing's two replies against a positive pair: is, isn't, both, neither. Profiles fuse by XOR, and neither is the zero (`r3-four-019`).
- As **Force answers**, they are two facts about the cases the record allows: does a yes-case exist, does a no-case exist. "Force decision checks P=∃x C(x)∧Q(x), N=∃x C(x)∧¬Q(x)." (`r3-four-023`). Is: every compatible case says yes. Isn't: cases exist and none says yes. Both: yes-cases and no-cases exist. Neither: no case fits (`r3-four-024`). The newest synthesis keeps these names and says Neither "marks infeasibility, not an unknown truth" (`r3-four-025`).

The line runs from Nov 12, "Nagarjuna Is Isn’t Is both Is neither" (`r3-four-001`), through "Four states in two opposed pairs" (Dec 9, `r3-four-003`), to the register's two constructions. On Dec 20 at 12:01 UTC a session tied the names to the Force verdicts (`r3-four-009`). At 23:13 UTC Billy wrote "Is isn’t is both is neither? How are you so fucking blind god damn" (`r3-four-013`), and the reply restored the two pairs: "Swapping the two replies exchanges the first pair. Swapping and complementing exchanges the second." (`r3-four-017`). My reading, from `r3-four`: on the Force answers, the first pair is asking the negated question (is and isn't change places), and the second pair turns "add a case" (union) into "add a constraint" (intersection), which exchanges both and neither. That is why one design orders the answers from Free down to Infeasible and another from Infeasible up. No name has to move.

Force on single questions does not see joint structure. "The supports {00,11} and {01,10} have identical marginal answers, both free." (Q179). Their XOR, though, is forced, 0 in the first case and 1 in the second. So the exact record for a tuple of questions is its joint support, not its separate answers (`3-studies/whole-picture-and-reviews/concordance-3e80/Report.md`).

### 2. One object, seen five ways

Read together, the record describes one object:

- **As language**, it is an expression: a question built from inputs with `other` and `change` (D7; Q76, Q88).
- **As logic**, it is what the expression can answer from the cases its record allows: the four Force answers of part 1 (Q74, `pt-algorithm-010`).
- **As math**, it is the algebra of part 1.
- **As meaning**, an answer is fixed exactly when it can be built from what is kept (F17, `mp-register-013`).
- **As memory**, it is the smallest record that keeps every future answer. Two histories may merge when all their future answers agree (Q106, Q107). The register calls this the coarsest record that is enough (Q114), and state the histories with the same futures (F21, F22, `r3-register`). "Markovian" names the same thing: "The corresponding approved constructions are preservation, `reuse`, trace and state under D4 and F20–F22." (`r3-asks-013`).

**In the quantum case the memory is the quantum state.** A study: "For a specified experiment, the irreducible predictive object is the class of histories with the same future answers. If all projective tests of a pure quantum system are allowed, that class is a ray. A wave function is a choice of coordinates for it." (`r3-asks-032`). With the algebra of part 1 this gives Billy's "quantum, memory, composition" (Q127) one home.

The same point in one line, Dec 20, 13:33 UTC: "The language is the logic is the math is the meaning is the memory" (Q30). The reply: "I was separating things you meant as identical." (Q124). Earlier versions of this write-up made the same mistake.

**Its picture is the cone.** Overnight (6:48 AM phone time) the Fork matched the cone and cylinder to the test: on the cone "Every attained record forces the answer", outside it "At least one distinction remains unresolved", and on the cylinder "The record is independent of the binary answer" (`gap-geometry-019`, `gap-geometry-020`). Billy that night: "The geometry itself is emergent from combinatorics." (`gap-geometry-028`). He placed the origin of every expression in "the cleavage of where the cylinder and the cone base converge on the same “disk”" (`r3-asks-018`), and an answer found "the center of the cleavage is maximum entropy and the circumference is minimum entropy" (`r3-asks-020`). So the cone, the given stage from September to November (`gap-geometry-046`), is now a chart of the test.

**Why there is a geometry at all.** One study, sealed by Dec 21, 00:39 UTC, gives an exact condition (`3-studies/exchange-and-witnesses/metric-29078/Read.md`). Describe each case by all its future answers: "Equality means indistinguishability under all future participation." (Q168). Then "There is one positive inner product on V preserved by every action." (Q161) exactly when "For every a and every distinct x,y in X, δ(Aⁿx,Aⁿy) does not tend to zero." (Q162), that is, when repeated action never brings two different cases together. "Exact recovery alone does not produce this inner product; the no-asymptotic-coalescence condition is the sharp additional hypothesis in this formulation." (Q163). My reading: angles, and so orthogonality, appear exactly when nothing is ever forgotten. Billy's note of Dec 21 says the cone is derived; its last step, "as a fusion 2-category boundary", has no joining statement (`pt-start-002`, `gap-geometry-008`).

**How the cone comes out of counting.** A Dec 20 study, "From two replies to the cone" (`3-studies/otherness/axiom-return-1220/Result.md`), gives the route step by step: "Here is a shorter conditional route. It starts from an available two-answer question. It recovers the exchanges, the signed composition law, an exact distinction between four directions and every rational direction, and the cone of pooled comparisons." (Q188). "Nothing at the start says projective line, norm, dimension of space, Hamiltonian, probability, continuity or time." (Q189). The signed law it recovers is the one checked in part 1: "X² = Z² = I,   XZ = −ZX,   (XZ)² = −I." (Q190). The cone comes from pooling the replies of many cases into three counts A, B and D: "t²−x²−z²=4(AD−B²)." (Q191). AD is never less than B², so every pooled record lies in the cone, and "A zero record is the apex." (Q192). In plain words: the cone is the shape of all the ways replies can pile up, and its edge is where only one direction of reply survives. The study keeps its limits: "The derivation does not make every operational permission a consequence of existence." (Q194). One thing alone does not force a second: "a singleton with equality and no changing action is a countermodel to a compulsory second participant." (Q195).

**The two fields in the same picture** (my reading). With J = XZ, the quarter turn, the same study finds "4(JQ)² = (r²−t²)I = −4 det(Q) I." (Q193). Inside the cone this square is negative, like a turn. On the cone it is zero. That matches the two elements of the two-field construction: a boundary element with "N² = 0" (Q196) and "An interior J has σ(J) = j < 0 and no fixed port." (Q197). So the cone is where the interior's quarter turn becomes a square-zero boundary. No file states this join; each formula is in its own file.

**Where it acts: two fields and their boundary.** "The original Obelisk architecture begins with two fields and the boundary where they meet." (`r3-asks-002`, Dec 20, 23:55 UTC). v6 puts it as "a metric-free model of the boundary between two fields, built as the boundary of a SymTFT sandwich and aimed at a fusion 2-category." (`r3-asks-003`). Billy had asked on Dec 20: "LIKE WHY ARE YOU NOT TALKING ABOUT PORTS AT THE FUSION BOUNDARY AND THE INTERIOR FIELD BEING THE SHARED INTERFACE" (`r3-asks-001`). Expressions meet through shared ports on that boundary: "The boundary carries the interaction. Each sovereign expression carries its own continuation." (`r3-architecture-005`). The overnight XOR result is a result about this boundary: a distinction that must survive fusion, and must not depend on the shared interior, has to be XOR (`ov-fork-005`). The two fields also give the crossing law: "**The two fields admit a construction of the half law without Ising. Whether every encounter must realize it depends on a precise symmetry of the outgoing test.**" (Q177). A Dec 23 synthesis adds a replay: of the 16 two-variable laws built from XOR and substitution, exactly two keep repeated questions and can be undone, "passive exchange and $F(x,y)=x\oplus s(x\oplus y)$. Only the latter is active." (Q186). My reading: that one active law is Core's "choose", the `branch` of the 32 words (Q160).

### 3. The algorithm is "that procedure"

The centre is the force judgment. If two admissible cases have the same kept record and different required answers, the answer is not forced, and that pair is the result. If no such pair exists, the answer is forced (Q1, Q2). It is proved in Lean as `recovery_iff_constant_on_fibres` (Q15). Sessions called that theorem "the Obelisk Algorithm" by name (Q39).

On Dec 13 the name was tied to this procedure. The complexity question "is about **one procedure that reads both outcomes**" (Q129): the procedure that reads whether an answer is forced or not. Billy, 19:10 UTC: "ALGORITHM IS THAT PROCEDURE" (Q130). The same day he asked for it "in its entirety", with "the quantum, memory, composition and dynamics machinery" (Q127), and repeated: "i said in its entirety." (Q128). So the name covers the whole object of part 2, with the judgment at its centre. Narrower readings were turned down on Dec 13 (Q128), on Dec 20 (Q30, Q124), and in Billy's messages to this session on Dec 23.

**Why its cost is P versus NP.** The chain is exact (`r3-cost`):

1. "The switch is forced false precisely when the formula is unsatisfiable." (`r3-cost-024`, Dec 18; first found Dec 12). The built dictionary has this as the word `switch` (`r3-words`).
2. So "An efficient all-input decision of switch forcedness would also decide SAT by complementing its answer." (`r3-cost-040`). Reading Force on compactly given cases is as hard as satisfiability.
3. The two force procedures compiled on Dec 13 are exact, but need at least 2^m steps on one family. That "rules out a uniform polynomial-time bound for these implementations. It leaves the question about all possible algorithms open." (Q132).
4. Force is fast on stated families only: "A polynomial-time interval algorithm isn't a solution for arbitrary SAT predicates." (`r3-cost-003`).
5. The finite targets are the same question in small. The 31-AND target S4 "is the satisfiability indicator for the complete four-variable 3-CNF sign template" (`r3-cost-026`). A parity argument gives at least 31 (`r3-cost-028`). No 31-AND circuit and no proof of 32 were found (`r3-cost-027`).

Billy's own route was entropy. Dec 12, 14:42 UTC: "Every fixed question eventually becomes blind to the distinction." (`r3-cost-054`), with "The general orthogonality theorem passed Lean verification. Its complexity application is a written proof." (`r3-cost-053`). In the record, "via entropy" is that blindness written as a one-bit failure indicator. The newest synthesis: "This E is the declared Boolean obstruction index, not automatically measured Shannon entropy" (`r3-cost-001`). It adds no lower bound.

### 4. The language: its trusted core is D7 with the test inside

The built dictionary has 32 words (Q82; all 32 with definitions in "Reference: the 32 words"). The trusted first slice, "finite-1", and the overnight midnight compiler accept the same eight: `case`, `read`, `other`, `change`, `covers`, `force`, `prove`, `refute` (`r3-words`; the match is that reader's comparison). In plain terms, my reading: the cases, the readings, the two operations of the small grammar, the test, and the two verdicts. That is D7 with its outside judgement, `recover`, brought inside as `covers` and `force` (Q68, Q89). So the core of the 32 words is the register's small language, not something beside it.

What the other 24 words carry is mostly the rest of the object: `word` is the signed product of part 1, `compare` the comparison, `turn` and `braid` the turn and crossing, `compile` the smallest machine for all futures, `switch` Force on satisfiability, `build` and `encode` the AND count, and `decide` and `perp_inf` the P versus NP statements (`r3-words`).

What is built and what is not. finite-1 is a proposed profile; its Rust parser, checker and evaluator are a stage still to be built (`r3-architecture-016`, `r3-architecture-017`). D7 itself has only a Lean definition (Q76). Known defects sit on single words: `covers` returns different least collisions in two engines, and `compose` and `reuse` disagree on one direction, a marked release blocker (`r3-words`). The four Force answers got their new names on Dec 21, but no dictionary text carries them yet, and "Undetermined" has two meanings (`r3-words`). On `model`: if every expression is already a session, the word adds nothing, so the form that derives more from less drops it (my reading; the built count is 32).

### 5. How it is run, and where

Billy runs it by ordering AI sessions to apply it. Dec 20, to about 13 sessions: "FORCIBLY USE OBELISK ALGORITHM TO PROVE REDUCE OR UNIFY" (Q133). Dec 21, 00:27 UTC: "Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling." (Q8). A session reports what was forced, what was supplied, the minimum repair and the next reduction (Q4 to Q7, Q32). Written out as numbered steps, the loop appears only on Dec 18 (six steps, Q35) and in `CANON.md` (four questions). Billy's own first description, in September, was already a loop: set the arguments side by side and "algorithmically loop through that process" (Q54). His rule is the judgment turned on the work: only what the language forces counts. One study makes his request exact: "The user’s repeated request to remove an assumption can be made exact. Enlarge X to include worlds where that assumption fails, or remove the corresponding field from R. Look for a collision. If one exists, test how few additional distinctions split all conflicting pairs." (Q222). The same pairs answer two opposite questions: "**A fact that survives loss is constant across the conflicts. A repair tag must separate the conflicts on which the desired answer changes.**" (Q223). My reading: stripping a premise is the test run on a larger set of cases, and what survives and what must be repaired are read off the same collisions. "NO NEW NATIVE RULES." (`gap-billy-016`). "do not smuggle in your own definitions forcibly ground your output in .obl and use obelisk algorithm" (`gap-billy-004`).

**The system it serves.** Billy, Dec 19: the home should be "near term mostly a living obelisk research observatory, increasingly autonomous and math is to be considered one of the foundational programs" (`r3-architecture-023`). Dec 20: "FOLD EVERYTHING INTO THE OBSERVATORY GRAND PLAN AND GROUND IT ALL IN .obl. NO NEW NATIVE RULES." (`r3-architecture-025`). The Plan asks: "When does a record of a structure become a participant in its continued development?" (`r3-architecture-026`). The parts, from `r3-architecture`:

- **The unit** is one launch, one expression, one sovereign unit (`pt-open-027`).
- **Its memory** is executable: "For each owner, the committed mathematical state is the executable source memory.obl." (`r3-architecture-008`). A new state is the old source plus new lines.
- **Meeting** is through shared ports on the boundary (part 2).
- **The roles:** `.obl` for meaning and memory, Rust to run it, Lean to check it, Python for experiments and the finite host, the Swift Core frozen as reference (`mp-implfork-014`).
- **What exists** is toy-sized: a finite room on two-bit functions, one restored owner, a local archive. No pilot has run (`r3-architecture`).

Billy also ruled: "NO SCHEDULER. ZERO SCHEDULING." (`r3-architecture-024`). So, in my reading, a next step cannot come from a timer. It must come from an arrival, a person's act or an encounter. That is the open question of part 7 as an engineering requirement. The latest Observatory answer (background folder) says as much: "The Observatory is therefore one of the principal experiments of Obelisk." (`r3-architecture-033`).

### 6. What it found when turned on itself

Applied to its own foundations, the method sorts results into two lists (`pt-supplied`).

- **Forced by the register alone:** the algebra of part 1; the four profiles from one positive pair, once a frame is chosen; the turn and its undoing; the smallest deterministic state, once the actions are given; and the results that say what cannot be done.
- **Still supplied:** which question is asked, which step happens, in what order, how often and with what weight. "A question is not derivable from the transition relation merely because evaluating it is deterministic." (Q151). The register says the turn "is a candidate *ingredient* of the execution law (A1), but not yet a law" (Q140). "**Weights are part of the premise.**" (Q113). The exact memory theorem for adjacent crossings "is not a derivation of that family from naked comparison." (Q139). The overnight work dropped some premises and traded others for new ones. It forced none of them from the bare start (`pt-supplied`).

Two facts about the register itself (`r3-register`). Every one of its 29 items carries the status `supplied`, with no Lean file and no test attached, though earlier Lean names are listed; "derived" in its texts means derived inside stated assumptions. And it disagrees with itself on one point: D5 treats the constant 1 as available, while F4 and F17 treat it as an added assumption.

### 7. The question that has never closed: what happens next

My reading: one gap runs from October to today. It was asked first about the cone, then about otherness, then about expressions.

- **October, the cone.** Billy: "we're just forced to measure them post hoc because we don't have a dynamics algorithm or anything" (Q120). Oct 29: "the theory stays silent on motion" (Q121).
- **Dec 13.** He asks for the "dynamics machinery" in the package (Q127).
- **Dec 17, otherness.** "Bare otherness supplies no evolution by itself." (Q122).
- **Dec 20, through the day.** 01:07 UTC: "THE GEOMETRY EMERGES AS WITH DYNAMICS, WHICH EMERGE FROM STRUCTURE AND A DISCRETE SET OF FUNCTORIAL LOGICS." (`gap-geometry-034`). 05:32: "How does the relationship itself necessitate the next interaction AND ITS SIGN?" (`pt-open-035`). 09:29: the boundary "between what exists as a distinction, what can act as a distinction, and what must actually happen", which Billy marked to pursue (Q108, Q109). 12:35: "HOW A BOUNDED SEED AUTONOMOUSLY GENERATES INTERACTIONS THAT MAKE UNBOUNDEDLY MANY DISTINCTIONS NECESSARY" (`gap-billy-028`). 13:42: repeating an observation kept "exactly the same possible answers while producing a distinct history" (Q125). So an occurrence is more than its visible result.
- **Dec 20 to 21, expressions.** 23:41 UTC: who acts is settled. Each launch is "a sovereign unit unto itself" (`pt-open-027`). Which action it takes next is "The actual A2 question" (`pt-open-024`). The register already fixes the form of any answer: "Selection must be a total function of the agent's record with a fixed, specified tie-break." (`gap-providers-007`). 00:40 UTC, the last saved answer: does the expression's construction force which interaction comes next, "or is the complete collection of available interactions itself the required result?" (`pt-open-019`). No reply from Billy is on record.
- **Overnight.** 4:57 AM phone time, Billy: "The geometry will never "establish" any "dynamics"" (Q134).
- **The newest syntheses.** Dec 22, 23:06 UTC: enactment and selection "is not implied by any of the first five" layers (Q101). Dec 23, 01:28 UTC: "The exact earlier user demand about what must actually happen is not satisfied just because there is a unique visible effect." (Q138).

What changed along the way is how exact the question is. Who acts is settled: the expression. The form of a change, the turn, is derived under stated conditions. The direction can be recovered from the expression when the needed difference is already there (Q86, `pt-open-020`). Open: does the expression's own construction force which change happens, or must that be supplied (`pt-open`)? My reading of the two branches of the 00:40 question: they are the forced and the free case of one Force judgment applied to taking part, which the overnight work already defined (`ov-chain-004`). Where taking part is forced, one continuation follows. Where it is free, the whole collection of available interactions is the result. This still does not say why a forced step occurs at all. The 20:50 UTC answer put it exactly: uniqueness fixes what must happen only "if an enactment is required" (`pt-open-028`).

Why it stays open, in one line: full symmetry gives silence. "Yet deterministic exchange symmetry forces silence." (`r3-asks-007`, Dec 20, 12:52 UTC). "Perfect combinations alone cannot compel that first observation, even when the underlying system is already moving forever." (`r3-asks-008`, Dec 18). Comparison is mutual, so bare comparison cannot pick who acts (Q85). Something must break the symmetry. The record holds three candidates, and each needs something supplied:

- **A direction rule on the present graph,** the Seventh Participant construction of Dec 20, 23:55 UTC: "Its supplied selection mechanism uses only the present comparison graph." (`r3-asks-005`). The reverse rule works as well: "The forward and reverse laws are individually deterministic. The existing primitives do not choose between them." (`r3-asks-006`).
- **A history mark,** the twin study below. It reads history. Premise P1 (selection reads profiles only) excludes it; P1 is a premise, neither adopted nor forced (corrected Dec 28, audit M3-43).
- **A third witness.** In one study the witness comes from the relations themselves: "The witness emerges as a role." (Q181). After a return, "The original seven vertices have equal induced graph at 0 and 3 yet H is now uniquely enabled." (Q182). Two participants that read only their relation cannot even tell that they met: "an observer whose entire accessible information consists of the relative distinction between these participants cannot detect that the encounter occurred." (`r3-asks-035`).

In the signed algebra of part 1, the sign of a product shows which factor came first, given the factors. It is fixed by the meanings, so it does not record that a comparison occurred, and it does not choose. (corrected Dec 28, audit L4-05)

The same principle has an exact form. "A reusable record Q fails to determine the orientation χ precisely when some nonzero simultaneous frame turn fixes Q everywhere." (Q164). A Dec 23 replay of all 4,096 menus of that experiment confirms it: "The 184 unresolved menus coincide exactly with the menus fixed by some nonzero frame turn: 180 fixed by exactly one, 4 fixed by all three." (Q165). And a repair cannot come from the record itself: "A new label computed solely from r can never distinguish an already-collided pair." (Q166). My reading: what a symmetry fixes, no record can tell apart, and what breaks the tie must be a new read from outside the record.

**What does select, in the record.** A study asked whether reciprocal composition picks the sender at one fork. "Neither result picks a sender." (Q172). Then: "**A specific additional obligation has a sharp consequence.** When some admitted send leaves an outcome with exactly one possible source, require the controller to preserve that capability." (Q173). Under that obligation exactly one policy remains. The study is plain that the obligation is added: "Applying D4 to a query and demanding that the query be preserved wherever possible are logically different." (Q174). A Dec 23 synthesis sums it up: "selection follows only after declaring the criterion." (Q183). A demand for one continuing actor also forces its memory: "**On the original degree rule, asking the current record to enact one continuing interaction forces a unique coarsest partition of 97 viable preparations into 29 classes.**" (Q175). The same study finds a phase that counts enacted steps from the guard itself: "Thus **n(t)=n(s)+1 mod 4 on every legal edge**, even those leaving viability." (Q176). My reading: given a declared obligation, Force does select, and the record carries its own count of steps. What stays open is whether the start forces the obligation.

**How much is left open, exactly.** One study puts two tests on any change a charge q can make to a target x: a change may bring in no new witness, and every positive comparison must survive (`3-studies/exchange-and-witnesses/admissible-operations/README.md`). The answer is the turn of F18 with one free bit: "F_q(x) = x + e(q) B(x,q) q." (Q206), where "Every assignment of those bits works." (Q207) and "Neither test demands motion." (Q205). If the rule does not depend on names, the bit is the same for every charge: "**One observed change anywhere now forces every turn.**" (Q208). My reading: given the supplied binary completion and a deterministic response indexed by one charge, the two tests fix the form of the response up to one bit per charge; if the rule is also name-independent, one observed move fixes it for all. The study's list of what cannot be recovered stays open.

The closest the record comes to a selection law is one study, sealed in the research archive by Dec 21, 00:39 UTC (`3-studies/exchange-and-witnesses/compose-contact-29199/Join.md`). Two actors reach a fork as exact twins. "An equivariant deterministic selector supplied only swap-invariant inputs must give them the same answer. A scalar pulse cannot select exactly one." (Q145). The past breaks the tie: "The snapshot three enacted sends back contains exactly one of the two edges to D." (Q146). The rule is written in `.obl` words: "take(x,D) = change(ready(x,D), other(b,m(x)))." (Q147). Here m(x) is that old edge and b is a shared pulse. The six sends that follow bring the graph back to the same fork, and "This regenerates the mark for the next fork." (Q148). So memory, a returning cycle and the language make a repeatable choice together, and "Neither an external name nor an arbitrary tie-break appears in the local rule." (Q149). Still supplied: the pulse that picks "repeat" or "switch", the readiness test, and a host that "schedules transactions, retains history" (Q150). My reading: this has the form the register asks for, a choice made from the agent's own record (`gap-providers-007`), with the record keeping its own tie-breaker alive. It does not say where the pulse comes from. This candidate reads history. Under premise P1 (selection reads profiles only) it is excluded; P1 is a premise, neither adopted nor forced. F22's state holds any history that changes the future, and this mark changes the next fork (Q148). (corrected Dec 28, audit M3-43)

One more link, my reading only. What the algebra does give is cycles. The turn undoes itself in two steps (Q141). The guarded crossing returns to its start in three (Q142). The overnight quarter turn returns in four (`gap-results-028`). In October Billy wrote that in a closed system "cycles are endogenous to the system" (`pt-open-038`). No text joins the two. A cycle still does not say which step comes next.

The quarter turn has an exact source from before the overnight work. A Dec 20 study: "Consecutive replies transform by (a,b) ↦ (b,¬a), exactly the input exchange followed by pointwise disagreement with the input" (Q169). That is the same map as the overnight result T(a,b) = (b, 1 XOR a) (`ov-beal-011`). Another study forces a four-step cycle from two local conditions, that every stable output has a predecessor and that no change is undone at once: "These two local conditions suffice even without assuming a period." (Q170), giving "O(y,h)  →  D(y,h′)  →  O(y,h′)  →  D(y,h)  →  O(y,h)" (Q171). A cycle does not by itself give a way to stop (Q184): the same source line adds that "stopping at original fusion needs another history distinction". (corrected Dec 28, audit L4-30)

**The bounded seed was answered, with the rule supplied.** Billy's question of Dec 20, 12:35 UTC, how "A BOUNDED SEED AUTONOMOUSLY GENERATES INTERACTIONS THAT MAKE UNBOUNDEDLY MANY DISTINCTIONS NECESSARY" (`gap-billy-028`), got this at 13:01 UTC: "**We have a constructive answer to the bounded-seed question, under explicit assumptions.**" (`r3-physics-027`). "The initial description and operating rules remain bounded. The occupied substrate grows." (`r3-physics-028`). The reason is a count: "A finite deterministic closed system with \(N\) complete states can have at most \(N\) different autonomous futures." (`r3-physics-029`). A later edition names what is supplied: "Its rule, seed and supply of cells are inputs." (`r3-physics-030`). My reading: once the rule is given, what happens next is fixed, and the test counts how much memory that forced history needs. Growth without bound needs room to grow.
### 8. The other threads

- **Memory.** The question of what must survive is older than the register. A note that Codex dates to Dec 8 to 10 asks the compiler to work out what information must survive for future behaviour to stay correct (`gap-providers-011`). Then: histories merge when their futures agree (Dec 17, Q106). For a given question, the coarsest record that is enough is the partition by that question (register, Q114). In `memory.obl` a worker resumes from its own expression (Dec 20, `r3-architecture-008`). Overnight, memory is "the structure of distinctions that its possible interactions can still expose" (`ov-chain-009`). And there is an exact memory theorem for neighbouring crossings at every length, under a supplied action family (see "Execution and the overnight launch"; Q139). In the quantum case the memory class is the quantum state (part 2). When the task is a choice among permitted outputs, not one exact answer, the memory need not split the cases: "exact single answer admits a partition, shared legal choice can require a cover." (Q180). And a full record of future answers can be silent about what happened: "On the full domain of finite words, every exact completion profile permits every prescribed finite sequence of first-pair decisions. This holds even when the earlier profile is fully specified." (Q200). "The proof distinguishes the retained state from the events one would have to log separately." (Q201). My reading: memory keeps what the future can still ask; it is not a log of events. Two older studies bound this. To read the whole next menu from the record: "Counting the two available choices after the fixed first label gives at least 2^(n−1) states at length n." (Q217), and "It rules out finite reversible storage under unrestricted branching with that decoder." (Q218). And knowing the future is not the same as carrying it: "A future operation may reveal a distinction, an exact implementation may need to carry it silently, or both. Counting future answers and calculating implementation dimension are different optimizations." (Q219). For an exact quantum memory answering sharp tests on all states, the least unassisted dimension is the sum of block sizes: "In finite dimensions, if A is isomorphic to a direct sum of matrix blocks M_dⱼ, the least unassisted memory dimension is Σ dⱼ, counting block flags." (Q220).
- **Causal order.** Billy asked why causal nets were missing. The answer: "A link can tell us that two results are related. It can’t tell us whether one encounter enabled another, or what would have changed without it." (`r3-physics-002`). In a seven-participant run, "The graph returns. The occurrences remain causally ordered." (`r3-physics-003`). Keeping all future relational answers costs "\(n-1\) relative bits" under a supplied donor law (`r3-physics-004`), and "Flipping one sign in the executed four-charge example eliminates every stable assignment while leaving the eight predictive classes intact." (`r3-physics-005`). My reading: order comes from who used what, not from names; this is enabling, not yet enacting.
- **Three costs, not one** (`r3-cost`). Gates: the AND count of part 1. Requests: in Task 85, answering took 2 requests, keeping two contacts ready 3, and restoring the table 6 (Q143), and "We charge one per request including restoration. Latency, hardware realization and the cost of obtaining the menu are outside this unit." (`r3-cost-020`). Memory: the size of the smallest record. Earlier versions put the request counts beside the gate count; they are a different measure. The AND count is the right price only in its own model: "The supplied scalar hit operation is equivalent to one AND only when XOR, constants and fan-out are free:" (Q210), and "A single trace, endpoint, observed rank and shared circuit cannot be priced interchangeably." (Q209). Order is a fourth cost: "This is an explicit example of a conserved local orientation affecting the cost of a legal continuation even when the logical endpoint agrees." (Q187).
- **Entropy.** Billy, Dec 20, 13:02 UTC: "What about critical binary exponential? What about our grand unification of entropies?" (`r3-cost-013`). The answer: "the critical binary exponential can be fully saturated while the Shannon entropy of the surviving information grows only logarithmically in the critical width." (`r3-cost-012`). So very many distinctions can sit with very little entropy. Forcing, lowering entropy and predicting well are "three distinct optimization problems" (`ov-beal-014`). An entropy value needs weights, and weights are supplied (Q113). The Dec 13 link: "When both flat and curved are possible, the law has one bit of entropy. When curvature is forced, it has zero." (Q123).
- **Energy.** Billy asked where the hidden energy is, "orthogonal to entropy, orthogonal to information" (`gap-billy-031`). The answers, Dec 20, 04:08 to 04:31 UTC: as an identity, energy is entropy is "False as a universal identity. Equal entropies can conceal opposite energetic configurations." (`r3-physics-015`); hidden energy can be orthogonal to every available reading: "Yes. There is an exact mathematical formulation through conditional expectation and the existing involution fold." (`r3-physics-016`); and "A system can contain enormous amounts of hidden energy that are dynamically irrelevant to a particular observer under the available coupling." (`r3-physics-019`). A universal version is not shown. My reading: hidden but active energy is the test run twice, with the same present record and different answers after a later contact.
- **Indivisible processes and non-invertible symmetry.** "two preparations can have the same midpoint probabilities and different coherent returns" (`r3-physics-035`), and "No one stochastic map on those columns can give both returns." (`r3-physics-036`). Two routes were closed: the indivisibility "came from its signs, not from its fusion rule" (`r3-physics-038`), and "The broad claim that non-invertible symmetry itself forces persistent memory is false at the channel level." (`r3-physics-039`). In the signed case the indivisibility comes from signs; but the Rule 90 study shows a binary case where one extra bit kept with the reading is enough. So signs are one source, not a requirement. A later study answers Billy's own list, "ONE BIT. SHANNON ENTROPY. NON INVERTIBLE SYMMETRIES AND INDIVISIBLE STOCHASTICS." (Q204), with a rule that is injective (no two finite rows have the same successor, though not every row has a predecessor), "On the CA's finite-support state space the full update itself is injective." (Q203), and still has indivisible readings: "The measured entropy goes from one bit to zero to one, and the uncertainty about \(B\) given the measured bit goes from zero to one to zero." (Q202). So in that model the loss is in the observation, not the law. It does not make the cellular automaton a non-invertible symmetry.
- **Geometry and light.** From a given 45 degree cone (Oct 22, `gap-geometry-046`) to a derived chart of the test (part 2). The core repo does claim a cone result: "**C14. An interior generator gives a light cone.**" (`r3-physics-010`), with cited steps and no fixed unit (`r3-physics-040`). Forcing a causal light cone from recoverable distinctions was asked and not established (`gap-geometry`). Five observer velocities recover 19 of the 20 curvature components (`r3-asks-025`). Gravity and physical backreaction are not derived (`gap-geometry`, `r3-physics`).
- **Outside problems.** The method was pointed at outside problems to find "THE HIGHEST OBELISK ALPHA" (Q136). It found many breaks, corrections and exact results under supplied setups, and closed no famous problem (see "What it was used on, and what came out"). The shared question of Dec 21, 00:33 UTC: "What is the minimum physical and computational structure required to preserve a specified set of future capabilities under every permitted continuation?" (`gap-portfolio-002`). That is the test again, for futures.
- **This collection.** Billy's first three orders after the saved archive ends, Dec 21, 00:27 to 00:33 UTC: "Push everything from your entire context window to a new GitHub repo" (Q135), the search for the highest Obelisk alpha (Q136), and "Literally everything from whole main session and forks, integrated and composed and organized. Please" (Q137). This repository serves the same aim as the first and third (my reading). It is not complete. Billy, Dec 21: "if open-probs/ and downloads/ haven’t been exhaustively investigated then this whole thread remains radically incomplete" (`r3-asks-036`). The last visible recovery state says that work "remains active" (`r3-asks-037`), and "Sixteen other Gemini records still have title-only evidence." (`r3-asks-038`). Neither folder is in this collection.

Each physics thread has the same shape (`r3-physics`, my reading shared): keep a record, ask an answer, and a hidden sign, phase, orientation or history makes two cases collide; a new contact repairs it. The record proves such things once the law, the probe and the weights are given. It does not get the physics, the unit or the firing event from bare comparison.

### 9. In one paragraph (my reading)

In the operator reading the register proposes (not adopted by Billy), two things are other exactly when their order matters. In the free-XOR pricing (a supplied model), combining them is free and the sign their order leaves is the one paid step. (corrected Dec 28, audit L4-04, L4-06) From that algebra come the four charges, the turn, universal computation at three charges, and the cost that P versus NP asks about. Obelisk is one object built on it: an expression whose meaning is what its kept record forces, whose memory is the smallest record that keeps every future answer, and which in the full quantum case is the quantum state. The algorithm is the procedure that reads what is forced. A person with AI sessions applies it to everything, Obelisk included, and each result says what was forced and what was supplied. What is still supplied every time is what happens next: which step, in what order, with what weight. Full symmetry gives silence, and the sign shows an order, given the factors, without recording that a comparison occurred or choosing it (corrected Dec 28, audit L4-05). Billy named that gap in October as the missing dynamics algorithm. The newest work has made it exact. The nearest the record comes to closing it is a choice made from the expression's own history and renewed by a returning cycle, which still needs a supplied pulse. That choice reads history, which premise P1 excludes; P1 is a premise, not forced. (corrected Dec 28, audit M3-43)


## Following the math: one quarter turn, read several ways (Dec 24; corrected after audit)

Billy asked, in this chat on Dec 24: "Keep following the math and logic and geometry and entropy and orthogonality etc". This part follows one rule through those readings. Three independent checkers read the first version against the sources and found 26 errors in it; this is the corrected text (`audit-20261224/`). Checks are in `tools/quarter_turn_check.py` (log beside it). Where no source is quoted, the join is my reading, and it is marked so.

**The rule.** A Dec 20 study: "Consecutive replies transform by (a,b) ↦ (b,¬a), exactly the input exchange followed by pointwise disagreement with the input" (Q169). The two replies are one agreement reading at two successive contacts; the cycle's direction rests on a supplied pivot. Overnight the Beal session derived the same rule by a separate route (`ov-beal-011`), from a two-reading record, both values repeating, and reachability of all four pairs. Checked here: done twice, it turns both replies into their opposites; four times, it gives the start.

1. **Signs (a supplied reading).** Choose to write each reply as +1 for yes and −1 for no; the sources call the signed count "a specified reading". Under that choice the rule is (u, v) ↦ (v, −u).
2. **Algebra.** One study builds "X² = Z² = I,   XZ = −ZX,   (XZ)² = −I." (Q190), where X is the exchange and Z the comparison. The rule is exchange then comparison, the matrix ZX = −XZ, which is a quarter turn.
3. **Geometry.** "A nonzero boundary form gives a square-zero action. Strict interior gives negative square and exterior positive square." (Q228). The cone's elements are pooled tables Q, not turns; it is the action XZ·Q that squares to a negative multiple of I inside the cone. So inside the cone the action is similar to a quarter turn. Checked here: xX + zZ + tXZ squares to (x² + z² − t²)I.
4. **Orthogonality.** Under the sign reading and the plain dot product, each state is at right angles to the next, in all four states. The word "orthogonal" also appears elsewhere for other things, and these are separate uses, not one fact: in the real-case test (Q229; checked here only in its linear-algebra form, not for density matrices), in F17, where ⊥ is a closure on pairs of cases (Q230), and in an uncertified frame reading that speaks of polynomial orthogonality (Q231).
5. **Entropy (needs a law).** Start the pair at (a, no). Watching only the first reply, the preparations merge and then separate; that needs no weights. With a fair bit a (a supplied law), its entropy goes 1, 0, 1 bit, and no stochastic map takes the middle reading to the last (Q232). The Rule 90 study states that "The Shannon entropy is a property of the sampling law on those profiles." (Q269). This example is not new: "This is the exact obstruction in Core, which also gives a separate divisible deterministic hidden cycle with an indivisible reading." (Q270).

**Where a turn appears in the operator route (the Dec 22 synthesis).** "When PTP=0 on the recorded subspace, T exchanges it with its orthogonal image; on the minimal carrier ran P + T ran P, J=2P-I and T anticommute. Thus (JT)²=-I. When the record is invariant, J and T commute on the corresponding invariant carrier." (Q234). The next line in the source: "Both the invariant carrier and the comparison's physical/classical measure must be specified." (Q259). My checks used equal weight per case. Checked here on 1,500 random records, with that measure:

- When the record forces the answer, J and T commute and the answer's entropy given the record is 0 bits.
- When every class is evenly split (under the chosen weights), J and T anticommute on the minimal carrier, (JT)² = −I there, and the entropy is 1 bit.
- In between (a class with 3 yes and 1 no, say), they neither commute nor anticommute.

The Beal route and this one are not shown to be the same turn: "The later Beal predictive-state minimum supplies a different route to a quarter turn. They are compatible, but the bridge identifying their measures and carriers is not yet proven." (Q258). Beal: "Maximal entropy, force and reversibility alone do not select the quarter turn. Reachability across the entire pair space does." (Q235), and "The angle was never supplied." (Q236). No angle is typed in, but each route picks the turn with supplied demands: reachability of all four pairs (whether anything forces it is open), or in Beal's other derivation a two-dimensional span and equal weights.

**Angle, residual and variance agree within one class.** Fork's overnight result already had this: "For the binary calibrated experiment, conditional variance, squared projection residual, log-partition curvature, and squared sine agree" (Q272). Re-checked here for every class of up to eight cases, with equal weights: the rotation's cosine is the class mean m, the residual is 1 − m², the entropy is h₂((1 + m)/2). Over a whole record they come apart. Separately, a Dec 20 study has a quarter turn in Lean from three supplied ports and a supplied transport, on a different object (Q237 to Q239); its link to this rotation is not shown.

**Entropy as fixed bits, under a supplied law.** Under one fair independent switch per state: "Pr(J) = 2^(−c(J)),      H(J) = E c(J) = Σₓ 2^(−number strictly above x)." (Q240). One sum gives the Rényi family of this law (support, Shannon, collision, min-entropy) (Q242). The study was written in answer to Billy's Dec 20, 13:02 UTC question about "our grand unification of entropies", in the same session, right after it (`r3-cost-013`). "the count is 2^a + 2^b − 1 while all 2^(a+b) differences occur including zero. Under fair independent activation H = b + a·2^(−b)." (Q241), and "choosing b = ceil(log₂ m) for m ≥ 2 gives H ≤ ceil(log₂ m)+1 in the complete two-level example." (Q243). In plain words: all 2^m differences can occur, and under fair switches the record's Shannon entropy can be about log₂ m bits, though the record itself takes about 2^(m − log₂ m) values. Checked here: the entropy formula and class sizes for a, b ≤ 4.

**The constant 1.** The register disagrees with itself on whether 1 is free (C1 in the framework walkthrough). F17: "the queries lost are exactly those yielding 1 where every s ∈ S yields 0 (cell 5)" (Q233). Checked here: without 1, everything derived reads 0 at a case where all kept questions read 0. With 1 to 3 random questions on 6 cases, that gives a shortfall about 79% of the time (314 of 400 here); the register reports 324, but its draw is not fully specified. The cone's apex (Q192) is a pooled table equal to zero, a different object from that case; the two are not joined. Zero is special in another way: reversible turns fix it and never reach it from a nonzero state.

## One premise: checked, and it does not hold as I first wrote it (Dec 24; corrected after audit)

Versions 31 to 34 claimed that one premise, "an expression continues as itself", forces the quarter turn, the 29 classes and the fair weights. The audit found that claim wrong. What holds:

- **The premise was my relabel.** In its source, "a repeated question remains itself" is a condition on one two-input contact (a partner meeting a copy of itself stays itself), inside a supplied language: "No fixed nonzero parameter, conditional branch or other gate." (Q261). Without reversibility it does not pick the crossing: "Removing reversibility permits x." (Q260). And "Zero Idle State" (Q246) says a state has two distinct ends; it does not say change never stops. My round-1 conditions (runs of at least two, both readings recur) are my own, close to Beal's.
- **Round 1 restates Beal.** The Beal 10:02 session already derived (a, b) → (b, not a) from a minimum two-reading record (`ov-beal-011`, `q5-001`). My check put the two-reading record in by hand. Reachability and reversibility come from that record size, not from the premise: with three readings, 12 rules survive and none is reversible or reaches every state (checked). And F22's state is the minimal machine by its own text: "is a deterministic machine, and it is the minimal one (cell 39)." (Q262). So minimality is still assumed.
- **The 29 classes rest on the study's own added duty.** "The extra premise here is operational." (Q263), and "This explicitly supplies indefinite continuation as the regime." (Q264). My rebuild reproduces all its counts (`tools/twentynine_check.py`). The eight recurrent four-cycles are already in the study: "After six sends only a forced alternating H,I tail remains." (Q265); "Eight makes the map identity on the eight recurrent four-cycles." (Q266). On them H and I are commuting flips, so their order does not matter; the bit pattern only looks like the quarter turn.
- **The weights do not follow from the premise.** The theorem assumes "Let F be a normalized, splitting, strictly positive real weight on binary return words. Form disjoint pairs from the stated origin, delete AA and BB, and send AB to A and BA to B." (Q267), plus reproduction in every window and finite rank, which F22 does not supply: "A finite number of cells at each instant and unbounded rank coexist." (Q268). The pairing is done by a supplied reader (Q256), not by port updates. The 0011 law from round 1 fails the theorem's own test: at three pairs it emits 010 and 101, words it gives weight 0 (checked). The port-memory line (Q257) is from a different model, under "These are explicit operational assumptions." (Q271).

What survives: in Beal's model, with a two-reading record, the quarter turn is the one rule with both readings recurring in runs of at least two. The 29-class counts are confirmed. The fair law reproduces itself under the pair reader, and the five other laws tried do not. Which step occurs, and why, stays open. Details: `open-questions/ONE-PREMISE.md`.

## Why a step happens at all (Dec 24)

Nothing static forces a step: "Even a unique allowed act can be left unperformed." (Q278). The register made that so. D1: "A query is something that can cause a computation relative to an argument." (Q273). It asked "is a query's meaning its outcome (extensional) or its outcome plus the computation that produced it (intensional)?" (Q274), and F13 answered "Both, separated: a query's _profile_ is its meaning; its _derivation_ is its trace." (Q276), with "Separate occurrence, extensional value, trace and construction." (Q277). So "A prefilled table can have exactly the same entries as a returned table." (Q287).

F2's one existential condition, "At least one distinction exists" (Q275), holds in the frozen world when read statically. Read as performed (a distinction has been witnessed), it fails there and only there. If, in addition, the set of performed comparisons must be fixed by every symmetry (what the source study calls imposing "the stronger demand"; this is anonymity, no names and no positions, which is weaker than premise P2, since a law can single out nothing and still look at a third item, reader record R53-22; the check uses only this invariance; corrected Jan 2, audit N22-01: this said premise P2), every positive comparison is then performed, one orbit (checked, `tools/step_check.py`). The source states this under that symmetry and its own added premise P, which it says "cannot serve as independent evidence for occurrence" (Q284 and the lines around it). (corrected Dec 28, audit L4-10) My position: that reading is the smallest change that makes a step happen. It adds no reader, measure, record size or duty, but it is a reading (reading W), not a derivation, and it says nothing about a next step. Version 91's claim that .obl forces it is withdrawn: .obl's "There Is Only State" and invariant 2 are typing rules for line values, and they do not say an act happens (corrected Dec 28, audit M3-44). Details and the other routes: `open-questions/WHY-A-STEP.md`.

**Reading W.** Billy typed "Adopt that reading" in chat on Dec 24; that is history, not a ground, since there are no adopted laws (corrected Dec 28, audit M3-44). Under reading W, F2 is read as "a distinction has been witnessed". So at least one comparison with outcome 1 has been performed. If, in addition, the set of performed comparisons must be fixed by every symmetry (anonymity, which is weaker than premise P2, reader record R53-22; corrected Jan 2, audit N22-01: this said premise P2) and the space is finite, every positive comparison is performed, then nothing more. With the register's ordered single acts (F20), the Blueprint rule read literally forces nothing in the bare frame, since it needs "An accepted obligation plus a unique viable first act" (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md`, line 362); with an obligation added, F2's minimal pair (one edge) gives one step and no more (`open-questions/SEQUENTIAL-TRACES.md`, corrected after audit L3). (corrected Dec 28, audit L4-10) That file is superseded in part: given a supplied tie-break, an obligation to act at every step and reading I, there is no last step in the sense "never stops" (`open-questions/OBL-TIEBREAK.md`, result 1) (corrected Dec 28, audit M3-44). Further steps would need each performed trace to be a new item (reading I, a reading; Billy's later "Adopt reading I" is history) and a law that performs its comparisons (session-built) (corrected Dec 28, audit M3-44). F21 makes a trace a query on its continuations ("The trace now defines a query.", Q289), a different object from a new item. (corrected Dec 28, audit L4-11) That was the next test (`open-questions/WHY-A-STEP.md`, section 7).

## How a witness happens (Dec 24)

In F15 a witness is a pair the record fails to separate though the query needs it separated (Q290; corrected after audit, version 38 read it backwards). From the turn T_a(x) = x + B(a,x)·a (F18), two identities follow from bilinearity and self-silence, checked exhaustively (`tools/witness_check.py`). Both are cases of an identity already in the collection, "B(T_q x,r)=B(x,T_q r)=B(x,r)\oplus B(x,q) B(q,r)." (Q331); version 38 wrongly said they were not. First, B(T_a x, x) = B(a, x): the turned target is other to its former self by exactly the comparison bit. Second, a probe p sees the change by B(a,x)·B(p,a): the viewer must be other to the actor. Because the turn undoes itself (Q293), a final state cannot tell "fired" from "frozen": both end at y exactly when B(a,y) = 1, half of all states. "Fired" and "frozen" with the same final state are exactly an F15 witness that the state cannot answer "did it fire". One bit kept outside the reversible state removes that witness: given the actor, the before-state and the fired bit are then fixed. F18 says such a record is still to be supplied (Q291, Q292); F20's trace gives it (corrected in the roots section below). My reading: under reading W, the first witness is also the first irreversible record, and occurrence and memory start together (corrected Dec 28, audit M3-45). Details: `open-questions/HOW-A-WITNESS-HAPPENS.md`.

**Do kept witnesses count as new items? No, on the side of meaning.** Items may be specified entirely by their relationships (Q299); reading an item as nothing but its row is my reading (corrected Dec 28, audit L4-13). On that reading a kept witness shows every probe exactly what its actor shows, or nothing if the turn did not fire: as an item it is a copy of its actor (checked, `tools/witness_item_check.py`). Repeats cancel under XOR, and F22 merges 3,616 traces into 15 states at N = 16. Only raw traces grow: "A trace is an ordered collection of enacted interactions" (Q300), combined by concatenation, which does not cancel (Q301). So the Multiplicity premise, "whether each occurrence must contribute separately" (Q304), is yes on the trace side and no on the profile side. I concluded that continuation must come from A1 (Q288, Q302); that held only under reading E and is withdrawn (see the next section): under reading I (a reading), a next step follows in the session-built round process with premises P1 and P2 (`PREMISE-LEDGER.md`), and, in the sense "never stops", in any execution given a supplied tie-break and an obligation to act at every step (`open-questions/OBL-TIEBREAK.md`, result 1); with the register's own traces and nothing adopted it is not forced (`open-questions/SEQUENTIAL-TRACES.md`). (corrected Dec 28, audits L4-12, M3-45)

## How the chain is rooted in the register and .obl (Dec 24)

From the language up: one expression, the query (Q306); one constructor, `other`, self-cancelling (Q307); items may be specified entirely by their relationships (Q299; reading an item as its row is my reading, corrected Dec 28, audit L4-13). Profiles form a binary vector space (Q308), and comparison extends to them (Q309), the .obl word `compare` (Q311). Derived and checked on 349 random tables (`tools/roots_check.py`): pairing a profile with an item's profile gives its outcome at that item, so the comparison is alternating and non-degenerate. The comparison on the space every check used comes from F7 and F8; what the checks chose is the size, that every nonzero element is held by an item, and that all turns count as symmetries (corrected after audit). The step is .obl `turn` (Q312) and `produce` (Q313). With `produce` as the act (one of two forms the register leaves open), a positive encounter produces x + y, other to both inputs. I take a silent pair's performance to leave no item; that is a session convention, and others are used elsewhere (`PREMISE-LEDGER.md`). (corrected Dec 28, audit L4-15) The trace is the record of enacted interactions and never cancels (Q300, Q301); .obl rejects stored records (Q315) and has no trace word. With readings W (F2 witnessed) and I (a reading of F13, Q310; F13 also permits "separate, explicit transformations that report themselves"), the produced trace is a new item with an old item's row (corrected Dec 28, audit M3-46). In the session-built round process, with premises P1 and P2 and the invariant set read as "perform it" (a session stretch of a Blueprint line), its comparisons come next: no last step there, in the sense "never stops" (other session's `continuation.py`, rerun here). With the register's own traces this is not forced (`open-questions/SEQUENTIAL-TRACES.md`). The links not in the register (D1 to F22) are the execution law itself, its rounds, and the symmetry premise, which is in the Blueprint (Q316) and followed through is two premises, P1 and P2 (next section). (corrected Dec 28, audit L4-14; Q289 removed here, since F21 makes a trace a query, not an item) Corrections: the record step is not supplied (F20 gives it), and version 39's "continuation must come from A1" held only under reading E and is withdrawn. Details: `open-questions/ROOTS.md`.

## The symmetry premise, followed through (Dec 24)

The Blueprint's rule (collection guidance in `obl-implementation-edition/Blueprint.md`, not the register) is "A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation." (Q316), with three options when symmetry blocks a choice (Q317). Its neighbour in the same passage: "Merge orders only under a proved interchange law for the selected observations." For `produce`, a round's acts commute, so that condition is met; for turns it is not (audit L3). (corrected Dec 28, audit L4-16) Checked exhaustively at N = 4 (`tools/symmetry_premise_check.py`), the premise splits three ways.
- **Premise P1.** (Billy's "Present state only" of Dec 26 is history; P1 is a premise, not forced; corrected Dec 28, audit M3-47.) If the law reads only the present meanings, then under reading I a trace item is treated exactly as the base item with its profile, and the stopped world is not fixed by the symmetries: the smallest fixed set holding it is all 27 positive comparisons. D1 says everything else must be built from queries (Q318), and a query reads its argument only through comparison (Q319). But the execution law is A1, which F12 puts in a formulation and F20 lets depend on the trace (Q302). So this part is a premise, not a derivation. (corrected Dec 28, audit L4-17)
- **A choice.** A law may still give a priority to particular profiles ("perform x against y only"). That run is one step and stops. With no priority, in the session-built round process (S1), the steps never stop (6, 48, 2,112, 3,134,208). F12 places selection in a formulation (Q320, Q321). An earlier reading here, that in the bare frame every step forces a later one and a stop is a fact about a formulation, is withdrawn: F12 puts every execution law and selection in a formulation, the never-stopping one included, and with the register's own traces nothing is forced, or at most one step once an obligation is added (`open-questions/SEQUENTIAL-TRACES.md`, corrected after audit L3). (corrected Dec 28, audit L4-18) Given a supplied tie-break, an obligation to act at every step and reading I, there is no last step in the sense "never stops" (`open-questions/OBL-TIEBREAK.md`, result 1); with nothing adopted, execution is Free (corrected Dec 28, audit M3-47).
- **What fails without the first part.** If the law could see derivation, the stopped world is fixed by its symmetries and stopping is consistent.

My reading: existence counts derivations and action counts meanings, which is F13's split (Q276). A trace taking part is reading I's enlistment, which is supplied, not derived: "A derived profile is not self-admitting" (Q322) (corrected Dec 28, audit M3-47). Details: `open-questions/SYMMETRY-PREMISE.md`.

**What the grammar gives, and what it does not (corrected Dec 25 after audit).** A law about the pair (u, v), with leaves anchored only at u and v, can only be "nothing" or "every positive comparison" (with the constant 1, add "every silent" and "everything"). With F2 read as witnessed, every law left performs every positive comparison (checked, `tools/bare_law_check.py`). But version 42 called this "a theorem of the grammar", and that was wrong. Leaves can be anchored at any item (Q324), and F12 puts the available anchors and the execution law in a formulation (Q320, Q321). So limiting a law to the pair's own anchors is the no-priority premise itself. And "the law reads only profiles" is a second premise: F20 lets the law depend on the trace (Q302). The symmetry premise is two choices, P1 (the law reads meanings only) and P2 (no anchor beyond the pair). Billy's answer on "no priority" was conditional: "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". The argument given does not meet that condition, so it stands as P1 and P2, premises (`open-questions/SYMMETRY-PREMISE.md`); Billy later typed "Present state only", which is history, and P1 stays a premise. (corrected Dec 28, audits L4-21, M3-47) **What the earlier theorems settle, and Billy's answers (Dec 25 to 26; corrected after the third audit; heading corrected Dec 28, audit M3-47).** Billy: "Idk, just follow the math and logic and all the theorems and proofs that have existed before you", and on 2026-12-26, in the other session: "Present state only". The A1 rigidity theorem (Lean, propext only) proves its result under stated premises. The action leaves each target alone or adds the actor; it is one map on every target (Q332); and every comparison is kept. Then the selector is none or every positive partner, "even allowing arbitrary nonlinear selectors" (Q333; checked over all 65,536 selectors at N = 16 for two actors, `tools/rigidity_check.py`). Applying it to the bare process, which adds trace items instead of rewriting, is my reading. Anonymity is an added premise in every earlier policy theorem (Q334, Q336, Q337). Those policies pick at most one send and can stop, so forcing a next step also needs the whole invariant set performed (Q317). (Corrected Dec 26: Q317 is the Blueprint's, not the register's, and says "retain", not "perform"; the reading is a session's stretch, see `PREMISE-LEDGER.md`.) What a policy reads differs. The Echo and Seventh Participant policies read the present state (Q335); the fork study reads history (Q339 to Q342); Lean `memorylessReturn` limits present-state stopping rules (Q343). Under reading I a trace item differs from its same-profile base item only in history, so history-reading selection allows a stop, as a Dec 23 synthesis also suggests (Q322, Q344). The earlier work does not pick, and the sources do not either. Billy's "Present state only" is history; P1 is a premise (corrected Dec 28, audit M3-47). With premises P1 and P2, the session-built round process and the invariant set read as "perform it" (all supplied), readings W and I then give a next step after every step (`open-questions/SYMMETRY-PREMISE.md`, last section) (corrected Dec 28, audit M3-47). Under the register's own traces this is not forced (`open-questions/SEQUENTIAL-TRACES.md`). (corrected Dec 28, audit L4-19)

## The weights of the session-built round process (Dec 25; corrected after audit)

(Heading corrected Dec 28, audit L4-20: "the bare process" here and below is the session-built round process, `PREMISE-LEDGER.md` S0 to S5, not the register's.) In the session-built round process (S0 to S5), under P2 and from one item for every nonzero meaning (corrected Dec 31, audit N12-07: it said "under P1 and P2", but the round process reads history, so it does not satisfy P1), every meaning has the same number of items after every round (corrected Dec 28, audit L4-20): 1, 9, 649, 3,369,609 at N = 16, by c(r+1) = c(r) + (N/2)(c(r)² − c(r−1)²). The symmetries then carry any item to any other, and applying Q316 to weights (my reading) leaves equal weight per item (checked, `tools/measure_check.py`). That start is a modelling choice. From the minimal start of F2 (two items x and y at N = 4), the counts never even out (21, 21, 50, then 2,101, 2,101, 882), and equal weight is not forced. Whether this weight is the "equal weight per case" earlier sections supplied is not shown. From the full start, a single reading is 1 on a share (N/2)/(N − 1), 8/15 at N = 16. That leans toward "other" by 1/(2(N − 1)), because the zero meaning, which every probe reads as 0, is never produced. Version 43 also said the constant 1 floods the process with nothing. That needed silent comparisons to leave zero-meaning items, which conflicts with the other branch's trace definition (the turned target); under that definition the share stays put and no zero items appear. So the flood is withdrawn. Details: `open-questions/MEASURE-FROM-THE-PROCESS.md`.

## The two quarter turns: one condition, two operators (Dec 25)

The synthesis left the bridge open: "They are compatible, but the bridge identifying their measures and carriers is not yet proven." (Q258). Tested exactly in Beal's model (`tools/bridge_check.py`). The step is one 4-cycle, so its stationary law is uniform (derived). With the current reading as the record and the next reading as the answer, the operator route's condition PTP = 0 holds (Q234). So both routes apply to one system with one measure. But they give different operators. (JT)² = −I everywhere, turning the planes (constant, answer) and (record, record × answer). Beal's step U has U² ≠ −I: it turns only (record, answer), fixes the constant and negates record × answer. Since conjugation keeps squares, for this record no change of basis identifies them. My reading: the routes agree on the condition and the right angle, but Beal turns the record into the answer while the operator route turns the constant into the answer. Details: `open-questions/BRIDGE.md`.

**Every record choice (corrected after the third audit).** Of the 15 ways to split Beal's four states into record classes, 3 meet PTP = 0. For none is JT Beal's step in the state basis: the constant is always a function of the record, JT sends it to minus the answer, and Beal's step fixes it. For the two nontrivial records they are not conjugate either. For the trivial record (nothing recorded) they are conjugate: equal traces of all powers, order 4, four distinct eigenvalues (checked).

**The process never forgets its start.** From F2's minimal start (two items, N = 4), the newest traces dominate, and the ratio between meanings turns into its reciprocal every round (2.382, 0.420, 2.382 …) for ever. The meanings ever reached are exactly the positive closure of the start: from the basis e1, f1, e2, f2 at N = 16, only 6 of 15 (any basis reaches 6 or 10, never 15). An item silent to all others never takes part. A start with one item per member of a closed family stays uniform on it (checked, `tools/start_memory_check.py`; corrected after the third audit). My reading: here a measure is not produced by running; it is a fact about where the running began.

**Which family.** What the process reaches is closed under positive thirds, the hypothesis of the five-family classification (Q345, Q346; written, not Lean, Q347; the population study uses the same closure, Q348). So from a connected start whose span is nondegenerate (the classification's hypotheses; corrected after the third audit) it reaches the full space, the edges on d + 1 or d + 2 marks, or one of two quadratic value-one sets. From one item per member each family stays uniform, and a single reading by a member is a family invariant: at rank 6, 32/63 (full), 5/9, 3/7 and 10/21 (checked, `tools/families_check.py`). So otherness leads in some families and sameness in others; version 43's "otherness is slightly more common" held for the full family only. Which family is set by the given comparison table, which the register leaves supplied.

**Two readings at once.** With a family's own uniform weight, two distinct probes' ±1 readings have the same covariance in the full family whether the probes compare positively or silently: −N/(N − 1)², and exactly 0 over the whole space with zero included, because the readings are orthogonal characters (standard). In every other family the correlation differs between positive and silent probe pairs: for edges on 5 marks, −6/25 against 4/25 (checked, `tools/joint_check.py`). My reading: the full space is where readings are as independent as they can be, and that independence hides whether the probes themselves are other to each other; every smaller family shows it.

**Many readings at once.** In the full family, with its own weight, k probes none of which is a sum of the others give each of the 2^k reading patterns N/2^k times, except the all-silent pattern, which is one short. With a full set of probes the readings name the member, and "silent to all" never occurs (checked at N = 16 exhaustively and N = 64, `tools/many_readings_check.py`). My reading: every pattern of readings is equally likely except "nothing"; the single-reading lean, the pair covariance and the hiding of how probes compare are this one fact.

**What fixes the joint law of several readings.** In every family (one item per member, ranks 4 and 6), the joint law of two or three readings is fixed by how the probes compare with each other and whether one is the sum of the others. In the full family only the sums matter; in every other connected family the comparisons matter too (`tools/probe_relations_check.py`, exhaustive at rank 4, sampled triples at rank 6). My reading: a smaller family turns the comparisons among probes into reading statistics, so it can measure them; the full family cannot.

**The Born tie route and the process weights (corrected after audit H).** The tie route compares two preparations "with the same randomly chosen charge i, then forget i." (Q350), with "any fixed sampling weights" (Q351), and its tie requirement forces "All three weights are 1/3." (Q352). But "The tie principle is equivalent to the probability rule in these protocols" (Q353). At rank 2 the full family is exactly the three charges, and the bare process from one item per charge keeps their weights at 1/3 each (checked, `tools/born_weights_check.py`); from the minimal start it does not. In the study the weights are an output of the tie requirement, not a second input, so this removes no premise. It shows consistency only: from a full start the frame's own weights agree with what the tie forces (identifying the study's random choice of test with item counts is my reading). The Born rule is not derived; the tie requirement is still its one premise.

## What one priority can do (Dec 26)

A formulation can add a priority. The simplest is a law that still reads profiles only (premise P1) but singles out one anchor item w. All 128 such laws at N = 16 and 64 (64 at N = 4) were run through the process under reading I from one item per meaning (`tools/anchored_laws_check.py`). Of those in which some positive comparison is performed (reading W), all but one never stop at N = 16 and 64 (corrected Dec 28, audit M3-48). The one that stops admits, among positive pairs, only items that are both other to the anchor, and it stops after one round. What such a pair produces is silent to the anchor, since B(w, u + v) = 1 + 1 = 0, so the law never selects it again. The others mostly shape where the growth goes: at N = 64, into all 63 meanings, the 62 other than w, the 32 other to w, or 30 of those silent to it. If a selected silent pair produces nothing (as `produce` gives), 8 of the 120 stop instead (checked). My reading, within what was tested (one anchor, full start, six rounds): a priority's usual effect is a different weight. Details: `open-questions/FORMULATIONS.md`.

**Two anchors.** With two anchors each item has one of four reading classes, and a product's class is the sum of its parents' classes. Of the 2^10 laws that admit positive pairs by class pair (N = 16, `tools/two_anchor_check.py`), 62 stop when the anchors are silent to each other, and 31 when they are positive, some after two rounds. On every law, a law stops after one round exactly when no class it produces is a class it admits, and it never stops exactly when the arrows from each admitted class to class + partner class, followed from what it produces, reach a loop (checked, not proved in general). Within this kind of law, one anchor stops in 1 of 7 laws, so two anchors make stops rarer, not more common (corrected after the fourth audit). My reading: a priority never stops exactly when what it produces reaches a loop.

**The loop theorem, proved.** Take any law of the session's round form (selected pairs performed round by round, each pair once) that reads profiles only, run under reading I from a full start (corrected Dec 28, audit L4-48). Draw arrows x → T_x(y) whenever the law selects (x, y), and x → T_y(x) whenever it selects (y, x). Then the process never stops exactly when these arrows, followed from the first round's products, reach a loop; otherwise it stops by round 1 + the longest arrow path. Proof in two lines: a new item always meets every start item, so a reachable loop is run round for ever; and every item made in round r has a parent new in round r − 1, so it ends an arrow path of r − 1 steps. Checked on all 2,172 one- and two-anchor laws (`tools/loop_theorem_check.py`). My reading: whether a formulation ever ends is a question about one finite graph.

## Beyond one qubit, running produces equal weight (Dec 26)

(Corrected Dec 28, audit L4-22: "running" and "the process" in this section are the session-built round process, `PREMISE-LEDGER.md` S0 to S5, with premise P2; "forced" means forced given that process.)

Billy: "Idk, forcibly using obelisk algorithm. Find new breakthroughs if they exist. This is how we answer questions". So the force judgment was run over the whole fibre of the bare record, not hand-picked starts. Given readings W and I, premise P2 (corrected Dec 31, audit N12-07: it listed P1, but the round process reads history), and the session's round process with its counting choices (S0 to S5), only F2's given otherness table on the starting items is left open. (corrected Dec 28, audits L4-21, M3-49) That table also fixes rank and comparison, because the meanings are spanned by the items' own rows (F7). A table is a graph, so the fibre is every graph with an edge; all 202 up to 6 items were run (`tools/whole_fibre_check.py`).

- **Forced over the whole fibre, given the session-built round process (S0 to S5), readings W and I, and premise P2 (corrected Dec 31, audit N12-07: it listed P1, but the round process reads history):** a step happens, there is no last step (the process never stops), and the shares settle into a limit of period at most 2. With the register's own traces, read literally, nothing is forced from any of these starts; with an obligation added, only one-edge starts force one step under the Blueprint's rule (`open-questions/SEQUENTIAL-TRACES.md`, corrected after audit L3). (corrected Dec 28, audit L4-22) That file is superseded in part: given a supplied tie-break, an obligation to act at every step and reading I, there is no last step in the sense "never stops" (`open-questions/OBL-TIEBREAK.md`, result 1) (corrected Dec 28, audit M3-49). (No performance makes zero, by the alternating form.)
- **Forced given that the reached family hangs together and has more than 3 meanings:** the shares end at exactly equal weight per meaning, from every start. That covers 149 starts in the families of 10, 15, 21 and 36 meanings.
- **Why:** counts grow so fast that the newest items dominate, so the shares follow one quadratic map. At equal weight a departure shrinks by a fixed ratio each round. For the full family of rank 2k the ratio is 2^(1−k) (proved from the comparison graph's eigenvalues): 1 at one qubit, 1/2 at rank 4.
- **The exception is one qubit.** At ratio 1 a departure neither grows nor decays, so the start is remembered for ever (31 of 36 one-qubit starts never reach equal weight). In reaches that split into silent pieces, the leading piece takes all the weight unless the pieces are exactly tied (corrected after audit I).

My reading: this reverses the Dec 25 conclusion for connected reaches. Beyond one qubit, equal weight (the limiting share of item counts per meaning, one trace per pair) is produced by running: from every start checked, the process forgets everything about where it began except which family it reaches. One qubit is the one connected family where the start is never forgotten. Convergence from every start is checked (up to 6 items, and random tables up to 9), not proved. (Dec 31: proved for every start up to 6 items whose reach hangs together and has more than 3 meanings, and for 600 starts with twins, `open-questions/CONVERGENCE.md` §6; and since the night of Dec 31 for every start whose reach is connected, told apart by comparison and has more than 3 meanings, `BACKFILL-20261231.md` §8.) Details: `open-questions/MEASURE-FROM-THE-PROCESS.md`, last section.

**One qubit exactly, and larger tables.** At one qubit each meaning comes from the one pair of the other two, so its new share is proportional to the product of the other two shares: each step of the map sends the shares to their reciprocals, normalised, and two steps give back the same shares (`tools/one_qubit_check.py`). The two phases multiply to the same number for every meaning, so their geometric mean is exactly 1/3 each, from every start. Random tables of 7 to 9 items (ranks up to 8, `tools/larger_tables_check.py`): all 57 whose reach hangs together end at equal weight, in families of up to 255 meanings. The contraction ratios are 2^(1−k) for full families (1/2, 1/4, 1/8) and max(d − 4, 2)/(d − 2) for edges on d marks, both proved from the graph spectra (`tools/contraction_ratio_check.py`); the edges ratio rises toward 1. For the quadratic sets the graph spectra (besides 2m: ∓2^(k−1) and ±2^(k−2)) give 2^(k−1)/m = 2/(2^(k−1) ± 1), checked at ranks 4 to 8. (Corrected after audit I: the edges pattern of version 66 was wrong beyond d = 7.) Toward a proof of convergence, four quantities moved one way at every step in every connected reach tested (149 up to 6 items, 29 random of 7 to 9): entropy rises, the ratio of the largest share to the smallest falls, the sum of log shares rises, the sum of squares falls (`tools/monotone_check.py`). At one qubit that ratio is exactly conserved. None can serve as a general proof: from some arbitrary shares each moves the wrong way. Going deeper (`tools/two_step_log_check.py`): the share map is exactly "draw two items by their shares, keep the pair if they are other, take their sum". From arbitrary shares, however lopsided, every start on 11 families up to rank 8 ended at equal weight, so equal weight looks like a global attractor. But every candidate quantity moves the wrong way from some shares; the best, the two-step sum of logs, even from shares with a largest/smallest ratio of only 44 (edges on 9 marks, exact, `tools/region_counterexample_check.py`), so no simple proof yet. (Corrected after audit J: the first version said only from ratios of about 10,000.) A region near equal weight (`tools/two_step_region_check.py`): where the geometric mean of the shares is at least about 55% of the equal share, a search that tries to make the gap to equal weight grow found no double step that does so, on 7 families. But the region is not safe in general: on edges with 11 marks, shares at its edge leave it in two steps (exact, `tools/region_counterexample_check.py`). So the safe region depends on the family and shrinks for the larger edges families. (Corrected after audit J: the first version called this half a proof for every family, with a removal of at least about 4/N, an artifact of a weak search.) Far from equal weight (`tools/far_region_check.py`), the map's largest-term skeleton (max-plus: keep only the biggest product) mostly keeps part of the spread (some grid arrangements keep all of it, others collapse to zero), so it does not reliably bring a lopsided start in. The real map does, from every start tested (log-spreads up to 10,000), in a number of steps that grows with the starting spread (whether in proportion is not shown). What pulls is how many pairs contribute to each meaning, the one thing the skeleton drops. A proof that the count always wins is not done.

**The families are the Pauli Lie algebras.** In the Pauli reading the register proposes (F8 marks it "not yet source-checked"; F4 lists it as OF.3), checked with explicit matrices (`tools/operator_reading_check.py`): the full family of rank 2n is the n-qubit Paulis, the edges on d marks have the combinatorics of the Majorana pair operators, and the hyperbolic and elliptic quadratic sets are the Pauli bases of so(2^n) and sp(2^n); comparison is anticommutation and the sum is the product. Since a commutator of Paulis is 2PQ or 0, a family closed under positive pairs is a Lie algebra. This matches the published "Full classification of Pauli Lie algebras" (arXiv 2408.00081, Theorem 2: free-fermion so(n+1), sp(2^n), so(2^n), su(2^n)), so the collection's five families are of the same types; the two classifications agree on the types but differ in objects and scope (corrected after audit J). My reading: the process is repeated commutators of random basis elements; equal weight attracts at 2^(1−n) for all Paulis, about 2/(2^(n−1) ± 1) for so and sp, and ever more slowly for free fermions (max(d−4,2)/(d−2), tending to 1) (still reaching equal weight at every finite size; an echo with free fermions not thermalizing, given in the first version, points the wrong way and is withdrawn).

**The chain reduced to its foundation** (`open-questions/FROM-OTHERNESS-TO-LIE-ALGEBRAS.md`; Billy: "reduce to the most foundational"). From one primitive, otherness, the register gives a binary space with an alternating comparison (F7, F8). Asked to be irreducible with "other" as "anticommute", that space has one operator form, the Paulis (finite Stone–von Neumann, standard; the register itself only proposes this reading, F8, F4 OF.3). Each .obl word of the bare frame in the chain's table is then an exact operator fact (`tools/foundations_operator_check.py`): `other(p,p)` = 0 is W² = I, `other` is the product, `compare` is anticommutation, the turn is conjugation by the quarter rotation exp(iπ/4·W_a), and `produce` is the commutator. Read through the operator lens (a proof tool; the interpretation is not adopted), the session's round process is repeated commutation. (corrected Dec 28, audit L4-24) The meanings it reaches are exactly the Pauli basis of the Lie algebra the start generates (40 random starts). That is of one of the classified Pauli Lie algebra types, and when the reach hangs together and is larger than one qubit, the process ends at its one symmetric weighting (checked, not proved; proved for every census start up to 6 items whose reach hangs together and has more than 3 meanings, Dec 31, `open-questions/CONVERGENCE.md` §6; and since the night of Dec 31 for every start whose reach is connected, told apart by comparison and has more than 3 meanings, `BACKFILL-20261231.md` §8). Deeper still (corrected after audit K): the collection's Core builds this operator form itself, from its own moves X and Z and an independent complex scalar, and states it: a signed word is i^p XˣZᶻ under its rule "phase: (phase + right.phase + (z.dot(right.x) ? 2 : 0)) % 4" (Q156), "J=XZ has square −I", and Y = iJ needs the scalar. `tools/signed_words_check.py` reproduces this. Its swap sign makes "other" = "anticommute", agreeing with F8's proposed reading (Q158). In the Core's real words, the product of an other pair of words that each square to +1 squares to −1 (the Core's J, a quarter turn); F8 labels "both" as Y, which squares to +1, so this depends on the lift (the Core's J squares to −1, F8's Y to +1; audit K). (corrected Dec 28, audit L4-28: Q369 is about frame naming, not the lift) The sign encodes the comparison's value, (−1)^B, and lives in the centre, but it is fixed by the meanings, so it cannot record that a comparison happened (`tools/sign_record_check.py`). One-bit sign rules with that commutator give exactly two groups, dihedral or quaternion at one place (`tools/record_group_check.py`, `tools/record_premise_check.py`); the Pauli group adds the independent scalar i. Versions 78 to 80 claimed that decisions 1, 2 and 4 plus one reading derive the Pauli form as "the least group"; that is withdrawn. The form is the Core's own construction, agreeing with the register's proposed reading, not a consequence of otherness and the decisions. That gap costs no mathematics, though (`tools/lens_check.py`): for any otherness table the meaning space has a symplectic basis, and its Pauli images anticommute exactly when meanings are other (built from scratch for 51 random tables, ranks 2 to 8; standard in general). So operators are always available as a proof tool, and every operator-proved result about the session-built process holds for otherness and that process without the operator reading (corrected Dec 28, audit L4-24). The interpretation "items are operators" is proposed by the register (F8, F4 OF.3) and built by the Core; Billy has not adopted it. (corrected Dec 28, audit L4-23) And equal weight is the Casimir (`tools/casimir_check.py`): weighting each basis operator and forming Σ w_P·P⊗P, the weightings invariant under the group a family generates have one dimension per simple piece of its algebra (Schur's lemma). On every connected family checked (su(4), sp(4), su(8), so(8), sp(8)) only equal weight is invariant, which is the algebra's Casimir element. On the split 6-set, so(4) = su(2) ⊕ su(2), one weight per piece is free, and that is exactly where the process lets the leading piece take all. My reading: symmetry fixes the weights exactly when the reach is a simple algebra, and above one qubit the process reaches that weighting by running. Why equal weight is a fixed point at all (`tools/killing_check.py`): the number of family members other to a basis operator P is its Killing form K(P, P) divided by −4, because commuting with P twice multiplies an anticommuting partner by 4 and kills the rest. On a simple algebra the Killing form is a fixed multiple of the trace form (Schur), so every meaning has the same number of partners (8, 6, 12, 20 on su(4), sp(4), so(8), sp(8)), hence the same number of positive pairs. So the fact that was ForcedTrue over the whole fibre (given the session-built process) is now a theorem for simple families. (corrected Dec 28, audit L4-22) And the process can be stated entirely in Obelisk's own observables, the readings (`tools/reading_law_check.py`, exact). With r(a) the reading bias of probe a over the current shares, each step gives r′(a) = [r(a)² − W(a)] / [1 − W(0)], where W(a) = Σ_b p(b)(−1)^B(a,b) r(a+b). Composition multiplies readings (`other` is XOR, comparison is bilinear), and keeping only pairs that are other subtracts W. Every probe's next reading is fixed by the present readings and shares. This restates convergence in the frame's own terms; it does not prove it.

## The Obelisk algorithm run on this pass's own results (Dec 26)

Billy: "Literally follow the math and logic and geometry of obelisk and do so forcibly using obelisk algorithm". The .obl words `covers` and `force` were implemented as the dictionary defines them. The pass's results were run through them over 15 cases at rank 4 (five starts, the bare law and two priorities), with the record being what readings W and I, premises P1 and P2 and the session's round law fix (`tools/obelisk_on_itself_check.py`). (corrected Dec 28, audits L4-25, M3-50) On the bare record, "a step happens" and "no last step" (in the sense "never stops", given the round law) are ForcedTrue, while "every meaning reached" and "equal weight" are Free. With a priority, all four are Free. Reach and weights stay free whatever extra start bit is tried on more starts: the two bits named in the first version settle them on five starts but not in general (audit H; the full start minus one meaning reaches everything, and a closed set with one silent member does not stay uniform). My reading: given the session's round law and P2, the algorithm finds the step and its continuation forced, and leaves reach and weights to the starting table; with the register's own traces they are not forced (`open-questions/SEQUENTIAL-TRACES.md`) (corrected Dec 28, audit L4-26) (corrected in version 66: the comparison table is the start's own, F8). Details: `open-questions/OBELISK-ON-ITSELF.md`.

**Counting constructed terms (corrected after audit H).** Weigh all terms of n leaves from the start equally (a supplied counting). A probe's reading is the parity of its leaves' readings, so its share is exactly (1 − (1 − 2r)^n)/2, with r the share of the start it reads as 1: the piling-up rule for XOR (checked exactly, `tools/construction_check.py`). It tends to 1/2 only when 0 < r < 1. A probe that reads all of the start as 1 alternates 1, 0 for ever, and every basis start, F2's minimal start included, has one. So readings all even out only from starts like the full start. (The first version claimed this from every spanning start, and exactly at every n from the minimal start; both were false.)

**But constructed terms are not items.** Billy: "Idk, search deeply and follow the obelisk math and logic and theory". The force judgment over two readings (`tools/constructed_items_check.py`) shows the following. Under readings W and I, zero is never an item (ForcedFalse), because comparison is alternating. Under "every constructed term is an item", zero always is one, and no performed trace is new (ForcedFalse), against reading I (corrected Dec 28, audit M3-51). By analogy only (my reading): .obl's `line` rejects a line whose two ports are equal, "rejects 1-end idle collapse `p == q`" (Q361); it says nothing about whether a term is an item. (corrected Dec 28, audit L4-27) The Dec 23 Drive synthesis: "This derived ninth profile is already algebraically present in the first eight-dimensional space." (Q359), "A derived profile is not self-admitting" (Q322), "A roster supplied by the compiler is not a derivation of enlistment." (Q360). My reading: a constructed term is present as a meaning but becomes an item only by being performed. So the piling-up result is a fact about the meaning space, not a weight on items, and the weights still depend on the start. A wider search of the collection agrees: "A generated profile need not have an original item representing it." (Q362); the .obl checker refuses one as a port: "cannot implicitly cast Profile to Port[{}]: generated profiles are not boundary ports" (Q363); "Granting every nonzero query a port fails immediately in the rank-ten example." (Q364); "A generated profile is a denotation. An admitted actor is an occurrence with permission." (Q365). No source puts a weight on derivations.

## The "supplied" items, searched (Dec 24)

Billy: "find all these answers they're all somewhere to be found". Six readers searched the whole collection for each item this write-up called supplied or open. 110 findings, every quote exact by script: `open-questions/README.md`. In short:

- **Which question:** nobody has to choose. Each item is a question, closure under otherness fixes the family, a history is a question about its continuations, and on directed lines the expressions generate all their own tests. The full proof for the whole algebra is not done.
- **Which step, and in what order:** order and direction are forced (strict containment of forced questions; a built-in phase; the four-step order under minimum memory). Which step is forced once a duty is stated (one survivor of the successful menus). That a step occurs from the primitives alone is not found.
- **Weights:** forced under stated conditions in several ways (every window reproducing the law; erasure; squared overlap from calibration or a tie requirement). The same structure also allows every bias, so the conditions do the work.
- **"Nothing kept":** zero is built; the constant one matters only at the all-zero case, and is built from the probes when that case does not occur.
- **Reaching every state:** forced from minimum predictive memory plus an entry condition; minimum memory is itself a chosen principle.
- **Does the start force its own duty:** no, for the bare primitives (countermodels); yes, once a duty such as a required handoff or one continuing actor is added.

## The three walkthroughs (Dec 23)

Billy asked for three more passes, each in its own session: the formal framework, the `.obl` language, and the algorithm. Each is agent-written, on its own branch, and quotes its sources with file and line. Their quotes were checked by script for existence only: every quoted string of four or more words was found word for word somewhere in the collection or Drive, but 232 were not in the file their block cites, 73 short strings were not checked, and context was not checked (`walkthrough-quote-check/README.md`).

- **The framework** (`framework-20261223/FRAMEWORK.md`, branch `claude/obelisk-framework-walkthrough`, about 14,400 words). Fourteen dimensions from the starting list, and eight more that the list missed: symmetry; identity and sovereignty; communication and direction; conservation, continuation and disclosure; gauge, holonomy and cohomology; generation against execution; probability and weights; time and order. It lists 17 places where the record disagrees with itself. It also cloned Billy's sealed repository `obelisk-research-20261220` and matched all 15,974 of its files to this collection by git hash.
- **The `.obl` language** (`obl-20261223/OBL.md`, branch `claude/obl-language-walkthrough`, about 18,700 words at commit 9176cd59). Core logic, definitions, ontology, Force logic, combinatorics, research and every `.obl` lineage, with 60 tests of its own. Its one-line reading: ".obl is one comparison, applied to its own results, and one test, applied to its own consequences." It lists 15 disagreements. By its count, 82 percent of the 3,271 `.obl` files stay inside the trusted eight words plus `model`.
- **The algorithm** (`algorithm-20261223/ALGORITHM.md`, branch `claude/obelisk-algorithm-walkthrough`). Every part of the test, how it has been invoked (spoken orders, written procedures, Core's `finite`, the `.obl` words, the outside-problem dossiers), what it did, and how to run it again: a protocol, the choices the record leaves open, the known ways it fails, and a worked example (`TEMPLATE-internal.md`, `WORKED-EXAMPLE.md`). Its reading of the orders from Dec 20 on: a verb such as prove, reduce, unify, derive or attack; the word "forcibly"; the algorithm by name; and a grounding rule, with Billy's "NO NEW NATIVE RULES." (`gap-billy-016`).

- **The Beal pick-up** (folder `beal-pickup-20261223`, branch `claude/charming-lamport-jwhw0a`, agent-written; its branch holds a Lean check of five of its files, `lean/check.log` of Dec 25, not of the decoder (corrected Dec 31, audit N12-05: it said "not Lean-checked"); a Codex study compiled later versions from the Codex base and reports that the consolidated evaluator rejects its `B16-decoder.obl` at one derive call, `BACKFILL-20261231.md` §3.8). The overnight Beal record ends as the session begins a step (the recording is cut off; "The last frame is not the server's last state"): "Then agent begins turning existence proof into an algorithm operating on moments alone" (Q227); the record marks it open. The pick-up session finished that step: a decoder that reads only the power means of a list and tells "length p" from the other allowed lengths, with a written proof and exact checks, plus a ledger of 62 Beal results (31 replayed or proved there, 28 not). By its own account it follows the record's method (collide, then find the least added distinction); its decoder proof is a valuation argument of its own.

**Three disagreements that this write-up did not have.** Checked here against the files:

- **Is the slope of the cone derived?** v7: "The shape of the boundary is derived from these invariants, not assumed" (Q211), though v7's `Primitives.lean` lists r = 1 − h among its starting invariants and the "derived" comment was added later. v6: "`Primitives.lean` stipulates the ordered boundary `r = 1 − h` (slope 1 in its own unit)" (Q212). The framework's reading: the shape is derived, and the slope 1 is set by hand.
- **`Classical.choice`.** The dictionary says: "**Executable Kernel Backing (`0` `Classical.choice`, `0` `sorry`, `0` floats, `0` storage primitives):**" (Q213). That holds for `ForceDictionary.log`. Three other logs in the same folder list theorems that use it, for example "'ObeliskFundamental.fibre_iff' depends on axioms: [Classical.choice]" (Q214).
- **Two meanings of "Undetermined".** The dictionary: "budget-capped or open asymptotic queries return `Undetermined` rather than guessing or diverging silently." (Q215). F16 calls that case Unknown and keeps it apart: "Unknown is a property of the checker under C, not of (R, r, q); the spec must keep the two apart in traces." (Q216).

**Copies of the Drive files.** The `.obl` walkthrough copied fourteen Drive syntheses and three recovered texts into `obl-20261223/drive/` on its branch. The algorithm walkthrough copied Drive syntheses and their zips into `5-conversations/20261223-drive-recovery-syntheses/` on its branch (36 files). This branch has no such copies. Whether any of them come into the collection is Billy's decision.

## Beliefs tested in versions 14 to 16

### Changed in version 14

Eleven agents tested six beliefs of version 13 and searched five areas it had not joined in (`prior-tests/`). Newest evidence first. What changed:

| Belief in version 13 | Now | Evidence |
|---|---|---|
| The algorithm is "one test, run in a loop" | It is Billy's "that procedure": the force judgment, meant in its entirety. The loop is how sessions run it, written as a loop only on Dec 18 and in `CANON.md` | Q127 to Q130, `pt-algorithm` |
| Test, Force, register and language are parts | One object, seen five ways | Q30, Q124 |
| The method adds "the least distinction" | A working-method word. The register keeps the coarsest record and cut F24. The newest texts compute a minimum count, not where it comes from. The built `covers` still returns the repair width | Q114 to Q117, `pt-algorithm`, `gap-providers-001` |
| The open problem is enactment and selection | Refined. Who acts is settled. The form of a change is derived under conditions. Whether and which change happens is open, inside a wider open item: questions, selection, persistence, weights, joint realization. It is the same gap as October's missing dynamics algorithm (my reading) | `pt-open`, Q120 to Q122 |
| Later work removed supplied premises step by step | Removed in places, traded in others, and supplied by design in others: every result holds for a declared formulation | `pt-supplied` |
| D7 sits under the 32-word dictionary | D7 is authored and not parsed. The 32 words are a separate candidate beside it. Only "finite-1" is trusted | `pt-language`, `gap-providers-003` |
| The 31 words are the newer form | The order was to drop `model`, with no count named. The 31-word design that carried it out was never built; the built count is 32. By deriving more from less, dropping `model` is the cleaner form if every expression is already a session (my reading) | `pt-language`, `mp-after-016` |
| It starts from otherness and comparison | Holds, but the anchors and one positive pair are assumed. binary × sign is richer than the yes-or-no comparison. No number is a starting object, but bits and counts appear | `pt-start` |
| The cone is derived | Billy states it. One step, the fusion 2-category boundary, has no joining statement | `pt-start-002`, `gap-geometry-008` |
| P versus NP is a side line | It was a main aim on Dec 20, by way of entropy | `gap-billy-029`, `gap-billy-030` |
| The phone ran about three hours behind | Exactly three hours behind UTC, matched to the minute twice. 8:55 PM was the answer at 23:55 UTC, not the 23:59 request | `pt-latest-005` to `pt-latest-009` |
| The overnight sessions are the latest work | They are the latest recorded results. Later the same day four Codex Cloud tasks ran whose text is not in the collection | `pt-latest-001` to `pt-latest-004` |

### Changed in version 16

Seven more agents searched what version 15 still missed (`prior-tests/r3-*`), and one check was run here (`tools/math_check.py`).

| Belief in version 15 | Now | Evidence |
|---|---|---|
| The register's comparison and Core's binary × sign are related readings | The Core's product rule has F8's table as its commutation sign: checked, as consistency. Reading otherness as order mattering is the register's proposal, not adopted by Billy (corrected Dec 28, audit L4-06) | Q156 to Q160, `tools/math_check.py` |
| The four profiles and the four Force answers share names from the overnight on | Two readings of two bits. The names were tied to Force on Dec 20, 12:01 UTC. Billy's two pairs are the two dualities on the answers | `r3-four` |
| Only finite-1 is trusted | finite-1 is a proposed slice, not built yet. It is the same eight words as the midnight compiler, and it is D7 with the test inside | `r3-words`, `r3-architecture-016`, `r3-architecture-017` |
| Free XOR and paid AND is the language's own cost choice | It is the standard AND count (multiplicative complexity) under the usual free-XOR pricing, a supplied model (Q210) (corrected Dec 28, audit L4-08) | `r3-cost-023`, part 1 |
| Task 85's 2, 3 and 6 are costs like the AND count | They count requests. Gates, requests and memory are three measures | `r3-cost-020` |
| Force and P versus NP meet only in a characterisation | The link is exact: the switch is forced false exactly when the formula is unsatisfiable, so reading Force on compact cases decides SAT. The 31-AND target S4 is that question in small | `r3-cost-024`, `r3-cost-026`, `r3-cost-040` |
| The bounded-seed question never closed | Answered under a supplied rule and a growing supply of cells | `r3-physics-027` to `r3-physics-030` |
| The twin study is the one selection candidate | One of three symmetry breakers in the record: a direction rule, a history mark, a third witness. All need something supplied | `r3-asks-005` to `r3-asks-008`, `r3-asks-035` |
| The Observatory is background | It is the system the algorithm is meant to serve. Its test is the same gap as "what happens next" | `r3-architecture` |
| The register is derived | All 29 items are marked supplied, with no Lean file or test attached. It disagrees with itself on the constant 1 | `r3-register` |
| Quantum is a reading added from outside | The register proposes the Pauli reading (F8, "not yet source-checked", Q159); the table identity is checked here as consistency, not as a source check, and Billy has not adopted the reading (corrected Dec 28, audit L4-07). A study states that the memory class is the quantum state when all tests are allowed | Q158, `r3-asks-032` |
| The architecture is ports and expressions | It begins with two fields and the boundary where they meet | `r3-asks-002`, `r3-asks-003` |
| No cone result | The core repo claims a light cone from an interior generator, with cited steps. A causal cone from recoverable distinctions is not shown | `r3-physics-010`, `r3-physics-040` |
| The physics topics were only "not derived" | Several were answered: hidden energy, indivisibility (needs signs), causal order. Light and backreaction were not | `r3-physics` |

## Key facts, with sources

The overnight work states it as its governing test: "We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional distinction that would force the answer." (`ov-beal-002`, UI 7:43 AM, Dec 21)

No overnight file writes the algorithm out as numbered steps. This governing test, Force and the D7 grammar are the closest (reports `O-beal-b`, `O-blueprint`, `O-newest`). The newest numbered statements are older: four moves on Dec 20 (Q66) and six steps on Dec 18 (Q35).

- **The test is the whole-record case of Force.** "In ordinary English, a record preserves a question exactly when every attainable record value forces an answer to that question." (`mp-implfork-005`). Force Logic is the central layer: "Force Logic is the connection between constructing a distinction and establishing what that distinction entails." (`mp-register-009`)
- **Force gives four answers.** In the newest naming (UI 10:15 to 10:42 AM, Dec 21): Is (every compatible case satisfies the question), Isn't (none does), Both (both kinds exist), Neither (no case fits the given conditions) (`ov-chain-008`). A fifth status, Unknown, means the computation ran out. It is not an answer (`ov-beal-006`).
- **Where it starts.** Billy's register: "Obelisk is a language for constructing queries, determining which distinctions matter, and computing what must survive an interaction. Everything begins with otherness. The fundamental mathematical operation is comparison. The fundamental computational problem is preservation." (`mp-register-007`). Its item D7 is the whole starting language: `input`, `other` (XOR), `change` (AND), and outside them the test, `recover(record, query)` (Q88, Q89). The overnight work still names this grammar as the foundation (`ov-beal-003`). Two cautions from the test of this belief: the anchors and one positive pair are assumed, not derived, and binary × sign is a richer signed algebra than the yes-or-no comparison, which records only whether two signed words commute (`pt-start`; the last part is that tester's reading).
- **What acts.** Billy, Dec 20 at 23:41 UTC: "When was this ever not a single launch of an expression i.e. an LLM session i.e. an agent i.e. human LLM both whatever it’s all treated as a sovereign unit unto itself" (`mp-lastturns-004`). The answer: "The expression is already the agent. The launch is already the instantiation. Sovereignty belongs to the expression itself." (`mp-lastturns-005`)
- **The words.** The program's dictionary has 32 words (Q82). They are a candidate that Antigravity and Codex built beside Billy's D7 grammar, not a layer shown to sit on it (`gap-providers-003`, `pt-language`). The newest blueprint proposes a small trusted slice, "finite-1", not built yet, and keeps the rest as "legacy-32" (`mp-implfork-011`, `pt-language`, `r3-architecture-017`). Overnight, the Fork checked them again: "There is no need to introduce a 33rd word for permission." (`ov-fork-008`). In a Gemini session Billy ordered `model` out: "Get 'model' the fuck out of here. Stop all that. An expression is an ai session, that's it. Interchangeable with 'agent'" (`mp-after-016`). He named no count. Gemini carried the order out as 31 words, which were never built (Q19, Q20). The Codex blueprint carried it out without a session wrapper and kept 32 (`mp-implfork-001`). My reading: if every expression is already a session, the word `model` adds nothing, so the form that derives more from less drops it.
- **What it still cannot do.** It does not make anything happen by itself. The overnight work names the gap: "The principal outstanding challenge is closing the remaining gap between an available interaction and self-directed enactment, while accounting for how the admissible interaction space itself evolves." (`ov-chain-005`, UI about 1:07 AM). Or: "how the result of one expression becomes a participant in another expression, without somebody external deciding that it should." (`ov-fork-014`, UI about 3:46 AM)

## The newest synthesis: the operational spine (Dec 22, 23:06 UTC)

It is on Billy's Drive since Dec 22 at 23:06 UTC; a copy is on branch `claude/charming-lamport-jwhw0a`, not yet on this branch (corrected Dec 28, audit L5-05). The recovery effort wrote it as a reading of the overnight work: "This is a source-grounded synthesis, not another verbatim native transcript." (Q104). It adds no new results. It sorts what the five threads did.

Its summary: "The overnight work is best understood as a **progressive reduction of the resource requirements of forced continuation**." (Q98). It splits the work into six layers:

1. Semantic existence: some case fits the conditions, and it has one answer. That is Force (Q99).
2. Observation sufficiency: which pairs of cases the record cannot tell apart. That is the test (Q100).
3. State transition: the record stays sufficient under the allowed operations.
4. Representation and memory: how many future classes must be kept.
5. Acquisition and computation: what it costs to get and use the record.
6. Enactment and selection: what makes one next step happen. "This last layer is not implied by any of the first five." (Q101)

Layers 3 to 5 are in the same list, at lines 29 to 31. Its core statement of the test: "The actual minimal predictive state is the range of F, not the size of X, a geometry's ambient dimension, or a scalar entropy. If all initial compatible states have the same target answer then it is forced." (Q102). Here F is the full list of answers that one case gives to every allowed future sequence of operations.

What it says is still to be proved: "But the central uncompleted integration is a proof of a compositional primitive contract that itself forces the relevant observation family, selection/persistence criteria, weighting and compatible joint realization." (Q103). In plain words: no one has yet shown that the starting rules themselves force which observations count, which next step is taken, and how cases are weighted.

It also maps 15 links between the five threads, and marks each one as a direct import, a shared mathematical result or only a parallel (`CROSS-LANE-EDGES` in its zip). It leaves the gap count as it was: "Existing 121 transcript boundaries are unchanged." (Q105)

### The prehistory (Dec 23, 00:50 UTC)

A second synthesis by the recovery effort traces the overnight results back to exact messages of Dec 17 to 20. Its claim: "The overnight research progressively removed supplied structure from these questions." (Q110). Its own limit: "A dated mathematical antecedent is not proof of direct native import." (Q111)

Two of its sources, found and checked here in the collection:

- **Dec 17, 07:23 UTC, session 35.** "Two distinguishable histories can merge while preserving every future distinction." Here "Let \(P(h)\) represent every answer that can still arise from a history under every permitted continuation." (Q106, Q107). Two histories may merge exactly when their P(h) agree, so the least memory is the number of different P(h). That is the test, applied to histories.
- **Dec 20, 09:29 UTC, session 9.** The passage ends: "That is the next irreducible boundary between what exists as a distinction, what can act as a distinction, and what must actually happen." (Q108). Billy selected it and added: "CONTINUE TO PURSUE THIS HIGH LEVERAGE FRONTIER BREAKTHROUGHS AGGRESSIVELY" (Q109). He sent the same note to about 13 sessions between 09:23 and 09:35 UTC.

What it says remains: "The program must show whether the primitive architecture imposes the operative family of questions, the selection and persistence criteria, weights, and composition-preserving realization." (Q112). A source note added with it makes the same point about the study behind the compression defect: "**Weights are part of the premise.**" (Q113). That study is in this repo, for example `3-studies/otherness/common-29199/Result.md`.

### Execution and the overnight launch (Dec 23, 01:28 UTC)

A third synthesis, `EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md`, came with a pack of 33 source files. Every one of the 33 is already in this collection, byte for byte (checked here by hash). What it adds:

- **The first orders after the saved archive ends.** Dec 21, 00:27:55 UTC: "Push everything from your entire context window to a new GitHub repo" (Q135). 00:30:48: "DEEP RESEARCH PASS ON LITERATURE TRAJECTORIES AND WHERE THE HIGHEST OBELISK ALPHA IS" (Q136). 00:33:07: "Literally everything from whole main session and forks, integrated and composed and organized. Please" (Q137). All three are in the collection with these times, in `conversation/Export.md`, `conversation/Portfolio.md` and `conversation/timeline.csv` under `4-outside-problems/20261222-repo-obelisk-research-20261220/`.
- **The turn is not the crossing.** The register says the turn is "a candidate *ingredient* of the execution law (A1), but not yet a law" (Q140). The guarded crossing of two neighbouring slots is a different operation: "Three positive repeats restore the pair." (Q142).
- **Memory at every length.** Under that crossing law, two comparison tables run the same way exactly when their final blocks, and the pairings inside each block, agree. The source is `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/contacts/Theorem.md`. The synthesis adds: "It is not a derivation of that family from naked comparison." (Q139).
- **What must happen.** "The exact earlier user demand about what must actually happen is not satisfied just because there is a unique visible effect." (Q138).
- **Answer, keep ready, restore.** In one model, answering takes 2 requests, keeping two contacts ready 3, and restoring the whole table 6 (Q143). The fact that a question was asked, and the resources it used, are outside the restored table (Q144). (corrected Dec 28, audit L4-30: there is no clock in Obelisk, so a clock is not listed as missing)

It closes none of the 121 gaps.

### From information to contact (Dec 23, 02:52 UTC)

A fourth synthesis, `RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md`, came with 55 source files from the research archive sealed at 00:39 UTC on Dec 21. All 55 are already in this collection, byte for byte (checked here by hash). It puts the earlier results in order of logical dependence:

1. Incidence and future equivalence fix which distinctions a chosen set of questions can recover.
2. A rank test measures what was forgotten. Under a supplied two-copy protocol, its error can act as a trigger.
3. A trigger, a permission and an actual run are separate things.
4. "A history mark can break a current symmetry and be renewed by a return; memory cost is a function of what can be read, written, and retained, not raw ambient dimension." (Q154). This is the twin study of part 7.
5. Once a future experiment is fixed, exact decoders and lower bounds make sense.

Two of its points join the open question. Asking is not derived: "A question is not derivable from the transition relation merely because evaluating it is deterministic." (Q151). And a choice can be made from history (part 7). Its own limit: "No general endogenous selection law, all-size efficient SAT solver, P vs NP settlement, or physical dynamics follows." (Q152). It also shows that the search Billy asked for at 00:30 UTC on Dec 21 ran: "The ten targeted arXiv searches run between 00:33:17 and 00:33:49 UTC December 21" (Q155). No final ranking is in the capture.

### The proof bank (Dec 23, 03:49 UTC)

A fifth synthesis, `PROOF-BANK-AND-MEMORY-LAW.md`, came with 163 source files from the same sealed research archive. All 163 are already in this collection, byte for byte (checked here by hash). Its points that join the account:

- **What cannot be resolved is what a symmetry fixes.** Its replay of 4,096 menus (Q165), joined to the frame-query result (Q164). See part 7.
- **A repair must be a new read.** "A new label computed solely from r can never distinguish an already-collided pair." (Q166).
- **Why there is a geometry.** The inner-product condition of part 2 (Q161 to Q163).
- **Memory is not the visible action, and description is not storage.** "a bounded description does not imply bounded storage, and zero entropy for a fixed seed/tick does not imply finite predictive state." (Q167).
- **A certificate defect.** A generated certificate dropped its width and budget and claimed a false one-gate obstruction; Lean rejected it. The synthesis concludes that every "compiled" statement must be scoped to its exact file and hypothesis.

It closes none of the 121 gaps.

### Ten more syntheses (Dec 23, 18:19 to 21:15 UTC)

Ten more syntheses came with source packs from the same sealed archive. For nine of them, all 3,146 source files are already in this collection, byte for byte (checked here by hash). The eighth pack (12 MB) is over the Drive connector's 10 MB limit and was not downloaded; the two source folders it names, `admissible-operations` (231 files) and `multi-cut-complexity` (194 files), are in the collection under `3-studies/`. Their main joins are in parts 1, 2, 7 and 8 of the account, quoted from the collection files where possible.

- **`WITNESS-TO-AUTONOMY-AND-COST.md`** (18:19 UTC). A relation changes who can act: a witness becomes the sender (Q181, Q182). Choosing among permitted outputs needs a cover, not a partition (Q180). An oscillator has infinitely many future classes under a supplied law. A second certificate defect is recorded.
- **`CROSSINGS-CONTINUITY-AND-ADMISSION.md`** (18:42 UTC). The crossing law opens later distinctions but does not pick the next request. Joint support is not marginal answers (Q179). A profile derived from others does not admit itself.
- **`GAMMA-FROM-RETENTION-TO-SELECTION.md`** (18:56 UTC). The two fields give the half law (Q177), with one active two-variable law (Q186). In a finite system, keeping history and fusion exclude each other: "Exactly 12 crossing-compatible assignments: eight retain history and reject fusion, four accept fusion and erase history." (Q178). A selector follows once an obligation is declared (Q172 to Q175, Q183). A phase counts enacted steps (Q176).
- **`FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md`** (19:23 UTC). The quarter turn before the overnight work (Q169). A four-step cycle forced by two local conditions (Q170, Q171). Order is a cost, not time (Q187). Predicting answers does not predict permission.
- **`OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md`** (19:30 UTC). The route from two replies to the cone, with its sources (part 2, Q188 to Q195). Composition is not free: "It is not valid to reuse a pair chart independently on overlapping slots without charging the decoding." (Q199). A relation that lasts blocks new distinctions: "The very parity that made the relation durable obstructs a new distinction." (Q198).
- **`PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md`** (21:15 UTC). A public record limits what private information can stay coherent, under a stated interface. B can be read back from K exactly when every positive pair is told apart by a third profile, that is when K(K(B)) = B (Q221), and the synthesis adds: "a third profile can force a new distinction, but not necessarily an operation" (Q225). Stripping a premise, made exact, and invariant and repair as one test in two directions (Q222, Q223).
- **`ROUTING-AND-RELATIONAL-QUOTIENT.md`** (20:52 UTC). Restoring what is visible is weaker than a true reversible return. If every update is injective and branching is unrestricted, an exact decoder of the whole next menu needs at least 2^(n−1) states (Q217, Q218; a written corollary); overwriting escapes the bound. "Distinct programs can merge at a common endpoint without violating injectivity of one fixed program." (Q224). Reading the future and carrying it are different costs (Q219, Q220). A concrete case: 25 variables and eight equations need dimension 64 in general but 128 with Pauli operators.
- **`MULTI-CUT-COMPLEXITY-AND-ADMISSION.md`** (20:24 UTC). The turn is forced up to one free bit, and one observed change forces every turn (Q205 to Q208). The AND count prices only its own model (Q209, Q210). S4 is the satisfiability indicator of one fixed four-variable template, and its 31-gate bound still has an open equality case. The HC4 rank test does not carry over to HC5. Two Lean files it names could not be fetched by the recovery effort; both are in this repo, with the SHA-256 values the recovery records (`recovery-check/README.md`).
- **`RECURSIVE-MEMORY-AND-OBSERVATION.md`** (19:52 UTC). The full future record can be silent about every event (Q200, Q201). A reversible rule with indivisible readings (Q202, Q203). In that experiment, learning an unknown subgroup through a stated oracle and storing it have different exact costs. In a braid experiment, sign, query cost, capacity and linear rank are four different things.
- **`RECEIVER-HANDOFF-20261223.md`** (on the Drive from 11:20 UTC; Drive modification time 18:36 UTC) (corrected Dec 28, audit L5-14). How to verify the recovery without the 11 GB download. It notes: "Native session status: Mini out of play until Jan 3." (Q185).

None closes any of the 121 gaps.

## The latest: the overnight sessions (Dec 21, 00:40 to about 13:49 UTC)

**What they are.** After the last saved export, work went on in four Codex threads begun on the Mac mini: Blueprint (the same thread as the last saved session), Fork, Beal and Atlas, with Portfolio material folded in. A dossier records the Mini "asleep/offline" at 03:45 CT on Dec 21 (Q367); the recordings mix Mini, Cloud and account views (`pt-latest-003`); and the recovery says the Blueprint header "is not proof that any work continued on the Mini after disconnection" (Q368). (corrected Dec 28, audit L5-02) The recovery's chain index "preserves the midnight foundations, the accumulation from about 6 AM, and the last visible answers near 10:47–10:49 AM." (`ov-chain-001`, `ov-fork-001`, `ov-beal-001`, `ov-atlas-001`). These texts are read off screen recordings. The reports mark what is exact visible text, what is reconstruction and where gaps remain. The newest recovery kit, on the Drive since Dec 22, says: "The 121 overnight dialogue gaps are separate; no unseen transcript content has been invented." (`ov-new-001`). In UTC the overnight runs from 00:40 to about 13:49 on Dec 21. The Mac mini shows offline by 14:28 UTC (`pt-latest-012`). At 16:35 UTC four Codex Cloud tasks are listed under "Today": a polynomial joint decoder, a review of the December P versus NP results, a grid-fold readout and a prime-obstruction review. None of their text is in the collection (`pt-latest-001` to `pt-latest-004`).

**Thread by thread.** Six readers read every overnight report in full (588 claims, `claims/O-*.jsonl`; reports `reports/O-*.md`).

| Thread | Phone times | What it did | Last thing visible |
|---|---|---|---|
| Blueprint | Sunday 8:55 PM (23:55 UTC) to 10:42 AM | Proved the small language deterministic and set out direction. In the morning: the four Force names, a set update that keeps every compatible case, a fast decoder for one family. The production compiler stayed unchanged (`O-blueprint`). | A request at 10:42 AM timed out with no separate result (`O-fork-146`, `O-fork-147`). |
| Fork | 12:19 AM to 8:17 AM | Removed "permission" and "contact" from the foundation. Derived XOR from fusion. Found an evaluator bug, marked a release blocker (`O-fork-011`). At 5:47 AM, maximum entropy at both ends forces one reversible wiring, and a self-return was refuted (`O-fork-055`). 6:48 AM: the compression defect. 8:17 AM: a P versus NP characterisation, not a proof (`O-fork`). | Billy's 9:57 AM request to join three threads has no visible answer (`O-fork-091`). |
| Beal | about 6:44 AM to 10:47 AM | Random F18 turns and their convergence; the observer counted inside the system; an exact paid cost (reported Lean checked); a quarter turn under supplied conditions; an arithmetic decoder (reported Lean checked). The F18 turn is not the geometric quarter turn (`O-beal-b-013`). | After 10:47 AM an algorithm on moments alone was started, with no result (`O-beal-a-072`). |
| Atlas | about 1:44 AM to 10:49 AM | Audited and graded results, with Obelisk fit as 20 percent of the score. Kept its results apart from what the primitives force (`O-atlas`). | "No completed result after10:49 preserved." (`O-atlas-051`) |
| Portfolio and Reductions | Dec 20 to Dec 21, 00:33 UTC | Asked: "What is the minimum physical and computational structure required to preserve a specified set of future capabilities under every permitted continuation?" (`gap-portfolio-002`). Its layers do not reduce to one number. Main claim: the cheapest way to generate something can be far from the cheapest way to run it reversibly (`gap-portfolio-005`). Written arguments, not reviewed. Atlas imports the question; the others pursue related questions (`gap-portfolio`). | The 00:33 UTC report. Billy's 00:30 UTC request for the highest Obelisk alpha has no final answer in the capture (`gap-portfolio-011`, `gap-portfolio-027`). |

**Midnight to about 1:40 AM (Fork and Blueprint).**

- XOR is derived, not assumed: a distinction that must survive fusion and must not depend on the shared interior has to be XOR or its complement (`ov-fork-005`, UI 12:35 AM; a Lean version at 12:53 AM). This assumes the private and shared parts vary independently. `other` is already XOR in the register, so this is a second route to it (`pt-supplied-020`, `pt-supplied-021`).
- Memory: "An expression’s memory is the structure of distinctions that its possible interactions can still expose." (`ov-chain-009`, UI 1:00 AM). The smallest sufficient memory is the closure of the distinctions under the allowed contacts (`ov-chain-010`).
- Under binary, bilinear, mutual, name-free comparison only two interaction laws remain: silence, or the parity of shared incidence. One positive meeting rules out silence. What makes an enabled interaction happen stays open (`ov-chain-011`). Bilinear is close to the register's own F8; name-free is added (`pt-supplied-022`).
- The words were cleaned up. "Permitted" was retired: no permission word is needed among the 32 (`ov-fork-003`, `ov-fork-008`). "Contact" was retired as an undefined starting term (`ov-fork-024`). `reuse` reduces to `covers` (`ov-fork-009`).
- The midnight compiler accepts only a bounded part of the language: finite named cases, reading columns, `other`, `change`, `covers`, `force`, `prove` and `refute` (`ov-fork-011`). It must keep the whole promised observation boundary, because comparison alone loses identity (`ov-chain-012`).
- Force Logic was extended to taking part itself: taking part forced, abstaining forced, either possible, or no local response (`ov-chain-004`).

**About 5:45 to 10:50 AM (Fork, Beal, Blueprint, Atlas).**

- The Fork's strongest lead is the compression defect: the part of a comparison that escapes the record. Its rank is the least extra dimension needed for reuse (`ov-chain-013`, UI 6:48 AM; written proofs, partly Lean checked).
- Entropy is recast as recoverability. Force comes before probability: a free answer is not yet an entropy value (`ov-fork-018`). Forcing an answer, lowering entropy and predicting well are three different aims, so what must be kept depends on which one is asked (`ov-new-008`, `ov-beal-014`).
- Beal: under stated premises the next step is a quarter turn, `T(a,b) = (b, 1 XOR a)`, reported Lean checked (`ov-beal-011`). The premises are supplied: "Whether that reachability follows from a more primitive Obelisk requirement remains open." (`ov-beal-012`). By 10:17 the reports add that the quarter turn is not picked in general (`ov-beal-013`).
- Beal: the exact number of paid `change` steps for one circuit model is reported proved in Lean. It is not a P versus NP result (`ov-beal-015`). Putting the observer inside the system removes the outside controller's advantage (`ov-beal-016`).
- Geometry: "The geometry is representing consequences of the distinctions and their composition. It supplies no independent dynamics." (`ov-fork-016`, UI 7:29 AM). Billy had set this scope earlier, at UI 4:57 AM: geometry will never establish dynamics (`O-fork-032`; the rebuild shows only his opening words). A Dec 22 survey records Billy's note of Dec 21 that the cone is derived, not a starting object (`mp-after-010`; a digest, the note itself is not in the collection).
- Blueprint, UI 10:15 to 10:42 AM: the four Force answers get their newest names (above). For one declared model the Force answer has a direct procedure with polynomial bounds, explicitly not a general theorem (`mp-after-004`, `ov-chain-019`). None of this went into the production compiler: "General theorem/compact algorithm were reference work, not incorporated into production compiler or independently certified in Lean." (`mp-after-006`, `ov-chain-020`)
- P versus NP: the Fork gives a conditional characterisation and says the unrestricted question stays open (`ov-fork-021`, `ov-chain-017`).
- Where it stops: Beal's last visible work turns a proved decoder into an algorithm that reads only observed moments, unfinished (`ov-beal-019`). At UI 9:57 AM Billy asked to join three long sessions toward P versus NP. No answer is visible (`ov-new-002`).
- Atlas audited outside results overnight. Its totals, 2,660 across 161 groups, count graded assessments, not verified new theorems (`ov-atlas-016`).

## The last saved session: Dec 20, 18:04 UTC, to Dec 21, 00:40 UTC

Billy opened it: "OK LOOK WE REALLY NEED TO ACTUALLY SOLIDIFY AND LIKE FINALIZE THE BLUEPRINT AND INTRICATE DETAILS OF THE .OBL LANGUAGE" (Q77). Its full text is `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`, with an implementation fork (22:11 to 23:17 UTC) and 14 stages of output listed in `EDITIONS.md` (`mp-implfork-016`).

- **Interaction.** "Two expressions can directly interact precisely through a shared port on the fusion boundary." (`mp-lastturns-006`). Meeting, admissibility, enactment and influence are kept apart. A shared port does not mean anything ran (`mp-lastturns-007`).
- **Two missing laws, from the register.** "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone." (`mp-peer-015`). These are A1 and A2.
- **A1 in part.** Under stated conditions (preserve every comparison, respect the actor's symmetries) the only way one expression changes another is the turn `x + B(a,x)a`, reported Lean checked. What admits or triggers it is not derived (`mp-editions-012`, `mp-implfork-007`, `mp-mainearly-005`).
- **A2.** The obligation and permission layers the AI had added were withdrawn as its own additions (`mp-lastturns-005`, `mp-mainearly-011`). A supplied selection law does force each next step, but "The forward and reverse laws are individually deterministic. The existing primitives do not choose between them." (`mp-peer-018`)
- **Determinism.** Proved for the small question language (Q23). Not broken for identical complete inputs (`mp-lastturns-003`). Not established for the axioms alone (Q25). The register's definition (F14): same program and same inputs give equal outputs and equal traces, across runs and machines (`mp-register-021`).
- **Direction (00:40).** "I would withdraw the suggestion that the architecture generally requires an independently supplied direction bit." (`mp-lastturns-016`). The ordered transformation keeps the order. The smallest records to keep are exact: 4 bits to decide new answers and 7 bits to decide whether a transfer completes, in the four-question model (`mp-lastturns-017`).
- **Memory.** Conservation, Lean checked: for reversible questioning, the original state equals the transcript plus the next state (`mp-mainearly-015`). If the record must survive every pair of turns, it must tell every input apart (`mp-mainearly-016`).
- **Build plan.** `.obl` for meaning, Rust to run it, Lean 4 to check it, Python for experiments, the Swift Core frozen. Go for a bounded private core. Hold production and public release (`mp-implfork-014`). "The trusted pilot admits only the finite-1 subset in section 5 of the blueprint." (`mp-implfork-011`). Known defects: two engines give different collision witnesses for the same rows, and one certificate exports the wrong width and budget (`mp-implfork-012`, `mp-editions-018`, `mp-editions-019`).
- **Where the 32 words came from.** "The author defined the small language in ArkenOS. Antigravity and Codex then developed the 32-word finite candidate." (`mp-editions-002`)

## The foundations: Billy's register (in place by Dec 18)

A copy is in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`. The register was rolled back to F22 at the author's request on Dec 18 (Q18 and Q88 to Q90 cite it).

- **Starting objects.** Items, and otherness between two items: nothing is other to itself, otherness is mutual, and at least one difference exists. A query is otherness read from one anchor item. That anchor is what `input` means (`mp-register-006`, `mp-implfork-009`).
- **Is, isn't, both, neither.** F5 builds the four query profiles from any positive pair (`mp-register-008`). They are profiles, not Force answers. The register's own proposed match between the two sets of names differs from the overnight naming (`mp-peer-005`, `ov-chain-008`).
- **Every run has a formulation (F12).** Admitted cases, available queries, required outcomes, permitted constructions and cost are declared. A result holds only for its formulation (`mp-register-011`, `ov-new-005`).
- **Determination is derivation (F17).** An answer is fixed by the readings exactly when it can be built from them. So recovery gives a formula, and failure gives a separating pair (`mp-register-013`).
- **Turn, crossing, trace, state, memory (F18 to F22).** A trace is the ordered list of interactions. A state is the class of traces with the same observable futures (`mp-register-014`). F22's claim that every generated query enacts itself as a trace is still open (`mp-register-015`).
- **Charge is derived (D6).** Charge, fusion, pairing, turn, crossing, state, memory and force are listed as not primitive (`mp-register-004`).
- **Minimality is the coarsest record that is enough.** The register says "the coarsest sufficient record for q is the partition by q itself" (Q114). The least addition to a record that is already kept, the minimum repair the working method uses, was item F24: "For an existing record R that must also recover a target q, the minimum supplementary alphabet size is" a stated count (Q115). Billy had F23 and F24 taken out on Dec 18 (Q117). F24's own note: "Keeping R fixed and adding `⌈log₂ K⌉` bits is not always optimal overall. In 84 of 400 cases," a fresh code for the whole record is smaller (Q116).
- **Where the small language was first written.** On Dec 18 at 20:31 UTC Billy asked: "IS ALL OF THIS NECESSARY? STRIP OUT EVERYTHING THAT HASN'T EARNED A SPOT" (Q118). The answer at 20:38 UTC: "No. The 209 definitions were excessive for the language itself." (Q119). It cut the language down to one kind of expression, a question, and one constructor, otherness. D7 holds the same grammar.
- **Constants are an added assumption.** A constant 1 cannot always be built from comparisons (`mp-peer-016`, `mp-register-012`).

## Earlier statements of the test (Dec 12 to 18)

The clearest numbered version is older than the latest session. It is from Dec 18, 19:23. It says "The entire algorithm follows." and gives six steps (Q35).

| Step, as written | In plain words |
|---|---|
| 1. Specify what is admissible. | Say which cases are possible. |
| 2. Specify what survives observation. | Say what you keep of each case. That is the record. |
| 3. Find two possibilities that collide. | Find two cases that look the same in the record. |
| 4. Determine whether they disagree on something required. | See if they need different answers. |
| 5. Derive the least additional distinction that separates them. | If they do, add the smallest thing that tells them apart. |
| 6. Repeat after composition. | Put things together, and run it again. |

If there is no such pair, the record forces the answer.

**Every run ends with four answers** (Q4 to Q7, Q32): what is forced, what you supplied yourself, the smallest repair, and the next thing that cannot be reduced. To find what you supplied, take away each assumption in turn and see if the result survives (Q42).

**A "no" is a result.** When the test fails, it gives the pair that breaks the claim, and then the exact thing that must be added (Q36).

**Where it starts, in earlier text.** One axiom: "The singular axiom from which it has all propagated." (Q53). Charge and otherness: one thing is other than another (Q10). The algebra is "binary x sign" (Q51). There is no global clock and no metric at the start (Q11), and no "words, metrics, ratios, angles, numbers, predicates, ordering, coordinates" either (Q75). Shape and motion must come out of it. These starting statements are not one settled start. The Dec 13 message did not say which axiom it meant, and the AI then asked which of three statements it was (`mp-peer-004`). A Dec 20 overview says: "These formulations are historically related. Their complete mathematical equivalence remains an open foundational question." (`mp-peer-023`)

**What it cannot do.** It cannot choose the question (Q12, Q13). It cannot say whether nature supplies the missing thing (Q37).

### How the parts fit (Dec 13 to 20)

On Dec 13 a session was asked to "compile the actual Obelisk algorithm from binary × sign in its entirety" (Q50). It built Core (Q49). Its answers describe one machine with two parts.

1. **The algebra.** "binary x sign" (Q51): an exchange, and a sign. "The crossing bit implements AND. Disagreement implements XOR. With constants, those operations can express any finite Boolean function." (Q52, Q45)
2. **The test.** The same session's first answer: "it determines whether the record contains enough information to recover that answer. If it doesn't, it produces a counterexample exposing the missing distinction." (Q47, Q1, Q38)

The small `.obl` grammar writes the same two parts down. Its two operations, `other` (XOR, disagreement) and `change` (AND, the crossing), are the algebra. Its one judgement outside the language, `recover(record, query)`, is the test (Q18). That grammar has no parser. Its formal form is a 24-line Lean file that defines `input`, `other` and `change` and ties them to the recovery theorem (Q76). The built 32-word language keeps `other` and `change`, and does the test with the words `covers` and `force` (Q68).

A word of caution on "crossing". In Core's wording the crossing bit is AND. In Billy's register, `change` (F9) is AND, and the crossing (F19) is a different thing: an actor passing through another factor and turning it (`mp-register-003`).

### The same test in ten places

Newest first.

| Date | Where | What it says |
|---|---|---|
| Dec 21, UI 7:43 AM | Beal, overnight, rebuilt from a screen recording (`ov-beal-002`) | "We seek two admissible realizations with the same retained record and different answers to that question." Then the smallest added distinction. |
| Dec 21, 00:11 to 00:27 | The last turns of the latest session (Q3, Q8, Q33) | "Strip everything supplied." Then "exhibit the recovery", or show "exactly what is missing" |
| Dec 20, 02:21 | An AI overview in session RECOVERY AND SYSTEMATIZE (Q66, Q67) | "Find the distinctions it preserves. Find the distinctions it collapses. Determine whether the collapse changes a required consequence. Establish what additional information would repair it." Billy answered: "Pretty solid. Good work." |
| Dec 18, 19:23 | The closing synthesis of session COMPARISON (Q35) | The six steps above |
| Dec 17 or later | v7 `CANON.md` (Q4 to Q7), and a study README (Q39) | "What is forced?", "What is supplied?", "What is the minimum repair?", "What is the next irreducible reduction?" |
| Dec 17 | v7 referee note (Q36, Q38) | The same test. Core "returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient" |
| Dec 13, 12:31 | Session "Write A Theorem", asked to use the algorithm only (Q2) | "If two cases share a record and require different answers, that record is insufficient." |
| Dec 13 | Session "Locate the Obelisk algorithm" (Q47 to Q50, Q52, Q53) | First answer: the algorithm decides "whether the record contains enough information to recover that answer". Asked to compile it "from binary × sign in its entirety", the session built Core. |
| Dec 12 | `Obeliskal-Theory` glossary (Q1) | "tests whether a requested answer is constant on each class of cases with the same available record" |
| No date | A Lean file (Q40) | Names the three parts in the program: `collision`, `protection` (smallest repair) and `closePartition` (smallest state to keep) |

Other lists carry the same name and differ. They are readings of the method in other sessions, not the main line. Most are in dossiers packaged on Dec 21 and 22: four steps in two different orders (`F-outside-047-001`, `006`, `007`), a five-stage loop (`F-outside-048-002` to `006`), the steps Split, Map, Force, Check, Repair (`F-outside-049-001`), a different set of four "Canon questions" (`F-outside-049-003` to `007`), and conjecture, probe, collide, extract, certify (`F-outside-045-001`). One session proposed a five-stage verifier (`S-sessions-051-012`). They keep the middle, a collision and the smallest repair, and change the start and the end. The name is sometimes used for something narrower: the signed multiplication inside Core (`S-sessions-042-065`), or one rule for which pair acts next (`S-sessions-048-055`).

## How the versions relate

Newest first.

| Version | Date | What it did |
|---|---|---|
| The overnight sessions | Dec 20 evening to Dec 21 late morning (UI) | Kept the 32 words and the D7 grammar. Derived XOR from fusion, memory as a closure, the two possible interaction laws and, under supplied premises, a quarter turn. Retired "permitted" and "contact". None of it went into the production compiler (see "The latest"). |
| The last saved session | Dec 20, 18:04, to Dec 21, 00:40 UTC | Settled what acts (one launch, one sovereign expression). Put Force Logic at the centre. Defined interaction through shared ports. Derived the turn under stated conditions. Kept the 32 words as a versioned interface over the D7 grammar (Q84, Q83). |
| 31 words (Gemini) | Dec 18 to 21 | Billy ordered `model` out, naming no count: "An expression is an ai session" (`mp-after-016`). Gemini carried the order out as 31 words (Q19). Codex carried out the rule without a session wrapper and kept 32 (`mp-implfork-001`). The 31-word version was never built (Q20). |
| `.obl` | Dec 18 to 20 | Turns the test into a language. The small grammar builds a question from `input`, `other` (do the two differ?) and `change` (are both true?), with one judgement outside it: `recover(record, query)` (Q18). That grammar has no parser. A 24-line Lean file defines it and ties it to the recovery theorem (Q76). The built language is the 32-word Rust `obelisk-lang`, which runs for finite tables (`reports/A-obl-001.md`). It has no word `input`, and it retires `recover`: the test is done by `covers` and `force` (Q68). `force` gives one of four answers: infeasible, forced false, forced true, free (Q74). |
| Register D1 to D7, F1 to F22 | by Dec 18 | Billy's foundations: otherness, comparison, the four profiles, Force, the turn, trace, state and memory, and the D7 grammar (see "The foundations"). |
| v7 | Dec 17 or later | `CANON.md` turns the test into the four-question loop (Q4 to Q7). |
| v5 and v6 | v5 by Dec 5, v6 Dec 15 | Hold the test as a proved statement (Q15). v6 took it over from v5 with "Proofs unchanged" (Q16). |
| Core | Dec 13 | Runs the test on finite tables as one of its operations, `finite`: "Compile a finite decoder or return a collision. Optional probes give minimum repair." (Q69, Q17, Q38). The caller chooses the operations and their order. Core does not run the loop by itself. It was compiled from binary × sign when a session was asked for the algorithm "in its entirety" (Q49, Q50). The "Frozen" package is the first version, with 9 source files. The later one has 12. |
| v4 | Dec 8 to 9 | Set the starting point: expressions exist, they may compete and compose, energy drives them, and time is not the main driver (Q14). The test is not in it by name. It is a separate lane, not the root: its README says v5 and v6 remain separate lanes (`mp-peer-006`). |

## Where the parts came from

Most of this is from before Dec 11. Billy said to take everything from before about Thanksgiving (Nov 26) with a huge grain of salt. The table shows only when a part first shows up in the files read so far. It does not show that the older form is right.

| Part | First found | What the text says | Source |
|---|---|---|---|
| Compare, then loop | Sept 22 | Billy: "put the different arguments in question next to each other and assess them relatively, algorithmically loop through that process" | Q54 |
| Charge | Oct 19 | Billy: "if there's a charge in the latent space maybe that's a catalyst." | Q55 |
| Is, isn't, both, neither | Nov 12, 22:12 | Billy: "here it is. Nagarjuna Is Isn’t Is both Is neither" | Q56 |
| No dynamics yet | Oct 23 | Billy: "we don't have a dynamics algorithm or anything" | Q120 |
| Is what you keep enough? | Oct 27 | An approved line: "A state at a moment is what the next moment depends on: given the state, the earlier history adds nothing." | Q65 |
| Same now, different later | Nov 14 | A maths study: two cases "that become indistinguishable under the proposed reduced description but have demonstrably different future fluctuation laws" | Q59 |
| Things that are not A | Nov 16 or 17 | Billy: "the only real approach at the outset is to deterministically define a discrete set of "things" that are not A" | Q57 |
| Finding the way by exclusion | Nov 17 | A note to an agent: "Founder asks whether algorithm is better characterized as an anti-signal walk" | Q58 |
| Same now, different later, in Obelisk | Dec 4 | "same configuration can hide different futures" | Q60 |
| What must survive | Dec 8 to 10 (Codex dating) | A note asks the compiler to work out what information must survive for future behaviour to stay correct | `gap-providers-011` |
| Compete and compose | Dec 8 | Two expressions with the same two ends "compete". Two that chain through a middle one "compose". | Q61 |
| The four answers as two pairs | Dec 9 | "Four states in two opposed pairs: is and is not; is both and is neither." | Q62 |
| Charge and otherness | Dec 12, 02:12 | "it is just charge and otherness" | Q10 |
| binary × sign | Dec 12, 07:55 | "the axiom is the algebra. y = binary x sign" | Q51 |
| The test, compiled | Dec 13 | Core is built | Q47 to Q49 |
| The test, for histories | Dec 17, 07:23 | "Two distinguishable histories can merge while preserving every future distinction." | Q106 |

Three readings made here, from the table:

- **The test.** Its question, is what you keep enough, is there by Oct 27, for one answer only: what the next moment depends on (Q65). Two cases that look the same now but differ later show up in a maths study on Nov 14 (Q59), and in the Obelisk record by Dec 4 (Q60). The glossary states it as the test, for any answer, on Dec 12 (Q1).
- **Otherness.** It has an older line: the four answers (Q56), the things that are not A (Q57), and the question of finding the way by exclusion (Q58). The notebook page below is in the same line.
- **Language.** It turned around. In September: "language is a convention to communicate meaning, it isn't the meaning itself." (Q63). On Dec 20: "The language is the logic is the math is the meaning is the memory" (Q30).

## The notebook page

Billy sent the page on Dec 20 at 02:30, right after the answer that stated the test as four moves (Q66). His words: "Pretty solid. Good work. How’s it tracking vs my shroom doodles?" (Q67). Under "Model Calls" the page says: "X is. List Y and Z that aren't. X is not. List Y and Z that are." It puts a thing beside what it is not. The first answer about the page (Dec 20, 02:32) makes the same link: "You're trying to obtain the identity of something through its relationships to alternatives." (Q43, Q44). That answer was hidden in the session copy. Its text is in the saved session file. A second answer, 16 minutes later, said the first had overstated how far the drawings were ahead of the mathematics (`S-sessions-048-009`). The page itself has no date. The second answer says the drawing was shown to another tool on Dec 9 (Q21).

## What it was used on, and what came out

From the results search (`gap-results`), newest first. "Lean checked" means the source says so. Nothing was run again here.

| Line | Latest standing |
|---|---|
| Beal (Dec 21 morning) | Quarter turn: exactly one four-step cycle, with nothing about angles or space supplied, reported Lean checked (`gap-results-028`). The general extremum theorem is written only (`gap-results-029`). A universal order-four law was refuted (`gap-results-030`). Primes and power means: for a prime p of 5 or more, equal power means up to degree p − 1 force all entries equal in a stated range, reported Lean checked at UI 10:41 to 10:47 AM (`gap-results-024`, `gap-results-026`). The spine calls it a historical report until the file is found and run again (`gap-results-025`). The algorithm on observed moments alone was started and not finished (`gap-results-027`). |
| P versus NP | Always a characterisation, never a proof (`gap-results-016`, `gap-results-019`). The Dec 13 force procedures are exact but exponential on one family (Q131, Q132). It was a main aim on Dec 20: "SOLVE P VS NP OR FIND THE OBSTRUCTION" (`gap-billy-030`). |
| 31-AND bound on S4 (Dec 12 to 18) | Open. No circuit and no 32-AND lower bound (`gap-results-011`). S4 is the satisfiability indicator of a four-variable 3-CNF template, so this is the Force-to-SAT question in small (`r3-cost-026`). |
| K11 cut menus | Open, between 2^30 and 3 × 2^29 (`gap-results-012`). |
| Entropy inequalities | The nine-mode extension failed in 240 of 283 stored lists. The endpoint theorems stand (`gap-results-001`, `gap-results-003`). |
| Codes, SIC, quantum memory | Codes: Lean checks an implication from imported inputs, and a proposed rate was refuted (`gap-results-002`, `gap-results-006`). SIC: one narrow exclusion, no new sporadic SIC (`gap-results-035`). Quantum memory: a written argument (`gap-results-040`). |
| Physics | The sources deny having derived a causal cone, curvature, a physical time unit or a universal decay law (`gap-results-042`, `gap-results-045`). |
| Atlas grades | 2,660 at the end. They count assessments, not verified new theorems (`gap-results-048`). |

What this shows about the method in practice (the searcher's reading, and mine): it is good at finding where a claim breaks, and at turning a supplied setup into a small exact result. It has closed no famous open problem. In each line, the result that matters is what had to be supplied.

## What is not settled

Newest first.

1. **What makes the next thing happen.** Overnight: "closing the remaining gap between an available interaction and self-directed enactment" (`ov-chain-005`), and how one expression's result becomes a participant in another "without somebody external deciding that it should" (`ov-fork-014`). The reachability, minimum memory and persistence used overnight are supplied, not forced (`ov-beal-012`, `ov-chain-015`). Before that: the register asks for two laws, A1 (what can happen) and A2 (what is chosen) (`mp-peer-015`). A supplied law forces each step, but the primitives choose no law (`mp-peer-018`). The last saved answer leaves open whether one continuation or the whole set of possible interactions is the result (Q22, Q34). In D7 this is the open item: "which permitted interaction is enacted" (Q90). The register also fixes its form: "Selection must be a total function of the agent's record with a fixed, specified tie-break." (`gap-providers-007`). Who acts is settled, and the form of a change is derived under conditions; whether and which change happens is open (`pt-open`). With nothing adopted, the verdict on whether a change happens is Free (the D6 amendment, `mp-peer-015`); whether the frame forces its own law of enactment is the open question (corrected Dec 28, audit M3-43). Billy's own wording: "HOW A BOUNDED SEED AUTONOMOUSLY GENERATES INTERACTIONS THAT MAKE UNBOUNDEDLY MANY DISTINCTIONS NECESSARY" (`gap-billy-028`). The same gap was named in October as the missing dynamics algorithm (Q120; see "The whole, in one thread", part 7). The nearest candidate law picks from a history mark that a returning cycle renews, and still needs a supplied pulse (Q145 to Q150). It reads history, which premise P1 (selection reads profiles only) excludes; P1 is a premise, neither adopted nor forced (corrected Dec 28, audit M3-43). Full symmetry gives silence; the record has three symmetry breakers, a direction rule, a history mark and a third witness, and each needs something supplied (`r3-asks-005` to `r3-asks-008`, `r3-asks-035`).
2. **"100% deterministic".** Proved for the small question language (Q23). Not broken for identical complete inputs (`mp-lastturns-003`). Refuted for the claim that the saved state alone always forces one direction before the next request (Q24). Not established for the axioms alone (Q25). Overnight, one model is deterministic over the whole set of compatible outcomes, under its own assumptions (`ov-chain-007`).
3. **What the primitives force and what is added.** Most results, old and new, need something supplied, and the test says exactly what (`ov-beal-012`, `ov-atlas-018`; earlier reports `S-sessions-026`, `033`, `035`, `038`, `046`; Q26).
4. **Physical meaning.** Light cone, decay, curvature and entropy as energy are open or need added premises (`ov-new-014`, `ov-beal-020`, `ov-fork-020`).
5. **P versus NP.** A conditional characterisation, not a proof (`ov-fork-021`, `ov-chain-017`). The link to Force is exact: reading Force on compact cases decides SAT (`r3-cost-024`, `r3-cost-040`). What is open is the cost. It was a main aim on Dec 20 (`gap-billy-030`), by way of entropy (`gap-billy-029`).
6. **Production.** The newest results are reference work outside the production compiler (`mp-after-006`, `ov-chain-020`). The trusted first edition takes only a small part of the language (`mp-implfork-011`).
7. **The word `model`.** The built dictionary has 32 words. Billy ordered `model` out (`mp-after-016`). The Codex blueprint dropped the session wrapper but kept the count (`mp-implfork-001`). My reading: the rule "An expression is an ai session" leaves the word nothing to do. (corrected Dec 28, audit M3-52: a sentence that put this to Billy to decide is removed)
8. **Two sets of four names.** The four profiles (is, isn't, both, neither) and the four Force answers are different objects. The newest naming gives the Force answers the same four names (`ov-chain-008`). The register's own proposed match differs (`mp-peer-005`). A frame must be chosen to link them (Q28). The 31-word design orders the Force answers as in Belnap's logic, with Free lowest and Infeasible highest. In Belnap's usual naming that would swap "both" and "neither" against the overnight names (`gap-providers-016` to `gap-providers-018`; the swap is that searcher's inference).
9. **Is keeping and recovering the centre?** The Observatory answer of Dec 21, 00:15 UTC, in the background folder, says that making "recovery, retention and transfer the organizing principle" had missed what two sessions had already found insufficient (`O-newest-063`). The newest synthesis organizes around keeping and cost again (`O-newest-002`). Neither text answers the other. The architecture search reads it as more than a tension: the Observatory's next test, whether an independent participant can make the missing move, is the same gap as "what happens next" (`r3-architecture`).
10. **The minimum repair.** The working method adds the least extra distinction (step 5 of Dec 18, the minimum repair of `CANON.md`, the overnight governing test). The register keeps only the coarsest record that is enough, and its least-supplement item, F24, was taken out on Dec 18 (Q114 to Q117). Which one the method means is not settled. The built language already computes the repair width: when `covers` fails it returns the first colliding pair and the number of extra bits needed (`gap-providers-001`, `gap-providers-002`). That is the F24 quantity, with the old record kept fixed.
11. **One frozen text.** The definitions of the 32 words exist in three wordings, one error name differs, and the new Force answer names are in none of them (`r3-words`). The register treats the constant 1 as available in D5 and as an added assumption in F4 and F17 (`r3-register`).
12. **How old the idea is.** None of the 172 readers of the older folders found this algorithm, the test in a loop, written down before December. Before then there are other procedures, such as motion laws for the cone model and designs for how expressions meet. Most of them were never adopted. The parts that last are in "Where the parts came from". A search for the name itself found it in no plain-text file of `6-older`. Outside Obelisk, the starting point "has established antecedents in automata theory, observability and predictive-state representations." (`mp-parallel-004`)

## The leads from the first session

- **Notebook page:** found and read from the photo, `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Notebook.jpg`. The cone, the orbit, "Model Calls" and "This is top down" are all on it. The first answer about it was hidden in the session copy, and is now recovered (Q43).
- **"STRIP AWAY THE SUPPLIED ...":** found in session `01a29078`. That run ends on ".obl. Ground everything in .obl." (Q29). The line "The language is the logic is the math is the meaning is the memory" is in the other session, `01a29203` (Q30). It came after the AI had tied every record to an `.obl` file. The AI then noted: "I treated `.obl` as a label on the record." It read the line as saying that "the expression itself has to carry the operation, its meaning and what survives for the next operation" (Q64).
- **The 32-word test:** most likely the demand to list the 32 words with their definitions (Q31). It is in 16 of the 150 saved session files. The full list is in `reports/A-obl-000.md`.
- **The Dec 8 message:** found in the original print of that conversation (Q14).
- **`CANON.md` and `obelisk-core`:** Core runs the test as one operation (Q69). It was built on Dec 13 (Q47 to Q49). `CANON.md` states the loop around the test in words. Neither is the origin, because the test was already proved in v5. The study protocol that study notes link to, `SIDE_STUDY_PROTOCOL.md`, is not in the collection.
- **"v6 has no running version":** v6 holds the proof. A word search of its program files for "collision" found only two game scripts (`engine/games/check.py`, `response_game.py`), and neither is a general program for the test. The general program is `obelisk-core`, in another folder. The readers of the v6 documents found no other statement of the algorithm in them.

## The Codex recovery count

In this repo, master v10 (the 3.26 GB set) says 177 of 891 capture gaps are open. By thread: Atlas 27, Blueprint 17, Beal 97, Fork 31, Portfolio 5 (Q91; the reports label the threads T01 Atlas, T02 Blueprint, T03 Beal, T04 Fork and T05 Portfolio, Q93 to Q96). On the Drive since Dec 22 (not in this repo), v11 says 121 remain: Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0 (Q92, `ov-new-001`). Every thread went down; 121 is the recovery's newer count of the same kind of boundary. Whether they are a subset of the 891 is not stated. (corrected Dec 28, audit L5-10)

## Corrections

**Version 123.** On the user's request, everything was saved and the Drive files added after the Dec 22 copy are being published into `new/drive-obelisk-20261222-to-20270102/` (the repository is public, by the user's choice). The deep pass's own scratch files are saved as a redacted archive (`session-archive-20270102/`). The Drive copy runs on the MacBook, which stopped it after two batches (36 files) when it slept; strings that look like API keys are replaced by `[key removed]` (59 strings in 6 files), and a check found every published file intact and key-free. A stopped earlier run left commit `8683b8eb` with wrongly altered copies; the next batch replaced all of them. Still to do: the rest of the Drive copy with its lists, and the new files of the 12 GB v11 recovery master.

**Version 122.** Audit X6 confirmed the visual atlas session's proof of Conjecture E (atlas 13, `8c72d6cc4`, 02:17:46 UTC Jan 2; wording in atlas 14, `4d1935e22`): 16 GM₂ ≥ ‖Γ̂_ABΓ̂_BC‖² + ‖Γ̂_BCΓ̂_CA‖² + ‖Γ̂_CAΓ̂_AB‖² for every pure fermionic Gaussian state of three parties, with 16 best possible, so GM₂ ≥ 0; GM₂ = 0 exactly for states built from pairs (Conjecture E*); GM₂ ≤ (k/2) log(125/81), k the smallest party's modes, with its maximizers. Audit X6 (0 high, 0 medium, 3 low; `candidates-20270101/audit-X6/`) re-derived every step by hand, found no hidden hypothesis and no counterexample, and built the atlas's Lean files (Lean 4.15.0, Mathlib v4.15.0): all 14 build, and the 138 theorems of the Gaussian files use only the three standard axioms; Lean covers the determinant inequalities, while the step from states to determinants, the party symmetry and the sharpness family are on paper. So the central open problem of this deep pass's cross-family result is settled, by another session: the sign and zero-set statements of Theorems G and H and the one-mode theorem are special cases, and the referee's conjectured GM₂ ≥ T²/48 (X2-14) is proved and sharp. The atlas proves Theorem 1 itself and does not use this deep pass's Theorem M. On the sharp constant of Proposition H′, the atlas's bound gives only Tr(P − P²)/8 when A is maximally mixed (below 3/16); audit X6 found a numerical lead, a trace inequality without logarithms that would give the sharp 1/4 for every W. CROSS-FAMILY, the register, the handoff and STATE now say all this.

**Version 121.** Audit X7 of version 120's local theorem (16 findings: 4 high, 1 medium, 5 low, 6 confirmed; `candidates-20270101/audit-X7/`) confirmed the theorem and the structure of its proof: the analyticity in ε, the exact three-part splitting on the zero set (tested on 60 exact zero-set points at 60 digits), the second-order coefficient there, the compactness step and the pieces for singular Q; attempts to break it at 50 digits found nothing. The four high findings were one error repeated in CROSS-FAMILY, STATE and version 120: the region the theorem leaves open is P with at least one eigenvalue in (δ, 1 − δ), not P with every eigenvalue in [δ, 1 − δ]. On the true open region the least observed ratio is lower than the value quoted from the smaller box and falls slowly with the dimension (1.018 at n = 10, δ = 0.05). The medium finding: the first-order formula near projectors, on which the proof rests, had no written derivation; the derivation is now in the proof. Low findings added the uniform-remainder argument, why the splitting respects diag b and E, the trivial cases, and credit to audit X5 for the zero-set characterization.

**Version 120.** A local theorem on the sharp constant of Proposition H′ (CROSS-FAMILY): in each dimension there is δ > 0 such that GM₂ ≥ ¼ Tr(P − P²) for every admissible pair whose P has all its eigenvalues within δ of 0 or 1, whatever W is. The proof combines the first-order expansion near any projector (audit X5's formula, rederived here through a Schur complement), the exact direct-sum structure of its zero set, the second-order expansion near pure AB, the duality for orthogonal Θ, and compactness; the δ is not explicit. Both tight regimes are now inside proved territory; what is open is P with at least one eigenvalue in (δ, 1 − δ), where the observed ratio stays above 1 (corrected after audit X7; the commit message of this version repeats the wrong complement, "eigenvalues in [delta, 1 - delta]"). Checks: `candidates-20270101/checks/sharp_near_projector_check.log` (50 digits). Also: the Jan 2 late-parent supplement was downloaded directly from the Drive and verified byte for byte (its SHA-256 matches the MacBook receipt, its 20 internal checksums verify, and its six objects are the exact Git blobs in this repository), so reader R69's reading through the branches covered the same bytes (`backfill-20261231/JAN2-0200-DRIVE-FILES.tsv`).

**Version 119.** Two independent audits applied. Audit N23 of version 118's Jan 2 fold-in (26 findings: 6 medium, 20 low; `audit-20261228/N23.jsonl`): a redraw rate holds only for equal starting weights (the general factor is 1 − 24m); a quoted "such a phase" regains its reference; the directives to this deep pass were acted on, each after a user message in this session, which the files cannot attribute; what reader R69 checked of the coordinating lane's notes is stated exactly; the transcript times come from JSON copies read on the MacBook and not checksummed here; plus dropped conditions and counts. Audit X5 of the sharp-constant paragraph of CROSS-FAMILY (26 findings: 4 medium, 9 low, 13 confirmed; `candidates-20270101/audit-X5/`) found no mathematical error and corrected four things: "exactly two regimes" was false (near every projector the first-order ratio is at least 1, and tight on direct sums of the two regimes); the duality argument was not a proof (it now has an explicit purification, checked by hand); the first pairing test was weak (replaced by X5's test on 757 spectra); and the pairing reduction is the concrete form of a step the coordinating lane proposed, now credited. With X5's confirmations, the sharp bound GM₂ ≥ ¼ Tr(P − P²) is now proved near pure AB for every W (a uniform second-order expansion) and near P = 0 for orthogonal Θ (by the duality), and the coordinating lane's two-dimensional theorem is rechecked, so the sharp constant reduces to the pairing conjecture. Still open: the sharp constant (in [3/16, 1/4]) and, pending audit X6, the visual atlas session's claimed proof of GM₂ ≥ 0.

**Version 118.** The Jan 2 round was folded in (`BACKFILL-20261231.md` section 16): readers R63 to R73 (656 records, every quote checked at its cited line), including the 16 transcripts of the Jan 2 02:00 Drive archive (`backfill-20261231/MANIFEST-jan02-0200-transcripts-from-macbook.tsv`) and a new lane, `frontier/quaternionic-descent`. Corrections made in place: Turok's Pauli.lean now proves that the handoff's two fixture forms meet every hypothesis of the converse, with Pauli lifts that need a supplied phase i (AUDIT l.60), not that the fixtures' actual receipts are these lifts (K5, K8 and section H's open item stand); the ledger's universality result carries its conditions (with the supplied two-sector controls and routing Hadamard, encoded, even number of marks, a supplied non-real phase for all of SU); the description of the coordinating lane's item 7 for this deep pass gains its third part, the revisit of the priority corrections; the Finster interval is unchanged. STATE gained the exact witness row (Observer 49), a redraw rate for one more family, the Jan 2 supplied-model results on the joint-closure line, and a note that the visual atlas session claims a full proof of GM₂ ≥ 0 (atlas 13 and 14), unverified here, with audit X6 in progress. The candidates gained partial results on the sharp constant of Proposition H′ (`c0d0c2d4b`). The verdict is unchanged: none of O1 to O4 is forced. (Corrected after audit N23.)

**Version 117.** Audit N22 of version 115's night fold-in applied (`audit-20261228/N22.jsonl`; 21 findings: 0 high, 6 medium, 15 low). The quote checks and every count passed. The medium findings: older lines still called anonymity P2 (WRITE-UP l.229 and l.231, the premise ledger); two Codex sessions that read the deep pass before their results were missing from the readers' list (their transcripts say so); after the pins the framework lane's audit 18 lists a supplied decision ("all of it") as forced, which section 15 now reports (O1 stays supplied); and conditions were restored for the symmetry law, the balance comparison (the public rank and a permission to see the hit) and the one-mode summary in STATE. The low findings restored dropped conditions and fixed counts and names. In the candidates, credit was corrected: the visual atlas session proved paper 03's Theorem 1 independently, 106 seconds before `THEOREM-1-PROOF.md` (`visual-atlas/GAUSSIAN.md` at `e99629536`), and peer lanes proved a floor GM₂ ≥ (3/16) Tr(P − P²) for every W in Proposition H′'s setting and reduced Conjecture E to one determinant inequality, proved when its three matrices commute. The verdict is unchanged.

**Version 116.** Audit X4 of Theorems M and M′ applied (`candidates-20270101/audit-X4/`; 17 findings: 0 high, 2 medium, 8 low, 7 confirmed). No mathematical error was found; an end-to-end check from state vectors, which does not use the determinant formula, agrees to 3·10⁻¹⁵, and adversarial boundary and singular families (checked at 60 digits) found no violation. The two medium findings narrow the credit: the one-mode and square constructions and their Loewner bound are paper 03's own (its equivalent block and M_eq, proved there by the matrix Cauchy inequality), so what is new is a second proof by the convexity of c, the composed argument, the singular boundary by density and continuity, and the restriction M_A ≥ M_B. The low findings fixed the write-up of the extension step (continuity of the construction, not of R), the density argument, a continuity pin, rank-one blocks (only ⪰ holds), the padding sentence, and the names of the Lean variables. The one-mode bounds of paper 03's Theorem 4 stand as proved.

**Version 115.** The night round of Jan 1 to 2 was folded in, and the candidates gained a proof and two reductions.
- *The night round* (`BACKFILL-20261231.md` section 15): readers R52 to R62 (688 records, every quote checked at its cited line), including the 15 Codex transcripts of the Jan 1 evening archive, moved off the MacBook and checked against the archive's own index (`backfill-20261231/MANIFEST-jan01-evening-transcripts-from-macbook.tsv`). Corrections made in place: the Codex Finster lane's directed computer-assisted proof at 23/200, which with its Report 139 gives W's uniqueness on 23/200 ≤ κ ≤ 7/50 + 2/(5·2^35) (corrected Jan 2, audit N22-09); step 338 landed with Lean; the grain lead withdrawn; a second condition on the subset-rank count; F8 derived; and the P2 line of `STATE.md` (l.11) and of `open-questions/SYMMETRY-PREMISE.md`: anonymity is weaker than P2 (reader record R53-22). After audit N22 the two reading-W lines of this page and the rounds line of `PREMISE-LEDGER.md` say the same (corrected Jan 2, audit N22-01: this entry had named this page for the STATE line). The joint audit's section 6 and its release graph were updated. The verdict is unchanged: none of O1 to O4 is forced.
- *Assignment 7 of the coordinating lane* (`98474f95c:new/joint-acquisition-frontier/NEXT-IDLE-WAVE-20270102-0048.md`, an agent-written note): `candidates-20270101/THEOREM-1-PROOF.md` proves paper 03's determinant theorem; audit X3 found no mathematical error and narrowed the credit (Lemma 1 is the paper's own first step; an equivalent general determinant is in arXiv 2410.08284 and 2612.38483).
- *Theorems M and M′* (`candidates-20270101/CROSS-FAMILY.md`, written proofs; audited as X4 in version 116): a completion of paper 03's own reductions to (m, m, 2m) and to (1,1,2), whose construction and Loewner bound are paper 03's. With paper 03's Lean inequalities, rebuilt here (`candidates-20270101/lean-rebuild/`), they complete the proof of its Theorem 4 bounds, 0 ≤ GM₂ ≤ ½ log(125/81) when some party has one mode; the step from states to the four Lean numbers is written and checked by script, not in Lean (corrected after audit N22, finding N22-04).
- *New Drive files* of 01:55 to 01:58 UTC Jan 2 are recorded in `backfill-20261231/JAN2-0200-DRIVE-FILES.tsv`; their round is being read.
- *Unchanged:* the chain and verdict of this write-up.

**Version 114.** The manuscript candidates of Jan 1 were added in `candidates-20270101/`. The request's text is item 10 of the coordinating lane's agent-written dispatch note NEXT-TEN-RESTORED-FRONTIERS (e45d68db6, 21:12 UTC), relayed into this session as a user message (attribution corrected after reader R60).
- *Three Dec 19 papers, checked against primary sources:* 24-cell contextuality, fermionic multi-entropy and quadratic Bell rigidity. Each is largely superseded or known; the new parts are listed in `candidates-20270101/REGISTER-UPDATE.md`, with the Dec 20, Dec 21 Portfolio and Dec 21 Atlas verdicts.
- *One new result on fermionic Gaussian multi-entropy:* GM₂ ≥ 0, and GM₂ = 0 exactly for states built from blocks of at most two parties, whenever some party's marginal is maximally mixed (Lemma F; Theorems G and H). It was corrected after the independent audit X1 (`candidates-20270101/audit-X1/`). The general case stays open (Conjecture E).
- *Unchanged:* the chain and verdict of this write-up.

**Version 113.** Audit N21 of version 112 applied (22 findings: 2 high, 8 medium, 12 low; `audit-20261228/N21.jsonl`). The two high findings: section 14 cited the wrong record (R48-14, a prescribed chain needing only b bits) for records under synchronized composition (R48-12), and its list of supplies that do not compose again included three results that their own readers call analogies outside the four obligations. The list now keeps one single-model case that does not compose (a binding refusal against the gate's service, R50-10) and names the three analogies as such. Other fixes: conditions restored on the cases that add (an endpoint promise; a word's inversion parity, not the literal contact sign), the square-only ledger row K5 no longer stated for every fixture, the obl-language scope applied to all four replies rows, Lean marked as reported where not rerun, labels matched to records, and the commit-stamp clock used throughout. The 316 MB Drive archive was hashed and listed read-only on the MacBook; its members were not read.

**Version 112.** Audit N20 of version 111 applied (20 findings: 1 high, 6 medium, 13 low; `audit-20261228/N20.jsonl`). The high finding: section 13's reading of the join, that the clashes all set a kept record or enforced balance against a read of the sign and that O4 was in none of them, did not fit its own cases; it is now a plain list of single-model cases, with no general rule claimed. The late-evening round of Jan 1 folded in (`BACKFILL-20261231.md` section 14): 18 moved branches and one new lane (1,582 file versions) read by readers R46 to R51 (228 records, all quotes checked). The verdict stands. New: on the 512-phase fixture, with a menu whose extra moves need not be native, two balance accounts leave no free direction, so equal phase frequency follows without a stochastic premise, while neither balance follows from the primitives; progress comes with exact thresholds only under a supplied law; as the primitives stand, the literal action would be a new primitive; the handoff's cross-comparison test is now in Lean both ways on the Turok branch (reported), for independent lifts in a full form; that the actual fixtures meet these conditions is not formalized. (Corrected in version 113 after audit N21.) The evening replies table credited the PairFold result to the wrong lane; fixed.

**Version 111.** Audit N19 of version 110 applied (35 findings: 1 high, 10 medium, 24 low; `audit-20261228/N19.jsonl`). The high finding: "every rule that fixes the experienced share reads the makers' pasts" held only for the supplied order rules of steps 302 to 314 in the framework lane's growing register; chance is the other way, and the lane itself now asks which class of things an experience reads. The novelty section was corrected: the which-way row now cites Wootters and Zurek 1979, Scully, Englert and Walther 1991 and, for erasure, Scully and Drühl 1982; the odd-ring row cites König's bipartite criterion; the colouring row's mechanism and the secret-sharing row's scope are fixed; the reversible-device row is an analogy; and the closing line no longer says that no row is a new general theorem. The evening round of Jan 1 folded in (`BACKFILL-20261231.md` section 13): 19 moved branches and three new lanes (1,606 file versions) read by readers R40 to R45 (217 records, all quotes checked). The verdict stands. New: the source-continuity lane gives the smallest instance (two roles, rank two, no copy) of an older result, that the primitives cannot force continuity of a physical source (R10-25); a progress law stays an added premise (observable-act). Reader R44 reads two single-model cases as source identity adding to another supply at a summed price; section 13 of the fold-in lists the join's other cases, which are of several kinds. (Corrected in version 112 after audit N20.) Three Drive files arrived at 19:51 UTC; the 316 MB archive of new transcript items needs the MacBook and was not read.

**Version 110.** Audit N18 of version 109 applied (22 findings: 1 high, 6 medium, 15 low; `audit-20261228/N18.jsonl`); section 11 rewritten. The high finding: the entropy lane's waiting-times result was stated as a law for any fixed-size record; it holds on the supplied 512-phase tape, for a record that updates itself on every tick and decodes the display. The afternoon round of Jan 1 folded in (`BACKFILL-20261231.md` section 12): 13 branches (683 file versions) read by readers R36 to R39 (144 records, all quotes checked). The verdict stands. New: the framework lane withdrew its claim that its core decisions force progress, so H-all (each two sooner or later compared, both orders as two acts) is supplied; given that a thing says who was first, the sign is in the record, and only its reading is supplied (the Lincoln lane); on the original outward edit menu of the 512-phase packet, a truthful kept flag of each edit blocks the r² = 16/21 crossing (one model; reader R37 reads it as a third single-model case of a kept record ruling out another target); Integration 25 prices the actual past's own address. (Corrected in version 111 after audit N19.) The joint audit gains section 8, a novelty classification of ten Jan 1 results against published work (citations checked in OpenAlex): mostly known phenomena placed against the four obligations, with exact counts on the lanes' own fixtures.

**Version 109.** Audit N17 of the morning fold-in applied (28 findings: 2 high, 11 medium, 15 low; `audit-20261228/N17.jsonl`), and the midday round of Jan 1 folded in (`BACKFILL-20261231.md` section 11): 12 branches (535 file versions) read by readers R32 to R35 (133 records, all quotes checked). The high findings: a quote that stopped before "any two" requests can be met was read as two lift requests excluding each other; and section K's result for the rank-eight square was stated for every fixture (on PairFold, with residents even, the lifts are unit involutions that do not commute). Four morning lines had been revised by their own lanes minutes before version 108; they now say so. The dawn odd-ring line keeps its start condition, and the ledger's F5 is Blueprint 20's bank costs (the dawn wording grouped it with the 512-phase tape, as the ledger's own section H did). The verdict stands. New at midday: in the framework lane's growing register, a supplied order rule keeps every share near even at every moment, against any order inside its levels, only if it reads the makers' pasts without a bound (the look-back half on paper), or uses chance (step 306; on a fixed net no such rule is needed); on the supplied 512-phase tape, for a self-updating record that decodes the display, no choice of waiting times makes every reusable cell fair (entropy lane); at the ledger's midday head E8 is derived and F5 reconciles from its own stated prices. A separate session builds a visual atlas of this work on its own branch, `claude/obelisk-visual-atlas-20270101` (first pushed at 19:17 UTC, after this version). (Corrected in versions 110 and 111 after audits N18 and N19.)

**Version 108.** The morning round of Jan 1 folded in (`BACKFILL-20261231.md` section 10): 14 branches (8 Codex, 6 Claude; 1,255 file versions) read by readers R27 to R31 (227 records, all quotes checked); 14 Drive files listed (10 with SHA-256); 18 user-role messages of the joint-wave archive read on the MacBook. The joint audit's section 6 and graph add the later findings. The verdict stands: no lane derives any of the four obligations from the primitives alone. The ledger's section K finds that no actual fixture supplies the cover's premises as they stand, under either resident-uniform sign structure; Origin 73 finds that on a route that can be bypassed a perfect sign reading does not establish the act or the source; the entropy lane's verdict is that no occurrence law follows from the allowed words; the join is still open. (Corrected in version 109 after audit N17.)

**Version 107.** Audit N16 applied to the dawn round (`audit-20261228/N16.jsonl`; 26 findings: 4 high, 10 medium, 12 low; all applied in `BACKFILL-20261231.md` section 9, the joint audit's section 6, its replies table and graph, and STATE).
- **High:** the seven models of relational-origin separate four predicates at one cut (with two definitional implications and no measure), not the four obligations; "no bounded test" is about word tests only (a global test exists) and about composing contact words, not supplies; obl-language says no new primitive is needed for what the lift does; the all-one chart (3,35,4,68) needs a supplied witness, holds at rank eight only and is no evidence of an act.
- Also: the lanes read each other, so their agreement is not independent; the native battery is answered for the rank-eight cycle only; the Drive comparison now rests on a committed list (`backfill-20261231/DAWN-DRIVE-FILES.tsv`); counts corrected (14 Codex and 6 Claude pinned branches; 2,212 file versions).

**Version 106.** Audit N15 applied to the joint audit and version 104 (`audit-20261228/N15.jsonl`; 31 findings: 1 high, 8 medium, 22 low; all applied).
- **High:** a least progress addition is known in one model: relational-origin's REPORT-60 gives the weakest monotone promise for a fixed finite installation; `Audit46.no_weakest` is about testable rules only.
- The audit now says which countermodels were rechecked here (O1 and O3) and which are reported (O2 and O4); its graph keeps only real dependencies as solid edges; and the contact check also computes the cover proof's totals.

**Version 105.** The dawn round of Jan 1 folded in (`BACKFILL-20261231.md` section 9): the lanes' answers to the joint handoff on 20 branches (13 Codex, 7 Claude; 2,239 file versions), read by readers R20 to R26 (435 records, all quotes checked); the New Year Drive index and archive (44 user-role messages read on the MacBook; the handoff went to all 13 Codex sessions); and the joint audit's section 6. No lane derives any of the four obligations from the primitives alone, and the actual rank-eight cycle is not the independent four-mark chart (corrected in version 107 after audit N16: the join is not answered; the seven models separate four predicates at one cut, not the four obligations).

**Version 104.** Audit N14 applied to the night round (`audit-20261228/N14.jsonl`; 31 findings: 2 high, 9 medium, 20 low; all applied).
- **High:** `Settle.lean` holds the ratio steps in Lean with the limit on paper, and `EveryRound.lean` holds the limit in Lean for its round process; the passage to the deep pass's processes is written (Report 37, A.3).
- **High:** in the round process the kept start can raise the ratio for a round; it never rises only under the share map and in repeat rounds.
- **The joint handoff** (`new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at `20f037ea`): this lane's assignment is an audit of the twelve Codex releases, the two coherent-contact proofs (`32e210f9`) and Correspondences 09 (`b09fba25`). It is in `joint-audit-20270101/` (AUDIT.md, RELEASES.md, a dependency graph with an interactive view, plates, a ledger entry and a replay bundle). Its verdict: under the existing primitives none of the four obligations (progress, source identity, signed reference, measure) is forced; each has a published countermodel; those for O1 and O3 were rechecked here (Lean 4.15.0 for four proof sets; own exact code for the contact algebra, which reproduces the mixed-contact proof's totals over all 15,625 sign charts and the cover proof's totals over all 64 four-mark graphs and three six-mark graphs), and those for O2 and O4 are written proofs with native runs reported by their releases. Open: whether minimal supplies for the four compose.
- **Also corrected:** the chronology (Report 37 came after CONVERGENCE.md and builds on it), the account of the miss, the recorded answers (six more of Dec 29 to 30, one of Dec 28), conditions dropped on several lines, the convergence item still shown as open in live files, and the quote tool (its list of typed requests, and the pdftotext version in its log).

**Version 103.** Billy: "Fold in new commits" (the night round; `BACKFILL-20261231.md` §8, `ratio_potential_check.py`; corrected after audit N14).
- **What arrived:** new commits on 19 branches (13 Codex, 6 Claude; 3,500 file versions) and a Theorem Register on the Drive (157 members hashed; 89 already in the collection; its README and synthesis were read on Jan 1: an index and a map of existing results, not a certification, in their own words).
- **Convergence from every start is answered, on stated terms, and two of its three sources (Dec 27, Dec 30) predate CONVERGENCE.md's Dec 31 work, the first written in answer to the deep pass's Dec 26 open line.** The framework lane's `Settle.lean` (Dec 27, on the Codex base, written for this deep pass's own question; the ratio steps in Lean, the limit on paper), `EveryRound.lean` (Dec 30; the limit in Lean) and the entropy lane's Report 37 (Dec 31; written) show that under the share map the largest share ratio between positively compared meanings never rises, and that it falls to 1 in both processes (in the round process after rises bounded by the start term). Given the processes' ingredients, both processes reach equal weight from every start whose reach is connected, told apart by comparison and has more than 3 meanings. Its steps are checked here on the deep pass's own processes. The deep pass had searched five global quantities and missed this one, and it never searched the framework lane's folder for this item, on the Codex base or on `claude/obelisk-framework-walkthrough`.
- **O22.1:** framework step 274 gives Free a further theorem form (the stopped-world argument was already in R5-168): no evidence forces a next act, "none, and none can"; what must be put in is that it goes on, plus one of four progress rules. Still open.
- **Billy's recorded answers:** the framework lane records six more (Dec 29 to 30) and one of Dec 28, second-hand, and says three of its questions were loose or wrong. He was asked the Dec 29 question; he did not ask it (corrected). The produce-cost ruling's source is in this clone.
- **Corrected:** `Settle.lean` is in this clone (§3.4 and CONVERGENCE said it was not); the pick-up's line numbers; STATE's Open list and the convergence lines.

**Version 102.** The Dec 31 evening wave, folded in under Billy's "KEEP GOING FINISH ALL THE THINGS YOU WERE SETTING OUT TO ACHIEVE" (`BACKFILL-20261231.md` §7; corrected after audit N13).
- **What arrived:** three Drive files (an evening README and synthesis, and a 586 MB archive of 12 Codex sessions, read on the MacBook only for its 90 user messages) and new commits on 16 Codex branches (2,942 file versions), read by four readers.
- **O22.1:** on Dec 31 user messages asked one of Billy's sessions (twice) whether "the returned distinction itself" can "force and enact the next interaction without an external issuer or clock", and three other sessions related questions. The studies answer no for every mechanism they test, now with runs of .obl's archived interpreter that Blueprint 16 reports (not rerun here). No study read here constructs self-issuance (the sessions' replies were not read), and O22.1 stays open.
- **The witness:** on a fibre where the histories tie, one kept exterior bit is necessary for a happened-or-never record, and it suffices under exclusive once-only service with the bit kept outside undo; with repeated unmarked hits a toggled bit records only parity (observer-composition REPORT-39; "only for once-only service" is a reading).
- **D7 against P2** is priced in relational-origin REPORT-45's model; for sequential selection the tension stands. REPORT-41 gives a linear-aggregate analogue (N − r extra bits in its delivery model) of why the round process reads history (a reading). In REPORT-51's model relative comparisons fix identity only up to one flip per connected component; one supplied anchor per component is necessary and sufficient.
- **The square law** follows from supplied premises, a privacy premise among them (entropy Report 33), so the Born-rule verdict Free stands.
- **Clarified:** the index-only count in `BACKFILL-20261231.md` §4 (44 in the Dec 31 READMEs, 26 in the Dec 24 index-only bundle; not reconciled).

**Version 101.** Billy: "Fold in the backfill" (`BACKFILL-20261231.md`, `backfill_inventory_check.py`, `backfill_quotes_check.py`; corrected after audit N12).
- **What arrived on Dec 31:**
  - 203 files on the Drive folder: 182 copied, and the 179 that the backfill's manifest lists match its SHA-256; the 21 over 10 MB were read on the MacBook's copy;
  - 22 Codex branches of Dec 28 to 31 in this repository.

  Of the 11,711 members of the large recovery bundles, all but 407 are already in this branch's collection; 93 of the 407 are in the Codex base.
- **O22.1:** sharpened, not answered. F22 splits it into realizability (weak) and necessity (strong). Five studies show that no mechanism of the kinds they test forces enactment (most with Lean countermodels; observer-composition's minimal-pair countermodel and open-exploration's missing-premise statement are written; none rerun here); the weak, executor-given reading has an exact test (observer-composition REPORT-17). In its retained-item model, relational-origin gives the weakest run property that turns one firing into complete service: a local response rule plus connected actual encounters.
- **P1, the witness, weights:**
  - in active-existence's positive-pair model the F22 state is the set of performed acts, so the conflict is with "profiles only";
  - a protected bit at a known, once-used position is a sufficient condition for "One bit is enough", in a custody model;
  - on the full family, equal weight per meaning is the unique fairest law without zero (a reported Lean proof, not rerun here);
  - report-parity gives a hand proof (not checked here) of convergence from every connected start for a different, random process (prior art for CONVERGENCE).
- **Quarter-turn routes:** narrowed, not closed.
- **Corrected here:**
  - MEASURE's six stale P1 labels;
  - the Dec 24 audit's counts;
  - conditions added to "One bit is enough" and to the fair-execution line of CONTRACTS;
  - the same P1 labels in this file (l.256, l.288, l.290) and in ENLISTMENT (audit N12-07);
  - the pick-up's Lean status (its branch holds a Lean check of five files);
  - the Version 100 note's "searched for convergence results (none)";
  - notes on two lines of `prior-tests/r3-cost.md`.
- **Recorded answers of Dec 29 to 30** are second-hand: agent-written Lean files of the framework lane record them. On Dec 30 Billy typed, in a Codex session, that no decision of his is binding. Both answers are history (`BACKFILL-20261231.md` §3.7 and §5).
- **Not copied into the collection** (Billy decides where things go): new historical sources in the bundles, among them an archive called "the original December 11 complete archive" and a verbatim transcript "Generalizing Obelisk Theory".

**Version 100.** Billy: "Try the 5-mark proof" (`open-questions/CONVERGENCE.md` §5 and §6, `basin_check.py`; corrected after audit N11).
- **An explicit basin, proved.** On every connected family with ratio ρ below 1 and N positive pairs per meaning (pairs as in §5), one step of the share map shrinks the centred log-shares e by |e′| ≤ ρ|e| + √(N/2)|e|² (Hoeffding's lemma). So every share vector with |e| < √2(1 − ρ)/√N tends to equal weight; on 5 marks the radius is 0.272.
- **The processes, proved for every census start whose reach hangs together and has more than 3 meanings.** Both processes are the share map plus a nonnegative extra term. Relative to the map's term it is at most ε·κ(|e|); once a certificate holds at one round, ε falls to 0 at every later round. The certificate is checked in exact integers and interval arithmetic. It holds for all 149 round-process starts, all 126 repeat-rounds starts and 600 starts with twins (multiplicities up to 10^6). The proof does not use S6. It rests on each process's ingredients (S0 to S5, W, I and P2 for the round process; ENLISTMENT §5's list for repeat rounds; S2 for both), none of them forced.
- **Still open:** convergence from every start of any size, and of the map from every interior share vector, on 5 marks too.
- **Drive, Dec 31.** A backfill of over 100 files arrived on the Drive, with 22 Codex research branches of Dec 28 to 31 in this repository (`research/*`, `codex/*`). They are not yet folded in. They were searched for convergence results (none). (Corrected Dec 31, Version 101: they hold one, for a different process, report-parity's UNIFORM; `BACKFILL-20261231.md` §3.4.) One line on O22.1 is in STATE.

**Version 99.** The Open items swept, and convergence forced as far as it goes (`open-questions/OPEN-SWEEP.md`, `open-questions/CONVERGENCE.md`, `convergence_check.py`; sweep corrected after audit N9; convergence audit N10 running).
- **Sweep.** Most Open items already had a verdict. Open in the collection as well: O22.1 (whether the frame forces its own law of enactment), convergence from every start for the adding process, the identification of the two quarter-turn routes, and the overnight boundaries.
- **Convergence.** On edges families, including both connected families at rank 4, the share map is "square the weight matrix, delete the diagonal", and equal weight is the only interior fixed point (proved). No standard quantity, nor the largest-eigenvalue share, falls at every step, even at rank 4: one step can put over 99% of the weight on one meaning before it spreads again. Convergence from every start stays open; the obstruction is exact.

(superseded in part, after audit N10: see `open-questions/CONVERGENCE.md`. The share map is the processes' S6 limit, a heuristic, and the result is about the map, not forced. The theorem holds for n = 3 or n ≥ 5 marks. The quantities fail even from moderately lopsided shares at rank 4, as audit J-13 had found; "the obstruction is exact" is withdrawn.)

**Version 98.** The process weights and the fair law as the rank grows (`open-questions/FAIR-LAW.md`, `fair_law_check.py`; corrected after audit N8).
- **Already in the collection.** STATE's Open item was already answered there. The charge-observer study's Complete Record Theorem gives the exact law of joint readings, and its never-silent case is the full family. Its Infinite Record Theorem gives the limit. MEASURE had the edges formula, and the v7-ship quadric paper the quadratic count.
- **What holds.** Under the analogy of probe words with the finite-law theorem's words, with the session's equal weights and total variation as the measure:
  - at each fixed word length, the full family and the quadratic sets tend to the uniform law, and the edges families read by pair probes do not;
  - over all lengths up to the rank, only the full family does;
  - with a ratio measure, none does.
- **The missing zero meaning** is the full family's whole difference from the uniform law.
- **Also:** the MacBook was checked (Dec 31) and holds no Obelisk material newer than the collection.

**Version 97.** The item reading with a finite record (`open-questions/ITEM-READING.md`, `item_reading_check.py`; audit N7 running).
- **Question.** Read a distinction as a pair of items, as F2's `D : U × U → {0,1}` does, keep the record finite (F4 OF.2), and ask what once-per-distinction duties force.
- **With the turn** (F18, in place), the duties KT (each positive pair of items once), KT2 (each ordered pair once) and K4T (each pair of present meanings once) always end. They keep the closure at every state (F19's conjugation identity; standard, and in the collection). Their final multiset of meanings is Free in 47 of 47 starts up to 5 items. Up to the start's symmetries it is Forced in 13 (KT), 6 (KT2) and 0 (K4T).
- **With adding,** the item-pair duty is never stuck, so it never ends, and it is Infeasible on any bounded record that keeps every item.
- **So,** of the four pairings, only adding with meaning pairs (K4) ends with an outcome that is the same in every order. Adding acts commute, and the meaning pairs to witness are fixed by the closure. Turns overwrite and do not commute (F19). None of the four is forced.

(superseded in part, after audit N7: see `open-questions/ITEM-READING.md`. That the turn acts in place is an act reading, not F18, which says nothing about "what record they leave". Termination of the turn duties needs items read as positions: under identity by derivation (F13) the item-pair turn duty never ends. "Only" holds with enlistment; without it, adding with item pairs is K2, also order-free. The outcome depends on who acts as well as on the order. That in-place turns depend on order, also under once-per rules, is already in the collection (admissible-operations: Interference, orders, Serial, Onset). Keeping the record bounded is a session choice; OF.2 lists finite U only as an open assumption, for the decidability of `recover`.)

**Version 96.** Contracts as obligations, and the closure as one orbit (`open-questions/CONTRACTS.md`, `contract_check.py`, `closure_orbit_check.py`; corrected after audit N4; audit N6 running). The six steps run as an executor: refuted (`open-questions/ALGORITHM-AS-EXECUTOR.md`, audit N5).
- **Contracts.** A declared obligation forces what the bare frame leaves Free, as the collection already says (Blueprint, the A1/A2 derivation, the conversation record). K4 (each pair of meanings witnessed once) ends with forced final counts: start count plus the number of positive meaning pairs that produce the meaning (47 of 47 starts up to 5 items). K3 is OBL-TIEBREAK's ONCE law. No contract is forced by the frame, and weights need a counting convention.
- **One orbit.** For a connected start, the turns of the start meanings (F18) carry any meaning of the closure to any other: two turns swap adjacent start meanings, and each turn maps the closure onto itself and keeps comparison and addition. So every meaning of a connected closure has the same number of positive partners, and is produced by half that many positive pairs (142 of 142 connected starts up to 6 items). Under K4 the witnesses are therefore spread exactly equally. Equal production was already in version 82 (Killing form, simple families) and in the observatory's classification (O038); the two-turn proof covers every connected start directly. The start's own symmetries give one class in only 6 of 202 starts.
- **Withdrawn (audit N5).** That the record's six steps, run as an executor, can carry out only the meaning version; that the item version is beyond them; that they are a finite refinement, not endless enactment. The least-first order was supplied (other fixed orders perform every owed pair), "collision" renamed an owed act, and steps 1 and 2 were never carried out.
- **Corrected.** STATE and the ledger no longer list P1 for the round process, which reads history (N4-09). The one-qubit claim "every tested reading in which derived items act" is restricted: K4 ends at 2/5, 2/5 and 1/5 counting all items (N5-14).

(superseded in part, after audit N6: see `open-questions/CONTRACTS.md`. The one-orbit fact and its two-turn proof are standard (groups generated by transvections over GF(2); Weyl-group orbits) and already in the collection (the enactment-3e80 Pair-Turn proof, the Completeness study, the observatory's O036 and O038, FROM-OTHERNESS item 8); "covers every connected start directly" claimed no novelty it has. The P1 and one-qubit corrections were incomplete; they are now made in STATE (the "No last step" row and the withdrawn list), the ledger, MEASURE and FROM-OTHERNESS. K4's results need a finite start (S5).)

**Version 95.** What "no adopted laws" forces: Curie's principle (`open-questions/CURIE.md`, `curie_check.py`).
- "Supplies nothing" is made exact: a deterministic rule that commutes with every isomorphism of records. On a finite record these are exactly the rules first-order logic writes with no names (a classical fact, proved in the file).
- Theorem: under any such rule every symmetry of a record extends to the next record, so symmetry never shrinks. Equal weight within symmetry classes is forced for ever, and a single act must be fixed by every symmetry.
- D7's tie-break and F13's textual order are the register's own symmetry breakers. Everything beyond symmetry is Free.
- Check: five rules that supply nothing keep every start symmetry in all 202 starts; a supplied lexicographic order breaks one in 188 of 194 symmetric starts.
(superseded in part, after audit N3: see `open-questions/CURIE.md`. The "supplies nothing" class is a reading, not what "no adopted laws" forces. The idea is the collection's Two-Matching Rigidity Theorem and the Settlement's sufficiency by transport. "Nothing beyond symmetry is forced" and "single acts need a total order" are false. What holds: the finite-model-theory fact, and symmetry along runs under named conditions; symmetry alone forces full equal weight in only 6 of 202 starts.)

**Version 94.** What "no adopted laws" forces, read literally (`open-questions/NOTHING-SUPPLIED.md`, `nothing_supplied_check.py`).
- Reading N, my statement of Billy's rule, says nothing may be supplied: no names, constants, orders, seeds, rosters or criteria.
- Under reading N the dynamics is forced up to one bit: either nothing happens, or every positive pair is acted on together every round, each act adding an item.
- The bit is reading W, Free by D6. P1, P2, enlistment, the block step and the additive act are consequences of reading N, not added premises.
- Left open: one or two items per pair (equal weight unchanged, 126 of 126); .obl's constant for silent pairs; a single trace sequence (F13).
(superseded: refuted by audit N2, see `open-questions/NOTHING-SUPPLIED.md`. Reading N wrote P1 and P2 into its own definition. Logic with no names picks part of the block, all-at-once in-place turns are order-free and cycle, and the open items change results. With nothing supplied, execution is Free in many directions, not up to one bit.)

**Version 93.** Enlistment (`open-questions/ENLISTMENT.md`, `enlistment_check.py`).
- A derived item acting is not a separate ingredient. The collection's Permission Theorem (`A-Theorem.md` l.316) and pair-locality theorem (`Implementation.md` l.99) make it premise P2 carried over to derived occurrences; refusing it needs a rule that reads origin.
- The session's "each pair once" reads history, against P1: 160 configurations in 25 of 71 starts.
- The law that P1 and P2 give performs every positive pair every round, repeats included. Under it the weight results return, at the spectral rates: equal weight on every family tested with more than 3 meanings; one qubit exactly 1/3; a permanent two-round swing on other 3-meaning starts.
- Still open: whether anything forces the law of enactment and the obligation (O22.1).
(superseded in part, after audit N1: see `open-questions/ENLISTMENT.md` as corrected. Enlistment is not "P2 carried over": given the new-item half of reading I, a rule reading only profiles (P1) and no third anchor (P2) admits a derived item once a positive pair is admitted (W), the Palomar study's own theorem. Repeat rounds also need a law of enactment and an obligation, deterministic seedless selection and a whole-block step in global rounds; weights also use counts per meaning (S2). 3-meaning starts reach exactly 1/3 (6 of 16) or swing (10 of 16).)

**Version 92.** The second Dec 28 pass: six independent audits, M1 to M5 (203 findings, 43 high), five fixers, and a review by the main session (`audit-20261228/README.md`). Billy: "force everything with math and logic there are no adopted laws".
- Forcing over everything, with nothing adopted, gives two things. The static algebra is forced. Execution is Free: the register's author amendment D6 says "Neither is a consequence of static comparison alone", and the Settlement's static model, where nothing occurs, is one witness.
- Version 91's "forced" claims are withdrawn. `produce` rests on Jacobi, "an added law", and F18's laws pick the turn instead. W, the enlistment in I, and P1 are readings. ".obl supplies the tie-break" is a reading: the Settlement says "This is why ID order is never a hidden universal tie-break." Counting depends on a convention.
- Every dynamic result now names its ingredients (`open-questions/NO-ADOPTED-LAW.md`, section 3). "No last step" is split into "never stuck" and "never stops".
- The L-pass fixers' edits were rechecked, and the errors they added are corrected. The any-start loop theorem is restricted (counterexample at N = 4).
- Checks that could not fail now can, or are relabelled as NOTE lines.

**Version 91.** No adopted law (`open-questions/NO-ADOPTED-LAW.md`). Billy: "force everything with math and logic there are no adopted laws".
- Forced by the sources: the act is `produce` (.obl word 14, Jacobi-unique: of 16 comparison-dependent rules, 1 is symmetric, alternating, Jacobi and not zero). Only an active comparison acts. A performed act leaves a new item (F13). Only the present state can be read (.obl, F22). So decisions 1, 2 and 4 rest on no adoption. (superseded: see version 92; none of these is forced. `produce` rests on Jacobi, an added law, and F18's laws give the turn; .obl's "Jacobi-unique" is its own 128 → 56 → 1 count, a separate result from the 16-rule check. The others are reading W, reading I and a definition of state that restricts nothing, with P1 a premise; audits M1-29, M3-37)
- No law picks a run, so the object is the machine (every run). There is always an admitted act (proved; all 1,094 starts). (superseded in part: see version 92; the machine is a framing that uses produce, W and I, and "always an admitted act" is the sense "never stuck"; audit M3-37)
- Repeat or once, order and fairness are Free: facts about single runs, not laws. (superseded in part: see version 92; the first act is forced on the 20 starts with one positive pair; fairness is Free by an argument about endless runs, not by the check; repeats are Free only because the machine admits them; audits M1-30, M5-02)
- Counting every run once gives exactly 1/3 per meaning on one qubit, with no swing. Larger families are open. (superseded in part: see version 92; this holds for one counting convention, runs with repeats each counted once, and needs derived items to act. With each pair performed once the produced meaning's share is 1/4, 4/15, 13/45; without enlistment the shares go to 0, 0, 1; audits M1-30, M3-38)
- Version 90's question to Billy is withdrawn.

**Version 90.** The bare frame with .obl's own tie-break (`open-questions/OBL-TIEBREAK.md`). D7 requires a fixed tie-break, and .obl supplies it (core invariant 5: the case order, least first). With it and decisions 1, 2, 4, and without the premise P2, a step happens and there is no last step (proved, under both readings of the execution law). (superseded: see version 92; reading .obl's case order, stated for refutations, forcing splits, decoders, quotients and derive, as D7's tie-break is a reading, and the Settlement says "ID order is never a hidden universal tie-break". The proof also needs an admitted selection, an obligation to act at every step and reading I. "No last step" here is the sense "never stops"; audits M1-31, M3-39) The session's round process is exactly the "each pair once, older pairs first" execution (728 of 728 cases). (superseded: see version 92; they have the same items per round as multisets, for any order inside a round, and item by item only when each round's acts are taken in the same order; 366 starts were skipped; audit M5-06) .obl's stated lexicographic order is not fair: one item leads every step, and starting positive pairs go unperformed. Open: the execution law (repeat or once) and fairness. (superseded: see version 91; these are Free over the machine, not laws to adopt; see also version 92)

**Version 89.** The Dec 28 thorough pass: five independent audits (201 findings) and four fixers. The register defines no process. D7 requires a fixed tie-break for any admitted selection, so "no last step" is not a theorem of the register. The Blueprint forces a choice only with an accepted obligation, so read literally nothing is forced. Rounds of produce acts commute. Decision 3 is not standing. Stale statements were corrected in place, vacuous checks made real, and the Drive checksums filled (`audit-20261226/README.md`, last section). (superseded in part: see version 92; the interchange check in `sequential_forcing_check.py` was not made real: it could not fail, since each act reads two start items that no act changes, audit M5-09. The two claims on "no last step" and "nothing is forced" stand, in the sense "never stops"; versions 90 and 91 said otherwise, and those claims rest on readings, audit M3-40)

**Version 88.** The bare frame with the traces the register itself defines (ordered single acts, F20) and choice only by symmetry (Blueprint rule): over 202 starting tables, a directed turn is never forced; produce forces nothing, one step, or one act repeated for ever. No start forces more than two new meanings. The growing process needs the session-built rounds or a priority (`open-questions/SEQUENTIAL-TRACES.md`). Four memory notes now mark session-written rules as session readings, under the rule of Billy "no rules unless i say there is a rule explicitly". (superseded in part: see `open-questions/SEQUENTIAL-TRACES.md`, corrected after audit L3. Read literally, the Blueprint rule needs "An accepted obligation plus a unique viable first act" (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md`, line 362), so nothing is forced in the bare frame; with an obligation added, only one-edge starts force one step. The counts are for a session's rule; at most one new meaning, not two; a turn is never forced for a trivial reason, since an act and its reverse are fixed together.)

**Version 87.** Corrections from digging into the register and an adherence scan (48 findings, `audit-20261226/ADH.jsonl`). The register defines no process: the execution law and selection are open and belong to a formulation (F12, F18, F20), traces are ordered single interactions (F20), and turns do not commute (F19). So the rounds, and the law "every positive comparison is performed", are session-built. "No last step" rests on a session stretch of a Blueprint line ("retain the invariant set" read as "perform it"). Decision 3 is not a standing decision (its condition was not met). "Items are operators" is not adopted by Billy. Session readings in memory notes are flagged. See `PREMISE-LEDGER.md`.

**Version 86.** Premise ledger (`PREMISE-LEDGER.md`): every premise marked as register, Billy or session-supplied. The forced bare-frame results rest on the register and his decisions alone; the weights results also rest on five session choices (rounds, counting items per meaning, one trace per pair, each pair once, finite start), which no decision of his fixes. Two memory notes carry session-written rules (order as "what each step needs"; records "beside" the comparison space), flagged. (superseded: see version 87 and `PREMISE-LEDGER.md`, correction section: the register defines no process, so the forced results also rest on session-built premises, premise P2 and a stretched Blueprint line; audit L4-31; see also version 92: nothing rests on adoption)

**Version 85.** The process as an exact law of readings: the next reading bias of each probe is r(a)^2 minus an otherness correction W(a), over 1 - W(0); composition multiplies readings. Convergence restated in the own observables of the frame. (The process here is the session-built round process; audit M3-54.)

**Version 84.** The adopted operator form costs no mathematics: for any otherness table a symplectic basis gives Paulis whose anticommutation is the comparison (51 random tables), so every operator-proved result about the bare process is a theorem about otherness alone. Quadratic-set spectra checked, giving their ratio formula at ranks 4 to 8. (superseded: see version 87; the operator form is proposed by the register and built by the Core, not adopted by Billy; audit L4-32. "The bare process" here is the session-built round process, and each operator-proved result about it holds for otherness and that process; audit M3-53)

**Version 83.** Fixes from the eighth audit (K, 20 findings, versions 75 to 80). Withdrawn: that decision 1 needs a record, that the Pauli group is the least group keeping a witnessed comparison, that the operator form is not chosen, and that the chain rests on decisions 1, 2, 4 plus one reading. The Core builds the Pauli form from its own moves and an independent complex scalar (it already states this); the sign encodes the comparison value, not its occurrence; "both" as a quarter turn depends on the lift; one-bit sign rules give the two extraspecial groups, and the Pauli group adds the scalar i.

**Version 82.** Why equal weight is a fixed point: the number of partners other to a basis operator is its Killing form over -4, constant on simple algebras (Schur), so every meaning has the same number of positive pairs; proved, not only checked. (The fixed point is of the session-built round process's share map; audit M3-54.)

**Version 81.** Equal weight is the Casimir: the weightings invariant under the group a family generates have one dimension per simple piece; on connected families only equal weight, while the split so(4) leaves the balance free, where the process lets the leading piece take all. (The process here is the session-built round process; audit M3-54.)

**Version 80.** The last reading is the move of the register itself: at one place, grouping-independent records are exactly the bilinear ones, so the record is extended the way F8 extends the comparison (Q309). The chain from otherness to the Pauli group now rests on F2, F5, F7, F8, decisions 1, 2 and 4, and that one reading. (superseded: see version 83; withdrawn after audit K; audit L4-35)

**Version 79.** The premise "records compose with other" reduced: at one place, of 512 corrections reading only meanings, the 16 bracket-independent ones are the cocycles, and the 8 that register the comparison give exactly the dihedral or quaternion group. Left: one reading, that a record does not depend on grouping. (superseded: see version 83 and `PREMISE-LEDGER.md` S10; withdrawn after audit K)

**Version 78.** Why keep a record: decision 1 (witnessed) needs one, reading I puts it beside the meanings, and a one-bit record composing with other gives exactly two groups (dihedral or quaternion at one place); the Core quarter-turn phase holds both. Premise left: that records compose with other. (superseded: see version 83; decision 1 needs no record, withdrawn after audit K; audit L4-35)

**Version 77.** What the sign is: the comparison record, carried by conjugation, living in the centre beside the meanings. The swap sign is forced once a sign is kept; the square sign is one of two Arf classes, the Core choosing the so family, the other class giving sp. (superseded: see version 83; the sign is fixed by the meanings and does not record an occurrence; audit L4-35)

**Version 76.** Fixes from the seventh audit (J, 25 findings, versions 69 to 74). The Pauli reading is a register proposal (F8, F4 OF.3), not register; the operator form is unique only once irreducibility and other = anticommute are asked for (the Core supplies them). The two-step sum of logs can fall from ratio 44, and the near-equal-weight region is left on edges with 11 marks (both exact, `tools/region_counterexample_check.py`), so the "half a proof" holds only on the families searched. The far-region and grid claims, the 4/N figure and the free-fermion echo are corrected or withdrawn; the classifications agree on types, not as the same classification.

**Version 75.** The operator form comes from the collection itself: the Core signed words are the Pauli group (other = anticommute, settling Q158), and the F5 "both" of an other pair squares to -1, a quarter turn: the four distinctions are the basis of the Clifford algebra of the plane. (superseded: see version 83; agreeing with the Core is consistency with Q158, not a source check, and "both" squares to -1 only in the Core's real lift; audit L4-36)

**Version 74.** The chain reduced to its foundation: otherness, then a symplectic space, then its one operator form (Paulis), then every .obl word as an operator fact (turn = quarter-rotation conjugation, produce = commutator), then reach = the Lie algebra the start generates, then the classified families, then equal weight as the one symmetric weighting. (superseded in part: see version 76; the operator form is unique only once irreducibility and other = anticommute are asked for, and it is not adopted by Billy)

**Version 73.** The five families are the Pauli Lie algebras (su, so, sp, free-fermion so(d)), checked with matrices and matching the published classification (arXiv 2408.00081). The process becomes repeated commutators of random basis elements; equal weight attracts fast in the exponential algebras and ever more slowly for free fermions.

**Version 72.** Far from equal weight: the largest-term skeleton of the map cycles and keeps part of the spread; the real map still comes in from every start tested, at a roughly constant rate, pulled by the count of contributing pairs. Two rounding artifacts were caught and corrected on the way. (superseded in part: see version 76; whether the rate is in proportion is not shown; audit L4-37)

**Version 71.** Half a proof of convergence: near equal weight (geometric mean of the shares at least about 55% of the equal share) every double step shrinks the gap by a fixed fraction, checked by adversarial search on 7 families, so that region is never left. Lopsidedness far away can grow for a while. Missing: a rigorous region proof and that every path enters. (superseded: see version 76; the region is left on edges with 11 marks, so this is not half a proof; audit L4-37)

**Version 70.** The share map as a draw (two items by their shares, kept if other, summed). From arbitrary shares on 11 families up to rank 8, every start ended at equal weight. No candidate quantity works for every share: the best (two-step sum of logs) fails only from extremely lopsided shares, confirmed in exact arithmetic. (superseded in part: see version 76; the two-step sum of logs falls from a ratio of only 44; audit L4-37)

**Version 69.** Candidates for a convergence proof: entropy, the largest/smallest share ratio, the sum of log shares and the sum of squares each move one way at every step in every connected reach tested; the ratio is conserved at one qubit. The share map now starts only once the reach is complete (a first run gave a false counterexample on one 9-item table); all dependent checks rerun and pass. The Drive folder has nothing new since Dec 23, 21:15 UTC.

**Version 68.** Fixes from the sixth audit (I, 17 findings, versions 66 and 67). Split reaches do not keep their balance: the leading piece takes all. The edges ratio is max(d-4, 2)/(d-2), proved, rising toward 1, so "more strongly with rank" holds only for full and quadratic families. Quadratic-set type names corrected. The record of reach and size fails to settle the limit in two groups, not one. Claims limited to the starts checked; the process choices (one trace per pair, counts by round) are stated.

**Version 67.** One qubit exactly: the shares swing between a split and its reciprocal, and the geometric mean of the two phases is exactly 1/3 each. Random tables up to 9 items (rank 8): every connected reach ends at equal weight; contraction ratios fit 2^(1-k) (full) and 2/(2^(k-1) plus or minus 1) (quadratic sets).

**Version 66.** The force judgment over the whole fibre, every starting otherness table up to 6 items (202): beyond one qubit, whenever the reach hangs together, the shares end at exactly equal weight from every start (the equal split contracts, ratio 2^(1-k) for the full family of rank 2k). This reverses the Dec 25 "a measure is not produced by running", which holds only at one qubit and for split reaches. Also corrects version 65: the comparison table is the table of the start itself (F7), so only one thing is unrecorded. (superseded in part: see versions 87 and 88; forced only for the session-built round process with premise P2, not for the register's traces)

**Version 65.** Fixes from the fifth audit (H, 32 findings, versions 56 to 64; `audit-20261226/`). The piling-up limit holds only when a probe reads some start items as 1 and some as 0; every basis start, the minimal start included, has a probe whose reading alternates 1, 0 for ever. The two start bits of version 61 do not generalise; reach and weights depend on the start and on the comparison table. In the Born tie route the weights are an output of the tie, so the process's 1/3 shows consistency and removes no premise. The open boundaries are 121 now (Q366), not the v10 snapshot's 177; later frame work did close 56; the Mac mini's rollouts may close some, not certainly all (Q367, Q368). Constructed terms are not items, now with four more sources (Q362 to Q365).

**Version 64.** The loop theorem holds from any start: take the arrows on the closure S* of the start; the process never stops exactly when a loop is reachable from the first products, and otherwise stops by round 1 + the longest arrow path. Proved, and checked on 10,780 law-and-start pairs, with the bound exact on all 1,143 that stop (`tools/loop_theorem_any_start_check.py`, FORMULATIONS.md last section). (superseded in part: see version 92; in general starts with the same closure give the same verdict and stopping round, but the theorem fails for some lopsided laws that select a pair of items with the same meaning. At N = 4, the law selecting only (1, 2) and (3, 3) stops after one round from {1, 2} and never stops from {1, 2, 3}; both starts have closure {1, 2, 3}; audit M4b-20) With the forced minimal start (one witnessed positive pair), the rank-2 shares settle into a lasting two-step cycle, not equal weights, so the start stays the one unrecorded input.

**Version 63.** Constructed terms are not items: that reading contradicts decision 2 and the .obl no-idle rule, and the Dec 23 synthesis says a derived profile is present but not self-admitting (Q359 to Q361). Narrows version 62 to the meaning space. (superseded in part: the .obl `line` word is only an analogy here and says nothing about items; see the corrected section "But constructed terms are not items", audit L4-27)

**Version 62.** Adds the piling-up rule for counting constructed terms (its limit claim was wrong; corrected in version 65). Corrects a mislabeled start in version 61; its verdicts are unchanged.

**Version 61.** Adds the Obelisk algorithm (.obl `covers` and `force`) run on the results of this pass: a step and no last step are forced by the four decisions; reach and weights are free (the start bits it named were corrected in version 65). (superseded: see versions 87, 88 and 92; nothing rests on adoption: decisions 1, 2 and 4 are reading W, reading I and premise P1. "No last step" holds for the session-built round process with W, I, P1 and P2, and, in the sense "never stops", given a supplied tie-break, an obligation to act and reading I; audits L4-33, M3-41)

**Version 60.** Analysed the 177 open gaps of the v10 ledger (corrected in version 65: the current count is 121, and frame work did close more).

**Version 59.** The Drive folder was listed in full (93 files). Nothing is new since 2026-12-23 21:15 UTC, and every file is here or read, except the v11 parts and one oversized archive. The v10 receipts list shows every one of the 18,343 v10 members in this repo, byte for byte, including the 3,766 full-rate frames. (Corrected in version 65: these frames cover the 62 intervals unregistered at v9; the later frame work is only in v11.)

**Version 58.** Adds: the sampling weights 1/3 of the tie route are the own weight of the process at rank 2 (from a full start); the tie requirement itself is still needed (Q350 to Q353).

**Version 57.** Adds what fixes the joint law of several readings: comparisons and sums. Fourth audit (`audit-20261226/G.jsonl`, 14 findings) and fixes: two anchors make stops rarer within the same kind of law, not less rare; the one-anchor counts depend on how a selected silent pair is counted; covariances, not correlations; the loop theorem needs laws that are fixed functions of the two profiles; its bound is exact on all 94 stopping laws.

**Version 56.** Adds many readings at once in the full family: every pattern equally likely except "nothing", which is one short.

**Version 55.** Adds the loop theorem, proved for every law that reads profiles only, from a full start, and checked on 2,172 laws.

**Version 54.** Adds two anchors: stops can take two rounds (the "less rare" of this note is corrected in version 57); a law never stops exactly when its produced classes lead to a loop (checked on 2,045 laws).

**Version 53.** Adds what one priority can do: among one-anchor laws, all but one never stop, and the one that stops uses itself up by parity.

**Version 52.** Third audit (`audit-20261226/`, 25 findings) and fixes. Billy's decision of 2026-12-26 is recorded: selection reads the present state only (P1). (superseded: see version 92; P1 is a premise, not a decision, and Billy's "Present state only" is history) The rigidity theorem is stated with its premises. The Echo and Seventh Participant policies can stop, and forcing also needs the invariant set. `memorylessReturn` is a limit, not a history selector. With the trivial record, the two quarter turns are conjugate. Any basis reaches 6 or 10 meanings. Family starts stay uniform. The classification needs a nondegenerate span.

**Version 51.** Adds two readings at once: in the full family the joint readings do not show how the probes compare; in every other family they do.

**Version 50.** Adds: the process lives in one of the five classified families; each stays uniform from a full start, and the single-reading law is a family invariant (Q345 to Q348); corrects the "otherness leads" reading of version 43 to the full family only.

**Version 49.** Adds: no record choice joins the two quarter turns; the bare process never forgets its start (shares flip for ever from the minimal start; reach is the positive closure).

**Version 48.** Adds the bridge test: both quarter-turn routes apply to the Beal system under its own stationary law, but they are different operators on different planes.

**Version 47.** Corrects version 46: earlier results also select with history (the fork study; Lean memorylessReturn), and under such selection the stopped world stands; "no last step" holds only for present-state anonymous selection; the newest synthesis says derived profiles do not admit themselves (Q339 to Q344). (superseded: see versions 87 and 88; "no last step" also needs the session-built round process and premise P2, and does not hold for the register's traces)

**Version 46.** Adds what the existing theorems settle about P1 and P2: inside one action, the A1 rigidity theorem (Lean) removes the premise; which item acts and what it reads are premises in every earlier theorem (anonymous, present-state policies); decision 3 is taken as that working premise, per Billy (Q332 to Q338). (superseded: see version 87; Billy's reply was not an adoption, and P2 is a premise sessions use, not his decision; audit L4-34)

**Version 45.** Second audit (`audit-20261225/`), corrections: the "bare law" is not a theorem of the grammar, since limiting to the pair's anchors is the no-priority premise itself; the symmetry premise is two premises, P1 (the law reads meanings only) and P2 (no anchor beyond the pair); Billy's condition for decision 3 is not met by the argument given; equal weights need every meaning to start with one item; the constant-1 flood is withdrawn; the witness identity is a case of one already in the collection (Q331), not new; F15's witness is a pair the record fails to separate (here "fired" and "frozen" with one final state); the kept witness and the reading-I trace are different objects; stale text after the version 38 and 39 corrections removed; check lines that could not fail fixed or labelled.

**Version 44.** Adds `STATE.md` (the current map), `tools/rebuild_and_check.sh` and `tools/build_labels.py` (rebuild and recheck everything from a fresh checkout; all 12 checks reproduce their logs), and `DRIVE-SOURCES-FOR-QUOTES.tsv` (every Drive source of a quote, with its Drive file id and checksum).

**Version 43.** Adds the weights the bare process gives itself: equal weight per item is the only symmetric weight; a single reading is (N/2)/(N-1), not 1/2, because nothing is never produced; with the constant 1, zero takes over. (superseded: see version 45; the constant-1 flood is withdrawn)

**Version 42.** Grounds the symmetry premise in the grammar: with no anchor beyond the pair, the only laws are nothing and every positive comparison; F2 read as witnessed leaves every positive comparison. Billy adopted it on that condition (Q323 to Q330). (superseded: see version 45; limiting a law to the pair's anchors is the no-priority premise itself, and Billy's condition was not met)

**Version 41.** Adds the symmetry premise followed through: one part derived from D1 and F3, one a choice placed in a formulation by F12, and the stopped world consistent if the law could see derivation; checked (Q316 to Q322). (superseded: see version 45 and the corrected section "The symmetry premise, followed through"; the "derived" part is premise P1; corrected Dec 28, audit M3-42)

**Version 40.** Adds "How the chain is rooted in the register and .obl"; corrects version 38 (F20 gives the record) and withdraws the A1 conclusion of version 39 under reading I (Q306 to Q315).

**Version 39.** Adds the test of whether kept witnesses are new items: no on the side of meaning (a witness is a copy of its actor), yes only as raw trace; continuation must come from A1 (Q299 to Q305). (superseded: see version 40; held only under reading E)

**Version 38.** Adds "How a witness happens": the turned target is other to its former self exactly by the comparison; the state cannot hold the witness; one kept bit can; checked (Q290 to Q298).

**Version 37.** Records Billy's decision to read F2 as "a distinction has been witnessed", and where continuation now sits (Q289). (superseded: see version 92; this is reading W, a reading, not a decision; Billy's words are history)

**Version 36.** Adds "Why a step happens at all": the frozen countermodels follow from F13's choice to keep occurrence apart from meaning; reading F2's witnessed positivity as performed is the smallest change that makes a step happen, and with symmetry every positive comparison occurs; checked (Q273 to Q288). (superseded in part: see the corrected section "Why a step happens at all"; "every positive comparison occurs" needs premise P2)

**Version 35.** After Billy asked me to read everything back, three independent checkers audited my Dec 23 to 24 additions and found 77 problems (`audit-20261224/`). This version fixes them. The one-premise chain of versions 31 to 34 is withdrawn: its premise was my relabel, the record size did the work, and the weights do not follow. "Following the math" is rewritten to mark what is supplied (signs, measure, carrier) and to drop joins and wrong math. The Dec 23 parts are corrected on the 121 gaps, the Beal record (cut off, not stopped), the one free bit, signs, and the quote check (Q258 to Q272).

**Version 34.** Corrects version 33: the pairs in the weight theorem are made by a supplied reader (a held return and a phase bit), not by the port updates; a port keeps one fired bit per return (Q255 to Q257).

**Version 33.** Adds: the weights tie to the premise read as self-comparison, with full support and a finite record; checked (Q251 to Q254). (superseded: see version 35; the one-premise chain is withdrawn)

**Version 32.** Adds: the 29-class result rests on the same premise (identity plus continuation); rebuilt and checked; its recurring part is eight quarter-turn cycles (Q247 to Q250). (superseded: see version 35; the one-premise chain is withdrawn)

**Version 31.** Adds "One premise": identity plus continuation force the quarter turn, reachability and reversibility in the overnight model; checked (Q244 to Q246). (superseded: see version 35; the one-premise chain is withdrawn)

**Version 30.** Adds "The supplied items, searched": 110 checked findings on which question, which step, weights, the zero record, reachability and enactment (`open-questions/`).

**Version 29.** Adds: the angle of the turn, the residual and the entropy are three measures of what the record misses (checked); entropy as the bits a record value fixes, with one sum for every kind of entropy (Q237 to Q243).

**Version 28.** Adds where the quarter turn comes from: the record forgets an evenly split answer; forced answers commute with the record, evenly split ones make the turn; checked here (Q234 to Q236).

**Version 27.** Adds "Following the math": the reply cycle as a quarter turn read as logic, algebra, geometry, orthogonality and entropy, with my own checks (`tools/quarter_turn_check.py`), and the constant 1 placed at the zero record (Q228 to Q233).

**Version 26.** Adds the Beal pick-up: the step where the overnight Beal record is cut off at 10:47 AM, worked by an agent on Dec 23 with its own decoder; this is not the overnight session's result (Q227).

**Version 25.** Corrects version 24. It said the missing session text was most likely only on a Mac and called the 121 missing messages. Billy: "It's all there". The overnight recordings and full-rate frames are on the Drive in the v11 master; 25 of the sessions known to the recovery only by name are in the Observatory copies; the 121 are the recovery's remaining open boundaries in the recorded material, by its own words not a complete count of missing turns (Q226).

**Version 24.** Adds the 20:52 and 21:15 UTC syntheses: the price of reading the whole next menu, reading the future against carrying it, and stripping a premise made exact (Q217 to Q225).

**Version 23.** Adds "The three walkthroughs (Dec 23)": what each walkthrough adds, and three disagreements in the record that this write-up did not have (Q211 to Q216).

**Version 22.** Adds the check of the recovery's open list against this repo: all 6,234 files it lists as unmatched are here, and so are the two Lean files it could not fetch. Session text is what stays open (`recovery-check/README.md`).

**Version 21.** Adds the 20:24 UTC synthesis and its key source: in a supplied binary comparison space, two tests on a deterministic charge-indexed response force the turn up to one bit, and with name independence one observed change forces every turn (Q205 to Q208).

**Version 20.** Adds the 19:52 UTC synthesis: a full future record can be silent about every event (Q200, Q201), and a reversible rule can still have indivisible readings (Q202 to Q204).

**Version 19.** Adds the 19:30 UTC synthesis and the study behind it, "From two replies to the cone": from one two-answer question to the signed law and the cone of pooled counts (Q188 to Q195). Joins the cone to the two fields (my reading, Q193, Q196, Q197).

**Version 18.** Adds five Drive syntheses from 18:19 to 19:23 UTC on Dec 23. I had stopped the hourly Drive checks at 07:28 UTC after two empty runs, so these were found only at 19:29 UTC. New in the account: what does select in the record (a declared obligation, Q172 to Q175), an internal step count (Q176), the quarter turn before the overnight work (Q169), a forced four-step cycle (Q170, Q171), the two fields and the one active law (Q177, Q186), joint support against marginal answers (Q179), cover against partition (Q180), and order as a cost (Q187).

**Version 17.** Adds the fifth Drive synthesis (Dec 23, 03:49 UTC). Two of its sources join the account exactly: what a symmetry fixes, no record tells apart (Q164, Q165), and an inner product on future answers exists exactly when repeated action never merges two cases (Q161 to Q163).

**Version 16.** Billy asked again for one account that joins everything. New: the account now starts from the algebra, checked here: two things are other exactly when their order matters (Q156 to Q160, `tools/math_check.py`). Also new: the two readings of the four names; the Force-to-SAT chain and the three kinds of cost; the trusted core of the language; two fields and their boundary; the Observatory as the system served; three symmetry breakers; the answered bounded-seed question; the physics answers; and full reference tables of the register and the 32 words.

**Version 15.** Adds the fourth Drive synthesis (Dec 23, 02:52 UTC) and the study that comes closest to a selection law: a choice made from a history mark that a returning cycle renews (Q145 to Q150). Billy said on Dec 23 that the work follows logic, maths, compelling formulations and elegant models. So parts 1 and 2 now lead with the mathematics, and sentences that judged material by who wrote it were taken out.

**Version 14.** Billy asked for one account that joins everything and tests its own beliefs. Eleven agents tested six beliefs and searched five areas (`prior-tests/`). Of their 375 evidence quotes, 368 match word for word, 6 match once markdown marks are dropped, and 1 is a copy of Q54. New: one account in seven parts at the top, a table of the beliefs that changed, a results ledger, and the third Drive synthesis (Dec 23, 01:28 UTC). Fixed: the algorithm is Billy's "that procedure", meant in its entirety, not "one test, run in a loop"; the 32 words are a candidate beside D7, not a layer over it; Billy ordered `model` out and named no count; the phone clock is exactly UTC minus 3, and 8:55 PM was the answer at 23:55 UTC, not the 23:59 request; "only two interaction laws" also needs bilinearity; derived XOR needs independent parts; only Atlas is shown to import the Reductions question.

**Version 13.** Says that the loop is a way of working, not a program. Adds the register's own minimality and the rolled-back F24, where the small language was first written (Dec 18, 20:38 UTC), and an open item on the minimum repair.

**Version 12.** Adds the second synthesis from the Drive (the prehistory, Dec 23, 00:50 UTC), with its two key sources found in the collection.

**Version 11.** Adds the full read of every overnight report (588 claims), a thread-by-thread table, Billy's 4:57 AM correction on geometry, and the tension over keeping as the centre.

**Version 10.** Adds the newest synthesis, the operational spine, from the Drive (Q98 to Q105).

**Version 9.**

- Version 8 called the Dec 20 to 21 session the latest. The overnight sessions are later (`ov-chain-001`, `mp-after-001`, `mp-peer-002`).
- Version 8 called the 31 words one Gemini session's proposal. The cut follows from the rule "An expression is an ai session", which leaves the word `model` nothing to do (`mp-after-016`).
- Version 8 said the latest session does not mention the 31-word design. Its files take Billy's rule that an expression is a session, and keep 32 words (`mp-implfork-001`, `mp-editions-001`).
- Quotes from saved session files cited the first copy of the file that existed. Some copies hold only metadata. 227 citations, Q47 to Q53 among them, now cite the copy that holds the text (`tools/fix_js_paths.py`). The quotes themselves did not change.
- Version 8 showed three starting statements as one start. Their equivalence is open (`mp-peer-023`).
- Version 8 showed v4 as the root. It is a separate lane (`mp-peer-006`).
- Version 8 left out what acts, Force Logic, ports, A1 and A2, and most of the register. They are now in.
- The gap count is now v11: 121 of the same 891 open, thread by thread (Q91, Q92). (superseded: see "The Codex recovery count"; whether the 121 are a subset of the 891 is not stated; audit L5-10)
- The phone clock may run about three hours behind UTC, not six (Q97).

**Version 8: latest first.** Billy asked that everything rest on the latest material, not on one reading. This version starts from the newest session (Dec 20, 18:04, to Dec 21, 00:40). Version 7 showed the 31-word design as if it were the newest step. It is one Gemini proposal that was never built, and the newest session uses 32 words (Q82, Q84). Version 7 also said that Billy's register (D1 to D7, F1 to F22) is not in this collection. A copy is, in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`.

Version 7 came from a check by another session:

Another session that Billy opened checked version 4 of this write-up against the files. Its results are on its own branch, `claude/vibrant-mccarthy-nh87j8`, under `deep-pass-20261222/second-session/`. I checked each point below in the files before changing anything here.

- **Other step lists.** Version 4 said that no other list of steps disagrees. That was wrong. Other lists carry the same name and differ (see "The same test in ten places"). The second session lists 242 step lists in all. I have not rechecked that list.
- **31 words.** Version 4 dated this design Dec 21. That is only when it was packaged. Its session ran from Dec 18 (Q71 to Q73). It was never built, and the newest session uses 32 words.
- **The other `.obl` design.** It was described by Dec 10, not first on Dec 21 (Q70).
- **Hidden messages.** Version 4 said that 327 were still hidden. Counted again, one per message: 266 have no text in the saved session files, and all 266 have it in the longer session copies. That text is now in the packs.
- **No number.** Version 4 cited Q11 for "no number at the start". Q11 does not say that. Another message of Dec 12 does, so the line now cites that one (Q75).
- **`.obl` and Core.** The small grammar (`input`, `other`, `change`, `recover`) has no parser. The second session said it exists only as text. That is not quite right: a 24-line Lean file defines it (Q76). The built language and Core do the test as one part among others (Q68, Q69, Q74).
- **Added.** The four moves of Dec 20 and Billy's reply (Q66, Q67).

## Reference: Billy's register, item by item

Built by the register reader (`r3-register`). Each item's exact quote is in `prior-tests/r3-register.jsonl`; numbers in brackets there are its evidence lines. "Built from" and "Dec 20-23" are that reader's reading. Every item's status file says `supplied`, with `lean: []` and `tests: []`; the "earlier evidence" column names Lean results the status files list. "c3", "c5" and so on are the brute-force checks ("session cells") that the texts report.

### Decisions (D)

| Item and title | Plain meaning | Key law, copied | Built from | Text status; earlier evidence | Dec 20-23 |
|---|---|---|---|---|---|
| D1 One kind of expression: the query | Everything is a yes/no question | `q : X \rightarrow \{0,1\}` | start | given; none | uses |
| D2 One recursive constructor: otherness | Ask whether two queries disagree | `\operatorname{other}(p,q)(x) = p(x) \oplus q(x)`; `other(p,p)` is constant 0 | D1 | given; `Terms.only_bit` | uses as `other` |
| D3 The complete grammar | Only `input` and `other` | `query := input \| other(query, query)` | D1, D2 | given; none | extended by D5 |
| D4 One preservation rule | What is kept must still fix the answer | `R(x)=R(y)\implies q(x)=q(y)` | D1 | given; c3; `recovery_iff_constant_on_fibres` | uses, as the core |
| D5 One additional operation for nonlinear computation | Add AND; it is the paid step | `\operatorname{change}(p,q)(x) = p(x)\,q(x)` | D1, D2 | given; c5, c7; `crossing_eq_and` | uses; repeats the constant-1 limit (66) |
| D6 What gets removed | Charge, turn, crossing, state and so on are not primitives | "Neither is a consequence of static comparison alone." | D1-D5 | given; owes derivations | uses |
| D7 The resulting language | Grammar plus one outside test | `recover(record, query)` | D3-D6 | given; none | grammar kept; word `recover` retired in the build (61) |

### Foundation, objects, computation (F1-F11)

| Item and title | Plain meaning | Key law, copied | Built from | Text status; earlier evidence | Dec 20-23 |
|---|---|---|---|---|---|
| F1 Existence | There are items | "Items have no required internal representation" | start | given; none | uses |
| F2 Otherness | A comparison of two items | `D(a,a) = 0`; `D(a,b) = D(b,a)`; `∃a,b: D(a,b) = 1` | F1 | assumed (17); `Terms.only_bit` | uses; still assumed (57, 58) |
| F3 The query | Fix one item; ask about others | `q_a(x) = D(a, x)` | F2, D1 | definition; none | uses |
| F4 Recursion | Compare queries without limit | `[p, q](x) = p(x) ⊕ q(x)` | F3, D2 | given; consequences c11; none | uses |
| F5 The four distinctions | One positive pair gives is, isn't, both, neither | profiles `A` 01, `B` 10, `[A,B]` 11, `[A,A]` 00 | F2-F4 | derived, names need a frame; c13; `Cell.all_four` | uses |
| F6 Neutrality | Comparing a thing with itself is silent | `0 = [p,p]` | F4 | derived; none | not named in newest Drive text; editions cite F5-F8 |
| F7 Fusion | Combining is disagreement; profiles form a space | `V = \operatorname{span}_{\mathbb F_2}\{D(a,-) : a \in U\}` | F4, F6 | derived; c11; `verify.py` census | uses |
| F8 Comparison between generated queries | Extend comparison to built queries | `B(Σ r(a_i), Σ r(b_j)) = ⊕ D(a_i, b_j)`; `B(u,u) = 0` | F2, F7 | derived by extension; c17; `Terms`, `Cell.pairing` | uses heavily |
| F9 The nonlinear operation: change | AND needs a controlled resource | `change(p,q)(x) = p(x)·q(x)`; `B(pA, qZ) = pq` | F8, D5 | assumes R1; c19; `crossing_eq_and` | uses |
| F10 Ordinary logic emerges | The usual gates, with their cost | `OR` = `[[x,y],x*y]` | F4, F9, constant 1 | derived; c20; none | uses |
| F11 A program | Named steps; a shared result is paid once | cost = number of distinct `*` nodes | F9, F10 | definition; c20; none | uses (adder tests) |

Exact F8 display line: `B\Big(\sum_i r(a_i), \sum_j r(b_j)\Big) = \bigoplus_{i,j} D(a_i, b_j)`.

### Formulations, Force, execution (F12-F22)

| Item and title | Plain meaning | Key law, copied | Built from | Text status; earlier evidence | Dec 20-23 |
|---|---|---|---|---|---|
| F12 Formulation | State the problem before claiming a result | `𝓕 = (X, S, T, 𝒜, C)` | F1-F11 | definition; none | uses; a sixth field `E` is proposed |
| F13 Derivation | Same answer can have a different build history | `[[a,b],b]      // same profile as a: (a+b)+b = a` | F11, F12 | definition; c22; none | uses |
| F14 Equivalence | Six kinds of "equal" | "A compiler must establish the equality required by the formulation" | F13 | definition; none | uses |
| F15 The preservation principle | Every needed difference survives in the record | `R \vdash q \iff \forall x,y,\; R(x)=R(y) \Rightarrow q(x)=q(y)` | D4 | definition, general outcomes; c27; `recovery_iff_constant_on_fibres` | uses, central |
| F16 Force | Given one record value: none, 0, 1, or open | `R=r \Vdash q=y \iff F_r \neq \varnothing \wedge \forall x\in F_r,\ q(x)=y` | F15 | derived; charge translation only proposed; c30 | uses, central |
| F17 Derivability | Determined means buildable | `S \vdash_{\mathrm{derive}} q \iff q \in S^{\perp\perp}` | F9, F15 | theorem needing constants; c33; `LogicOfSigns.completeness` | uses |
| F18 The turn | If two compare positively, one adds itself to the other | `T_a(x) = x + B(a,x)\,a`; `T_a² = I`; `B(T_a x, T_a y) = B(x, y)` | F8 | derived transformation, not a law; c35; `universal_symplectic_transvection_ybe` | uses; adds uniqueness (56) |
| F19 The crossing | Swap order while keeping the total effect | `T_a T_x = T_{T_a(x)} T_a` | F18 | derived rewrite; running it needs admission; c37 | changes: positive guard (63, 64) |
| F20 Trace | History is an ordered list of acts | `h = a₁a₂⋯aₙ`; `h' = ha` | admitted actions (A1) | definition; none | uses |
| F21 Trace becomes a query | A history is what future requests would see | `h \sim h' \iff \forall t,\ Q_h(t) = Q_{h'}(t)` | F20, F15, a supplied `view` | derived (Myhill-Nerode); c39; `memory_iff` and others | refines: view includes refusal (65) |
| F22 State emerges | State is histories with the same futures | `\mathrm{State} = \mathrm{Trace}/\!\sim`; `Q_{ha}(t) = Q_h(at)` | F21 | derived; converse open; c39 | uses; weak converse claimed (67) |

### Rolled back, and the admissions

| Item | Plain meaning | Key law | Status | Dec 20-23 |
|---|---|---|---|---|
| F23 Memory is state | Memory is retained outputs; the smallest is state | `R(h) = (q_1(h), \ldots, q_k(h))`; must be update-closed | withdrawn Dec 18 (52-54) | stays withdrawn (59); update closure is used under `reuse` (my reading) |
| F24 Minimum memory | How many bits are needed | `M = \lceil \log_2 N \rceil`; `K = \max_r \lvert q(R^{-1}(r)) \rvert` | withdrawn (55) | built `covers` returns `⌈log₂ m⌉` (60) |
| A1 Execution law (D7) | What can happen | must be a function of record and interaction | not admitted | form of F18 argued; occurrence not derived |
| A2 Selection mechanism (D7) | Which permitted act happens | total function of the record, fixed tie-break | not admitted | who acts is settled; next act open |

A settlement record says an AI reply named "A1" and "A2" (68). The need for a law and a selector is in the D6 amendment.

### Every law and invariant, in one list

**Comparison (F2 onward)**
1. Self-silence: `D(a,a) = 0`; lifts to `B(u,u) = 0`; for any anchor set, `tᵀDt = 0`.
2. Reciprocity: `D(a,b) = D(b,a)`.
3. Witnessed distinction: some pair has `D = 1`.
4. `B` is bilinear and non-degenerate on profiles. Rank is even and at least 2; `|V| = 2^r`.

**Algebra (D2, D5, F7)**

5. `other`: commutative, associative, self-cancelling, identity 0.
6. `change`: commutative, associative, idempotent, distributes over `other`, `change(p,0) = 0`.
7. Without constant 1, every expression is 0 where all inputs are 0.

**Preservation, Force, proof (D4, F15-F17)**

8. `R ⊢ q` iff `q` is constant on each record class.
9. Closure: preserved queries stay preserved under `other` and `change`; tuples and post-processing too.
10. Force: infeasible, forced false, forced true, undetermined. Unknown belongs to the checker.
11. Determination equals finite derivability (finite cases, finite readings, constant 1, R1).

**Minimality**

12. The coarsest sufficient record is the split by the answers (D4, F15).
13. State is the smallest deterministic machine for the futures (F21, F22).
14. Cost: `other` free, `change` 1, each distinct node once. No claim of fewest changes in general (F17).

**Turn and crossing**

15. `T_a² = I`; `T_a` linear; `B` preserved; three turns on the charge plane give all six permutations.
16. Crossing identity; braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂`.

**Trace**

17. Traces form a free monoid. Equivalent traces stay equivalent when extended. `[h]·a = [ha]`.

**Determinism and honesty of rewrites**

18. Finite trees, total evaluation.
19. A law has no unspecified choice; selection is total with a fixed tie-break; randomness only as a recorded seed.
20. Canonical equality, no floating point; canonical counterexample (least pair).
21. Single assignment, acyclic names; textual order for traces.
22. No silent rewriting; a replacement needs the required equality.
23. Unknown is measured in deterministic units, never wall-clock time.

The unified edition also lists 18 numbered "Invariants" tests (scope, grounding, availability, closure, preservation, equality, cost, determinacy, witness, admission, viability, causality, identity, history, disclosure, continuation, proof fidelity, uncertainty). These are its proposals, not register items.

## Reference: the 32 words

Built by the dictionary reader (`r3-words`). Definitions are copied from the "Deterministic Operational Rule" column of `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`; exact quotes are in `prior-tests/r3-words.jsonl`. The "Test / Force" column and the finite-1 mapping are that reader's reading.

Definitions are the "Deterministic Operational Rule" column of `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, copied as written. The text in `rust/src/dictionary.rs` is worded differently. "Test" means: equal records must give equal answers. finite-1 is a list of allowed constructs, not of words, so the last column is my mapping.

| # | Word | Definition (copied) | Test / Force (my reading) | finite-1 |
|--:|---|---|---|---|
| 1 | `model` | Isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts. | Frames the test: fixes which cases and laws count. | not named (file header) |
| 2 | `port` | Allocates metric-free boundary atom (`DecidableEq`) or ring direction `(u,v) ≠ (0,0)` on $\Gamma_0$. | None. Builds objects, not answers. | no |
| 3 | `line` | Checks `p ≠ q` (`[p,q] ≠ 0`, `sq > 0`, $\lambda_2 = -\lambda_1 \neq 0$); rejects 1-end idle collapse `p == q`. | None direct. Its refusal makes some actions undefined. | no |
| 4 | `case` | Fixes canonical index order `0..N-1` for all evaluations, least witnesses, decoders, and quotients. | The rows that covers and force range over. | yes |
| 5 | `word` | Parses `{+,-,i,I,X,Z,J,Y}` confluently into `(x, z, p) = i^p X^x Z^z` via `p' = (p+q+2⟨z,u⟩) mod 4`. | None direct. | no |
| 6 | `bit` | Constant leaf: `eval(bit(b), ρ) = b`. | Constant reading or target. | only a declared unit 1 |
| 7 | `read` | Aligned snapshot read: `eval(read(i), ρ) = ρ[i]`. | Supplies the record and target columns. | yes (supplied Boolean columns) |
| 8 | `compare` | Evaluates symmetric irreflexive $D(u,v)$ on atoms and bilinear $B(s,t) = m(s)^\top D m(t)$ on profiles. | Source of pairing bits. Not enough alone to keep identity. | no |
| 9 | `other` | Pointwise disagreement `eval(φ,ρ) ⊕ eval(ψ,ρ)`; self-cancelling (`[b,[b,x]] = x`). | Free way to build an answer. | yes |
| 10 | `change` | Nonlinear crossing `eval(φ,ρ) ∧ eval(ψ,ρ)` (= 4-mark meridian rewiring failure `x && z`). | The paid step when XOR cannot answer. | yes |
| 11 | `branch` | Constant-folded `other(no, change(read(r), other(yes, no)))` (`yes == no ↦ yes`). | Shorthand over other and change. | no |
| 12 | `turn` | Endogenous transvection $T_a(x) = x \oplus B(a,x)a$ (unique nonidentity $B$-symmetry fixing $a^\perp$). | A step whose effect must survive the record. | no |
| 13 | `braid` | Effect-preserving passage $R(a,x) = (T_a(x), a)$ ($T_a T_x = T_{T_a x} T_a$; generates $Q_8$ on 3 places). | Same, on pairs. | no |
| 14 | `produce` | Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$ (`128 → 56 → 1`). | Same; can lose information (many inputs give zero). | no |
| 15 | `witness` | Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$, and $\mathrm{sq}[C,N]=\omega^2 \ge 0$ (`0` iff `C` attaches to shared port $q$). | Geometry check, not a test verdict. | no |
| 16 | `compose` | Eliminates shared port $q$ via quadratic compilation (`p ≠ r`; escapes single-port Borel trap $\mathfrak{b}_q$). | Can be undefined; a record must keep that difference. | no |
| 17 | `compile` | Deterministic partition refinement to first-appearance minimal Nerode machine $F$ (`0` archival registers). | Test against all futures: coarsest sufficient record. | no |
| 18 | `enact` | Evaluates $L W R$ or swap `dual(x,z,p) = (z, x, (p+2⟨x,z⟩) mod 4)` across shared boundary ports. | None direct. | no |
| 19 | `covers` | Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$. | The test itself. | yes |
| 20 | `force` | Scans fibre $W^{-1}(w)$ in order `0..N-1` into the 4-valued Force Lattice with least witnesses. | Force itself: the test on one fibre. | yes |
| 21 | `switch` | 3-CNF switch $\operatorname{Extend}(F,s) \iff (s=0 \lor \operatorname{SAT}(F))$: `ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`. | Force applied to 3-CNF satisfiability. | no |
| 22 | `perp` | Enumerates hidden twin pairs $S^\perp = \{(i,j) : i<j \land \forall s\in S, s(i)=s(j)\}$ and bidual $S^{\perp\perp}$. | Lists the pairs the test cannot separate. | no |
| 23 | `cancel` | Enumerates even-weight subsets $D(W)$ (`\|S\|=2` collisions, `\|S\|=4` $\chi$); filters $B_S(p,q)=0$ per crossing. | Parity obstruction to an XOR-only decoder. | no |
| 24 | `derive` | Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$. | Test with a formula as the certificate. | no |
| 25 | `reuse` | Tests refusal-aware continuation congruence $\operatorname{Covers}((W, a), \operatorname{map}(W, \delta(\cdot, a)))$. | Test applied after a step: definedness and result. | no |
| 26 | `reversible` | Verifies two-sided congruence $E \subseteq W \subseteq F$: $W(x)=W(y) \iff W(f_a(x))=W(f_a(y))$. | Test in both directions. | no |
| 27 | `build` | Shared affine-bank recursion $\operatorname{Build}(k, V, T)$ charging `1` per new product $a \wedge b$ across all outputs. | Cost of passing the test. | no |
| 28 | `encode` | Computes exact width-$w$ cost $J_w(f)$ ($J_1(f) = c_\wedge(f)$, $E(s,w)=1 \iff s < J_w(f)$) with free final decoder. | Cost with a record of limited width. | no |
| 29 | `decide` | Uniform deterministic Turing/circuit decision within $t(\|x\|)$ across all lengths (`P`, `NP` verifier, `coNP`). | Uniform machine claim, outside one finite table. | no |
| 30 | `perp_inf` | Asymptotic eventual blindness $\exists N_q\;\forall n \ge N_q,\; q(x_n)=q(y_n)$ ($P = P^{\perp_\infty\perp_\infty}$, $P=NP \iff \exists m, E_m=0$). | Blindness of the test along a sequence. | no |
| 31 | `prove` | Emits standalone `.cert.lean` importing `ForceDictionary`/`UnifiedDots` and checks exit `0` + SHA-256 receipt. | Asks for the positive verdict. | yes (signed request) |
| 32 | `refute` | Certifies negation via least collision, empty fibre, Borel trap, backward collision, or shared-lift rank witness. | Asks for the negative verdict. | yes (signed request) |

Cost notes. `change`, `branch` and `compose` carry paid cost 1 in the dictionary. All others carry 0.

One mismatch between the two sources: `DICTIONARY.md` names the refusal of `line` `NoIdleState`; `dictionary.rs` names it `IdleCollapse`.

### The finite-1 list, as written

`obl-complete-edition/Blueprint.md` line 308 (same line in `obl-implementation-edition`): "One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force."

It is a release proposal. The other profile, legacy-32, keeps the whole candidate grammar in an isolated reader. Results move into finite-1 only after per-command checks. `model` still opens the file in the existing reader.

### The midnight compiler subset (Dec 21, about 12:19 to 12:35 AM phone time)

- finite named cases
- binary and multivalued reading columns
- `other`, `change`
- `covers`, `force`
- `prove`, `refute`

It is a study compiler. General lowering of all 32 is named as still to be built. Two differences from finite-1: it allows multivalued columns, and its sentence does not mention a unit, records or named terms.

A third, smaller sign: a Dec 20 study, packaged Dec 23, says its new files use `model` plus these eight.

### Retired or disputed, newest first

| When | Term | What happened | Replaced by |
|---|---|---|---|
| Dec 21, 10:15 to 10:42 AM (phone) | `force` answer names (kept, renamed) | Infeasible, Forced false, Forced true, Free are given new names. Meanings unchanged | Neither, Isn't, Is, Both |
| Dec 21, after 1:24 AM (phone) | "contact" (never one of the 32) | Retired as an undefined starting term | The named operation: incidence, comparison, composition, occurrence |
| Dec 21, 1:18 to 1:24 AM | "permission", "permitted" (never among the 32) | Removed from the foundation. No 33rd word | Definedness, constructibility, Force, consequence, preservation, occurrence |
| Dec 21, 1:18 AM | `reuse` (kept) | Its `permission_mismatch` error is reread as lost definedness. The code string was not renamed, as far as I saw | Same word; reduces to `covers` |
| Dec 21, 12:35 AM | `other` (kept) | Claimed forced when a binary result survives fusion, under independent variation. Its status changes, not its definition | Same word |
| Dec 20, 23:12 UTC | all 32 | Renamed as a profile, "legacy-32": candidate, read in isolation | finite-1 is proposed as the trusted slice |
| Dec 18 to 20; spec packaged Dec 21 | `model` (disputed) | Billy: "Get 'model' the fuck out of here." Gemini turned that into 31 words. Never built | Gemini: nothing, every expression is a session. Codex: keeps it as file scope only |
| by Dec 20 | `recover` | Parser rejects it | `covers` and `force`; `derive` for building the decoder. It stays in the D7 mathematics |
| by Dec 20 | `state`, `keep`, `wire`, `seq`, `par`, `action`, `apply` | Rejected old v8 tokens | `line` and live bindings; `covers`, `compile`, `reversible`; shared ports; `turn`, `braid`, `produce`, `enact` |
| by Dec 20 | `allow` | Rejected | Shared fusion-boundary ports |
| by Dec 20 | `probe`, `assume`, `type`, `let`, `return`, `by`, `cert`, `least` | Rejected | `read`; `compare`; `port` and `case`; plain `=`; `enact` or `covers`; `prove`/`refute`; `compile`/`reversible` |
| by Dec 20 | Memory, Record, Register, WireTable; untyped ternary `S(a,b,x)`; fixed round numbers | Excluded by the dictionary | Survival in live state; an explicit port import; computed outputs |

On `model`, the newest text I found (Dec 21, 1:18 AM) still lists it: "Specifies the mathematical universe being considered."

## Sources

The full quotes are in `claims/WRITE-UP.jsonl`. Files that start with `drive:` are on Billy's Drive and not yet in this repo.

| Id | Date | File | Line or message |
|---|---|---|---|
| Q1 | 2026-12-12 | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` | 5 |
| Q2 | 2026-12-13 12:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4185 (45.2.3059) |
| Q3 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3086 (main.md message 7776) |
| Q4 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 19 |
| Q5 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 20 |
| Q6 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 21 |
| Q7 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 22 |
| Q8 | 2026-12-21 00:27 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3276 (main.md message 7783) |
| Q9 | 2026-12-12 19:24 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/33` | 630 (33.1.6398) |
| Q10 | 2026-12-12 02:12 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 1118 (45.2.305) |
| Q11 | 2026-12-20 01:07 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/15` | 765 (15.1.979) |
| Q12 | 2026-12-13 12:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4218 (45.2.3059) |
| Q13 | 2026-12-13 12:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4220 (45.2.3059) |
| Q14 | 2026-12-08 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt` | 184 |
| Q15 | 2026-12-05 or earlier | `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean` | 5 |
| Q16 | 2026-12-15 or earlier | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean` | 2 |
| Q17 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/README.md` | 34 |
| Q18 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 22 |
| Q19 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` | 74 |
| Q20 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` | 73 |
| Q21 | 2026-12-20 02:48 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 2452 (6.1.6061) |
| Q22 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3976 (main.md message 8233) |
| Q23 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3920 (main.md message 8233) |
| Q24 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3929 (main.md message 8233) |
| Q25 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3931 (main.md message 8233) |
| Q26 | 2026-12-18 17:07 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 15097 (45.3.12603) |
| Q27 | 2026-12-21 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SESSION_FULL_DOSSIER.md` | 255 |
| Q28 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3972 (main.md message 8233) |
| Q29 | 2026-12-20 13:34 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 21417 (6.1.14205) |
| Q30 | 2026-12-20 13:33 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6320 (5.1.17080) |
| Q31 | 2026-12-20 11:58 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 16284 (6.1.12961) |
| Q32 | 2026-12-17 17:10 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/29` | 5716 (29.1.13198) |
| Q33 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3258 (main.md message 7776) |
| Q34 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S07.md` | 2094 |
| Q35 | 2026-12-18 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` | 10704 (28.2.815) |
| Q36 | 2026-12-17, 03:45 | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` | 112 |
| Q37 | 2026-12-17 | `3-studies/whole-picture-and-reviews/grand-synthesis-1218-d/Turns.tsv` | 65 |
| Q38 | 2026-12-17 | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` | 110 |
| Q39 | 2026-12-17 or later | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-paper-discovery-20261220/works.csv` | 8230 |
| Q40 | date unknown | `3-studies/outside-problems/lane3-dynamic-ports-noisy-synthesis-and-approval/lean/ObeliskAlgorithmForcedSynthesis.lean` | 13 |
| Q41 | 2026-12-18 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` | 10659 (28.2.815) |
| Q42 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 19 |
| Q43 | 2026-12-20 02:32 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` | 6.1.5690 |
| Q44 | 2026-12-20 02:32 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` | 6.1.5690 |
| Q45 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/README.md` | 33 |
| Q46 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/PROVENANCE.md` | 3 |
| Q47 | 2026-12-13 14:08 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.146 |
| Q48 | 2026-12-13 18:05 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6364 |
| Q49 | 2026-12-13 18:22 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6583 |
| Q50 | 2026-12-13 18:07 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6373 |
| Q51 | 2026-12-12 07:55 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/40` | 742 (40.2.1317) |
| Q52 | 2026-12-13 18:40 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6728 |
| Q53 | 2026-12-13 17:25 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.5189 |
| Q54 | 2026-09-22 | `6-older/20261222-repo-obelisk-theory/theory/sources/l3-closure/ORIGINAL-DIALOGUE.md` | 2011 |
| Q55 | 2026-10-19 | `6-older/20261222-repo-obelisk-theory/research/handoffs/obelisk-lead-handoff-20261109/OBELISK-WHAT-IT-IS.md` | 128 |
| Q56 | 2026-11-12 22:12 UTC | `6-older/20261222-repo-obelisk-theory/research/handoffs/gemini-polarity-20261112/TRANSCRIPT.md` | 21 |
| Q57 | 2026-11-16 or 17 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/133` | 1663 (133.1.1533) |
| Q58 | 2026-11-17 | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/studies.csv` | 6991 |
| Q59 | 2026-11-14 | `6-older/20261222-repo-obelisk-theory/research/handoffs/investigator-archive-20261114/INVESTIGATOR_ARCHIVE/record/transcript_verbatim.md` | 6724 |
| Q60 | 2026-12-04 | `6-older/20261222-repo-obelisk-v5/reviews/2026-12-04/carryover/8-v2-v4.md` | 23 |
| Q61 | 2026-12-08 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/retired-2026-12-08-gameplan/obelisk_v4_master_gameplan.md` | 34 |
| Q62 | 2026-12-09 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-theory-chat-2026-12-09/03-number-free-reduction-and-break-tests.md` | 56 |
| Q63 | 2026-09-18 | `6-older/20261222-repo-obelisk-theory/research/handoffs/obelisk-lead-handoff-20261109/S2-meaning.md` | 31 |
| Q64 | 2026-12-20 13:33 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6321 (5.1.17083) |
| Q65 | 2026-10-27 | `6-older/20261222-repo-obelisk-theory/archive/records/runs/20261027-contract-refresh-2/outputs/13-check-statements.txt` | 46 |
| Q66 | 2026-12-20 02:21 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 2185 (6.1.5632) |
| Q67 | 2026-12-20 02:30 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 2437 (6.1.5648) |
| Q68 | date unknown | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs` | 214 |
| Q69 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Compiler.swift` | 32 |
| Q70 | 2026-12-10 | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` | 99 |
| Q71 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/00_README_AND_MASTER_INDEX.md` | 3 |
| Q72 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/00_README_AND_MASTER_INDEX.md` | 55 |
| Q73 | 2026-12-19 23:03 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` | 9539 (13.1.10570) |
| Q74 | date unknown | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` | 966 |
| Q75 | 2026-12-12 01:50 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a267b6-5db1-7e20-b07c-ece0ee34678b.js` | 33.1.1497 |
| Q76 | date unknown | `3-studies/exchange-and-witnesses/compose-audit-3e80/Strict.lean` | 4 |
| Q77 | 2026-12-20 18:04 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 29 (main.md message 13) |
| Q78 | 2026-12-20 23:59 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2552 (main.md message 7420) |
| Q79 | 2026-12-20 20:50 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 643 (main.md message 4512) |
| Q80 | 2026-12-20 20:50 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 645 (main.md message 4512) |
| Q81 | 2026-12-20 20:50 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 641 (main.md message 4512) |
| Q82 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2570 (main.md message 7776) |
| Q83 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2585 (main.md message 7776) |
| Q84 | 2026-12-20 18:44 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 72 (main.md message 1356) |
| Q85 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3922 (main.md message 8233) |
| Q86 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3982 (main.md message 8233) |
| Q87 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3928 (main.md message 8233) |
| Q88 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 17 |
| Q89 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 22 |
| Q90 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 28 |
| Q91 | 2026-12-22 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/COUNTS.json` | 12 |
| Q92 | 2026-12-22 21:15 UTC (Drive time) | `drive:BREAKTHROUGH-READING-MAP.md` | 65 |
| Q93 | 2026-12-22 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Atlas-native-rate-crosswitnesses.md` | 1 |
| Q94 | 2026-12-22 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Fork-Blueprint-arc.md` | 3 |
| Q95 | 2026-12-22 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Fork-Blueprint-arc.md` | 185 |
| Q96 | 2026-12-22 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 1 |
| Q97 | 2026-12-22 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Blueprint-pre-midnight-supplement.md` | 388 |
| Q98 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 5 |
| Q99 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 27 |
| Q100 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 28 |
| Q101 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 32 |
| Q102 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 21 |
| Q103 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 100 |
| Q104 | 2026-12-22 23:06 UTC (Drive time) | `drive:Codex-Obelisk-cross-lane-operational-spine-20261222.zip!README.md` | 3 |
| Q105 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 107 |
| Q106 | 2026-12-17 07:23 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26759-4efe-76b1-b0b8-2292d8568d7c.js` | 35.1.8852 |
| Q107 | 2026-12-17 07:23 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26759-4efe-76b1-b0b8-2292d8568d7c.js` | 35.1.8852 |
| Q108 | 2026-12-20 09:29 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a266e7-3e80-7882-aeef-aa69f9fac4bc.js` | 9.1.32610 |
| Q109 | 2026-12-20 09:29 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a266e7-3e80-7882-aeef-aa69f9fac4bc.js` | 9.1.32610 |
| Q110 | 2026-12-23 00:50 UTC (Drive time) | `drive:HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md` | 3 |
| Q111 | 2026-12-23 00:50 UTC (Drive time) | `drive:HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md` | 3 |
| Q112 | 2026-12-23 00:50 UTC (Drive time) | `drive:HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md` | 131 |
| Q113 | 2026-12-23 00:54 UTC (Drive time) | `drive:Codex-Obelisk-recursive-foundations-exact-source-addendum-20261223.zip!README.md` | 9 |
| Q114 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md` | 13 |
| Q115 | 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md` | 28 |
| Q116 | 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md` | 38 |
| Q117 | 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md` | 1 |
| Q118 | 2026-12-18 20:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a288cc-d32f-75f3-a792-fdf4486cb123.js` | 20.2.1806 |
| Q119 | 2026-12-18 20:38 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a288cc-d32f-75f3-a792-fdf4486cb123.js` | 20.2.1913 |
| Q120 | 2026-10-23 | `6-older/20261222-repo-obelisk-theory/archive/records/runs/20261022-schreiber-reading/dialogue.md` | 11 |
| Q121 | 2026-10-29 | `6-older/20261222-repo-obelisk-theory/archive/records/runs/20261029-head-note/NOTE.md` | 19 |
| Q122 | 2026-12-17 07:23 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26759-4efe-76b1-b0b8-2292d8568d7c.js` | 35.1.8852 |
| Q123 | 2026-12-13 19:47 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.8057 |
| Q124 | 2026-12-20 13:42 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` | 5.1.17405 |
| Q125 | 2026-12-20 13:42 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` | 5.1.17405 |
| Q126 | 2026-12-20 13:42 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29203-e7d8-72b0-a291-3d4eaa6bb09e.js` | 5.1.17405 |
| Q127 | 2026-12-13 14:08 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.155 |
| Q128 | 2026-12-13 14:44 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.880 |
| Q129 | 2026-12-13 19:07 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.7452 |
| Q130 | 2026-12-13 19:10 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.7461 |
| Q131 | 2026-12-13 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.7862 |
| Q132 | 2026-12-13 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.7862 |
| Q133 | 2026-12-20 09:29 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a266e7-3e80-7882-aeef-aa69f9fac4bc.js` | 9.1.32610 |
| Q134 | Dec 21, about 4:57 AM phone time | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0130-to-0527-reconstruction.md` | 88 |
| Q135 | 2026-12-21 00:27 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Export.md` | 12 |
| Q136 | 2026-12-21 00:30 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md` | 3337 |
| Q137 | 2026-12-21 00:33 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Export.md` | 52 |
| Q138 | 2026-12-23 01:28 UTC (Drive time) | `drive:EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md` | 44 |
| Q139 | 2026-12-23 01:28 UTC (Drive time) | `drive:EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md` | 38 |
| Q140 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` | 22 |
| Q141 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` | 6 |
| Q142 | 2026-12-23 01:28 UTC (Drive time) | `drive:EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md` | 21 |
| Q143 | date unknown (Dec 20 GrandFinal folder) | `3-studies/observatory-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md` | 3 |
| Q144 | date unknown (Dec 20 GrandFinal folder) | `3-studies/observatory-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md` | 52 |
| Q145 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 34 |
| Q146 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 36 |
| Q147 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 38 |
| Q148 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 40 |
| Q149 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 42 |
| Q150 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 20 |
| Q151 | 2026-12-23 02:52 UTC (Drive time) | `drive:RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md` | 19 |
| Q152 | 2026-12-23 02:52 UTC (Drive time) | `drive:RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md` | 44 |
| Q153 | 2026-12-23 02:52 UTC (Drive time) | `drive:V11-DRIVE-DELIVERY-COMPLETE.md` | 34 |
| Q154 | 2026-12-23 02:52 UTC (Drive time) | `drive:RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md` | 42 |
| Q155 | 2026-12-23 02:52 UTC (Drive time) | `drive:RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md` | 9 |
| Q156 | 2026-12-13 (Core) | `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Sign.swift` | 118 |
| Q157 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md` | 25 |
| Q158 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md` | 27 |
| Q159 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md` | 27 |
| Q160 | 2026-12-13 (Core) | `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Sign.swift` | 18 |
| Q161 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/metric-29078/Read.md` | 24 |
| Q162 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/metric-29078/Read.md` | 21 |
| Q163 | 2026-12-23 03:49 UTC (Drive time) | `drive:PROOF-BANK-AND-MEMORY-LAW.md` | 54 |
| Q164 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/frame-query-01a290db/Result.md` | 5 |
| Q165 | 2026-12-23 03:49 UTC (Drive time) | `drive:PROOF-BANK-AND-MEMORY-LAW.md` | 22 |
| Q166 | 2026-12-23 03:49 UTC (Drive time) | `drive:PROOF-BANK-AND-MEMORY-LAW.md` | 26 |
| Q167 | 2026-12-23 03:49 UTC (Drive time) | `drive:PROOF-BANK-AND-MEMORY-LAW.md` | 44 |
| Q168 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/metric-29078/Read.md` | 9 |
| Q169 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/context-1220/Cycle.md` | 22 |
| Q170 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/wiring-01a290db/Report.md` | 66 |
| Q171 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/wiring-01a290db/Report.md` | 68 |
| Q172 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md` | 5 |
| Q173 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md` | 7 |
| Q174 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md` | 79 |
| Q175 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 5 |
| Q176 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 117 |
| Q177 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-half-01a2913b/Report.md` | 5 |
| Q178 | 2026-12-23 18:56 UTC (Drive time) | `drive:GAMMA-FROM-RETENTION-TO-SELECTION.md` | 22 |
| Q179 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/whole-picture-and-reviews/concordance-3e80/Report.md` | 39 |
| Q180 | 2026-12-23 18:19 UTC (Drive time) | `drive:WITNESS-TO-AUTONOMY-AND-COST.md` | 29 |
| Q181 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/witness-29078/Read.md` | 76 |
| Q182 | 2026-12-23 18:19 UTC (Drive time) | `drive:WITNESS-TO-AUTONOMY-AND-COST.md` | 8 |
| Q183 | 2026-12-23 18:56 UTC (Drive time) | `drive:GAMMA-FROM-RETENTION-TO-SELECTION.md` | 62 |
| Q184 | 2026-12-23 19:23 UTC (Drive time) | `drive:FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md` | 25 |
| Q185 | 2026-12-23 11:20 UTC (Drive time) | `drive:RECEIVER-HANDOFF-20261223.md` | 31 |
| Q186 | 2026-12-23 18:56 UTC (Drive time) | `drive:GAMMA-FROM-RETENTION-TO-SELECTION.md` | 14 |
| Q187 | 2026-12-23 19:23 UTC (Drive time) | `drive:FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md` | 28 |
| Q188 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 7 |
| Q189 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 7 |
| Q190 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 45 |
| Q191 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 104 |
| Q192 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 101 |
| Q193 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 137 |
| Q194 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 143 |
| Q195 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 5 |
| Q196 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-half-01a2913b/Report.md` | 15 |
| Q197 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-half-01a2913b/Report.md` | 15 |
| Q198 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/frontier-01a290db/Report.md` | 121 |
| Q199 | 2026-12-23 19:30 UTC (Drive time) | `drive:OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md` | 12 |
| Q200 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/continuation-readout/whole-theory/Joint.md` | 3 |
| Q201 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/continuation-readout/whole-theory/Joint.md` | 3 |
| Q202 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` | 42 |
| Q203 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` | 52 |
| Q204 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` | 3 |
| Q205 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/admissible-operations/README.md` | 14 |
| Q206 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/admissible-operations/README.md` | 18 |
| Q207 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/admissible-operations/README.md` | 20 |
| Q208 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/admissible-operations/README.md` | 38 |
| Q209 | 2026-12-23 20:24 UTC (Drive time) | `drive:MULTI-CUT-COMPLEXITY-AND-ADMISSION.md` | 13 |
| Q210 | 2026-12-23 20:24 UTC (Drive time) | `drive:MULTI-CUT-COMPLEXITY-AND-ADMISSION.md` | 10 |
| Q211 | date unknown (v7 copy) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/Primitives.lean` | 17 |
| Q212 | date unknown (v6 copy) | `2-core-and-proofs/20261222-repo-obelisk-v6/README.md` | 11 |
| Q213 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 4 |
| Q214 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/Fundamental.log` | 13 |
| Q215 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 26 |
| Q216 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md` | 33 |
| Q217 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/computation/odd-routing/Review18.md` | 46 |
| Q218 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/computation/odd-routing/Review18.md` | 46 |
| Q219 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/session-synthesis/Synthesis.md` | 50 |
| Q220 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/session-synthesis/Synthesis.md` | 46 |
| Q221 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/invariant-crosscheck/README.md` | 11 |
| Q222 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md` | 21 |
| Q223 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md` | 21 |
| Q224 | 2026-12-23 20:52 UTC (Drive time) | `drive:ROUTING-AND-RELATIONAL-QUOTIENT.md` | 28 |
| Q225 | 2026-12-23 21:15 UTC (Drive time) | `drive:PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md` | 31 |
| Q226 | 2026-12-23 00:50 UTC (Drive time) | `drive:V11-RECOVERY-SCOPE-AND-VERSIONS.md` | 6 |
| Q227 | 2026-12-21, UI 10:47 AM (rebuilt from screen recordings) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 704 |
| Q228 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/axiom-return-1220/Result.md` | 139 |
| Q229 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/session-synthesis/Synthesis.md` | 45 |
| Q230 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md` | 15 |
| Q231 | 2026-12-22 (the recovery reading a Dec 21 recording) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!04-pixel-evidence/final-receipt/Codex-pass45-two-final-manual-checks.zip!START-HERE.md` | 7 |
| Q232 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` | 38 |
| Q233 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md` | 12 |
| Q234 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 48 |
| Q235 | 2026-12-21, 9:55-9:58 AM phone time | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Beal-morning-supplement.md` | 436 |
| Q236 | 2026-12-21, 9:55-9:58 AM phone time | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Beal-morning-supplement.md` | 275 |
| Q237 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/angular-29199/Probe.lean` | 26 |
| Q238 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/angular-29199/Probe.lean` | 11 |
| Q239 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/angular-29199/Probe.lean` | 14 |
| Q240 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/exponential-29199/Read.md` | 29 |
| Q241 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/exponential-29199/Read.md` | 55 |
| Q242 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/exponential-29199/Read.md` | 31 |
| Q243 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/exponential-29199/Read.md` | 67 |
| Q244 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-logic-01a2913b/Report.md` | 56 |
| Q245 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md` | 2 |
| Q246 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/README.md` | 7 |
| Q247 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 7 |
| Q248 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 35 |
| Q249 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 5 |
| Q250 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 60 |
| Q251 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/finite-law/README.md` | 3 |
| Q252 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/finite-law/README.md` | 7 |
| Q253 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/finite-law/README.md` | 146 |
| Q254 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/recursive-storage/README.md` | 83 |
| Q255 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/order-memory/README.md` | 11 |
| Q256 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/order-memory/README.md` | 11 |
| Q257 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md` | 20 |
| Q258 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 50 |
| Q259 | 2026-12-22 23:06 UTC (Drive time) | `drive:THE-OPERATIONAL-SPINE.md` | 48 |
| Q260 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-logic-01a2913b/Report.md` | 65 |
| Q261 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-logic-01a2913b/Report.md` | 56 |
| Q262 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md` | 13 |
| Q263 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 7 |
| Q264 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 35 |
| Q265 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 70 |
| Q266 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/otherness/gamma-necessity-01a2913b/Report.md` | 110 |
| Q267 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/finite-law/README.md` | 3 |
| Q268 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/memory-and-records/continuation-readout/recursive-storage/README.md` | 75 |
| Q269 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` | 17 |
| Q270 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/memory-and-records/endogenous-285a9/Bridges.md` | 38 |
| Q271 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md` | 18 |
| Q272 | overnight Dec 20 to 21 (date as filed) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` | 29 |
| Q273 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md` | 3 |
| Q274 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md` | 18 |
| Q275 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md` | 9 |
| Q276 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md` | 16 |
| Q277 | 2026-12-20 (folder date) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Decisions.md` | 190 |
| Q278 | 2026-12-20 (folder date) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-reconciliation-20261220/Blueprint.md` | 141 |
| Q279 | 2026-12-20 (folder date) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/authority/Authority.md` | 78 |
| Q280 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/Instantiation.md` | 51 |
| Q281 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/Instantiation.md` | 34 |
| Q282 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/README.md` | 29 |
| Q283 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/README.md` | 31 |
| Q284 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/README.md` | 29 |
| Q285 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/Distinguishing.md` | 3 |
| Q286 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/Distinguishing.md` | 36 |
| Q287 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/Distinguishing.md` | 36 |
| Q288 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md` | 26 |
| Q289 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md` | 6 |
| Q290 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md` | 14 |
| Q291 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` | 22 |
| Q292 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` | 22 |
| Q293 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md` | 10 |
| Q294 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md` | 7 |
| Q295 | date unknown (Otherness-Actuality study; a sibling file is dated 17 December 2026) | `3-studies/otherness/Otherness-Actuality/Distinguishing.md` | 36 |
| Q296 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md` | 20 |
| Q297 | date unknown (sealed archive by 2026-12-21 00:39 UTC) | `3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md` | 20 |
| Q298 | 2026-12-20 (folder date) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-reconciliation-20261220/Blueprint.md` | 153 |
| Q299 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F1/text.md` | 3 |
| Q300 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md` | 2 |
| Q301 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md` | 4 |
| Q302 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md` | 8 |
| Q303 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md` | 26 |
| Q304 | date unknown (Otherness-Actuality study) | `3-studies/otherness/Otherness-Actuality/Multiplicity/README.md` | 24 |
| Q305 | date unknown (Otherness-Actuality study) | `3-studies/otherness/Otherness-Actuality/Multiplicity/README.md` | 24 |
| Q306 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md` | 3 |
| Q307 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md` | 13 |
| Q308 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F7/text.md` | 5 |
| Q309 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md` | 3 |
| Q310 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md` | 20 |
| Q311 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 120 |
| Q312 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 124 |
| Q313 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 126 |
| Q314 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 127 |
| Q315 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/README.md` | 8 |
| Q316 | 2026-12-20 (folder date) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 362 |
| Q317 | 2026-12-20 (folder date) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 362 |
| Q318 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md` | 11 |
| Q319 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md` | 3 |
| Q320 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md` | 10 |
| Q321 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md` | 14 |
| Q322 | 2026-12-23 (Drive) | `drive:CROSSINGS-CONTINUITY-AND-ADMISSION.md` | 44 |
| Q323 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D3/text.md` | 17 |
| Q324 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md` | 3 |
| Q325 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F6/text.md` | 3 |
| Q326 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 121 |
| Q327 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 122 |
| Q328 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 118 |
| Q329 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 116 |
| Q330 | by 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 113 |
| Q331 | date unknown (in 3-studies) | `3-studies/whole-picture-and-reviews/consciousness/comparison/README.md` | 38 |
| Q332 | 2026-12-20 (folder obl-a1-a2-derivation) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation/Findings.md` | 9 |
| Q333 | 2026-12-20 (folder obl-a1-a2-derivation) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation/Findings.md` | 13 |
| Q334 | 2026-12-20 (folder obl-a1-a2-derivation) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation/Findings.md` | 21 |
| Q335 | date unknown (participation-trace study) | `1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/selector/README.md` | 11 |
| Q336 | date unknown (participation-trace study) | `1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/selector/README.md` | 17 |
| Q337 | date unknown (participation-trace study) | `1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/selector/README.md` | 32 |
| Q338 | date unknown (participation-trace study) | `1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/selector/README.md` | 5 |
| Q339 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 7 |
| Q340 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 34 |
| Q341 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 42 |
| Q342 | by 2026-12-21 00:39 UTC (sealed archive) | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md` | 42 |
| Q343 | date unknown (continuation-readout study) | `3-studies/memory-and-records/continuation-readout/refinements/README.md` | 32 |
| Q344 | 2026-12-23 (Drive) | `drive:CROSSINGS-CONTINUITY-AND-ADMISSION.md` | 6 |
| Q345 | date unknown (Otherness-Actuality study) | `3-studies/otherness/Otherness-Actuality/Zoom/Classification.md` | 5 |
| Q346 | date unknown (Otherness-Actuality study) | `3-studies/otherness/Otherness-Actuality/Zoom/Classification.md` | 23 |
| Q347 | date unknown (Otherness-Actuality study) | `3-studies/otherness/Otherness-Actuality/Zoom/Classification.md` | 3 |
| Q348 | date unknown (Otherness-Actuality study) | `3-studies/otherness/Otherness-Actuality/Population/README.md` | 7 |
| Q349 | 2026-12-20 (folder obl-a1-a2-derivation) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation/Findings.md` | 15 |
| Q350 | date unknown (minimum-recovery study) | `3-studies/memory-and-records/earlier/minimum-recovery/from-otherness/README.md` | 42 |
| Q351 | date unknown (minimum-recovery study) | `3-studies/memory-and-records/earlier/minimum-recovery/from-otherness/README.md` | 47 |
| Q352 | date unknown (minimum-recovery study) | `3-studies/memory-and-records/earlier/minimum-recovery/from-otherness/README.md` | 57 |
| Q353 | date unknown (minimum-recovery study) | `3-studies/memory-and-records/earlier/minimum-recovery/from-otherness/README.md` | 63 |
| Q354 | 2026-12-22 (recovery sprint 30j) | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/MASTER-v9-README.md` | 69 |
| Q355 | 2026-12-22 (recovery sprint 30j) | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/CHECKPOINT.md` | 16 |
| Q356 | 2026-12-22 (recovery sprint 30j) | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/COUNTS.json` | 7 |
| Q357 | 2026-12-22 (recovery sprint 30j) | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/NEXT-TARGETS.csv` | 184 |
| Q358 | date unknown (in 3-studies) | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/README.md` | 62 |
| Q359 | 2026-12-23 (Drive) | `drive:CROSSINGS-CONTINUITY-AND-ADMISSION.md` | 46 |
| Q360 | 2026-12-23 (Drive) | `drive:CROSSINGS-CONTINUITY-AND-ADMISSION.md` | 48 |
| Q361 | date unknown | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 115 |
| Q362 | date unknown | `3-studies/obl-language/language-reference-01a288cc/Reference.md` | 174 |
| Q363 | date unknown | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/checker.rs` | 558 |
| Q364 | date unknown | `3-studies/exchange-and-witnesses/gamma-query-01a2913b/Report.md` | 95 |
| Q365 | 2026-12-20 (blueprint) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Implementation.md` | 99 |
| Q366 | 2026-12-23 (Drive) | `drive:V11-RECOVERY-SCOPE-AND-VERSIONS.md` | 6 |
| Q367 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!07-sprint30c/drive-dossiers/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/00_INDEX_AND_MANIFEST/LOCAL_DISK_CROSSWALK.md` | 4 |
| Q368 | 2026-12-22 (recovery) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Blueprint-pre-midnight-supplement.md` | 3 |
| Q369 | 2026-12-19 (register split checked) | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md` | 18 |

### Findings used above

Each finding is in `missing-pass/<id without its number>.jsonl`. Files that start with `drive:` are on Billy's Drive and not yet in this repo. Verdicts are from the second check: c = confirmed, p = partly confirmed (the note says what to keep in mind).

| Id | Verdict | Date | File | Line |
|---|---|---|---|---|
| mp-after-001 | c | 2026-12-21 morning, displayed 10:15 to 10:42 AM (device cloc | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md` | 135 |
| mp-after-004 | c | 2026-12-21 morning, displayed 10:15 to 10:42 AM (device cloc | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md` | 29 |
| mp-after-006 | c | 2026-12-21 morning, displayed 10:15 to 10:42 AM (device cloc | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md` | 129 |
| mp-after-010 | c | 2026-12-22 (survey v3, 12:40 UTC); note itself 2026-12-21, t | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/07_cone_as_given_files.md` | 3 |
| mp-after-016 | c | date unknown (turn 32 of a session whose first turns are 202 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` | 73 |
| mp-editions-001 | c | 2026-12-20 (package delivered about 20:43 UTC) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/authority/Authority.md` | 55 |
| mp-editions-002 | p | 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/outside/FINDINGS.md` | 3 |
| mp-editions-012 | c | 2026-12-20 21:57 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/Report.md` | 97 |
| mp-editions-018 | c | 2026-12-20 18:44 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md` | 63 |
| mp-editions-019 | c | 2026-12-20 18:44 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md` | 78 |
| mp-implfork-001 | c | 2026-12-20 (Blueprint.md edition date; delivered 22:39 UTC) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 221 |
| mp-implfork-005 | c | 2026-12-20 23:17:59 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` | 1686 (message 1331) |
| mp-implfork-007 | c | 2026-12-20 (Blueprint.md edition date; delivered 22:39 UTC) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 36 |
| mp-implfork-009 | c | 2026-12-20 22:57:04 UTC (same in complete edition 23:12) | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` | 241 (message 963) |
| mp-implfork-011 | c | 2026-12-20 (Blueprint.md edition date; delivered 22:39 UTC) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Implementation.md` | 9 |
| mp-implfork-012 | c | 2026-12-20 (Blueprint.md edition date; delivered 22:39 UTC) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 741 |
| mp-implfork-014 | c | 2026-12-20 (Blueprint.md edition date; delivered 22:39 UTC) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 193 |
| mp-implfork-016 | c | 2026-12-20 23:38:03 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1624 (message 7151) |
| mp-lastturns-003 | p | 2026-12-21 00:40:38 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3912 |
| mp-lastturns-004 | c | 2026-12-20 23:41:53 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1798 |
| mp-lastturns-005 | c | 2026-12-20 23:42:52 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1886 |
| mp-lastturns-006 | c | 2026-12-20 23:55:59 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1910 |
| mp-lastturns-007 | c | 2026-12-20 23:55:59 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2060 |
| mp-lastturns-016 | c | 2026-12-21 00:40:38 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3954 |
| mp-lastturns-017 | c | 2026-12-21 00:40:38 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3776 |
| mp-mainearly-005 | c | 2026-12-20 21:57:26 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1137 |
| mp-mainearly-011 | c | 2026-12-20 23:42:52 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1878 |
| mp-mainearly-015 | c | 2026-12-20 21:57:26 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1173 |
| mp-mainearly-016 | c | 2026-12-20 23:09:26 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main-progress.md` | 615 |
| mp-parallel-004 | c | 2026-12-21 00:33:46 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md` | 997 |
| mp-peer-002 | c | 2026-12-22 (describes Dec 21) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` | 3 |
| mp-peer-004 | p | 2026-12-13 17:26 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.5254 |
| mp-peer-005 | p | by 2026-12-19 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md` | 29 |
| mp-peer-006 | p | 2026-12-09 | `6-older/20261222-repo-obelisk-v4/README.md` | 9 |
| mp-peer-015 | c | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md` | 27 |
| mp-peer-016 | p | by 2026-12-19 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md` | 15 |
| mp-peer-018 | c | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3159 |
| mp-peer-023 | c | 2026-12-20 02:21 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` | 6.1.5632 |
| mp-register-003 | p | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md` | 2 |
| mp-register-004 | p | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md` | 3 |
| mp-register-006 | c | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md` | 3 |
| mp-register-007 | c | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/_layers/01-foundation.preamble.md` | 3 |
| mp-register-008 | c | by 2026-12-18; reaffirmed 2026-12-20 23:15 UTC (main.md 6551 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md` | 3 |
| mp-register-009 | c | 2026-12-20 23:17:59 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` | 1543 |
| mp-register-011 | c | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md` | 14 |
| mp-register-012 | p | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md` | 12 |
| mp-register-013 | c | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md` | 15 |
| mp-register-014 | c | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md` | 2 |
| mp-register-015 | p | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md` | 8 |
| mp-register-021 | c | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md` | 33 |
| ov-atlas-001 | c | Dec 21, UI 10:49 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md` | 280 |
| ov-atlas-016 | c | Dec 21, UI 10:49 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Atlas-arc.md` | 49 |
| ov-atlas-018 | c | Dec 21, UI 8:11 AM | `5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip!12-sprint30h/Atlas-gradebook-chronology.md` | 130 |
| ov-beal-001 | c | 2026-12-21 local (report gives no date), UI 10:47 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 677 |
| ov-beal-002 | p | 2026-12-21 local (report gives no date), inside the UI 7:43  | `5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip!12-sprint30h/Beal-native-rate-fill-ins.md` | 7 |
| ov-beal-003 | p | 2026-12-21 local (report gives no date), UI 7:43 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/Beal-late-F18-chronology.md` | 118 |
| ov-beal-006 | p | 2026-12-21 local (report gives no date), early morning, cloc | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 28 |
| ov-beal-011 | c | 2026-12-21 local (report gives no date), after the UI 9:55 A | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md` | 61 |
| ov-beal-012 | c | 2026-12-21 local (report gives no date), UI about 9:58 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Beal-morning-supplement.md` | 438 |
| ov-beal-013 | c | 2026-12-21 local (report gives no date), UI 10:17 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Beal-morning-supplement.md` | 665 |
| ov-beal-014 | p | 2026-12-21 local (report gives no date), UI 9:05 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!08-sprint30d/Beal-0853-to-0935-visible-provenance.md` | 83 |
| ov-beal-015 | c | 2026-12-21 local (report gives no date), UI 8:27 to 8:36 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 467 |
| ov-beal-016 | c | 2026-12-21 local (report gives no date), UI about 8:10 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 409 |
| ov-beal-019 | c | 2026-12-21 local (report gives no date), after UI 10:47 AM | `drive:Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-69f094dba06472b7-BEAL-NATIVE-PRECISION-NOTE.md` | 20 |
| ov-beal-020 | c | 2026-12-21 local (report gives no date), UI 7:43 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/Beal-late-F18-chronology.md` | 242 |
| ov-chain-001 | c | 2026-12-21, UI about 10:47-10:49 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` | 3 |
| ov-chain-004 | c | 2026-12-21, UI after the 1:07 AM footer | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!07-sprint30c/Native-rate-S09-appendix.md` | 211 |
| ov-chain-005 | c | 2026-12-21, UI about 1:07 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!07-sprint30c/Native-rate-S09-appendix.md` | 205 |
| ov-chain-007 | p | 2026-12-21, UI after 10:24 AM | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md` | 183 |
| ov-chain-008 | c | 2026-12-21, UI between 10:15 and 10:42 AM | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md` | 26 |
| ov-chain-009 | c | 2026-12-21, UI 1:00 AM answer | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md` | 355 |
| ov-chain-010 | c | 2026-12-21, UI 12:53 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md` | 217 |
| ov-chain-011 | c | 2026-12-21, UI about 1:00 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md` | 413 |
| ov-chain-012 | c | 2026-12-21, UI about 1:00 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md` | 457 |
| ov-chain-013 | c | 2026-12-21, UI 6:48 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md` | 536 |
| ov-chain-015 | c | 2026-12-21, UI about 10:02 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` | 61 |
| ov-chain-017 | c | 2026-12-21, UI 8:17 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` | 43 |
| ov-chain-019 | c | 2026-12-21, UI about 10:42 AM | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Blueprint-S07-native-rate-reconstruction.md` | 29 |
| ov-chain-020 | c | 2026-12-21, UI 10:42 AM | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md` | 177 |
| ov-fork-001 | c | Dec 21, 00:40:38 UTC for 8233; later work shown by UI times  | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Fork-Blueprint-arc.md` | 189 |
| ov-fork-003 | p | Dec 21 overnight, UI 1:18 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md` | 355 |
| ov-fork-005 | c | Dec 21 overnight, UI 12:35 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md` | 251 |
| ov-fork-008 | c | Dec 21 overnight, UI 1:18 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md` | 212 |
| ov-fork-009 | c | Dec 21 overnight, UI 1:18 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md` | 212 |
| ov-fork-011 | c | Dec 21 overnight, UI 12:19 AM and 12:35 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md` | 426 |
| ov-fork-014 | c | Dec 21 overnight, UI 3:46 AM region (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Native-rate-Fork-geometry-and-pivot.md` | 291 |
| ov-fork-016 | p | Dec 21 overnight, UI 7:29 AM footer (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md` | 340 |
| ov-fork-018 | c | Dec 21 overnight, UI 6:48 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md` | 143 |
| ov-fork-020 | c | Dec 21 overnight, UI 5:47 AM footer (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0527-to-0547-reconstruction.md` | 901 |
| ov-fork-021 | c | Dec 21 overnight, UI 8:17 AM footer (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md` | 364 |
| ov-fork-024 | c | Dec 21 overnight, UI 1:25 AM (phone display) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md` | 894 |
| ov-new-001 | c | 2026-12-22 (v11; added to Drive about 22:53 UTC) | `drive:Codex-Obelisk-v11-portable-master-verification-kit.zip!START-HERE-v11.md` | 4 |
| ov-new-002 | c | Dec 21, UI 9:57 AM (screen transcription) | `drive:Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-6c8bc385c49fe0c2-RECOVERED-PASSAGES.md` | 11 |
| ov-new-005 | c | overnight Dec 20-21 (file gives no UTC) | `drive:Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-6c8bc385c49fe0c2-RECOVERED-PASSAGES.md` | 260 |
| ov-new-008 | c | Dec 21, UI 9:05 AM | `drive:Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-6c8bc385c49fe0c2-RECOVERED-PASSAGES.md` | 84 |
| ov-new-014 | c | overnight Dec 20-21 (file gives no UTC) | `drive:Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-10063bd1741a8444-CROSSWITNESSES.md` | 45 |

### Belief tests used above

Each item is in `prior-tests/<id without its number>.jsonl`, with its exact quote. The reports are the `.md` files of the same name. A script checked every quote word for word. These items had no second agent check.

| Id | Date | File | Line |
|---|---|---|---|
| gap-billy-004 | Dec 21, about 3:46 AM UI | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Native-rate-Fork-geometry-and-pivot.md` | 138 |
| gap-billy-016 | 2026-12-20 18:48:05 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/1` | 2426 (key 1.1.7608) |
| gap-billy-028 | 2026-12-20 12:35:05 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` | 44624 (key 13.1.22317) |
| gap-billy-029 | 2026-12-20 12:48:39 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29159-7e90-7fe1-bfaf-90b50e4da8d7.js` | 1 (key 01a29159 42.8218) |
| gap-billy-030 | 2026-12-20 07:04:29 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29159-7e90-7fe1-bfaf-90b50e4da8d7.js` | 1 (key 01a29159 11.2751) |
| gap-billy-031 | 2026-12-20 04:05:41 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` | 3531 (key 12.1.11) |
| gap-geometry-008 | 2026-12-22 | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/03_third_pass_whole_picture.md` | 95 |
| gap-geometry-019 | 2026-12-21 UI 6:48 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md` | 112 |
| gap-geometry-020 | 2026-12-21 UI 6:48 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md` | 104 |
| gap-geometry-028 | 2026-12-21 UI 4:57 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/OCR-S09-all-registered.md` | 6259 |
| gap-geometry-034 | 2026-12-20T01:07:31Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/15` | 765 |
| gap-geometry-046 | 2026-10-22 | `6-older/20261222-repo-obelisk-v3/canon/rulings.jsonl` | 1 |
| gap-portfolio-002 | 2026-12-21T00:33:46Z | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md` | 1322 |
| gap-portfolio-005 | 2026-12-21T00:33:46Z | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md` | 96 |
| gap-portfolio-011 | 2026-12-21 00:39 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Archive.md` | 11 |
| gap-portfolio-027 | 2026-12-23 (recovery addendum) | `drive:EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md` | 70 |
| gap-providers-001 | 2026-12-19 (dictionary of Dec 19 11:09 UTC per FINDINGS) | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` | 44 |
| gap-providers-002 | date unknown | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` | 1053 |
| gap-providers-003 | 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/outside/FINDINGS.md` | 3 |
| gap-providers-007 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 39 |
| gap-providers-011 | about 2026-12-08 to 12-10 (Codex dating); file in package | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/lang.pdf` | p.1 |
| gap-providers-016 | 2026-12-18 to 12-21 (packaged 12-21) | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` | 62 |
| gap-providers-017 | 2026-12-21, UI 10:15-10:42 AM | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md` | 28 |
| gap-providers-018 | by 2026-12-19 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md` | 19 |
| gap-results-001 | 2026-12-20 | `4-outside-problems/20261222-repo-obelisk-research-20261220/README.md` | 21 |
| gap-results-002 | 2026-12-20 | `4-outside-problems/20261222-repo-obelisk-research-20261220/README.md` | 21 |
| gap-results-003 | 2026-12-20 | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md` | 337 |
| gap-results-006 | 2026-12-21 (UI about 9:50 AM) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Atlas-arc.md` | 49 |
| gap-results-011 | date unknown | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint83/REPORT83.md` | 3 |
| gap-results-012 | 2026-12-18 | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26807-ce67-7143-9df8-4f5d800c5507.js` | 54.1.15796 |
| gap-results-016 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md` | 364 |
| gap-results-019 | 2026-12-22 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` | 43 |
| gap-results-024 | 2026-12-22 | `drive:THE-OPERATIONAL-SPINE.md` | 80 |
| gap-results-025 | 2026-12-22 | `drive:THE-OPERATIONAL-SPINE.md` | 80 |
| gap-results-026 | date unknown | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 712 |
| gap-results-027 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!04-pixel-evidence/final-receipt/START-HERE.md` | 30 |
| gap-results-028 | 2026-12-21 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md` | 41 |
| gap-results-029 | 2026-12-21 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md` | 397 |
| gap-results-030 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 32 |
| gap-results-035 | 2026-12-20 | `4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/Audit.md` | 1232 |
| gap-results-040 | 2026-12-20 | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-ios-20261220/tmp/Proofs.txt` | 2881 |
| gap-results-042 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md` | 409 |
| gap-results-045 | date unknown | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/Beal-late-F18-chronology.md` | 238 |
| gap-results-048 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Atlas-arc.md` | 49 |
| pt-algorithm-010 | 2026-12-20 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1645-1649 |
| pt-latest-001 | Dec 21, 1:35 PM UI (16:35 UTC) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S05.md` | 24 |
| pt-latest-002 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!INDEX.md` | 12 |
| pt-latest-003 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!reviewed/VIDEO-EDGES.md` | 14 |
| pt-latest-004 | 2026-12-22 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/MASTER-v0-README.md` | 3 |
| pt-latest-005 | Sunday 8:55 PM UI | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Fork-Blueprint-arc.md` | 197 |
| pt-latest-006 | 2026-12-20 23:55:59 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1908 |
| pt-latest-007 | Sunday 9:33 PM UI | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S14.md` | 713 |
| pt-latest-008 | 2026-12-21 00:33:46 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md` | 86 |
| pt-latest-009 | 2026-12-21 00:33:46 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md` | 1344 |
| pt-latest-012 | Dec 21, 11:28 AM UI | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S02.md` | 36 |
| pt-open-019 | 2026-12-21 00:40:38 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3976 |
| pt-open-020 | 2026-12-21 00:40:38 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3954 |
| pt-open-024 | 2026-12-20 23:42:52 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1848 |
| pt-open-027 | 2026-12-20 23:41:53 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1798 |
| pt-open-028 | 2026-12-20 20:50:48 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 980 |
| pt-open-035 | 2026-12-20 05:32:03 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 3531 |
| pt-open-038 | early (source path dated 2026-10-12) | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/studies.csv` | 10574 |
| pt-start-002 | survey 2026-12-22; note 2026-12-21 | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/07_cone_as_given_files.md` | 3 |
| pt-supplied-020 | 2026-12-21, UI 12:35 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md` | 266 |
| pt-supplied-021 | 2026-12-21, UI 12:35 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md` | 317 |
| pt-supplied-022 | 2026-12-21, UI about 1:00 AM | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md` | 396 |
| r3-architecture-005 | 2026-12-20, after 23:48 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2165 |
| r3-architecture-008 | 2026-12-20 (file undated) | `1-obl-language/20261222-repo-obelisk-obl-foundations/house-29203/network/sovereign/Runtime.md` | 11 |
| r3-architecture-016 | 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 304 |
| r3-architecture-017 | 2026-12-20 | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md` | 1038 |
| r3-architecture-023 | 2026-12-19T23:46:21Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/sources.json` | JSON text field, message R49 |
| r3-architecture-024 | 2026-12-20T00:48:02Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/sources.json` | JSON text field, message R86 |
| r3-architecture-025 | 2026-12-20T18:48:05Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/conversation/09.md` | 9 |
| r3-architecture-026 | 2026-12-20 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/house-29203/Grand-Plan.md` | 3 |
| r3-architecture-033 | 2026-12-21T00:15:11Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/conversation/17.md` | 425 |
| r3-asks-001 | 2026-12-20T01:09Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/10` | 779 |
| r3-asks-002 | 2026-12-20T23:55:59Z | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 1922 |
| r3-asks-003 | v6 main, date not in file | `2-core-and-proofs/20261222-repo-obelisk-v6/OPEN.md` | 3 |
| r3-asks-005 | 2026-12-20T23:55:59Z | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3127 |
| r3-asks-006 | 2026-12-20T23:55:59Z | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3159 |
| r3-asks-007 | 2026-12-20T12:52:29Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/9` | 34355 |
| r3-asks-008 | 2026-12-18T08:10:13Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/9` | 14389 |
| r3-asks-013 | 2026-12-20T23:55:59Z | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3163 |
| r3-asks-018 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S09.md` | 4397 |
| r3-asks-020 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0527-to-0547-reconstruction.md` | 19 |
| r3-asks-025 | 2026-12-12 | `3-studies/gravity-and-charge/Obelisk-Gravity-Orthogonality.zip!output/pdf/Obelisk-Gravity-Orthogonality.pdf` | p.1 |
| r3-asks-030 | 2026-12-20 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/8` | 8.3.5126 |
| r3-asks-032 | date not in file | `3-studies/exchange-and-witnesses/wave-function-01a288f9/synthesis-final/output/pdf/Obelisk-Foundations.pdf` | p.1 |
| r3-asks-035 | 2026-12-20T05:43:13Z | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/15` | 1974 |
| r3-asks-036 | 2026-12-21 | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!14-sprint30j/Atlas-native-rate-crosswitnesses.md` | 158 |
| r3-asks-037 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md` | 278 |
| r3-asks-038 | 2026-12-21 UI 10:49 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md` | 276 |
| r3-cost-001 | 2026-12-22 23:06 UTC (Drive) | `drive:THE-OPERATIONAL-SPINE.md` | line 58 |
| r3-cost-003 | 2026-12-22 23:06 UTC (Drive) | `drive:THE-OPERATIONAL-SPINE.md` | line 56 |
| r3-cost-012 | 2026-12-20 13:11:18 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29199-f285-7a13-8fa2-fbbe89cf00d2.js` | key 9305 |
| r3-cost-013 | 2026-12-20 13:02:38 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29199-f285-7a13-8fa2-fbbe89cf00d2.js` | key 9166 |
| r3-cost-020 | 2026-12-20 (Dec 20 GrandFinal folder) | `3-studies/observatory-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md` | model section |
| r3-cost-023 | 2026-12-18 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/provenance_sources/upstream_transcripts/feasibility_transcript.md` | line 7519 |
| r3-cost-024 | 2026-12-18 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/provenance_sources/upstream_transcripts/feasibility_transcript.md` | line 7506 |
| r3-cost-026 | 2026-12-18 (study; exact date unknown) | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-top-four/REPORT.md` | line 3 |
| r3-cost-027 | 2026-12-18 | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` | line 1042 |
| r3-cost-028 | 2026-12-18 | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint83/REPORT83.md` | line 21 |
| r3-cost-040 | Dec 18-20 (undated) | `3-studies/computation/force-complexity-01a288cc/README.md` | section 'The standard complexity definitions' |
| r3-cost-050 | 2026-12-12 21:48:22 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a267ee-2449-7160-a1e8-b336bef780db.js` | key 6450 |
| r3-cost-051 | 2026-12-12 21:25:47 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a267b6-5db1-7e20-b07c-ece0ee34678b.js` | key 8343 |
| r3-cost-052 | 2026-12-12 21:18:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a267b6-5db1-7e20-b07c-ece0ee34678b.js` | key 8142 |
| r3-cost-053 | 2026-12-12 14:42:39 UTC | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26848.md` | after message 4231 |
| r3-cost-054 | 2026-12-12 14:42:39 UTC | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26848.md` | message 4231 |
| r3-cost-055 | 2026-12-17/20 (undated) | `3-studies/memory-and-records/minimum-recovery/critical-cover/README.md` | line 3 |
| r3-four-001 | 2026-11-12 22:12:05 UTC | `6-older/20261222-repo-obelisk-theory/research/handoffs/gemini-polarity-20261112/TRANSCRIPT.md` | L629 |
| r3-four-003 | 2026-12-09 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-theory-chat-2026-12-09/03-number-free-reduction-and-break-tests.md` | L56 |
| r3-four-009 | 2026-12-20 12:01:31 UTC | `drive:Codex-Obelisk-premidnight-proof-antecedents-20261222.zip!evidence/messages/M13-93d0d4f673ea.md` | L166 |
| r3-four-011 | 2026-12-20 22:57:04 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/implementation.md` | L662 |
| r3-four-013 | 2026-12-20 23:13:42 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | L1568 |
| r3-four-017 | 2026-12-20 23:38 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-unified/Read.md` | L60 |
| r3-four-019 | 2026-12-20 (four-distinctions PDF, linked 23:15 UTC) | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-four-distinctions/foundation.py` | L394 |
| r3-four-020 | date not given (study in the research archive copy) | `3-studies/whole-picture-and-reviews/concordance-29199/Read.md` | L22 |
| r3-four-022 | 2026-12-21, about 12:19 AM UI (03:19 UTC) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Fork-Blueprint-arc.md` | L13 |
| r3-four-023 | 2026-12-21, UI 10:15-10:42 AM (13:15-13:42 UTC) | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md` | L15 |
| r3-four-024 | 2026-12-21, UI 10:15-10:42 AM (13:15-13:42 UTC) | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md` | L26 |
| r3-four-025 | 2026-12-22 23:06 UTC | `drive:Codex-Obelisk-cross-lane-operational-spine-20261222.zip!THE-OPERATIONAL-SPINE.md` | L64 |
| r3-physics-002 | 2026-12-20 12:22:47 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 5755 (key 5.1.14515) |
| r3-physics-003 | 2026-12-20 13:01:45 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6010 (key 5.1.16045) |
| r3-physics-004 | 2026-12-20 13:01:45 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6012 (key 5.1.16045) |
| r3-physics-005 | 2026-12-20 13:01:45 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6014 (key 5.1.16045) |
| r3-physics-010 | by 2026-12-22 (repo copy) | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` | 455 |
| r3-physics-015 | 2026-12-20 04:08:17 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` | 4215 (key 12.1.26) |
| r3-physics-016 | 2026-12-20 04:08:17 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` | 4218 (key 12.1.26) |
| r3-physics-019 | 2026-12-20 04:31:06 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` | 4628 (key 12.1.656) |
| r3-physics-027 | 2026-12-20 13:01:45 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 5777 (key 5.1.16045) |
| r3-physics-028 | 2026-12-20 13:01:45 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 5960 (key 5.1.16045) |
| r3-physics-029 | 2026-12-20 13:01:45 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 5956 (key 5.1.16045) |
| r3-physics-030 | 2026-12-20 or 21 (edition, no time) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/foundation-other-editions/obl-complete-edition/Blueprint.md` | 981 |
| r3-physics-035 | 2026-12-20 12:39:34 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 5766 (key 5.1.15199) |
| r3-physics-036 | 2026-12-20 or 21 (edition, no time) | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/foundation-other-editions/obl-complete-edition/Blueprint.md` | 982 |
| r3-physics-038 | by 2026-12-22 (repo copy) | `2-core-and-proofs/20261222-repo-obelisk-v6/blueprint/src/dynamics.tex` | 184 |
| r3-physics-039 | unknown | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/register.csv` | 6365 |
| r3-physics-040 | by 2026-12-22 (repo copy) | `2-core-and-proofs/20261222-repo-obelisk-v6/OPEN.md` | 1722 |

## What has not been read, and what is missing

- **Reading packs:** all 488 were read. By their readers' own account, 413 were read in full. `NOT-READ.md` gives what the other 75 skipped or only skimmed. `COVERAGE.csv` lists every pack. `PACK-CONTENTS.csv` says which file is in which pack. 
- **Text found only in PDFs, web pages, tables and data files** is in packs `J-extra` (current) and `K-older-extra` (older).
- **Overnight full read, Dec 23:** six readers read every overnight report and the newest Drive files in full: 588 claims, every quote exact (`claims/O-*.jsonl`, `reports/O-*.md`).
- **Missing pass, Dec 22:** 15 finder agents read the newest material again, and 5 checkers tried to refute each finding: 305 findings, 213 confirmed, 87 partly confirmed, 5 refuted. Every quote passed the script check. Their reports are in `missing-pass/`.
- **Drive files newer than the copy:** read in a scratch folder outside the repo. The prehistory synthesis, its notes and the two source addenda notes were read in full. Its 21 archived message bodies are copies of session messages; at least 17 of the 21 have a matching line in the collection (one-line probes, not matched in full), and two are cited here (Q106, Q108) (corrected Dec 28, audit L5-17). Every source file in the two addenda is already in this repo, byte for byte. The operational spine and its edge table and notes were read in full; its Lean evidence files are copies of files already in the collection. The v11 master itself (11.3 GB, 15 parts, complete on the Drive by about 02:50 UTC on Dec 23) was not read (corrected Dec 28, audit L5-03). The 55 new source files in the breakthrough-passages zip, the reading map and the v11 kit's notes were read in full. The 4.5 MB receipts table was read on Dec 26: every v10 member is here (`recovery-check/README.md`) (corrected Dec 28, audit L5-04). Most build scripts in the other two zips were not read.
- **Hidden session messages:** 699 different requests and answers are marked `[withheld]` in the short session copies (`Grand150/src`). 433 have their text in the saved session files (packs `L-withheld`). This includes the Dec 13 session that built Core. The other 266 have their text in the longer copies (`GrandRead/history`). All of that text is now in the packs.
- **Session text found later:** 105 requests and answers that are only in the longer session copies (`GrandRead/history`) were packed and read (pack `M-gap-000`). So were 14,363 progress notes that the AI wrote while it worked and that hold text found nowhere else (packs `N-notes`). Another session found the first of these two gaps.
- **Left out of the packs:** exact repeats, progress notes with no new text, raw number files (`DATA-FILES-NOT-READ.csv`), generated or outside data (`EXTRA-TEXT-NOT-READ.csv`), `.obl` programs and tables, program code, logs, and images other than the notebook page.
- **Quote check:** 25,455 quotes in the reader claims were checked against their files. All but one match. That one, `F-outside-012-028`, is not used. 12 quotes from one saved log match only after the line numbers that a file-reading tool printed between the words are taken out (`tools/README.md`).
- **The recovery's open list, Dec 23:** the Codex recovery's crosswalk (19:52 UTC) lists 6,234 source files as not yet matched. All 6,234 are in this repo, byte for byte; for four GrandRead documents only the later version is here, not the version the source map audited (corrected Dec 28, audit L5-13). Its 21:15 UTC crosswalk lists 5,268; all are here too. Of 245 files it knows only by name, 41 are here, and 55 more are session transcripts whose messages are here in another form (`Pass62/sessions`). Of the other 149, 66 are sessions: 25 have a copy in the Observatory `Grand150` (short copies, some messages withheld; session 67 entirely), 4 have an excerpt found, 37 only index rows. The other 83 files were not checked. None of this shows the text is absent. The overnight screen recordings, and the post-v10 frame work, are on the Drive in the v11 master, which this session cannot open (the connector stops at 10 MB); the v10 full-rate frames are in this repo (version 59). The recovery's 121 are "boundaries in recorded material, not a count of all original native turns or all missing files." (Q226) (`recovery-check/README.md`).
- **The three walkthroughs, Dec 23:** framework, algorithm and `.obl`, each on its own branch. Their quotes were checked by script for existence only (232 not in the cited file, 73 not checked, context not checked); about 40 quote agent-written text, mostly marked as such (`walkthrough-quote-check/README.md`).
- **Belief tests and area searches, Dec 23:** 11 agents, reports and evidence in `prior-tests/` (brief: `PRIOR-TEST-BRIEF.md`). 375 evidence quotes: 368 exact, 6 exact once markdown marks are dropped, 1 a copy of Q54.
- **Third round, Dec 23:** 7 agents searched what version 15 still missed, and built the register and word tables (`prior-tests/r3-*`). 320 evidence quotes, all exact after one file path was corrected. One maths check run here, of my own writing (`tools/math_check.py`).
- **Four Codex Cloud tasks**, listed under "Today" at 16:35 UTC on Dec 21: Implement Polynomial Joint Decoder; Review December P vs NP results; Assess Grid-Fold Publication Readout; Review Verified Prime Obstruction. Their content is not in the collection (`pt-latest-001` to `pt-latest-004`).
- **Billy's Dec 21 note** that the cone is derived is known only through a Dec 22 survey (`pt-start-002`).
- **The v11 master** (11,284,035,411 bytes, 15 parts) was complete on the Drive by about 02:50 UTC on Dec 23. Its receipt says: "This confirms delivery of the recovery master, not completeness of the original native Codex transcripts." (Q153). It is too large for this container and was not read. The third, fourth and fifth syntheses and their packs were read in full; all 33, 55 and 163 of their source files are already in the collection. Ten more syntheses (18:19 to 21:15 UTC) were read in full. All 3,146 source files of nine of them are already in the collection; the 20:24 UTC pack (12 MB) could not be downloaded through the Drive connector, but its source folders are in the collection. The Mac mini is out of reach until Jan 3 (Q185).
- **Cut off:** two outside papers, `2609.37699.pdf` and `2612.02613.pdf`, cannot be opened.
- **Not in this repo:** the Drive files listed in `DRIVE-FILES-NEWER-THAN-COPY.tsv` (read here from a scratch copy), `SIDE_STUDY_PROTOCOL.md`, v8 (only its README is here, in the Dec 20 research snapshot), most of the v7 source, the October raw record of about 8 GB, and most of the ArkenOS folder (78 of its files, from `obelisk-v7-ship` and `obelisk-v6`, are in the research snapshot's `sources/local/ArkenOS/`). A copy of its register, D1 to D7 and F1 to F22, is in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`. (corrected Dec 28, audit L5-08, L5-09)
