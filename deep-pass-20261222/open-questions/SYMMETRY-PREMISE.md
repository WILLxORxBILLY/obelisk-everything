# The symmetry premise, followed through (Dec 24)

Agent-written, 2026-12-24. Check: `../tools/symmetry_premise_check.py` (log beside it), exhaustive at N = 4 over all 362,880 relabelings of the nine items left by the stopped world under reading I (3 base items and 6 traces: two traces per positive pair, one for each order, a session choice; the counts 1,296 and 27 below depend on it (corrected Dec 28, audit L1-42)). Quotes Q316 to Q322, all exact. Where a sentence is my reading, it says so.

## A rule in the Blueprint (collection guidance, not the register) (corrected Dec 28, audit L1-26)

"A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation." (Q316). And when that leaves several acts: "If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict." (Q317). The other session's correction (`beal-pickup-20261223/NEW-RESULTS.md`, 11b, branch `claude/charming-lamport-jwhw0a`) notes that continuation is forced only on the first option. That holds only if "retain the invariant set" is read as performing every act in it, a session stretch; read as keeping the set unresolved, nothing is forced. (corrected Dec 28, audit L1-28) The same note goes on: "With an authorized priority, or a recorded conflict, nothing here forces a next step." That holds without a progress obligation: a priority picks which act, not that one happens. Given a supplied tie-break (a priority), an obligation to act and enlistment (reading I), the second option has no last step either, in the sense "never stops" (`OBL-TIEBREAK.md`, result 1). (corrected Dec 28, audit M4a-16)

Followed through, the premise splits into three parts. One rests on P1, a premise: the law reads only the profiles of the present state. (corrected Dec 28, audit L1-29, M4a-08) One is premise P2, which the register places in a formulation. (corrected Dec 28, audit M4a-08) One fails without the first.

## Part 1, derived given P1 (see the corrected section below): a trace is treated exactly as the item with its profile

- D1: "Everything else must be built from queries." (Q318). If the law of what is performed is built from queries (a premise; D7 lists A1 as a model assumption), then the steps below follow. (corrected Dec 28, audit L1-30)
- F3: "`q_a(x) = D(a, x)`. `x` is the probe, `q_a(x)` the outcome" (Q319). A query reads its argument only through comparison.
- Reading I: a trace item is compared through its profile.
- So any such law treats each trace item exactly as the base item with the same profile. Checked (3).
- Seeing comparisons only, the stopped world is not fixed by the symmetries. There are 1,296 of them at N = 4, and the smallest set they fix that holds the stopped world is all 27 positive comparisons, trace items included. Checked (1).

## Part 2, premise P2: no priority among items of different profile

