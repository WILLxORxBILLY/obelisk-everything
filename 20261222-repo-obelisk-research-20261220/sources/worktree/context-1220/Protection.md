# When survival requires exchanging the two replies

[Agency question](/Users/will/.codex/sessions/2026/12/12/rollout-2026-12-12T21-14-58-01a26d65-8136-7410-ad7c-189ec6e04926.jsonl#L13823) · [Earlier intervention table](../consciousness/interior/anticipation/Result.md) · [New calculation](protection.py) · [Output](protection.log) · [531 windows](windows.json)

## What was already in the table

The centre’s ability to distinguish two probes is the bit p₁. At step 9 it reads 1 in all four encounters. The two local gates at sites −2 and 4 are about to output the pair LR. The rows below are the four packet preparations named by that natural output. Columns override LR for one update and let the old law continue. Each cell is the first step with p₁ zero. The infinite entries use the [existing separation proof](../consciousness/interior/anticipation/Result.md#L50). The new calculation checks the finite entries and continuity through 30 for the other two.

| LR | 00 | 01 | 10 | 11 |
|---|---|---|---|---|
| 00 | ∞ | 12 | 12 | 11 |
| 01 | 12 | 12 | 15 | 12 |
| 10 | 12 | 15 | 12 | 12 |
| 11 | 11 | 12 | 12 | ∞ |

To **choose one response** valid for a whole group of states, intersect their sets of safe actions. To **name every safe response**, those sets must be equal. This distinction matters even at one instant. A shared acceptable action can exist across different answer sets. For a choice, pairwise overlap in general is insufficient. The three sets {a,b}, {b,c}, {c,a} illustrate why.

Through step 11 the intersection contains 01 and 10. Choosing either fixed response costs zero added readings. From 12 through 14, each row has a unique safe column. Read down the table.

    00 → 00     01 → 10     10 → 01     11 → 11
    response = S(L,R) = (R,L)

Both current outputs are needed in the [two-probe menu](receipts/protect14.json). At 15 even perfect knowledge cannot save the two single-packet rows with a single intervention at 9. In the matched cases the original law already gives the durable response. The intervention table existed. Recognizing its unique intermediate policy as the [reply exchange](../axiom-return-1220/Probe.lean#L7) and implementing the policy below are steps of this investigation. The survival requirement and the four preparations were supplied. The source law did not adopt that requirement.

## Can the sites do it themselves?

Swapping the two bits changes both precisely when they differ. Each site needs to know whether to flip. Use the [original line](../consciousness/interior/uniform/Probe.lean#L21). Its first half G changes activity using the bonds and leaves bonds fixed. J then changes bonds using activity. Add to G an XOR at every site whose surrounding bond word passes the same test. This is still an involution because the test reads only unchanged bonds. J is unchanged. The inverse applies J then the modified G. The law has no arrival labels, addresses, external messages or time index.

For radius r, read the 2r bonds from i−r through i+r−1 as a binary integer with the first bit least significant. Use the smaller of the forward and reversed integers. At radius five the word 441 requires a flip in a one-packet encounter and no flip in the paired encounter. At six the two readings separate. [Gate receipt](receipts/swap-gates.json).

A new difficulty appears when the permission to act must be computed at **every** site, **every** step. The required correction must be silent outside the two intended flips if it is to implement precisely the one intervention. The exact lower bound for this problem can be read from one pair of histories.

    Left packet, step 9, site 4       flip
    Right packet, step 11, site −2    leave unchanged

The histories include the required correction at step 9. Both read 5357 at radius twelve, hence agree at every smaller radius after reflection. At thirteen the readings separate. Checking all sites on all four prescribed paths through the update into step 14 gives 531 distinct radius-thirteen words including the empty background. When projected to radius twelve, only **10714 and 10715** collide with unequal decisions. Omitting the already decided fibres preserves every minimal repair. The full table exceeds the frozen binary's input limit. [Core on the complete unresolved part](receipts/uniform-conflicts.json).

The exact rule flips on 10715 or 685808 at radius thirteen. Every other window is left alone. The finite check covers the infinite line because a window disjoint from finite bond support has value zero. By induction on steps, the rule reproduces the prescribed histories. Thus thirteen is necessary and sufficient among uniform reflection-invariant corrections depending only on this bond window for **exact reproduction through 14**.

## What the extra constraint costs

If the only demand is that p₁ stay on, later responses are allowed to change. At radius six, flipping on 83 or 1261 makes the desired exchange, then intervenes again. At seven use 167 or 10715. The single-packet first loss moves from 12 under the original law to 15 for the single exchange, 17 for the radius-six rule, and 26 for the radius-seven rule. The reflected preparation follows by symmetry. Both matched cases stay on through 14 for these two smaller rules, checked on the whole supports. No global optimality is claimed. These rules were constructed using the preparations they are evaluated on.

The exact radius-thirteen rule also fails to generalize across phase. In phase 3 the single packets lose at 11 and the paired arrival loses at 25. A capacity to keep a distinction alive on a specified family, a calculation of what would happen otherwise, and a reason to prefer its survival remain separate questions.
