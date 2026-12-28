# The bare frame with .obl's own tie-break (Dec 28)

Agent-written, 2026-12-28 (UTC). Billy: "yeah go ahead and figure it out mathematically and forcibly using obelisk algorithm and grounded in .obl and primitives etc". Check: `../tools/obl_tiebreak_check.py` (log beside it).

## The record: what is fixed, and by whom

- **Register, D7 line 39:** "Selection must be a total function of the agent's record with a fixed, specified tie-break."
- **.obl, core invariant 5** ("Canonical First-Index Selection", `fundamental-9d56c052/DICTIONARY.md`): every finite domain `case([x_0..x_{N-1}])` "carries a fixed linear index order `0 .. N-1`". Selection takes the least index, and for pairs "the lexicographically least ... pair (i₀, j₀)". So .obl supplies the tie-break that D7 asks for: the case order, least first.
- **Register, F13 and F20:** a trace is an ordered sequence of acts, and a derivation's order is its textual order. So a new item takes the next index.
- **Billy, decision 1:** what is performed is a positive comparison. **Decision 2 (reading I):** each performance leaves a new item with the summed profile. **Decision 4:** selection reads the present state.
- **Not needed:** premise P2 ("no priority") and the rounds. The tie-break replaces both.

## The fibre: what is left open

- **The execution law A1** (register: open, F12, F18, F20). Two readings:
  - REPEAT: a performed pair may be performed again, as F20's free monoid permits.
  - ONCE: each pair is performed once.
- **The case order** of the starting items, a formulation's choice. All of them were run: every labelled starting table with an edge, 2 to 5 items, 1,094 cases.
- **The pair order.** .obl states the lexicographic one. The colexicographic one (pairs among older items first) is also a fixed, specified tie-break, so it was run as well.

## What `force` returns over the whole fibre (80 steps each)

| A1 | Pair order | A step happens | No last step | Reaches every meaning of the positive closure | More than one new meaning |
|---|---|---|---|---|---|
| REPEAT | either | ForcedTrue | ForcedTrue | Free | ForcedFalse |
| ONCE | lexicographic (.obl's) | ForcedTrue | ForcedTrue | Free | Free |
| ONCE | colexicographic | ForcedTrue | ForcedTrue | **ForcedTrue** | Free |

"More than one new meaning" is Free under ONCE only because some starts, such as F2's minimal pair, have only one new meaning to reach.

## Three results

**1. No last step, from the register, .obl and decisions 1 and 2, without P2.**
- Under ONCE, a performance of a pair (i, j) leaves t = i + j, and B(i, t) = B(i, i) + B(i, j) = 0 + 1 = 1. So the pair (i, t) is always new and viable.
- Under REPEAT, the act just performed stays viable.
- Either way a viable act always exists, and the fixed tie-break (D7, .obl invariant 5) always selects one.
- So the frame never stops. The earlier worry, that symmetry defeats choice without a priority, is answered by D7 itself: the tie-break is that priority, and .obl names it.

**2. The tie-break is a priority, and .obl's own one privileges one item.** Under ONCE with the lexicographic order, every step is led by the same item: the lowest-indexed item that has a positive partner (checked in all 1,094 starts). The reason: once that item a acts with some j, it is positive with the trace a + j (result 1). So a pair led by a is always available, and lexicographic order always takes it first. Pairs led by lower items never become positive, because a sum of items they were not positive with is not positive with them either. As a result, positive pairs present from the start are never performed: some are left in 1,052 of the 1,094 starts (80 steps). This is D7's "fixed, specified tie-break" made concrete. It decides who acts.

**3. The session's round process is one D7-compliant execution.** The round process (every positive pair among existing items performed, one trace per pair) is, item by item, the ONCE execution with the colexicographic order. Checked in all 728 cases tested (three rounds, up to 400 items). The earlier pass treated the rounds as outside the register. They are inside it: one fixed tie-break, "older pairs first", with ONCE. Under that order every meaning of the positive closure is reached (ForcedTrue above).

**Why any fair order reaches the same items (short proof).** Call an order fair if every pair that becomes available is performed eventually. Produce acts only add items, so they commute. In a fair ONCE execution every pair that is ever available is eventually performed, whatever the order. So every fair execution reaches the same meanings: the positive closure. The order changes only when each item appears. That changes the counts per meaning at any finite cut, and so the shares, but not which meanings are reached. The lexicographic order is not fair (result 2), which is why its reach is Free.

## What this file shows, and what it does not (corrected Dec 28)

Nothing here is to be adopted. Billy: "force everything with math and logic there are no adopted laws". The rows above describe single runs that a supplied selection would pick. Over the machine (every run, no selection), see `NO-ADOPTED-LAW.md`:
- "No last step" is forced for the machine itself: there is always an admitted act (the proof in result 1 needs no tie-break).
- Repeat or once, which order, and whether a run is fair are Free. They are facts about particular runs, not laws. A repeat makes no new meaning and changes no comparison outcome.
- Decisions 1, 2 and 4, named above, are now forced by the register and .obl (`NO-ADOPTED-LAW.md`, section 1).

(The earlier text of this section, withdrawn: it called repeat-or-once and fairness "a choice the register leaves to a formulation" and "Billy's to make". With nothing adopted, they are Free verdicts.)

## Limits

Starting tables up to 5 items, 80 steps each (the join: three rounds, up to 400 items). Result 1 and the fair-order argument are proofs; the rest is checked. The act is taken to be a performed positive comparison leaving its sum (decisions 1 and 2, with .obl's `produce`).
