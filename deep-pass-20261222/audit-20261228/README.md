# Audit M: the second thorough pass of Dec 28

Agent-written, 2026-12-28 (UTC). Billy asked for "another insanely deep pass to make sure nothing else is fucked up". The day before, he had said: "what fucking law. what?? force everything with math and logic there are no adopted laws".

## What was done
- Six independent auditors checked the whole record against its sources. Each recomputed the numbers with its own code. The brief is `BRIEF.md`; it lists the errors found again and again in this work, plus two new kinds: something presented as adopted or decided, and its reverse, something presented as forced that rests on a reading or a chosen family.
- Findings, with severity counts:

| File | Scope | Findings | High | Medium | Low |
|---|---|---|---|---|---|
| `M1.jsonl` | logic and sources of versions 90 and 91 | 31 | 10 | 16 | 5 |
| `M2.jsonl` | math and code of versions 90 and 91 | 30 | 9 | 14 | 7 |
| `M3.jsonl` | STATE, PREMISE-LEDGER, WRITE-UP | 57 | 18 | 18 | 21 |
| `M4a.jsonl` | the foundations documents, after the L-pass fixers | 37 | 3 | 12 | 22 |
| `M4b.jsonl` | the chain, measure, formulations, self-test and sequential documents, after the L-pass fixers | 26 | 2 | 11 | 13 |
| `M5.jsonl` | scripts, collection claims, privacy | 22 | 1 | 5 | 16 |
| **Total** | | **203** | **43** | **76** | **84** |

- The settled facts that the fixers worked from are in `FACTS.md` (before) and `FACTS2.md` (after the audit). Five fixers worked on separate files. The main session checked every fixer's work, reran every check script, and reran the quote check.

## The main outcome
- **Forcing over everything, with nothing adopted, gives two things:**
  - The static algebra is forced.
  - Execution is Free. The register's author amendment, D6, says: "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone." The Settlement adds: "Static comparison admits a model with a supplied menu and no occurrence."
- **Version 91's "forced" claims are withdrawn.**
  - `produce` rests on Jacobi, which the collection calls "an added law"; F18's laws pick the turn instead.
  - Reading W, the enlistment in reading I, and P1 are readings.
  - ".obl supplies D7's tie-break" is a reading. The collection says: "This is why ID order is never a hidden universal tie-break."
  - The counting results depend on a counting convention.
- Every dynamic result is now stated with the ingredients it needs (`open-questions/NO-ADOPTED-LAW.md`, section 3).
- "No last step" is split into two senses: "never stuck" (some act is always admitted) and "never stops" (an act happens at every step).
- **One joined result holds.** On one qubit, every tested reading in which derived items act gives shares at or approaching 1/3. Without enlistment the shares go to 0, 0, 1.
- **The Dec 28 L-pass fixers added errors, now corrected.** Four examples: a false "nothing endless is forced" line in four files; "more than two new meanings" (it is one); checks that still could not fail; a dropped "connected".
- **The any-start loop theorem is restricted.** It fails for lopsided laws that select a pair of same-meaning items. Counterexample at N = 4: start {1,2} stops after one round, start {1,2,3} never stops, and both have closure {1,2,3}.
- Every check that could not fail was made able to fail, or relabelled as a NOTE line that says what it shows.

## Confirmed by the audit
- All check scripts reproduce their logs.
- The quote check gives 369 of 369 exact.
- All 37 Drive checksums match, and every recovery count matches its files.
- Privacy is clean, and no collected file was changed by the deep pass.
- The machine-table, SEQUENTIAL-TRACES and MEASURE counts were reproduced with independent code.

## Audit N1: the enlistment work (version 93)
`N1.jsonl` holds 26 findings: 7 high, 12 medium, 7 low. All were applied in `open-questions/ENLISTMENT.md`, `tools/enlistment_check.py`, STATE, the ledger and the version 93 note. The main corrections:
- **The step from the theorem.** It was called "P2 carried over". It is P1 and P2 with W, given the new-item half of reading I, which stays a reading.
- **The Palomar study.** It is in the collection after all, and its refusing law reads the original frame, not origin.
- **Repeat rounds.** These need more ingredients than were named: deterministic seedless selection, a whole-block step and global rounds.
- **The 3-meaning swing.** It is exact only in the limit, and version 67 already had it. 6 of 16 three-meaning starts reach exactly 1/3.
- **Two checks.** Two checks that could not fail are now NOTE lines.

## Audit N2: the reading N attempt (version 94)
`N2.jsonl` holds 28 findings: 12 high, 9 medium, 7 low. The claim that "nothing supplied" forces the dynamics up to one bit is withdrawn. `open-questions/NOTHING-SUPPLIED.md` now records the attempt, the refutation, and the results that hold with their conditions. The check script now tests the audit's counterexamples:
- first-order conditions with no names that split the block;
- all-at-once in-place turns, which cycle;
- the lasting two-round cycle;
- acting once per pair of meanings.

## Audit N3: the Curie claim (version 95)
`N3.jsonl` holds 23 findings: 8 high, 8 medium, 7 low. Withdrawn:
- that "commutes with isomorphisms" is what "no adopted laws" forces;
- that nothing beyond symmetry is forced;
- that the result is new: it is the collection's Two-Matching Rigidity Theorem and the Settlement's sufficiency by transport;
- that single acts need a total order.

