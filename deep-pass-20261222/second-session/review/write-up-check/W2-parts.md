# Check of the write-up (version 4), section: How the parts fit

Agent-written, 2026-12-22. One checker tried to refute each statement from the original files. Evidence ids such as `W2-s01-e1` can be cited: they are in the evidence index.

Verdicts: holds 6, reword 3


## Statement 1: HOLDS

> On Dec 13 a session was asked to "compile the actual Obelisk algorithm from binary × sign in its entirety" (Q50).

- Why: The words are in the session, as a user-side message at 18:07 UTC on Dec 13 (session line 6373). It was the 14th request of the session. The session opened at 14:05 with a question about "the obelisk algorithm in its entirety", and for four hours the AI had been packaging Python research scripts. One fault in the pointer, not in the words: the file the write-up names for Q47 to Q50, Q52 and Q53 (Pass62/sessions/01a26fb9...js) holds only "[metadata only]" for all 685 messages in this collection. The text is in the Observatory copy of the same session, cited here.
- Better wording: Same words. Point Q47 to Q50, Q52 and Q53 at 7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js, which holds the text.
- Evidence `W2-s01-e1` (2026-12-13 18:07 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6373): "Then stop counting scripts and compile the actual Obelisk algorithm from binary × sign in its entirety. Make it composable, deterministic, and secure for Claude to run locally on arbitrary inputs."
- Evidence `W2-s01-e2` (2026-12-13 14:05 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 15): "the obelisk algorithm in its entirety... is it just a package i can point claude toward running locally?"
- Evidence `W2-s01-e3` (2026-12-13 18:05 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6364): "Python never became part of the mathematical algorithm. I conflated **making the research archive runnable** with **compiling Obelisk from its axiom**."

## Statement 2: HOLDS

> It built Core (Q49).

- Why: The answer at 18:22 UTC says it compiled binary × sign into a native program and links "Obelisk Core 1.0.0". The same answer sets its own limit (see left_out 1): only the signed calculus is derived from the core.
- Evidence `W2-s02-e1` (2026-12-13 18:22 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6583): "I compiled **binary × sign into a standalone native executable**. It has no Python dependency and runs locally through Claude Code on Apple silicon."

## Statement 3: REWORD

> Its answers describe one machine with two parts.

- Why: "One machine" is in the source: the answer says the calculations feed one another "in a single program". "Two parts" is not. No answer in the session says two parts (searched the whole session text for "two parts", "two components", "two halves", "two layers"). The session lists more kinds of thing: a sign kernel, arithmetic, quantum, dynamics, finite memory. The first Core README names signed words, exact operators, finite decisions and state models. Picking out the algebra and the test as the two that matter is this write-up's own reading.
- Better wording: Its answers describe one program in which several kinds of calculation feed one another: the signed algebra, yes/no gates, the finite recovery test, memory, quantum readouts and dynamics. This write-up picks out two of them, the algebra and the test. The session does not say "two parts".
- Evidence `W2-s03-e1` (2026-12-13 18:22 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6583): "Quantum readouts, finite recovery, memory, and dynamics can feed one another in a single program."
- Evidence `W2-s03-e2` (2026-12-13 20:01 UTC; `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md` line 377): "The binary × sign kernel, arithmetic, quantum, dynamics, and finite-memory source files are byte-for-byte identical."
- Evidence `W2-s03-e3` (2026-12-13; `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` line 3): "This standalone native package compiles binary × sign to signed words, exact operators, finite decisions and composable state models."

## Statement 4: HOLDS

> 1. The algebra. "binary x sign" (Q51): an exchange, and a sign.

