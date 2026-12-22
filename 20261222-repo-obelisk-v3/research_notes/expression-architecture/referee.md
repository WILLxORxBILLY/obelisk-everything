# Referee: Implement items in reports/expression-architecture.md (2026-11-25)

Adversarial pass. Only the Implement items (section 2) were tested, against BRIEF.md and the lane notes.

## Verdicts

| Item | Verdict | Reason | Exact fix |
|---|---|---|---|
| G1 | WEAKEN | Chain and the index idea hold. But "the IETF datatracker indexes every draft, expired ones included" is **[memory]** in germs.md:17, not [read]; the [read] part of RFC 2026 says drafts *leave* the active directory after six months. The session counts (germs.md:113) cover Claude sessions only and use file mtimes, so they undercount. | Mark the datatracker claim [memory], or replace it with RFC 2026 §2.2 [read]. Change to "about 10 Claude sessions per active day (file mtimes; Codex/Cursor not counted), so at least 2,000-4,000 a year." |
| G2 | DEMOTE (fails 2, precedents support a neighbouring claim) | germs.md F5 says "both standards give a sub-agent its own node with a parent edge". PROV-O gives the delegate its own Activity/Agent (`actedOnBehalfOf`). The germs lane's pick is "child germ, folded by default", not "not a germ". OTel's "SHOULD NOT be reported" covers internal detail only, and the same text says nested application-defined workflows SHOULD be reported. That leaves one half-precedent. | Fork: (a) not an expression, part of the parent's trace (follows from the dyad definition); (b) child germ with a `parent` edge, folded by default (PROV, OTel, germs lane). It flips if sub-agent output is reused by other parents. |
| G3 | WEAKEN | The quote is turned upside down. "the next agent ... doesn't even know it exists" is the problem the owner wants fixed, and BRIEF says the next agent "must know it exists". Hiding germs by default works against that. The germs lane says "excluded from default retrieval ... included via lineage or explicit search". That is narrower than "left out of what agents read". | "Untagged germs are kept and counted. Agents see that they exist (count plus a searchable index), but their contents are not loaded into context by default. They can be reached by lineage or search." |
| G4 | DEMOTE (fails 3; internal contradiction) | (i) Under T2's own logic, a declaration by the human half of the authoring pair is the pair awarding its own tag. G4 escapes this only by treating "idea" as non-judgement, yet "declared by you" is a judgement. (ii) BRIEF says "No single person gates what becomes established". G4 makes the owner the sole awarder of the first tag. (iii) The Kubernetes 43% is the lane's own count of **open** issues (germs.md:93). That is a stock, biased toward untriaged items, and it comes from an issue tracker, so it does not show that a confirmer slows research ideas. (iv) "idea-stage scores did not predict results" is too strong: the notes say they "correlated weakly" (conceptual.md:29). | Restate it as a mechanical tag. "`idea` is awarded by a script when the human runs one command and the germ passes form + logged dedup. The human triggers it; the script awards it." Then add "idea-stage scores correlated weakly with post-execution scores". Keep the confirmer question as a Fork until the flip test in germs.md:105 has run. |
| G5 | WEAKEN | The Co-Scientist precedent is not in the notes. germs.md:28 says "whether low-ranked hypotheses are discarded is not stated [read]". PEP 1 [read] and DGM (works.md R2.4, [read via HTML]) still give two precedents. Counter-case not mentioned: Ahrens discards fleeting notes (germs.md:22, [memory]). | Delete the Co-Scientist clause. Add "the only deletion precedent (Zettelkasten fleeting notes) is [memory] and is answered by stepping-stone evidence (germs F3)." |
| T1 | WEAKEN | The marks are wrong: STARD, endoscopy and CONSORT-LLM are all **[abstract]** (conceptual.md:198-208), not "[read]". "Presence items 85-97%" mixes two numbers: 85% is STARD's *overall* agreement across all items, and only 97/95% is the endoscopy audit. "Every tag is yes/no" also conflicts with T3's third state, "stale". | "...humans agree 85% overall and 95-97% in one audit, and fall to kappa 0.23-0.37 on judgement items [abstract]; LLM checkers ... [abstract]." Add "A tag is held or not held; 'stale' is a display flag on a held tag, not a third value." |
| T2 | DEMOTE (the "no human" clause fails 3, and the marks are wrong) | (i) Panickssery and Sharma are **[abstract]** (conceptual.md:43-44), not [read]. (ii) ETP is cited wrongly. The notes (formal.md:39) say Lean "cannot offer any guarantees against false statements" and "the only check on statements is human review". The kernel accepted *proofs*; statements, which are the judgement part, were human-reviewed. So ETP is a counter-case to "judgement tags with no human". (iii) The lane's own counter-case is still standing: LLM checkers over-award and miss absences (CONSORT F1 <0.40, PRISMA +23-30 points). formal.md:145 also sets a flip at panel-human agreement of about 90%, below which "a human must co-sign". (iv) BRIEF defines an agent as a human-LLM pair, so a model with no human is not an agent under the owner's definition. | Keep as Implement: "The pair that wrote an expression never awards its own judgement tags; scripts award mechanical tags." Move to Fork: "who awards judgement tags: a different-family model alone, or a model panel with human sampling or co-sign, decided by measured agreement on this repo's statements (flip at about 90%)." |
| T3 | WEAKEN | The number is misread. formal.md:259 says typecheck-only checking catches 41.2% of drifted statements and the best 2026 detector catches 89.6%. That compares two methods; it is not a rise "in two years". The mark is **[abstract via search]**, not [read]. "Badged artifacts decay" is [abstract]. With those fixed, blueprints [read] plus ETP's attribute-fed graph still give two precedents. | "...typecheck-only catches 41% of drifted statements, the best 2026 detector about 90% (DriftBench) [abstract], so checkers differ widely and old awards should be re-scored as they improve." |
| F1 | WEAKEN | The split is well supported (ETP, comparator, miniF2F, ProofNet, Lean reference). ProofNet's 31.8% is [abstract via search]. The weak part is "fidelity awarded under T2", because that inherits T2's defect, and formal.md:145 is the lane's own Fork on exactly this awarder. | "...and `fidelity` (the formal statement says what the expression claims), with its awarder decided by the T2 fork." |
| F2 | HOLDS (fix marks) | The substance holds: Klein & Roodman [read], seal.py already exists, Claesen motivates the second check. Scheel, Kaplan & Irvin and Claesen are all **[abstract]** (formal.md:80-82), not [read]. The numbers match (96/44, 57/8, 25 of 27). Also note Szollosi (sealed can stand in for good) as the answered counter-case. | Change the three marks to [abstract]. |
| W1 | WEAKEN (owner conflict) | The owner defines works/ as "what works in the system's current state". Immutable ID-named builds that are *not* current (superseded, rolled back) living in works/ means works/ holds things that do not work now. works.md:6 (round 1) said "works/ should be a pointer layer, not a storage layer"; R2 moved to the Nix layout. Nix itself keeps the store (`/nix/store`) apart from the profile. The Lean "no import hook" claim is [read] (works.md:112). | "Importable code lives at immutable ID-named paths in one stable store that never moves. works/ holds only the movable `current` pointers (what works now). Whether the store sits under works/ (e.g. `works/_store/`) or beside it is a Fork." |
| W2 | WEAKEN (BRIEF conflict) | BRIEF says each label folder holds the tag's "standard (criterion + check)" in view, and T1 requires the checker to quote evidence. A fully hidden evaluator contradicts both. DGM [read] supports hiding the *checking functions from the candidate's write set and its view during search*, not hiding the criterion. Red Queen (works R2.5) adds that the evaluator should be frozen per epoch. | "The criterion is public in the label folder. The evaluator's code sits outside the candidate's write set, and its held-out instances and seeds are hidden. A challenger must win over repeated runs, against an evaluator version frozen for that epoch." |
| S1 | WEAKEN | Precedents are solid and the marks match (Hsiao & Schneider [read], 2606.26511 [abstract]). But "in force is computed and every read shows it" needs its inputs to be tracked, and the ledger is git-ignored (`.gitignore:16 inbox/*`; system.md:14 "if the words and ledger stay git-ignored, commit at least their hash chain"). Any other checkout, agent or tool would compute a different, or empty, in-force view. | Add: "The standing records (cases, supersessions) are tracked files. A git-ignored ledger may cache them but is never their only copy; at minimum its hash chain is committed (system.md:14)." |
| S2 | WEAKEN | "cost rose 19-23%" merges two arms: LLM-written files +20-23% (significant), developer-written files up to +19%. "success did not rise" is true only for LLM-written files. Developer-written files gave +2.4 points (p=0.21) and beat LLM files significantly (p=0.038) (system.md:153-155). That actually supports "written by hand" more strongly than the report says. | "...LLM-written files cost 20-23% more and did not help; hand-written files cost up to 19% more and beat LLM-written ones (p=0.038); overviews did not speed finding files [read]." |
| N1 | DEMOTE (fails 2) | The report concedes the point itself: "No system was found that computes the standing of research claims this way", and the grounded definitions came from a secondary page plus the report's own probe. Debian and PubGrub support computing a consistent *install set*; RFC, AFP and Wikidata support supersede-and-record, not the grounded rule. There is also a fit problem with the owner's words: the owner said conflicts are "resolved **or reconciled**", and grounded semantics has no reconciliation, only attack and defeat. An unattacked germ "stands" trivially. Mutual attack leaves both undecided, which can freeze two mature contenders indefinitely. | Implement only: "A conflict is a filed case; standing is computed from cases, never set by hand." Fork: which rule computes it (grounded vs. preferred vs. weighted), and how a *reconciliation* case (both survive, amended) is encoded. |
| N2 | WEAKEN (mark) | foundational.md:126 states the intractability results (AGM Π2p-hard, sceptical preferred Π2p-complete) as the lane's counter-case, with sources marked [memory] at foundational.md:24, so the report's [memory] stands. Precedents: AFP [read] and Maven [abstract]. The rule has a blind spot: two expressions with no dependency path and no declared shared scope can still contradict each other. | Add: "...plus a scheduled sweep for conflicts between expressions that share no declared scope." |