What holds: the finite-model-theory fact, and symmetry along runs under named conditions. A new computed fact: symmetry alone forces full equal weight in only 6 of 202 starts.

## Audit N4: the contracts map (Dec 29)
`N4.jsonl` holds 20 findings: 3 high, 8 medium, 9 low. All are applied in `open-questions/CONTRACTS.md`.
- **The weights.** K4's "forced, exact, unequal" weights rested on an unnamed counting convention. Counting only the witnesses gives exactly equal shares in every start.
- **Novelty.** Obligations, owed answers, fairness, a pending set fired in whole rounds, and named contracts are already in the collection. K3 is OBL-TIEBREAK's ONCE law.
- **Readings.** F13 does not support K4's reading of "distinction" as a pair of meanings.
- **A quote** dropped "a proof of", and "fixes its observation family and persistence" was circular.
- **Repeat rounds** is not fixed by its contract alone.
- **History.** The round process reads history, against P1. STATE and the ledger are corrected.

The fix used a fact that is standard and already in the collection (audit N6-01): the turns make every connected closure one orbit (`closure_orbit_check.py`). It gives the equal witness counts a short proof.

## Audit N5: the six steps run as an executor (Dec 29)
`N5.jsonl` holds 18 findings: 8 high, 7 medium, 3 low. All are applied in `open-questions/ALGORITHM-AS-EXECUTOR.md`, now rewritten as an attempt that was refuted.
- **The order.** The "least-first" order was supplied: it used invariant 5 to choose acts again, and it moved step 5's "least" from the size of the repair to an order.
- **"Beyond it".** The item version's "beyond it" came from that order. The colexicographic and least-index-sum orders perform the starved pair.
- **"Finite".** "Finite, not endless" generalized from one reading.
- **Target and collision.** The requirement is not a target in the text's sense, and no owed pair is a collision in the text's sense.
- **Roles.** Steps 1 and 2 were never carried out.
- **One qubit.** K4 breaks "every tested reading" for one qubit in STATE and NO-ADOPTED-LAW. Both are corrected.

## Audit N6: the orbit theorem and the N4 and N5 fixes (Dec 30)
`N6.jsonl` holds 19 findings: 1 high, 4 medium, 14 low. All are applied.
- **False novelty.** "Not found elsewhere: the two-turn proof" was wrong. The theorem and its proof are standard, and already in the collection: the enactment-3e80 Pair-Turn proof, the Completeness study, the observatory's O036 and O038, and FROM-OTHERNESS item 8.
- **Incomplete fixes.** The P1 and one-qubit fixes had been applied in only some places. They are now made in STATE, the ledger, MEASURE and FROM-OTHERNESS.
- **Unnamed premise.** The finite start (S5) was used but not named. It is now named.
- **Low findings.** Unequal bases in the CURIE contrast, an over-general "what breaks the balance", a stars result stated as general, a misleading split count, a PASS part that could not fail, two dropped qualifiers, and a fixed-point claim joined across two processes.

What N6 confirmed: the theorem and its proof, both inclusions (needing self-silence and bilinearity, not nondegeneracy); every number in the three logs; and the repeat-rounds fixed point.

## Audit N7: the item reading with a finite record (Dec 30)
`N7.jsonl` holds 15 findings: 4 high, 5 medium, 6 low. All are applied in `open-questions/ITEM-READING.md`, STATE and the Version 97 note.
- **The turn's form.** The in-place turn is an act reading. F18 says nothing about what record a turn leaves.
- **Termination.** The turn duties end only with items read as positions. Under identity by derivation (F13), the item-pair duty never ends.
- **"Only".** The "only adding with meaning pairs" claim needs enlistment; without it, K2 is also order-free.
- **Credit.** The collection's admissible-operations studies already have in-place exchanges under once-per rules, and their order dependence.
- **Direction versus order.** Direction and order were joined. With the direction fixed, KT is order-free in some starts.
- **Smaller points.** Unnamed ingredients, a PASS part true by construction, and a missing step in the closure proof.

## Audit N8: the fair-law answer (Dec 31)
`N8.jsonl` holds 18 findings: 3 high, 8 medium, 7 low. All are applied in `open-questions/FAIR-LAW.md` and STATE.
- **Already in the collection.** The full-family result, and its limit as the rank grows, are the charge-observer study's Complete and Infinite Record Theorems. The edges formula is in MEASURE, and the quadratic count is in the v7-ship quadric paper.
- **The quadratic "yes"** holds only at each fixed word length. At length d the distance is about 1/2.
- **The theorem comparison** is an analogy (audit E-09). Only its conclusion is used, as a yardstick.
- **Strict positivity.** No finite-rank law of readings is strictly positive on words of every length. The missing zero does not make the theorem's premise fail.
- **Smaller points.** Unnamed ingredients, a witness at F2's minimal pair that does not apply, distances printed from a formula rather than computed, isolated items with the zero meaning, small-rank coincidences of families, the classification's status, and one letter used for two things.