- Why: The words are a user-side message of Dec 12, 07:55 UTC (checked against MESSAGE-TIMES). The full line is "the axiom is the algebra. y = binary x sign". "An exchange, and a sign" is how the AI answers read it: X exchanges, Z is the conditional sign. Core's own provenance note says this is an interpretation.
- Evidence `W2-s04-e1` (2026-12-12 07:55 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/40` line 742): "the axiom is the algebra. y = binary x sign"
- Evidence `W2-s04-e2` (2026-12-13; `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/PROVENANCE.md` line 3): "The source discussion interprets X as exchange and Z as the conditional sign, with the real quarter-turn J=XZ and the Hermitian lift Y=iJ."

## Statement 5: HOLDS

> "The crossing bit implements AND. Disagreement implements XOR. With constants, those operations can express any finite Boolean function." (Q52, Q45)

- Why: Exact words of the answer at 18:40 UTC, given to the request "What can it derive from binary × sign alone". The README line (Q45) says the same. Note that Q45 is cited from the later, extended build of Core; the first release README has the same sentence.
- Evidence `W2-s05-e1` (2026-12-13 18:40 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6728): "The crossing bit implements AND. Disagreement implements XOR. With constants, those operations can express any finite Boolean function."
- Evidence `W2-s05-e2` (2026-12-13; `3-studies/apps-and-tools/earlier/obelisk-core/README.md` line 33): "The crossing sign yields AND. Together with XOR and constants this expresses every finite Boolean function."
- Evidence `W2-s05-e3` (2026-12-13; `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` line 31): "The crossing sign yields AND. Together with XOR and constants this expresses every finite Boolean function."

## Statement 6: HOLDS

> 2. The test. The same session's first answer: "it determines whether the record contains enough information to recover that answer. If it doesn't, it produces a counterexample exposing the missing distinction." (Q47, Q1, Q38)

- Why: Exact words of the first answer, 14:08 UTC. Q1 (glossary) and Q38 (Dec 17 note) say the same test. One fact the reader should have: this first answer describes the checker that already existed (the "Otherness book" verifier), four hours before Core was built. Core does contain this test, as its "finite" operation.
- Evidence `W2-s06-e1` (2026-12-13 14:08 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 146): "Given a set of possibilities, an observable record and a desired answer, it determines whether the record contains enough information to recover that answer."
- Evidence `W2-s06-e2` (2026-12-13 14:07 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 109): "I found the procedure the Otherness book calls the “Obelisk algorithm.” It checks whether the information you kept determines the answer you want."
- Evidence `W2-s06-e3` (2026-12-12; `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` line 5): "OBELISK ALGORITHM - The verifier used here tests whether a requested answer is constant on each class of cases with the same available record."
- Evidence `W2-s06-e4` (2026-12-17; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 110): "The program in `obelisk-core` returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient."

## Statement 7: REWORD

> The `.obl` language writes the same two parts down.

- Why: The .obl spec does have the two kinds of thing: a small language of yes/no questions, and one test that stands outside it. And on Dec 21 the .obl conversation ran Core's own "finite" operation as the test. But "the same" is the write-up's reading. No .obl spec item read here says the language is Core, or binary x sign, written down. The .obl repo's own audit treats Core as a separate program, to be compared only where the two overlap.
- Better wording: The `.obl` language has the same two kinds of thing: a small language of yes/no questions, and one test applied to them from outside. That it is "the same two parts" as Core is this write-up's reading. The .obl repo treats Core as a separate program, to compare "only on overlapping semantics".
- Evidence `W2-s07-e1` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 22): "`recover(record, query)` is the D4 judgement `R ⊢ q`: is `query` determinable from `record`? It is _external_: it judges programs and is not itself a query, so it cannot appear inside `q`."
- Evidence `W2-s07-e2` (2026-12-21 00:11 UTC; `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` line 3088): "I submitted the identical initial records and different complete successor graphs to the existing native `finite` operation."
- Evidence `W2-s07-e3` (2026-12-20 (repo date; file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md` line 199): "Preserve binary and supported limits. Use it as a differential reference only on overlapping semantics."
- Evidence `W2-s07-e4` (2026-12-20 (repo date; file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Implementation.md` line 44): "These make independently usable and historically pinned backends. Their tool and proof coverage is separate from either textual language."

## Statement 8: REWORD

> Its two operations, `other` (XOR, disagreement) and `change` (AND, the crossing), are the algebra.

- Why: Three things here, with different support. (a) `other` is XOR and means disagreement; `change` is AND: stated in the spec (D2, D5) and again on Dec 20. Holds. (b) `change` as "the crossing": not in the cited file (Q18, D7). It is stated in the 32-word dictionary ("paid crossing") and in the Dec 21 31-word list ("Paid nonlinear crossing"). In the D/F spec, "The crossing" is the name of a different item, F19 (one thing passing through another), which the word lists call `braid`. (c) "are the algebra": says more than the sources. `other` is the one free constructor and `change` is a "paid extension" that needs an extra resource. The signed part of binary x sign (order matters) is not in these two operations: the word lists keep signed words as a separate word, `word`, and the .obl phone edition warns that dropping the sign can hide order. The spec item that links `change` to the X and Z sign marks that link "background, not source-checked".
- Better wording: Its two operations are `other` (XOR: do the two disagree?) and `change` (AND: are both true?). `other` is free. `change` is a "paid extension", and the 32-word dictionary calls it the "paid crossing". These are the same XOR and AND that the Dec 13 session got out of binary x sign. The sign itself, where order matters, is not in these two operations. The word lists keep it as a separate word, `word`. (In the spec, "the crossing" is also the name of a different item, F19.)
- Evidence `W2-s08-e1` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md` line 7): "`other(p,q)` is the query "do p and q disagree on x?" It yields 1 exactly where p and q differ."
- Evidence `W2-s08-e2` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md` line 31): "`change(p,q)` is AND: it yields 1 exactly where both p and q yield 1."
- Evidence `W2-s08-e3` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 8): "| change(q, q) // paid extension"
- Evidence `W2-s08-e4` (2026-12-20 20:50 UTC; `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` line 640): "| $\operatorname{change}(p,q)$ | AND, the paid extension |"
- Evidence `W2-s08-e5` (by 2026-12-20 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` line 60): "eval(change(φ, ψ), ρ) = eval(φ, ρ) ∧ eval(ψ, ρ) -- cost 1 (paid crossing = 4-mark rewiring failure)"
- Evidence `W2-s08-e6` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` line 29): "Paid nonlinear crossing `phi & psi` (= 4-mark meridian rewiring obstruction;"
- Evidence `W2-s08-e7` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md` line 1): "## F19. The crossing When an actor passes through another factor while preserving their total transformation:"
- Evidence `W2-s08-e8` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md` line 24): "That is a controlled operation, not a consequence of F1–F8. Listed as assumption **R1 (controlled placement)**."
- Evidence `W2-s08-e9` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md` line 27): "_Quantum reading (background, not source-checked)._ `B(pA,qZ) = pq` is the commutation sign of `X^p` and `Z^q`"
- Evidence `W2-s08-e10` (by 2026-12-20 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` line 117): "Parses `{+,-,i,I,X,Z,J,Y}` confluently into `(x, z, p) = i^p X^x Z^z`"
- Evidence `W2-s08-e11` (2026-12-20 (repo date; file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-foundations-phone/foundation.py` line 86): "Forgetting sign can hide order. The unsigned table alone cannot prescribe which signed realization to observe."

