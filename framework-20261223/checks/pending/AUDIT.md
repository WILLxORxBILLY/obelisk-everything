# Audit of the "whole", "lift" and "one law" claims

Auditor-written, 2026-12-26. Independent of the agent who made the claims. "Verified" means I ran or proved it. "Judged" means it is my reading.

## Verdicts

| Claim | Verdict |
|---|---|
| C1 trace is other to both makers | Holds |
| C2 the whole keeps its total | Holds, with stated conditions |
| C3 one whole on another = cross product | Holds, and more generally than claimed; one phrase is too strong |
| C4 the lift forces one weight, so P1 and P2 | The theorem holds. The conclusion "so it forces P1 and P2" holds only with changes |
| C5 exactly two of 512 laws | Holds, for fixed laws that read only the pair |
| C6 two pairs: silent traces die, 20 weights left | Holds with a change |
| C7 the lift is a premise; nearest grounding is F4 and C1 | First half holds. The grounding half fails |
| C8 new here, standard mathematics | Not contradicted by my search; some ingredients are already in the core |

## The most serious problem

**On one pair the lift is the conclusion in other words.** `Audit.lean`, `lift_iff_same`: once all three meanings occur, "the lift holds" and "every positive comparison counts the same" are equivalent. The files under test prove only one direction. The part of the lift that does the work is two items {i, k} meeting one item j, and that instance says exactly w(i,j) = w(k,j). So the lift is not a weaker premise than P1 and P2 there. This is the pattern of the earlier audit finding: "But the restriction is the premise itself, not a consequence of the grammar." (`SYMMETRY-PREMISE.md` line 52).

It also costs more: signed words, whole-number totals, a size form, a law of the shape w(i,j), and a demand on every sub-collection.

## Reruns

- `Whole.lean`, `Lift.lean`, `OneLaw.lean`: exit 0. No `sorry`, no custom axioms; only `propext`, `Quot.sound`, and `Classical.choice` in one theorem.
- `laws.py`, `lift.py`, `two.py`: run, and print the numbers claimed.
- The four `.obl` files as delivered: exit 0.
- **Fault:** `lift.py` does not produce the delivered `lift_force.obl`. It writes a version that says right angles alone leave `is_on_isnt` "free". That file fails (exit 2, judgment 10). The delivered file was corrected by hand; the script was not. Rerunning `lift.py` in place overwrites the good file with the bad one.
- `lift_force.obl` and `whole_force.obl` look up tables filled in from Python. They are not separate evidence for the test columns.

## Claim by claim

### C1. Holds
The Lean statement matches the English. It uses self-silence, symmetry, and linearity (F2, F8).

### C2. Holds, with conditions
Verified by an exact linear solve with my own matrices, on one and two pairs, with items meaning nothing included. The Lean statement matches: a law w(i,j), any crossing sign, one round.

Conditions the English should state:
- **The sign carries it.** With XOR of meanings instead of signed counts, "every silent pair" and "everything" also never move the total (0 of 300). By plain count, every law that performs anything changes the total.
- **Counts are never negative.** Otherwise extra solutions appear.
- **"Nothing" counts as a meaning with a total.** Otherwise a thing on its own meaning is not excluded.
- **The law may read an item's history, but not what else is present.** Counterexample: {+is, +is, −is}, where the first acts on the other two. All are silent, two traces are left, and the total does not change.

### C3. Holds, more generally than claimed
The signed trace total is linear in each maker's signed counts. So any law that reads meanings only has this property, for any number of pairs (one-line argument; 450 random tests, 0 failures). It is a feature of P1, not special to "every positive comparison". A history-reading law breaks it (393 of 450).

**Too strong:** "nothing else about their insides matters". The number of traces does depend on the insides. Example: {} and {+is, −is} have the same totals. On {+isn't}, the first leaves 0 traces and the second leaves 2.

### C4. The theorem holds; what is drawn from it is too strong
Verified with my own matrices for 12 items (3 meanings, 2 signs, 2 histories): one weight for all 96 positive pairs.

**Sign and size form.** For each crossing sign the size form is fixed up to an overall sign, and the result then holds, quaternion case included. The form used is the matching one. With a mismatched form (48 of 64 combinations), the lift kills every positive comparison. With unsigned counts it also kills every one, which contradicts decision 1.

**What is missing:**
1. **The project's minimal start is not covered.** From {is, isn't}, "is acts on isn't, never the reverse" obeys the lift (`minimal_start_allows_priority`). `both` is needed. Repair: replace "every meaning occurs" by "traces are items" (`lift_same_closed`).
2. **P1 is forced on positive pairs only.** Silent pairs of the same meaning may still read history (48 free weights). C2 closes this.
3. **P2 is not covered as the project defines it.** P2 is "the law uses no anchor beyond the pair it decides" (`SYMMETRY-PREMISE.md` line 62). Writing the law as w(i,j) already assumes that it does not read what else is present. Counterexample: "perform every positive comparison while fewer than four items are present". It reads only the present state, favours no name and no order, obeys the lift and keeps the total at every stage. It performs 2 comparisons and then stops, with 8 positive pairs never performed (`counting_law_stops`, `attack4.py`). The project itself says decision 4 allows laws that read item counts (`FORMULATIONS.md` line 70). So the lift does not give "no last step" for such laws.
4. **One pair only.** See C6.

**What the lift does exclude:** the project's own stopping laws `priority_stops` and `history_stops` (`NEW-RESULTS.md` 14p), once their traces are items. That is a real result.

