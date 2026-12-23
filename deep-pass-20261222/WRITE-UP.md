# What the Obelisk algorithm is

Agent-written. Version 13, 2026-12-23. Billy asked that everything rest on the latest material. So this version starts from the newest work and goes back in time:

0. **The newest syntheses**, Dec 22, 23:06 UTC, and Dec 23, 00:50 UTC, on Billy's Drive and not yet in this repo. They are readings of the overnight work and of what led to it, not new work.
1. **The overnight sessions**, Dec 20 evening to Dec 21 late morning, phone time. They ran on the Mac mini after the last saved export. Their logs were never saved. The Codex recovery rebuilt them from screen recordings. Most of those rebuilt reports are in this collection. Newer files were added to Billy's Google Drive on Dec 22 from about 22:53 UTC on, and are not in this repo yet (`DRIVE-FILES-NEWER-THAN-COPY.tsv`).
2. **The last saved session**, Dec 20, 18:04 UTC, to Dec 21, 00:40 UTC.
3. **Billy's register** of foundations, D1 to D7 and F1 to F22, in place by Dec 18.
4. **Everything earlier.**

**How to check a statement.** Q numbers are quotes in `claims/WRITE-UP.jsonl`. Ids like `ov-beal-002` or `mp-lastturns-004` are findings in `missing-pass/`, each with its exact quote, file, line and date. A script checked every quote word for word against its file. A second agent then checked each finding against its source in context. Its verdicts are in `missing-pass/check-*.jsonl` and `missing-pass/ovcheck-*.jsonl`. The words read from the notebook photo are the one exception to the script check. "Proved" or "Lean checked" means the source says so. No proof and no program was run again.

**Times.** UTC where the file gives it. "UI" means the clock shown on the phone screen in a recording. Its time zone is not established. One check: the request saved at 23:59 UTC on Dec 20 (Q78) shows on screen at "Sunday 8:55 PM" (Q97). If that holds, the phone ran about three hours behind UTC, and screen items before about 9:40 PM UI overlap the last saved session.

## In short

The Obelisk algorithm is **one test, run in a loop**. In this collection the loop is a way of working, a person with an AI session. Core runs the test when it is called (Q69), and nothing read here runs the steps by itself. The newest synthesis sorts everything into six layers. The first two are Force and the test. The last one, what makes a next step actually happen, "is not implied by any of the first five." (Q98 to Q101)

 The overnight work states it as its governing test: "We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional distinction that would force the answer." (`ov-beal-002`, UI 7:43 AM, Dec 21)

No overnight file writes the algorithm out as numbered steps. This governing test, Force and the D7 grammar are the closest (reports `O-beal-b`, `O-blueprint`, `O-newest`). The newest numbered statements are older: four moves on Dec 20 (Q66) and six steps on Dec 18 (Q35).

- **The test is the whole-record case of Force.** "In ordinary English, a record preserves a question exactly when every attainable record value forces an answer to that question." (`mp-implfork-005`). Force Logic is the central layer: "Force Logic is the connection between constructing a distinction and establishing what that distinction entails." (`mp-register-009`)
- **Force gives four answers.** In the newest naming (UI 10:15 to 10:42 AM, Dec 21): Is (every compatible case satisfies the question), Isn't (none does), Both (both kinds exist), Neither (no case fits the given conditions) (`ov-chain-008`). A fifth status, Unknown, means the computation ran out. It is not an answer (`ov-beal-006`).
- **Where it starts.** Billy's register: "Obelisk is a language for constructing queries, determining which distinctions matter, and computing what must survive an interaction. Everything begins with otherness. The fundamental mathematical operation is comparison. The fundamental computational problem is preservation." (`mp-register-007`). Its item D7 is the whole starting language: `input`, `other` (XOR), `change` (AND), and outside them the test, `recover(record, query)` (Q88, Q89). The overnight work still names this grammar as the foundation (`ov-beal-003`).
- **What acts.** Billy, Dec 20 at 23:41 UTC: "When was this ever not a single launch of an expression i.e. an LLM session i.e. an agent i.e. human LLM both whatever it’s all treated as a sovereign unit unto itself" (`mp-lastturns-004`). The answer: "The expression is already the agent. The launch is already the instantiation. Sovereignty belongs to the expression itself." (`mp-lastturns-005`)
- **The words.** The program's dictionary has 32 words (Q82). Overnight, the Fork checked them again: "There is no need to introduce a 33rd word for permission." (`ov-fork-008`). The 31 comes from Billy's own order in a Gemini session: "Get 'model' the fuck out of here. Stop all that. An expression is an ai session, that's it. Interchangeable with 'agent'" (`mp-after-016`). The Codex blueprint carried out the rule and kept the count: "There is no session-creating `model(...)` wrapper. Never rewrite the history to a fictitious deployed 31-token compiler." (`mp-implfork-001`). So the built count is 32. Whether `model` should go entirely is Billy's call.
- **What it still cannot do.** It does not make anything happen by itself. The overnight work names the gap: "The principal outstanding challenge is closing the remaining gap between an available interaction and self-directed enactment, while accounting for how the admissible interaction space itself evolves." (`ov-chain-005`, UI about 1:07 AM). Or: "how the result of one expression becomes a participant in another expression, without somebody external deciding that it should." (`ov-fork-014`, UI about 3:46 AM)

