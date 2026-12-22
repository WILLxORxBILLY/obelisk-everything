# What reaches the persistent history?

[Intervention and complete recording](Participation.lean) · [Two routes](Matched.lean) · [Four-encounter criterion](LegalParity.lean) · [Replay](participation.sh) · [Receipt](participation.log)

A transfer can make a later distinction possible without writing directly into the persistent destination. Its effect can subsequently reach that destination. Even a write from every productive transfer leaves some questions about the route undecidable from the final registers.

## One omitted transfer

In the [overlapping circuit](Overlap.md), count one interaction per productive transfer, recording the mixed result of the two live participants before each handoff. The elementary writes used to activate and restore registers implement that handoff. The original device registers seven of eight results. In the last round, g hands to f and then f hands to e while a stays active. At the intermediate pair a,f the labels are A,C and their result is B.

Hold the start and all earlier gates fixed. In one trial skip just the final f to e transfer once, then resume the original rule. In both trials the history is p acted on by C immediately after that round. In the intact trial the newly active e makes the next registered result C. With the transfer withheld, a,f has no registered edge and the next round appends nothing. The visible histories now differ at every common preparation. Participation.delay uses Obelisk.recovery_iff_constant_on_fibres to prove the switch is unreadable from p immediately and readable one round later. The live registers differ immediately. The omission is an intervention, not an alternative spontaneous choice in the original deterministic circuit.

## Record all eight

Participation.full adds a mixed write from a,f at the actual intermediate stage, after the first seven transfer gates and before the eighth. The formula uses the intermediate bank from the unmodified relay, which is unaffected by writes into p. This extra gate is idle except at that handoff. The augmented fixed map remains reversible. Chronological active results over a lap are

    C A C A B A C B

The first seven act as identity, so the lap acts as B. For every initial p, after one round and after twenty rounds the history equals p acted on by C. The counts are 1 and 22 productive transfers respectively, because every seventh round has two. The banks differ and the next common round gives different histories. Thus registering all transfers leaves the history alone insufficient for parity or even for predicting its next value. Participation.still uses Obelisk.recovery_iff_constant_on_fibres directly. The live ordered pair still carries parity of transfers.

## Same duration, same full endpoint

Compare two permitted schedules using the same four slots, same initial A,B, same p and one write per handoff. L or R chooses which side hands to the other slot on that side. Every new slot activates before the outgoing slot clears, as in Overlap.send.

| Handoffs | Pairs before transfer | Mixed results | Final active pair |
|---|---|---|---|
| L R L L | AB, CB, CA, BA | C A B C | CA |
| R R L R | AB, AC, AB, CB | C B C A | CA |

The two CA endpoints occupy the same physical slots with identical hidden values. All vacated slots agree too. The history products agree on every initial p. Only the second route uses AC and its B result creates the next right participant. Matched.lostEvent applies Obelisk.recovery_iff_constant_on_fibres directly. Any sufficient tag must separate the two schedules and a binary tag suffices for that event. This compares two different reversible programs. If the choice of schedule remains as an additional record, it supplies precisely the missing information for this comparison. A single invertible map cannot merge two different full inputs.

## A sharp test restricted to overlaps

In the reusable four-slot v7 machine, fix any initial ordered pair of distinct active labels. Allow either side to hand off to the complementary label at every step. The possible next mixed results are exactly the other two letters. This permits any nonrepeating word starting with the fixed first result. The question is whether one decoder of the persistent endpoint alone gives parity across all these words through length four, without reading the live pair or the stopping time.

LegalParity.shortIff proves this is equivalent to marked regular quaternion history with its independent binary factor. It does not assume that all legal words can be produced by one fixed deterministic circuit. The theorem tests a family of allowed continuations. The asymmetric v7 control starting with B passes all tests through three, so four is a sharp uniform bound.

To see why, suppose a singleton i and the product jk of the other two agree. Products act rightmost first. By reuse, put the same physical prefix before both experiments. End that prefix at j, so the next event can be either i or k. The prefix takes one contact if the given start is j and two otherwise. The two continuations have opposite parities and equal endpoints, both within four contacts. The same argument handles the reverse order. Thus every singleton separates from both products. The v7 classification gives regularity. Conversely the regular history supplies parity on all words. The recovery steps use Obelisk.recovery_iff_constant_on_fibres directly.

The extra demand is that the history itself preserve parity across the available continuations. Simply requiring each transfer to write does not imply that demand.
