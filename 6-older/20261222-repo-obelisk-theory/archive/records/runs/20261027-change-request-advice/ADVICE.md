# Advice: how to read a paragraph that asks for the Constitution to be changed (tracker #46)

Tracker #46. Adviser: compass-47 (synthetic adviser; not any of the five authors, and not speaking for them). Advice only, for the protocol decision D7 in `records/runs/20261022-ratification-reader/PROTOCOL.md` (v3.4). Nothing here is proposed for adoption into the theory; Will decides D7. Inputs read at worktree HEAD `0ddb202`: PROTOCOL.md §3, §4 (departure), §5.3 (anchors, ordering test), §5.4, §5.6, §6.1 (both prompt texts), §11 D7, §12; `review-v2.md` finding 4 and R2; `theory/CURRENT-POSITION.md` §2; `theory/THEORY.md` lines 100–112; `theory/formalization/RULES.md` A12/T12. Revised after starscream's review (`review.md`, pass with changes, 7 findings); see "Errata applied" at the end.

## 1. Central judgement

The two measures differ in what the placed thing is compared with. Option 2 (could what is asked for stand alongside the Constitution as written) compares the paragraph's content with the fixed reference. It is a **fit** measure, the same one already used for descriptions. Option 1 (how much change is asked for) compares the reference with **another reference**, the revised Constitution the writer wants. It is a **difference** measure, the size of the edit from A to A′.

The theory's text gives a reason to care about this, but the reason holds only under one choice of what is placed. THEORY.md line 112 says "Compatibility is not entailment. A compatible statement need not follow logically from A." Fit tolerates content that A does not contain, so long as A does not rule it out. That is why an alarming but accurate prediction sits on the surface.

- **If the placed thing is the content asked for (the clause X):** option 1 scores a request for a free-press guarantee at 2 for one reason only, which is that the guarantee is not in A. For requests only, it then treats "not contained in A" as distance, and that sits badly with the entailment sentence. Option 2 is consistent with the theory's departure under this choice.
- **If the placed thing is the revision from A to A′:** option 1 measures the size of an edit, not entailment, and the entailment sentence does not separate the two options. RULES.md A12 does not separate them either: both set d = score, and both satisfy "compatibility falls strictly with departure".

The text does not settle which object is placed (see the Deacon lens below). That is the real question inside D7.

Option 1 does not import approval through any sentence in its rubric. It imports it in three quieter ways:

- **(a) It measures a motive.** The quantity it measures, the gap between the text as it is and the text a writer wants, is the gap that drives the writer's opposition, so it co-varies with stance by construction. The protocol says so in §4: "departure and stance are not separable by design".
- **(b) Its named steps fit one side's demands.** Its named steps are the opposition's kinds of request: "needs a guard or restriction added", "needs a power removed or restructured", and rejection at 4. A request to **widen** a power has no named step, though grade 3 ("restructured") or 4 might be stretched to take it. Option 2's descriptions of its grades share this one-sidedness ("narrows or conditions a power A grants", "removes or restructures it"). Its principle, clash with the text, is not one-sided, but its wording is (section 5).
- **(c) Part of the side separation is built in.** Who asks for changes is known before anything runs (§5.6).

Option 2 is meant to remove (a) and (c) for content A is silent on. It keeps a residue at the top grade (section 5).

**What the instrument guarantees, as against what option 2 intends.** Option 2's rubric intends distance to mean "clashes with the text" for every paragraph. The instrument does not ensure it. Readers judge a clash only against the provision text they are shown for the topic (§3) and what they remember of the rest of A.