## (a) Mark and number mismatches

1. G1: IETF datatracker "indexes every draft, expired included". Report says [read]; germs.md:17 says [memory].
2. G1: "this repo sees about 10 sessions per active day". The notes count Claude sessions only, by file mtime (germs.md:113).
3. G2: PROV is given as support for "not a germ". The notes say PROV gives the sub-agent "its own node" (germs.md:48).
4. G4: "did not predict results". The notes say "correlated weakly" (conceptual.md:29).
5. G5: "Co-Scientist discards at first review and deprioritises afterwards [read]". The notes say the retention policy is "not stated" (germs.md:28, 87).
6. T1: "[read, conceptual lane]". All the checklist sources are [abstract] (conceptual.md:198-208). "Presence items 85-97%": 85% is overall STARD agreement, not presence items.
7. T2: Panickssery [read] and Sharma [read] are [abstract] in conceptual.md:43-44. ETP "the kernel accepted every contribution": formal.md:39 says statements were checked only by human review. ETP is [read] in formal.md and [abstract] in probes.md, so the report's [abstract] is the weaker mark.
8. T3: "rose from 41% to about 90% in two years [read]". The notes compare typecheck-only with the best 2026 detector, and the mark is [abstract via search] (formal.md:259).
9. F1: "about 32% of ProofNet's Lean 4 ports". 31.8% is [abstract via search]; the report says [read/abstract], which is acceptable but should be split per source.
10. F2: Scheel, Kaplan & Irvin and Claesen are [read] in the report and [abstract] in formal.md:80-82.
11. S2: "cost rose 19-23%" merges +20-23% (LLM-written files) with up to +19% (developer-written files).