## Audit N9: the sweep of Open items (Dec 31)
`N9.jsonl` holds 19 findings: 1 high, 5 medium, 13 low. All are applied in `open-questions/OPEN-SWEEP.md` and STATE.
- **The central question.** The sweep had closed it by mistake. Whether the frame forces its own law of enactment (O22.1, the Settlement's intrinsic-origin "research program") stays open.
- **Open parts hidden.** Open parts of items 1 and 6 were not shown.
- **Scope.** The Redrawing Theorem's scope was overstated: it covers the full family only.
- **The Born-rule link** is answered Free in the collection, not simply open.
- **BRIDGE** is the deep pass's own file.
- **Smaller points.** A note paraphrasing Billy's chat was used as a requirement, quotes were cut or used for another point, and two summaries in STATE were stale.

What N9 confirmed: the quotes, the failure of the redrawing proof's key step for the adding process, the rank-4 computation (correct, standard and labelled as consistency), and no answer in the collection to the open questions. It also found that the redrawing map is the adding map plus one term (an item kept when its partner is silent).

## Audit N10: convergence worked on (Dec 31)
`N10.jsonl` holds 17 findings: 1 high, 4 medium, 12 low. All are applied in `open-questions/CONVERGENCE.md`, STATE and the Version 99 note.
- **The failures are not only far from equal weight.** "The obstruction is exact" (concentrate, then spread) is withdrawn: the quantities fail from moderately lopsided shares at rank 4 too.
- **Already in the deep pass.** Audit J-13 had found those failures, and STATE's "extremely lopsided" was stale.
- **The share map is S6,** a heuristic, and is now named. The result is "proved about the map", with its ingredients named, not "forced".
- **Smaller points.** Directions of the quantities, the 99% claim (three witnesses, not all), what a proof still needs (no other limit set, orbits away from the boundary), the scope of the fixed-point search, n = 4 and v of length 1, and conditions on attraction at 3 meanings.

What N10 confirmed: the theorem and its proof, with no earlier copy found; the matrix form; both rank-4 identifications; every connected start of up to 5 items with more than 3 meanings reaching one of them; the witnesses; and Φ's bound and fall.

## Audit N11: the explicit basin and the census certificates (Dec 31)
`N11.jsonl` holds 16 findings: 3 medium, 13 low, none high. All are applied in `open-questions/CONVERGENCE.md` §5 and §6, `tools/basin_check.py` and its log, STATE, WRITE-UP and the one-line updates.
- **Starts with twins.** The first draw allowed k = 0, which repeats census starts (91 of 600). The tool now draws k = 1 to 6 with at least one repeated item, and counts distinct count vectors: 600 distinct starts with twins, 10 to 4,260,386 items, all certified.
- **"Each single start is now a finite computation"** is withdrawn. The run confirms convergence when it holds; it does not decide it.
- **Ingredients are now named** in the Verdict, the STATE sub-bullet and the Version 100 note.
- **Smaller points:**
  - up to 9 rounds without twins;
  - the extra term is bounded only from the certificate round on;
  - "explicit basin", not "proved basin";
  - totals, not lengths;
  - the induction written out;
  - which shares converge;
  - interval-safe last comparisons;
  - (3a) and (4a) now run the deep pass's own run() and repeat_rounds(), taken with ast;
  - "my reading" kept;
  - the 5-mark status said plainly;
  - the qualifier "whose reach hangs together and has more than 3 meanings" added where it was missing;
  - lines missed before now updated;
  - pairs per meaning named in STATE.

What N11 confirmed:
- the Lemma and every step of its proof;
- the e^0.086 example;
- an adversarial search on six families (no counterexample; inside r* the one-step factor stays near ρ, and |e| first grows only at about 8.4 r*);
- the perturbed Lemma with totals;
- both recursions against the deep pass's own code (12 rounds, all 202 and all 126 starts);
- the census counts;
- the twin argument;
- the r* table;
- mpmath's enclosures;
- the log reproducing exactly;
- an independent recomputation of every certificate in another formulation (same round for every start);
- no use of S6;
- the credit to `far_region_check.py`;
- no earlier explicit basin or certificate argument in the collection;
- nothing presented as Billy's.

## Audit N12: the Dec 31 backfill fold-in (Dec 31)
`N12.jsonl` holds 24 findings: 1 high, 8 medium, 15 low. All are applied in `BACKFILL-20261231.md`, its evidence folder, the two backfill tools and their logs, STATE, WRITE-UP and the open-question files.
- **The recorded answers (high).** They are not Codex records of typed answers. Agent-written Lean files of the framework lane (the "Maldacena session") record them second-hand, and the Codex branches copied those files. Only "Yes, only those two" is dated (Dec 29). No file says who typed "Yes, all of it" or when, and files read it in three different ways. Billy's line "don't consider any decision of mine as binding" (Dec 30, by its message id; the archive is dated Dec 31) answered a Codex message about his "Use all of it" decision. The record now says all of this.
- **O22.1.** F22's two readings (realizability, necessity) are named. Each proof status is given: some countermodels are written, not Lean. The studies had read the deep pass. relational-origin's criterion is now stated for its own model.
- **Conditions restored:** active-existence's positive-pair model; Origin 37's two-start example and the trusted monitor; the custody model behind "one protected bit"; report-parity's transport test; the maker study; the promises of the Beal decoder; report-parity's full family and its fibre weights; UNIFORM's predecessor (the Lincoln session's T2).
- **Corrections carried to every line that states them:** the P1 labels in WRITE-UP l.256, l.288 and l.290 and in ENLISTMENT; the pick-up's Lean status (its branch has had `lean/check.log` since Dec 25); and the r3-cost note (it was attached to the wrong claim).
- **Counts:**
  - 12,975 file versions of 12,957 paths;
  - 182 copied, and 179 of them in the manifest;
  - 93 of the 407 bundle members are in the Codex base (the inventory tool now hashes the base's seven folders from git; 4,108 files);
  - session archives of seven to ten sessions.
- **Tools.**
  - `backfill_quotes_check.py` now compares every Drive and MacBook copy with its manifest's SHA-256.
  - An omitted stretch may be at most 300 characters long, or 1,000 for 11 records reviewed by hand (`backfill-20261231/LONG-OMISSIONS-REVIEWED.tsv`). Every omitted stretch is printed, and all were read.
  - A quote in BACKFILL must be in a record cited on its line. Quotes matched only against the deep pass or Drive notes are listed in the log.
  - 43 main-session records (`readers/M.jsonl`) hold the quotes taken from the files N12 cited.
- **Privacy.** The machine name and home path are taken out of the two saved MacBook outputs, and the scratch paths out of R9's digest.
- **One finding applied differently.** N12-17 said that the two saved outputs were truncated. They are not: the transfer cut them inside padding added after the output, so nothing printed is missing. Their headers now say so.

What N12 confirmed:
- both tools reproduce their logs;
- the Dec 24 audit's counts (24, 33, 20);
- all six MEASURE edits;
- the .obl emitter fault, in the collection's code;
- §1's counts and times;
- the 179 manifest checksums and the 69 transcript checksums;
- the Dec 11 archive figure (171 of 178);
- a false match between 10-digit prefixes is very unlikely (about one in a thousand overall);
- Billy's two typed lines, word for word;
- no e-mail address or credential in the committed files.

## Audit N13: the evening wave (Dec 31)
`N13.jsonl` holds 22 findings: 2 high, 7 medium, 13 low. All are applied in `BACKFILL-20261231.md` §7 (now after §6), STATE, WRITE-UP, HOW-A-WITNESS-HAPPENS, OPEN-SWEEP and the quote tool.
- **Billy's questions (high).**
  - The question "can the returned distinction itself force and enact the next interaction..." went to one session, twice (15:46 and 17:42 UTC), not to five sessions.
  - The six quoted messages come from four sessions, and two of them (fold and receipt; a distinguishing intervention) are not O22.1.
  - Each quoted line opens a longer directive, so whether he typed or pasted the wording is not known.
  - "No session answered with a construction" spoke of replies that were not read. It now says that no study read here constructs self-issuance.
- **The witness (high).** REPORT-39's lower bound holds on a tied fibre, after a rollback. Attainment needs an exclusive once-only service edge and a bit kept outside undo. "Enough only for once-only service" is a reading. It narrows the gap; it does not close it. STATE's witness row now carries the condition as well.
- **Conditions restored:**
  - REPORT-41's delivery model (the N − r count is a linear-aggregate analogue, not the cause, of ENLISTMENT §4's check (b));
  - REPORT-45's view, its compiled representative, and its supplied batch apparatus (the tension stands for sequential selection);
  - the models behind relative identity;
  - entropy Report 33's further premises (pooling consistency is kept, not swapped);
  - noisy-acquisition's conditions;
  - the scope of Blueprint 16's runs (reported, not rerun).