**Is the project's process a law w(i,j)?** Yes as a total: each positive ordered pair is performed once, so w = 1. No, round by round: from round 2 on, what one round performs breaks the lift, because older pairs are not repeated. The claim must say w is the total over the run.

**Which wholes?** If the lift is asked only of splits of what is present into two parts, 41 weights stay free. It needs arbitrary sub-collections.

### C5. Holds
Verified: lift 16 laws, silent to itself 8, both 2, and they are the two named.
- The lift alone, plus one positive step, already forces all six positive comparisons. The second condition only removes a thing on its own meaning, and only if "nothing" is counted.
- The 512 laws already read meanings only, so P1 is built in. `main` below removes that.
- The counting law above escapes, so "forced" means: among fixed laws that read only the pair.

### C6. Holds with a change
Verified: 20 free positive weights on two pairs, 336 on three, one per other pair. The count of 20 stays the same when histories are allowed, which `two.py` did not test.
- **Change 1:** the lift kills silent traces between *different* meanings. The 15 of a thing on its own meaning stay free.
- **Change 2:** the third meaning must occur. From the project's start a, b, c, d only 6 meanings are reached. Then 2 positive weights are free, and the 18 silent pairs across the planes are not killed by those 6 items alone.
- P2 therefore fails on two pairs.

### C7. The lift is a premise: holds. Its grounding in F4 and C1: fails
**F4 does not ground it.** F4 is "[p, q](x) = p(x) ⊕ q(x)". A whole there is an XOR with no counts and no signs.
- Taken as one item, such a whole obeys C1 automatically, which says nothing about w.
- Taken part by part, no yes/no law of the 512 makes the XOR trace of two other wholes other to both makers. "Every positive comparison" already fails at P = {is, isn't}, Q = {is}: it leaves `both`, which is silent to P (`register_whole_breaks_C1`).

**"Right angles" is not C1 carried over.** C1 says "other". Between signed words, other means anticommuting.
- On one pair the two agree for wholes. The core already has the reason: `anticomm`, AB + BA = tr(AB)·I (`core/ObeliskV6/Forms/Traceless.lean` line 98). This is a better grounding than F4.
- On two pairs they part. The literal lift, "the trace is other to both makers", kills all 120 positive comparisons, so nothing could ever happen. Smallest case: P = {a, c}, Q = {b}, with a other to b and c silent to both. The trace a + b is silent to c.

**Sources against treating it as part of the bare frame:**
- "The F8 comparison plane and its alternating commutator determine neither a unique central lift nor a Euclidean metric. [...] Treat the signed lift, permitted channels and reference, and any chart or metric as versioned parts of the formulation." (`1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/foundations/phase/README.md` line 3)
- "No forced absolute metric or preferred lift." (`obl-settlement-20261220/Settlement.md` line 236)
- "Repeating a probe yields zero." (same file, line 53). Signed counts do not do this.
- "No signed exchange phase follows from the field predicates alone." (quoted in `framework-20261223/FRAMEWORK.md` line 176)
- `CHAIN.md` line 166 lists "the premise that turns labels into signed words" as supplied.
- F12: "the execution law and selection are _components of a formulation_" (`sources/spec/F12/text.md` line 14).

So the lift lives in a formulation, not in the bare frame where P1 and P2 are stated.

**The form has a preferred axis.** x² + z² − y² treats `both` differently. `CHAIN.md` line 143 says that with no preferred axis the quaternion case is forced, where all three squares are −1. The result survives there, but the form in the claim is not the neutral one.

### C8. Not contradicted by my search
I found no earlier use of a total or right-angle condition on the law of performing. The ingredients are there: the product of traceless matrices, the size form x² + z² − t², and the trace form (`Traceless.lean` lines 80 to 114; `THEORY.md` line 253). I searched by keyword in the register, framework, core and the two branches' main folders, and in `.md` and `.lean` files under 3 MB in `3-studies`, `5-conversations` and `6-older`. Archives in pieces, zips and the Drive were not searched. That the mathematics is standard (the commutator is at right angles to both factors under the trace form) is background knowledge.

## The strongest version that holds

Proved in `Audit.lean`, theorem `main`, by definitions of my own:

> On one other pair, with signed items that each mean something, take a law that gives every ordered pair of items a fixed count of traces over the whole run. It may read the items' signs and histories, but not what else is present. Suppose traces are items. Then these are equivalent:
> - the lift holds and the signed total never changes, for all finite collections;
> - there is one number n such that every positive comparison leaves n traces and every silent one leaves none.

With at most one trace per comparison and one step performed, n = 1. That is a clean characterization. It is not a derivation of P1 and P2 from something weaker.

## Not checked, or only judged

- The stand-in for the missing `.obl` core library.
- The other branch's Lean files (`no_last_step` and others); not rerun.
- Whether some further natural condition would tie the 20 weights together.
- Judged, not proved: that the lift is not more natural than "no priority". The equivalence is proved; naturalness is opinion.

## Files here

- `attack1.py`: C4 with matrices; 64 sign and size-form choices.
- `attack2.py`: C2, C3, C5.
- `attack3.py`: C6, the literal "other" lift, F4 wholes, unsigned counts.
- `attack4.py`: the process round by round, the stop laws, the counting law, which wholes are needed.
- `attack5.py`: two and three pairs, histories, the project's start.
- `Audit.lean`: equivalence, corrected main statement, counterexamples. `run.log`: all output.
- `rerun/`: copies of the files under test, rerun.
