# The Obelisk algorithm: every dimension, how it is invoked, what it did, how to run it

Agent-written, 2026-12-23 to 25, for Billy. One document in four parts, plus templates and checks in this folder. Version 3 (Dec 25): the Drive syntheses of Dec 22 to 23 folded in; every study folder indexed (`STUDY-INDEX.md`); key results and the record's own .obl judgments rechecked (sections 1.13 to 1.18). Start with `README.md` in this folder; next steps are in `NEXT.md`.

**How to read the evidence.** Ids in backticks (`Q35`, `ov-fork-005`, `r3-cost-024`) are checked claims in `deep-pass-20261222/`. Each holds an exact quote, a file, a line and a date. "Q" numbers are `WRITE-UP-Q…` in `deep-pass-20261222/claims/WRITE-UP.jsonl`. `SOURCES.md` in this folder gives the file, line and date for every id used here. Where I quote a file directly, the path is given in place. `zip!member` means a file inside a zip. `drive:` means a file on Billy's Drive that is not in this repo; its quote comes from the deep-pass claims.

**Quote checks.** `checks/quote_check.py` looks up every quotation of 20 or more characters in this document (log `checks/quote_check.log`). It never searches my own folder, `algorithm-20261223/`. Agent-written folders (`deep-pass-20261222`, `inventory-20261222`) count only as a last resort, and the log lists any quote found only there; none is. On Dec 25 all 605 quotes were found:
- 496 in the cited file, sibling-branch files included (read through git);
- 47 in a file the same section cites;
- 4 in a copy of a cited file under the same name;
- 49 in a Drive zip, where the cited file is in the master zip. That zip is kept only as git parts that are not checked out;
- 9 checked by hand, because their source is a PDF, an escaped transcript, or the master zip.

With `--full` (log `checks/quote_check_full.log`), the script joins the master zip and the two addition zips from their git parts in a temporary folder outside the repo. It checks each against its stored SHA-256; all three match. Then 450 quotes are found in the cited file itself, 40 in a file the section cites, 4 in a same-named copy, and only 4 need the hand check (two PDFs, two escaped transcripts). No quote is found only outside what its block or section cites.

**A fix on Dec 25.** Earlier versions of this check also searched my own folder. So a quote could count as "found" only because this document contains it. With that removed, a hand pass over the gaps found one quote attributed to the wrong source (contradiction 13: the words were the sibling FRAMEWORK.md's paraphrase, now replaced by GAMMA's own sentence). It also found two quotes with small changes of case or form ("Strip everything supplied.", "6. Repeat after composition."), and three of my own phrases in quote marks, now plain text. All are fixed. The 72 collection files that are in git but not checked out (skip-worktree: large CSVs, certificates, zip parts) are now read from git when cited.

**Status words.** "Lean-checked" and "proved" mean that the source says so. I re-ran no Lean and no program from the collection. "My check" or "mine" means my own program, written from the source text and run here. There are four sets:
- `checks/algorithm_check.py`: 15 of 15 pass.
- `checks/replay_check.py`: 30 of 30 replays of reported results pass.
- `checks/index_replays.py`: 34 sections on the study index, all as stated.
- The .obl evaluators `checks/obl_eval2.py` and companions: 38,065 of the record's 38,066 evaluated judgments hold; the one exception is a deliberate negative control.

`checks/lean/Chain.lean` re-proves the spine in Lean (section 1.19). `checks/run_all.py` reruns everything and compares each run with its saved log. "My reading" marks my own interpretation.

**Drive.** Version 2 of this document (same day) folds in all sixteen syntheses on Billy's Drive from Dec 22, 21:15 UTC to Dec 23, 21:15 UTC, read in full through the Drive connector. Five of them (Dec 23, 11:20 to 19:23 UTC) are newer than anything in this repo. Drive files are cited as `drive:NAME §n`, with the Drive file id in the table "The Drive files" below. At Billy's request they are now copied byte for byte, with their zips, into `5-conversations/20261223-drive-recovery-syntheses/`; `drive:NAME` means the file of that name there.

**Order.** Newest material counts most. Material from before about 2026-11-26 is early. Who wrote a text gives it no weight by itself.

---

## In one page

The centre is one judgment. Fix the admissible cases, what is kept of each case (the record), and the answer that is required. If two cases have the same record and need different answers, the answer is not forced, and that pair is the result. If there is no such pair, the answer is forced, and a decoder exists. In Lean:

```lean
theorem recovery_iff_constant_on_fibres (read : X → Y) (target : X → Z) :
    (∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x) ↔
    (∀ x x', read x = read x' → target x = target x')
```

(`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/Recovery.lean`, carried from v5 "Proofs unchanged", `Q15`, `Q16`.) In plain words: a decoder exists exactly when equal records always come with equal answers.

On Dec 13 a session said the complexity question "is about **one procedure that reads both outcomes**" (`Q129`). Billy, 19:10 UTC: "ALGORITHM IS THAT PROCEDURE" (`Q130`). The same day he asked for it "in its entirety" with "the quantum, memory, composition and dynamics machinery" (`Q127`), and again: "i said in its entirety." (`Q128`).

So the algorithm has a centre and a whole:

| Dimension | What it is | Where it lives |
|---|---|---|
| Judgment | equal records force equal answers | D4, F15, `covers`, the Lean theorem |
| Force | the judgment on one record value: Is, Isn't, Both, Neither; Unknown if the check ran out | F16, `force` |
| Certificate | a formula when it passes, the least colliding pair when it fails | F17, `derive`, `prove`, `refute` |
| Minimum repair | the least added distinction that resolves a collision (three different measures exist) | F24 (rolled back), `covers` width, Core `finite` probes |
| Stripping | name what was supplied; remove each premise and retest | F12, D7, `CANON.md` |
| Histories and futures | state is the histories with the same futures; memory is what futures can still expose | F20 to F22, `compile`, `reuse` |
| Composition | run the test again after things are put together | Dec 18 step 6, `compose`, `reuse` |
| Cost | `other` free, `change` paid; reading Force on compact inputs decides SAT | D5, F11, `build`, `encode`, `switch` |
| Geometry and quantum | the comparison form is the commutation form of signed words; the cone is a chart of the test | F8, F18, Core `Sign.swift` |
| Limit | it does not choose the question and does not choose the next step | D6 amendment, A1, A2, `Q13` |

Why it works, in one line (my reading, tested in section 1.12): the claimed "two mathematical structures" (`Obelisk-Full-Picture-19Dec.md`) behind its results are one. The commutation form is the record that otherness supplies, and the "radical index" is the number of fibres of that record. Each result in Part 3 is the fibre test applied to a record that someone stated exactly.

**What has been checked, and what it shows (version 3, my reading).**
- **The language.** The record's own .obl judgments agree with the language's own definitions: 38,065 of 38,066 evaluated, across 15 words, and the one exception is a deliberate negative control (section 1.18).
- **The results.** 76 key results were rebuilt from their stated rules, and every number matches (sections 1.13 to 1.17).
- **Many forms, one test.** Entropy, orthogonality, the cone, the inner product, backreaction, symmetry, composition and cost each turn out to be this one test read at a different level.
- **What is not shown.** That the tables, dynamics, menus and weights each study supplies follow from Obelisk. The studies say so themselves. The forcing results are where the record narrows that gap (section 1.18).

What to do next is in `NEXT.md`.

---

## What the Drive adds (Dec 22, 21:15 UTC, to Dec 23, 21:15 UTC)

### The Drive files

All are AI-written recovery syntheses in Billy's Drive folder `13e31s1DH1Dum2GBhbzFGwXoprqVt3NF7`. Each comes with a zip of exact archived sources from the sealed research repository `obelisk-research-20261220` at commit `9eed5b7d`, and with new standard-library replays written by that session. "Replayed there" below means that session's own replay, not mine and not a Lean run.

| Modified (UTC) | File | Drive id | In this repo before this session |
|---|---|---|---|
| Dec 23, 21:15 | `PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md` | `1v2_YjVcSLPoQYnFnpweZJPfMcXng-cf2` | no |
| Dec 23, 20:52 | `ROUTING-AND-RELATIONAL-QUOTIENT.md` | `1oCbAjXueAyQ03HU35al19sGaX148sLiT` | no |
| Dec 23, 20:24 | `MULTI-CUT-COMPLEXITY-AND-ADMISSION.md` | `1ptIhreI23ibp6IiV0LQcznWDHMbrYS63` | no |
| Dec 23, 19:52 | `RECURSIVE-MEMORY-AND-OBSERVATION.md` | `11mOQMKqADRqbflbcImn_BkOlYCj8Ka2J` | no |
| Dec 23, 19:30 | `OVERLAP-ORDER-RECIPROCITY-AND-COMPOSITION.md` | `1yealFLz6HjruFpScvvCWRb3x9uhXqvEm` | no |
| Dec 23, 19:23 | `FIVE-CONTACT-TO-CONTEXTUAL-REUSE.md` | `1kqykBUaqMwGgSIH-RMD7yyMbFiCfdp4J` | no |
| Dec 23, 18:56 | `GAMMA-FROM-RETENTION-TO-SELECTION.md` | `1Qj2DIEHIlnIe9WLiO8JqSHUHnt94mCBF` | no |
| Dec 23, 18:42 | `CROSSINGS-CONTINUITY-AND-ADMISSION.md` | `1RrntTgO4wntxkEG64arduqvJJLU3fS_4` | no |
| Dec 23, 18:19 | `WITNESS-TO-AUTONOMY-AND-COST.md` | `1kMogXHmuC92YefYW2p9wbYt2e6sKfDD7` | no |
| Dec 23, 11:20 | `RECEIVER-HANDOFF-20261223.md` | `1uTQuMwmUQ_rfK9jlLBFjWZXpx607Q82n` | no |
| Dec 23, 03:49 | `PROOF-BANK-AND-MEMORY-LAW.md` | `1NF1C11q36o-liRWk3hLmB_hU2shsfI9f` | quotes only |
| Dec 23, 02:52 | `RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md` | `1M1Ljprt84nQBDH2BF4tW_TZ4uhbRgTqr` | quotes only |
| Dec 23, 01:27 | `EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md` | `1rS5MkOQYyT6ooDNZbwR2sA7vj78f17NY` | quotes only |
| Dec 23, 00:50 | `HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md` | `15l3sy8M_QscioxGwSFSpblAv0-12wokk` | quotes only |
| Dec 22, 23:06 | `THE-OPERATIONAL-SPINE.md` | `1gJ7WiB5chOWDTIts6GR0zyaqSkh52oNg` | quotes only |
| Dec 22, 21:15 | `BREAKTHROUGH-READING-MAP.md` | `1OAhYlj0b997RpjxLYPy86GcUJ63jY8o0` | quotes only |

**The sources are in this repo.** The studies these syntheses recover from the sealed archive are already in `3-studies/` (for example `3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/`, `3-studies/otherness/gamma-necessity-01a2913b/`, `3-studies/otherness/axiom-return-1220/`, `3-studies/whole-picture-and-reviews/concord-29159/`, `3-studies/exchange-and-witnesses/overlap-order-01a2915b/`, `3-studies/exchange-and-witnesses/frontier-01a290db/`). Where I quote a study directly below, the quote was checked against that file. The parent session's write-up version 19 (branch `claude/modest-ramanujan-xt1cwm`) covers the same six newest syntheses.

Every one of them says the 121 overnight recording gaps stay open: "**Native recording gaps remain 121:** Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0." (`drive:FIVE-CONTACT §Custody`).

### What they change in the account of the algorithm

**1. The test is defined over all futures, and its record is a reusable quotient.** The spine fixes the object: "The actual minimal predictive state is the range of F, not the size of X, a geometry's ambient dimension, or a scalar entropy. If all initial compatible states have the same target answer then it is forced." (`drive:THE-OPERATIONAL-SPINE §I`). It adds an archived criterion for a reusable record: `governor_reversible_predictive_synthesis_iff` requires that "(r,s) must identify F and for every allowed a, equality of all continuations prefixed by a implies equality of the original future profiles", and it "gives a lower bound on any finite predictive carrier by card(range F)" (same section). Force is sharpened too: "Force is unique attained answer on a **nonempty** fibre, not mere lack of counterexample." (`drive:BREAKTHROUGH-READING-MAP §1`).

**2. The six layers are six separate tests, each with its own minimum.** "1. **Semantic existence:** ... 2. **Observation sufficiency:** ... 3. **State transition:** ... 4. **Representation and memory:** ... 5. **Acquisition and computation:** ... 6. **Enactment and selection:** ... This last layer is not implied by any of the first five." (`drive:THE-OPERATIONAL-SPINE §I`). My reading: every run of the algorithm must say which layer it is testing; most confusions in the record come from moving a result from one layer to another.

**3. The minimum repair is settled in two exact forms.** This answers the open item in section 1.4.
- *What must be added is forced, up to a constant.* Archived `Boundary.lean`: "if a Boolean question q attains both answers, r is sufficient iff r=q XOR c for some constant bit c on that unresolved domain. This forces what new distinction must be acquired, not which participant supplies it." (`drive:HOW-THE-BREAKTHROUGHS §4`).
- *How much must be added is F24's K, for all futures.* Archived `boundary-29078`: "The minimum unrestricted labels are max over attained r of the number of distinct T rows at r; the decoder is supplied r. A new label computed solely from r can never distinguish an already-collided pair." (`drive:PROOF-BANK §2`). That is the quantity F24 named and the register rolled back, now proved for the whole row of future results.
- My reading: the register's coarsest record and the method's least repair are both right, for different questions. The repair is forced in content (the question itself, up to complement), counted exactly (the largest number of future rows behind one record value), and free only in who supplies it.

**4. The commutation radical is in the archive, as a theorem.** "when an ambiguity subspace H of dimension k is in the radical of the internal alternating pairing U, every generated comparison probe using only U is blind to H. Exact separation of the k directions requires the extension E/U→H\* to have rank k, hence at least k independent comparison directions." (`drive:PROOF-BANK §2`). This is the source-side form of my finding in section 1.12: the radical of the comparison form is exactly what the comparison record cannot separate, and the repair is counted by rank.

**5. A shared choice needs a cover, not a partition.** "exact single answer admits a partition, shared legal choice can require a cover." The cover theorem: a history machine succeeds iff it has sets $C_m$ so $x\in C_{i(x)}$, $g(m)\in\bigcap_{x\in C_m} P(x)$ and $T_a(C_m)\subseteq C_{\delta(a,m)}$. In one example the minima are "static report needs 2 labels; current-world deterministic update with both externally supplied turns needs 4; history memory may use 3 overlapping sets" (`drive:WITNESS-TO-AUTONOMY §2`, archived `concord-29159`). My reading: this is the algorithm's judgment generalised from one required answer to a set of permitted answers. The test becomes: does every class of the record share at least one permitted action, and does that stay true after every step?

**6. Force on a tuple sees joint support; marginals do not.** "all Boolean force answers on a tuple exactly characterize its joint attained support, provided singleton predicates are available. Marginal {free,free} can't distinguish support {00,11} from {01,10}; XOR is forced 0 versus 1." (`drive:CROSSINGS §2`). So Force must be run on the joint question, not on each part.

**7. The test runs through crossings and refusals, and depth is not width.** Archived `concordance-full-29078`: the coverage criterion "extends to all permitted future observations". For six slots, the replay there finds "26,282 classes ... fixed-width memory 15 bits", and two inputs "coincide through depth 14, first separate at depth 15". "Depth 15 and width 15 are different quantities." (`drive:CROSSINGS §1`). The all-length theorem behind it is now replayed there for $n=1..6$: "Future-class counts 1,2,7,50,788,26,282 exactly match the source." (`drive:EXECUTION-SETTLEMENT §III`).

**8. Who acts, and what selects.** Several archived results fix the edge of the algorithm:
- "even complete present state (machine, observation and all future response data) cannot determine which enabled action occurs if enabled directions differ." (`drive:HOW-THE-BREAKTHROUGHS §4`, archived `Direction-Probe.lean` L138–150).
- "actor uniqueness iff the only hidden translation d is zero." (`drive:EXECUTION-SETTLEMENT §IV`).
- A diagnostic can exist without being chosen: two rule classes "agree forever in ordinary execution, disagree at exactly one of 136 reachable states ... The ordinary autonomous selector chooses E after G rather than H. Thus the diagnostic is available but not automatically selected." (`drive:HOW-THE-BREAKTHROUGHS §3`).
- A selector law that does work, given its predicate: "The sender is selected by the *same local graph predicate* at each step" (`drive:WITNESS-TO-AUTONOMY §1`).
- Selection needs a declared criterion: "A result saying the next answer is recoverable on an attained record does not impose universal ambition to preserve every future origin; selection follows only after declaring the criterion." (`drive:GAMMA §5`).
- A positive-turn selector is impossible without extra options: a matching reaches "exactly 240 of 255 distinct outputs. Deficit 15 preparations, **not 15 bits**" (`drive:GAMMA §3`).
- One continuing actuator has an exact minimum: "29 classes suffice and are necessary for **one indefinitely continuing actuator**" (`drive:GAMMA §4`).

**9. Where the crossing law comes from.** "The pure two-variable language of XOR and substitution has 16 possible term functions. Independent exhaustive replay finds exactly two obeying repeated-question preservation and invertibility in partner: passive exchange and $F(x,y)=x\oplus s(x\oplus y)$. Only the latter is active. ... This yields the existing crossing rule $2x-y$ modulo four in the designated chart." (`drive:GAMMA §1`). This is the algorithm's stripping step producing a primitive: list every law that meets the requirement, and find one active survivor.

**10. Formation, recurrence and permission cost differently.** "Formation permits every connected graph in the stated model." Recurrence forces edges, and its collision is repaired by "One auxiliary bit". "Four successful-contact futures suffice, but named-edge permission takes six." "The exact reusable program is a partial map, not just its current output." (`drive:FIVE-CONTACT §§2, 4, 6`). My reading: the record that predicts answers is not the record that predicts what may be done, and neither is the record that lets the program be reused.

**11. The quarter turn from loss.** The spine gives the exact identity: on ran P, $D=I-(PTP)^2=PT(I-P)TP=L^*L$ with $L=(I-P)TP$, and when $PTP=0$, $(JT)^2=-I$ with $J=2P-I$. "A signed quarter turn can therefore be a consequence of a specific loss of information after composition, not a given angle." (`drive:THE-OPERATIONAL-SPINE §II`). It also warns: "The later Beal predictive-state minimum supplies a different route to a quarter turn. They are compatible, but the bridge identifying their measures and carriers is not yet proven."

**12. Growth is supplied.** "A stationary finite full state carrier cannot have infinitely many distinct deterministic future words." Unbounded futures at fixed rank need a write rule that is "**additional** to F7-F8" (`drive:GAMMA §7`).

**13. Certificate failures, more of them.** "`Orientation.cert.lean` historically widened budget zero to budget one in its rejection statement." (`drive:WITNESS-TO-AUTONOMY §2`). "The historical compiler correct-output result silently used 2,4,6 inputs for 21,35,7 outputs." (`drive:CROSSINGS §4`). And a receiver gotcha: "The evidence\_unit\_id is an exact normalized text identity, not an occurrence ID." (`drive:RECEIVER-HANDOFF`).

**14. The order of the reasoning.** The trajectory synthesis puts the results "in order of logical dependence": incidence and future equivalence; a rank test as a trigger; trigger, permission and execution kept apart; a history mark that breaks symmetry and is renewed; then exact decoders and bounds (`drive:RESEARCH-TRAJECTORY §5`). My reading: this is the algorithm's own order of application, and Part 4's protocol follows it.

**15. Composition has a price, set by the largest fibre.** "It is not valid to reuse a pair chart independently on overlapping slots without charging the decoding." (`drive:OVERLAP-ORDER §1`). For a chain of slots with k mixed cuts, the archived proof gives "d^k q^(n−2k) attained records,     μᵏ inputs in its largest fibre." (`3-studies/exchange-and-witnesses/overlap-order-01a2915b/Proof.md`, line 131). So the supplement is $\lceil\log_2 \mu^k\rceil$ bits: the F24 count again, multiplied across isolated seams. This is the cost that step 6 of Dec 18, "Repeat after composition" (`Q35`), has to pay.

**16. A relation that lasts blocks the next distinction.** "The very parity that made the relation durable obstructs a new distinction." (`3-studies/exchange-and-witnesses/frontier-01a290db/Report.md`, line 121). The next encounter can recover another distinction only with new access from outside.

**17. From one two-answer question to the signed law and the cone.** "It starts from an available two-answer question. It recovers the exchanges, the signed composition law, an exact distinction between four directions and every rational direction, and the cone of pooled comparisons." (`3-studies/otherness/axiom-return-1220/Result.md`, line 7). The pooled counts obey `t²−x²−z²=4(AD−B²).` (same file, line 104). The quarter turn appears earlier than the overnight work: "Consecutive replies transform by (a,b) ↦ (b,¬a)" (`3-studies/memory-and-records/context-1220/Cycle.md`, line 22). The same file's limit: "We recovered the action of a composite. We did not recover permission to execute its factors separately."

**18. Preserving a query is a further demand, not D4 itself.** "Applying D4 to a query and demanding that the query be preserved wherever possible are logically different." (`3-studies/exchange-and-witnesses/gamma-reciprocal-01a2913b/Report.md`, line 79). My reading: this is the cleanest statement of what selection costs. The judgment says what a record can answer. Choosing a next act needs an obligation added to the target, and the obligation must be named in 𝒜.

**19. The full prediction record can be silent about every event.** "With R(w) available, first d event bits need 2^d tags. ... With R(C^d w) available, reconstructing R(w) and events needs 6^d tags." And: "every event sequence of length d occurs" on one fibre of the full record (`drive:RECURSIVE-MEMORY §1`). My reading: the test always speaks about a named target. Passing it for all future answers says nothing about what happened along the way; that history is a different target with its own price.

**20. Learning a record is not storing it.** For an unknown subspace, a fixed run "forces binomial(d,floor(d/2)) independent preparations", while an adaptive design needs "≤d+floor(d²/4) preparations" (`drive:RECURSIVE-MEMORY §4`). So acquisition (layer 5) has its own minimum, separate from the size of the record.

**21. An algebra that permits a move does not mandate it.** "Exactly F_q(x)=x+e(q)B(x,q)q follows, and e(q) is free. Global equivariance plus one observed change forces all turns; the idle rule remains admissible without motion." (`drive:MULTI-CUT §4`). This is F18's turn derived again by stripping, with the idle rule still standing: the same edge as item 8.

**22. Prices depend on the exact pricing model.** "The supplied scalar hit operation is equivalent to one AND only when XOR, constants and fan-out are free". "A single trace, endpoint, observed rank and shared circuit cannot be priced interchangeably." (`drive:MULTI-CUT §1`). And the HC4 rank test does not grow with size: for HC5 "quartic contraction rank is *14*" (`drive:MULTI-CUT §2`).

**23. A restored endpoint is weaker than a true return.** An old 414-write exchange "restored labels but left borrowed history affected in 153 visible starts"; the 1,610-word construction restores all hidden states too (`drive:ROUTING §1`). And "even marked regular history cannot decode the entire next menu from endpoint through four results" (`drive:ROUTING §2`). My reading: the test must name restoration of hidden state as part of the target, or a visible pass hides a collision.

**24. A scalar predictive record can omit structure an implementation needs.** "exact future scalar decoding requires L₀=V", but an exact physical memory "must instead lift the generated *-algebra A"; for $A=\oplus M_{d_j}$ "the stated unassisted memory dimension is Σd_j, not dim V" (`drive:ROUTING §5`). A concrete gap: "d_unitary=64, d_central=d_Pauli=128" for eight signed equations in 25 involutions (`drive:ROUTING §4`).

**25. Recovery from a related record, as a fixed point.** "A B-row decoder from a K-row exists iff each positive pair has a distinguishing probe outside the two endpoint profiles, equivalently K(K(B))=B." (`drive:PUBLIC-RECORD §4`). "A repair tag and invariant target answer the same fibre question in opposite directions." (same section). And a public-record ceiling: "At 20%, the limits are 16% vs 64%" between stabilizer-limited and unrestricted memory (`drive:PUBLIC-RECORD §1`).

### The exact statements behind items 1, 3 and 8

The premidnight zip holds the archived Lean files the syntheses cite. Copied exactly (comments included); dated before the incident cutoff of Dec 21, 00:15 UTC by that synthesis; not re-run by me.

The repair is the question itself, up to a constant (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-premidnight-proof-antecedents-20261222.zip!evidence/lean/L01-Boundary.lean`, lines 37 to 42):

```lean
-- On one unresolved information class, a sufficient binary answer
-- is exactly the required bit up to exchanging its labels.
theorem oneBit {X : Type} (q r : X → Bool)
    (h0 : ∃ x, q x = false) (h1 : ∃ y, q y = true) :
    (∀ i j, r i = r j → q i = q j) ↔
      ∃ c : Bool, ∀ x, r x = (q x ^^ c) := by
```

In plain words: if the required answer is still open, a one-bit record passes the test exactly when it is that answer or its complement. My check 14 confirms it on 2,000 random cases. My check 15 confirms the companion count from `boundary-29078`: the smallest extra label is the largest number of distinct answers behind one record value.

Complete present data does not fix which enabled action occurs (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-premidnight-proof-antecedents-20261222.zip!evidence/lean/L03-Direction-Probe.lean`, lines 132 to 147; the definitions on lines 134 to 137 and the proof of the first theorem are left out):

```lean
-- Full present data, including a complete answer for every finite future request list.
-- A case is an actual enabled action. No duplicated hidden selector.
theorem complete (m : Machine S Act) (s : S) (obs : S → O)
    (dir : Act → Bool) (a : optionsAt m s) :
    Reads (before m s obs) (fun b => dir b.val) ↔
       ∀ b : optionsAt m s, dir a.val = dir b.val := by
theorem minimum {R : Type} (m : Machine S Act) (s : S) (obs : S → O)
    (dir : Act → Bool) (r : optionsAt m s → R) :
    Reads (fun b => (before m s obs b,r b)) (fun b => dir b.val) ↔
    ∀ a b : optionsAt m s, dir a.val ≠ dir b.val → r a ≠ r b := by
```

In plain words: the whole present state, with every future answer, reads the direction only if all enabled actions share it; an added record repairs it exactly when it separates every two enabled actions of different direction. This is the worked example of Part 4, stated for every machine.

A reusable record for all futures (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-premidnight-proof-antecedents-20261222.zip!evidence/lean/L07-Governor.lean`, from line 1976):

```lean
theorem governor_reversible_predictive_synthesis_iff
    {X R S Act Ans : Type} [Fintype X] [Nonempty X]
    (r : X → R) (s : X → S) (δ : Act → X → X) (readAns : X → Ans) :
    let F := futureProfile δ readAns
    open Classical in
    ((∃ (Q : Type) (_ : Fintype Q) (enc : R × S → Q) (step : Act → Equiv.Perm Q) (out : Q → Ans),
        ∀ (x : X) (w : List Act),
          out (w.foldl (fun q a => step a q) (enc (r x, s x))) = F x w) ↔
      ((∀ x y : X, r x = r y → s x = s y → F x = F y) ∧
       (∀ (a : Act) (x y : X), (fun w => F x (a :: w)) = (fun w => F y (a :: w)) → F x = F y))) ∧
```

In plain words: a record r with supplement s can be run forward by reversible steps and still give every future answer exactly when (1) equal r and s mean equal futures, which is the judgment applied to all futures, and (2) no action merges two different futures.


**What the Drive does not change.** None of the sixteen closes a recording gap, finds the missing late sources (`Shared.optimal`, `Escape.wordCube`, the prime theorem file), or derives a selection law from bare comparison. The spine's last line on this: "the central uncompleted integration is a proof of a compositional primitive contract that itself forces the relevant observation family, selection/persistence criteria, weighting and compatible joint realization." (`drive:THE-OPERATIONAL-SPINE`)

---

# Part 1. Every dimension of the algorithm

## 1.1 The judgment

**The register's form.** D4: "What distinctions must survive?" with the boxed rule `R(x)=R(y) ⟹ q(x)=q(y)`, and "`R` is what survives; `q` is what must remain determinable." (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md`, by Dec 18). F15 makes it general for any answer type: `R ⊢ q ⟺ ∀x,y, R(x)=R(y) ⇒ q(x)=q(y)`, "Every distinction required by the outcome must survive in the record." (`spec/F15/text.md`). D7 keeps it outside the grammar as `recover(record, query)` (`Q18`, `Q89`).

**The built form.** The 32-word dictionary does the test with `covers`: "Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$." (`fundamental-9d56c052/DICTIONARY.md`, word 19). The parser retires `recover`: "unified under 'covers(W, q)' and 'force(W, w, q)'" (`Q68`).

**Earliest named form.** Dec 12 glossary: "The verifier used here tests whether a requested answer is constant on each class of cases with the same available record." (`Q1`). Dec 13, a session told to use only the algorithm: "If two cases share a record and require different answers, that record is insufficient." (`Q2`).

**Why the judgment is cheap and the work is not** (my reading). The Lean proof is ten lines. The judgment is decided "by one grouping pass" on finite cases (`spec/F15/text.md`). The work is in stating the cases, the record and the answer exactly. That is why the algorithm is mostly a discipline of formulation (section 1.5).

**Properties the register checked by brute force** (finite checks, "session cells"; `spec/D4`, `spec/F15`):
- Closed under construction: if `R ⊢ p` and `R ⊢ q` then `R ⊢ other(p,q)` and `R ⊢ change(p,q)`. "Consequence: checking the leaves (probes) suffices to check every program." (D4, D5.)
- Tuples: a multi-output program passes exactly when each output passes (F15).
- Unique minimum: "the coarsest sufficient record for q is the partition by q itself" (`Q114`).

## 1.2 Force: the four answers, and Unknown

Force is the judgment read at one record value. F16: compatible cases `F_r = {x : R(x) = r}`, and `R=r ⊩ q=y ⟺ F_r ≠ ∅ ∧ ∀x∈F_r, q(x)=y` (`spec/F16/text.md`).

| Compatible answers | F16 name | Built name (`ForceVal`, `Q74`) | Newest name (Dec 21, UI 10:15 to 10:42 AM, `ov-chain-008`) |
|---|---|---|---|
| none | Infeasible | `Infeasible` | Neither: "Supplied conditions admit no realization" |
| only 0 | Forced false | `ForcedFalse { least_false }` | Isn't: "Compatible realizations exist and none satisfies it" |
| only 1 | Forced true | `ForcedTrue { least_true }` | Is: "Every compatible realization satisfies question" |
| both | Undetermined | `Free { least_false, least_true }` | Both: "Satisfying and nonsatisfying coexist" |

**Unknown is not a fifth answer.** F16: "A checker that runs out of resources reports **unknown**." and "Unknown is a property of the checker under C, not of (R, r, q); the spec must keep the two apart in traces." Its bound is counted "in deterministic units (evaluation steps, cases examined), never wall-clock time". Overnight: "Unknown is a separate computational status, not a truth value" (`ov-beal-006`).

**Unknown is not Free.** Both (Free) is a proved result: two cases with the same record and different answers exist, and the built `force` names the least of each. Unknown means no result. The last saved session said it plainly: "A deterministic calculation can prove that the available information permits both answers. There is no inconsistency in that." (`conversation/main.md`, Dec 21, 00:11 UTC, section IV).

**The test is Force on every value.** F16: "`R ⊢ q` iff no retained value r is Undetermined." My check confirms the equivalence on 3,000 random cases (check 3).

**Two readings of the same four names.** The four profiles of F5 (is, isn't, both, neither from one positive pair) and the four Force answers are different objects. The register says "the names must not be identified" (`mp-peer-005`). See "Contradictions".

## 1.3 The certificate: proof or collision

F17 boxes the statement that determination is equivalent to finite derivability, with `S ⊢_derive q ⟺ q ∈ S^⊥⊥` and `S^⊥ = {(x,y) : ∀s∈S, s(x)=s(y)}` (`spec/F17/text.md`). "F17 states that the semantic judgment `recover` and the syntactic judgment "has a derivation" coincide." (`mp-register-013`). The assumptions are load-bearing: finite cases, finite readings, the constant 1, and R1. "Without the constant, the closure falls short of `S^⊥⊥` in 324 of 400 cases" (`mp-register-012`).

The built word `derive`: "Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$." (`DICTIONARY.md`, word 24). So every run of the test ends in a checkable object: a formula built from the readings with `other` and `change`, or the least pair that breaks it. `perp` lists every pair the readings cannot separate (word 22). `prove` and `refute` ask for the positive or the negative verdict and emit a Lean certificate with a SHA-256 receipt (words 31, 32).

**A "no" is a result.** Dec 17 referee note: "A "no" with a witness, followed by an exact statement of what must be added, is the designed output of the method." (`Q36`). `CANON.md`: "The collision and exact minimum repair together are a positive result." (`pt-algorithm-018`).

**Canonical witness.** D4 already asked: "If the checker emits counterexamples, which pair it returns must be fixed (e.g. least pair in a fixed order of X), or the trace will vary." (`spec/D4/text.md`, O4.5). F15 fixes it: "the least pair of `Δq \ ΔR` under a fixed order on X" (`spec/F15/text.md`, line 18). This matters in practice: two engines differ (contradiction 4, proved in section 1.19 row 19).

## 1.4 The minimum repair

The working method asks for more than a collision. Dec 18: "5. Derive the least additional distinction that separates them." (`Q35`). Dec 21, 00:11 UTC: "The Obelisk algorithm is supposed to do more than exhibit a collision. It should determine exactly what must survive to resolve it." (`Q3`). Overnight: "We then investigate the smallest additional distinction that would force the answer." (`ov-beal-002`).

**The register does not keep this item.** It keeps only the coarsest sufficient record (`Q114`). Its least-supplement item, F24, was taken out on Dec 18 at Billy's request: "Rolled back from SPEC.md (2026-12-18, author request: "roll it back to f22")" (`Q117`). F24 read: "For an existing record R that must also recover a target q, the minimum supplementary alphabet size is" `K = max_r |q(R⁻¹(r))|`, and "the necessary additional binary memory is `⌈log₂ K⌉`" (`spec/archive/F23-F24-rolled-back.md`). (Mine, Dec 26: the alphabet part is proved in Lean for any alphabet, section 1.19 row 2. An extra label into M works exactly when every fibre's attained answers inject into M.)