## The newest synthesis: the operational spine (Dec 22, 23:06 UTC)

It is on Billy's Drive since Dec 22 at 23:06 UTC and not yet in this repo. The recovery effort wrote it as a reading of the overnight work: "This is a source-grounded synthesis, not another verbatim native transcript." (Q104). It adds no new results. It sorts what the five threads did.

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
- **Dec 20, 09:29 UTC, session 9.** An AI passage ends: "That is the next irreducible boundary between what exists as a distinction, what can act as a distinction, and what must actually happen." (Q108). Billy selected it and added: "CONTINUE TO PURSUE THIS HIGH LEVERAGE FRONTIER BREAKTHROUGHS AGGRESSIVELY" (Q109). He sent the same note to about 13 sessions between 09:23 and 09:35 UTC. The synthesis calls this Billy's own message. The boundary words are the AI's; Billy picked them out and pushed them.

What it says remains: "The program must show whether the primitive architecture imposes the operative family of questions, the selection and persistence criteria, weights, and composition-preserving realization." (Q112). A source note added with it makes the same point about the study behind the compression defect: "**Weights are part of the premise.**" (Q113). That study is in this repo, for example `3-studies/otherness/common-29199/Result.md`.

## The latest: the overnight sessions (Dec 20 evening to Dec 21 morning)

**What they are.** After the last saved export, work went on in four Codex views on the Mac mini: Blueprint (the same thread as the last saved session), Fork, Beal and Atlas, with Portfolio material folded in. The recovery's chain index "preserves the midnight foundations, the accumulation from about 6 AM, and the last visible answers near 10:47–10:49 AM." (`ov-chain-001`, `ov-fork-001`, `ov-beal-001`, `ov-atlas-001`). These texts are read off screen recordings. The reports mark what is exact visible text, what is reconstruction and where gaps remain. The newest recovery kit, on the Drive since Dec 22, says: "The 121 overnight dialogue gaps are separate; no unseen transcript content has been invented." (`ov-new-001`)

**Thread by thread.** Six readers read every overnight report in full (588 claims, `claims/O-*.jsonl`; reports `reports/O-*.md`).

| Thread | Phone times | What it did | Last thing visible |
|---|---|---|---|
| Blueprint | Sunday 8:55 PM (the 23:59 UTC request) to 10:42 AM | Proved the small language deterministic and set out direction. In the morning: the four Force names, a set update that keeps every compatible case, a fast decoder for one family. The production compiler stayed unchanged (`O-blueprint`). | A request at 10:42 AM timed out with no separate result (`O-fork-146`, `O-fork-147`). |
| Fork | 12:19 AM to 8:17 AM | Removed "permission" and "contact" from the foundation. Derived XOR from fusion. Found an evaluator bug, marked a release blocker (`O-fork-011`). At 5:47 AM, maximum entropy at both ends forces one reversible wiring, and a self-return was refuted (`O-fork-055`). 6:48 AM: the compression defect. 8:17 AM: a P versus NP characterisation, not a proof (`O-fork`). | Billy's 9:57 AM request to join three threads has no visible answer (`O-fork-091`). |
| Beal | about 6:44 AM to 10:47 AM | Random F18 turns and their convergence; the observer counted inside the system; an exact paid cost (reported Lean checked); a quarter turn under supplied conditions; an arithmetic decoder (reported Lean checked). The F18 turn is not the geometric quarter turn (`O-beal-b-013`). | After 10:47 AM an algorithm on moments alone was started, with no result (`O-beal-a-072`). |
| Atlas | about 1:44 AM to 10:49 AM | Audited and graded results, with Obelisk fit as 20 percent of the score. Kept its results apart from what the primitives force (`O-atlas`). | "No completed result after10:49 preserved." (`O-atlas-051`) |
| Portfolio and Reductions | Dec 20 to Dec 21, 00:33 UTC | Set the objective the others share: keep what future questions need, and count each cost apart. Proposed, not proved, a capacity theorem (`O-atlas`, `O-newest`). | The 00:33 UTC report. |