- **Added:**
  - the independence caveat;
  - the answers to the two other questions;
  - three witness limits;
  - what the closure forgets;
  - the later pick-up version and its B16 state, reported by a Codex audit and not in this clone;
  - the Claude branches' Dec 31 advances, not read.
- **Counts and wording:**
  - 283 reader records plus 7 taken by script;
  - the Lean coverage;
  - the index-only count, now 44 and 26 side by side, not reconciled (it was called a correction);
  - the synthesis's four phrases (two overstate, one is not the source's word, one understates).
- **Tool.**
  - A quote found only in records that its line does not cite fails again; one reviewed exception, Billy's "there are no adopted laws", is listed in the log.
  - A quote found only in a Drive note fails on a line that cites study records.
  - Quotation marks are paired in order on each line.
  - The docstring and the summary line are updated.
- Records M-51 to M-59 hold the quotes these fixes needed, each taken by script from its file.

What N13 confirmed:
- the quote check reproduced its committed log, and the new id pattern is right;
- the evening user-message text and the two evening Drive notes match their manifests;
- M-44 to M-49 are quoted exactly, with the right UTC times;
- every record cites a pinned commit;
- the Freshness-Hall commit is an ancestor of the joint-acquisition commit that was read;
- no evening study claims a construction in which the next act starts itself;
- no personal details or credentials were added; no clock is described as missing; nothing is presented as adopted.

