# The symmetry premise, followed through (Dec 24)

Agent-written, 2026-12-24. Check: `../tools/symmetry_premise_check.py` (log beside it), exhaustive at N = 4 over all 362,880 relabelings of the nine items left by the stopped world under reading I. Quotes Q316 to Q322, all exact. Where a sentence is my reading, it says so.

## The rule in the register

"A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation." (Q316). And when that leaves several acts: "If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict." (Q317). The other session's correction (`beal-pickup-20261223/NEW-RESULTS.md`, 11b, branch `claude/charming-lamport-jwhw0a`) notes that continuation is forced only on the first option.

Followed through, the premise splits into three parts. One is derived. One is a choice that the register places in a formulation. One fails without the first.

## Part 1, derived given P1 (see the corrected section below): a trace is treated exactly as the item with its profile

- D1: "Everything else must be built from queries." (Q318). So a law of what is performed is built from queries.
- F3: "`q_a(x) = D(a, x)`. `x` is the probe, `q_a(x)` the outcome" (Q319). A query reads its argument only through comparison.
- Reading I: a trace item is compared through its profile.
- So any such law treats each trace item exactly as the base item with the same profile. Checked (3).
- Seeing comparisons only, the stopped world is not fixed by the symmetries. There are 1,296 of them at N = 4, and the smallest set they fix that holds the stopped world is all 27 positive comparisons, trace items included. Checked (1).

## Part 2, a choice: no priority among items of different profile

The law may still single out particular profiles. Example: perform x against y only. That law reads only profiles, so it meets part 1, and F2 read as witnessed holds. Run under reading I, it makes one comparison and one trace (profile x + y), and then nothing more is selected. Checked (4). This is the register's second option, an authorized priority.

Without a priority, the law is fixed by every symmetry of the comparisons, and the run never stops: 6, 48, 2,112, 3,134,208 comparisons in the first four rounds at N = 4. Checked (5).

**Where a priority could come from.** F12 puts selection in a formulation: 𝒜 is the "**home of A1 (execution law) and A2 (selection)**" (Q320), and "Assumptions are no longer global: constant availability, R1, finiteness, the execution law and selection are _components of a formulation_." (Q321).

My reading: in the bare frame, with no formulation, nothing authorizes a priority and there is no obligation to record a conflict against. So only the first option is open there, and every step forces a later one. Within a formulation, 𝒜 can supply a priority, and then nothing here forces a next step. A stop is then a fact about a formulation, not about otherness.

## Part 3: if the law could see derivation, stopping is consistent

Let the law also see which trace came from which items. Then only 6 symmetries remain at N = 4, and the stopped world is fixed by all of them. Checked (2). So part 1 is doing real work: continuation needs a law that cannot see derivations. D1 and F3 give exactly that.

## How the pieces fit (my reading)

Items are many: under reading I, derivations exist as distinct items (F13: no silent rewriting). The law is blind to how an item was made: it is built from queries, and queries see only comparisons. Existence counts derivations, and action counts meanings. That is F13's own split: "a query's _profile_ is its meaning; its _derivation_ is its trace." (Q276).

## Limits

- The Dec 23 synthesis warns that algebraic presence is not participation: "A derived profile is not self-admitting" (Q322), and "A roster supplied by the compiler is not a derivation of enlistment." So a trace item taking part is Billy's reading-I decision, not something derived.
- "Bare frame means no priority" is my reading of F12, not a register statement.
- Exhaustive at N = 4 only. The other session's swap result covers N = 16.

## What the grammar gives, and what it does not (Dec 24; corrected Dec 25 after audit)

Billy's condition for adopting "no priority in the bare frame": "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". Version 42 said the condition was met and called the premise "a theorem of the grammar". An independent audit (`../audit-20261225/E.jsonl`, E-01 to E-04, E-22) showed that this overstated it. I checked the main points again. What holds:

**The classification holds** (`../tools/bare_law_check.py`, exhaustive at N = 4 and 16):
- A law about whether the pair (u, v) is performed, whose leaves are anchored only at u and v, has four leaves. Self-silence and symmetry reduce them to 0 and the comparison itself, and `other` and `change` give back only those two. So the only such laws are "nothing" and "every positive comparison". With the constant 1, add "every silent pair" and "everything".
- Every one of these that performs some positive comparison performs all of them.
- The audit also checked that adding leaves anchored at the pair's produced item u + v, at turned items, or the zero query [p,p] (F6) leaves the list unchanged.

**But the restriction is the premise itself, not a consequence of the grammar.**
- F3 names a leaf by its anchor, and an anchor can be any item: "Resolves O3.4: a leaf `input` is named by its anchor `a`." (Q324). F12 puts which anchors are available, S, in the formulation (Q320, Q321). D3's "no names" (Q323) stands beside F3's anchors; it does not exclude them.
- A third anchor allows 64 laws at N = 4 and 128 at N = 16, most of them singling the anchor out (checked). Limiting a law to anchors at u and v is exactly "single out nothing". That is the no-priority premise restated.
- Part 1 above ("derived") rests on a premise too. It assumes the law of what is performed reads items only through their profiles. The register leaves room for the opposite. F13: "The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)." (Q288). F20: the law is "presumably `𝒜` as a function of h" (Q302), and the trace h records derivations.
- The "bare frame" still uses parts that F12 assigns to a formulation (Q321): an execution law, R1 (which `change` needs), and finiteness. A law over all pairs (u, v) is also a two-place schema, close to the binders D3 excludes (Q323).
- The register rule used throughout, "A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation." (Q316), is from the Blueprint, not Billy's register (D1 to D7, F1 to F22). In context it follows an accepted obligation.
- In .obl, `bit` is a built-in word (Q328), so the constant 1 is not only "supplied" there. Linking .obl `case` and `model` to F12's formulation is my reading.

**So the symmetry premise is two choices, not a theorem.**
- P1: the law of what is performed reads meanings (profiles) only, not derivations.
- P2: the law uses no anchor beyond the pair it decides, so no priority.

Given P1 and P2, decision 1 (F2 read as witnessed) and decision 2 (reading I), the only law performs every positive comparison, and every step forces a later one.

## Decision (Billy, Dec 24, in chat), and its condition

Billy adopted "no priority in the bare frame" on the condition that it be grounded in the framework and .obl. I told him the grounding was shown. After audit, that is not right: the grammar classifies the laws that use no third anchor, but it does not exclude a third anchor. The register places anchors and the execution law in a formulation. So the condition is not met by the argument given. The decision stands only as the two premises P1 and P2 above, until Billy decides. The register files in the collection are not changed.

## What the existing theorems say about P1 and P2 (Dec 25)

Billy, asked whether to accept P1 and P2: "Idk, just follow the math and logic and all the theorems and proofs that have existed before you". So this section sets out what the earlier proofs in the collection settle and what they assume. Check: `../tools/rigidity_check.py`. Quotes Q332 to Q338.

**1. Inside one action no premise is needed: it is a theorem.** The A1 study proves, in Lean (`obl-a1-a2-derivation/Boundary.lean`, `rigidity`, axioms: propext only):
- The condition: "Require the same transformation on the whole target carrier to preserve pairwise B." (Q332).
- The result: the selector is zero or B(a, −). "This derives the F18 turn as the unique nonidentity map within these constraints, even allowing arbitrary nonlinear selectors." (Q333).
- Checked independently here: of all 65,536 selectors at N = 16, anchored and nonlinear ones included, exactly two preserve every comparison: "none" and "every positive partner".

So which targets an acting item changes cannot carry a priority, as long as the action is one comparison-preserving map on all targets. That part of P2 is proved.

**2. Which item acts: every existing theorem adds anonymity as a premise.**
- "Uniformity under relabeling adds the further requirement that a selected named action be fixed by every symmetry of the visible situation." (Q334).
- The Echo theorem (Lean): "Every ordered send selectable by a deterministic anonymous policy has two fixed endpoints." (Q336).
- The Seventh Participant theorem: "**Seven is the minimum size of a connected fixed graph supporting an endless fresh handoff under any deterministic anonymous present-graph policy**" (Q337).