The law may still single out particular profiles. Example: perform x against y only. That law reads only profiles, so it meets part 1, and reading W (F2 read as witnessed) holds. Run under reading I, with each pair performed once (a session choice, S4 in `../PREMISE-LEDGER.md`), it makes one comparison and one trace (profile x + y), and then nothing more is selected. Checked (4). If a pair may be performed again (F20's free monoid permits it syntactically), the run need not stop. (corrected Dec 28, audit M4a-17) This is the Blueprint's second option, an authorized priority. (corrected Dec 28, audit L1-27)

In a session-built round process (every unperformed positive ordered pair performed together, each round), the rounds grow: 6, 48, 2,112, 3,134,208 comparisons in the first four rounds at N = 4. Checked (5). With ordered single acts and nothing adopted, execution is Free (D6). Under particular supplied rules endless runs occur: under the session rule of `SEQUENTIAL-TRACES.md`, 52 of 202 starts never stop, each repeating one act. (corrected Dec 28, audit L1-31, M4a-04)

**Where a priority could come from.** F12 puts selection in a formulation: 𝒜 is the "**home of A1 (execution law) and A2 (selection)**" (Q320), and "Assumptions are no longer global: constant availability, R1, finiteness, the execution law and selection are _components of a formulation_." (Q321).

Withdrawn (corrected Dec 28, audit L1-32). This paragraph claimed that in the bare frame only the first option is open, so every step forces a later one. In the bare frame there is no execution law (F12, F18, F20), so nothing about what happens is forced: with nothing adopted, execution is Free (D6). (corrected Dec 28, audit M4a-06) In the Blueprint the rule follows "An accepted obligation plus a unique viable first act forces that choice"; with no obligation, nothing is forced. When A2 is admitted, D7 requires "a fixed, specified tie-break", which is a priority.

## Part 3: if the law could see derivation, stopping is consistent

Let the law also see which trace came from which items. Then only 6 symmetries remain at N = 4, and the stopped world is fixed by all of them. Checked (2). So part 1 is doing real work: on this symmetry route, continuation needs a law that cannot see derivations. (corrected Dec 28, audit M4a-13) P1, a premise, gives that; D1 and F3 do not force it. Reading selection as a function of the present state does not give it either, since F22 defines the state as the class of traces with identical futures. (corrected Dec 28, audit L1-33, M4a-08)

## How the pieces fit (my reading)

Items are many: under reading I, derivations exist as distinct items (F13: no silent rewriting). Under P1, the law is blind to how an item was made. (corrected Dec 28, audit L1-34, M4a-08) Existence counts derivations, and action counts meanings. That is F13's own split: "a query's _profile_ is its meaning; its _derivation_ is its trace." (Q276).

## Limits

- The Dec 23 synthesis warns that algebraic presence is not participation: "A derived profile is not self-admitting" (Q322), and "A roster supplied by the compiler is not a derivation of enlistment." So a trace item taking part (enlistment) is supplied with reading I, not derived. .obl's checker agrees: "generated profiles are not boundary ports" (`fundamental-9d56c052/rust/src/checker.rs`, l.558). So does the implementation edition: "A generated profile is a denotation. An admitted actor is an occurrence with permission." (`obl-implementation-edition/Implementation.md`, l.99). (corrected Dec 28, audit M4a-08)
- "Bare frame means no priority" is my reading of F12, not a register statement. D7 requires any admitted selection to be "a total function of the agent's record with a fixed, specified tie-break." A fixed tie-break is a priority, so this reading is in tension with D7 wherever selection exists. (corrected Dec 28, audit L1-32)
- Exhaustive at N = 4 only. The other session's swap result covers N = 16.

## What the grammar gives, and what it does not (Dec 24; corrected Dec 25 after audit)

Billy's condition for adopting "no priority in the bare frame": "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". Version 42 said the condition was met and called the premise "a theorem of the grammar". An independent audit (`../audit-20261225/E.jsonl`, E-01 to E-04, E-22) showed that this overstated it. I checked the main points again. What holds:

**The classification holds** (`../tools/bare_law_check.py`, exhaustive at N = 4 and 16):
- For laws of the session's form "perform (u, v) iff f(u, v)" (not the register's; F20 has ordered single acts) (corrected Dec 28, audit L1-35): a law about whether the pair (u, v) is performed, whose leaves are anchored only at u and v, has four leaves. Self-silence and symmetry reduce them to 0 and the comparison itself, and `other` and `change` give back only those two. So the only such laws are "nothing" and "every positive comparison". With the constant 1, add "every silent pair" and "everything".
- Every one of these that performs some positive comparison performs all of them.
- The audit also checked that adding leaves anchored at the pair's produced item u + v, at turned items, or the zero query [p,p] (F6) leaves the list unchanged.

**But the restriction is the premise itself, not a consequence of the grammar.**
- F3 names a leaf by its anchor, and an anchor can be any item: "Resolves O3.4: a leaf `input` is named by its anchor `a`." (Q324). F12 puts which anchors are available, S, in the formulation (Q320, Q321). D3's "no names" (Q323) stands beside F3's anchors; it does not exclude them.
- A third anchor allows 64 laws at N = 4 and 128 at N = 16, most of them singling the anchor out (checked). Limiting a law to anchors at u and v is exactly "single out nothing". That is the no-priority premise restated.
- Part 1 above ("derived") rests on a premise too. It assumes the law of what is performed reads items only through their profiles. The register leaves room for the opposite. F13: "The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)." (Q288). F20: the law is "presumably `𝒜` as a function of h" (Q302), and the trace h records derivations.
- The "bare frame" still uses parts that F12 assigns to a formulation (Q321): an execution law, R1 (which `change` needs), and finiteness. A law over all pairs (u, v) is also a two-place schema, close to the binders D3 excludes (Q323).
- The rule used throughout, "A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation." (Q316), is from the Blueprint, not the register (D1 to D7, F1 to F22). (corrected Dec 28, audit L1-38) In context it follows an accepted obligation.
- In .obl, `bit` is a built-in word (Q328), so the constant 1 is not only "supplied" there. Linking .obl `case` and `model` to F12's formulation is my reading.