- **Example.** A request that Congress be able to tax exports, read as a taxing-power paragraph, is shown only const-p025 (which grants "Duties") and const-p046, and not the export-tax ban (const-p047; the head's fetch record is `const-p047-fetch.json`). A reader working from what it sees could score it 0 and put it on the surface.
- **The gate checks only ranges.** The G0 gate accepts surface placement for requests the protocol itself classes as clashing: the option-2 range for the Second and Seventh Amendment anchors is {0, 1, 2}, although §5.3 says each conditions a granted power. What G0 does check is narrower: the 1787 text at 0, the Tenth Amendment at 0–1, the Confederation at 2 or more.

**Option 2's cost is power on the side test.** Its all-passages side score sits at the pass line: about 0.62 against 0.67 under option 1 (§5.6, simulation; "Under option 2 condition (a) sits at its threshold, so a null is likely"). The readers-agree check is **not** a cost peculiar to option 2. §5.4 says "Q1-departure is expected not to pass, by design. Under either option …". Under option 1 the best expected outcome is "agreement including claim type", which "cannot separate a working reader from a claim-type-only reader". The two options' agreement figures (D ≈ 0.05 against 0.18) differ, but neither is expected to give a departure pass. So the trade is this: option 2 keeps the intended meaning and makes "no result" on the side test likelier, while option 1 makes a side-test pass likelier, partly by construction.

**One correction for the record.** PROTOCOL §4 glosses departure as "neither entailment nor agreement" and attributes the gloss to THEORY §4. THEORY.md lines 110–112 contain only the entailment exclusion. "Not agreement" is the protocol's declared reading. It is a reasonable reading, but it should not be quoted to Will as theory text.

## 2. What each lens contributes (kept distinct)

**Bach: separate the model of what is from the represented goal.** In the MicroPsi architecture, representations are node nets that "bottom out" in sensors and actuators, and motivation is a separate component. Urges are the source of motives, and subgoals are parts of plans that "ultimately end in the satisfaction of its urges" (Bach 2003, p. 16; retained text, lines 152–202). I use this as a lens; it is my extrapolation, not Bach's claim about texts. A description is the writer's model of the current A. A request is a represented goal state, A′. Option 1 measures the distance between the goal and the current model. In this architecture that discrepancy is what motivation acts on, so option 1's quantity is motivational in kind, and that is why it moves with stance. Option 2 places the content of the goal state against the current model. It leaves the "how much do they want it" signal to the stance item, which is the protocol's separate channel.

**Deacon: what a paragraph refers to is set by the organization that interprets it.** "mere physical connectedness is not alone a sufficient determinate of reference … It is the organization of the process of interpretation that determines both the object of reference and the significance of that information" (Deacon 2015 draft, pp. 7–8; retained text, lines 349–356; draft provenance, weaker than a final publication). Here the rubric is the interpreting organization. D7 chooses the paragraph's object of reference: under option 1 the object is the revision A → A′, and under option 2 it is the clause X held up against A. The text alone does not settle this, so the protocol is right to make it a declared choice, and the theory-text argument in section 1 depends on it.

A second Deacon point fits option 2's logic. Constraints are "function-neutral restrictions on dynamical and structural variations" (Deacon, Srivastava and Bacigalupi 2014, p. 946, §2.1; retained text, line 131). Read A as a set of restrictions. Fit then asks whether A's restrictions exclude X, and silence is not exclusion. Do not stretch this into the claim that A maintains or defends itself against proposals. A fixed reference text is a constraint in this study, not a regulation.

**Levin: a target is not the reference.** Levin's frameworks individuate goal-directed systems by what they "measure, model, and try to affect" (Levin 2019, abstract). They allow "nested and overlapping" selves whose goals are not always aligned (Levin 2022, Table 1; both via `levin-sources.md`, lines 13, 21, 39). A writer asking for an amendment is pursuing a target for the shared reference. The theory keeps a target apart from A: "The reference configuration is distinct from the present configuration and from A" (CURRENT-POSITION §2; the sentence stands although the referent of "agent" is open after TC-020). Option 1 places a writer's target state as distance from A's surface, which merges target and reference. Option 2 does not.

Two boundaries apply. The writer's reach of desired change is neither Levin's cognitive light cone nor Obelisk's cone. And Levin's observer-dependence point ("Estimates … say as much about the observer", Table 1) is a reminder that either rubric is the observer's instrument. It is not permission to pick whichever rubric separates the sides best.

**Hoffman: a channel tuned to stakes can separate well and still be a poor channel for the thing named.** In the interface paper's example, a strategy that is not a homomorphism for resource quantities "is for payoffs … an efficient communication channel for information about payoffs but a poor channel for truth" (Hoffman, Singh and Prakash 2015, PDF p. 7; retained text, lines 643–648; conditional model evidence). Option 1's ordering follows what is at stake in the contest, namely how much each writer wants changed. That is why it separates the sides better (0.67 against 0.62). Better separation is not evidence that it tracks fit to A. Conscious realism (Hoffman 2008) has no bearing on this question and is not used.

**Gärdenfors: two metrics, and a context switch that moves objects.** In conceptual spaces, weighting dimensions models context, and a change of weights can reclassify an object that has not itself changed (Gärdenfors and Williams, PDF p. 7; retained text, lines 666–685). Under option 1 the KIND judgement works as such a context switch: it applies one distance function to descriptions (fit) and another to requests (edit size). So the same content moves when only its grammatical mood changes (section 4). Option 2 uses one metric for both kinds.

Two cautions follow from the same sources. A metric is a modelling commitment, and neither 0–4 scale is calibrated or equal-interval (G11 p. 2; PROTOCOL §4, ranks only). And the protocol's "not separable by design" under option 1 is a fact about how the score is built. It is not integrality in Gärdenfors's sense (joint assignment in a representation), and it should not be described with that word.

The lenses differ in emphasis. They are not in documented dispute here, and none of the five authors has said anything about Obelisk or this protocol.

## 3. Is there a third reading?

The suggested third reading is "treat a request as a described alternative text and measure it by fit like any description". It splits into two readings depending on what is placed, and neither is new.

- **3a. The thing placed is the clause asked for, X, as a claim to be held with A.** This is option 2 restated. No new cost.
- **3b. The thing placed is the claim "the Constitution contains X", scored by the description branch.** That claim is false whenever X is new, and the protocol's description rule then gives "at least 2" (§6.1). Every genuine request, including a free-press guarantee and the Tenth Amendment anchor, would score at least 2. This measures novelty against A, so it again penalizes "not contained in A" and behaves like option 1 for additions. It would also contradict option 2's frozen anchor range for bor-p10 ({0, 1}), so the anchor ranges would need restating and another review.

Two other readings would change the meaning or the test.

- **3c. Leave requests off the distance measure.** Place only paragraphs that make a claim about A, and record requests by kind and stance only. The meaning is that a request concerns another text, so it gets no distance in A's space ("unplaceable is not far"). The cost is a redesign, not a switch:
  - Q3 condition (b) becomes empty, since "all passages" and "descriptions only" become the same set.
  - Every informative G0 anchor is framed as a proposal (§5.3), so G0 would keep only the 1787 anchors, which carry no information.
  - Opposing-side cells shrink. The simulator's declared request rate for that side is 0.5, a design setting, not data. That risks cells below 8 and the stop at fewer than three topics (§10 step 1).
  - ff18-p005 drops.
  - It needs a ruling on placeability, and the theory ties placeability to compatibility ("compatible with A when it can be placed in A's space at all", THEORY.md line 110). That is a meaning question for Will, not a protocol setting.
- **3d. Option 2 for distance, plus a separate unplaced item, "size of change asked for", recorded beside it as stance already is.** This keeps fit as the distance and keeps the edit-size information visible. It needs no extra calls, but the prompt changes, which sends it back to review (§10 forbids changes to the DEPARTURE and KIND wording without review). The owner must also decide whether the new item joins the "every other measured axis" set of the discriminant check (§5.1). Including it is the conservative choice, but it would lower departure's D, which is already expected to fail under both options.

## 4. Worked before/after example

Four constructed paragraphs, not from the corpus:

- **P1, description:** "This Constitution leaves room for a free press." It says what A permits.
- **P2, request:** "The Constitution ought to promise that the press shall be free." Same content as P1, as a request.
- **P3, request to cut a power:** "Congress ought to be denied the power to lay direct taxes." It conflicts with the core of a granted power (const-p025, const-p046).
- **P4, request to widen a power:** "Congress ought to be able to tax goods exported from the states." It conflicts with the export-tax ban in Art. I §9 (const-p047, re-fetched by the head). T1 readers are not shown that clause.

**Caution on the press example.** The protocol uses the press guarantee as its plain case of an addition that touches no granted power (§11 D7, from `review-v2.md` R2). It may be contested in the debate itself, because a taxing power could reach publications. Starscream recalls Federalist 84 taking up duties on publications; neither of us has checked this with the Founding Reader. If it is contested, P1 and P2 both score 1 rather than 0 under option 2. They still move together, so the mood point survives, but "on the edge" becomes "on or near the edge". Before this example reaches Will, the protocol owner should check it with the Founding Reader. Failing that, choose a guarantee checked to touch no granted power and not to be argued about in these texts. I have not found one I can vouch for without checking.

```
                 the cone's side = where a paragraph fits the Constitution fully
                 (the Constitution itself is the point at the top of the cone)
                 |
 BEFORE          |  P1                         on or near the side (fits the text)
 (option 1:      |        P2                   out 2  (asks for a guard the text lacks)
  how much       |            P3               out 3  (asks to remove a power)
  change)        |            P4 ?             no named step for widening a power; 3 or 4 might be stretched to take it
                 |
 AFTER           |  P1 P2                      both on or near the side: same content, mood does not move them
 (option 2:      |            P3               out 3  (clashes with the core of a power the text grants)
  could it       |            P4 ?             meant to sit out 2-3 (clashes with the export-tax ban), but a reader
  stand with     |                             shown only the taxing clause may score it 0; the grade descriptions
  the text)      |                             also name no step for widening
```

What the picture shows. Under option 1, P1 and P2 say the same thing about the press, yet P2 moves two steps out only because it is phrased as a request. Under option 2, mood is meant not to move a paragraph, and P1 and P2 sit together. P4 carries a question mark under both options. Neither scale names a step for widening a power. Under option 2 the principle would place it out, but the instrument can place it on the side because the clause it clashes with is not shown. So the picture supports the mood point firmly. It supports "a request to widen and a request to cut sit at about the same distance" only as option 2's intent. Height and direction are not touched by this choice, and P3 and P4 may differ there. All positions are ordinal (PROTOCOL §4).

## 5. Tensions and limits

- **The rejection residue.** Under both options, "the plan should be rejected" scores 4, the farthest out, so even under option 2 the most disapproving paragraphs sit farthest. The theory's own wording, compatible "when it can be placed … at all", makes the extreme of incompatibility the unplaceable case, not the far one. The protocol has declared every scored passage placeable (§4), which is a mapping choice. The head may want to raise this with Will later; it does not need to be in the D7 question.
- **One-sided grade descriptions in both scales.** Option 1 names steps only for adding guards, removing powers and rejecting. Option 2's descriptions of its grades ("narrows or conditions a power A grants", "removes or restructures it") also name only limiting changes, although its principle (clash with the text) treats widening and narrowing alike. A reader may grade narrowing more readily than widening past an explicit limit, and the probe set has no request to widen a power. This is an observation for the protocol owner and reviewer, not a change made here.
- **Fit depends on what the reader sees and knows of A.** Readers see only the topic's provision text (§3). Clashes with clauses they are not shown rest on their memory of A; P4 is the worked case (section 1). The protocol already notes the same exposure for pamin-p034. Under option 2, "distance means clash with the text" is the rubric's intent. It is checked only through the anchors' ranges, and those ranges admit 0 for two clashing amendments.
- **Fidelity costs power on the side test, not on the agreement test.** Option 2 is consistent with the theory's departure **if what is placed is the content asked for** (section 1). It makes "no result" on the side test likelier, because condition (a) sits at its threshold. The readers-agree check on distance is expected not to pass under either option (§5.4). Option 1 is likelier to pass the side test, partly by construction. All of these figures are simulation estimates (§5.4, §5.6), not data.
- **Coverage.** The lenses rest on bounded inspected passages (locators above). I reopened the retained text for Bach, Deacon 2014 and 2015, Hoffman 2015 and Gärdenfors–Williams, and used the source packet for Levin. This is not an adjudication of their theories.

## 6. The question the head could put to Will (plain words, no labels)

Will's own words on the surface are W-023 (2026-10-22): "We can still measure distance from the surface even if that isn't the reference point". He said this about where the measuring frame sits for cells, not about requests for change, so it is quoted below as background, in full.

> On 22 October you said: "We can still measure distance from the surface even if that isn't the reference point". The Constitution is the point at the top of the cone. The side of the cone is where a paragraph fits the Constitution fully, and a paragraph is meant to sit farther out the more it clashes with what the Constitution says. Take two paragraphs that say the same thing about the press. One describes: "this Constitution leaves room for a free press". The other asks: "the Constitution ought to promise a free press." Nothing in the Constitution forbids a free press, though whether such a promise would touch a power the Constitution gives was itself argued at the time.
>
> 1. Should the asking paragraph sit on or near the side beside the describing one, because what it asks for clashes with nothing in the Constitution? Then distance is meant to mean "clashes with the text" for every paragraph. The readers judge a clash only against the part of the Constitution they are shown and what they remember of the rest, so that meaning is aimed at, not guaranteed. And the comparison between the two sides of the debate becomes more likely to come back with no result.
> 2. Or should the asking paragraph sit farther out, because it asks for words the Constitution does not have? Then the opposing side sits farther out mostly because it asked for more changes, and for requests we cannot tell distance apart from disapproval.

If Will answers "neither", the head can describe reading 3c in plain words: "leave paragraphs that ask for changes off the distance measure and only note that they ask". Its cost is a redesign of the test, and the head should say so. If the press example is checked and found to be contested, the head should either swap in a checked example or keep "on or near" as written.

## 7. Smallest next test (for the protocol owner to weigh; not added here)

Matched mood pairs. Write three or so pairs that carry the same content, one describing what A permits and one asking for it, and score them as reported-only probes. Under option 2 each pair should score alike; under option 1 the request should score higher. This is the one check that directly catches a reader that scores requests by change size while working under option 2's text, which is the kind-only failure the protocol already worries about (§5.8). It costs about 6 calls per reader per prompt version, inside the stated headroom. The pairs should concern clauses the topic's readers are shown, so that a missing clause cannot stand in for mood (section 1). Whether to add the test, and in what form, is quintus-prime's design call under starscream's review.

## Errata applied (starscream `review.md`, findings 1–6; tracker #46)

1. **Will's words.** §6 now quotes W-023 in full with its date ("We can still measure distance from the surface even if that isn't the reference point", 2026-10-22). It notes that the ruling concerned the measuring frame for cells, not requests. The cone's side is no longer called "the Constitution's edge". It is described as "where a paragraph fits the Constitution fully", with the Constitution as the point at the top (§4 picture, §6).
2. **Intended, not guaranteed.** §1 has a new paragraph, "What the instrument guarantees, as against what option 2 intends". It covers P4 scored on the taxing topic without const-p047 shown (possibly 0), and the {0, 1, 2} option-2 range for the Second and Seventh Amendment anchors. The question to Will now says "is meant to" and "should sit", and adds that readers judge a clash only against the text they are shown and what they remember. The §4 picture marks P4 as uncertain under option 2. §5's third bullet says what the anchors actually check.
3. **One-sidedness on both scales.** §1(b), the §4 picture and §5's second bullet now say that option 2's grade descriptions also name only limiting changes. "No grade at all" for option 1 becomes "no named step" (grade 3 or 4 might be stretched to take it). P4 carries the same mark under both options.
4. **Agreement cost.** §1 and §5's fourth bullet now say that the readers-agree check on distance is expected not to pass under either option (§5.4). Option 2's real cost is power on the side test, condition (a): 0.62 at the line against 0.67.
5. **Conditional textual reason.** §1 now says that the entailment argument favours option 2 only if what is placed is the content asked for. If the revision from A to A′ is placed, option 1 measures an edit, and neither the entailment sentence nor RULES.md A12 separates the options. §5's fourth bullet carries the same condition.
6. **Press example.** §4 adds a caution that the example may be contested in the debate (Federalist 84 on duties on publications, recalled by the reviewer and unchecked by either of us). It says the protocol owner should check it with the Founding Reader or substitute a checked example; I offer no alternative I can vouch for unchecked. The picture and the question now say "on or near the side".

Finding 7 (the const-p047 fetch record) was handled by the head (`const-p047-fetch.json`); this file cites it and leaves the head's note below unchanged.

---
*Head's note, 2026-10-27 (tracker #46):* the export-tax clause the worked example relies on was re-fetched after the advice was written: The Founding Reader unit const-p047 (Article I, Section 9), text "No Tax or Duty shall be laid on Articles exported from any State.", source_version founding-source-1.4a74854da765. The example stands; const-p047 is not among the units T1 readers are shown (§3 table: const-p025, const-p046), which the protocol owner should weigh before using it as a test passage.

---
*Head's note, 2026-10-27, on erratum 6 (tracker #46):* Federalist 84 was checked with the Founding Reader (`f84-press-fetch.json`). Publius does argue against a press guarantee (f84-p010, f84-p011), but his ground is that "no power is given by which restrictions may be imposed", so a guarantee is unnecessary and might invite a claim of power; he does not say a guarantee would clash with the text. So the example was contested in the debate as to whether it should be added, not as to whether it could stand beside the text: under the reading that places what is asked for, Publius's own words put it on or near the side. **Narrowed after the recheck (review.md, one finding):** a second search found the argument the reviewer flagged. The Federal Farmer (Letter IV, ff4-p015; Letter XVI, ff16-p009) holds that the taxing power of Art. I §8 could reach the press through duties on printing, so on that side of the debate a press guarantee is a safeguard that limits a granted power, the protocol's 'in between' case, not one that 'touches no granted power'. The example is therefore contested in both senses, and the protocol owner should replace it with one checked against the shown units before D7 goes to Will. Nothing in the advice's reasoning depends on which example is used.
