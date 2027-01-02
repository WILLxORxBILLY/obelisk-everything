# Audit of round 48 (claims A to G)

Agent-written by the auditor, Jan 1, 2027 (UTC). The theorems in `Own.lean` are all right: rebuilt, no `sorry`, standard axioms. Four of the sentences about them are not. New proofs are in `Audit48.lean` (20 results, no `sorry`).

> **Corrected the same day** (`AUDIT48-once.md`). In E, "it is the same fact again" and "a rule that can be tested forbids it" are true of the pair `one_way`, `other_way` only. With three other actors "each two once" still lets a minus in (`AuditOnce.once_lets_a_minus_in`). And "its rule names x before y" goes with x x = y y = 1, which I put in: with -1, the chain's bare pair, it is a round and names nobody (`AUDIT48-both.md`).

| Claim | Verdict |
|---|---|
| A | True by definition only, and "nothing that can be read of it tells" is too wide |
| B | Theorem right, sentence too wide; "has to be read" contradicts "the list is not complete" |
| C | **Broken.** "It has to be the right one" is false, and the rule as worded is not enough |
| D | Price right for one way of counting. **The round 47 sentence is false** |
| E | Theorems right. **Headline broken**, and the minus is the old one |
| F | Last sentence wrong, and against E |
| G | Every number right; it does not say what it is about |

## A. Empty, and a little too wide
- `not_in_the_thing`: f is given u and nothing else, and u is the same before and after. So any f is constant. The one fact in it is that the record is free (`before_and_after`). The "No" comes from choosing `Th`.
- The choice has a source: "an item is a derivation; a trace is a new item with an old meaning, compared through its profile" (CHAIN, under decision 2). It is a hypothesis. Where acts change things in place (F18) the answer is the other one.
- **If "read of it" may mean comparing it with what is there** (its row, F2 and F7), something does tell. In the bare frame x is other to more than one thing just when x and y have met (`its_row_tells`). Not in which order (`no_row_tells_the_order`).
- **If a thing is what it means,** "it goes on" alone gives all there is to mean, with no rule (`all_that_can_be_meant`). Then B falls too.

*Say:* "If a thing is how it was made, then by definition what it has done since is not in it, and no reading of how it was made tells. Comparing it with all that is there can tell that it has met, not in which order."

## B. Only rules that say yes or no to each act by itself
- `may : Act S → Prop` covers rules on meanings too. It does not cover chance, rules that compare acts, rules on what comes next, a beat, or a promise.
- "No rule that looks at the two as they were made can do its work" is false as it stands. The promise (`each_two_is_all`) and the beat (`with_a_beat`) look at the two only, and do it. The next sentence says so.
- It is `Two.only_those_two` of round 46 turned round. Not new.
- "Some *past* has to be read": where makers stay, `Less` reads only which things are there now (`it_reads_what_is_there`). "u has met w" is "[u, w] is there".

*Say:* "No rule that only says which acts may be done, each by itself, can do its work. The ways out we know: look at what else is there, a beat, or a promise for each two."

## C. Broken in two places
1. **It does not have to be the right one.** The two counterexamples are about one demand only: "has met all others less deep than the other". Ask something else. Before an act n deep, one of the two must have met, or be meeting, a thing that holds all makings less deep than g(n), where g is a slow count without end.
   - Asked of the **deeper** one alone, this is enough, testable and never stuck (`the_deeper_can_be_enough`).
   - Asked of the one **named first** alone, too (`the_first_can_be_enough`).
   - So it is the demand that counts, not whose past. This is the mistake of round 47 again: shown for one case, said of all.
2. **The sentence is not the rule.** "Before a thing meets one *deeper* than itself" asks nothing of two that are as deep. That rule is not enough: in the bare frame a world keeps it, goes on for ever, and never makes [[y, x], x] (`as_worded_is_not_enough`). `Less` has a clause for "as deep". The sentence, and point 3 in the header of `Own.lean`, leave it out.
3. **It is not only its own past.** "All others" means all that could ever be made, there or not. Asked only for what is there, even the past of both is not enough (`what_is_there_is_not_enough`): y goes on alone for ever. So the thing waits for what others have yet to make.
4. **Other nets.** It is enough wherever each making can be carried on into something other to any given thing (`enough_where_it_hangs_together`). By program that is so on all 1,036 nets of 2 to 5 items whose live items hang together. On two pairs silent to each other it fails, and so does own step (`not_enough_on_two_pairs`).