**So the symmetry premise is two premises, not a theorem.** (corrected Dec 28, audit M4a-08)
- P1: the law of what is performed reads only the meanings (profiles) of the present state, not derivations. (corrected Dec 28, audit M4a-07)
- P2: the law uses no anchor beyond the pair it decides, so no priority.

Given P1, P2, reading W (F2 read as witnessed) and reading I: without the constant 1, the only two-anchor law meeting reading W performs every positive comparison (with 1, "everything" also qualifies). (corrected Dec 28, audit M4a-08) Given that law, as an obligation, and reading I with enlistment, no order of single acts ever stops: each performance of (i, j) adds t = i + j, which compares positively with i. The round process is one way to meet that law. The register names no such law (A1), and with nothing adopted, execution is Free (D6). (corrected Dec 28, audit L1-36, M4a-03) D7 requires a fixed tie-break for any admitted selection, which is a priority; so P2 is in tension with D7 wherever selection exists.

## Billy's conditional answer (Dec 24, in chat); not a decision (corrected Dec 28, audit L1-37)

Billy answered conditionally: "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". (corrected Dec 28, audit L1-37) I told him the grounding was shown. After audit, that is not right: the grammar classifies the laws that use no third anchor, but it does not exclude a third anchor. The register places anchors and the execution law in a formulation. So the condition is not met by the argument given. So P2 is a premise, not adopted. P1 is a premise too (below). (corrected Dec 28, audit L1-37, M4a-08) The register files in the collection are not changed.

## What the earlier theorems say about P1 and P2, and Billy's Dec 26 answer, now history (Dec 25 to 26; corrected after the third audit; corrected Dec 28, audit M4a-08)

Billy, asked whether to accept P1 and P2: "Idk, just follow the math and logic and all the theorems and proofs that have existed before you". Then, on 2026-12-26 in the other session, asked whether selection reads only the present state: "Present state only" (`beal-pickup-20261223/NEW-RESULTS.md` 14o, branch `claude/charming-lamport-jwhw0a`). A third independent audit (`../audit-20261226/F.jsonl`) corrected the first version of this section. Quotes Q332 to Q344.

**1. Inside one action: a theorem, under its own premises.** The A1 study proves in Lean (`obl-a1-a2-derivation/Boundary.lean`, `rigidity`, axioms: propext only):
- **Premises:** the action leaves each target alone or adds the actor to it; it is one map applied to every target at once; the actor has a positive partner; and every comparison is kept. "Require the same transformation on the whole target carrier to preserve pairwise B." (Q332).
- **Result:** the selector is none or every positive partner. "This derives the F18 turn as the unique nonidentity map within these constraints, even allowing arbitrary nonlinear selectors." (Q333).
- **Checked independently:** at N = 16, for two actors, exactly 2 of all 65,536 selectors keep every comparison; at N = 4, the same for every actor.
- **The source itself warns:** "If only participating pairs are transformed, justify the extension to a carrier-wide map before invoking the result." (Q349)
- **Applying it to the bare process is my reading.** The process adds new trace items instead of rewriting targets. What fits the theorem's form is this: for each actor, the produced items are exactly its turned targets.