## Audit N14: the night round (Jan 1)
`N14.jsonl` holds 31 findings: 2 high, 9 medium, 20 low. All are applied in `BACKFILL-20261231.md` (§8, with §3.4, §3.7 and §7), STATE, WRITE-UP, the ledger (S6), CONVERGENCE, OPEN-SWEEP, FAIR-LAW, MEASURE, FROM-OTHERNESS, ENLISTMENT, OBELISK-ON-ITSELF, reader record R15-16, the quote tool, the ratio check's docstring and PASS line, and the rebuild script's header.
- **`Settle.lean` (high).** It does not prove convergence. It holds the ratio steps in Lean (never grows; three rounds of the map with no start kept), and its folder's README puts the limit on paper. The limit is in Lean in `EveryRound.lean` (Dec 30).
- **The round process (high).** There the kept start can raise the ratio for a round (by at most 1/3, in 8 of 149 census starts). It never rises only under the share map and in repeat rounds, and it still falls to 1.
- **Status and history:**
  - the limit's Lean status was understated: it is `EveryRound.lean`'s `any_beat`, with the passage to the deep pass's processes written in Report 37;
  - the chronology: the framework lane's two files came before CONVERGENCE.md's Dec 31 work, the first in answer to the deep pass's Dec 26 open line; Report 37 came after it and builds on it;
  - the miss: `Settle.lean` sat in this clone on two branches, in a folder the backfill had hashed; `EveryRound.lean` was only on the walkthrough branch.