**Midnight to about 1:40 AM (Fork and Blueprint).**

- XOR is derived, not assumed: a distinction that must survive fusion and must not depend on the shared interior has to be XOR or its complement (`ov-fork-005`, UI 12:35 AM; a Lean version at 12:53 AM).
- Memory: "An expression’s memory is the structure of distinctions that its possible interactions can still expose." (`ov-chain-009`, UI 1:00 AM). The smallest sufficient memory is the closure of the distinctions under the allowed contacts (`ov-chain-010`).
- Under binary, mutual, name-free comparison only two interaction laws remain: silence, or the parity of shared incidence. One positive meeting rules out silence. What makes an enabled interaction happen stays open (`ov-chain-011`).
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
| 31 words (Gemini) | Dec 18 to 21 | Billy ordered `model` out: "An expression is an ai session" (`mp-after-016`). Gemini cut the 32 words to 31 (Q19). Codex carried out the rule without a session wrapper and kept 32 (`mp-implfork-001`). The 31-word version was never built (Q20). |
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
| Is what you keep enough? | Oct 27 | An approved line: "A state at a moment is what the next moment depends on: given the state, the earlier history adds nothing." | Q65 |
| Same now, different later | Nov 14 | A maths study: two cases "that become indistinguishable under the proposed reduced description but have demonstrably different future fluctuation laws" | Q59 |
| Things that are not A | Nov 16 or 17 | Billy: "the only real approach at the outset is to deterministically define a discrete set of "things" that are not A" | Q57 |
| Finding the way by exclusion | Nov 17 | A note to an agent: "Founder asks whether algorithm is better characterized as an anti-signal walk" | Q58 |
| Same now, different later, in Obelisk | Dec 4 | "same configuration can hide different futures" | Q60 |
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

## What is not settled

Newest first.