**2. Which item acts.** Every earlier policy theorem assumes anonymity: "Uniformity under relabeling adds the further requirement that a selected named action be fixed by every symmetry of the visible situation." (Q334). The Echo study's lemma: "Every ordered send selectable by a deterministic anonymous policy has two fixed endpoints." (Q336). Its theorem: a sole fixed opener under an anonymous present-graph policy stops or repeats the same send. The Seventh Participant theorem is "**Seven is the minimum size of a connected fixed graph supporting an endless fresh handoff under any deterministic anonymous present-graph policy**" (Q337). These policies pick at most one send and leave ties open, so they can stop. Forcing a next step after every step needs, on top of anonymity, the Blueprint's first option read as performing the whole invariant set (Q317), and a session-built round law (corrected Dec 28, audit L1-39). (Corrected Dec 26: the line is the Blueprint's, not the register's; it says "retain the invariant set", which keeps the set unresolved, and its neighbour allows merging orders only under a proved interchange law. Reading it as "perform the whole set" is a session's stretch, and no decision of Billy's picks it.)

**3. What the policy reads.** Both kinds occur in earlier work.
- **The present state:** the Echo and Seventh Participant policies, "The only state available to a policy is the current graph." (Q335).
- **History:** the eight-participant fork study, "The second uses history that the current graph has forgotten." (Q339). An anonymous selector on the present state "must give them the same answer" (Q340); one bit of history per candidate breaks the tie (Q341), with no name (Q342). There the history is kept by a supplied host, and it chooses which of two acts to take, with a supplied pulse.
- **A limit, not a history selector:** the refinements study (Lean `memorylessReturn`), "**A finite tree need not be executable on the current state alone.**" (Q343). Under a supplied stopping convention, a present-state rule can realize one stopping cut only.

Under reading I, a trace item and its same-profile base item differ in history only. This is like the fork study (my reading): a swap of the present state is broken by history, without a name. So, under history-reading selection, a stop is consistent. A Dec 23 synthesis is consistent with this: "A derived profile is not self-admitting" (Q322; enlistment of a derived participant is supplied there), and "The crossing law itself produces a future distinction, but does not select a new act" (Q344).

**4. The earlier work does not pick between them, and the sources do not either.** (corrected Dec 28, audit M4a-08) Billy's answer of 2026-12-26, "Present state only", is history. As a rule it restricts nothing: F22 defines the state as the class of traces with identical futures, so any part of the history that changes the future is part of the state. P1, that the law reads only the profiles of the present state, is a premise wherever it is used. Reading multiplicities as well is a wider reading (the session rule of `SEQUENTIAL-TRACES.md` uses it); the two-anchor classification above is proved only for laws that read the pair's profiles. (corrected Dec 28, audit L1-41, M4a-07) With P1, premise P2 and the Blueprint's first option read as performing the whole invariant set (a session's stretch of "retain the invariant set", corrected Dec 26), reading W and reading I give a next step after every step in the session-built round process. With ordered single acts and nothing adopted, execution is Free (D6); under the session rule of `SEQUENTIAL-TRACES.md`, 52 of 202 starts never stop, each repeating one act. (corrected Dec 28, audit M4a-04) D7's fixed tie-break, required for any admitted selection, is also left out of this chain. Given a supplied tie-break, an obligation to act and enlistment, there is no last step without P2, in the sense "never stops" (`OBL-TIEBREAK.md`, result 1). (corrected Dec 28, audit L1-39, M4a-04) The other session states the round result as Lean theorems (`no_last_step`, `endless_chain_of_new_steps`, 14o). Under P1, P2, reading W and reading I, they show that a two-anchor law always selects a further pair that uses the newest trace: "never stuck" for that law. I have not rerun those. Their "settled" status depends on two things: the other branch's "decision 3" (no priority, that is P2) as standing, which it is not, and applying rewriting theorems to an adding process (audit F-01). Neither holds as stated (`../PREMISE-LEDGER.md`). (corrected Dec 28, audit L1-40, M4a-08)

**5. The logic (my reading).** A law built only from what is given is fixed by every symmetry of what is given. Under reading I the trace's derivation links are given, and anonymity on them allows a stop. P1 is what makes the law read meanings only; it is a premise, not forced. (corrected Dec 28, audit L1-41, M4a-08)