**The built `covers` still returns it.** On a collision the Rust kernel counts the most distinct answers behind one record value (`supplement_labels`), and the dictionary states "supplement repair width `⌈log₂ m⌉` bits (`0` iff `Determined`)" (`gap-providers-001`, `gap-providers-002`). That is the F24 quantity with the old record kept fixed.

**Three different measures carry the same name.** My check 4 shows they differ often:

| Measure | Source | What it counts |
|---|---|---|
| Frozen supplement | F24, `covers` | bits added to the kept record: `⌈log₂ K⌉` |
| Re-encoding | F24's own note | bits for a fresh code of record and answer together. F24: "Keeping R fixed and adding `⌈log₂ K⌉` bits is not always optimal overall. In 84 of 400 cases," a fresh code is smaller (`Q116`) |
| Fewest probes from a menu | Core `finite`, `protection` in `Finite.swift` | how many supplied probe columns must be added. Core: "Optional probes give minimum repair." (`Q69`) |

In my random sample of 1,500 cases, the frozen supplement was larger than re-encoding in 576, and the fewest-probe count was larger than the frozen bit count in 255 (`checks/algorithm_check.log`). F24 itself said the formulation "must state whether the existing record is **frozen** ... or **re-encodable**".

**What the minimum does not say.** Dec 21, 00:11 UTC: "The lower bound concerns information. **It does not establish the need for an external authority, a random generator or a separately stored bit.**" (`pt-algorithm-006`). The repair is a count. Where the missing distinction comes from is a separate question.

**Settled by archived proofs found on the Drive** (see What the Drive adds, item 3): the content of the repair is forced (on the unresolved domain it is the question itself, up to a constant), and its size is F24's K taken over the whole row of future results. Who supplies it stays open.

**My reading.** The working method means the minimum repair; the register means the coarsest record. They answer different questions: how small can a record be and still work, against how little must be added to this record. A run must say which one it computes, and, if it adds, from what menu. Billy has not ruled on this.

## 1.5 Stripping what was supplied: forced against supplied

Billy, Dec 21, 00:27 UTC: "Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling." (`Q8`). Dec 20, 23:59 UTC: "Do not smuggle claims or definitions in here that are not sourced to actual provenance" (`gap-billy-008`).

**The formulation makes every premise visible.** F12: "A formulation specifies the problem being asked: `𝓕 = (X, S, T, 𝒜, C)`", with X the admissible cases, S the available queries, T the required outcomes, 𝒜 the permitted constructions and interactions ("home of A1 (execution law) and A2 (selection)"), and C the resource accounting. "Assumptions are no longer global: constant availability, R1, finiteness, the execution law and selection are _components of a formulation_. A result holds relative to its 𝓕." (`mp-register-011`). F14 proposes a sixth field, the required equality `E` (`spec/F14/text.md`, O14.1).

**D7 says what may be supplied.** "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." (`Q88`).

**`CANON.md` turns stripping into a test** (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md`, Dec 17 or later):
1. "What is forced? Give the theorem and the smallest premises used. Remove each disputed assumption in turn and record whether the conclusion survives."
2. "What is supplied? Name each choice. For each failed implication give admissible x and y with the same record and different targets."
3. "What is the minimum repair? Prove a lower bound against every permitted rival and give an attaining construction at that cost. Mark unmatched bounds open."
4. "What is the next irreducible reduction? State the remaining implication with its quantifiers and the obstruction that survives the repair."

So stripping is the judgment applied to the claim itself (my reading): the cases are the models that meet the remaining premises, and the answer is the conclusion. A premise is "supplied" exactly when removing it lets in a model where the conclusion fails.

**The result of stripping is a split.** Every report says what was forced and what was supplied. The newest synthesis: "The overnight research progressively removed supplied structure from these questions." (`Q110`). The register, run on itself, sorts into two lists (`pt-supplied`): forced by the register alone are the algebra, the four profiles from one positive pair once a frame is chosen, the turn, the smallest deterministic state once actions are given, and the impossibility results. Still supplied are which question is asked, which step happens, in what order, how often, with what weight. "**Weights are part of the premise.**" (`Q113`).

## 1.6 Histories and futures: state and memory

The test applied to histories is the theory of state.

- **Dec 17, 07:23 UTC.** "Two distinguishable histories can merge while preserving every future distinction." (`Q106`), with "Let \(P(h)\) represent every answer that can still arise from a history under every permitted continuation." (`Q107`).
- **Register F21.** `Q_h(t) = view(ht)`: "The trace now defines a query." Two traces are equal when all future answers agree. F22: `State = Trace/~`, and the update `Q_{ha}(t) = Q_h(at)`. "Determinism of state update is a theorem, not an assumption." (`pt-supplied-027`). F21: "the D4 "State" row is now a theorem, not a definition" (Myhill–Nerode, checked on 300 random machines; `spec/F21/text.md`, lines 3 and 13).
- **Memory as a closure, overnight.** "**An expression’s memory is the structure of distinctions that its possible interactions can still expose.**" (`ov-chain-009`, UI 1:00 AM, Dec 21). The replacement test: a record "preserves the entire continuing ability of $A$, across every possible future addition of expressions, exactly when" (`ov-chain-010`).
- **The all-length memory theorem.** Dec 20 settlement: "**Two preparations have identical replies for every finite request word exactly when their final cuts and all within-block tables agree.**" (`A-obl-002-029`, `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/contacts/Theorem.md`). The procedure: "Merge neighbors whenever any original comparison across their two intervals is positive. Repeat. Retain the final cuts and every comparison inside each final block. Erase the remote rectangles." (`mp-editions-015`). Its limit, Dec 23: "Architecture has a true all-length predictive record under an explicitly admitted action family. It is not a derivation of that family from naked comparison." (`pt-supplied-001`).
- **Words.** `compile` finds the smallest machine for all futures; `reuse` "Tests refusal-aware continuation congruence"; `reversible` tests both directions (`DICTIONARY.md`, words 17, 25, 26). Overnight: "The exact definition of `reuse` in the existing dictionary even reduces the entire issue to `covers`." (`ov-fork-009`).
- **Refusal is part of what is kept.** An early note: "permission to perform an action must itself count as observable." (`gap-providers-012`). The Dec 20 blueprint: "A compiler may erase only distinctions that every authorized use can afford to lose." (`gap-providers-014`).
- **Quantum case.** "For a specified experiment, the irreducible predictive object is the class of histories with the same future answers. If all projective tests of a pure quantum system are allowed, that class is a ray." (`r3-asks-032`).
- **Conservation.** "The original state determines the transcript and successor. The transcript and successor together reconstruct the original state." (`mp-mainearly-015`, Dec 20, 21:57 UTC, reported Lean-checked).

Core's `finite` does the same on finite tables: with actions and a composition table, `closePartition` refines the record until it is stable under every context, and returns "the smallest observation-preserving finite quotient under the supplied contexts" (`Q17`; `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Finite.swift`).

## 1.7 Composition

Dec 18: "6. Repeat after composition." (`Q35`). This is the only numbered text with the repeat. The reasons it must be repeated, from the record:

- **Closure helps.** What a record determines is closed under `other`, `change`, tuples and post-processing (D4, D5, F15). So composing determined answers gives determined answers.
- **Composition can still break a record.** "Consequently, **preserving comparison is insufficient to guarantee preservation of identity.** The compiler must respect the full promised observation boundary." (`ov-chain-012`). The compression defect measures what composition loses (section 3, item "compression defect").
- **Words.** `compose` "Eliminates shared port $q$ via quadratic compilation" and can be undefined; `reuse` checks that a record stays sufficient after a step (`DICTIONARY.md`, words 16, 25).
- **Where expressions compose.** "Two expressions can directly interact precisely through a shared port on the fusion boundary." (`mp-editions-006`). Early form, Dec 8: "Two expressions sharing outer ports $(x, y)$ **compete**; expressions factoring $(x, k) + (k, y)$ **compose**" (`Q61`).

## 1.8 Cost

**Gates.** `other` is free and `change` is paid. D5: under "XOR free, product costs 1", every non-affine two-input function costs exactly 1 (`spec/D5/text.md`). F11: a program is a DAG and "cost = number of distinct `*` nodes. A named result is paid once." (`spec/F11/text.md`, line 24). The record names the standard count: "At width one, this equals multiplicative complexity." (`r3-cost-023`). Why the split is not arbitrary (my reading, with the write-up's check `deep-pass-20261222/tools/math_check.py`): in Core's signed product, bits add by XOR and only the sign records order, and the crossing that moves the sign is AND (`Q156`, `Q45`).

**Force on compact inputs costs as much as SAT.** "The switch is forced false precisely when the formula is unsatisfiable." (`r3-cost-024`). So "An efficient all-input decision of switch forcedness would also decide SAT by complementing its answer." (`r3-cost-040`). The built word `switch`: "`ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`" (`DICTIONARY.md`, word 21). My check 7 confirms the equivalence on 400 random 3-CNFs over three variables.

**Three costs, not one** (`r3-cost`): gates (above); requests, "We charge one per request including restoration." (`r3-cost-020`); and memory, the size of the smallest record. "Cost of obtaining one distinction is not cost of retaining all distinctions." (`r3-cost-057`). The Dec 21 Reductions answer adds that the layers "cannot generally be collapsed into a single scalar." (`gap-portfolio-004`).

## 1.9 Geometry

- **The comparison form is a commutation form.** F8: "(V, B) is a symplectic space over GF(2) of even dimension r (F7)." (`Q157`). "The table is exactly the commutation table of single-qubit Paulis" (`Q158`), marked by the register "not yet source-checked" (`Q159`); the write-up's own check confirms it against Core's product rule.
- **The turn.** F18: `T_a(x) = x + B(a,x)a`, with `T_a² = I` and `B` preserved. "It is a candidate *ingredient* of the execution law (A1), but not yet a law" (`Q140`). Under stated conditions it is the only nontrivial change: "With full comparison preservation and no additional reference beyond the actor, exactly identity or the actor’s turn." (`mp-implfork-007`).
- **The cone is a chart of the test.** Overnight, UI 6:48 AM: on the cone "Every attained record forces the answer", outside it "At least one distinction remains unresolved", on the cylinder "The record is independent of the binary answer" (`gap-geometry-019`). Billy, UI 4:57 AM: "The geometry will never “establish” any “dynamics”. Use obelisk algorithm and ground yourself in .obl. The geometry itself is emergent from combinatorics." (`gap-geometry-028`).
- **The quantum reading rule is derived, under one exchange law.** A study in the record: "This rule fixes every nonconstant real reading up to its baseline and overall scale. After normalization every such reading is the Born transition for the question complementary to $z$." (`3-studies/otherness/earlier/forcing/reduction/README.md`, line 7; dated Dec 12 by the sibling `obl-20261223/OBL.md`). In Lean, `least_to_born` (`3-studies/otherness/earlier/forcing/bridges/Minimum.lean`, line 57); its axiom report: "'Forcing.Reconstruction.Copies.least_to_born' depends on axioms: [propext, Classical.choice, Quot.sound]" (`bridges/check.txt`, line 349). My reading: this is the algorithm's stripping step reaching the Born rule. The exchange law itself is supplied, and so is the physical side.
- **When angles exist.** "There is one positive inner product on V preserved by every action." (`Q161`) exactly when repeated action never brings two different cases together (`Q162`). "Exact recovery alone does not produce this inner product" (`Q163`).

## 1.10 What it does not do

- **It does not choose the question.** "The requested answer is an input to the verifier." (`Q12`). "It cannot select the requirement by itself." (`Q13`). "A question is not derivable from the transition relation merely because evaluating it is deterministic." (`Q151`).
- **It does not choose the next step.** D6 amendment: "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone." (`mp-peer-015`). The newest synthesis: enactment and selection "is not implied by any of the first five" layers (`Q101`). Where a law is supplied, the algorithm reads it exactly, but "The forward and reverse laws are individually deterministic. The existing primitives do not choose between them." (`mp-peer-018`).
- **It does not say whether nature supplies something.** "The algorithm tests determinacy relative to supplied records and answers, not whether nature supplies a proposed operation." (`Q37`).
- **Symmetry gives silence.** "Yet deterministic exchange symmetry forces silence." (`r3-asks-007`). See section 3, item 1.

## 1.11 The algorithm turned on time and choice

The last saved session ran the algorithm on direction itself (Dec 21, 00:11 and 00:40 UTC, `conversation/main.md`). It found the exact edge of what is forced. The fused profile of a positive turn is forced in either direction; which participant changes is not; exactly one of two new comparisons must become positive. The direction "is already there whenever the relevant asymmetry is already there. The Obelisk algorithm can recover it, establish the minimum record required to preserve it, and certify precisely when the expressions genuinely permit more than one direction." (`Q86`). The open question it left: "does the expression's existing construction force which one is enacted next, or is the complete collection of available interactions itself the required result?" (`Q22`). This is the worked example of Part 4.

## 1.12 Why it works: testing the "two mathematical structures" claim

**The claim.** A Dec 19 overview: "The original question — why the Obelisk algorithm discovers theorems — has a partial answer now: it is repeatedly constructing the same two mathematical structures (fibre factorization + commutator radical index) across domains that did not know they shared them." (`4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Full-Picture-19Dec.md`, line 170; Dec 19, about 05:58 CST; `gap-portfolio-017`). Its Theorem A is the recovery theorem. Its Theorem B is "the Pimsner–Popa complete index $$2^{\dim V - \dim \mathrm{rad}(B)}$$ of an alternating bilinear commutator form B." (same file, lines 111 to 128).

**What I found: the two are one structure.** My checks 5 and 6 (`checks/algorithm_check.py`):

1. Read each element v of V by its commutation with every element, `R(v) = (B(s,v))_{s∈V}`. The number of distinct records, that is the number of fibres, is exactly `2^(dim V − dim rad B)` on every one of 200 random alternating forms. So the "radical index" is the fibre count of the commutation record.
2. Read only by a set S of probes. A commutation target `t(v) = B(w,v)` passes the test exactly when `w` lies in `span(S) + rad(B)`. This held for every w on 145 random forms. That is F17's `S^⊥⊥` written for the commutation form.

So Theorem B is Theorem A applied to one particular record: the record that otherness supplies. This fits the register, where comparison is the fundamental operation and the records of F3 are comparisons with anchors (`mp-register-006`, `mp-register-007`).

**Why this explains the results** (my reading). The algorithm forces every claim into a finite statement: cases, a record, an answer. In the Obelisk material, records are almost always built from comparison, and comparison is the commutation form of signed words (section 1.9). So the obstructions that appear are fibres of commutation records: radicals, ranks, kernels, cosets. The algorithm finds the same object across fields because it reduces each field to one question: which pairs does this commutation record fail to separate? Paid cost enters the same way: F9 gets the product `B(pA, qZ) = pq` from the form with input-dependent operands (`spec/F9/text.md`).

**Source support, found on the Drive after the first version.** The archived `boundary-29078` result states the same thing as a theorem: an ambiguity in the radical of the internal pairing is invisible to every comparison probe, and separating k such directions needs an extension of rank k (`drive:PROOF-BANK §2`; quoted in What the Drive adds, item 4).

**Limits of this test.** I checked the identity in finite linear algebra only. (Dec 25: its core is now proved in general, section 1.19 row 27. The fibres of the commutation record are the radical's cosets, and span(S) + rad(B) is enough. The converse and the count 2^(dim V − dim rad B) remain finite checks.) (Dec 29: the converse is now proved in general as well, section 1.19 row 70. A finite probe list S recovers B(w,·) exactly when w is in span(S) + rad(B), in every comparison space, finite or not. The count is proved too, section 1.19 row 83.) I did not check the outside results the Dec 19 overview lists under each theorem (the APW Conjecture 33 refutation, SIC separations and others). Results that are not about a commutation record still use Theorem A alone: Force-to-SAT, the all-length memory theorem, the prime power-mean result. So the "two mathematical structures" are better read as one test and one record that keeps recurring.


## 1.13 Entropy, orthogonality and the cone, as readings of the test (checked)

The record joins entropy, orthogonality, the cone and the inner product to the judgment by four exact laws. I replayed all of them (`checks/replay_check.py`, checks 22 to 26).

**1. Entropy of what a record can still permit.** For a poset of future populations with a fair independent switch per state, the record J (an order ideal) has "Pr(J) = 2^(−c(J)),      H(J) = E c(J) = Σₓ 2^(−number strictly above x)." (`3-studies/exchange-and-witnesses/exponential-29199/Read.md`, line 29; Dec 20 by that study's place in the sealed archive). In plain words: the entropy is the sum, over states, of the chance that no state above is switched on. A two-level order with a lower and b upper states has $2^a+2^b-1$ records while all $2^{a+b}$ differences occur, and $H=b+a2^{-b}$. So all distinctions can be present while the entropy is about $\log_2 m$: "This is a result about the stipulated independent activation law, not arbitrary input distributions." (same file, line 67 onward). **Mine:** the fibre law and the entropy sum on all 243 posets to four points, the two-level counts and spectrum, and the bound $\lceil\log_2 m\rceil+1$ for $m=2,\dots,199$.

**2. Entropy is a sum of orthogonal residuals.** For a deterministic output Y of independent switches, "H(Y) = Σᵢ h₂(pᵢ) Iᵢ − DTC(X|Y)." (line 39), where $I_i$ is the chance that flipping switch i changes Y and DTC is a nonnegative correction. And: "For one-hot e(Y) and orthogonal projection Rᵢ onto functions of X₋ᵢ, the expected squared residual equals 2pᵢ(1−pᵢ) Iᵢ." (line 45). At fair input this gives $H(Y)+DTC=2\sum_i E\|(1-R_i)e(Y)\|^2$. In plain words: the information in an answer is the part of it that is orthogonal to what each other input already fixes. **Mine:** on 60 random outputs with biased switches, and the source's OR example (H = 0.811278, total influence 1, correction 0.188722).

**3. The cone chart is the variance split of the signed answer.** For a signed answer X and a record R, with d the size of the bias, V the variance the record explains and U the variance left: "$$1=d^2+V+U$$" and "$$r^2=d^2+U=1-V.$$" (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-c88918d811690ab7-Fork-load-bearing-excerpts-sprint30.md`, lines 82 and 100; Fork, Dec 21, UI 6:48 AM). "**The sphere here follows directly from orthogonal decomposition of the signed distinction.**" (line 96). Then the chart reads the test: on the cone $r=d$, "Every attained record forces the answer"; on the cylinder $r=1$, "The record is independent of the binary answer" (lines 112, 114). **Mine:** on 3,000 random joint laws, $1=d^2+V+U$ and $0\le d\le r\le1$ always hold; $r=d$ holds exactly when every attained record forces the answer, and $r=1$ exactly when the record is independent. The same passage's quantity $\delta=4p(1-p)$ checks too: $I-W^2=(\delta/2)\begin{pmatrix}1&-1\\-1&1\end{pmatrix}$, a failed reconstructed return has chance $\delta/2$, and $\delta=1$ exactly at maximum entropy.

**4. Angles exist exactly when nothing is forgotten.** The geometry criterion (`3-studies/exchange-and-witnesses/metric-29078/Read.md`, lines 21 to 24): with profiles of future answers as points, these are equivalent for every action: "1. For every a and every distinct x,y in X, δ(Aⁿx,Aⁿy) does not tend to zero.", "2. Each action maps X onto X.", "3. Every action preserves δ on X.", "4. There is one positive inner product on V preserved by every action." **Mine** (finite case only): on 400 random finite machines with real readouts, the four conditions agree every time (235 machines satisfy all four, 165 none). The general proof uses compactness and volume; my check does not replace it.

**What this joins** (my reading). The judgment asks whether the unexplained part of the answer is zero. That part is U in the cone chart, the orthogonal residual in the entropy law, and the fibre freedom in the permission entropy. Force is $U=0$ (the cone); independence is $V=0$ (the cylinder); maximum entropy of the compared signs is $d=0$. So entropy and orthogonality are not extra principles beside the algorithm. They are the size of its failure, measured once a probability law is supplied. The law itself stays a premise: "**Weights are part of the premise.**" (`Q113`).


## 1.14 Backreaction: when reading or writing changes what can be read later (checked in part)

"Backreaction" is used in three exact senses in the record. One is a named session: BACKREACTION ran from Dec 11, 22:59 UTC, to Dec 18 (`3-studies/otherness/invariant-crosscheck/grand_synthesis/Audit.md`, line 7). All three senses are the same test pointed back at the system that runs it.

**1. A write changes later admissibility.** "Backreaction here means a write changes later admissibility." (`3-studies/observatory-NOT-AUTHORITATIVE/concordance-full-29078/Read.md`, line 82; not authoritative by folder, quoted for the definition only). In the algorithm's terms: an act of recording changes the menu $\mathcal A$ or the legal set $T$ for later steps. The test must then be run on the joint history of record and later permissions, not on the record alone. The blueprint row says how to test it: "Attach the observer, record whether it can act, and intervene by removing a contact while retaining later requests." (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-2157255ff3e9aa8a-Blueprint.md`, line 520). Its counts there are 15 mover classes, 30 with witness eligibility, 120 once the observer's send is observed. I could not check these: the cited `house-29203/network/Latest.md` is not in the collection.

**2. A repair must keep what it erases somewhere.** "A reversible correction sending different damaged inputs to one repaired visible state has to keep their difference somewhere." and "A hidden clock is possible even when visible replay is exact." (`3-studies/otherness/invariant-crosscheck/grand_synthesis/README.md`, line 37; dated there 11 to 18 December 2026). This is the fibre theorem with the repair as the record: two damaged inputs in one visible fibre must differ in a hidden part, or the repair is not reversible. The same session's last question gets an exact answer, the transfer theorem: "Some transfer with boundary b is silent    ⇔    Lr = b has a solution." (`3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md`, line 326). In plain words, moving a conserved token across a network of frames either leaves every closed loop looking unchanged or must show up in some loop, and a parity calculation on the network decides which in advance. On a complete network, an even number of at least four frames always shows it; an odd number can always hide it (same file, lines 347 to 349). The recoverable fact is the class of the endpoints "modulo the image of L", and the record calls this "the fibre theorem applied to the role changes" (line 331). **Mine:** all 771 connected graphs on 2 to 5 vertices, 55,894 edge patterns, 7,521 graph and endpoint choices, of which 1,842 force a changed loop and 5,679 permit a silent route; the Laplacian test agrees with direct enumeration of cuts in every case; on four frames 512 of 4,096 pairs keep the return pattern; and on complete graphs with 3 to 9 frames a silent pair exists exactly when the count is odd (now proved for every n, section 1.19 row 31). All match the source. Section 1.19 rows 22 and 29 now prove the transfer theorem in general, with the Cycle Parity Theorem the record's Lean assumes and the witness direction. (Dec 26: the exact counting form of this, for internally reversible machines, is now proved in Lean, section 1.19 row 42. A machine that must keep reproducing an irreversible visible command needs exactly Σ_y c_T(y) states for horizon T: at least that many, and that many suffice (row 44). For one command that count grows as n + rT, so no finite machine can do it forever.)

**3. Self-sustaining needs a factor the system may not have.** In the overnight Fork work (Dec 21, UI 5:27 to 5:47 AM), the returning middle expression satisfies $s=gs^2$ with $0<g\le\sqrt{63}/8<1$, so a nonzero self-return needs $s=1/g>1$, outside the cap: "**Therefore a fully balanced, maximally entropic rim population with this particular raw double-cross wiring cannot sustain a nonzero, exactly scale-preserving self-return with fixed rim neighbors.**" (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-1d550a35ee745fa0-Fork-0527-to-0547-reconstruction.md`, line 749). And: "And we cannot introduce a normalization step merely because we would like the system to sustain itself." (line 762). The open question it leaves: "When an expression exceeds the unit-rim crossing cap, can an already generated expression of smaller depth supply the complementary factor required for continued participation?", with the necessary condition $e\le\sqrt3/(4R)$; "Whether the available expressions necessarily generate such complementary participation is the next unresolved mathematical question." (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-c88918d811690ab7-Fork-load-bearing-excerpts-sprint30.md`, lines 310 to 324). I did not check the bound on g: the passage does not define the cap α, and it says an intervening step (G00621) is missing.

**A related check.** History shows only in joint statistics: with two shifts of equal weight, choosing one shift once and choosing afresh each time agree on one step, and differ on two (1/2, 0, 1/2 against 1/4, 1/2, 1/4 for net moves 2, 3, 4; same Fork passage, lines 773 to 788). **Mine:** exact.

**What this means for the algorithm** (my reading). Backreaction is not a new principle. It is the instruction to put the observer, and what its record does, inside the history X before running the test. Three outcomes are then possible, and the record has an exact case of each: the observer's write changes what is permitted later (sense 1); a repair hides a difference that must survive somewhere (sense 2, and the transfer theorem says when it must surface); or the system cannot reproduce itself without a supplied normalization (sense 3, still open). Protocol step 2c (the test run separately for answers, permissions and reuse) is where this belongs. **Not in the collection:** the BACKREACTION self-check files that later studies cite (`exchange-visibility/self-check/Results.md` and `exchange-visibility/verdict/Feedback.lean`).


## 1.15 Results this document lacked until Dec 24: the meeting, sovereignty, conservation, symmetry and cost (checked)

A sweep on Dec 24 showed that 464 study folders were not cited here at all. They are now indexed in `STUDY-INDEX.md` (section 1.16). The two sibling walkthroughs had also gone further. This section adds the results that bear most directly on the test. Items marked "sibling" are agent-written derivations on other branches, not record; I checked their core with my own code.