*Say:* "The past of one of the two can be enough. One such rule: before two meet, the less deep one (if both are as deep, the first) has met all others less deep than the other one, also those not made yet. The same demand on the deeper one, or on the first, is not enough. Another demand on either of them is."

## D. One false sentence, one that hangs on a choice
- **"This record passes the test of round 47: it is the same after both orders" is false.** In round 47 the orders are x a v and x v a. After the first, x has met a. After the second, x has met v (`who_tells_the_order`). `no_order_is_kept` only says: same acts, same record.
- "Each act changes one of its makers" holds because `who` counts only the first. Count meeting for both, and an act changes both makers, or none if they met before (`both_or_none`).
- "An act makes two things": in the program's own case 3 of 11 acts make two, and 8 make nothing new.
- The single case shows one stop, no more. On paper it holds in general: there are finitely many versions up to any depth.
- Third way: leave the past in what it made. Makers stay, one act makes one thing. The price is that the rule looks at more than the two.

*Say:* "Counted in, for the one named first: each act changes that one and nothing else. The record does not depend on the order of the same acts. But it does tell which of two came first to x, so it fails the test of round 47."

## E. Right theorems, wrong headline
- **It is the same fact again.** Let w = [u, v]. One way has the word of [[[w, u], u], v]. The other way is [[[u, w], u], v]. All that differs is [w, u] or [u, w] (`the_old_minus`). So it is the minus inside one making. That both of those come under "all of it" was known (`both_orders_is_all`).
- **Not "the same three acts in two orders".** The same three *actors*: v, u itself, and [u, v]. As acts they are 3 and 4, with one in common. That one, (u, v), comes first both times, since [u, v] must be there (`v_acts_first_both_times`).
- **"No rule forbids it" is false if each two have to meet only once.** Otherness is mutual (F2), so one meeting compares both. The rule: each two meet once, and nothing goes deeper while two that are there and less deep have not met. It can be tested and names nothing. With "it goes on" each two that are there meet, on any net with a finite start, and the two ways are never both there (`once_is_enough`; not empty: `once_world`). There is even a world where no two things that mean the same have opposite words (`each_two_meet_and_no_minus`); its rule names x before y.
- Too weak as said: `the_minus_comes` does not need "one way" (`no_need_of_one_way`), and one world has none of these for any u, v (`none_at_all`; `it_can_wait` takes another world for each).
- "Opposite" says something only for words whose minus is something.

*Say:* "If 'all of it' means each two in both orders, every rule brings this minus, since it is the minus between [w, u] and [u, w]. If each two have to meet only once, a rule that can be tested forbids it. Which is meant is not settled here."

## F
The ring is there after one act (`a_ring_after_one_act`), with or without "all of it". So "it stays right without 'all of it'" is wrong for the first half.

*Say:* "For made things: that nothing forces a ring is wrong as soon as one act is done. That nothing forces both orders is wrong under 'all of it' with each two in both orders."

## G
Own code (`numbers48.py`): 3, 49, 77; 3, 121, 77; 6, 16, 17, 91. All the same. Say which acts are left out ([y, x]; [x, [x, y]]; [[x, y], x]), and that the last four are for u = x, v = y. In step stops after 1, 9, 9. The old minus, [x, y] and [y, x], is there after 2 acts under each rule.

## Files
`Audit48.lean` (imports `Own`; compiled files in `lib/`), `axioms48.txt`, `numbers48.py`, `probes48.py`, `nets48.py`, `once48.py`, `numbers48.txt`.

Not checked: the claim on paper in D; that some list of ways out is complete; what Billy means by "all of it" here.