## Statement 9: HOLDS

> Its one judgement outside the language, `recover(record, query)`, is the test (Q18).

- Why: D7 says "one external judgment" and reads it as: can the query be determined from the record. F15 gives the rule: same record implies same answer. That is the test. Two notes. D7 left open whether `recover` also returns the colliding pair; F15 proposes that it does. And in the 32-word dictionary and the Dec 21 31-word list there is no word `recover`: the test is the word `covers`. I could not confirm the date 2026-12-18 from the file; a note in the spec says the text existed on 2026-12-18 and was split into items on 2026-12-19.
- Evidence `W2-s09-e1` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 22): "`recover(record, query)` is the D4 judgement `R ⊢ q`: is `query` determinable from `record`?"
- Evidence `W2-s09-e2` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md` line 6): "Every distinction required by the outcome must survive in the record. Works for arbitrary outcome types Y; generalizes D4 (binary) and is the meaning of `recover(record, query)` (D7)."
- Evidence `W2-s09-e3` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 32): "Is it a bit, or a bit plus certificate (canonical counterexample pair when false; the factoring map when true)?"
- Evidence `W2-s09-e4` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` line 36): "Black-box boundary sufficiency test `forall i<j, W(i)=W(j) => q(i)=q(j)`."
- Evidence `W2-s09-e5` (2026-12-18; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md` line 1): "# Rolled back from SPEC.md (2026-12-18, author request: "roll it back to f22")"

# What the section leaves out


## Left out 1

The session set its own limit on Core. Only the signed calculus is derived from binary x sign. The record, the measurement rules and the transition laws come in as things you supply. Twice before Core, the same session said that deriving everything from the one axiom was unproved. Core's provenance note says the recovery test came from the older v6 modules. So the request "in its entirety" was not fully met, by the session's own account.

- Evidence `W2-L01-e1` (2026-12-13 18:22 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6583): "The signed calculus is derived from the core. Quantum measurement rules, transition laws, and available observations enter as explicit model premises."
- Evidence `W2-L01-e2` (2026-12-13 17:42 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 5934): "The signed algebra is implemented and verified, but a universal derivation of every research model from that single axiom remains unproved."
- Evidence `W2-L01-e3` (2026-12-13 18:04 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6350): "There is also a mathematical gap in deriving the whole system from binary × sign."
- Evidence `W2-L01-e4` (2026-12-13; `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/PROVENANCE.md` line 15): "| original v6 Obelisk recovery, refinement, composition and dynamics modules | Recovery by collision and factorization, stable observation under contexts and read/transition/lift composition |"
- Evidence `W2-L01-e5` (2026-12-13; `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` line 44): "The primitive supplies the sign law and Boolean selection."

## Left out 2

How the two parts actually join. The sources say it, and the section does not. In Core: the decoder that the test returns is worked out with the algebra's own two operations (choose = other(no, crossing(probe, other(yes, no)))). In .obl: F17 says that "the record determines the answer" and "the answer can be built from the record's readings with other, change and the constant 1" are the same thing, for finite cases. The dictionary word `derive` does both at once: it returns the built formula, or the colliding pair. This is the real statement of how the parts fit: when the test says yes, the algebra can write the answer; when it says no, you get the pair.

- Evidence `W2-L02-e1` (2026-12-13 18:11 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 6416): "Signed words and finite decision diagrams use that same operation."
- Evidence `W2-L02-e2` (2026-12-13; `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Sign.swift` line 16): "static func other(_ a: Bool, _ b: Bool) -> Bool { a != b } static func choose(_ probe: Bool, _ yes: Bool, _ no: Bool) -> Bool { other(no, crossing(probe, other(yes, no)))"
- Evidence `W2-L02-e3` (2026-12-13; `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Finite.swift` line 92): "// The branch expression is no XOR (test AND (yes XOR no))."
- Evidence `W2-L02-e4` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md` line 15): "F17 states that the semantic judgment `recover` and the syntactic judgment "has a derivation" coincide."
- Evidence `W2-L02-e5` (by 2026-12-20 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` line 136): "Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin"

## Left out 3

What the session's later messages say about Core. After Core 1.0.0 the AI added more to it (two "force" solvers and a curvature operation). At 20:00 UTC the user asked whether the algorithm had been messed up. The AI answered that the original kernel was intact and that it had "blurred the distinction between the original algorithm and my extensions". The user then asked for a package the AI had not touched, and got "frozen Obelisk Core 1.0.0", a byte-for-byte copy of the first release. So "Core" is two things: the frozen first release, and a later extended build. The README the write-up quotes as Q45 and Q17 is from the extended build.

- Evidence `W2-L03-e1` (2026-12-13 20:00 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 8334): "did you fuck up my algorithm? other sessions are running well"
- Evidence `W2-L03-e2` (2026-12-13 20:01 UTC; `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md` line 379): "I blurred the distinction between the original algorithm and my extensions. I added native ports of the force procedures and an optional curvature operation that uses Hall–Paige."
- Evidence `W2-L03-e3` (2026-12-13 20:10 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 8451): "This is a byte-for-byte copy of the pre-extension archive, including the exact original executable and sandbox launcher."

## Left out 4

In the same session, after Core was built, a user-side message says "the algorithm is that procedure". It comes straight after an answer about "one procedure that reads both outcomes" (the "force" procedure in the P versus NP work), so I read it as pointing there; the message does not name it. From Dec 17 the requests in this session say "the original Obelisk", "binary × sign force logic" and "the full native Obelisk algorithm". And on Dec 17 the AI gave its own later account of how the parts fit: asking what a record lets you recover is the through-line from "the boundary axiom and binary × sign" to the rest. That names a second starting point, the boundary axiom, next to binary x sign.

- Evidence `W2-L04-e1` (2026-12-13 19:10 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 7461): "THE FUCKING ALGORITHM IS THAT PROCEDURE."
- Evidence `W2-L04-e2` (2026-12-13 19:07 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 7452): "The complexity question is about **one procedure that reads both outcomes**."
- Evidence `W2-L04-e3` (2026-12-17 17:42 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 8906): "Stay read-only. Use the original Obelisk to push past that exact fork."
- Evidence `W2-L04-e4` (2026-12-17 16:24 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 8745): "That is the clearest through-line from the boundary axiom and binary × sign to the memory, composition, and dynamics work."

## Left out 5

Later texts say the fit between the starting formulations is still open. A Dec 20 answer says that "charge and otherness", "the dualities emerge" and "binary x sign" are related but not shown to be the same. Another Dec 20 answer says the signed algebra keeps a distinction (order) that the comparison table can erase. The .obl questions are built from a supplied comparison relation. My reading, not a quoted statement: if these texts are right, going from binary x sign to `other` and `change` drops the order sign.

- Evidence `W2-L05-e1` (2026-12-20 02:21 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` line 5632): "These formulations are historically related. Their complete mathematical equivalence remains an open foundational question."
- Evidence `W2-L05-e2` (2026-12-20 01:54 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` line 4520): "The signed algebra retains a distinction that the comparison-table representation can erase."

## Left out 6

The .obl picture in this section is the small D7 statement only. In the larger word lists (32 words, then 31 on Dec 21) the test is the word `covers`, with `force` and `derive` beside it, and `recover` is not a word. D7 itself also lists two things the language still needs from outside before anything can run: a law for what can happen, and a way to select what happens. And the spec folder says the 32-word dictionary entries were taken out of the spec register.

- Evidence `W2-L06-e1` (by 2026-12-20 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` line 131): "emits first-appearance decoder or least collision"
- Evidence `W2-L06-e2` (2026-12-18 or 19 (file not dated); `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 27): "**A1 Execution law** (model assumption): what interactions can happen, i.e. the successor structure on which Trace, State and Memory are defined."
- Evidence `W2-L06-e3` (2026-12-19; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/README.md` line 5): "DICT.1–6 were removed: they came from the Codex export, not the author"

# What the checker could not check

Checked by reading; nothing was run, built or re-proved. The file the write-up names for Q47 to Q50, Q52 and Q53 (4-outside-problems/.../Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js) holds "[metadata only]" for all 685 messages here, and the quote checker reports those six quotes as missing from it. The words are real: they are in the Observatory copy of the same session, which I read and cite. In that Observatory copy two answers are still "[metadata only]": the 18:45 UTC answer (not read anywhere) and the 20:01 UTC answer (read from a second print of the session in 3-studies/computation/pnp-resume-01a29159). I read all 133 user-side messages of the session and the final answers of Dec 13 in full; of the Dec 17 and 18 answers I read only the first (16:24 UTC, Dec 17). I cannot tell whether the 18:07 request was typed or picked from a suggested prompt; the later "Stay read-only..." requests look templated. Dates of the .obl spec items and of DICTIONARY.md are not in the files. The search for a text that says "two parts" covered this session and the 18,370 reader claims, not every file in the collection.