None of them derives anonymity.

**3. What the policy reads: the policy theorems take the present state (corrected below: other earlier results read history).**
- "The only state available to a policy is the current graph." (Q335). Q337 says "present-graph policy". The 29-class study asks the "current record" to enact (Q247, Q249).
- None derives this. The register leaves room for the opposite: derivations differ in "cost and trace" (Q303), and the execution law is "presumably `𝒜` as a function of h" (Q302).

**4. The logic (my reading).** A law built only from what is given is fixed by every symmetry of what is given. Anything definable without extra information is invariant. So anonymity is not a free extra: it is what "nothing supplied" means. But which structure counts as given matters:
- Under reading I, the derivation links of traces are given (F20).
- The symmetries that keep those links leave the stopped world fixed (`../tools/symmetry_premise_check.py`, check 2).
- So anonymity alone does not force continuation. Anonymity on the present state does, and that is P1 together with P2.

**5. Following the existing theorems, as Billy asked.**
- They work with selection that is anonymous and reads the present state.
- With that, decisions 1 and 2 give no last step.
- A selection that reads the whole trace is outside every existing theorem; under it, stopping is consistent.
- The existing endless result is in a different setting: single sends on a contact graph, from seven participants (Q337). It still states: "A comparison must be supplied, and an enabled interaction must occur for the graph to advance." (Q338).

**Status of decision 3 (as written first; corrected in the next section).** It is taken as the working premise of the existing policy theorems, per Billy's instruction: selection is anonymous and reads the present state. Its part inside one action is a theorem (point 1). Its part about which item acts, and what the policy reads, are the premises that every earlier theorem also uses.

## Earlier results that read history, and what they change (Dec 25)

Billy repeated: "Idk, just follow the math and logic and all the theorems and proofs that have existed before you". Following that further corrects the last section. Not every earlier theorem takes the present state. Quotes Q339 to Q344.

**Earlier results that read history.**
- The eight-participant fork study: "The second uses history that the current graph has forgotten." (Q339). At a fork where a symmetry swaps two candidates, "An equivariant deterministic selector supplied only swap-invariant inputs must give them the same answer." (Q340). The snapshot three sends back breaks the swap: "One distinguishing bit per candidate at the fork suffices and zero cannot work." (Q341). And "Neither an external name nor an arbitrary tie-break appears in the local rule." (Q342). So a selection that reads history can stay anonymous and still separate what the present state cannot.
- The refinements study, in Lean (`memorylessReturn`): "**A finite tree need not be executable on the current state alone.**" (Q343). A rule that sees only the current shape and last bit can realize one stopping cut only.

**What this means for the stopped world.** Under reading I, a trace item and the base item with its profile have the same comparison row but different histories: one was derived, the other was not. That is the fork study's situation exactly. A selection that reads history can tell them apart without any name, and then performing the base item's comparisons and not the trace item's is consistent: the stopped world stands. The newest synthesis says the same about derived items: "A derived profile is not self-admitting" (Q322), and "The crossing law itself produces a future distinction, but does not select a new act" (Q344).

**So, following the earlier math, the result is:**
- **A first step:** forced, by decision 1 (F2 read as witnessed).
- **Inside an action:** which targets change is a theorem (A1 rigidity: none or every positive partner).
- **A next step after every step:** forced only for selection that is anonymous and reads the present state, the class of the Echo and Seventh Participant theorems. Earlier results also use anonymous selection that reads history (Q339 to Q343), and under that a stop is consistent.
- **Nothing in the earlier work picks between the two.** The newest synthesis leans against automatic participation of derived items (Q322, Q344).

**My position.** "No last step" is not established by the framework; it is a consequence of one modelling class. The earlier answer for the bare primitives (`q6-001` to `q6-005`) stands for continuation as it did for the first step. A next step is forced by an added duty, such as enacting one continuing interaction (`q6-008`), or by restricting selection to the present state. Decision 3 is recorded with that scope.