- **Conditions restored:** equal weight one act at a time needs a supplied order, not only the rounds; D7 against P2 holds in one model; the quarter turn's natural lift; the three prices with their supplied resources; `EveryRound.lean`'s `Made` and `Joined`; "each pair once" read from constructions stays against P1.
- **Billy's recorded answers:** six more of Dec 29 to 30 and one of Dec 28; two quotations put back in their context.
- **Carried through:** the convergence item is shown as answered in every live file, and §3.7 and §7 carry §8's corrections.
- **Added:** the readers' ranked items that §8 had left out; R5-168 as the earlier source of the stopped-world argument.
- **Counts and wording:** 1,326 versions; Drive files of 22:42 to 22:50 UTC; of the four notes, three byte copies and one earlier version; what the readers read; who drafted the §7 directives is not known.
- **Tools.**
  - The quote tool names readers R1 to R19, lists "Fold in new commits" among the requests Billy typed in this conversation (BACKFILL's header now records it), and prints the pdftotext version in its log.
  - The ratio check's docstring and PASS line say what it computes.
  - The rebuild script and STATE name pdftotext as a requirement.
  - A scratch path is out of reader record R15-16.
- **Applied with changes:**
  - N14-02 said the ratio was lower at round 12 in every start. In the 8 round-process starts where it rises, it was 1 at the first round with every count positive and ends just above 1, so the text says so.
  - N14-30 counted 14 PDF-page records; the tool reads 9 (all in R19).
  - "On paper, not in Lean" (N14-01) is in no record, so §3.4 gives it without quotation marks.
  - Where a fix's wording would have credited a list or a Lean result beyond its source (the ingredients Report 37 lists; what `any_beat` covers in the ledger; r - 2 as a lower bound), the text keeps to the source.

What N14 confirmed:
- both tools reproduce their committed logs;
- the register's counts (89 in the collection, 12 on joint-acquisition-frontier, 56 neither);
- `EveryRound.lean` has no `sorry`, admit or axiom declaration, and its log lists the standard three axioms.

## Audit N15: the joint audit and version 104 (Jan 1)
`N15.jsonl` holds 31 findings: 1 high, 8 medium, 22 low, on `joint-audit-20270101/` (the handoff audit), its check tools and the version 104 edits elsewhere. All are applied in version 106. The verdict holds in substance (each obligation has a published countermodel); several claims around it were overstated.
- **High (N15-01):** the audit said no least progress addition is known, citing `Audit46.no_weakest` as "four progress promises, none of them weakest". That theorem is about testable rules only, and relational-origin's REPORT-60 gives the weakest monotone promise for a fixed finite installation. The audit now says so; BACKFILL, STATE and WRITE-UP no longer call the four ways "incomparable" (N15-02).
- **Evidence roles:** "I rechecked the key ones" now says which: O1 (Lean) and O3 (own code); those for O2 and O4 are written proofs with native runs reported (N15-04). Wall.lean is credited with the readout algebra only (N15-05). The Lean `cross_law` is credited with the coefficient law behind the rule's first half only (N15-18). bv_decide's native evaluation is noted for hidden-return as for relational-origin (N15-20). The key-phrase part of the sources check is "reported, not part of the PASS" (N15-21).
- **The graph:** nine edges that were not dependencies are removed or drawn as another kind (restricts, refines, agrees, analogy), which the viewer lists apart from "Rests on" (N15-06). The silent-side result is a negative control, not a countermodel (N15-11). R9 bears on the join only by analogy, marked as a reading (N15-12).
- **Conditions restored:** the permanent equal-profile replacement of source and monitor (N15-07); "without the lower-partner checks", and which supplied orders give equal shares (N15-08); relational-origin's single model for O1 (N15-16); the two-sector control as a sufficient construction, not a necessary one (N15-17); the simple-graph conditions of the kernel criterion (N15-13); the seal (N15-14), fixed surplus and common comparison space (N15-15); the all-anticommuting chart as the cover's premise (N15-31); the height certificate's conditions (N15-24); EveryRound's scope (N15-27).
- **Labels and counts:** "derived" is shown as "derived under its supplied premises" (N15-09); the sharpness criterion's second half is not met in general (N15-03); the ledger reproduced the kernel totals first (N15-29); the handoff has 172 lines (N15-26); the single-port theorem is an iff form of a known point (N15-19).
- **Checks added:** the contact check now computes the cover proof's totals too (64 four-mark graphs, K6, the six-mark path and star; N15-10); the audit's quote check writes a committed log (N15-22); the quote tool's log calls "Fold in new commits" a request the main session records as typed (N15-23).
- **Paths:** home paths out of STATE's MacBook note and a scratch-path fragment out of N14-23 (N15-25).
- **Carried through:** the convergence insertions in five open-questions files now state their terms and evidence roles (N15-28).

What N15 confirmed: the quotes check, the sources check, the contact check and the Lean replay reproduce their logs; the bundle rebuilds byte-identically; the handoff's checksum, the 136 reader records on the twelve night pins, the 7,499 bundle files and the M-65 to M-83 quotes; the framework lane's M = 6, 9 result; the cover's totals (by its own code); the 13, 17 and 20 deadlines equal the classical search-with-lies bound for 4,608 objects; nothing stipulates a physical reference, scheduler, probability or Hilbert geometry as derived.

## Audit N16: the dawn round (Jan 1)
`N16.jsonl` holds 26 findings: 4 high, 10 medium, 12 low, on `BACKFILL-20261231.md` section 9, the joint audit's section 6, its replies table and its Jan 1 graph nodes, read from commit `8ce5c6301`. All are applied in version 107; section 9 and section 6 were rewritten.
- **High:** relational-origin's seven models separate four predicates at one fixed cut (advance, payment, reference, comparison; two implications hold by definition; no measure), not the handoff's four obligations (N16-01). Paper 13's "no dimension-independent testing depth" concerns word tests, and a finite global test exists; it is about composing contact words, not supplies (N16-02). Obl-language says no new primitive is needed for what the lift does, the opposite of how the audit used it (N16-03). The all-one chart (3,35,4,68) needs a supplied witness, fails at rank six and is no evidence of an act; the contact results reach the fixture through it only with supplied signed representatives and sums (N16-04).
- **Medium:** the lanes read each other before writing (N16-05); the battery is answered for the rank-eight cycle only (N16-06); the O1 row is a written bridge and a restatement, not a second proof made apart (N16-07); the arm-record clash keeps its conditions and is R22's reading (N16-08); the join paragraph weighs the compositions that do exist and Integration 21's wrong joint interface (N16-09); the presentation sign is one paper's construction (N16-10); the handoff message keeps the line that the transcript does not record who typed it (N16-11); the odd-ring sign lives in a supplied signed lift (N16-12); the hidden-return key quote keeps its condition (N16-13); the least-additions list keeps its conditions and adds step 282 (N16-14).
- **Low:** counts (14 Codex and 6 Claude pinned; 2,212 file versions; 03:13 UTC), the terminal-witness note is also on the branch, the replies table's rows, conditions on O2, O4, the bearings and the rank-one rule, "paper-intake", the D- edges drawn as agreements, Correspondences 09 not a reply, and a committed list of the dawn-window Drive files (`backfill-20261231/DAWN-DRIVE-FILES.tsv`) for the Drive comparison.

What N16 confirmed: the 43 dawn records the text cites match their sources; all 34 quotes in section 9 sit in the records they cite; the audit's quote check passes on a clean export; 435 records; all 20 dawn pins resolve; the arithmetic (the cycle's marks cancel; 8 of the 14 mixed patterns are rank one; the orbit sizes); no home paths, machine names, e-mail addresses or scratch paths in the audited files.

## Audit N17: the morning round (Jan 1)
`N17.jsonl` holds 28 findings: 2 high, 11 medium, 15 low, on `BACKFILL-20261231.md` section 10, the joint audit's section 6, its later-replies table, its morning graph nodes, STATE and the write-up, read from commit `ab6506d91`. All are applied in version 109; section 10 was rewritten.
- **High:** a quote from Observer Report 44 stopped one sentence early, so "two lift requests exclude each other" said the opposite of the source: any two can be met, and only the triple 4, 32, 36 clashes (N17-01). Section K's row K5 is about the rank-eight square only; on PairFold, with residents even, the lifts are unit involutions that do not commute (row K8), so the result was stated for every fixture (N17-02).
- **Medium:** four lanes, not two, answer the 05:02 UTC handoff (N17-03); "on a bypassable route" kept in STATE, the write-up and the graph (N17-04); a quote cut mid-phrase (N17-05); the conditions of step 290, step 294, the reversible-device result, Lincoln's round 48, the quarter turn and the one-port rule (N17-06 to N17-08, N17-10 to N17-12); reader R27's reading marked as a reading (N17-09); four lines already revised by their own lanes minutes before version 108 (N17-13).
- **Low:** the O2 countermodels' boundaries, "that result", the older-partner setting, E6's parts, the Drive-folder line, two uncited Drive statements (now M-100, M-101), the Drive-list checksum count, the replies table's roles and a missing row for the joint lane, attributions in STATE and the write-up, step 298's record and supplies, "this premise", the ledger entry's peer-head field (renamed; the heads actually read are now listed), and Report 44's qualification of K5 (N17-14 to N17-28).