All other checked numbers match the notes: 56% vs 50%, 61-100%, 23% vs 50%, kappa 0.23-0.37, F1 >0.85/<0.40, 398, 96/44, 57/8, 25 of 27, 94.6%, 42%, 7.9%, 500 items/2,000 attacks/0.001 s.

## (c) Internal contradictions

- **T2 vs G4.** T2 says the pair never awards its own judgement tags; G4 has the human half declare "idea". It resolves only if "idea" is mechanical and awarded by the script, with the human triggering it (fix above).
- **T2 vs G2 and BRIEF.** G2 defines an agent by its human half, so a session with no human is not an expression. T2 then makes exactly such a human-less session the judge of other expressions. The report never says what standing the awarder has.
- **T1 vs T3.** "Every tag is yes/no", then judgement tags "show as stale", which is a third display state. It needs to be stated as a flag on a held tag.
- **W1 vs owner's works/.** Non-current immutable builds inside a folder defined as "what works now" (fix above).
- **W2 vs BRIEF label folders and T1.** A hidden evaluator vs a public "criterion + check" in `_label/` and a checker that must quote evidence (fix above).
- **G3 vs BRIEF purpose.** Hiding germs vs "the next agent ... must know it exists" (fix above).
- **S1 vs git-ignored ledger.** A computed in-force view whose inputs may live in an ignored path (fix above).
- **N1 vs G5.** G5 says death is a recorded disposition. Under N1 a beaten expression "returns by itself when its attacker is beaten", so a rejection with a reason is never final. The report should say that a disposition is a case and can itself be attacked.