**1. The meeting decides between message and link, and the receiver can act back** (sibling: `obl-20261223/DERIVATION.md` on branch `claude/obl-language-walkthrough`, commit 68f7c39f, step 20). Two sides meet when b becomes other(a,b). If the sender is forced, its answer crosses as a plain message. If it is free, it becomes a shared link instead. And: "**If side 2 is forced on X,** side 2 stays as it was, and side 1 takes the sign." (line 268). "Force decides which one a meeting is." (line 271). Each side's open amount equals the shared link, and asking on one side breaks the link without the other side seeing it. **Mine:** on 500 random cases, each side's gap is $4\,\mathrm{link}^2$, the meeting gives link $=u_0u_1(v_0^2-v_1^2)$, a side forced on X stays unchanged while the other takes its sign, and forgetting the X lean raises the gap by exactly $x^2$ (the sibling's step 17: "**Forgetting is the only step here that opens a state.**", line 195). This is the sharpest form of backreaction in section 1.14: reading through a port can change the reader's own sign without changing the other side.

**2. Conservation and disclosure** (record, Dec 20). "**The pair (T,P′) has exactly the distinctions of P.**" (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/Conservation.md`, line 5): for reversible questioning, transcript plus next state is the starting state. Nothing is lost; it moves into the transcript. Disclosure is the test with a second reader: "A public view exists exactly if P preserves q." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-unified/Read.md`, line 314). The framework walkthrough cites the conservation statement under `obl-settlement-20261220/contacts/Theorem.md`; I found it at the path above instead.

**3. Direction between expressions** (record, Dec 20). Over all 6,561 ordered pairs of expressions, "Even after that stronger requirement, 2,384 ordered pairs permit productive interaction in both directions." (`1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`, line 3848). Not checked by me.

**4. Symmetry is recovery** (sibling: `framework-20261223/FRAMEWORK.md` on branch `claude/obelisk-framework-walkthrough`, commit 53d64a57, line 757). Q is recoverable from R exactly when Q is unchanged by every permutation that leaves R unchanged, because R's fibres are the orbits. The frame-turn result (`Q164`, replayed in check 15) is a special case. **Mine:** every R with three values and every binary Q on four points.

**5. Cost is the number of products** (same file, line 759). With XOR and constants free, cost counts AND steps. **Mine:** of the 256 functions of three inputs, 16 need none, 112 need one and 128 need two; none needs three. My first count was wrong (I let the second product see only the inputs, and got 0 needing two); with the second product allowed to take the first as an input, the counts match.

**6. Not yet in this document, and not checked by me** (record or sibling, with their paths in the framework walkthrough, dimensions 16 to 20): sovereignty ("An expression's sovereignty over itself does not give it sovereignty over another expression."), the one-way message condition (zero parity on every rectangular loop), binary gauge and Wilson loops, holonomy $H^2=-I$, the reversible memory rate $\log_2$ of a spectral radius with 32 observable classes, the Fisher metric $1/\delta$, and Wyner cost against execution cost.

**A tension to record.** The language walkthrough says: "**No selector is needed above the expressions.**" (`obl-20261223/DERIVATION.md`, line 134): the state itself says which questions are free steps. This document and the framework walkthrough say the firing is supplied ("What is never forced, at any step, is *that something happens*", `FRAMEWORK.md`, line 763). My reading: both hold. The state fixes which steps are possible and what an expression puts; it does not fix that the expression runs. See Contradictions.


## 1.16 What the 464 uncited study folders add (from `STUDY-INDEX.md`)

`STUDY-INDEX.md` holds one checked record per folder. Six readers in this session wrote the records. I then rechecked every quote: 453 match exactly at the stated line, and 11 are in PDF or Word files that the readers checked. What follows are the results that change or sharpen this document. The dates are the folders' own, mostly Dec 12 to 20; many state none.

**The test, said the same way everywhere.** The studies state one test in many forms, and they agree:
- Plain words: "Take two possible cases. Keep the record fixed. Try to change the answer. If you succeed, you have found the exact reason the record fails. If no admissible pair works, the record suffices." (`3-studies/otherness/foundations-01a289f0/README.md:7`; date unknown).
- A logic theorem: "There is no pair of realizations agreeing on S and differing on b." (`3-studies/otherness/Obelisk-Logical-Calculus/minimum-recovery/calculus/README.md:11`; date unknown).
- Linear algebra: "Require a linear record capable of recovering $g(x)$. Its kernel must be contained in $K_g$. Otherwise two inputs with equal records have different answers." (`3-studies/otherness/Otherness-Invariant/README.md:13`; date unknown).
- The repair is the same test on a longer record: "A decoder on actual records exists iff r(x) = r(y) implies t(x) = t(y) for every x,y in W. A repair f works iff this same implication holds with record (r,f)." (`3-studies/whole-picture-and-reviews/whole-session-01a267b6/SYNTHESIS.md:9`; date unknown).
- The force statuses and `covers`: "The empty set is infeasible. A singleton forces its value. Both values mean free. An unfinished search gives unknown. covers holds iff no attained fibre is free." (`3-studies/whole-picture-and-reviews/concord-29078/Read.md:11`; 19 December 2026).

**All three repair prices in one place.** "With unrestricted auxiliary labels, count distinct t answers inside each r fibre and take the maximum. Count states only when the target separates them. With a probe menu, every conflicting pair must be separated by at least one selected probe." (`3-studies/whole-picture-and-reviews/whole-map-1220/Map.md:34`; date unknown (mentions December 20)). This is what section 1.6 calls the three measures of minimum repair. The record has them side by side, so they are not a conflict. The same price, measured on real NIST data: "Thus the exact worst-case alphabet is max m and fixed width is ceil(log2(max m)). This requires sender access to the target or a distinguishing source and a shared lookup table." (`3-studies/memory-and-records/nist-recovery/README.md:11`; 18 December 2026). On a network, the fewest sensors: "On any connected network in the model below, put an equality sensor at an edge incident to each cut vertex. An edge can serve both its endpoints. If there are no cut vertices, any one edge suffices. Every omitted cut vertex leaves an exact collision." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md:5`; date unknown).

**Where the test must be widened.**
1. *Several acceptable answers.* "A deterministic choice from record r exists exactly when the intersection of A(h) over histories reading r is nonempty." (`3-studies/whole-picture-and-reviews/convergence-29203/Map.md:29`; through 20 December 2026). Agreeing in pairs is not enough: the menus {a,b}, {a,c} and {b,c} overlap in pairs and share no action (the reader's example). This is the cover-versus-partition point of Part 1, as one exact condition.
2. *One message for several readers.* "A specified finite alphabet suffices exactly when the graph of classes, with an edge for each conflict, can be colored with that many labels." (`3-studies/obl-language/obl-reconciliation-20261220/Release.md:15`; 20 December 2026). The minimum repair is a coloring number, not a fibre count.
3. *Separable is weaker than decodable.* "For an acquired binary answer, recovery by the complete profile means every pair giving different acquired answers is separable by some future test. This does not guarantee one common single-shot decoder." (`3-studies/exchange-and-witnesses/future-encounter/README.md:9`; date unknown).
4. *Feasibility is two records meeting.* "Starting from one question, work backward to the least memory it demands. Starting from the interactions, work forward to the finest record a finite reversible machine can sustain. The question is feasible exactly when the second record contains the first." (`3-studies/whole-picture-and-reviews/Grand-Synthesis-01a28995/Synthesis.md:7`; date unknown).

**Reuse and transport force memory.**
- "Two reusable records share a current observation, one common context sends them to different observations, and every reusable implementation must retain the distinction. The closed-carrier minimum is three records." (`3-studies/memory-and-records/memory-from-composition/README.md:5`; date unknown).
- "So preserving even one distinction and continuing every turn forces recovery of the entire original state from the reached record." (`3-studies/exchange-and-witnesses/transport-cost/README.md:19`; date unknown).
- "For a fixed bank of available probes, a record recovers every expression iff it recovers every probe. Necessity follows by choosing input expressions." (`3-studies/exchange-and-witnesses/compose-audit-3e80/Read.md:7`; date unknown).
- "For fixed starting profile x, the final profile y and the single Boolean m indicating whether any turn fired determine the complete memory transformation." (`3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md:20`; date unknown).
- The least memory for affine updates: "The minimum number of stored bits for affine updates and affine readout is dim V − 1." (`3-studies/computation/pnp-port-reduction/README.md:10`; date unknown).

But compulsory reuse is not unconditional. Three studies refute it, and the readers flag each: "An archive defeats unconditional reuse." (`Otherness-Reuse`), "A single edge suffices to refute compulsory reuse." (`difference-of-differences`), and "So the unconditional claim fails." (`composition-forcing`). The exact paths are in the index.

**Backreaction, more cases** (35 folders are tagged with it in the index).
- "Adding evidence changes the set of questions that can be answered. A record can satisfy all the original requirements and immediately fail its own test." (`3-studies/exchange-and-witnesses/gamma-witness-01a2913b/Report.md:7`; date unknown).
- "A contact can alter which later writes are legal, and the resulting differences can determine the minimum operating record." (`3-studies/memory-and-records/endogenous-285a9/Physics.md:3`; date unknown).
- "A question specifies what must be answerable. A derivation shows how an answer follows. An execution can change which questions are available next." (`3-studies/whole-picture-and-reviews/arc-01a288cc/README.md:5`; 18 December 2026).
- The menu grows and the old record fails: "With control A, histories AA and BB agree on the total and every even comparison. Their odd answers differ because A stays A while B becomes C. By Obelisk.recovery_iff_constant_on_fibres the old record cannot decode the enlarged task." (`3-studies/computation/odd-routing/README.md:25`; date unknown (cites 18 December 2026)).

These confirm section 1.14, sense 1: the test must include the questions that the record itself makes available.

**Exact one-bit and label counts.** Each of these results gives a precise count:
- "There are two independent failures of recovery. The first identifies a pair wound twice with a commutator of overlapping pairs. The second identifies the empty braid with a nested commutator. Each failure costs exactly one extra binary coordinate in the problem below." (`3-studies/exchange-and-witnesses/loops-01a2915b/Report.md:5`; date unknown).
- "For a pre-erasure side label s apply that very theorem to (r,s). An r-fibre with h different targets requires h distinct label values there." (`3-studies/exchange-and-witnesses/SignArrow-3e80/Proof.md:13`; date unknown).
- "In particular, given g and m, the missing parity function needs zero extra bits in the first case and exactly dim S bits in the second." (`3-studies/whole-picture-and-reviews/synthesis-3e80-ports/Theorems.md:15`; date unknown).
- "For every fixed positive exchange budget, there are starts where each time separately needs one bit, and any $r$ selected times need exactly $r$ fixed bits." (`3-studies/memory-and-records/persistent-memory/README.md:9`; December 12, 2026).
- "Every even report needs 64 compulsory labels, at least one more for the largest error, and at least 22 to cover errors in six positions." (`3-studies/exchange-and-witnesses/01a2820c-untracked-v7/record-optimum/README.md:19`; date unknown).


**Replayed from the index (mine, Dec 24; `checks/index_replays.py`, log `checks/index_replays.log`).** Each check is my own code, written from the study's stated rules.
1. **The Junction Theorem** (`3-studies/exchange-and-witnesses/descent-3e80-ports`). It gives the fewest equality sensors on a network and the exact count of predictive states, $N=n\cdot2^{r(S)}$. I built the sites, the mod-4 crossing and the sensors from the rules and refined to the prediction classes. I used every connected labeled graph on 3 to 5 sites and every sensor set, with random pivots: 55,892 cases. The formula held in every case. The rank counts are 4, 16 / 38, 36, 550 / 728, 360, 2,195, 51,965, exactly the source's table (`Evidence.md`). Rows 45 to 47 of section 1.19 prove it in Lean for every network: the exact rule (which starts collide) and the count N = n·2^{r(S)} itself.
2. **Completion tests for an unknown subspace** (`3-studies/memory-and-records/continuation-readout`). Fixed queries 7 and 6; adaptive 5 and 5; one irreversible run at most 4 transcripts; 3 preparations. The yes counts are 1, 5, 11 and 16. All match.
3. **One message for several readers** (`obl-reconciliation-20261220/Release.md`). The theorem (no conflict inside a forced class; the alphabet is the coloring number) agrees with brute force over every message on 1,500 random cases (665 with a message, 835 without). (Dec 30: proved for every domain in Lean, section 1.19 row 85.) Study 59: no single label of any size works, yet each reader alone needs one bit.
4. **Eight starts, seven times** (`Otherness-Discoveries-2006`, `persistent-memory/Precision.md` §6). From the published integer numerators I computed all four wire bins at all seven times. All match the table and signatures. Each time pairs the starts, and each pair shares a reading exactly once. One time needs 2 labels, all seven need 8 (three bits), and dropping any one time gives 4.
5. **The Three-Record Minimum** (`memory-from-composition/core.md`). A failed congruence square exists on 3 records and on none smaller (all operations and readouts).
6. **Stored bits for matched comparisons** (`3-studies/computation/pnp-port-reduction`). I computed dim V − 1 by closing the future readings under all turns. It equals $n+D+[k>0]$ on 44 cases, including the mixed component shapes [2,4], [2,2,4], [4,4] and [2,6].
7. **The forced bit, 16 to 32** (`3-studies/exchange-and-witnesses/loops-01a2915b`). On the order-16 group E no lift η satisfies $\eta(gh)=\eta(g)+\eta(h)+b(g)a(h)$. The stated order-32 extension is associative, maps onto E and carries the lift. The bound "The least possible order is 64" is now checked (Dec 28, `checks/forced_replays.py` part 7). The source reduces it to finite questions: any repair maps onto the order-32 extension, so "32 divides" its order, and at order 32 it is that extension; then "Thus order 32 fails. Divisibility excludes every intermediate order." (`Report.md`, line 45). Checked: E has no lift (a linear system over F₂); the order-32 extension is a group mapping onto E and carries η = t; requirement 2 on it (a common binary 2-cocycle equal to b ∪ r plus a coboundary on the preimage of H, and to a coboundary on the preimage of J) has no solution, solved over F₂ with 1,056 unknowns and 33,280 equations; the same system without the b ∪ r term is solvable (control); the source's certificate chain [k|k|l] + [k|l|h] + [l|h|h] has boundary exactly the H cycle plus the J cycle, with b ∪ r pairing to 1; and the order-64 extension with K = br + (t + u)a is a group with central binary kernel, maps onto E, carries η = t, and meets requirement 2 with ω = 0, α = v, β = 0. So the least order is 64. The divisibility step is the source's short written argument; its one computed ingredient, no lift on E, is checked.

8. **The last reversible step** (`3-studies/exchange-and-witnesses/SignArrow-3e80`). I walked the actual 90-occurrence matchings.
   - ★ is the midpoint on all 2,025 pairs.
   - The rounds have sizes 4, 9, 21, 41 and 45, with holes ±6 and ±17 at round 3.
   - Every one of the 540 origins is recovered through round 3, and all merge at round 4.
   - Adding none, ±6, ±17 or both gives 1, 1, 3 and 540 targets per reading. The triples (1,14,16), (2,13,17), (4,11,19) and (7,8,22) come out as stated.
   - Only ±1 fixes both local pairs.
   - So the only safe strict enlargement is ±6; the next one destroys the origin.
9. **The Neighborhood Deficit Theorem** (`3-studies/memory-and-records/memory-invariant`). On all 33,866 labeled graphs with 2 to 6 cells, the maximum matching is $n-\delta$. On all 62,523 requested pairs up to 4 cells, the construction's letters agree or one is identity. The six-cell path gives $D=64$ and the star gives $D=1{,}024$. Not checked: the quantum lower bound, which is a written proof over arbitrary devices.
10. **Witness flips** (`3-studies/exchange-and-witnesses/witness-scalar`). $T_v=T_aT_{a+v}T_a$ for a common witness a holds in 1, 2 and 3 cells. Every flip is reached from the witnesses of any one distinction. Each flip minus the identity has rank one, and two distinct flips composed have rank two. (Dec 30: all of these proved for every separating comparison space, section 1.19 row 84.)
11. **The Transport Dichotomy and One Bit Witness theorems** (`3-studies/exchange-and-witnesses/transport-cost`).
   - Merging any one pair and closing under all turns merges everything, in 1, 2 and 3 cells. So a record that keeps one distinction and continues every turn must keep the whole state. (Now proved for every separating comparison space: section 1.19 row 36.)
   - m perpendicular marks detect the order of every positive pair, and no set of m − 1 marks does (checked fully for m = 1 and 2).
   - Dimension 4 has 60 positive and 45 commuting pairs.
12. **The record optimum** (`3-studies/exchange-and-witnesses/01a2820c-untracked-v7/record-optimum`). From the stated law, $P/28=0.2387158626919768$ at 20% noise; the source gives 0.2387158626919…. The switch where four-position interference must vanish is where $D(1/18)$ changes sign, at 0.04348533668489; the source gives 0.0434853366848…. My first try used a different criterion and got 1/23; that was my error, not the source's. The stabilizer crossing is now checked too (Dec 28, `checks/forced_replays.py` part 8). `Crossing.md` states the stabilizer polynomial itself, f = (0,1,4,11,24,45,60,55,112) with S(t) = Σ f_j T_j. Bisecting the stated optimum against S gives t₃ = 0.2448655773068702, inside the stated bracket "0.2448655773068 < t₃ < 0.2448655773069" (`Crossing.md`, line 5). The proof's three exact steps hold: below 1/5 the coefficients 76, 56 and −C(8,j)f_j have all Bernstein coefficients positive on r in [0, 1/4]; on [1/5, 1/4] every Bernstein coefficient of S′ exceeds 43 (least 43.15); and S(1/4) = 917/128 > 7. The optimum's slope stays below 38 there on a grid, as the Lipschitz bound says. **The bracket is now exact** (Dec 28, later). `Crossing.md` defines the optimum as the minimum of H_t(s) over 1/18 ≤ s ≤ 1/8. H_t is convex in s: each z_j is linear and positive, and b = min(s, c) enters only through maxima of convex terms. So in rational arithmetic:
   - at t = 0.2448655773069 one rational point gives an upper bound H < S;
   - at t = 0.2448655773068 the tangent at a rational point s₀ < c gives a lower bound H(s₀) − |D(s₀)|·5/72 > S, with margin 3.6 × 10⁻¹² and |D(s₀)| ≈ 10⁻⁴⁷.

   The crossing is unique on [1/5, 1/4], checked exactly:
   - D(0.11) < 0 throughout, by the source's convex-quadratic-in-r² + r⁻² argument, evaluated at both ends;
   - c ≥ 1/9 > 0.11, and every z_j lies in [0.11, 0.23], so 8(1/0.11 − 1/0.23) < 38 < 43 < S′.

   **Mine:** the source differentiates "at fixed s", but where b = c(t) the z values depend on t. The step still holds: c = 2r/(1 + 14r) is exactly the stationary point of T₀/(1 − 7b) + T₂/b, an identity since 1 − 7c = 1/(1 + 14r), so by the envelope argument the t-dependence through c contributes nothing. **Not checked:** that S is the exact stabilizer optimum through 1/4. That rests on `law.py`'s column inversion and Bernstein certificate, which is not in this copy of the folder.

13. **The two-triangle continuation table** (`3-studies/otherness/Otherness-Actuality`, Dec 17). There are 15 nonzero 4-bit vectors and 20 positive triangles; the answer is the XOR sum after a union with up to k triangles. The context counts are 1, 21 and 211. The classes on all subsets are 16, 16,384 and 32,768. The classes on the 6,115 triangle unions are 16, 5,989 and 6,115, needing 13 bits. All match the table.
14. **Reset Lifetime and Directional Preparation** (`3-studies/whole-picture-and-reviews/recovery-export`).
   - $|S_n|\le\lfloor N/2^n\rfloor$ holds for every permutation with N = 1 to 4, and the maximum is attained.
   - The stated construction is sharp for N up to 64. (Dec 30: the bound and the sharpness proved for every N and n, section 1.19 row 86.)
   - For N = 512 the forward and backward devices accept $2^{9-n}$ preparations each, and $2^{\max(9-2n,0)}$ work both ways, as stated. (Dec 30: for every N = 2^k in Lean, section 1.19 row 87.)
   - In plain words: a reversible reset can only clear incoming bits for as long as its reservoir has room. The preparation that makes it work picks a direction.

15. **Five entropy readings recover a state up to sign** (`3-studies/exchange-and-witnesses/Obelisk-Reverse-Entropy`).
   - All 10 triples of the references $e_1,e_2,e_3,n,s$ span.
   - The example $(2,-1,\pm2)/3$ agrees on the first four readings, with fifth projections −1/9 and 7/9, as stated.
   - Every four-reference subset has a two-pair counterexample, so five is minimal.
16. **Two four-bit experiments** (`3-studies/exchange-and-witnesses/composition-01a2915b`). From relation (1), $A_0+A_2+B_0+B_1=P(A)P(B)$:
   - There are 128 attainable panels.
   - Deleting any one of the eight positions leaves 96 answers, so all eight fixed probes are needed.
   - The stated adaptive protocol recovers every panel with 7 answers, the counting minimum.
   - Not checked: the claim that the 128 panels are exactly the group's word answers, and the two-test result given D. Both need the word action, which is defined earlier in the study.

17. **What a record costs the return** (`3-studies/whole-picture-and-reviews/session-boundary-01a2820c`, `Return.md`).
   - The prepared state $\psi=(2,1,1,1,-1,-1)/3$ follows from the reflection.
   - Printing a constant, "Did the pairing change?", the pairing up to exchange, or the full pairing gives returns 1, 41/81, 23/81 and 7/27, as stated.
   - The two-branch formula $p=4(N-1)\sin^2(\varphi/2)/N^2$ holds for N = 2, 6 and 24.
   - The echo at crossover 1/50 is 16/25.
   - In plain words: the more a record keeps about the midpoint, the less often the system can return. This is backreaction measured as a probability.
18. **Closing outputs against inputs** (`3-studies/exchange-and-witnesses/encounter-to-closure-dec18`, `Bridge.md`).
   - Of the six candidate laws, only $F(x,y)=(2x-y,x)$ completes the triangle from $(a,a,b)$.
   - The contact matrices are as stated, with $(\ell r)^3=-I$ and $\ell r\ell=r\ell r$, generating 24 matrices.
   - $M_P$, $M_Q$ and $M_{PQ}$ match, each squares to $-I$, and $QP=-PQ$. The eight form a closed quaternion group.
   - The closing colorings are 27 for the identity and 3 for every other element, including the central $-I$.
   - So the sign that every internal comparison misses becomes visible once each ending is compared with its beginning.
19. **Neutral records** (`3-studies/memory-and-records/neutral-records`).
   - Equal comparisons mean equal or complementary strings, giving $2^{n-1}$ classes, for n = 1 to 6.
   - A Pauli word survives the simultaneous flip exactly when its count of Y and Z is even, for n = 1 to 3; for every n in Lean (section 1.19 row 65).
   - The exchange observable separates $A\pm B$.
20. **The Tetrahedron Theorem's counts** (`3-studies/exchange-and-witnesses/beta-relations`). From the stated rule:
   - 219,012 selections need dimension 16.
   - There are 17 minimal patterns and 85 minimal selections, sized 7, 3, 42 and 33 at 10 to 13 lines.
   - A record predicting the cost after every future addition needs $256\times101=25{,}856$ states, which is exactly 15 bits.
   - This checks the rule against its stated counts. It does not check β itself, which needs the underlying quantum calculation.

21. **Inevitability** (`3-studies/otherness/inevitability`, Dec 11). The stated gadget leaves exactly the pairs (0,0), (1,1) and (2,1). The orbit count $B_n=(3^n+3)/6$ holds for n = 1 to 7, and is 9,842 at n = 10; for every n in Lean (section 1.19 row 81, Dec 30). So an exact record of how n named inputs can respond may need 9,842 bits for ten inputs. Not checked: the full construction realizing every invariant table, whose clause gadget is defined in another file.
22. **The Four-Name Theorem** (`3-studies/exchange-and-witnesses/witness-composition`).
   - A first extra independent pair exists exactly when some two further names give an odd number of positive perfect matchings.
   - This agrees with the F₂ rank test in all 251,085 (graph, positive edge) cases up to 6 names. (Now proved in general: section 1.19 row 14.)
   - Complete bipartite graphs have rank 2.

23. **Order recovered without a clock** (`3-studies/exchange-and-witnesses/clock-free`, `Grid.md`).
   - On the 33-start orbit with exact integers, exactly 33 of the 5,456 triples of tests fail to identify all starts.
   - The criterion $|S\cup(S+1)|\ge32$ agrees with identification on every triple and on 3,000 random subsets.
   - Joining two tests that appear together in two failing triples gives one cycle through all 33 tests. Test 0's neighbors are 1 and 32, so it is the hidden tripling order.
   - In plain words: the order of the tests is recovered from which erasures fail, with no timestamps, as the study says.

24. **Two minima that depend on the symmetry demanded** (`anonymous-continuation`, `hc4-obl-compose`).
   - The K₅ rule $F(x,y)=3(x+y)$ mod 5 is preserved by all 20 affine maps, which reach every contact. Its pivot cycle is 1 → 3 → 4 → 2 → 1. It is not preserved by all of $S_5$, which is why demanding full symmetry raises the minimum (to 17 in the source's search; not checked).
   - For the HC₄ slots, the turn changes slot $a$ to $a+(1+a_i)e_j$, as stated. There are 8 orbits, and the smallest covering union of orbits has 18 slots. The source's chosen union is one of six minimal ones.
25. **The Recurring History Theorem, lower bound** (`3-studies/memory-and-records/standing-3e80`). Every fact behind the bound of 270 checks:
   - the path form is $z(a)\cdot z(x)$, and $v=102$ is the only solution of $Dv$ = all ones;
   - $c(x)=Q(x+102)$, it vanishes on all nine axes, and every active turn flips it;
   - 135 nonzero states have color zero and 120 color one, so a recurring walk needs at least 270 steps;
   - 15 profiles are fixed by reversal, 7 of color zero, giving folded counts 71 and 64.

   **Attained (mine):** my search found a closed walk of exactly 270 steps through all 255 nonzero profiles, every step an active turn, with 15 repeat visits, as the study's table says. The walk is saved as `checks/standing_walk270.txt` and checked independently (check 27). Random Hamiltonian cycles reached at most 115 of the 120 color-one states and a short local search 119. A longer local search succeeded. For the 296 reversal-equivariant bound, the lower-bound argument checks (check 30). The three branches 255, 189 and {173,165} each touch the rest of the folded graph only at 127, 157 and 149 respectively. Ordinary anchors keep the weight layer and J moves exactly one layer, giving at least 12 uses of J. The Arrival Bit Theorem checks too: $b(x,a)=a_C\oplus a_E\oplus a_G\oplus(a_A\wedge x_B)$ flips under reversal on all 1,152 legal arrivals (check 31). **Both bounds are attained by the study's own .obl certificates, evaluated with my semantics** (`checks/obl_walks.py`, log `checks/obl_walks.log`). The files `Mirror.obl` and `Oriented.obl` are walks written in .obl words, `vK = turn(X, vK−1)`, each step checked by `prove covers(zero,gapK)`. I read them as text and evaluated every word with my core semantics: `other` as XOR, and `turn(a,x)` as $x+B(a,x)a$ with B from the file's own `compare` table. The files themselves were not run.
   - `Oriented.obl` is 270 active turns. Every gap judgment holds, the walk closes, and it visits all 255 profiles. It uses J 36 times; the study does not claim this witness minimizes J.
   - `Mirror.obl` is 296 active turns. Every gap judgment holds, the walk closes and visits all 255 profiles, and it uses J exactly 12 times, as stated. It starts at A, reaches H at position 148, and its second half is the reversal of its first. All 296 (profile, arrival bit) pairs are distinct, as the Arrival Bit Theorem says.
   - My own searches found the 270-walk independently (check 27) but not the 296-walk: five searches reached at most 134 of 135 orbits. The study says its certificate came from "integer optimization and Euler circuits" (`Proof.md`, line 42).
   - So the Recurring History Theorem is checked in full in .obl terms: its lower bounds, both attaining walks, the minimum of 12 J uses, and the arrival bit.

26. **A sign must be used, not only made** (`3-studies/whole-picture-and-reviews/weave-second-01a28a52`, section 2). On one active triple with signed forms, the order condition leaves 12 free sign bits: 4,096 tables. Exactly 8 satisfy every check $(xy)x=x(yx)$, as stated. So the consistency of reusing a parent forces the second contact to read the sign of the first.

27. **The exact price of sharing six Walsh readings** (`3-studies/computation/hc4-native-repair`). H is the XOR of the monomials 785, 2145, 674, 1290, 1108 and 2188 (`hc4-residual-audit/README.md`). From its full Walsh spectrum:
   - The 4,096 frequencies give 952 distinct reading columns, all of degree two.
   - Both stated six-sets separate all 64 labels. Every XOR of the second set (23, 30, 85, 135, 1079, 308) is balanced.
   - Every column of the restricted family has weight 28 or 36, so six cannot work there; seven suffice.
   - There are 268 balanced columns, in 16 groups of 16 and 3 of 4, each spanning at most dimension 5.
   - The cost tables are 6, 9, 48 for the first set and 10, 9, 24, 20 for the second, as stated.
   - So exactly six readings recover the label, and at most ten single decisions keep the two-reading price.
   - Not checked: "the unique minimum inside that pool", because the 12-probe pool is not listed.

28. **When equal Walsh residues force f = H** (`3-studies/computation/hc4-residual-audit`). From the same H:
   - At modulus 64, exactly 64 affine residuals pass at all 4,096 frequencies. They are exactly the span of the six masks, with no complements. Mask 9 becomes visible at modulus 128.
   - $W_H(0)=2160$, with residues 112 and 16, so the constant is fixed.
   - The pair-union matrix over the 66 + 12 = 78 unknowns has full rank 78 over all 220 three-element frequency masks.
   - The stated formula for $d_T/64$ matches direct Walsh sums on 25 random quadratic residuals.
   - So the second test pins the residual's nonconstant part, as claimed.
   - Not checked: the first (cubic) test on 18 six-sets, because `cover.json` and `certificate.json` are not in the collection.

29. **A projector made of crossings** (`3-studies/exchange-and-witnesses/typing-01a290db/Report.md`, section 2). From the stated digits, rails and braid B(x,y) = (2x−y, x) mod 4:
   - with g = crossings 12 then 23, g³ = P is an involution and not the identity, and h = g² has cube identity;
   - Π(v) = v + g²v + g⁴v is a uniform triple for all 64 inputs and fixes uniform triples; χ is kept by both adjacent braids; and Q = d₁χ;
   - for 2 to 7 positions, g^(2n) = I, and (sum of marks, sum of signs + marks in even positions) is kept by every adjacent braid.
   - The 48 admissible maps and their common 16 classes (Dec 28, `checks/forced_replays.py` part 2, without `exact.json`). I rebuilt them from the study's own description: "The 48 candidate maps are regenerated here from all 1,024 self-adjoint maps with image in ker N." (`3-studies/exchange-and-witnesses/typing-01a290db/Verify.md`, line 5). Over the 64 rail vectors, the sums of the rank-one maps v ↦ B(a,v)a for a in ker N give exactly 1,024 maps. Exactly 48 of them satisfy X² = N and XP = X. For each of the 48, `compile` (partition refinement from Q under both crossings, their inverses and X) gives 16 classes, and the partition is the same for all 48. `covers` proves both ways between those classes and (Q, λ), and both ways between Xv and (Q, λ). With one link only, (Q, λ_j) has 8 classes, and the crossings alone split them to 16, so one link fails, as stated. **Mine:** P preserves B and every X is self-adjoint, but the crossings themselves do not preserve this B; the source does not claim they do.

30. **An odd exchange with every borrowed register restored** (`3-studies/computation/odd-routing/README.md`). I read the 414-write word in `Proof.lean` as data and ran it with my own step function:
   - It gives (x,r,d,y) ↦ (S_y(x), r, d, y) on all 256 inputs. S_0 is the identity; an active S_y fixes 0 and y and swaps the other two, as stated.
   - The source says "Two borrowed registers are necessary for this operation in this instruction set." I checked it: with only r, from x = B, r = 0, y = A, the reachable (x,r) are exactly (B,0), (0,C) and (B,C).
   - The 32 and 64 witness counts and the quaternion history (Dec 28, `checks/forced_replays.py` part 3). I rebuilt `total`, `h`, χ, `route` and the witness family from `Proof.lean`'s definitions. On all 21,845 words through length 7: `refute covers(even, one)`, least collision [1,1] against [2,2]; `prove covers(compact, even)`, `covers((compact, h_A), one)` and `covers((compact, h_A, h_B), allSix)`. The targets take 16, 32 and 64 values, so exact records need 4, 5 and 6 bits. Every witness reaches its stated record and odd answers, and the 32 and 64 families have pairwise distinct targets. The source says "any sufficient reading separates 32 witnesses for one extra question and 64 for the full menu" (README, line 27). The history: the record update is a function of (record, letter), and the three active letters generate 16 permutations of the 16 records, acting regularly. Element orders 1, 2 and 4 occur 1, 3 and 12 times; the centre has 4 elements, and there are 2 distinct squares. An explicit isomorphism with Q₈ × C₂ exists. This is what `3-studies/computation/odd-routing/Arbitrary.md` (line 5) says is forced: "the history group is forced to be Q₈ × C₂."

31. **The smallest repair panel, 3 of 29 columns** (`3-studies/otherness/grounding-29199`, `Minimal.obl`). My evaluator (`checks/obl_eval2.py`), run on this folder alone, finds all 557 judgments as stated. They include `Minimal.obl`'s 406 refuted pairs, every pair of the 29 columns with `base`, and its one proved triple, `covers([base,p0,p21,p27],target)`. Together these make the minimum exactly three. Not replayed: the 41,006-pair run of the regrowth circuit (`wave.py`), whose circuit my evaluator does not execute.

32. **The Unbounded Irreducibility Theorem** (`3-studies/otherness/minimality-from-otherness/README.md`): "**Every integer size from four upward admits a repeatable solution in which no further pair can be identified.**" I built the source's ladder of n + 3 states for n = 3 to 12 (sizes 6 to 15). For every n:
   - it fits the nine trials, repeats immediately everywhere, reaches every state, and gives every state a different future;
   - no pair of states can be merged. I tested each merger by the Conflicting Changes criterion proved in Lean (section 1.19 row 40): merge the pair, close under every question, and look for opposite observed bits in one class.
   - Control: with only the three ii trials as evidence, all 28 pairs at n = 5 become mergeable. So the conflicts come from the evidence, not from the test.
   - Sizes 4 and 5 (Dec 28, `checks/forced_replays.py` part 9). The source: "Four and five were just proved." They use the four-state rule (question i exchanges 0 with i and swaps the other two names; answer 1 only at an active name other than i) and the absorbing five-state rule (a repeated active name goes to an absorbing E with answers 000). Each fits the nine trials, repeats immediately, reaches every state and gives every state a different future, and no pair of its states can be merged by the Conflicting Changes test. The Incompatible Mergers identifications hold too: the four-state rule equates ε with XX and XXX with X, and the absorbing rule equates XX with XXX. Combining them equates ε with X, and D(ε, X) holds for every instrument: at the level of histories, equating ε with X equates XY with Y, and the trials give the change on (Z, X) as 0 after XY but 1 after Y.

33. **The price of erasing order: 512 maps for 256 actions** (`3-studies/exchange-and-witnesses/earlier/order-rank/README.md`, line 5: "On sixteen addresses, the best four-cell implementation gives 512 distinct register maps for 256 address actions. There are two maps for every visible action."). Dec 28, `checks/forced_replays.py` part 1, rebuilt from `space.md`'s construction (d = 4, k = 2, four fibres, a register of 4 cells): the lifts T_{F,C}(a,t,y) = (a + Fy + Ct, t, y + JF^T t), with C chosen as the strict upper part of FJF^T and a quadratic refinement on the diagonal.
   - The chosen lifts generate 512 maps. All 256 functions from the fibres to R occur as address actions, and each has exactly 2 lifts.
   - As a judgment: `refute covers(address action, full register map)`. `force` on the hidden shear bit C₁₂ is free on every one of the 256 fibres. Adding that one bit gives `prove covers`. A probe vector v repairs the record exactly when its t part is nonzero (192 of 256).
   - The general count, the Residual Register Theorem's 2^C(k,2): "The lost information has one independent binary coordinate for every unordered pair of translation directions." (`3-studies/exchange-and-witnesses/earlier/order-rank/space.md`). The span of the chosen lifts' cocycle has 1, 2, 2, 8 and 64 elements for (k, fibres) = (1, 8), (2, 4), (2, 16), (3, 8) and (4, 16), as stated.

34. **The Invisible Loop and Sharp Coherent Envelope Theorems, computed directly** (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, sections 4 and 5; Dec 28, `checks/forced_replays.py` part 5). The study's own `operators.py` is not in this copy of the folder. I built the model from the text: Z/4 sites, one minority parity, the frame t ↦ ±t + c factored out, named moves (a,b) ↦ (2a − b, a) mod 4 when the parities differ, and equality sensors. The classical predictive states are a `compile` (refinement from the sensor and legality answers under every move). The coherent algebra is generated by the moves as partial permutations, their adjoints and the sensor projectors. Its commutant is spanned by the components of the pair graph (u,v) ~ (Pu, Pv) that never pair different answers. When that commutant is commutative, every block has multiplicity one, and the block orders are the eigenvalue multiplicities of a generic self-adjoint commutant element. Nothing here uses the rank, the loops or the orbit formula. **The computation is exact** (Dec 28, later). In every case I check:
   - each move maps its legal set onto itself, so the commutant is exactly the span of those components;
   - each component matrix commutes with every move, adjoint and sensor test (integer arithmetic);
   - the commutant is commutative, which gives multiplicity one.

   A generic symmetric element then has r distinct integer eigenvalues: floating point proposes them, and each is checked as an exact root of the element's exact minimal polynomial. Its Lagrange idempotents are therefore the primitive central idempotents, and their exact rational traces are the block orders. These agree with the floating-point orders in all 6,209 computed cases. Results:
   - the n = 5 table, as stated: the path 1–2–3–4–5 with sensor 1–2 gives 10 classical states and orders 10, 10, 10, 10; adding 3–5 gives 10 states and orders 10, 10, 20; moving the sensor to 2–3 gives one order-40 block;
   - all 21 connected 5-site graphs up to isomorphism, every sensor set, both pivot orders (6,176 cases): multiplicity one everywhere ("Every summand occurs with multiplicity one on the specified basis space."), block orders summing to \|X\| = 40, each a multiple of N, N = 5·2^r, and N ≤ D ≤ N·C(k, ⌊k/2⌋) (at rank 0, D ≤ n times the largest C(n − 1, j) over even j);
   - "Both bounds are attained for every admissible n,r." (line 126): for n = 5, 6, 7 and every rank, the path gives D = N with 2^k blocks, and the stem with a clique gives exactly the orders N·C(k, j), j = 0..k; at rank 0 a tree gives D = n and the complete graph gives n times the largest even-j C(n − 1, j).
   - Not computed: n = 12, where \|X\| = 12,288. The formula gives "At n=12 these are 24 states, yet the largest orders are 24 and 3,024." (line 136) as N = 24 and N·C(9, 4) = 3,024. The decomposition itself is checked here only through n = 7; the general proof is the source's written argument, not proved in Lean.

35. **What an unknown sign costs: the headline numbers and the sharp construction** (`3-studies/gravity-and-charge/gravity-signed-queries/signed.tex`; Dec 28, `checks/forced_replays.py` part 6). The source's criterion for an even number of calls is 1 − k/D ≤ tan⁴(L/2) (line 43). Checked:
   - at k = D/2 the two-sign threshold 2·arctan(2^(−1/4)) equals arccos(3 − 2√2) = 1.398370329, against π/4 for one sign, a ratio of 1.78046, as stated;
   - the criterion agrees with its other form, cos L ≤ (1 − p)/(1 + p) with p = √(1 − k/D), on a 49 × 199 grid;
   - the page-2 construction: Ψ₀ = p·b₀ + √(1 − p²)·g₀, the two signed states are unit vectors, the bad amplitude is A²cos(my) − B²cos(dy), and it vanishes for both signs at the smallest root y_*, for three values of p and m = 2 to 5. This is the sufficiency direction: "A common exact code exists if and only if" a ≥ y_* (line 154).
   - **Not checked:** necessity. "For even $m$ the page 2 bound proves necessity." (line 155) is an operator-inequality proof, and the odd case is a further argument. This stays in the closing section on what I could not check.

**Skipped:** `grounding-29199` ("3 of 29 columns"). Its closure circuit is defined in another folder, and the wording is not exact enough to rebuild it without guessing.

**Could not rerun:** `nist-recovery`. Its raw NIST tables are not in the collection; the folder holds only the README and a Lean file.

**Corrections the studies make to themselves.** 13 folders are corrections. Four affect claims elsewhere in the record:
- `minimum-recovery` says its orbit test "fails on the four named distinctions themselves".
- `charge-bridge-29078` says "This invalidates that example as evidence of a relationship choosing its own test."
- `cycle-reuse-01a29159` says "An invariant quadratic had been treated as affine."
- `obl-a1-a2-derivation` proposes changes to decisions 03, 04 and 16 of the Dec 20 language reconciliation.

Apart from the twenty-eight replays above, none of these was rerun by me. The P vs NP cycle folders and several outside-problem folders use very confident wording. Nobody rechecked them.


## 1.17 What the checks establish, taken together (my reading, Dec 24)

There are 79 checks of my own. There are 15 in `checks/algorithm_check.py`, 30 in `checks/replay_check.py` and 34 in `checks/index_replays.py` (29 when this paragraph was first written). Each was written from the source's stated rules, and none runs code from the collection. Every finite number I rebuilt matches the source. I found three mismatches, and all three were my own errors: a depth offset, a product count, and a switch criterion. Each is recorded where it happened. Grouped by what they say about the algorithm:

1. **One test, many forms.** The test, equal records never need different answers, appears as:
   - a kernel inclusion and the orbits of a symmetry group (replay 30);
   - a coloring number when one message serves several readers (index 3);
   - an intersection when several answers are acceptable;
   - an order-ideal condition (replay 10);
   - a rank condition (index 22).

   All agree with brute force where I ran both.
2. **The price of failure is always counted on a fibre, but the unit changes with the access allowed.** Each count is the most targets sharing one record, measured in a different unit:
   - labels: 3 and 540 (index 8); 2, 4 and 8 (index 4);
   - probes: 7, 6, 5 and 3 (index 2); 6 and 7 (index 28); 5 (index 15); 8 fixed against 7 adaptive (index 16);
   - sensors: one per cut vertex (index 1);
   - stored bits: $n+D+[k>0]$ (index 6);
   - qubits: $2^{n+\delta}$ (index 9);
   - group order: 32 (index 7).

   This confirms section 1.6: the three repair measures are one count under three access rules.
3. **Reuse forces memory, and the forced amount is exact.** Examples:
   - three records at minimum (index 5);
   - all or nothing under every turn (index 11);
   - 29 classes for one continuing actuator (replay 13);
   - 270 steps to revisit all 255 profiles, a bound attained by an explicit walk (index 25, 27).
4. **Backreaction is measurable.**
   - A record lowers the chance of return to 41/81, 23/81 or 7/27 (index 17).
   - A meeting can make the reader take the sign (replay 29).
   - A transfer must show in a loop on even complete networks (replay 27).
   - A reversible reset runs out after $\log_2 N$ steps (index 14).
5. **Entropy, orthogonality and geometry are the test's failure measured** (section 1.13; replays 22 to 26). The cone is "forced", the cylinder is "blind", and an inner product exists exactly when nothing merges.
6. **Order without a clock.**
   - The order of 33 tests is recovered from which erasures fail (index 23).
   - History shows only in joint statistics (replay 28).
   - The quarter turn is the one shift rule with a single cycle (replay 21).
   - A preparation, not the law, picks the direction of a reset (index 14).

7. **The algebra words are consequences, not primitives** (added Dec 29). Once the comparison separates, `turn`, `braid` and `produce` are each the only object meeting the criterion the dictionary states for it (section 1.19 rows 67 to 69). The test and the radical index are one structure in both directions, in every comparison space (rows 27 and 70).

**Cross-links the checks turned up** (my reading).
- The 135/120 split of nonzero states behind the 240-of-255 selector obstruction (replay 16) is the same split that forces the 270-step bound (index 25). Two separate studies meet one quadratic form.
- The crossing $B(a,b)=(2a-b,a)$ appears in several places:
  - mod 4, in the port network (index 1) and the wiring study (replay 17);
  - mod 3, as the Fox-coloring law that closes the quaternion sign (index 18).

  The same rule shape carries the sign in all three.

**What the checks do not establish.**
- They confirm finite counts, identities and constructions, not the general proofs. I list those proofs as "not checked" item by item: the quantum lower bounds, the minimum of 17 under full symmetry, β itself, and the cubic HC₄ test.
- Four sources could not be checked at all, because their data or files are missing from the collection:
  - the NIST raw tables;
  - the HC₄ `cover.json` and `certificate.json`;
  - the house network example;
  - the BACKREACTION self-check files.


## 1.18 How the checks are rooted in .obl and the Obelisk core (Dec 24)

Billy asked how any of this is rooted in .obl logic and definitions and in the theory of Obelisk itself. Here is the honest answer, in three layers.

**Layer 1: the judgment is .obl.** The language's semantic core is: "q ::= input | other(q,q) | change(q,q)", with "other(p,q)(x)   = p(x) XOR q(x)", "change(p,q)(x)  = p(x) AND q(x)" and "R → Q           iff every x,y in X with R(x)=R(y) have Q(x)=Q(y)" (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`, §03). `covers` returns a decoder or the least collision. `force` scans one fibre into infeasible, 0, 1 or free.
- My earlier replays wrote this test directly in Python.
- To root them, I wrote an evaluator of exactly these core words from those definitions (`checks/obl_core.py`; it is not Obelisk Core). I re-ran key results as .obl judgments through it (`checks/obl_judgments.py`, log `checks/obl_judgments.log`).
- Every judgment comes out as the source states. For example:
  - `prove covers(round 3 set, origin)` and `refute covers(round 4 set, origin)` with `force` = free on 540 answers (SignArrow);
  - `refute covers(current readout o, readout after context c)`, least collision (a,b) (the three-record minimum, which is `reuse`);
  - `prove covers(readings at 19,26,37,44,81,103, u)` but `refute` with five (HC₄);
  - `refute covers` for every five completion answers, all 4,368 sets (continuation readout).
  - on three four-site networks with every sensor set, `covers(sensor history, relative state)` proves exactly when the Junction formula gives zero missing bits, 40 of 40 cases. The history is read to depth n + 2, a bounded form of "every finite word".