What N17 confirmed: all 227 morning records sit at their cited lines; all 284 quotes in the backfill page and all 103 in the audit pass; 1,255 file versions (recounted from the git diffs); 57 nodes and 53 edges at `ab6506d91`; `build_dag.py` reproduces its outputs byte for byte; the six Drive notes and the two index files match the committed checksums; the M-99 line keeps who typed it unrecorded; nothing presents a physical reference, scheduler, probability or Hilbert geometry as derived; no agreement between lanes is called independent. It did not check the MacBook-only user messages or rerun Lean, scripts or native runs.

## Audit N18: the midday round and the N17 fixes (Jan 1)
`N18.jsonl` holds 22 findings: 1 high, 6 medium, 15 low, on `BACKFILL-20261231.md` sections 9 to 11, the joint audit's sections 1, 5 and 6, its replies tables, the graph's "MD-" nodes, STATE and the write-up, read from commit `1522167eb`. Applied in version 110, section 11 rewritten; parts of N18-02, N18-03, N18-05, N18-13 and N18-16 were applied only in part and are completed in version 111 (audit N19).
- **High:** the entropy lane's "No choice of waiting times makes every reusable cell fair" was stated for any record of fixed size; it holds on the supplied 512-phase tape, whose exit cells carry charges of −20 and +20 per lap, for a kept record that updates itself on every tick and decodes the display, and an outside advance defeats it (N18-01).
- **Medium:** ten of the twelve midday heads moved before version 109 was committed, and four revised lines the fold-in quoted (N18-02); steps 302 and 306 hold in the framework lane's growing register, for a supplied rule, against any order inside a round's levels (N18-03); section 1's O4 line joined two demands and stated a reader's reading as the audit's (N18-04); the parity marker needs two holds on a prepared chart, and the multiplicity line is one three-role model's (N18-05); the arity result is one extremal family's (N18-06); the O2 results keep their conditions (N18-07).
- **Low:** the count of coordinating notes and heads; the ledger's seven later commits and its third read head; the F5 correction's wording and its source in the ledger's own section H; the odd-ring conditions made the same everywhere; the round-48 and Ellis prices kept apart; "some lanes"; the ledger's section K conclusion (M-107); the one-port condition; the supplies behind "one act or two"; the atlas branch (pushed after version 109); the referents of two quotes; the choice node's conditions and records; and M-106's stated purpose (N18-08 to N18-22).

What N18 confirmed: 535 file versions and 133 records; the graph's 63 nodes and 59 edges and byte-identical outputs; all quotes in the audit, the releases and the midday records; the ledger entry's heads, claims and checksums; the ledger rows mapped by the entry unchanged at all later heads; the pins of the deep pass by two lanes; no Drive file between 13:41 and 18:53 UTC; most N17 fixes applied faithfully. It did not check the MacBook and Drive copies behind M-99 to M-101, the material after the midday pins beyond commit messages, or any Lean, `.obl` or lane scripts.