## (d) Quiet contradictions of BRIEF

- G4 makes the owner the sole gate for the first tag, against "No single person gates what becomes established".
- G3 turns "next agent must know it exists" into "agents do not read germs".
- T2 and the F1 awarder: a judge with no human, against "Agent means a human-LLM dyad".
- W1/W2 as noted. BRIEF also asks for germs/ as "One per session" (a folder each). G1 changes that to one index line each. That is defensible from "folders only when they have content", but it changes the owner's design without saying so.
- **The ONE rule** ("nothing moves without at least one tag changing") is not enforced or even referenced by any Implement item. G1 writes a germ line at session start; does that count as a move without a tag change?

## (e) Most important miss

**Statement-level IDs.** system.md:10 (Implement point 3) says to give IDs to statements, not only to whole documents, because partial demotion of the owner's words needs a target smaller than a session. It has three independent [read] precedents: Wikidata per-statement rank, Stacks Project per-lemma tags, and KeyCite's red stripe for partial overruling. S1 gives each vault item one permanent ID and hash. Without sub-item IDs, a case cannot demote one sentence of a turn, and a supersession must either demote the whole turn or edit it. The owner's words "should never ever be edited, but they can be demoted" need exactly this. N1's cases ("parties" down to statement IDs, system.md:54) also depend on it.

Runner-up: the conceptual lane's finding that LLM checkers over-award and cannot reliably certify *absence* (CONSORT, PRISMA). It should shape every judgement-tag check: a checker may confirm a quoted presence, but an absence or "adequate" judgement needs a second awarder.

## Second pass (2026-11-25)

Checked against the rewritten report and all lane notes, including the three crosscut files and `canon/`.

### (1) Marks and numbers still wrong
- **S3, legal citators "[read]"** (report :183). The notes mark Shepard's/KeyCite **[abstract]/[memory]** (system.md:32). Fix: "legal citators flag partial overruling [abstract]".
- **Fork 5, Vines "falls about 17% a year"**. The notes say "falls 17% in odds per year" (formal.md:194). Fix: "the odds of data being available fall about 17% a year (Vines et al. 2014) [abstract]".
- **Fork 7, Arthur 1989 "[abstract]"**. foundational.md:86 marks it [memory]; works.md:117 quotes it with no mark. Fix: "[memory]", or "[abstract]" if works.md:117 is taken as an excerpt. Low priority.
- Everything else checked matches, including the marks fixed in pass 1, Lara [read, partial] (crosscut-claimgraphs.md:21), the Roam/version-control point [read] (:41), and nanopubs [abstract] (:53).

### (2) Canon citations
- measurement 5.1: verbatim and correct.
- measurement 5.2: "Inoperative" and "Unsigned" are each "Distinct from numerical `0`". Verbatim and correct.
- measurement 1.1 and 4.1: correct for "a reading needs its declared method".
- fields_and_state 1.1 and 2.4: verbatim and correct.
- fields_and_state 4.4: correct.
- geometry 1.1: a fair paraphrase of "Nothing inside the space selects, evaluates, or alters `A`".
- **fields_and_state 1.2** (N1). The canon says projections "**generally** discard higher-order joint structure". Fix: marginals "generally discard higher-order joint structure".
- **measurement 4.2** (Fork 5). 4.2 defines `ΔQ` "for any numerical instantaneous quantity `Q`". It says nothing about "valid readings". Fix: "The canon defines a difference only between two numerical values (`measurement 4.2`), and 'could not be checked' is not one (`5.1`)."
- **T1 "An exact correspondence, not an analogy"** overstates. The canon has five categories (Absent, Inoperative, Underspecified, Unsigned, Valid zero). T1 has four states. "stale" has no canon counterpart, and Absent and Inoperative have no tag counterpart. Fix: "The same rule, applied to tags: a reading that could not be taken is never recorded as a value."

### (3) Implement bar
All Implement items now pass. In G4, the Zettelkasten precedent ("promotion by the note's own author", [memory]) supports self-award, which the new G4 rejects. Fix: delete that clause. PEP and Co-Scientist remain as the two [read] precedents.

### (4) Internal contradictions
None remain beyond the G4 Zettelkasten clause above.