1. **What makes the next thing happen.** Overnight: "closing the remaining gap between an available interaction and self-directed enactment" (`ov-chain-005`), and how one expression's result becomes a participant in another "without somebody external deciding that it should" (`ov-fork-014`). The reachability, minimum memory and persistence used overnight are supplied, not forced (`ov-beal-012`, `ov-chain-015`). Before that: the register asks for two laws, A1 (what can happen) and A2 (what is chosen) (`mp-peer-015`). A supplied law forces each step, but the primitives choose no law (`mp-peer-018`). The last saved answer leaves open whether one continuation or the whole set of possible interactions is the result (Q22, Q34). In D7 this is the open item: "which permitted interaction is enacted" (Q90).
2. **"100% deterministic".** Proved for the small question language (Q23). Not broken for identical complete inputs (`mp-lastturns-003`). Refuted for the claim that the saved state alone always forces one direction before the next request (Q24). Not established for the axioms alone (Q25). Overnight, one model is deterministic over the whole set of compatible outcomes, under its own assumptions (`ov-chain-007`).
3. **What the primitives force and what is added.** Most results, old and new, need something supplied, and the test says exactly what (`ov-beal-012`, `ov-atlas-018`; earlier reports `S-sessions-026`, `033`, `035`, `038`, `046`; Q26).
4. **Physical meaning.** Light cone, decay, curvature and entropy as energy are open or need added premises (`ov-new-014`, `ov-beal-020`, `ov-fork-020`).
5. **P versus NP.** A conditional characterisation, not a proof (`ov-fork-021`, `ov-chain-017`).
6. **Production.** The newest results are reference work outside the production compiler (`mp-after-006`, `ov-chain-020`). The trusted first edition takes only a small part of the language (`mp-implfork-011`).
7. **The word `model`.** The built dictionary has 32 words. Billy ordered `model` out (`mp-after-016`). The Codex blueprint dropped the session wrapper but kept the count (`mp-implfork-001`). This is open for Billy to decide.
8. **Two sets of four names.** The four profiles (is, isn't, both, neither) and the four Force answers are different objects. The newest naming gives the Force answers the same four names (`ov-chain-008`). The register's own proposed match differs (`mp-peer-005`). A frame must be chosen to link them (Q28).
9. **Is keeping and recovering the centre?** The Observatory answer of Dec 21, 00:15 UTC, in the background folder, says that making "recovery, retention and transfer the organizing principle" had missed what two sessions had already found insufficient (`O-newest-063`). The newest synthesis organizes around keeping and cost again (`O-newest-002`). Neither text answers the other.
10. **The minimum repair.** The working method adds the least extra distinction (step 5 of Dec 18, the minimum repair of `CANON.md`, the overnight governing test). The register keeps only the coarsest record that is enough, and its least-supplement item, F24, was taken out on Dec 18 (Q114 to Q117). Which one the method means is not settled.
11. **How old the idea is.** None of the 172 readers of the older folders found this algorithm, the test in a loop, written down before December. Before then there are other procedures, such as motion laws for the cone model and designs for how expressions meet. Most of them are AI drafts that were never adopted. The parts that last are in "Where the parts came from". A search for the name itself found it in no plain-text file of `6-older`. Outside Obelisk, the starting point "has established antecedents in automata theory, observability and predictive-state representations." (`mp-parallel-004`)

## The leads from the first session

- **Notebook page:** found and read from the photo, `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Notebook.jpg`. The cone, the orbit, "Model Calls" and "This is top down" are all on it. The first answer about it was hidden in the session copy, and is now recovered (Q43).
- **"STRIP AWAY THE SUPPLIED ...":** found in session `01a29078`. That run ends on ".obl. Ground everything in .obl." (Q29). The line "The language is the logic is the math is the meaning is the memory" is in the other session, `01a29203` (Q30). It came after the AI had tied every record to an `.obl` file. The AI then noted: "I treated `.obl` as a label on the record." It read the line as saying that "the expression itself has to carry the operation, its meaning and what survives for the next operation" (Q64).
- **The 32-word test:** most likely the demand to list the 32 words with their definitions (Q31). It is in 16 of the 150 saved session files. The full list is in `reports/A-obl-000.md`.
- **The Dec 8 message:** found in the original print of that conversation (Q14).
- **`CANON.md` and `obelisk-core`:** Core runs the test as one operation (Q69). It was built on Dec 13 (Q47 to Q49). `CANON.md` states the loop around the test in words. Neither is the origin, because the test was already proved in v5. The study protocol that study notes link to, `SIDE_STUDY_PROTOCOL.md`, is not in the collection.
- **"v6 has no running version":** v6 holds the proof. A word search of its program files for "collision" found only two game scripts (`engine/games/check.py`, `response_game.py`), and neither is a general program for the test. The general program is `obelisk-core`, in another folder. The readers of the v6 documents found no other statement of the algorithm in them.

## The Codex recovery count

In this repo, master v10 (the 3.26 GB set) says 177 of 891 capture gaps are open. By thread: Atlas 27, Blueprint 17, Beal 97, Fork 31, Portfolio 5 (Q91; the reports label the threads T01 Atlas, T02 Blueprint, T03 Beal, T04 Fork and T05 Portfolio, Q93 to Q96). On the Drive since Dec 22 (not in this repo), v11 says 121 remain: Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0 (Q92, `ov-new-001`). Every thread went down, so 121 is the newer count of the same gaps.

## Corrections

**Version 13.** Says that the loop is a way of working, not a program. Adds the register's own minimality and the rolled-back F24, where the small language was first written (Dec 18, 20:38 UTC), and an open item on the minimum repair.

**Version 12.** Adds the second synthesis from the Drive (the prehistory, Dec 23, 00:50 UTC), with its two key sources found in the collection, and corrects its claim that the Dec 20 boundary words are Billy's own.

**Version 11.** Adds the full read of every overnight report (588 claims), a thread-by-thread table, Billy's 4:57 AM correction on geometry, and the tension over keeping as the centre.

**Version 10.** Adds the newest synthesis, the operational spine, from the Drive (Q98 to Q105).

**Version 9.**

- Version 8 called the Dec 20 to 21 session the latest. The overnight sessions are later (`ov-chain-001`, `mp-after-001`, `mp-peer-002`).
- Version 8 called the 31 words one Gemini session's proposal. The cut came from Billy's own order to drop `model` (`mp-after-016`).
- Version 8 said the latest session does not mention the 31-word design. Its files take Billy's rule that an expression is a session, and keep 32 words (`mp-implfork-001`, `mp-editions-001`).
- Quotes from saved session files cited the first copy of the file that existed. Some copies hold only metadata. 227 citations, Q47 to Q53 among them, now cite the copy that holds the text (`tools/fix_js_paths.py`). The quotes themselves did not change.
- Version 8 showed three starting statements as one start. Their equivalence is open (`mp-peer-023`).
- Version 8 showed v4 as the root. It is a separate lane (`mp-peer-006`).
- Version 8 left out what acts, Force Logic, ports, A1 and A2, and most of the register. They are now in.
- The gap count is now v11: 121 of the same 891 open, thread by thread (Q91, Q92).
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

## What has not been read, and what is missing

- **Reading packs:** all 488 were read. By their readers' own account, 413 were read in full. `NOT-READ.md` gives what the other 75 skipped or only skimmed. `COVERAGE.csv` lists every pack. `PACK-CONTENTS.csv` says which file is in which pack. 
- **Text found only in PDFs, web pages, tables and data files** is in packs `J-extra` (current) and `K-older-extra` (older).
- **Overnight full read, Dec 23:** six readers read every overnight report and the newest Drive files in full: 588 claims, every quote exact (`claims/O-*.jsonl`, `reports/O-*.md`).
- **Missing pass, Dec 22:** 15 finder agents read the newest material again, and 5 checkers tried to refute each finding: 305 findings, 213 confirmed, 87 partly confirmed, 5 refuted. Every quote passed the script check. Their reports are in `missing-pass/`.
- **Drive files newer than the copy:** read in a scratch folder outside the repo. The prehistory synthesis, its notes and the two source addenda notes were read in full. Its 21 archived message bodies are copies of session messages; two were found in the collection (Q106, Q108), the rest were not matched one by one. Every source file in the two addenda is already in this repo, byte for byte. The operational spine and its edge table and notes were read in full; its Lean evidence files are copies of files already in the collection. The v11 master itself (11.3 GB, still being uploaded in 15 parts) was not read. The 55 new source files in the breakthrough-passages zip, the reading map and the v11 kit's notes were read in full. The 4.5 MB receipts table and most build scripts in the other two zips were not read.
- **Hidden session messages:** 699 different requests and answers are marked `[withheld]` in the short session copies (`Grand150/src`). 433 have their text in the saved session files (packs `L-withheld`). This includes the Dec 13 session that built Core. The other 266 have their text in the longer copies (`GrandRead/history`). All of that text is now in the packs.
- **Session text found later:** 105 requests and answers that are only in the longer session copies (`GrandRead/history`) were packed and read (pack `M-gap-000`). So were 14,363 progress notes that the AI wrote while it worked and that hold text found nowhere else (packs `N-notes`). Another session found the first of these two gaps.
- **Left out of the packs:** exact repeats, progress notes with no new text, raw number files (`DATA-FILES-NOT-READ.csv`), generated or outside data (`EXTRA-TEXT-NOT-READ.csv`), `.obl` programs and tables, program code, logs, and images other than the notebook page.
- **Quote check:** 25,455 quotes in the reader claims were checked against their files. All but one match. That one, `F-outside-012-028`, is not used. 12 quotes from one saved log match only after the line numbers that a file-reading tool printed between the words are taken out (`tools/README.md`).
- **Cut off:** two outside papers, `2609.37699.pdf` and `2612.02613.pdf`, cannot be opened.
- **Not in this repo:** the Drive files listed in `DRIVE-FILES-NEWER-THAN-COPY.tsv` (read here from a scratch copy), `SIDE_STUDY_PROTOCOL.md`, v8, most of the v7 source, the October raw record of about 8 GB, and the ArkenOS folder itself. A copy of its register, D1 to D7 and F1 to F22, is in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`.