## Audit N19: the afternoon round, the N18 fixes and the novelty section (Jan 1)
`N19.jsonl` holds 35 findings: 1 high, 10 medium, 24 low, on `BACKFILL-20261231.md` sections 10 to 12, the joint audit's sections 1, 5, 6, 7 and 8, its replies tables, the graph's "AF-" nodes, STATE and the write-up, read from commit `4feba4350`. Applied in version 111, except parts of N19-01, N19-05, N19-06, N19-13 and N19-17, completed in version 112 (audit N20), and part of N19-02 (the backfill's Paper 15 line and node AF-kept15), completed in version 113 (audit N21).
- **High:** "Every rule that fixes the experienced share reads the makers' pasts" held only for the supplied order rules of steps 302 to 314 in the framework lane's growing register; chance is the other way, on a fixed net no rule is needed, and the lane now asks which class of things an experience reads (N19-01).
- **Medium:** paper 15's sufficient condition stated as necessary, and its alternative (a matched reference) dropped (N19-02); H-all without "both orders as two acts" (N19-03); the round-48 correction applied in one place and contradicted in another, without "given that a thing says who was first" (N19-04); the section 14 episode's record and items (N19-05); the squares condition on the Lincoln results (N19-06); steps 310 and 314 kept apart (N19-07); Integration 25's 28 labels are for label-dependent tests (N19-08); and three novelty rows: the colouring mechanism (a clique of 88), the secret-sharing scope (silence only), and the closing line (N19-09 to N19-11).
- **Low:** closer and earlier citations for the which-way and odd-ring rows (Wootters and Zurek 1979; Scully, Englert and Walther 1991; Scully and Drühl 1982; König 1936); the reversible row as an analogy; the count of cited works and section 7's line; the day's fifth coordinating note; the entropy flag's setting; J10's scope; R37-21 filed under O3; the five second-hand lines; the section 12 Limits and what was already revised before its commit; the Ellis line; the 683 file versions described; the afternoon rows' roles; the join quote (R38-20); the one-port wording; step 302's window (round 9 or 10); M-106's limiting sentences; step 294's one-pair limit; the integrative morning row; Common_10's midday run; the STATE and write-up wordings made the same; three record notes; and the README's N18 line (N19-12 to N19-35).

What N19 confirmed: `build_dag.py` and `finalize.py` reproduce their outputs byte for byte (68 nodes, 64 edges); all 146 cited records and all quotes in the backfill page and the audit pass; 683 file versions recount (976 raw, less the framework copies); the nine mapped ledger rows are identical at every head up to `4e55549d9`; all ten DOIs of section 8 resolve exactly; no agreement between lanes is called independent, and nothing presents a physical reference, scheduler, probability or Hilbert geometry as derived. It did not check the Drive claim, rerun any Lean, `.obl` or lane script, or read the full texts of the cited papers.

## Audit N20: the evening round and the N19 fixes (Jan 1)
`N20.jsonl` holds 20 findings: 1 high, 6 medium, 13 low, on `BACKFILL-20261231.md` sections 11 to 13, the joint audit's sections 1, 3, 6 and 8, its replies tables, the graph's "EV-" and "AF-" nodes, STATE and the write-up, read from commit `f08494e92`. Applied in version 112.
- **High:** section 13's reading of the join did not fit its cases: none of the three clashes it listed set a kept record or enforced balance against a read of the sign, the entropy results were about credits and the measure crossing, and "O4 is in none" contradicted the records' own tags; a custody guard blocking a sign mixer cut against "source identity composes additively" (N20-01). The reading is now a list of single-model cases.
- **Medium:** readings given as findings in the write-up, the audit and a graph node (N20-02); lines revised by their lanes before the commit, now listed in section 13's Limits (N20-03); the Correspondences 16 quote completed, with its conditions (N20-04); Observer 45's sign computation needs supplied settings and orientation (N20-05); the PairFold row's lane and three missing rows (N20-06); section 1's O4 line now names chance (N20-10).
- **Low:** row roles and node statuses; evidence roles in two nodes; the least gap's exactness condition; the counts of lanes that read the deep pass; N19 fixes applied only in part; the Limits count and clock; the 1,606 versions described; Origin 76 and 77 filed under O2 with the criterion's "other" and "at the start"; the selector's direction and setting; the entropy and 512-phase settings; the write-up's correction markers; the novelty section's closing line and two full titles; the Finster sentence (N20-07 to N20-20).

What N20 confirmed: all 217 evening records and all quotes in the backfill page and the audit pass; 1,606 file versions recount; the branch counts; `build_dag.py` and `finalize.py` reproduce their outputs; the ledger's nine changes and its four read heads; all fifteen works of section 8 are in OpenAlex with the stated venues, years and DOIs; no agreement is called independent, no agent-written line is presented as Billy's typed words, and nothing presents a physical reference, scheduler, probability or Hilbert geometry as derived. It did not check the Drive records M-108 to M-110, rerun any Lean, `.obl` or lane script, or read the cited papers' full texts.

## Audit N21: the late-evening round and the N20 fixes (Jan 1)
`N21.jsonl` holds 22 findings: 2 high, 8 medium, 12 low, on `BACKFILL-20261231.md` sections 11 to 14, the joint audit's sections 1, 3 and 6, its replies tables, the graph's "LT-", "EV-" and "AF-" nodes, STATE and the write-up, read from commit `6f47143a1`. Applied in version 113.
- **High:** section 14 cited R48-14 (a prescribed chain needs only b bits) where R48-12 (record growth under synchronized composition) was meant (N21-01); and its list of supplies that do not compose again counted three results that their own readers call analogies outside the four obligations (N21-02).
- **Medium:** conditions restored on the cases that add (N21-03); the square-only ledger row K5 stated for every fixture (N21-04); the obl-language scope applied to all four replies rows and the audit's section 6 (N21-05); the 20:58 coordinating note measures a different service (N21-06); one model's O2 result stated as a rule (N21-07); the Correspondences 16 row quote completed (N21-08); the LT-pinned node names its supplied balance demands (N21-09); "each thing of one depth once" is a supplied weight (N21-10).
- **Low:** wrong records cited, labels that did not match records, corrections reported but not made, the file-version count's method, the commit-stamp clock and the Drive listing time (N21-11 to N21-22).

What N21 confirmed: both quote checkers reproduce (3,150 record quotes, 180 audit quotes); `build_dag.py` and `finalize.py` rebuild their outputs byte for byte; 228 records cite the late heads (one cites the evening PairFold head on purpose); no moved lane was missed; the 1,582 count reproduces with rename detection; the two lanes that moved before the commit are named correctly; no agreement is called independent and no agent-written line is presented as Billy's words. It did not check the Drive claim, the 316 MB archive or any Lean, `.obl` or lane script.