**Layer 1b: the record's own .obl programs, checked under the core semantics.** The collection holds 1,521 unique .obl files. I extended the evaluator to read any program written only in the core words (`checks/obl_eval.py`, log `checks/obl_eval.log`). That means `model` with a `case` bank, or `port` and `compare` for profile models, plus `read`, `other`, `change`, `turn`, `covers` and `force` under `prove`/`refute`. The files are parsed as text; nothing in them is run.
- **Result: 941 programs, 25,292 judgments, and every one holds under the core semantics.**
- **Control** (`checks/obl_eval_control.py`): flipping every `prove` to `refute` and back leaves none of the 25,292 accepted. Corrupting one data bit breaks some judgment in 324 of 883 files. So the agreement is not vacuous.
- **One correction to my own semantics, found this way.** At first one judgment failed, `prove covers(silent,gap)` in `3-studies/whole-picture-and-reviews/missing-29078/Seven.obl`. The study is right and I was wrong. In a port model an expression is observed through its comparison profile Mx, not its coefficients: "the full comparison profile of coefficients x is Mx. Equality means that x and y differ by a member of ker M" (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`, §03). There, gap = G+E+F lies in ker M: "In the original seven rows this is silent, since 60 XOR 102 XOR 90 = 0." (`Read.md`, line 25). With the core reading, all judgments hold. The walk check above is unaffected, because the path table is invertible.
- **Not covered:** 504 files use further words (`derive`, `compile`, `build`, `braid`, `produce`, `reuse`, `cancel`, typed case banks and others), and 76 have no judgment. The log lists them by first unsupported word.

**Layer 1c: the rest of the language's judgments, including `derive` and `compile`** (Dec 25). Every judgment in the collection's .obl files is now evaluated except one. I extended the evaluator to the further words that `fundamental-9d56c052/DICTIONARY.md` defines exactly (`checks/obl_eval2.py`, log `checks/obl_eval2.log`). It now works statement by statement, so an unsupported word skips only the judgments that depend on it. The rules:
- `derive` (row 24, §3.3) proves exactly when `covers` holds. I build its formula from `other` and `change`, as XOR over disjoint minterms, and check that it reproduces the target on every case.
- `compile` (row 17) is first-appearance partition refinement from the view under the transforms. The stated number is the class count.
- `reuse` (row 25): equal records stay equal after each transform.
- `reversible` (row 26, §3.3): `covers(W, view)`, and for each transform, equal records before exactly when equal after.
- `perp` (row 22): no hidden twin pair. `cancel` (row 23): an even set on which every column sums to zero.
- `build` and `encode` (rows 27, 28) are budgets: at most k shared products. I check them by exact search, with a budget that skips the largest instances.
- `switch` (row 21) proves exactly when the 3-CNF is unsatisfiable.
- `turn`, `produce` (x,y ↦ B(x,y)(x⊕y)), `branch` and `braid` (row 13: (Tₐx, a) at the named position on a register; it reproduces the file's own example, [a,a,b] ↦ [c,c,b]).
- `compare` against a register reads its first slot, as the files' own name for it, `first`, says.

**Further words, added Dec 25 in a second pass:**
- `witness` (row 15): proves exactly when ω = tr(C·[A,B]) = 0, with the line matrix el⟨p,q⟩ of the `LineVal` row on ring-valued ports.
- `compose` (row 16): proves exactly when the middle ports coincide projectively, [q,q′] = 0, and the outer ends differ. The same rule serves as a transform on a domain of lines. `line(p,q)` needs p ≠ q.
- `decide` (row 29): the listed machine, run on each listed test. This checks the finite certificate, not the uniform bound.
- `perp_inf` (row 30): equal answers on the listed pairs from the stated threshold on. This checks the listed pairs only, not the limit.
- signed words `word` and `enact` (rows 05, 18): i^p X^x Z^z over cells, with product phase p+q+2⟨z,u⟩, and the inverse, dual and sign forms.
- `bit` as a constant.

**My own readings, where the dictionary is silent.** I name them so they can be checked:
- `compare(u, register)` reads the register's first slot, as the files' own name `first` says.
- `compare` of two registers compares their first slots. Used 147 times, and every judgment that depends on it holds, including stated class counts.
- An end of input is symbol 3 for `decide`.

**Final result: 38,066 judgments evaluated across 15 words. 38,065 hold, one fails, and one is skipped.** The program counts these itself (`checks/obl_eval2.log`).

| Word | Judgments | Hold |
|---|---:|---:|
| `covers` | 31,215 | 31,214 |
| `force` | 5,715 | 5,715 |
| `derive` | 299 (233 formulas built and checked) | 299 |
| `build` | 212 | 212 |
| `cancel` | 117 | 117 |
| `witness` | 111 | 111 |
| `compose` | 98 | 98 |
| `reuse` | 91 | 91 |
| `compile` | 70 | 70 |
| `reversible` | 45 | 45 |
| `perp` | 41 | 41 |
| `encode` | 29 | 29 |
| `switch` | 13 | 13 |
| `decide` | 6 | 6 |
| `perp_inf` | 4 (listed pairs only) | 4 |

- **The one that fails** is `prove covers(pair,t)` in `3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/obl-composition/reject.obl`. That file is `Fibre.obl` with this single judgment flipped, a deliberate negative control. My evaluator rejects it, as it should.
- **The one skipped** is `refute perp_inf(`nonuniform_zero_gate`, …)`, a statement about all lengths with no finite content.
- **Control** (`checks/obl_eval2_control.py`, log `checks/obl_eval2_control.log`): flipping every `prove` and `refute` leaves exactly one judgment accepted, the flipped `reject.obl` line. Corrupting one data bit breaks some judgment in 518 of 1,229 files.
- **My own errors, found by the record and fixed in the code:**
  - every `turn` transform first applied as `produce`;
  - a multi-column record value read as a tuple instead of its first-appearance class number (`DICTIONARY.md`, line 24);
  - nested record lists not flattened;
  - port vectors cut at the first bracket;
  - signed words first read as one cell, when "XZZI" is four.

  Each showed up as a judgment of the record failing, and each failure went away with the fix. None of them came from changing the record.

**Layer 2: the algebra is the core's, built from a supplied comparison table.** The core builds the comparison space as $V=F_2^m/\ker M$ with $B([x],[y])=x^TMy$ from a symmetric, self-silent table M. It defines the turn $T_a(x)=x+B(a,x)a$, which is involutive and obeys the crossing law (same file, §03). My evaluator builds B and $T_a$ from M as `other` and `change` terms. For the two-cell table, the path D of `standing-3e80` and the rows of `gamma-reduction`, B is alternating, symmetric and separating, $T_a$ is involutive, and $T_aT_x=T_{T_ax}T_a$ holds. So those studies use core objects. What they supply is the table M and the availability of the turns. The studies say so:
- "Keep the original comparison table and all active permissions available." (`standing-3e80/Proof.md`, line 11);
- "This proof takes the earlier family of turns as input, not as a consequence of bare distinguishability." (`transport-cost/README.md`, line 19);
- "This is a relabeling of profiles that preserves every comparison. Physical availability is a separate question." (`witness-scalar/Reduction.md`, line 17).

**Layer 3: most models supply more, and the record says where.** In F12's terms, (X, S, T, A, C), the supplied parts sit in S (readings) and A (allowed constructions). Examples:

| Study | What is supplied, in its own words | F12 field |
|---|---|---|
| `SignArrow-3e80` | the matchings and their rounds: "Each next round is an additional scheduling rule." (`Proof.md`, line 37) | A |
| `persistent-memory` | "The dynamics is stipulated." (`README.md`, line 18) | A |
| `continuation-readout` | the completion bit: "We have no procedure here to physically measure that bit or select C76 over zero." (`README.md`, line 3) | S |
| `descent-3e80-ports`, `wiring-01a290db` | the mod-4 chart: "Use its crossing B(a,b)=(2a−b,a) modulo four" and "The lattice order is additional structure in this bridge." (`3-studies/otherness/wiring-01a290db/Report.md`, line 11) | A |
| `hc4-obl-compose` | "The basis comparison table, permitted turns and their order are supplied." (`README.md`, line 9) | S, A |
| entropy and the cone | "**Weights are part of the premise.**" (`Q113`) | S |

The language says plainly why this layer cannot be derived from the algebra: "This proves an algebraic replacement. A rule that refuses silent pairs, a rule that swaps them and an agent that requests neither can all use that algebra. It does not choose among them." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Blueprint.md`, line 122).

**Which checks are forcing results, rooted in otherness itself.** Some results derive a primitive instead of supplying it:
- XOR forced at fusion (replay 18; for arbitrary domains in Lean, section 1.19 row 63);
- only silence or shared-incidence parity as the comparison law (replay 19; for every n ≥ 3 in Lean, section 1.19 row 62);
- the active crossing as the one surviving term of 16 (replay 6);
- the quarter turn as the one single-cycle shift (replay 21, with reachability supplied);
- the triangle law $F(x,y)=(2x-y,x)$ selected from six by one observed triangle (index 18);
- the 4,096 sign tables cut to 8 by reusing a parent (index 26);
- symmetry as recovery (replay 30); for every domain in Lean, section 1.19 row 12.
- the turn as the only nonidentity comparison symmetry fixing $a^\perp$ (dictionary row 12), for every separating comparison, in Lean, section 1.19 row 67;
- produce as the only turn-respecting operation that cancels cyclically and produces (dictionary row 14), for every separating comparison, in Lean, section 1.19 row 68; without productivity, silence is the only other survivor.
- the braid as the only effect-preserving passage (dictionary row 13), for every separating comparison, in Lean, section 1.19 row 69.

With rows 67 to 69 (Dec 29), each of the dictionary's three algebra words, `turn`, `braid` and `produce`, is the only object meeting the criterion the dictionary itself states for it, in every comparison space whose comparison separates, not only in the finite spaces the record checked. They are consequences of `compare`, not further primitives.

These are the checks rooted in Obelisk's theory, not only in a study's model.

**My reading.** The algorithm is rooted at two levels, and now checked at both. Its test is the .obl judgment `covers`/`force`, and 38,065 of the record's 38,066 evaluated judgments, across 15 words from `covers` to `compile`, `witness` and `decide`, hold under the dictionary's semantics. The one exception is a deliberate negative control. Its algebra is the core's B and $T_a$. Every exact count I checked is that judgment run on a model. But the models' tables, dynamics, menus, charts and weights are supplied, and the studies say so. My checks show the studies computed correctly from what they supplied. They do not show that what they supplied follows from Obelisk. That gap is the same one every dimension of the record leaves open: what is supplied, and whether anything forces it. The forcing results above are where the record narrows it.


## 1.19 Following the proofs: the spine re-proved in Lean, and the record's Lean read for gaps (Dec 25)

Billy asked me to follow the math, the logic and the theorems and proofs that came before. Two things were done.

**1. The spine re-proved, independently.** I installed Lean 4.15.0 (core only, no Mathlib) and wrote my own proofs (`checks/lean/Chain.lean`, output `checks/lean/Chain.log`). The file imports nothing from the collection. `Chain.lean` proves 801 theorems: the 373 named in rows 1 to 87 of the table below, and 428 helper lemmas they use. Two more files, `NoIdle.lean` and `Witness.lean`, need Lean 4.36.0 for its ring tactic `grind`, and prove the eight theorems of rows L1 and L2. Every one compiles with no `sorry` and no warning. The logs list the axioms of all 381. They follow the record's chain from the bottom up:

| # | My theorem | The record's statement it re-proves | Axioms |
|---|---|---|---|
| 1 | `recovery_iff_constant_on_fibres` | the test, in the record's exact form (`Recovery.lean`) | `Classical.choice`, to build the decoder, as in the record (contradiction 12) |
| 2 | `repair_criterion`, `repair_alphabet` | "A repair f works iff this same implication holds with record (r,f)." (`whole-session-01a267b6/SYNTHESIS.md`, line 9); and the size of the least repair: an extra label into an alphabet M works exactly when, in every record fibre, the attained answers inject into M. So the least alphabet is F24's "minimum supplementary alphabet size", K = max_r |q(R⁻¹(r))| (`spec/archive/F23-F24-rolled-back.md`) | standard |
| 3 | `covers_iff_no_free_fibre` | `covers` holds exactly when no attained fibre is free (F16; `DICTIONARY.md` rows 19, 20) | standard |
| 4 | `witness_square`, `no_square_on_two` | the Two-by-Two Witness and Three-Record Minimum theorems (`memory-from-composition/core.md`) | none; `propext` |
| 5 | `same_futures_step` | "Same future" is itself a state (sibling `DERIVATION.md`, step 10) | `Quot.sound` |
| 6 | `common_field`, `only_the_diagonals` | fusion forces XOR, with the common field u(h) (Fork, Dec 21, 12:35 AM) | `propext` |
| 7 | `quarter_turn_unique` | of the 16 rules (a,b) ↦ (b, f(a,b)), only f = ¬a gives one four-cycle (`THE-OPERATIONAL-SPINE §V`) | none |
| 8 | `Comparison.T_invol`, `Comparison.crossing` | $T_a$ is involutive and $T_aT_x=T_{T_ax}T_a$, for any alternating form on any exponent-two group (Blueprint §03) | `propext` |
| 9 | `Comparison.witness_flip`, `silent_commute` | $T_v=T_aT_{a+v}T_a$ for a common witness (`witness-scalar/Reduction.md`); silent turns commute (`order_matters_iff`, one direction) | `propext` |
| 10 | `release_theorem`, `release_alphabet` | "A legal message exists with an unrestricted alphabet if and only if no conflict has its two ends in one forced class." and "A specified finite alphabet suffices exactly when the graph of classes, with an edge for each conflict, can be colored with that many labels." (`obl-reconciliation-20261220/Release.md`, line 15), the second for any alphabet | standard |
| 11 | `Comparison.T_preserves_B` | "This is a relabeling of profiles that preserves every comparison." (`witness-scalar/Reduction.md`) | `propext` |
| 12 | `symmetry_is_recovery` | Q is recoverable from R exactly when every bijection preserving R preserves Q (sibling FRAMEWORK step 19; the frame-turn result `Q164` is a special case) | `propext` |
| 13 | `perp_perp_iff_covers` | the dictionary's display formula $S \vdash q \iff q \in S^{\perp\perp} \iff \operatorname{Covers}(S, q)$ (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 79) | `Quot.sound` |
| 14 | `Comparison.resid_silent`, `four_name_identity`, `four_name_theorem` | the Four-Name Theorem itself, "For any original positive comparison $D(d,p)=1$, the first extra independent pair exists exactly when some two further original names $x,y$ give an odd number of positive perfect matchings on those four names." (`witness-composition/REPORT.md`, line 23; my replay checked it against the rank test on 251,085 cases, section 1.16), for every comparison space spanned by its original names. Its steps: $x'=x+B(x,p)d+B(x,d)p$ is silent to d and p, "Direct expansion gives the displayed bit as $B(x',y')$.", and the residual map is additive and fixes everything silent to d and p | standard |
| 15 | `ideal_difference_convex`, `convex_is_difference` | Critical.gap_iff: "For ideals A and B, the XOR A △ B is order-convex." and "Conversely if C is convex, both ↓C and (↓C) minus C are ideals, and their difference is C." (`3-studies/exchange-and-witnesses/exponential-29199/Read.md`, line 15), for any reflexive, transitive order | none; standard |
| 16 | `reversible_quotient_iff` | garbage-free reversible execution on a record exactly when equal records stay equal and unequal stay unequal (`zero_record_reversible_iff`, `DICTIONARY.md` §3.3) | standard |
| 17 | `sufficient_record_refines_future` | `compile` is the coarsest sufficient record: any record that fixes the output and is preserved by every step refines the same-future relation (`DICTIONARY.md` row 17; Myhill–Nerode) | `Quot.sound` |
| 18 | `run_prefix`, `conservation` | "**The pair (T,P′) has exactly the distinctions of P.**" for a deterministic policy that chooses each request from the transcript, with a left inverse per request (`obl-final-20261220/Conservation.md`, line 5) | `propext` |
| 19 | `lex_least_is_0_3`, `arrival_least_is_1_2` | contradiction 4, settled as a fact about definitions: on R = [0,1,1,0], q = [0,0,1,1], (0,3) is the least collision in lexicographic order and (1,2) is the least by arrival (least j). Both are collisions, so "least collision" names two different things | `propext` |
| 20 | `fold_inv` | the four-valued `force` fold (`DICTIONARY.md` §3.2) is correct in all four cases, with least witnesses: Infeasible when no case is attained, ForcedFalse/ForcedTrue with the least attained case when all attained answers agree, and Free with the least false and least true witnesses. The record's `ForceDictionary.lean` proves only the Infeasible case (`evalForce_infeasible_iff`); I found no other proof of the other three in the collection | `propext`, `Quot.sound` |
| 21 | `cf_complete`, `derive_without_one`, `derive_with_one` | D5's reach claim, checked there on 300 random trials, now proved for every number of reads: "the closure of probes under `other` and `change` is exactly `{ g ∘ (probes) : g(0,…,0) = 0 }` (300/300 trials)." (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md`, line 37, date unknown). With 1 also available, a target is derived exactly when it is covered | standard |
| 22 | `cycle_parity`, `transfer_theorem` | the Cycle Parity Theorem, "Every closed return agrees between them exactly when δ is a cut." (`3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md`, line 314, dated there 11 to 18 December 2026), for any connected graph, finite or not; and on top of it the transfer theorem, "Some transfer with boundary b is silent ⇔ Lr = b has a solution" (line 326), for any boundary map that reads only the edges. The record's own `Transfer.lean` assumes the first as a hypothesis: "The graph calculation supplies the kernel equality for 'same'" (line 12) | `propext`, `Classical.choice` |
| 23 | `hd_triangle`, `hd_midpoint`, `common_observation_iff`, `anchor_move_threshold` | the Moving Reference threshold: "changing that anchor requires a transition spanning at least $2t+1$ observable registers." (`3-studies/memory-and-records/exchange-visibility/mutual-reference/Results.md`, line 5, date unknown), by the route the source gives: "If two clean arrays differ on at most $2t$ positions, split those positions into sets of size at most $t$ each." (line 75). Proved for every t, every array length and every register alphabet | standard |
| 24 | `determinable_closed`, `joint_outcomes_coarsest` | spec D4: closure under `other` and `change`, and "the coarsest sufficient R is the partition by joint outcomes" (`sources/spec/D4/text.md`, lines 17 and 18) | none; `Quot.sound` |
| 25 | `Bd_well_defined`, `Bd_symm`, `Bd_alternating`, `Bd_nondegenerate`, `four_profiles`, `Comparison.T_linear` | spec F8: the pairing of generated queries is well defined, symmetric, alternating, and "every nonzero profile pairs to 1 with some profile" (`sources/spec/F8/text.md`, line 22); spec F5: "the four profiles always occur" (`sources/spec/F5/text.md`, line 13); spec F18: turns are linear | `propext`, `Quot.sound` |
| 26 | `complete_graph_constant` | spec F4: "_Constant 1 depends on D:_ reachable for K\_n with n even, not for n odd." (`sources/spec/F4/text.md`, line 15), for every n | `propext`, `Quot.sound` |
| 27 | `Comparison.fibres_are_radical_cosets`, `Comparison.span_plus_radical_recovers` | the core of section 1.12's finding that the two structures are one, for every comparison space: two elements have equal commutation records exactly when they differ by an element of the radical, so the fibres are the radical's cosets; and a target B(w,·) with w in span(S) + rad(B) is recovered by the probes in S. The converse is row 70 (Dec 29), and the count 2^(dim V − dim rad B) is row 83 (Dec 30) | `propext` |
| 28 | `cls_strict`, `bounded_futures`, `bounded_futures_words` | spec F21 "Bounded futures suffice" (`spec/F21/text.md`, line 13; checked there on 300 random machines), proved for every machine: on n states, two states that agree on every continuation of length at most n − 1 agree on every continuation. This is one step stronger than the spec's "length ≤ n". The proof counts classes: each refinement that changes the relation adds a class, and there are at most n | standard |
| 29 | `fredholm`, `fredholm_exclusive`, `transfer_witness` | the transfer theorem's witness direction: "A transfer from u to v must appear exactly when some binary vertex marking h satisfies Lh = 0 and hᵤ ≠ hᵥ." (`3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md`, line 333). Proved through the Fredholm alternative over GF(2), for any list of columns: a vector is in their span, or some h is orthogonal to all of them with hᵀb = 1, and never both. The proof is by induction on the columns, with no dimension theory | standard |
| 30 | `cancel_complete`, `cancel_pair` | the dictionary's `cancel` word: even-weight sets on which every record column cancels, "(`\|S\|=2` collisions, `\|S\|=4` $\chi$)" (`DICTIONARY.md`, line 135). Proved as the complete obstruction to XOR-only derivation: a target is an XOR of record columns, with or without the constant 1, exactly when it sums to 0 on every even set that cancels all columns; and a cancelling set of size two is exactly a collision (two cases with equal records). It is the Fredholm theorem of row 29 with the all-ones column added | standard |
| 31 | `inspan_of_combination`, `complete_graph_odd`, `complete_graph_even` | the source's Complete Graph Theorem, for every n: on the complete graph, with its GF(2) Laplacian (1 off the diagonal, n − 1 mod 2 on it), "When n is odd, Jb = 0 for every even boundary. Therefore Lb = b, and the cut selected by the endpoints themselves hides the transfer." and "When n is even it reduces to J. With at least four vertices every endpoint pair must then change a closed return." (`3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md`, lines 349 and 347). The even case uses the witness of row 29: any third site w gives h = e_u + e_w with Lh = 0 and h_u ≠ h_v | standard |
| 32 | `Comparison.compose_gates`, `Comparison.gates_commute_iff` | the Composition Without Axes Theorem, "$$W(a,b)W(c,e)=J^{B(c,b)}W(a+c,b+e).$$" and "two gates commute precisely when $B(c,b)=B(a,e)$" (`3-studies/exchange-and-witnesses/witness-composition/REPORT.md`, lines 119 and 121), for every comparison space, as the source says: "The proof is independent of finite dimension." | `propext` |
| 33 | `Comparison.witness_exists`, `Comparison.witnesses_separate`, `Comparison.partner_characterization`, `shared_sign` | the Shared Sign Theorem, "If two inputs can be probed independently and their joint answer is disagreement, the full joint profile identifies precisely simultaneous partner reversal." (same file, line 129), for any two separating comparison spaces, with the partner characterization it uses: a change that is constant on all witnesses means equal (0) or partners (1) | standard |
| 34 | `two_cliques` | the Two Cliques Theorem, "its cross matrix is the identity exactly when each remaining name compares equally to the two anchors and two distinct remaining names compare positively exactly when their answers to the first anchor agree." (`3-studies/exchange-and-witnesses/witness-composition/REPORT.md`, line 89), for any table with zero diagonal. The Two Anchors duality ⟨a_i, b_j⟩ = δ_ij on inequality (line 69) is a case of it | standard |
| 35 | `Comparison.symplectic_basis`, `Comparison.sumPairs_unique`, `Comparison.even_rank` | spec F4, "their number is exactly `2^rank(D)`, and `rank(D)` is always **even**" (`sources/spec/F4/text.md`, line 13), and F7: every separating comparison space spanned by a finite list has a symplectic basis, and each element has exactly one coordinate list in it. So the space corresponds one-to-one to lists of m bit-pairs: rank 2m, and 2^(2m) elements. The proof builds the basis by projecting the generators with the Four-Name residual map, so the list shortens at each step. The spec's own space, the profiles of D, is built as such a space in row 37 | standard |
| 36 | `Comparison.common_partner`, `Comparison.transport_dichotomy` | the Transport Dichotomy Theorem: on the nonzero states of a separating comparison space, "If every turn can continue on its records, g is constant or injective." (`3-studies/exchange-and-witnesses/transport-cost/README.md`, line 15). So keeping even one distinction while every turn continues forces the record to keep the whole state. The proof follows the source's; for its step "Choose a state pairing positively with all three and use two such turns" (line 17), the element u + w is such a state | standard |
| 37 | `profile_separating`, `profile_even_rank` | spec F4 and F7 for the spec's own space: for every symmetric table D with zero diagonal on finitely many anchors, the profiles P s = Σ_a s_a D(a,·) form a separating comparison space. Its pairing is defined from one chosen coefficient list, and is independent of the choice because D is symmetric. So the profiles correspond one-to-one to m bit-pairs: rank(D) = 2m is even, and there are 2^(2m) distinct queries | standard |
| 38 | `margin_fredholm`, `coupled_margin` | the Coupled Margin Theorem, "Then Bx=d is solvable exactly when the sum of d over every connected component is zero." (`3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/Partial.md`, line 21), for every finite graph. The source checked it "for all simple graphs on at most five vertices" and says its checks "do not formalize the graph proof" (line 29). The proof uses the Fredholm theorem of row 29; the dimension count |E| − |V| + c is row 54 | standard |
| 39 | `walk_cast_sum`, `cycle_parity_general`, `parity_freedom`, `parity_forced` | the Parity Obstruction Theorem in its graph form: "The requested raw equalities can hold exactly when every closed walk has even parity." and "The only remaining answer freedom is one common flip per component. A difference is forced precisely when a connecting path has that parity." (`3-studies/otherness/minimality-from-otherness/README.md`, line 57). This is row 22 generalized to every graph, connected or not. The source's step that builds the graph from histories and questions is a definition and is not formalized here | standard |
| 40 | `conflicting_changes` | the Conflicting Changes Theorem, "A compatible instrument exists **if and only if** no joined histories have opposing observed bits for the same ordered next pair." (`3-studies/otherness/minimality-from-otherness/README.md`, line 43), for any questions and observations. The construction is the source's own: the next answer is the last answer XOR the class's observed bit. My reading of the proof: it never uses the appending rule, so it works for any equivalence on histories; the appending rule only decides which histories count as joined | standard |
| 41 | `cotransitivity` | the Cotransitivity Theorem, "For any consistent set of change observations, a single instrument can realize every individually possible future merger exactly when" D is cotransitive, "D(u,w) implies D(u,v) or D(v,w), for every u, v, w." (`3-studies/otherness/minimality-from-otherness/README.md`, lines 19 and 21). Built on row 40: possible equality is reflexive, symmetric and closed under appending, so once it is transitive, row 40 builds one instrument that realizes all of it | standard |
| 42 | `nodup_length_le`, `capacity_lists`, `capacity_lower_bound`, `regroup`, `repeated_erasure`, `cap_mono_menu`, `noninjective_misses`, `no_finite_machine_forever` | the Reversible Capacity Theorem's lower bound, the Repeated Erasure Theorem and its corollary (`3-studies/exchange-and-witnesses/transport-cost/README.md`, lines 35 to 51), for any finite machine and menu. An internally reversible machine that gives the correct visible result for every word of length at most T, from every clean start, has at least Σ_y c_T(y) states, with c₀ = 1 and c_{t+1}(y) = max(1, max over commands of Σ_{x : f(x) = y} c_t(x)). For one command these counts sum to exactly $N_T=n+rT$, r being the labels outside its image. Hence "No fixed finite internally reversible machine reproduces a noninjective visible command forever from every clean start.", for any menu containing it: with T equal to the number of states, the bound would need one more state than there are. The matching construction is row 44 | standard |
| 43 | `single_pairing`, `profile_span`, `four_name_raw`, `transport_dichotomy_raw` | the comparison structure is built from otherness, not supplied. For any otherness table D (symmetric, zero diagonal) on finitely many names, the comparison space of row 37 pairs single names exactly as D does, B(x,y) = D(x,y), and their rows span it. So the record's Four-Name Theorem holds on raw names exactly as stated, "$$D(x,y)\oplus D(x,d)D(p,y)\oplus D(x,p)D(d,y)=1.$$" (`witness-composition/REPORT.md`, line 27), and the Transport Dichotomy holds on the comparison space of every otherness table | standard |
| 44 | `horNum_lt`, `horNum_inj`, `extend_injection`, `cap_step_mono`, `count_fail_iff`, `count_needed`, `sigma_bound`, `sigma_inj`, `capacity_attained`, `capacity_exact`, `repeated_erasure_exact` | the Reversible Capacity Theorem's construction, so with row 42 it is now exact: "The exact minimum total number of machine states is $N_T=\sum_y c_T(y)$" and "This attains the bound and establishes consistency across all horizons up to the chosen T with a single machine." (`3-studies/exchange-and-witnesses/transport-cost/README.md`, lines 35 and 41), for any finite visible alphabet, menu and horizon. The construction is the source's: give each label y slots 0 to c_T(y) − 1; for each command, number y's predecessor slots in order of the step at which each is first needed (its horizon); then extend that partial injection to a full injective map by pairing the unused slots. With one command, the exact minimum is $N_T=n+rT$ | standard |
| 45 | `transport_difference`, `junction_reduction`, `dstep`, `walk_shift`, `lap_shift`, `lap_core`, `blk_swap`, `junction_collision`, `out_block`, `same_block`, `pos_core`, `junction_seen`, `junction_exact`, `junction_no_cut`, `junction_position`, `junction_classes` | the Junction Theorem's exact rule of collision, for every connected simple network, every pivot choice and every sensor set (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`). The model is the source's: the mod-4 crossing in the frame where the minority reads 1, so that "A legal crossing slides the adjacent token into the vacancy. The nonpivot carrier changes high bit." (line 38). Proved: two starts with the same vacancy give the same answer to every request word exactly when their bit difference is constant on the tokens each sensor can see, the tokens whose block contains an end of the sensor. One half is the source's "Consequently an arbitrary loop at x can permute tokens within blocks but cannot move a token between blocks." (line 40) and its collisions, "If a coordinate is missing, toggle all tokens on one side of its tree edge." (line 60). The other half is its lap argument, "Repeating the lap and first step gives a connected cycle of comparisons on those tokens." (line 48). Also proved: starts with different vacancies are never equivalent ("The position is determined by the set of legal edges, its star.", line 17), and, for networks without cut vertices, "If there are no cut vertices, any one edge suffices." (line 5): one sensor on any edge recovers every relative state. Row 45 takes the block structure of the network as input (each block's entrance from the vacancy, and Whitney's theorem that in a block an edge and any third site lie on a common cycle); row 46 builds it from the graph. The count N = n·2^{r(S)} is row 47 | standard |
| 46 | `walk_to_path`, `two_paths`, `cyc_rot_first`, `cyc_first_edge`, `merge_core`, `oncyc_trans`, `brel_trans`, `gblk_path`, `path_in_class`, `gb_ent_keep`, `gb_cyc`, `junction_exact_graph` | the block structure that row 45 took as given, built from the graph alone, so the exact rule of collision now holds for every connected simple network with nothing supplied. A block is a class of edges: two edges are in one block when they are the same edge or lie on a common simple cycle (the standard definition, with every bridge a two-site block). Proved from scratch: every walk shortens to a simple path; two simple paths to the same site end in edges of one block; two cycles that share an edge merge, so "in one block" is an equivalence; a token's block for the vacancy x is the block of the last edge of any simple path from x, which is independent of the path. From these, each property row 45 used: the entrance structure, "The sites B minus e_B partition all sites except x." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 40), two blocks share at most one site, and Whitney's theorem that an edge and any third site of a block lie on a common cycle | standard |
| 47 | `block_entrance`, `path_through_entrance`, `anc_exists`, `link_same_root`, `anc_const`, `junction_groups`, `token_count`, `seen_count`, `nonroot_count`, `free_count`, `allAssign_cover`, `junction_count` | the Junction Theorem's count, for every connected simple network (at least three sites, each request listed once), every pivot choice and every sensor set: "N = n · 2^r(S)" (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 30), with r(S) exactly as the source defines it, "r(S) = Σ over blocks B meeting D of (|B|−2)" and "+ Σ over vertices v in A ∩ D of (d(v)−1)." (lines 25 and 26). Lean gives a list of n·2^r(S) distinct starts, no two equivalent, with every start equivalent to one of them. The steps: from any vacancy each block has exactly one site that is not its token (its entrance), so a block B has \|B\|−1 tokens; the blocks that meet D, linked through shared sensor ends, form a forest, with each group having exactly one root (parents through entrances; roots exist by induction on path length; linked blocks share a root); so the free coordinates number (seen tokens) − (groups) = r(S) from every vacancy. A is taken as the sites in two or more blocks; row 48 proves these are exactly the cut vertices. The source's other two lines are row 51 | standard |
| 48 | `walk_to_path_sub`, `cyc_edges_at`, `cut_of_two_blocks`, `two_blocks_of_cut`, `cut_iff`, `rS_cut` | the cut vertices of row 47's r(S), as the source states them: "Write A for the cut vertices, d(v) for the number of blocks containing v" (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 23). A site lies in two or more blocks exactly when removing it disconnects the network (two other sites that no walk avoiding it joins). So r(S) with A read literally as the cut vertices is the same number, and row 47's count holds for the source's r(S) as written | standard |
| 49 | `bdeg_two`, `two_blocks_at`, `block_leaves`, `block_cut_or_all`, `minimum_placement` | the Minimum Placement Theorem's characterization, for every connected simple network with at least three sites: "For connected G, a sensor set recovers X iff it is nonempty and its endpoints include every cut vertex." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 64). Recovering X means: equivalent starts have the same vacancy and the same bits up to common complement off it. The source's two steps are proved as stated: "Conversely every block in a graph with more than one block contains a cut vertex." (line 66), so covering the cut vertices makes every block meet a sensor and leaves one root; and "Necessity follows because an uncovered cut vertex loses d(v)−1 positive-weight coordinates." (line 66): with the vacancy at an uncovered cut vertex, two of its blocks are separate roots, which gives an exact collision. The theorem needs one site to exist, as the source's n ≥ 3 supplies. The exact minimum is row 50 | standard |
| 50 | `matching_ends`, `matching_le`, `placement_lower`, `placement_upper`, `placement_minimum` | the Minimum Placement Theorem's exact minimum, max(1, \|A\| − ν(G[A])) sensed edges, for every connected simple network with at least three sites. Lean proves: a largest matching M₀ of the cut vertices exists; every recovering bank has at least max(1, \|A\| − \|M₀\|) edges; some recovering bank has exactly that many. Both directions are the source's: "Use a maximum matching of the graph induced by the cut vertices, then cover each unmatched cut vertex by any incident edge." and "In the converse direction assign each required vertex to one selected incident edge. Edges assigned two vertices form a matching." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 72). The further count for an installed bank, \|U\|−ν(G[U]), is row 57 | standard |
| 51 | `ref_spec`, `junction_fibre`, `junction_fibre_states` | the Junction Theorem's last two lines, "Extra bits to recover the relative state" and "Exact labels in each residual fibre" (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, lines 31 and 32), for every connected simple network, pivot choice and sensor set. From any start, exactly 2^(n−1−r(S)) bit patterns (bit false at the vacancy) give the same answers; each relative state is a pattern and its complement, both in the fibre, so the fibre holds exactly 2^k relative states with k = n−2−r(S). By the recovery theorem (row 1), an extra label recovers the relative state exactly when it separates every fibre, so k bits are needed and the omitted coordinates supply them | standard |
| 52 | `jequiv_append`, `jequiv_step`, `records_commute`, `simultaneous_descent` | the Simultaneous Descent Theorem's structural core, for any two sensor banks S and T on a connected network with at least three sites (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, section 3). The record of S and T together is the pair of their records. The two records commute: a start joined to another S-then-T is also joined T-then-S (the bit differences form a parallelogram). So the common record C, starts joined through a common start, is an equivalence, and: "Two reports have a common start exactly when their positions and shared coordinates agree." and "Any common target recoverable from both records is already recoverable from C." (line 86), with C read as this common record. C is also stable under a common request: "Equal local records have equal available moves and equal successor records by prepending the request to future tests." (line 88). Its count, 2^\|F(S) ∩ F(T)\| classes of C per position, and the two-bank inclusion–exclusion identity are row 56; the marginal-gain identity is row 53 | standard |
| 53 | `ds_append`, `rS_ind`, `rS_submodular` | the source's "The joint rank is the weight of the union, so a sensor's marginal gain can only decrease when more sensors are already installed." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 90): the binary rank r(S), which rows 47 and 48 prove is the base-2 logarithm of the number of classes at each position, is submodular. For banks S ⊆ S' (by sensor ends) and any bank T, r(S' ∪ T) + r(S) ≤ r(S ∪ T) + r(S') | standard |
| 54 | `crep_spec`, `crep_eq`, `solvable_count`, `inspan_iff`, `pow2_eq`, `sols_translate`, `margin_dimension` | the Coupled Margin Theorem's dimension count, for every finite graph (each edge listed once): "When it is solvable, the solutions form an affine space of dimension" \|E\|−\|V\|+c, with c "the number of connected components, including isolated vertices." (`3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/Partial.md`, line 21). Lean counts the edge assignments x with Bx = d: exactly 2^(\|E\|−\|V\|+c) when one exists. The source's route is a spanning forest and rank–nullity (rank B = \|V\| − c, then "rank-nullity gives the dimension of the solution space.", line 23); Lean's route counts instead: the solvable demands number 2^(\|V\|−c) (free off one listed vertex per component, by row 38's criterion), every solvable demand has as many solutions as the homogeneous system (translate by one solution), and the 2^\|E\| edge assignments split among the demands | standard |
| 55 | `xs_split3`, `sSum_split`, `uSum_split`, `three_block_decouple`, `three_block` | the Three-Block Radical Completion Theorem, for every finite graph of free exchange pairs, every selection t and every demand b: "Then a correction exists exactly when the sum of b on every component of each following graph vanishes." (`3-studies/exchange-and-witnesses/relationship-quotient/obelisk-lcs-reduction/eight-rows/Partial.md`, line 33). The correction is a choice of free pairs whose sums from each vertex to its selected and to its unselected neighbours both equal b (Δt = b and Δ1 = 0). As the source says, "These are independent edge sets. Apply the Coupled Margin Theorem separately to each." (line 35): Lean splits the system into the blocks E11, E00 and E10 and applies rows 38 and 54. The source had called this "a written proof" (line 37) | standard |
| 56 | `rS_incl_excl`, `jequiv_shift`, `jequiv_xbit`, `descent_count`, `joinrec_shift`, `descent_count_any` | the Simultaneous Descent Theorem's count, for any two sensor banks S and T on a connected simple network with at least three sites. The source: "For banks S and T, write C for position together with their common coordinates F(S) ∩ F(T)." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 82), and "Q(S ∪ T) ≅ Q(S) ×_C Q(T)" (line 84). Proved: with r_shared the coordinates both banks activate (internal coordinates of blocks both banks meet, and junction coordinates at shared cut-vertex ends), r(S ∪ T) + r_shared = r(S) + r(T); and every class of the common record C at a position holds exactly 2^(n−1−r_shared) bit patterns, so C has 2^(r_shared) classes per position. With row 52, the joint record is the fibred product over a common record of exactly the shared rank | standard |
| 57 | `pmatching_ends`, `cover_lower`, `cover_upper`, `installed_minimum` | the Minimum Placement Theorem's last clause, "For a nonempty installed bank the exact further count is" \|U\|−ν(G[U]) "for the uncovered cut vertices U." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 72). For every nonempty installed bank S₀ of edges: a largest matching M₀ among the uncovered cut vertices exists; every bank F that completes S₀ to a recovering bank has at least \|U\| − \|M₀\| edges; and some completion has exactly that many. The covering bounds are proved for any set of required sites, by the same assignment and matching argument as row 50 | standard |
| 58 | `alt_prod`, `incl_excl_bool`, `rS_family` | the source's "For any nonempty list of sensors the alternating inclusion–exclusion intersection weight counts coordinates activated by all of them." (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, line 90), for any nonempty family of sensor banks: the alternating sum, over the nonempty sub-families J, of (−1)^(\|J\|+1) times the rank of J's union equals the weight activated by every bank (blocks met by all, and cut-vertex ends shared by all). The proof is pointwise: the rank counts covered blocks and covered ends with weights, and over sub-families the alternating sum of "covered by the union" is "covered by all" | standard |
| 59 | `xs_reindex`, `sB_self`, `sB_symm`, `two_L`, `triple_witness`, `witness_upper`, `perp_half`, `perp_size`, `witness_lower`, `one_bit_witness` | the One Bit Witness Theorem, in every dimension 2m: "The smallest possible number of states reading 1 is m." (`3-studies/exchange-and-witnesses/transport-cost/README.md`, line 23). The space is the standard binary one: coordinates paired by a fixed-point-free involution J, with B(x, y) = Σ x_i y_(J i), and L one coordinate from each pair (\|l\| = 2\|L\| is proved). Upper bound, as the source does it: "Choose m independent mutually perpendicular basis directions, one from each coordinate pair." (line 25); for each positive pair a translated triple holds one or two marks, never three, so some preparation reads differently after the two orders. Lower bound: "Conversely with fewer than m marks the perpendicular of their span has dimension greater than m and therefore contains a positive pair." (line 27). Lean proves it by counting rather than dimension: each mark at most halves the perpendicular set, so it has at least 2^(2m−k) states; if it held no positive pair, row 29's Fredholm theorem would put it inside the marks' span, of at most 2^k states, forcing k ≥ m. Both orders of that pair fix every mark, so the detector misses it. (My NEXT.md had listed this as needing a dimension count for isotropic subspaces; counting suffices.) | standard |
| 60 | `tri_code`, `cell_code`, `rt_period`, `code_value`, `horner_diff`, `A_mod4`, `identifies_of_cover`, `spike_seq`, `spike_cell`, `cover_of_identifies`, `single_orbit`, `spike_orbit_criterion`, `spike_orbit`, `missed_count`, `thirty_three`, `fifteen_fail` | the Single Orbit Theorem from grid positions, for every odd n ≥ 3: "A subset $S$ of tests identifies every nonzero grid row exactly when" coverage is at least n − 1, that is, at most one digit position is missed (`3-studies/exchange-and-witnesses/clock-free/Grid.md`, line 16). Rows are y = j/D with D = (3^n − 1)/2, and test t reads the cell ⌊18·(3^t·j mod D)/D⌋. The record's own Lean starts from the coded tests; its README says "The elementary bridge to the circle is a written argument." (`3-studies/exchange-and-witnesses/clock-free/GridLean/README.md`, line 18). Here that bridge is proved: with 4r = bM + A, the cell is 9b_t + 3d_t + d_(t+1); tripling sends (b, A) to ((b + d) mod 2, 3A mod M); A_t is the base-3 number of the next n digits; rebasing at any selected test works because tripling is invertible mod D; one missed digit is fixed by A ≡ 2b (mod 4). Necessity uses the spike rows (half-bit 1, one digit 2). Also proved: "The same criterion holds for just the 33 starts of the orbit of $j=(D+1)/2$ under multiplication by 9 modulo $D$." (line 22), as `spike_orbit_criterion` and `spike_orbit`; the count form \|S ∪ (S+1)\| ≥ n − 1 (`missed_count`); and at n = 33 the tests 0, 2, …, 30 identify every row while 0, 2, …, 28 do not. That the four-wire report is equivalent to the cell (line 10) is now proved too (row 66). `checks/forced_replays.py` part 4 also checks it as `covers` both ways on every row for n = 3, 5, 7 and on 3,000 sampled rows at n = 33, and checks the criterion on the reports themselves for all 168 subsets at n = 3, 5, 7 | standard |
| 61 | `cube_collision`, `cube_even_zero`, `cube_even`, `odd_cube_bound`, `build_retarget`, `build_then`, `build_join`, `panel_one`, `panel_threshold`, `sinc_odd`, `sinc_lower`, `build_sinc`, `sinc_upper`, `sinc_curve`, `and_curve` | the encode budget J_w (`encode`, row 28 of the dictionary), with the dictionary's own recursion: Build(0, V, T) when T is affine in V, and Build(k + 1, V, T) when some product a ∧ b of affine a, b gives Build(k, V ∪ {a ∧ b}, T). "All outputs share one bank" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 93). `other` is free and each `change` costs 1. J_w(f) is the least k for which some panel of at most w readings, built with k products, covers f under a free decoder. **The Odd Cube Lemma** (`cube_even`): on a cube of d coordinates, k products read through w outputs with k + w < d give an even sum under every decoder. The proof makes the product's first factor a coordinate by an affine involution, then halves the cube, where the product is affine. **Corollary** (`odd_cube_bound`): if f sums to 1 over any cube on which the inputs read affinely, every covering panel has d ≤ k + w, so J_w(f) ≥ d − w. Also proved: J₁(f) = c_∧(f), the multiplicative complexity (`panel_one`); and the dictionary's threshold E(s, w) = 1 exactly when s < J_w(f) (`panel_threshold`). **Exact curve** (`sinc_curve`): for subset incidence [u ⊆ x] on 2D inputs, J_w = 2D − min(w, 2D) for every D and every w ≥ 1. The lower bound is the odd cube (3^D pairs); the upper bound chains the D factors ¬u_i ∨ x_i and forwards raw pairs. The record states this curve for `subsetIncidence` in `3-studies/computation/pnp-cycle5/REPORT.md` (Mathlib Lean, not checkable here); its "Exact curves verified in Python" covered D ≤ 3. `and_curve` is the dictionary's example: J₁(x ∧ y) = 1 and J₂(x ∧ y) = 0 | standard |
| 62 | `decomp`, `swap_wire_fix`, `swap_wire_move`, `wire_forms`, `dot_form_ok` | the result titled Only two interaction laws (section 3.1, advance 14), for every number of endpoints n ≥ 3. Wires are e_i + e_j; their span is the even vectors. A binary form that is bilinear and alternating on the even vectors, and unchanged by swapping any two endpoints other than endpoint 0, is either zero (silence) or the dot product, the parity of shared incidence (`wire_forms`). The proof writes every even vector as a sum of wires e₀ + e_i; the swaps make every off-diagonal value f(e₀ + e_i, e₀ + e_j) one common bit a; and the result is a times the dot product. Conversely the dot product is bilinear, alternating on even vectors and unchanged by every swap (`dot_form_ok`), so both laws survive. The hypothesis is weaker than the source's: renamings that fix one endpoint already force the result. Before this, the result was checked for 3, 4 and 5 endpoints only (replay 19) | standard |
| 63 | `and_collapses`, `fusion_forced`, `fusion_xor_works` | XOR forced at the fusion boundary (section 3.1, advance 15), for arbitrary domains A, B and H, finite or not. Readings f(a, h) and g(b, h) share h, which is essential to each (some private value sees two values of h read differently). If a nonconstant decoder D(f, g) never depends on h, then D is XOR or its complement, and for any base point h₀ there is one field u with f(a, h) = f(a, h₀) + u(h) and g(b, h) = g(b, h₀) + u(h) (`fusion_forced`). The proof sorts the 16 decoders: a constant or one-sided decoder contradicts essentiality; each of the 8 AND-like decoders collapses to a constant output (`and_collapses`); only the two XOR forms remain, and then f + g is free of h, which defines u. Conversely XOR with a common field never depends on h (`fusion_xor_works`). The source: "We did not have to supply the common function u in advance." (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-1fdf0f09ab734d77-Fork-S13-midnight-native-rate-reconstruction.md`). Before this, the result was checked on three small domains (replay 18) | standard |
| 64 | `bnm_absorb`, `bnm_step`, `bnm_mid`, `count_weight`, `count_rename`, `envelope_bound`, `envelope_bound0` | the counting step of the Sharp Coherent Envelope Theorem (`3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md`, section 5), for every k. The source's upper bound: "Specify a character by an arbitrary subset of the other k components, then set the fixed component's membership by the even-parity constraint. Orbits preserve subset cardinality." (line 128). In Lean: even subsets of components 0..k that are pairwise related by renamings fixing component 0 number at most C(k, ⌊k/2⌋) (`envelope_bound`). Renamings keep the weight on the other k components (`count_rename`); dropping component 0 is one-to-one on even subsets; there are C(k, j) subsets of weight j (`count_weight`); and the middle binomial is the largest (`bnm_mid`, from the absorption identity). At rank zero, with no fixed component, such a family has one common weight j and at most C(k + 1, j) members (`envelope_bound0`). Binomials are defined by Pascal's rule, since core Lean has none. **Scope:** this is the counting step only. The decomposition into blocks of order N·\|O\| (section 4) is checked by exact computation through 7 sites (1.16 item 34), not proved; attainment needs the graph construction and is checked there too | standard |
| 65 | `swmul_assoc`, `swmul_one`, `swmul_inv`, `swdual_dual`, `survives_flip` | the dictionary's signed words (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, row 05: i^p X^x Z^z with product phase p + q + 2⟨z, u⟩ mod 4) form a group on any number of cells: the product is associative (`swmul_assoc`), the empty word is the identity, the evaluator's inverse (x, z, −p − 2⟨z, x⟩) is a right inverse (`swmul_inv`), and row 18's dual (z, x, p + 2⟨x, z⟩) is an involution (`swdual_dual`). Consequence, for every n: "A logical Pauli word survives conjugation by" X on every cell exactly when its number of Z-type letters (Z, Y, or the real J = XZ) is even (`survives_flip`; `3-studies/memory-and-records/neutral-records/README.md`, line 27). These are the rules `checks/obl_eval2.py` uses for `word` and `enact`; before this, the survival rule was checked for n = 1 to 3 (1.16 item 19) | standard |
| 66 | `wires_of_q`, `cancel_mul_mod`, `rho_pos`, `wires_iff_cell`, `rt_pos`, `wire_single_orbit` | the clock-free grid's own readout: "A report is equivalent to the cell $i=\lfloor18y\rfloor$." (`3-studies/exchange-and-witnesses/clock-free/Grid.md`, line 10). For a grid point y = a/D with D odd and not divisible by 3 (the source: "D is coprime to 18") and 0 < a < D, the four bins ⌊9{y}⌋, ⌊9{y + 1/2}⌋, ⌊9{−y}⌋, ⌊9{1/2 − y}⌋ and the cell ⌊18y⌋ determine each other (`wires_iff_cell`). With 18a = qD + ρ, coprimality gives 0 < ρ < D (`rho_pos`), and each bin is an explicit function of q, checked for all 18 cells (`wires_of_q`); the first two bins recover q. Every test position 3^t·j mod D stays nonzero (`rt_pos`), and D = (3^n − 1)/2 is odd and not divisible by 3, so the Single Orbit Theorem holds for the wire reports themselves (`wire_single_orbit`). This closes the step row 60 had left to computation | standard |
| 67 | `prescribe`, `perp_perp`, `turn_forced`, `turn_exists`, `turn_needs_nondeg` | **The Turn Forcing Theorem.** The dictionary's turn: "Endogenous transvection $T_a(x) = x \oplus B(a,x)a$ (unique nonidentity $B$-symmetry fixing $a^\perp$)." (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 124, row 12; file date unknown, copied Dec 22). Proved for every comparison space whose comparison separates (only 0 is silent with everything), of any size, finite or not: a map onto the space that keeps every comparison and fixes every vector silent with a is the identity or $T_a$ (`turn_forced`). $T_a$ is such a map and is not the identity when a ≠ 0 (`turn_exists`). The proof: keeping comparisons and being onto makes the map additive; its change d(x) = g(x) + x is silent with all of $a^\perp$, so d(x) is 0 or a; and d is additive, so it is 0 everywhere or a exactly on the vectors active with a. **Sharp** (`turn_needs_nondeg`): if some nonzero r ≠ a is silent with everything, x ↦ x + B(a,x)r is a third such symmetry. So the dictionary's uniqueness needs a separating comparison, which the core's quotient $V=F_2^m/\ker M$ supplies (section 1.18, layer 2). **Mine:** this settles the record's advance 20 in general (section 3.1) | standard |
| 68 | `prod_turn`, `prod_jacobi`, `prescribe3`, `span2`, `vec_trans`, `fix_move`, `pair_trans`, `form_pair`, `pair_invariant`, `seven_bits`, `edges`, `B_L`, `transfer`, `two_triples`, `jacobi_dichotomy`, `production_forced`, `silence_survives`, `sum_survives_but_fails` | **The Production Forcing Theorem.** The dictionary's `produce`: "Jacobi-unique positive production $F(x,y) = B(x,y)\cdot(x \oplus y)$" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 126, row 14). The record's argument, Dec 18 session (per the folder's coverage table): the symmetry classification "yields 2³·4²=128 possibilities"; "Adding cyclic cancellation of the three nested returns leaves F(x,y)=B(x,y)(x+y)." (`3-studies/whole-picture-and-reviews/blueprint-01a288cc/proofs/README.md`, lines 69 and 71). Its Lean, `Gate.cyclicUnique`, "checks the local code obstruction" in one eight-dimensional space; the classification and sufficiency are written by hand there. **Proved here for every separating comparison space, with a weaker premise** (only the turns, not all symmetries): (i) produce respects every turn and cancels cyclically (`prod_turn`, `prod_jacobi`); (ii) turns act transitively on nonzero vectors and on independent ordered pairs with the same comparison (`vec_trans`, `pair_trans`); (iii) so every turn-respecting operation is fixed by seven bits, F(a,0) = αa, F(0,a) = βa, F(a,a) = γa, and F(a,b) = pa + qb with one (p, q) for silent pairs and one for active pairs (`seven_bits`): at most 2⁷ = 128; (iv) cyclic cancellation at (0,0,a) and (a,a,a) makes α = β = γ = 0 (`edges`); (v) on one independent triple x, y, z with x, y silent and z active with x only, cancellation at (x,y,z) and (x,x+y,z) leaves exactly silence and produce (`two_triples`, a finite check over 16 bit patterns, carried to the space by `transfer`). Results: **the Jacobi Dichotomy** (`jacobi_dichotomy`): when a silent independent pair exists, a turn-respecting operation that cancels cyclically is silence or produce; **the Production Forcing Theorem** (`production_forced`): with no extra premise on size, one that also produces once (some F(a,b) other than 0, a and b) is produce. Both premises are needed, as the record says: "Without productivity the zero rule survives. Without cancellation the unrestricted sum survives." (`3-studies/whole-picture-and-reviews/blueprint-01a288cc/proofs/README.md`, line 71); checked as `silence_survives` and `sum_survives_but_fails`. **Mine, exhaustive on four ports** (`checks/produce_count.py`, log `checks/produce_count.log`; B and the turn built from `other` and `change`): the 128 seven-bit rules are 128 different operations and all respect every turn, so the bound is attained. 56 of them produce, and cyclic cancellation leaves silence and produce. The record's terminal test also replays exactly: "Requiring silence on (A C), ((A A) A), (B (C A)) narrows 56 → 16 → 4 → 1." (`3-studies/obl-language/word-spectrum-01a288cc/README.md`, line 68). By hand, the three silences force p₀ = 0, then β = γ = 0, then q₀ = α = 0. Its fixed-reader chain does not replay; see What I could not check | standard |
| 69 | `turns_determine`, `braid_forced`, `braid_works` | **The braid is forced.** The dictionary: "Effect-preserving passage $R(a,x) = (T_a(x), a)$ ($T_a T_x = T_{T_a x} T_a$; generates $Q_8$ on 3 places)." (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 125, row 13). Another copy states the uniqueness: "unique effect-preserving passage T_a T_x = T_y T_a" (`3-studies/otherness/grounding-29199/definitions.md`, line 231; date unknown). Proved for every separating comparison: a turn determines its vector (`turns_determine`), so $T_y T_a = T_a T_x$ holds only for $y = T_a(x)$ (`braid_forced`), and it does hold (`braid_works`). **Mine, the Q₈ part** (`checks/braid_q8.py`, log `checks/braid_q8.log`; exhaustive on the example, not Lean). The example says: "Functional 3-slot factor passage P^2 = (L R R)(L R R) maps [a, a, b] -> [c, c, b]" and "separates identity (0) from central sign P^2 = -I (1)" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl`, lines 10 and 15; file date unknown). With B and the turn built from `other` and `change`: P² does map [a, a, b] to [c, c, b]; P has order 4, and P² commutes with every braid move, the file's central sign. P and one conjugate generate a group of order 8 with one involution and six elements of order 4, which is Q₈. But the two braid moves themselves generate more: a group of order 24 on the 8 reachable registers, with 1, 1, 8, 6 and 8 elements of orders 1, 2, 3, 4 and 6. Those are the counts of SL(2,3), which holds Q₈ as a normal subgroup; the check confirms Q₈ is normal here. So "generates Q₈" is true of the passage P and its conjugates, not of the braid moves | standard |
| 70 | `perp_perp_span`, `commutation_covers_iff` | **The Double-Perp Theorem for commutation records**, the converse of row 27: for every comparison space, finite or not, and every finite probe list S, the probes recover the target B(w,·) exactly when w is a sum of probes plus an element of the radical (`commutation_covers_iff`). This is the dictionary's $S^{\perp\perp}$ (row 13 above) computed for the commutation form, and it is the general form of section 1.12's finding that the radical index and the test are one structure. The proof needs no dimension count. Induct on S: if the first probe s is already recovered by the rest, drop it. Otherwise some z₀ is silent with the rest and active with s. Then w + B(w, z₀)s is recovered by the rest, because each test vector z can be corrected to z + B(s, z)z₀, which is silent with every probe | standard |
| 71 | `ChangeForced.table_core`, `change_forced`, `and_not_affine` | **`change` is the only paid word, up to free words.** The dictionary's row 10 makes `change` the AND of two readings, with paid cost 1, and row 09 makes `other` free (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, lines 121 and 122). Proved: every two-input Boolean gate that is not affine equals AND after free `other` and constants on its inputs and output, and AND equals that gate the same way (`change_forced`; the finite core is a check of all 16 gates, `table_core`). AND is not affine (`and_not_affine`). So a cost that pays for one nonlinear gate pays the same for any other, and the choice of AND as the paid word is not a supplied premise | `Quot.sound` |
| 72 | `BilinearForced.bilinear_forced`, `compositional_needed` | **Bilinearity is forced by compositionality.** The dictionary's `compare`: "Evaluates symmetric irreflexive $D(u,v)$ on atoms and bilinear $B(s,t) = m(s)^\top D m(t)$ on profiles." (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 120, row 08). Bilinear is stated there, and advance 14 lists it as supplied. Proved, for any set of profiles with a fusion that is commutative, has an empty profile, and cancels itself (s ⊕ s = empty): suppose the comparison of a fused profile with u is a fixed function f of the two parts' comparisons with u, and the empty profile is silent. Then the comparison is additive, B(s ⊕ t, u) = B(s, u) ⊕ B(t, u), for all s, t and u (`bilinear_forced`). The proof reads f at three realized points: (s, empty) gives f(b, 0) = b, (empty, t) gives f(0, 1) = 1, and (s, s) gives f(1, 1) = 0. With the symmetry the dictionary states, B is bilinear. The premise is needed: the reading "s is not empty" is silent on the empty profile but is neither additive nor compositional (`compositional_needed`) | none (`bilinear_forced`); `propext` |
| 73 | `rule7_turns`, `rule7_complete`, `coeff_unique`, `rule7_inj`, `rule7_productive`, `Count7.count` | **Exactly 128 → 56 → 1**, the dictionary's row 14 count, in every separating comparison space with a silent and an active independent pair (any space with a silent independent pair has both). Each of the 128 seven-bit rules respects every turn (`rule7_turns`). Every turn-respecting operation equals one of them at every point (`rule7_complete`). Different bits give different operations (`rule7_inj`, from the uniqueness of coefficients on an independent pair, `coeff_unique`). So there are exactly 128. A rule produces exactly when a pair kind that occurs has both its bits set (`rule7_productive`), and 56 of the 128 bit patterns do (`Count7.count`). Of those, cyclic cancellation keeps one, produce (row 68). Row 68's four-port replay (`checks/produce_count.py`) agrees | standard |
| 74 | `FreeCompare.free_affine`, `free_wire_forms`, `dotFm_ok`, `names_needed`, `free_compositional` | **Compositionality is not a premise: the price of `compare` gives it.** The dictionary prices `compare` at 0 paid changes (row 08's cost column, `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 120). With one side fixed as the anchor, the reading of the other side is then a formula in the dictionary's free words: bits, reads and `other` (rows 06, 07 and 09). Such a formula is affine (`free_affine`, by induction on the formula; one `change` would cost 1). **My reading of the price:** with both sides varying, even the dot product needs products of the two sides' bits, so the price can hold only with one side fixed (`SEMANTICS.md`, choice 9). **The Free Comparison Theorem** (`free_wire_forms`): on wires among n ≥ 3 endpoints, a comparison that is priced at 0 for each anchor, symmetric, self-silent and unchanged by swapping any two endpoints is silence or the parity of shared endpoints. Bilinearity, compositionality and the silence of the empty profile are not assumed; they come out. The proof: the price makes the comparison affine in each side, so its only part that is not bilinear is λ(u) ⊕ λ(v), where λ(u) is the comparison of u with the empty profile. λ is additive and unchanged by swaps, and a swap through endpoint 0 makes it zero on every wire. Then row 62 applies. Both laws are priced at 0 (`dotFm_ok`). **Sharp** (`names_needed`): u₀ ⊕ v₀ is priced at 0, symmetric, self-silent and unchanged by every swap that fixes endpoint 0, and it is neither law. So the swaps through every endpoint are used. That is what ports that carry only equality give: "Allocates metric-free boundary atom" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 113, row 02). On profiles of any kind, price 0, symmetry and a silent empty profile give compositionality with XOR (`free_compositional`), which is row 72's hypothesis | standard |
| 75 | `FusionTie.tie_lets_and_survive` | **Independent variation at fusion is the absence of a supplied relation.** Row 63 assumes that the readings vary over the full product of the private and shared values (advance 15). The dictionary's `model`: "Isolates carrier, port set, ordered cases, and declared laws; forbids implicit cross-model casts." (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 112, row 01). So two parts from separate models vary over the product unless a law relating them is declared. Lean (`tie_lets_and_survive`): tie the private parts together (a = b), and AND survives, with f = a ∨ h and g = b ∨ ¬h. On the full product the same decoder fails. **Mine, exhaustive** (`checks/fusion_domains.py`, log `checks/fusion_domains.log`): of the 255 nonempty domains in the 2 × 2 × 2 cube, exactly 9 force XOR. In all 9 the shared value varies freely with every allowed private pair. Some of the 9 correlate the private parts, for example the three pairs other than (1, 1). So the premise can be weakened but not dropped, and what breaks it is a supplied tie | none |
| 76 | `Interaction.inter_symm`, `inter_self`, `inter_empty`, `inter_additive`, `one_change_is_the_table`, `free_is_silent`, `table_realized` | **The comparison is the interaction term of the paid word** (my reading at first; for signed words it is the record's own commutation form, row 82). For a reading R of profiles, take its interaction term R(u ⊕ v) ⊕ R(u) ⊕ R(v) ⊕ R(empty): what the reading of a fusion shows beyond the readings of its parts. For every R it is symmetric, self-silent and silent with the empty profile (`inter_symm`, `inter_self`, `inter_empty`). When R is a formula in which no `change` sits under another, the term is additive in each side, so it is a bilinear comparison (`inter_additive`). A formula of free words interacts with nothing (`free_is_silent`). One `change` on cells 0 and 1 gives u₀v₁ ⊕ u₁v₀ (`one_change_is_the_table`), the record's two-port table `compare = [[0, 1], [1, 0]]` (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl`, line 5). Every table is reached: the reading that pays one change per active pair has that table's bilinear form as its interaction term (`table_realized`). The record's F9 goes the other way, computing the product from the comparison: "Available when two input-dependent readings can occupy transverse axes A, Z", with B(pA, qZ) = pq (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md`, line 6; date unknown). So `compare` and `change` are two faces of one thing: a comparison table records which products a reading pays for. On this reading, the symmetry and self-silence of `compare` are not premises | standard |
| 77 | `Prices.table_core`, `rev2_affine`, `rev2_no_change`, `extra_bit_suffices`, `other_free` | **The prices follow from steps that erase nothing.** The dictionary prices `other` at 0 and `change` at 1: "free disagreement" and "paid crossing = 4-mark rewiring failure" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, lines 59 and 60). D5 links the price to an extra bit: `other` "is a CNOT-level (Clifford) operation with no ancilla" and `change` needs a Toffoli (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md`, line 44; date unknown). Proved: every step on two bits that erases nothing is affine in both outputs (`rev2_affine`; a finite check of all 256 two-bit steps, carried to every step). So no such step outputs AND or any other nonaffine gate (`rev2_no_change`). One extra bit suffices for every gate: (x, y, z) ↦ (x, y, z ⊕ g(x, y)) (`extra_bit_suffices`). And `other` overwrites one input without erasing: (x, y) ↦ (x, x ⊕ y) (`other_free`). So the price of a two-input word is the number of extra bits an erasure-free step needs: 0 for `other`, 1 for `change` and for every other nonaffine gate (row 71). Put plainly: a free word can overwrite one of its inputs without erasing anything; a paid word must write somewhere new. This is section 1.15's repair principle applied to one step | standard |
| 78 | `Types.rename_invariant_iff_pattern`, `pattern_is_invariant`, `self_cancel_exponent_two`, `bit_fusion_is_xor` | **The type of `port` is name-freedom.** Row 02 gives a port nothing but equality: "Allocates metric-free boundary atom" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 113). Proved: a law on k-tuples of atoms that is unchanged by every swap of two atom names takes equal values on any two tuples with the same pattern of equal entries (`rename_invariant_iff_pattern`; the proof builds the renaming from swaps, one new atom at a time). Conversely, a law read through that pattern alone is unchanged by every swap (`pattern_is_invariant`). So ports that carry only equality and a law that supplies no names are one condition, the one row 74 uses. **Values.** Row 09's self-cancellation (line 59), with a silent value, makes every value its own inverse (`self_cancel_exponent_two`). On two values the only such fusion is XOR (`bit_fusion_is_xor`), which reaches row 63's conclusion from row 09 alone. **Mine, not in Lean:** a commutative, associative fusion in which every value is its own inverse makes the values a vector space over F₂ (standard algebra), so a reading with more than two values is a tuple of bits. That one bit is the unit is minimality, not a theorem here | standard |
| 79 | `PriceCheck.turn_in_place`, `braid_in_place`, `PriceCheck2.produce_not_in_place`, `produce_not_affine` | **The price column checked against the in-place principle of row 77.** `turn` and `braid` overwrite an input without erasing, (a, x) ↦ (a, T_a x) and (a, x) ↦ (T_a x, a), in every comparison space (`turn_in_place`, `braid_in_place`), as their price 0 says. `produce` does not. On the record's two-port space, with x = (1, 0) fixed, two different y give the same value (`produce_not_in_place`), and y ↦ B(x, y)(x ⊕ y) is not affine (`produce_not_affine`). So computing `produce` from bits needs at least one paid step, yet the dictionary prices it at 0 (row 14). Listed as contradiction 18; Billy ruled cost 1 (row 80) | standard |
| 80 | `ProducePrice.pigeon`, `pts_zero`, `no_register`, `produce_needs_register`, `Comparison.produce_one_register` | **`produce` costs exactly one extra register**, the price Billy ruled on Dec 30 (contradiction 18). Lower bound, on the record's two-port space: no step on two registers that erases nothing can output `produce` in either register (`produce_needs_register`). Five different input pairs give `produce` = 0 (`pts_zero`), so their other registers would need five different values out of four (`pigeon`, `no_register`). Upper bound, in every comparison space: (x, y, z) ↦ (x, y, z + produce(x, y)) erases nothing, and with z = 0 its third register is `produce` (`produce_one_register`). So `produce` stands to registers as `change` stands to bits (row 77): it cannot be done in place, and one extra place is enough | standard |
| 81 | `Inevitability.exists_rg`, `unique_rg`, `one_per_class`, `mem_allL`, `allL_nodup`, `count_classes`, `ten_inputs`, `shorter_eq` | **Inevitability's count, for every n.** The record: "An exact record of how $n$ named inputs can respond to later connections can require $(3^n+3)/6$ bits in the worst case, for $n\ge1$." (`3-studies/otherness/inevitability/README.md`, line 9; Dec 11), counted as "For $n\ge1$, the three constant tuples give one orbit." (`3-studies/otherness/inevitability/boundary.md`, line 94). Proved: every three-colour response of n named inputs can be relabelled into first-appearance order, that is all 0s, or 0s then a 1 then anything (`exists_rg`). A relabelling of such a list that is again in that order changes nothing (`unique_rg`). So each relabelling class holds exactly one such list (`one_per_class`). The enumeration of responses holds each list of length n exactly once (`mem_allL`, `allL_nodup`), and for n ≥ 1 it holds exactly (3ⁿ + 3)/6 lists in first-appearance order: 6 · B_n = 3ⁿ + 3 (`count_classes`). B₁₀ = 9,842 (`ten_inputs`). The bit bound: the binary strings shorter than B number 2^B − 1 (`shorter_eq`). Not proved here: that every class-invariant table is realized by a graph, the construction in the same file, which needs the clause gadget of another file. Before this, the count was checked for n = 1 to 7 and at n = 10 (1.16 item 21) | standard |
| 82 | `SignedComm.commute`, `comm_is_interaction`, `f9_product` | **The record's comparison of signed words is an interaction term**, so row 76's reading is the record's own. The dictionary's product rule: "(x,z,p)·(u,v,q) = (x⊕u, z⊕v, (p + q + 2⟨z,u⟩) mod 4)" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 39, row 05). The register identifies the comparison with commutation: "The table is exactly the commutation table of single-qubit Paulis" (`Q158`; section 1.9). Proved, on any number of cells: w·w′ and w′·w have the same X and Z parts, and their phases differ by 2·B(w, w′) mod 4, where B(w, w′) = ⟨z, u⟩ ⊕ ⟨v, x⟩ is the commutation form (`commute`). B is exactly the interaction term of the reading ⟨x, z⟩, the parity of the cells that hold both X and Z, which pays one `change` per cell (`comm_is_interaction`). F9's B(pA, qZ) = pq is the one-cell case (`f9_product`) | standard |
| 83 | `RankCount.cnt_translate`, `cnt_or`, `rank_count`, `index_formula` | **The radical index, counted for every matrix.** Section 1.12's Theorem B is "the Pimsner–Popa complete index $$2^{\dim V - \dim \mathrm{rad}(B)}$$ of an alternating bilinear commutator form B." (`4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Full-Picture-19Dec.md`, lines 111 to 128; Dec 19). Rows 27 and 70 proved what the fibres are and what the probes recover; the count was still finite. Proved: for any F₂ matrix with n columns, the vectors that selections of columns reach number 2^r, and the selections that reach zero number 2^(n − r), for one r ≤ n (`rank_count`). So records times radical is 2ⁿ, and the records number 2^(n − d) when the radical has 2^d elements (`index_formula`). The proof adds one column at a time. A column already reached leaves the records alone and doubles the radical; a new column doubles the records and leaves the radical alone. The counting tool is a count over bit lists that translation does not change (`cnt_translate`). **Mine:** for a form B(s, v) = s·Mv, the commutation record of v is Mv (reading it at the unit vectors gives Mv, and Mv gives every reading), so the records are the reached vectors and the radical is the zero set | standard |
| 84 | `flip_minus_id`, `flip_rank_one`, `two_flips_value`, `two_flips_rank_two`, `witnesses_generate` | **Witness flips in general** (1.16 item 10, `3-studies/exchange-and-witnesses/witness-scalar`; checked before in 1, 2 and 3 cells). In every comparison space whose comparison separates: T_v x + x = B(v, x)·v, so each flip minus the identity takes only the values 0 and v, and takes v (`flip_minus_id`, `flip_rank_one`): rank one. For distinct nonzero u and v, T_u T_v x + x always lies in span{u, v} and takes both u and v (`two_flips_value`, `two_flips_rank_two`): rank two. And for any nonzero d, every turn T_v is a product of turns by witnesses of d, vectors a with B(a, d) = 1 (`witnesses_generate`): T_v itself when v is a witness, else T_a T_{a+v} T_a for a witness a of both d and v (`witness_flip`, row 9) | standard |
| 85 | `Release.legal_const`, `message_exists_iff`, `alphabet_iff` | **One message for several readers, for every domain.** The record: "A legal message exists with an unrestricted alphabet if and only if no conflict has its two ends in one forced class." and "A specified finite alphabet suffices exactly when the graph of classes, with an edge for each conflict, can be colored with that many labels." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-reconciliation-20261220/Release.md`, line 15; Dec 20). Proved with the record's three conditions on a message (equal encoder reading gives equal message; same view and same answer give equal message; same view and equal message give equal answer), for any domain, any readers and any types: every legal message is constant on forced classes (`legal_const`); a legal message exists exactly when no conflict sits inside a forced class (`message_exists_iff`, with the class itself as the message); and an alphabet A suffices exactly when the forced classes can be coloured from A so that the two ends of every conflict get different colours (`alphabet_iff`). Before this, the theorem was checked against brute force on 1,500 random cases (1.16 item 3) | standard |
| 86 | `ResetLifetime.halving`, `lifetime`, `U0_maps`, `U0_inj`, `U0_survives`, `U0_sharp` | **The Reset Lifetime Theorem, for every N and n.** The record: a fixed reversible step on a bit and N reservoir states is fed arbitrary bits and must output 0; "Let S_n contain the starting reservoir states that work for every n-bit input sequence." and, for its construction, "Exactly floor(N / 2^n) states qualify." (`3-studies/whole-picture-and-reviews/recovery-export/README.md`, lines 23 and 29; date unknown). Proved: for any step that is injective on (bit, reservoir state), each round at least halves the surviving states, 2·|S_{n+1}| ≤ |S_n| (`halving`: the two inputs from each surviving state land on different survivors of one round fewer), so 2ⁿ·|S_n| ≤ N and |S_n| ≤ ⌊N/2ⁿ⌋ (`lifetime`). The record's construction, (b, e) ↦ quotient and remainder of 2e + b on division by N, is such a step (`U0_maps`, `U0_inj`), survives n rounds from e exactly when 2ⁿ(e + 1) ≤ N (`U0_survives`), and so keeps exactly ⌊N/2ⁿ⌋ states at every n (`U0_sharp`). Before this, the bound was checked for every permutation with N = 1 to 4 and the construction for N up to 64 (1.16 item 14) | standard |
| 87 | `Directional.V0_survives`, `V0_maps`, `V0_inj`, `U0_survives_pow`, `multiples`, `V0_count`, `U0_count`, `both_count`, `U0_beyond` | **The Directional Preparation Theorem, for every N = 2^k.** The record, for N = 512: "Each accepts 2^(9−n) preparations, and exactly 2^max(9−2n,0) work in both directions." (`3-studies/whole-picture-and-reviews/recovery-export/README.md`, line 33); the same file says the directional counts "are proved above on paper" (line 39). Proved for every k ≥ 1 and n ≤ k: the backward device, the inverse step (input enters at the top bit, the lowest bit leaves), is a reversible step (`V0_maps`, `V0_inj`) that survives n rounds from r exactly when the n lowest bits of r are 0 (`V0_survives`). The forward device survives exactly when the n top bits are 0 (`U0_survives_pow`). Each accepts 2^(k − n) preparations (`U0_count`, `V0_count`), exactly 2^max(k − 2n, 0) work both ways (`both_count`), and beyond k rounds the forward device keeps none (`U0_beyond`). The counting tool: multiples of P below P·Q number Q (`multiples`). Before this, the counts were checked at N = 512 (1.16 item 14) | standard |

**Proofs that need Lean 4.36.0** (its ring tactic `grind`; still core Lean only):

| # | My theorems | What they re-prove | Axioms |
|---|---|---|---|
| L1 | `two_ends_opposite`, `state_exists_iff_active_two_ends` | in my second file, `checks/lean/NoIdle.lean` (Lean 4.36.0 core, using `grind`; log `checks/lean/NoIdle.log`): the record's "No Idle State Theorem (`State Exists ↔ Active Calculation Across Two Distinct Ends`)" (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-direction-29580/UnifiedDots.lean`, line 342), with its definitions restated from `ObeliskV6/Forms/Traceless.lean` and `BinaryForm.lean`: two distinct eigen-directions of a traceless map force opposite eigenvalues and sq = l₁² (over any field), idle ends force the zero map, and a nonzero map exists exactly when l₁ ≠ l₂ and 0 < sq (over ℚ) | standard |
| L2 | `tlSq_el`, `comm_sq`, `shared_port_nilpotent`, `witness_omega`, `witness_sq`, `witness_zero_iff` | in my third file, `checks/lean/Witness.lean` (Lean 4.36.0 core, using `grind`; log `checks/lean/Witness.log`): the dictionary's `witness` word, "Computes $N=[A,B]$, $\omega=\operatorname{tr}(CN)$, and $\mathrm{sq}[C,N]=\omega^2 \ge 0$ (`0` iff `C` attaches to shared port $q$)." (`DICTIONARY.md`, line 127), and the record's `commring_witness_shared_port_discriminant`. Over any commutative ring: sq[X,Y] = tr(XY)² − 4·sq X·sq Y; a shared-port junction squares to zero; ω = −8·[p,s]·form(C,q); and sq[C,N] = ω². Over ℚ with [p,s] ≠ 0: ω = 0 exactly when C is wired to the shared port | standard |

**The spec's random-trial claims.** The spec (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`, dates unknown) backs many general claims only with random trials in its session cells. This is where each now stands:

| Spec item | Its evidence | Now |
|---|---|---|
| D4 closure, D4 unique minimum | "Verified over 2000 random R."; "Verified exhaustively on 21 trials only; it is also a short standard argument." | proved, row 24 |
| D5 reach without 1 | "(300/300 trials)" | proved, row 21 |
| F4 constant 1 on Kₙ | 3,000 random D, K₂ to K₇ | proved, row 26 |
| F4 rank even; F7: the size of V is 2 to the power rank(D) | 3,000 random D | proved, rows 35 and 37, for every symmetric D with zero diagonal |
| F5 four profiles | 1,809 random D | proved, row 25 |
| F8 pairing well defined, alternating, non-degenerate | 1,323 random D | proved, row 25 |
| F15 three forms of recovery agree | 3,000 random R | proved, row 1 (and the record's own `Recovery.lean`) |
| F16 force reading | 3,000 random R | proved, rows 3 and 20 |
| F17 closure with 1 equals S^⊥⊥ | 400 random S | proved, rows 13 and 21 |
| F18 turns involutive, preserve B, linear | 448 random D | proved, rows 8, 11 and 25 |
| F19 conjugation | 263 random D | proved, row 8 |
| F21 right congruence, minimality | 300 random machines | proved, rows 5 and 17 |
| F21 "Bounded futures suffice" (length ≤ n decides) | 300 random machines | proved, row 28 (length ≤ n − 1 already decides) |

These are general theorems, not finite cases:
- rows 8, 9, 11, 14, 27, 32, 33, 35 and 36 hold for every comparison space at once, and row 37 for every symmetric table with zero diagonal (any exponent-two group with an alternating form), separating where the row says so;
- row 10 for every domain and every set of readers;
- row 12 for every type with decidable equality, and row 15 for every preorder;
- row 18 for every policy, state space and transcript length, and row 28 for every machine;
- rows 22, 29, 31, 38 and 39 for every graph, list of columns or number of sites.

**How the proofs hang together.** Lean itself computes this from the proof terms (`checks/lean_deps.py`, log `checks/lean/Deps.log`). There are 814 theorems: the 807 of `Chain.lean` and the 7 axioms of the comparison structure, which act as roots. By what each named theorem finally rests on:
- **pure logic, no algebra:** rows 1 to 7, 10, 12, 13, 15 to 21, 23, 24, 34, 40 and 41.
- **counting with lists** (pigeonhole, sums regrouped by image, numbering by horizon, extending injections): rows 42 and 44. These are the test and everything shaped like it: repair, force, release, conservation, derive, compile.
- **the comparison-space axioms** (an exponent-two group with an alternating form): rows 8, 9, 11, 14, 27, 32, 33, 35 and 36. These are the turn algebra, the Four-Name, Shared Sign and Transport Dichotomy theorems, and the symplectic basis.
- **the Fredholm alternative over GF(2):** rows 29 to 31, and with the axioms or walks also rows 37 and 38.
- **walks on graphs:** rows 22, 38, 39 and 45. **Counting classes:** row 28. **Finite sums:** rows 25 and 26.

My reading of this map: no proof cites `recovery_iff_constant_on_fibres` as a lemma. Most state or use the test's own condition, equal records give equal answers, directly. So in this chain the test works as the shared definition. The proofs that need a map built out of records each build their own, and none cites row 1. They are row 1 itself (the decoder), row 2 (`repair_alphabet`: an injection per fibre), row 10 (the message as its class), row 16 (the action on records), row 21 (the formula) and row 22 (the potential r).

**What each proof takes as given.** Lean also lists the hypotheses in every statement (`checks/lean/Hyps.lean`, log `checks/lean/Hyps.log`). Sorted by kind, for the named theorems:

| Supplied structure | Rows that assume it |
|---|---|
| nothing beyond the data (types and maps) | 1 to 7, 10, 12, 13, 15 to 21, 23, 24, 40 |
| the comparison structure (an exponent-two group with an alternating form) | 8, 9, 11, 14, 25, 27, 32, 33, 35, 36 |
| a separating space | 33, 35, 36 |
| a nonzero element | 32, 33, 36 |
| a positive pair | 9, 14, 33, 34, 43 |
| a symmetric table or relation | 22, 25, 37, 39, 43 |
| a zero diagonal | 25, 34, 37, 43 |
| a finite listing of the cases | 26, 28 to 31, 37, 38, 42 to 44, 47 |
| the block structure of a network (entrances and Whitney's cycles) | 45 (row 46 builds it from the graph, so the network alone suffices) |
| a spanning list | 14, 27, 35 |
| a connected graph | 22 (row 39 removes it), 45 to 50 |
| injective, that is reversible, commands | 42 |
| consistent evidence | 41 |

My reading:
- The comparison structure does not have to be supplied. Rows 37 and 43 build it in Lean from any otherness table (a symmetric relation with zero diagonal) on finitely many names, with B(x,y) = D(x,y) on single names. So the rows that assume it rest, in the end, on otherness plus a finite listing.
- The turns are defined from B, so they are not supplied as maps. Using them as available actions is supplied: rows 36 and 43 assume that records continue under every turn. The source says the same of its own proof: "This proof takes the earlier family of turns as input, not as a consequence of bare distinguishability." (`3-studies/exchange-and-witnesses/transport-cost/README.md`, line 19).
- So the supplied structure of this chain comes down to four things: the otherness table (a definition), a finite listing, the turns as available actions, and, for counting machines, reversible commands.
- Row 45 took one more input, graph theory rather than Obelisk: the block structure of a network. Row 46 removes it by building that structure from the graph in Lean.
- The test and everything shaped like it take nothing but the data. Structure enters only where a result is about comparison (the group with its alternating form), about a raw table (symmetry, zero diagonal), about counting (a finite listing), or about reversibility (injective commands).
- This is an exact inventory of what these proofs take as given. Lean rejects any use beyond it.
- It does not settle the record's open question of whether that structure is forced by Obelisk's premises (F12, and NEXT.md section 3). It does say, per result, exactly what would have to be forced.

Together they confirm in Lean what the sibling framework walkthrough (agent-written) calls "the one comparison B and its one test, read at a different level" (`framework-20261223/FRAMEWORK.md` on branch `claude/obelisk-framework-walkthrough`): the crossing law, the witness flip, composition, the repair criterion and the release law all follow from the test and the turn algebra.

**2. The record's own Lean, read for gaps** (`checks/lean_audit.py`, log `checks/lean_audit.log`). This is reading only: nothing in the collection was compiled or run. The task forbids running programs from the collection, and most of its Lean needs Lean 4.36 and Mathlib.
- The collection holds **4,420 unique Lean files with 82,337 theorems and lemmas** (two are large certificates kept in git but not checked out; the audit reads them from git).
- After stripping comments, **5 files contain `sorry`**. Four are `Challenge.lean` files in `2-core-and-proofs/20261222-repo-obelisk-palomar/`. Each states its theorems with `sorry` for a comparator. The proofs are in the `Solution.lean` beside it, which has no `sorry`, and `comparator.json` names the theorems to match and the permitted axioms (`propext`, `Quot.sound`, `Classical.choice`). (Corrected Dec 26: an earlier version called these open problems.) One is a deliberately bad test file, `vacuity-suite/fixtures/axiom-footprint/bad.lean`.
- **No file uses `admit`.** The one declared `axiom` is in the same test suite.
- **14 files use `native_decide`**, all in `3-studies/exchange-and-witnesses/admissible-operations/`. Those proofs also trust compiled code.
- **Every file that holds a theorem cited in this document is clean**, with none of the above: `recovery_iff_constant_on_fibres`, `deriveFormula_sound_complete`, `zero_record_reversible_iff`, `state_exists_iff_active_two_ends`, `commring_witness_shared_port_discriminant`, `need_edge`, `forced_reuse`, `twoEnough`, `relativeIff`, `factorIff` and `a_no_lift`.

**What this does and does not establish.**
- The record's proofs, as written, contain no unfinished steps outside challenge statements and test files.
- I did not type-check them, so whether each one compiles rests on the record's own logs.
- My Lean re-proofs now cover the spine and the further results in rows 12 to 34, L1 and L2 of the tables above. The Junction Theorem is now proved in general, from the network alone: its exact rule of collision (rows 45 and 46) and its count N = n·2^{r(S)} (rows 47 and 48). The quantum bounds and the other results of sections 1.13 to 1.17 remain checked by finite computation, not by general proof of mine.

---

## 1.20 The forcing chain: the algebra is forced by the comparison (Dec 29, mine)

The record asks of each primitive whether it is supplied or forced (section 1.18, layer 3). For the core's algebra words the answer is now settled in Lean, for every size. Each word is the only object meeting a criterion the record states for it:

| Word (dictionary row) | Criterion | The only survivor | Still supplied | Lean (1.19 row) |
|---|---|---|---|---|
| `other` (09) | an informative distinction survives fusion | XOR or its complement | no relation between the parts; a tie would be a declared law (row 01) | 63, 75 |
| `change` (10) | a two-input gate that is not affine | AND, up to free `other` and constants, both ways; its price 1 is the one extra bit an erasure-free step needs | nothing | 71, 77 |
| `compare` (08) | a comparison of wires priced at 0 for each anchor, symmetric and self-silent, with names that carry only equality | silence or the parity of shared endpoints | the reading of the price per anchor (`SEMANTICS.md`, choice 9); names carrying only equality is name-freedom itself | 62, 72, 74, 78 |
| `compare` as the trace of `change` | the interaction term of a reading built from `other` and `change` | a symmetric, self-silent comparison; bilinear when no `change` is nested; every table occurs | nothing for signed words: their commutation form is the interaction term of the J/Y count | 76, 82 |
| the quotient $V=F_2^m/\ker M$ | the probes see exactly what the comparison separates | fibres are the radical's cosets; $S^{\perp\perp}=\operatorname{span}(S)+\operatorname{rad}(B)$ | nothing further | 27, 70 |
| `turn` (12) | a symmetry of the comparison, not the identity, fixing $a^\perp$ | $T_a$ | that the comparison separates (sharp) | 67 |
| `braid` (13) | a passage keeping the effect $T_aT_x$ | $(T_a x, a)$ | that the comparison separates | 69 |
| `produce` (14) | respects every turn, cancels cyclically, produces once | $B(x,y)(x+y)$; without the last condition, silence as well; the count is exactly 128 → 56 → 1; its price is one extra register (Billy's ruling, Dec 30) | that the comparison separates | 68, 73, 80 |

**What this means** (my reading). Above `compare` nothing is supplied. Once the comparison separates, which the core's quotient guarantees, the turn, the braid and the production follow. Below `compare`, three premises looked supplied on the morning of Dec 29. **Compositionality** is now derived: the dictionary prices `compare` at 0, and that price, with symmetry and self-silence, forces bilinearity and the law itself (row 74). **Name-freedom** is the type of `port`, an atom that carries only equality (row 02). Lean shows how much of it is used: every swap of two endpoints, and the swaps that fix one endpoint are not enough (row 74). **Independent variation** at fusion is not an added premise but the absence of one. A tie between the parts would be a declared law (row 01), and a tie lets AND survive (row 75). So the algebra layer is one structure, a separating alternating comparison over $F_2$, read by one test. This is section 1.12's finding, now in both directions and for the algebra words too. The record had these results in fixed finite spaces: the dictionary's 128 → 56 → 1 in eight dimensions, and the turn as reported Lean (advance 20). Here they hold in every comparison space whose comparison separates, finite or not.

**What it does not settle.** Section 1.18's layer 3 is untouched: the models' tables, dynamics, menus, charts and weights are still supplied. Below `compare`, the prices and the port type are consequences too (Dec 30). A price counts the extra bits a step needs to erase nothing (row 77). A port that carries only equality is the same thing as a law that supplies no names (row 78). The symmetry and self-silence of `compare` hold for every interaction term (row 76). What is left is small and named: one bit as the unit of a reading (minimality), the per-anchor reading of `compare`'s price (`SEMANTICS.md`, choice 9), and that no tie between fused parts is declared (row 75). Reading `compare` as an interaction term is no longer only mine: for signed words it is the record's commutation form (row 82). The price column had one misfit: `produce` is priced 0 but cannot be computed without a paid step (row 79, contradiction 18). Billy ruled on Dec 30 that it costs 1, which is exact (row 80). The chain says what the algebra must be once a comparison exists. It does not say which comparison table a given model should use.


# Part 2. How it is invoked

Every form found, newest first. "Who" is who wrote the form. The form's weight comes from what it does, not from who wrote it.

## 2.1 Spoken orders

| Date (UTC unless UI) | Form, exact words | Source |
|---|---|---|
| Dec 21, UI 9:57 AM | "Do a genuinely thorough pass and forcibly using obelisk algorithm and rooted in .obl target and identify the bridges and opportunities for consequential advancement on p vs np or adjacent but significant to obelisk breakthroughs" (rebuilt across two recordings; one word was masked; no answer visible) | `5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-6c8bc385c49fe0c2-RECOVERED-PASSAGES.md`, line 11 |
| Dec 21, UI after 7:29 AM | "Now the fun part. Time to link it back to p vs np. The link is precisely derived already from last week i believe. Do another breakthrough on this, and everything else we’ve linked to entropy. Forcibly using obelisk algorithm and rooted in .obl foundations and definitions and ontology" | `5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-c88918d811690ab7-Fork-load-bearing-excerpts-sprint30.md`, line 348 |
| Dec 21, UI after 5:51 AM | "Now follow the same logical mathematical stream strictly from the proved constructs and everything dating back only to December, nothing pre December. ... .obl and forcibly using obelisk algorithm. Huge breakthrough here, else precise identification of obstructions and then opportunity for unification." | `5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-ba071b67a961e252-Fork-pre6AM-load-bearing-supplement.md`, line 175 |
| Dec 21, UI after 5:27 AM | "Strictly lay out what irreducibly and foundationally follows from literally everything we have on entropy, orthogonality, entropy orthogonality, “polynomial time”, and ALL THE REST. Please be rigorous and force what follows from .obl and obelisk algorithm" | `5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-1d550a35ee745fa0-Fork-0527-to-0547-reconstruction.md`, line 149 |
| Dec 21, UI about 3:46 AM | "do not smuggle in your own definitions forcibly ground your output in .obl and use obelisk algorithm" | `gap-billy-004` |
| Dec 21, UI after 6 AM | "PURSUE ATTACK FIND THE PRECISE MAX ENT BOUNDARIES IN OBELISK MODEL DERIVE REDUCE UNIFY GENERALIZE FORCIBLY USING OBELISK ALGORITHM" | `gap-geometry-018` |
| Dec 21, UI 4:57 AM | "Use obelisk algorithm and ground yourself in .obl. The geometry itself is emergent from combinatorics." | `gap-geometry-028` |
| Dec 21, 00:27 | "THEN ATTACK THAT. Does the complete operative expression ALREADY contain the distinction that forces the direction of interaction? Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling." | `conversation/main.md` line 3276, `Q8` |
| Dec 20, 23:59 | "Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm. Do not smuggle claims or definitions in here that are not sourced to actual provenance and do not use language that is not .obl approved (if using an adjacent word, say so)." | `conversation/main.md` line 2552, `Q78` |
| Dec 20, 09:25 to 09:35 | "FORCIBLY USE OBELISK ALGORITHM TO PROVE REDUCE OR UNIFY", sent to 12 sessions (my count: the exact text appears once in each of 12 distinct session files, `01a266e7`, `01a26738`, `01a2826c`, `01a2834e`, `01a28369`, `01a283f2`, `01a285a9`, `01a29078`, `01a290db`, `01a2915b`, `01a29159`, `01a29199`, in `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/` and `7-background/.../Observatory-01a289a3/sessions/`; times are the nearest timestamps before each occurrence) | `Q133` |
| Dec 19, 03:15 | To Grok: "i want it to be done using obelisk algorithm's force logic" | `gap-providers-026` |
| date unknown (December), Antigravity | "FORCIBLY USE OBELISK ALGORITHM FOR THIS TASK. DO NOT STOP UNTIL BREAKTHROUGH." | `gap-providers-024` |
| Dec 18, 08:39 | "Use the full native Obelisk algorithm to prove that T+Q forces a rank or alternating-decomposition contradiction across gates 16–30 in every unrestricted 31-AND DAG, or construct a counterexample." | `r3-cost-025` |
| Dec 17 to 18, pasted task | "Goal: Run the Obelisk algorithm (`Obelisk.recovery_iff_constant_on_fibres` ...) on tonight's harvested minimum-repair conditions" | `pt-algorithm-016` |
| Dec 13, 14:08 to 19:10 | "package the obelisk algorithm in its entirety ... include the quantum, memory, composition and dynamics machinery."; "i said in its entirety."; "ALGORITHM IS THAT PROCEDURE" | `Q127`, `Q128`, `Q130` |
| Dec 13, 18:07 | "compile the actual Obelisk algorithm from binary × sign in its entirety. Make it composable, deterministic, and secure" | `Q50` |
| Dec 12 | "now a doc of some sort that shows which and how MAJOR formulas equations laws etc that the obelisk algorithm recovers combinatorially." | `pt-algorithm-024` |
| Sept 22 (early) | "put the different arguments in question next to each other and assess them relatively, algorithmically loop through that process" | `Q54` |

The overnight rows above come from the recovered passages in the breakthrough-passages zip, which were not in the repo before this session; they are read off screen recordings. In the same passages the sessions report running it, for example "I ran all sixteen pairs of the elementary charge plane through the pinned Obelisk algorithm." (`5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-1fdf0f09ab734d77-Fork-S13-midnight-native-rate-reconstruction.md`, line 114), meaning Core.

The shape of the order is stable from Dec 20 on (my reading): a verb from {prove, reduce, unify, derive, generalize, attack}, the word "forcibly", the algorithm by name, and a grounding rule ("ground ... in .obl", "No smuggling.", "Strip everything supplied." (`gap-billy-007`)). The grounding rule is Billy's: "NO NEW NATIVE RULES." (`gap-billy-016`).

## 2.2 Written procedures

| Date | Form | Steps, exact | Source |
|---|---|---|---|
| Dec 21, UI 7:43 AM | Beal governing test | "We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional distinction that would force the answer." | `ov-beal-002` |
| Dec 21, UI 7:43 AM | Beal checklist for every connection | "existing definition, constituent expressions, dependency edges, supplied assumptions, retained record, query, force judgment, counterexample, minimum repair, verification." | `ov-beal-008` |
| Dec 20, 02:21 | Four moves (Billy: "Pretty solid. Good work.", `Q67`) | "Find the distinctions it preserves. Find the distinctions it collapses. Determine whether the collapse changes a required consequence. Establish what additional information would repair it." | `Q66` |
| Dec 18, 19:23 | Six steps: "The entire algorithm follows." | "1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition." | `Q35` |
| Dec 17, 17:10 | Four mandatory report sections | "End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next foundational reduction." | `Q32` |
| Dec 17 or later | `CANON.md` four questions, "Assumption stripping and collision loop" | What is forced? What is supplied? What is the minimum repair? What is the next irreducible reduction? (full text in 1.5) | `Q4` to `Q7`, `Q42` |
| date unknown | A Lean file names three parts | "`Finite.swift:collision`, SOS-DP `protection` minimum-probe repair, and `closePartition` Moore/Myhill-Nerode quotient closure" | `Q40` |
| Dec 20, A1 section | A different "four questions" | "There are four questions hiding inside A1. 1. What is the result of a comparison?" (then the induced change, which are admissible, what makes one occur). Not the `CANON.md` list. | `pt-algorithm-009` |

## 2.3 In code: Core's `finite` (Dec 13)

`3-studies/apps-and-tools/earlier/obelisk-core/Sources/Compiler.swift`, line 32: `"finite": Entry("Compile a finite decoder or return a collision. Optional probes give minimum repair. Actions and both slots of a composition table give the stable observation quotient."` The body is in `Finite.swift`:

- `collision(ids, targets)` scans rows in order and compares each row with the first row of its record class. It returns the first conflict it meets.
- `Decision.compile` builds a decision graph when there is no collision. Each branch is evaluated through `Exchange.choose`, Core's if-then-else built from the crossing.
- `protection(record, answer, columns)` finds the fewest probe columns that remove every collision, by a subset dynamic programme, and returns "minimum", "optimal_count", the chosen probes and a decoder.
- `closePartition(observations, contexts)` refines the record until it is stable under every action and both slots of a composition table, and compiles the quotient's observe, action and compose maps.

Core does not run a loop by itself. The caller picks the operations and their order (`deep-pass-20261222/WRITE-UP.md`, "How the versions relate"). Core also runs the force procedures of Dec 13: `force_compile`, `force_graph`, `phase_fold`. "Both decide individual instances exactly within their work limits. Neither resolves \(P\) vs. \(NP\)." (`Q131`).

## 2.4 In `.obl`: the words that invoke it

Definitions copied from `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` ("Deterministic Operational Rule" column; the Rust text in `rust/src/dictionary.rs` is worded differently):

| Word | Rule, exact | What it is in the algorithm (my reading) |
|---|---|---|
| `covers` | "Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$." | the test |
| `force` | "Scans fibre $W^{-1}(w)$ in order `0..N-1` into the 4-valued Force Lattice with least witnesses." | Force on one record value |
| `derive` | "Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$." | the certificate |
| `perp` | "Enumerates hidden twin pairs $S^\perp = \{(i,j) : i<j \land \forall s\in S, s(i)=s(j)\}$ and bidual $S^{\perp\perp}$." | every pair the record cannot separate |
| `reuse` | "Tests refusal-aware continuation congruence $\operatorname{Covers}((W, a), \operatorname{map}(W, \delta(\cdot, a)))$." | the test after a step |
| `switch` | "3-CNF switch $\operatorname{Extend}(F,s) \iff (s=0 \lor \operatorname{SAT}(F))$: `ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`." | Force on satisfiability |
| `prove` | "Emits standalone `.cert.lean` importing `ForceDictionary`/`UnifiedDots` and checks exit `0` + SHA-256 receipt." | ask for the positive verdict |
| `refute` | "Certifies negation via least collision, empty fibre, Borel trap, backward collision, or shared-lift rank witness." | ask for the negative verdict |

Related words: `compile` (smallest machine for all futures), `reversible` (both directions), `build` and `encode` (the paid cost), `cancel` (parity obstruction), `decide` and `perp_inf` (the P versus NP statements).

**The trusted core.** The proposed "finite-1" slice: "One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force." (`obl-complete-edition/Blueprint.md`, line 308; quoted in `deep-pass-20261222/WRITE-UP.md`). The midnight compiler of Dec 21 accepts "finite named cases, binary and multivalued reading columns, other, change, covers, force, prove and refute." (`ov-fork-011`). As words: `case`, `read`, `other`, `change`, `covers`, `force`, `prove`, `refute`. That is D7 with its outside judgment brought inside (my reading, agreeing with the write-up). finite-1 is proposed, not built (`r3-architecture-016`, `r3-architecture-017`).

**How it looked in a real run** (Dec 21, 00:11 UTC, `conversation/main.md`, section VII):

```obl
prove force(r12,1,ac,"free")
refute force(r12,1,ac)
refute covers(
  [r01,r02,r03,r12,r13,r23],ac
)
refute derive(
  [r01,r02,r03,r12,r13,r23],ac
)
```

## 2.5 In the outside-problem dossiers

These sessions wrote their own wrappers around the same middle (a collision, then the smallest repair). They change the start and the end.

| Form | Steps | Source (all packaged Dec 21 or 22) |
|---|---|---|
| Five-stage loop (fourth moment) | "1. **Quotient / Symmetry Reduction First (Never Brute-Force Ambient Space)**" 2. "Adversarial Falsification of Naive Relaxations" 3. "Exact Rational / Integer Certification" 4. "Formal Lean 4.36.0 Encoding & Axiom Purity" 5. "Cryptographic Receipts & Information-Theoretic Probes" | `4-outside-problems/obelisk_fourth_moment_all_n_session_dossier.zip!obelisk_fourth_moment_all_n_session_dossier/01_ARC_OF_REASONING/01_METHODOLOGY_OBELISK_ALGORITHM.md`, lines 7 to 23; `F-outside-048-002` to `006` |
| Four steps (cone3d) | "`1. What is forced?` → `2. What collides?` → `3. Minimum repair & complete index` → `4. Inhabitance & next irreducible reduction`" | `F-outside-047-001` |
| Four steps (Sibson) | "Obelisk 4-Step Assumption-Stripping, Fibre-Collision & Minimum-Repair Algorithm", with collision as step 3 and repair as step 4 | `F-outside-047-002`, `F-outside-047-006`, `F-outside-047-007` |
| Split, Map, Force, Check, Repair (quadratic codes) | "`Split -> Map -> Force -> Check -> Repair`" | `F-outside-049-001` |
| Another set of "four Obelisk Canon questions" | Q1 the hidden space, Q2 the observation map, Q3 constancy on fibres, Q4 the certificate | `F-outside-049-003` to `007` |
| Conjecture loop (24-cell) | "formulate a sharp structural conjecture, probe it ... collide any failure or unexpected witness against algebraic invariants" | `F-outside-045-001` |

**The Antigravity lanes.** In a set of Antigravity studies (date unknown, December): "The mathematical line common to the studies is that a coarse observation can identify distinct states with different answers. The relevant theorem identifies either a sufficient repair or the size of the fibre that any repairing observation must distinguish." (`gap-providers-025`, `3-studies/whole-picture-and-reviews/verbatim-29199/agy.md`).

## 2.6 What the forms share

Every form keeps the same middle: fix cases, record and answer; find two cases with one record and two answers; report the repair. They differ in four places: whether they start by stripping premises (`CANON.md`, Dec 21) or by fixing the admissible set (Dec 18); whether the repair is "derived" (Dec 18), "investigated" (Dec 21) or proved with a lower bound (`CANON.md`); whether they repeat after composition (only Dec 18); and how they certify (Lean and receipts in the dossiers, `prove`/`refute` in `.obl`). The protocol in Part 4 keeps the middle and makes each of the four choices explicit.


# Part 3. What it achieved

Newest first; rows D1 to D22 come from the Drive syntheses of Dec 23 and are the newest. For each result: what it says, how the algorithm produced it (which step did the work), its status, and the evidence. Status words: **Lean** (the source reports a Lean check), **written** (a written proof), **finite** (an exhaustive or sampled computation), **refuted** (a counterexample), **open**. "Mine" means I reproduced it in `checks/algorithm_check.py`.

In every line below the algorithm's contribution has the same shape (my reading): a claim was turned into cases, a record and an answer; then either a collision was found, or the absence of one was proved, and the premises that made it work were named.

## 3.1 Advances

| # | Result | How the algorithm produced it | Status | Evidence |
|---:|---|---|---|---|
| D1 | **Five-contact formation, recurrence and permission.** Formation allows every connected graph; recurrence forces edges and a one-bit repair; "Four successful-contact futures suffice, but named-edge permission takes six."; "The exact reusable program is a partial map, not just its current output." | The test run separately for answers, for permissions and for reuse; each collision gets its own repair | written in archived reports; finite replay there (Dec 23, 19:23 UTC); **mine:** the wiring counts 1,296 tables, 81 rules, 64/4, 256/16 and 16/1, with the one survivor the four-step cycle (`3-studies/otherness/wiring-01a290db/Report.md` §3) | `drive:FIVE-CONTACT §§2, 4, 6` |
| D2 | **The crossing law is the one active survivor.** Of 16 term functions in XOR and substitution, exactly two obey "repeated-question preservation and invertibility in partner"; only $F(x,y)=x\oplus s(x\oplus y)$ is active, giving the crossing $2x-y$ mod 4 | Stripping: list every law meeting the requirement | archived report; exhaustive replay there; **mine:** the same two survivors in the study's own term language (`checks/replay_check.py`) | `drive:GAMMA §1`; `3-studies/otherness/gamma-logic-01a2913b/Report.md` §3 |
| D3 | **Minimum for one continuing actuator.** "29 classes suffice and are necessary for **one indefinitely continuing actuator**"; exact recovery with one extra bit "has **minimum raw Boolean degree four**". An internal step count: "**n(t)=n(s)+1 mod 4 on every legal edge**" (`3-studies/otherness/gamma-necessity-01a2913b/Report.md`, line 117). **Mine:** on both wirings, 97 states, 119 edges, pair counts 9,409 down to 761, 29 classes, the phase law on every legal edge, and image sizes 97 down to 32 (`checks/replay_check.py`) | The test on continuation with a common action per class (greatest viable fixed point) | archived report; recomputed there | `drive:GAMMA §4` |
| D4 | **No injective positive-turn selector.** Matching reaches "exactly 240 of 255 distinct outputs. Deficit 15 preparations, **not 15 bits**" | Collision count as a matching deficit | archived report; replayed there; **mine:** the 63/56/72/64 table, closure 8 → 24 → 78 → 136, maximum matching 240, 1,575 singular lines with 35 per point, S = 16 | `drive:GAMMA §3`; `3-studies/otherness/gamma-reduction-01a2913b/Report.md` |
| D5 | **Selection needs a declared criterion.** With one extra obligation, "exactly 30 classes and one stationary policy"; "selection follows only after declaring the criterion" | The test with a stated obligation added to the target | archived report; replayed there | `drive:GAMMA §5` |
| D6 | **Crossings open later distinctions.** Six slots: 26,282 future classes, 15 bits fixed width, first separation at depth 15; "Depth 15 and width 15 are different quantities." | `covers` extended to all future words with refusal | archived report; independent recount there | `drive:CROSSINGS §1` |
| D7 | **Force on a tuple equals joint support** (given singleton predicates); marginals cannot tell {00,11} from {01,10} | Force on the joint question | archived report | `drive:CROSSINGS §2` |
| D8 | **A shared choice needs a cover.** The cover theorem for history machines; example minima 2, 4 and 3 overlapping sets; in the general family 2, n, n+1 | The judgment generalised from one answer to a set of permitted answers | archived Lean and report (`concord-29159`) | `drive:WITNESS-TO-AUTONOMY §2` |
| D9 | **A local selector law.** The sender is chosen by "the *same local graph predicate* at each step"; three extra vertices are necessary for the fixed graph and takeover predicate | The test on who may act, with a stated predicate | archived Lean; C++ census replayed there | `drive:WITNESS-TO-AUTONOMY §1` |
| D10 | **The repair is forced in content and counted exactly.** "r is sufficient iff r=q XOR c"; minimum labels "max over attained r of the number of distinct T rows at r" | Minimum repair (`CANON.md` question 3) | archived Lean (`Boundary.lean`, `boundary-29078`) | `drive:HOW-THE-BREAKTHROUGHS §4`, `drive:PROOF-BANK §2` |
| D11 | **Comparison is blind to its radical.** Separating k directions in the radical needs an extension of rank k | Test on the comparison record | archived report and Lean | `drive:PROOF-BANK §2` |
| D12 | **Answer, readiness and restoration cost 2, 3 and 6 requests,** with the exact formula `D=min_p(|p|+max(d0,d1))` | Changing the terminal obligation changes the task | archived; BFS replay there; **mine:** 2, 3 and 6 from scratch, and world 726's tables 885 and 404 (`checks/replay_check.py`) | `drive:EXECUTION-SETTLEMENT §V`; `3-studies/observatory-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md` |
| D16 | **Event history is a separate target.** On one fibre of the full prediction record every event sequence of length d occurs; recovering events with the record costs $6^d$ tags | The test with history, not futures, as the target | archived written proof and Lean; 27,990-tape replay there | `drive:RECURSIVE-MEMORY §1` |
| D17 | **Fixed against adaptive acquisition.** Learning an unknown subspace: central binomial preparations for a fixed run, at most $d+\lfloor d^2/4\rfloor$ adaptively | Minimum cost at the acquisition layer | archived; replayed there to d=5 | `drive:RECURSIVE-MEMORY §4` |
| D18 | **The turn again, with idle allowed.** "Exactly F_q(x)=x+e(q)B(x,q)q follows, and e(q) is free." | Stripping: every rule meeting two requirements | archived; replayed there in dimensions 2 and 4 | `drive:MULTI-CUT §4` |
| D19 | **Cubic shared cost.** For disjoint cubics, "J1=J2=2m, J3=2m−1 for m≥2" | Minimum paid products, decoder uncharged | written theorem; partial Lean; finite control there | `drive:MULTI-CUT §1` |
| D20 | **Quantum against Pauli dimension.** "d_unitary=64, d_central=d_Pauli=128" | Minimum carrier for a required relation | archived proof; exact matrix replay of the upper constructions there | `drive:ROUTING §4` |
| D21 | **Decoder from the derived comparison** iff "K(K(B))=B"; failure under closure iff an isolated triangle | The test on a derived record | archived; replayed there on all graphs to six positions; **mine:** both equivalences on all 33,867 graphs, and the counts 1, 1, 2, 11, 66, 361 and 0, 0, 1, 10, 65, 360 | `drive:PUBLIC-RECORD §4`; `3-studies/otherness/invariant-crosscheck/README.md` |
| D22 | **Differences of records are exactly the convex sets.** For order ideals of a poset, $\{A\triangle B\}=\operatorname{Conv}(P)$; all $2^m$ patterns occur iff no chain of three | The test on which differences a record family can show | written (Dec 20, 13:11 UTC, M16); **mine:** all 243 labelled posets on 0 to 4 points | `drive:HOW-THE-BREAKTHROUGHS §6` |
| D13 | **The price of reusing a chart across overlapping slots** is the largest fibre at each cut: $\mu^k$ inputs in the largest fibre, so $\lceil\log_2\mu^k\rceil$ supplement bits | The test after composition, with the minimum repair counted per seam | archived proof and Lean; 762-mask replay there | `drive:OVERLAP-ORDER §§1–2`; `overlap-order-01a2915b/Proof.md` line 131 |
| D14 | **From two replies to the cone.** One two-answer question gives `X² = Z² = I,   XZ = −ZX,   (XZ)² = −I.` and the pooled cone `t²−x²−z²=4(AD−B²).` | Stripping: build only from finite replies and name each added operation | archived written proof and Lean; determinant controls replayed there; **mine:** the self-pair count $(a_+-a_-)^2$ and $t^2-x^2-z^2=4(AD-B^2)$ on 2,000 random batch sets | `axiom-return-1220/Result.md` lines 7, 45, 104 |
| D15 | **Reciprocal transfer needs every product sector.** 4,096 permission menus: 3,969 complete, 36 minimal two-edge menus; the full term needs at least 11 shared ANDs, and 11 are attained | The test on admission, then the paid cost | archived report and Lean; replayed there | `drive:OVERLAP-ORDER §4` |
| 1 | **What a frame turn fixes, no record resolves.** "A reusable record Q fails to determine the orientation χ precisely when some nonzero simultaneous frame turn fixes Q everywhere." And a repair must be a new read: "A new label computed solely from r can never distinguish an already-collided pair." | The test run over all 4,096 menus of one experiment; every collision matched a symmetry: "The 184 unresolved menus coincide exactly with the menus fixed by some nonzero frame turn: 180 fixed by exactly one, 4 fixed by all three." | written; finite replay (Dec 23, on Drive); **mine:** all 4,096 menus from the stated rules, depths 50, 1,264, 1,542, 1,038, 18, never 184, and never-resolved exactly when a frame turn fixes the grant | `Q164` (sealed by Dec 21, 00:39 UTC), `Q165`, `Q166` |
| 2 | **Prime power means.** "for prime p≥5, 0<m<p(p−1)/2, p∤m, equality of ordinary power means through degree p−1 forces all entries equal." | A decoder from moments exists exactly when equal moments force equal lists; proved "directly using the existing `Obelisk.recovery_iff_constant_on_fibres` theorem" | Lean reported (UI 10:41 to 10:47 AM, Dec 21); "a historical report until the actual file is recovered and independently replayed"; **mine:** the sharpness witness A=(1,…,7), B=(1,1,2,2,2,4,4,4,4,4,6,6,6,7,7) has equal means 4, 20, 112, 668, 4144 and sixth means 184820/7 against 26396, difference 48/7, exactly; a bounded search at p=5 (entries 1 to 7, all allowed m) finds no counterexample. This is evidence, not the general proof | `gap-results-024`, `gap-results-026`, `ov-beal-018`, `gap-results-025`; the prime statement and "a historical report" are from `drive:THE-OPERATIONAL-SPINE` |
| 3 | **Quarter turn under stated premises.** Supply Force (two readings fix the next), Coverage (all four pairs attainable) and Reachability; then exactly one four-step cycle, `T(a,b) = (b, 1 XOR a)`. "Nothing about angles, orthogonality, entropy, Hilbert space or spatial dimension has been stipulated." | Force applied to the next reading; uniqueness by the recovery theorem: "This uniqueness result now passes Lean verification against Obelisk’s existing recovery theorem." | Lean reported; premises supplied: "Whether that reachability follows from a more primitive Obelisk requirement remains open."; **mine:** of the 16 shift rules $(a,b)\mapsto(b,f(a,b))$, 4 are bijective and exactly one, $f=1\oplus a$, puts all four pairs on one cycle; the swap is bijective with split orbits, as the spine says | `pt-supplied-012`, `pt-supplied-013`, `ov-beal-011`, `ov-beal-012`, `gap-results-028` |
| 4 | **Exact paid cost** for a shared-computation family: the count of `change` steps, with "arbitrary sharing and reuse of intermediate computations". "Using the original binary expression operations, with `other` free and `change` paid, the following equality is now machine-checked" | Cost dimension: lower bound against every rival plus an attaining construction (`CANON.md` question 3) | Lean reported, UI 8:27 to 8:36 AM; "The reported Shared.optimal itself remains a source recovery obligation." Not a P versus NP result | `ov-beal-015`, `ov-chain-016`, `r3-cost-007`, `r3-cost-008`, `r3-cost-002` |
| 5 | **The observer inside the system.** "Once the observer belongs to the same fixed, linear F18 system, the external m+1 advantage disappears; if direct access is also excluded, cost doubles again." | Stripping: the outside controller was a supplied premise; removing it changes the cost | written | `ov-beal-016` |
| 6 | **Three aims, not one.** "Exact force, entropy reduction and successful prediction are three distinct optimization problems that can diverge enormously inside the same underlying system." | Separating what the record forces from what a weight supplies | written | `ov-beal-014` |
| 7 | **P versus NP, characterised inside stated models.** "This is genuine mathematical progress within the specified models. The unrestricted P versus NP question remains open." | Force-to-SAT chain (item 22) plus eventual blindness of fixed questions | characterisation; "not a proof of P≠NP" | `ov-fork-021`, `ov-chain-017` |
| 8 | **The compression defect.** "**The minimum number of additional linear dimensions required to preserve repeated application of this distinction is exactly the rank of its compression defect.**" "If D is nonzero some state leaves the retained subspace, which explains why compressing the first step can destroy a distinction that matters to the second." | Step 6 of Dec 18, "6. Repeat after composition." (`Q35`): the test after a second operation; the minimum repair is a rank | written, partly Lean (write-up); UI 6:48 AM; **mine:** the identity $D=PT(I-P)TP=L^*L$ and $(JT)^2=-I$ when $PTP=0$, on random cases | `O-blueprint-036`, `ov-chain-013`, `O-newest-008` |
| 9 | **One obstruction, five readings.** "a single unresolved distinction, an orthogonal direction, a unit of worst-case conditional entropy, a compression defect and an unavoidable requirement for additional representational capacity can all be readings of the same mathematical obstruction." | Unification: one collision read in five measures | written, in one declared model (UI 8:17 AM) | `O-fork-090` |
| 10 | **The cone as a chart of the test,** and the cone derived from combinatorics. Cone: "Every attained record forces the answer"; exterior: "At least one distinction remains unresolved"; cylinder: "The record is independent of the binary answer". Chain found: "the chain from a combinatorial law to the cone exists in the corpus, as Lean text, without the fusion 2-category." | Force read on each point of the chart; Billy's scope rule "The geometry itself is emergent from combinatorics." | written (UI 6:48 AM); the chain as Lean text, not built; the fusion 2-category join open | `gap-geometry-019`, `gap-geometry-028`, `gap-geometry-007`, `gap-geometry-008`, `gap-geometry-009` |
| 11 | **Maximum entropy at both ends forces one reversible wiring.** "maximal entropy at both ends of an interaction can, under the existing signed port operation and finite cylinder constraint, force a unique, deterministic, reversible wiring." A self-return was refuted in the same answer. | Force on the wiring; then the same test on a self-return gave a collision | written, UI 5:47 AM; "The entropy condition itself forces a particular utterance or occurrence" is "Unestablished" | `ov-fork-019`, `O-fork-055`, `ov-fork-020` |
| 12 | **Force extended to taking part.** "Force Logic now determines when participation itself is forced, when abstention is forced, when either remains possible, and when no admissible local response exists." | Force with "participate" as the answer | written, UI after 1:07 AM | `ov-chain-004` |
| 13 | **Memory as a closure.** "An expression’s memory is the structure of distinctions that its possible interactions can still expose." | The test with all future additions as the answer | written, UI 1:00 AM | `ov-chain-009`, `ov-chain-010` |
| 14 | **Only two interaction laws.** Under binary, alternating, bilinear and name-free comparison only silence or the parity of shared incidence remain; one positive meeting rules out silence. "The comparison structure alone still admits silence." | Stripping: list every law meeting the premises | written, UI about 1:00 AM; bilinear and name-free are supplied; **mine:** with wires as endpoint pairs, the forms invariant under every renaming of endpoints are exactly these two, for 3, 4 and 5 endpoints (replay 19), and for every number of endpoints in Lean (section 1.19 row 62); bilinear follows when a fusion's comparison depends only on its parts' comparisons (row 72, Dec 29) | `pt-supplied-022`, `ov-chain-011`, `pt-supplied-023` |
| 15 | **XOR forced at the fusion boundary.** "If we remove XOR as a stipulated fusion operation, can the requirement that information survive fusion itself force XOR to emerge?" Answer: yes, XOR or its complement. "We did not have to supply the common function u in advance. Its existence follows from the requirement that an informative exterior distinction survive." | Stripping a primitive: XOR removed as a premise and recovered from the survival requirement (the test across fusion) | written, UI 12:35 AM; a Lean version at 12:53 AM (write-up); assumes "independent variation over the complete product of these coordinates"; **mine:** exhaustive on three small domains (private parts of 2 or 3 values, shared part of 2 or 3), with h essential to both readings: no other nonconstant decoder survives, and every surviving XOR case splits as $f=F(a)\oplus u(h)$, $g=G(b)\oplus u(h)$; and for arbitrary domains in Lean (section 1.19 row 63). The assumption is the absence of a declared tie between the parts: a tie lets AND survive (row 75, Dec 29) | `ov-fork-005`, `pt-supplied-021`, `pt-supplied-020` |
| 16 | **Vocabulary reduced.** "There is no need to introduce a 33rd word for permission."; "contact may itself be an emergent description."; `reuse` reduces to `covers`. | Stripping applied to the language: each word must earn its place | written, UI 1:18 to 1:25 AM | `ov-fork-008`, `ov-fork-024`, `ov-fork-009` |
| 17 | **Direction, Dec 21, 00:40 UTC.** Bare comparison cannot select an actor ("**Refuted**"). The ordered transformation keeps the order. "Strict containment of forced-question sets determines the unique direction of new answers" ("**Proved**"). Exactly three ordered factorizations preserve a positive turn. Minimum records: 4 bits to decide new answers, 7 bits to decide whether a transfer completes, in the four-question model. | Stripping, then the test on direction, then the minimum record (`CANON.md` question 3) | 19 Lean theorems reported; 6,561 ordered pairs checked (finite); three factorizations mine (n=2, n=4) | `conversation/main.md` lines 3280 to 3985; `Q85`, `Q87`, `mp-lastturns-017` |
| 18 | **Determinism and its edge, Dec 21, 00:11 UTC.** D7 queries and Force evaluation are deterministic ("**PROVED**"). "The present comparison graph always determines which continuing expression changes" is "**REFUTED**". Exactly one of two new comparisons must become positive. The repair is one bit. | The worked example of Part 4 | Lean reported (15 results); refutation by a native collision; mine | `conversation/main.md` lines 2552 to 3268; `Q23`, `mp-peer-018` |
| 19 | **The all-length memory theorem.** "Two preparations have identical replies for every finite request word exactly when their final cuts and all within-block tables agree." | The test with every finite future word as the answer; the record is the merged blocks | written (Dec 20 settlement); later: "not a derivation of that family from naked comparison"; **mine:** future-class counts 1, 2, 7, 50, 788, 26,282 for n = 1 to 6 by brute force, and the block formula, both matching the source (`checks/replay_check.py`) | `A-obl-002-029`, `mp-editions-015`, `pt-supplied-001` |
| 20 | **The turn as the only nontrivial change** under stated conditions. "**Nonidentity for a visible actor** selects the turn under those hypotheses. It is effective exactly on positive comparisons." | Stripping: list every change that preserves all comparisons | Lean reported; admission and occurrence not derived; **mine:** proved in Lean for every comparison space whose comparison separates, and false without that (section 1.19 row 67) | `mp-editions-012`, `mp-implfork-007` |
| 21 | **The bounded seed.** "**We have a constructive answer to the bounded-seed question, under explicit assumptions.**" "The initial description and operating rules remain bounded. The occupied substrate grows." | Counting fibres: "A finite deterministic closed system with \(N\) complete states can have at most \(N\) different autonomous futures." | written, Dec 20, 13:01 UTC; "Its rule, seed and supply of cells are inputs." | `r3-physics-027` to `r3-physics-030` |
| 22 | **The Force-to-SAT chain.** "The switch is forced false precisely when the formula is unsatisfiable." So deciding Force on compact inputs decides SAT. | Force applied to one switch bit over all assignments | Lean source reported (Dec 13, 19:07 UTC; first found Dec 12); mine on 400 formulas | `r3-cost-039`, `r3-cost-024`, `r3-cost-040` |
| 23 | **Saturation with little entropy.** "the critical binary exponential can be fully saturated while the Shannon entropy of the surviving information grows only logarithmically in the critical width." | Separating the record count from a supplied weight | written, Dec 20, 13:11 UTC; "This is a result about the stipulated independent activation law" | `r3-cost-012`, `r3-cost-014` |
| 24 | **A choice from history.** Twins at a fork; "An equivariant deterministic selector supplied only swap-invariant inputs must give them the same answer." The past breaks the tie, and "This regenerates the mark for the next fork." | The test on the selector: symmetric inputs collide; the history mark is the minimum repair | written and run (sealed by Dec 21, 00:39 UTC); pulse, readiness and host supplied | `Q145` to `Q150` |
| 25 | **When a geometry exists.** "There is one positive inner product on V preserved by every action." exactly when no two cases coalesce under repeated action. | The test on all future participation: "Equality means indistinguishability under all future participation." | written (sealed by Dec 21, 00:39 UTC) | `Q161` to `Q163`, `Q168` |
| 26 | **Histories that merge.** "Two distinguishable histories can merge while preserving every future distinction." | The test applied to histories | written, Dec 17, 07:23 UTC | `Q106`, `Q107` |
| 27 | **The register's own reductions.** Charge, fusion, turn, crossing, state, memory and Force are "not primitives" (D6); state is a theorem (F21); determination equals finite derivability (F17). | Stripping applied to the foundations (Dec 18): "IS ALL OF THIS NECESSARY? STRIP OUT EVERYTHING THAT HASN'T EARNED A SPOT" | finite ("session cells"); every item's status file still says `supplied` | `spec/D6`, `spec/F17`, `spec/F21`; `Q118`, `Q119` |
| 28 | **31-AND target S4.** A parity argument gives at least 31; no 31-AND circuit and no proof of 32. | Minimum repair as a gate count: lower bound against every rival | written lower bound; open | `r3-cost-028`, `r3-cost-027` |
| 29 | **Fixed questions go blind.** "Every fixed question eventually becomes blind to the distinction." | The test along an infinite sequence | Lean for the general theorem; "Its complexity application is a written proof." (Dec 12) | `r3-cost-054`, `r3-cost-053` |
| 30 | **Three charges are enough.** "One binary distinction is insufficient. Two independent binary distinctions recover all four charge states." "Three nonneutral charges suffice. Two provably cannot implement NAND, even with arbitrarily many hidden ports." | The test on the charges, then the minimum width | written, Dec 12 | `r3-cost-052`, `r3-cost-051` |

## 3.2 Breaks and corrections

A no with a witness is a designed output (`Q36`). These are the ones the record shows, newest first.

| # | What broke | Witness or correction | Evidence |
|---:|---|---|---|
| 1 | The present comparison graph forces its own successor | Two directions with the same initial graph and different AC; native collision (0,1) | `conversation/main.md` section VII (Dec 21, 00:11); mine |
| 2 | A blueprint suggestion that every interaction needs a supplied direction bit | "I would withdraw the suggestion that the architecture generally requires an independently supplied direction bit." | `mp-lastturns-016` |
| 3 | A universal order-four turn law | "Each individual turn has order two. Their product has order three. This is already a counterexample to a universally compulsory order four." | `gap-results-030` |
| 4 | The novelty of a four-dimensional counterexample | "Its historical novelty does not survive." (Callan 1976) | `gap-results-031` |
| 5 | A displayed sixth-moment difference | "The earlier displayed 26403 and 26396.8 ... are \textbf{not correct}." Correct value 48/7 | `gap-results-033` |
| 6 | A proposed code rate | "proposed unrestricted rate2^(2−t) refuted by affine blocks t/2^t for t≥5" | `gap-results-006` |
| 7 | A d=9 sporadic SIC construction | recorded as falsified (only a quasi-SIC) | `gap-results-037` |
| 8 | The nine-mode entropy extension | "fails **240 of 283** stored multiplier lists after both corrections" | `gap-results-003` |
| 9 | A generated certificate | "Failed synthesis sends every negative through `EncodeRefutedOneOne`, whose payload drops both source parameters." The archived program "passed runtime and was rejected by Lean after translation." | `mp-editions-019`; `obl-blueprint-20261220/implementation/Source-Audit.md` line 78 |
| 10 | One least collision across engines | "the Fundamental `covers` kernel scans first index then second and returns collision `(0,3)`. v8 pushes the first conflict encountered during an arrival scan and returns `(1,2)`." | `mp-editions-018`; mine (Core's scan gives (1,2) too) |
| 11 | A line witness | "With A=B the inner commutator vanishes and the implementation sets the shared-port flag for every C." | `Source-Audit.md` section 4 |
| 12 | Obligation and permission layers the AI had added | "I then promoted that proposed mechanism into a foundational architectural requirement" (withdrawn) | `mp-editions-005`, `mp-implfork-002` |
| 13 | The claim that non-invertible symmetry forces memory | "The broad claim that non-invertible symmetry itself forces persistent memory is false at the channel level." | `r3-physics-039` |
| 14 | Indivisibility from fusion | "the indivisible shadow of the defect came from its signs, not from its fusion rule. A closed route." | `r3-physics-038` |
| 15 | A Gemini four-value arithmetic | "it loses a distinction between the formal defect and the combined support of the two invertible labels." | `gap-providers-020` |
| 16 | A universal pair-product obstruction (K11) | "Seed 716651 refutes the universal pair-product obstruction" | `gap-results-014` |
| 17 | P versus NP statements in a Dec 17 report | "not proved here, and not checked by anyone. They should be marked as imported and unverified, or removed." | `gap-results-020` |
| 18 | APW Conjecture 33 (an outside problem) | "refutes APW Conjecture 33"; "two states in one output fibre with different coherent information" | `Obelisk-Full-Picture-19Dec.md` lines 93 and 117 (Dec 19); not checked here |
| 23 | A negative-control splice | "Another earlier negative-control splice used T_h(z) rather than T_X(z)" | `drive:OVERLAP-ORDER §7` |
| 24 | A stored adjacent braid on charts | "No chart satisfies its literal stored adjacent braid." | `drive:OVERLAP-ORDER §1` |
| 20 | A rejection certificate | "`Orientation.cert.lean` historically widened budget zero to budget one in its rejection statement." | `drive:WITNESS-TO-AUTONOMY §2` |
| 21 | A compiler correctness claim | "The historical compiler correct-output result silently used 2,4,6 inputs for 21,35,7 outputs." | `drive:CROSSINGS §4` |
| 22 | An HC4 rank test | "passes 263,424 coordinate tests and Walsh mod-64 comparisons but disagrees on 1,936 outputs" | `drive:CROSSINGS §4` |
| 19 | Identifying the F18 turn with the geometric quarter turn | "I will also keep the enacted F18 turn distinct from the geometric quarter turn. The former is an involution." | `O-beal-b-013` |

## 3.3 What the ledger shows

From the results search (`deep-pass-20261222/prior-tests/gap-results.md`) and my reading of the tables above:
- It is good at finding where a claim breaks, and at turning a supplied setup into a small exact result.
- It has closed no famous open problem. The 31-AND bound, K11, P versus NP and the unrestricted entropy inequalities stay open.
- In every line the result that matters is what had to be supplied. The newest synthesis: "No general endogenous selection law, all-size efficient SAT solver, P vs NP settlement, or physical dynamics follows." (`Q152`).
- Atlas totals (2,660) count graded assessments, not verified theorems (`gap-results-048`).


# Part 4. How to run it going forward

A protocol for a person or an AI session. It is written in the terms of `.obl` and the register, and it adds no new word and no new rule. Each step names the register item or the word it uses. Where the record leaves a choice open, the protocol says "declare" instead of choosing; those are Billy's calls.

Templates in this folder:
- `TEMPLATE-internal.md`: the report, in plain sections.
- `TEMPLATE.obl`: the same run in the trusted eight words.
- `WORKED-EXAMPLE.md`: the example below, filled in both forms.

## 4.1 The protocol

**Step 0. Ground.** Use only words and items that exist: the 32 words, the register D1 to D7 and F1 to F22, and named results with their files. Any other word is "adjacent language" and must be marked as such. This is how the Dec 21 run did it: "Executable `.obl` words appear in `code`. ... Mathematical notation and explanatory English are adjacent language. ... I have introduced no new `.obl` primitive." (`conversation/main.md`, 00:40 UTC). Billy's rule: "NO NEW NATIVE RULES." (`gap-billy-016`).

**Step 1. Formulate (F12).** Write `𝓕 = (X, S, T, 𝒜, C)` and a required equality `E` if a rewrite is involved (F14).

| Field | Say | `.obl` |
|---|---|---|
| X, cases | the admissible cases, in a fixed order `0..N-1`; finite, or say how they are bounded | `case` |
| S, readings | what is kept of each case; each a Boolean or multivalued column; the constant 1 only if declared | `read` |
| T, target | the answer that must be fixed | `read` (target column) or an `other`/`change` term |
| 𝒜, constructions | which constructions and interactions are allowed: `other`, `change`, and any admitted law (A1) or selector (A2) | named terms |
| C, cost | `other` free, `change` 1 per distinct node; the work bound for Unknown, in steps or cases; the repair measure (4.2) | stated in the report |

**Step 2. Strip.** List every premise. For each, ask: does the conclusion survive without it (`CANON.md` question 1)? A premise is supplied if removing it admits a case that breaks the conclusion. Name that case.

**Step 2b. Name the layer.** Say which of the spine's six layers the run tests: existence, sufficiency, transition, memory, acquisition, or enactment (`drive:THE-OPERATIONAL-SPINE §I`). A result proved at one layer says nothing about the others.

**Step 2c. One answer or a set of permitted answers?** If any permitted action will do, the record needs a cover, not a partition (`drive:WITNESS-TO-AUTONOMY §2`). Test that every record class shares a permitted action, and that this survives each step.

**Step 3. Test (`covers`).** Run `covers(S, T)`. One of two things comes back:
- `Determined`: no two cases with one record and two answers. The answer is forced.
- `Collision(i₀, j₀)`: the least such pair under the fixed order. The answer is not forced on that pair.

**Step 4. Force (`force`).** Run it on the joint question, not on the parts: marginals cannot see joint support (`drive:CROSSINGS §2`). For each record value that matters, run `force(S, r, T)`. Report Is, Isn't, Both or Neither, with the least witnesses. Report Unknown only if the work bound ran out, and give the bound. Never write Unknown for Both, or Both for Unknown.

**Step 5. Certificate (`derive`, `prove`, `refute`).** For a pass, `derive` emits a formula from the readings. For a fail, it returns the least twin. State each verdict with `prove` or `refute`. Note that `derive` gives a correct formula, not a cheap one (F17: "no optimality claim"; see 4.4).

**Step 6. Repair.** If there is a collision, find the minimum repair, and say which measure (4.2). Give a lower bound against every permitted rival and a construction that meets it (`CANON.md` question 3). Say where the added distinction could come from, or say that the count does not tell you (`pt-algorithm-006`). On an unresolved binary domain the repair must be the question itself up to a constant, and for all futures its size is the largest number of distinct future rows behind one record value (`drive:HOW-THE-BREAKTHROUGHS §4`, `drive:PROOF-BANK §2`). A label computed from the record alone never repairs anything.

**Step 7. Repeat after composition.** If the result will be composed with another expression, or a step will be applied, run the test again after it: `reuse` for one step, `compile` for all futures (F21, F22). A pass before composition says nothing about after (`ov-chain-012`).

**Step 8. Report.** Four sections, in this order (`Q32`, `CANON.md`):
1. What is forced: the result, the smallest premises, and the certificate.
2. What is supplied: each premise, each collision witness, each choice.
3. The minimum repair: the measure, the lower bound, the construction.
4. The next irreducible reduction: the remaining implication with its quantifiers.

**Step 9. Outcome.** Billy's order names three outcomes: "PROVE REDUCE OR UNIFY" (`Q133`). In terms of the run (my reading):
- **Prove**: the test passes under the stated 𝓕, with a certificate.
- **Reduce**: a premise is shown to be unnecessary (stripping), or a word is shown to reduce to another (as `reuse` to `covers`, `ov-fork-009`).
- **Unify**: two results are shown to be one test on one record (as section 1.12, or the five readings of one obstruction, `O-fork-090`).
- A **refutation** with a witness is a fourth, equal outcome (`Q36`).

**Step 10. Scope and replay.** State the exact file and hypothesis of every "proved" and "Lean-checked". Keep receipts. Run twice. See 4.3.

**Checking new work against what is already here** (Dec 25).
- A new `.obl` program can be checked against the dictionary's semantics by running `python3 -I algorithm-20261223/checks/obl_eval2.py path/to/folder` from the repo root. Each judgment prints as holding, not holding or skipped. The 38,066 judgments already evaluated serve as a conformance suite for any future implementation of the language.
- `python3 -I algorithm-20261223/checks/run_all.py` reruns every check in this folder and reports any change from its saved log.

## 4.2 Choices the record leaves open (declare them)

| Choice | Options in the record | Default to state (my suggestion) |
|---|---|---|
| Repair measure | frozen supplement `⌈log₂ K⌉` (F24, `covers`); re-encoding (F24 note); fewest probes from a menu (Core) | name it in C; report all that apply |
| Least collision order | first index then second (Rust `covers`); arrival scan (Core, v8) | the register's: least pair under a fixed order (F15, D4 O4.5) |
| Constant 1 | available (D5) or an added assumption (F4, F17) | declare it in S |
| Force names | Is, Isn't, Both, Neither (Dec 21); Forced true, Forced false, Free/Undetermined, Infeasible (F16, built) | give both, once |
| Required equality | six kinds (F14) | name the one a rewrite must keep |
| `model` | needed by the existing reader to open a file; ordered out by Billy (`mp-after-016`) | use it only as file scope, and say so |

## 4.3 Known failure modes, with the record's own witness

| Failure | What happened | Guard |
|---|---|---|
| **Smuggled premise** | An AI added "accepted obligation" and promoted it "into a foundational architectural requirement, introducing grants, mandates, acceptance events" (`mp-editions-005`). Billy: "do not smuggle in your own definitions" (`gap-billy-004`). | Step 0 and Step 2. Every word in the report is either a dictionary word, a register item, or marked adjacent. |
| **Claim not scoped to its file and hypothesis** | The fifth Drive synthesis concludes that every "compiled" statement must be scoped to its exact file and hypothesis (write-up, "The proof bank"). The prime-mean result is "a historical report until the actual file is recovered and independently replayed." (`gap-results-025`). | Step 10. Quote the declaration, its file, and its hypotheses; print its axioms. |
| **Certificate generator that dropped its parameters** | "Failed synthesis sends every negative through `EncodeRefutedOneOne`, whose payload drops both source parameters. The generated Lean theorem concerns width one and budget one." (`mp-editions-019`). | Check that the certificate states the same domain, width, budget and claim as the run. A Lean check of a different statement proves nothing about this one. |
| **Two engines disagree on the least collision** | For `R=[0,1,1,0]`, `q=[0,0,1,1]`: Rust `covers` gives (0,3); v8 and Core give (1,2) (`mp-editions-018`; mine). In my random sample the witnesses differed in 255 of 2,050 collisions, while the verdicts always agreed. | Fix the order in the formulation (4.2). Compare verdicts across engines, and compare witnesses only under one order. |
| **Unknown confused with Free** | F16 keeps them apart: Undetermined (Free, Both) is a property of the cases; Unknown is "a property of the checker". The built dictionary text blurs it: "budget-capped or open asymptotic queries return `Undetermined`" (`DICTIONARY.md` section 1, item 6). | Report Both only with its two least witnesses. Report Unknown only with the bound that ran out. |
| **Weights treated as forced** | "**Weights are part of the premise.**" (`Q113`). Equal partitions with different weights give different results (`pt-supplied-007`). | Any entropy, probability or measure goes in the premise list. |
| **Profiles confused with Force answers** | "the names must not be identified" (`mp-peer-005`). | Say which of the two readings a name is. |
| **A geometric reading taken as a derivation** | "I will also keep the enacted F18 turn distinct from the geometric quarter turn." (`O-beal-b-013`). | Treat a geometric match as a reading until a construction joins it. |
| **A certificate that silently changed its claim** | "`Orientation.cert.lean` historically widened budget zero to budget one in its rejection statement." (`drive:WITNESS-TO-AUTONOMY §2`) | Store the claim, the expected budget and the returned certificate separately. |
| **A chart reused across overlapping slots** | "It is not valid to reuse a pair chart independently on overlapping slots without charging the decoding." (`drive:OVERLAP-ORDER §1`) | Charge the decoding at every cut; the price is the largest fibre. |
| **Depth read as width, or answers read as permissions** | "Depth 15 and width 15 are different quantities." (`drive:CROSSINGS §1`); "Four successful-contact futures suffice, but named-edge permission takes six." (`drive:FIVE-CONTACT §4`) | Count each separately, and say which one is reported. |
| **A lower bound on information read as a mechanism** | "It does not establish the need for an external authority, a random generator or a separately stored bit." (`pt-algorithm-006`). | Report the count and, separately, where the bit could come from. |

## 4.4 The worked example, from the record

**Source.** `conversation/main.md`, Dec 20, 23:59 UTC request and Dec 21, 00:11 UTC answer (sections V to X). The program as run is `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-forced-29580/Direction.obl` (same text in `obl-direction-29580/`); its recorded output is `obl-direction-29580/Direction.json`. I did not run the collection's evaluator. I reproduced every number below with my own code (`checks/algorithm_check.py`, checks 8 to 11).

**The question.** Billy: "Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm." (`Q78`). The claim under test: the present comparison graph alone forces the next graph.

**Formulate.**
- X: the two admitted directions of one positive turn across BC on the chain A – B – C – D: `bc` (B acts on C) and `cb` (C acts on B).
- S: the six comparisons before the turn: AB, AC, AD, BC, BD, CD. They are the same in both cases: 1, 0, 0, 1, 0, 1.
- T: AC after the turn.
- 𝒜: the F18 turn on the graph: when i acts on j, `G'_jk = G_jk ⊕ G_ik` for every other k (`conversation/main.md`, section IX).
- C: `other` free, `change` 1; repair measured in bits.

**Run.**

| | AB | AC | AD | BC | BD | CD |
|---|---:|---:|---:|---:|---:|---:|
| Before | 1 | 0 | 0 | 1 | 0 | 1 |
| B acts on C | 1 | **1** | 0 | 1 | **0** | 1 |
| C acts on B | 1 | **0** | 0 | 1 | **1** | 1 |

(Table from `conversation/main.md`, section VII; mine, check 8.)

**The program, as recorded** (`obl-forced-29580/Direction.obl`, exact):

```obl
model Direction { case [bc,cb] }
read r01 = [1,1]
read r02 = [0,0]
read r03 = [0,0]
read r12 = [1,1]
read r13 = [0,0]
read r23 = [1,1]
read direction = [0,1]
read ac = [1,0]
read bd = [0,1]
prove force(r12,1,ac,"free")
refute force(r12,1,ac)
refute covers([r01,r02,r03,r12,r13,r23],ac)
refute derive([r01,r02,r03,r12,r13,r23],ac)
prove covers([r01,r02,r03,r12,r13,r23,direction],ac)
prove derive([r01,r02,r03,r12,r13,r23,direction],ac)
prove force(direction,0,ac,1)
prove force(direction,1,ac,0)
prove force(direction,0,bd,0)
prove force(direction,1,bd,1)
prove force(r12,1,other(ac,bd),1)
prove force(r12,1,change(ac,bd),0)
```

**Recorded results** (`Direction.json`), with my reading:

| Judgment | Recorded evidence | Meaning |
|---|---|---|
| `force(r12,1,ac)` | `"status":"free"`, least_true 0, least_false 1 | Both: AC after is not forced |
| `covers([six],ac)` | `"collision":[0,1]`, `"supplement_labels":2` | the two directions share every record and differ on AC; repair width `⌈log₂ 2⌉ = 1` bit |
| `derive([six],ac)` | `"least_twin":[0,1]` | no formula exists; the twin is the certificate |
| `covers([six, direction],ac)` | `"status":"determined"` | one added bit, the direction, repairs it |
| `force(r12,1,other(ac,bd),1)` | forced true | exactly one of AC and BD becomes positive: forced |
| `force(r12,1,change(ac,bd),0)` | forced false | they never both become positive: forced |

**Report.**
1. Forced: the fused profile of a positive turn is the same in either direction (section V of the answer, reported Lean-checked); and AC ⊕ BD = 1, AC · BD = 0. "**Exactly one of the two new comparisons must become positive.**"
2. Supplied: the direction. Witness: cases 0 and 1 (bc, cb), same record, AC = 1 against 0. Verdict on the claim: "**REFUTED**, for the claim that the complete present comparison graph alone forces the next comparison graph whenever either positive direction is permitted."
3. Minimum repair: one bit, by all three measures (mine, check 11). "One additional bit is necessary and sufficient to distinguish the two admitted directions in this example." And: "The lower bound concerns information. **It does not establish the need for an external authority, a random generator or a separately stored bit.**"
4. Next reduction: "**Does the distinction determining where that forced result participates next already exist somewhere in the complete operative expression?**" Billy's next order at 00:27 UTC attacked exactly that (`Q8`), and the 00:40 answer is item 17 of Part 3.

**What the example teaches.**
- The algorithm did not answer a plain yes or no. It split the claim into what is forced (the profile, the parity of AC and BD) and what is supplied (which side changes), with a witness and a one-bit repair.
- The recorded `derive` certificate for the repaired record is correct but not cheap: 1,074 characters with 20 `change` nodes (counted from `Direction.json`), where `other(bit(1), direction)` gives AC with no paid step (ac = [1,0], direction = [0,1]). That is F17's "no optimality claim" in practice. If cost matters, search for the cheapest formula as a separate step (`build`, `encode`).

---

## Agreement with the sibling documents

The two sibling documents were pushed while this one was being written: `framework-20261223/FRAMEWORK.md` (branch `claude/obelisk-framework-walkthrough`) and `obl-20261223/OBL.md` (branch `claude/obl-language-walkthrough`). I read both at their commits of Dec 23, about 21:15 UTC.

- **Agreement.** Both put the test at the centre and treat the method as the test turned on claims (FRAMEWORK §14). Both list the same open item on the minimum repair; section 1.4 and Drive item 3 here give the archived proofs that settle its content and size. Both record the same contradictions on the constant 1, the four names, "Undetermined" and "crossing".
- **Taken from them and checked here.** The Born-rule derivation (section 1.9, checked against the repo files). OBL's point that `Classical.choice` appears in the dictionary's own Lean logs: my count is 0 in `ForceDictionary.log`, 6 in `Fundamental.log`, 11 in `StandardComplexity.log` and 18 in `UnifiedDots.log` (`fundamental-9d56c052/lean/`). So `DICTIONARY.md`'s headline "`0` `Classical.choice`" holds for `ForceDictionary` only. This sharpens contradiction 12 below.
- **Where they add a dimension this document does not develop.** FRAMEWORK §20 (generation versus execution), §22 (time and order) and OBL §5 (combinatorics). Each is covered here only through Drive items 10 and 15 and Part 3; the sibling texts are the fuller account.
- **A difference.** FRAMEWORK's C17 lists three criteria that pick three different controllers on one receiver. This document states the same point as a rule (Drive item 18, D5): selection follows only after a criterion is declared.

## What I could not check

- I ran no Lean, no Rust, no Swift and no Python from the collection. Every "Lean-checked", "proved" and "verified" above is the source's own word, except where marked "mine". The collection's .obl files were read as text by my own evaluators (`checks/obl_eval*.py`, `checks/obl_walks.py`); none was executed.
- **Missing from the collection**, so these cannot be checked:
  - the NIST raw tables (`nist-recovery`);
  - HC₄'s `cover.json` and `certificate.json` (`hc4-residual-audit`);
  - `house-29203/network/Latest.md`;
  - the BACKREACTION self-check files;
  - `standing-3e80/selected.json`, although `Mirror.obl` carries the same walk;
  - the 12 MB multi-cut zip and the 11 GB v11 master on the Drive;
  - `relationship-quotient`'s data files (`lines.json`, `final.json`, `upgrade.json` and its logs), which its README links but which are not in the collection.
  - the production study's `rules.py` and its `forcing/extension-test/...` folders, which `blueprint-01a288cc` and `word-spectrum-01a288cc` link but which are not in the collection. They hold the fixed-reader "stated consistency test".

  `NEXT.md` lists where they may be.
- **General proofs not checked**, beyond their finite cases:
  - the quantum lower bounds (`memory-invariant`, `gravity-signed-queries`; the latter's numbers and sharp construction are checked, 1.16 item 35);
  - the Invisible Loop and Sharp Coherent Envelope Theorems in general (`descent-3e80-ports`, sections 4 and 5); they are checked by direct computation on every 5-site graph and on both constructions through 7 sites (1.16 item 34);
  - the minimum of 17 under full symmetry (`anonymous-continuation`);
  - β itself (`beta-relations`);
  - the cubic HC₄ test;
  - that the stabilizer polynomial of `record-optimum` is the exact stabilizer optimum through 1/4 (the crossing 0.24486… itself is checked from it, 1.16 item 12);
  - the "for every n" statements, which I checked only on small n, except those proved in Lean in section 1.19 (the complete-graph constant, the Moving Reference threshold, D5's reach, the Cycle Parity and transfer theorems, and the others listed there; on Dec 30 also inevitability's count, the radical index, witness flips, one message for several readers, and the Reset Lifetime and Directional Preparation theorems, rows 81 and 83 to 87). Still only on small cases: the Neighborhood Deficit Theorem's matching (classical Hall-type graph theory, which the record cites) and the One Bit Witness Theorem's m marks (which needs the dimension of isotropic subspaces).
- **My readings in the .obl evaluator**, where the dictionary is silent: `compare` against a register reads its first slot, and two registers compare at their first slots (147 uses, all consistent with the files' judgments). `perp_inf` and `decide` are checked on their listed finite cases only.
- I read the sixteen Drive syntheses in full and copied them with their zips (one 12 MB zip was over the connector's limit and is not copied), but did not read the zips through (exact archived sources, Lean files, `.obl` programs and the replays written by that session). Results the syntheses mark as "replayed there" were not replayed by me, except the all-length memory theorem, Task 85, the 16-term crossing classification, the compression-defect identity, the cone of pooled counts, the order-ideal theorem, the outside-witness theorem, the 29-class and phase results, the 4,096-menu frame-query census, the 240-of-255 selector obstruction the forced four-step wiring cycle XOR forced at the fusion boundary the two interaction laws, the prime power-mean witness with a bounded search, and the quarter-turn reduction, which I replayed from scratch (`checks/replay_check.py`). By checksum, every archived source file inside the zips is already in this repo as a loose file; what the zips add is the recovery's own material (99 recovered overnight passages, receipts, crosswalks and replay scripts). I searched the recovered passages for uses of the algorithm and added what was missing to Part 2. The 11 GB v11 master and the 12 MB multi-cut zip could not be fetched: the Drive connector refuses downloads over 10 MB.
- The overnight work of Dec 21 is rebuilt from screen recordings. 121 gaps remain open (`deep-pass-20261222/WRITE-UP.md`, "The Codex recovery count"). I did not unpack the split recovery zips; I relied on the deep-pass claims for them.
- **The fixed-reader chain for produce is not reproduced.** The record: "Under the stated consistency test, the cyclic orders of (A,A,B) and (A,A,C) narrow 56 → 16 → 1." (`3-studies/obl-language/word-spectrum-01a288cc/README.md`, line 67). The test itself is defined in a folder not in the collection. I tried four readings on four ports (`checks/produce_count.py`). Cyclic sum zero gives 56 → 16 → 6. Three equal nested returns gives 56 → 12 → 2. Equal reader bits on the three returns gives 56 → 12 → 6. A silent cyclic sum gives 56 → 16 → 10. **Mine:** no test at these two triples alone can end at 1 by cancellation. The silent-pair sum rule passes both, because it shows only on a triple with z active with x alone (section 1.19 row 68, step v). The terminal chain and the general theorem do isolate produce.
- I did not check the outside results that the Dec 19 overview lists under its two theorems. For the APW Conjecture 33 refutation I located its own statement: "**Conjecture 33**: $Q(\mathcal{N}) \le R(\mathcal{N})$ for every quantum channel $\mathcal{N}$ | Atif–Pradhan–Winter (`arXiv:2306.12416v3`, p. 16) | **REFUTED**" (`4-outside-problems/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md`, line 365). Its refutation rests on a resolvability-rate definition and on cited strong-converse papers that I did not check; it is an outside result, not an internal advance.
- Backreaction (section 1.14): the BACKREACTION self-check files (`exchange-visibility/self-check/Results.md`, `exchange-visibility/verdict/Feedback.lean`) and the observer network example (`house-29203/network/Latest.md`, 15, 30, 120 and 136 classes) are cited by later files but not in the collection. I did not check the self-return bound $g\le\sqrt{63}/8$: its cap α is not defined in the recovered passage.
- My check of the "two mathematical structures" claim (`Obelisk-Full-Picture-19Dec.md`) is finite linear algebra over GF(2) with up to 6 dimensions and random forms. Its core (fibres are radical cosets; span(S) + rad(B) is enough) is now proved in Lean (section 1.19 row 27), and so is the converse (row 70, Dec 29). The count 2^(dim V − dim rad B) is proved as well (row 83, Dec 30).
- The 26,000 claims in `deep-pass-20261222/claims/` were searched by keyword, not read in full. Some uses of the algorithm may be missing from Part 2.

## Dimensions the starting list missed

1. **The certificate and its canonical form.** Proof-or-collision (F17, `derive`), the least-pair rule (D4 O4.5, F15), receipts and double runs. The algorithm is only as deterministic as its witness order.
2. **Unknown as a resource contract.** The work bound is part of C, counted in steps or cases (F16).
3. **The repair has three measures,** not one (section 1.4).
4. **The commutation record.** Most Obelisk records are comparisons, so most obstructions are radicals of the commutation form (section 1.12).
5. **Refusal is observable.** What may be erased depends on what every authorized use can lose; permission and refusal belong in the view (`gap-providers-012`, `gap-providers-014`).
6. **Who asks, and when.** "The strongest shared question is how much a machine must retain when the person choosing its next task can change." (`gap-portfolio-015`). Timing of the question changes the memory cost.
7. **Layers that do not collapse.** Existence, sufficiency, transition, memory, acquisition, enactment (the Dec 22 spine, `Q99` to `Q101`); the Reductions answer lists ten (`gap-portfolio-004`). Each has its own minimum.
8. **Symmetry as the source of collisions.** What a frame turn fixes, no record resolves (`Q164`); bare exchange symmetry gives silence (`r3-asks-007`).
9. **Direction from asymmetry of what is forced.** "Strict containment of forced-question sets determines the unique direction of new answers" (`Q87`), and three-valued records (free, forced 0, forced 1) per question.
10. **Weights as premises** (`Q113`). Entropy enters only with a supplied law.
11. **The algorithm applied to its own language.** Words removed or reduced: permission, contact, `reuse` to `covers`, `recover` to `covers` and `force`.
12. **Inner product as a condition.** Angles exist only when nothing coalesces under repeated action (`Q161` to `Q163`).
13. **Partition against cover.** A single required answer needs a partition; a set of permitted answers needs a cover (Drive item 5).
14. **The layer of a result.** Six layers, each with its own minimum (Drive item 2).
15. **Reuse of a program as a partial map,** not its current output (`drive:FIVE-CONTACT §6`).
16. **Depth against width** of a distinguishing future (`drive:CROSSINGS §1`).

## Where the record contradicts itself

1. **The four names.** F16 proposes both = forced true, neither = forced false, is and isn't = undetermined, and says the names "must not be identified" (`mp-peer-005`). The Dec 21 naming gives the Force answers the profile names Is, Isn't, Both, Neither (`ov-chain-008`). The 31-word design orders the answers in Belnap's knowledge order, "`Free -> {ForcedFalse, ForcedTrue} -> Infeasible`" (`gap-providers-016`), which in Belnap's usual naming would swap both and neither (`gap-providers` reader's inference).
2. **"Undetermined".** In F16 it means both answers occur (Free). In `DICTIONARY.md` "budget-capped or open asymptotic queries return `Undetermined`", which is F16's Unknown. `VerdictVal` lists `Undetermined` beside `Proved`, `Refuted`, `Infeasible`.
3. **Minimum repair.** The working method adds the least distinction (Dec 18, `CANON.md`, Dec 21). The register keeps only the coarsest record and rolled F24 back (`Q114`, `Q117`). The built `covers` still returns F24's width (`gap-providers-001`). Core returns a probe count from a menu (`Q69`). Three measures, one name. The archived `boundary-29078` result proves F24's quantity for all futures (`drive:PROOF-BANK §2`), so the register's rollback now stands against a proved theorem of the same kind.
4. **Least collision.** Rust `covers` and v8 (and Core) return different least pairs on the same rows (`mp-editions-018`). Each calls its own pair canonical. (Mine, Dec 25: section 1.19 row 19 proves in Lean that the two orders give (0,3) and (1,2) on the same rows. The verdict is the same; only the witness differs. Billy needs to choose one order.)
5. **The constant 1.** D5 treats it as available; F4 and F17 treat it as an added assumption (`r3-register`; `mp-register-012`). (Mine, Dec 25: the mathematics is not in dispute, and section 1.19 row 21 proves it in general. Without 1, `other` and `change` derive exactly the covered targets that answer 0 on the all-zero record. With 1, they derive every covered target. So the choice changes a verdict only on such targets. F4 gives the reason the choice matters: "_Constant 1 depends on D:_ reachable for K\_n with n even, not for n odd." (`sources/spec/F4/text.md`, line 15, date unknown). What is open is the rule: whether 1 is given. That is Billy's call.)
6. **"Four questions".** `CANON.md` has four (forced, supplied, repair, next). The A1 section of Dec 20 has four different ones (`pt-algorithm-009`). The quadratic-codes dossier has a third set of "four Obelisk Canon questions" (`F-outside-049-003`).
7. **The step lists.** Six steps (Dec 18), four moves (Dec 20), four questions (`CANON.md`), a ten-item checklist (Dec 21), and four dossier variants all carry the name and differ at the start and the end (Part 2).
8. **`model`.** Billy ordered it out (`mp-after-016`). The built dictionary keeps 32 words with `model`; the 31-word version was never built (`Q20`); the blueprint keeps it as file scope only (`mp-editions-003`). The worked example still opens with `model Direction { case [bc,cb] }`.
9. **Derived or supplied.** Register texts say "derived" for many items; every status file says `supplied`, with no Lean file and no test attached (`r3-register`; `spec/F15/status.yaml`).
10. **Recovery as the centre.** An Observatory answer of Dec 21, 00:15 UTC: "I made the mathematics of recovery, retention and transfer the organizing principle of the whole undertaking. **Both of these sessions had already identified why that was insufficient.**" (`O-newest-063`). The Dec 22 spine organizes around keeping and cost again (`O-newest-002`). Neither answers the other.
11. **What the quarter turn needs.** One overnight answer says "Nothing about angles, orthogonality, entropy, Hilbert space or spatial dimension has been stipulated." (`pt-supplied-013`). Another, about the same line: "We still supply a real linear rank condition and a common weighted record." (`pt-supplied-014`). Both can be true of different steps, but the reports do not say which step needs which.
12. **"zero `Classical.choice`".** `DICTIONARY.md` opens with "`0` `Classical.choice`". Its own logs show 6, 11 and 18 mentions in `Fundamental.log`, `StandardComplexity.log` and `UnifiedDots.log`, and 0 only in `ForceDictionary.log` (my count). The recovery theorem uses `Classical.choose` in its proof (`Recovery.lean`), and `CANON.md` allows `Classical.choice`. So the headline is true of one file only.

13. **Is a selector needed?** The language walkthrough (sibling, agent-written): "**No selector is needed above the expressions.**" (`obl-20261223/DERIVATION.md`, line 134). The framework walkthrough and section 3 of this document: the firing is supplied. The record itself has both: one continuing actuator needs exactly 29 classes, yet "The branch-independent reversible supplement advances identically whichever allowed action is taken. Hence a larger record of that type cannot select between the alternatives" (`drive:GAMMA` §5, line 58). (Fixed Dec 25: an earlier version quoted the sibling FRAMEWORK.md's paraphrase of this line as if it were GAMMA's words.) My reading in 1.15: the state fixes what can happen, not that it happens.

14. **Did P vs NP cycle 5 compile?** A Dec 18 audit says cycle 5 "fails to compile" and has no `REPORT.md` (`3-studies/outside-problems/em-audit-2026-12-18/wave2/audit_pnp_cycle3_5.md`, line 21). `3-studies/computation/pnp-cycle5/REPORT.md` exists and reports PASS. Found by the study index; not rerun.
15. **Is the P vs NP closure complete?** Cycle 17 is titled "Complete Unconditional Closure of `dim(A_lin) = 1`" (`3-studies/computation/pnp-cycle17/REPORT.md`, line 1). The foundations map says of cycles 17 and 18 that an isolation audit "shows the final list theorem does not prove the required circuit implications. The d=1 and d=2 cases also remain distinct." (`3-studies/computation/pnp-foundations-map/README.md`, line 75). Not rerun.
16. **Is reuse compulsory?** Some studies derive that reuse forces retained memory (`memory-from-composition`, `transport-cost`). Others refute the unconditional form (`Otherness-Reuse`, `difference-of-differences`, `composition-forcing`). Read together, the forcing holds under the stated continuation requirement and fails without it.
17. **How much does one law carry?** A Dec 18 synthesis says "The assistant had made a unique-other law carry too much of the argument" (`3-studies/whole-picture-and-reviews/grand-synthesis-1218-b/Synthesis.md`, line 24), against the one-law presentations (`3-studies/otherness/one-law 4`).
18. **What does `produce` cost?** The dictionary prices `produce` at 0 (row 14, line 126). Its cost rule charges 1 for each "paid crossing = 4-mark rewiring failure" (`1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`, line 60), and it measures multiplicative complexity as the "Minimum number of $\mathbb{F}_2$-multiplication" gates (same file, line 186). **Mine:** `produce` is not affine even with one input fixed, and it cannot overwrite an input without erasing (section 1.19 row 79). So computing it from bits needs at least one paid step. Either its price counts something other than `change` steps, or it should be at least 1. Every other priced word I checked fits the in-place principle (rows 77 and 79). **Billy's ruling, Dec 30, in this session:** treat `produce` as cost 1. The price is exact: one extra register is necessary and enough (section 1.19 row 80). No judgment in the collection changes, because none states a price for `produce` and my evaluator does not use prices.
