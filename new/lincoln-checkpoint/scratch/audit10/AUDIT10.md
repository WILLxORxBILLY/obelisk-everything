# Audit 10 of "The law forgets its start: a proof"

Agent-written, Dec 27, 2026. Files under test: `../settle/` (unchanged; I worked on copies). "Verified" means I ran it or proved it below. "Judged" means a reading.

## Short answer
- **The mathematics holds.** S1 to S4 hold, for real amounts too. The rounds theorem (R) holds after small repairs, and it answers the question at the end of `MEASURE-FROM-THE-PROCESS.md` (line 355). I found no start where it fails.
- **The most serious problem is what is said about the law and one pair.** "One pair is an exception only in rounds" and "'one pair never forgets' belongs to the rounds, not to the law" are false as written.
  - Single acts, oldest first, with each pair performed once, obey the law. They pass through exactly the round counts (1,1,0), (1,1,2), (5,5,2), (21,21,50), (2101,2101,882) and never settle.
  - The process used in O (each pair equally likely next) does **not** obey the law "every positive pair performs". At 3,000 items about 0.1% of the positive pairs had ever performed, and that share goes to 0.
  - So what decides one pair is the order of acts. It is not "rounds against single acts".
- **More can be proved than the note claims.** (T1) Oldest-first single acts settle when there are more than three meanings. (T2) The random process itself settles, with probability one, for three meanings or more. The note says T2 is not proved. Proofs below.

## Verdicts

| Claim | Verdict | In short |
|---|---|---|
| S1, the round alone | holds | any amounts |
| S1, "with the start kept" | **fails as read** | hidden premise; one pair goes from 2 to 5/2 |
| S2 | holds | needs: w other to s, S hangs together, told apart |
| S3 | holds | needs: every member has an item; true for real amounts (now in Lean) |
| S4 | holds | needs: every member has an item; true for real amounts (now in Lean) |
| R | holds with a change | three small repairs |
| O, average motion | holds with a change | two steps to add; it is not a run of the law |
| So 1, every reading settles | holds | for rounds, S hanging together, more than three |
| So 2, only the reached meanings last | holds with a change | not for reaches that fall apart |
| So 3, one pair is an exception only in rounds | **fails** | see above |
| Limits: silent parts, "the leading part takes all" | **fails as written** | exact ties; the source has the exception |
| Limits: the rest | holds with additions | finite start, weights as counts, repeats |
| Checks | reproduced | "3 to 100 times" depends on the seed; I also got 251 and 1,496 |

## 1. Lean
- `Settle.lean` compiles. No `sorry`, no own axioms. Axioms used: propext, Quot.sound, and Classical.choice in some.
- `Together` is what the note calls it: a property that passes along otherness holds for all or none. `Apart` too.
- `Reach.turns` looks like an extra premise. It is not: it follows from closure for a list without repeats. [`lean/Gen.lean`, `turns`]
- **Does every reach meet the premises?**
  - Told apart: yes. By F7 a meaning is a row of comparisons, so two meanings differ at some start item, and that item is in S. Items with equal readings are one meaning with a higher count. Dependent items make no difference. (By hand; also 0 failures in the 144 starts where I tested it.)
  - An item silent to everything has the zero meaning. Then S as defined does not hang together, so read strictly the theorem does not apply. Leave that meaning out: it never takes part, and its share goes to 0. The note should say so.
- **The told-apart premise is really needed.** Keep equal readings as different meanings: the three meanings of one pair, each with a silent label 0 or 1. That is six members, it hangs together, and it flips for ever (class share 0.2, 0.5, 0.2, 0.5, ...). F7 is what rules this out.
- **Whole numbers to real numbers.** R and O need S3 and S4 for real shares. The note only says "the same steps hold". I checked it: `Gen.lean` proves S1, S3 and S4 for any amounts that obey the usual rules of numbers at least 0 (S2 does not mention amounts). That the reals at least 0 obey those rules is textbook.

**S1 with the start kept.** `never_grows_with_start` also assumes that the start x_0 is within the bound. A start that lacks a reached meaning meets no finite bound, so for such starts the theorem says nothing.
- One pair, start x, y: across x the ratio goes 2, then 5/2, then 50/21.
- Family of 10 (chain a-b-c-d), start a, d, c, bcd once each and ab twice: across a it goes 2, then 13/6, then falls. (`start_kept_exact.py`)
- True version: worst(s) after a round is at most the larger of worst(s) before it and worst(s) of x_0. R survives, because it uses the factors 1 + e_t.

## 2. R (rounds), line by line
1. m' ≥ 2m² is right for the note's count, one item per *ordered* pair. The runs in `MEASURE` leave **one trace per unordered pair** (line 194). Then "at least two ordered pairs" gives only m' ≥ m², which does not grow from 1. **Repair:** by S2 each w has at least two unordered pairs, {s, w+s} and {v, w+v}, so m' ≥ 2m² again. The two counts are the same process after halving (x0 + M(x)/2 becomes x0/2 + M(y) with y = x/2), and S1 to S4 do not change under scaling.
   - The factors: x_(t+1)/M(x_t) lies between 1 and 1 + max x_0/(2m_t²), and m_t grows faster than doubling, so the sum is finite. Then ln worst(s) can rise only by a finite total, so it has a limit. Holds.
2. Boundedness: holds. If a and b are other, a + b swaps them.
3. Limit points: holds. The map is continuous at positive shares, x_0 vanishes, and the image is the limit of the same subsequence three rounds later.
4. Holds.
- **Premises to list:** finite start; more than three members; hangs together; told apart (F7); weights are item counts; rounds; each pair once, one or both orders.
- **No common speed.** From very lopsided shares the settling can take over 100,000 rounds. Every start settles, but there is no bound that serves all starts.
- **Is it the same process as in `MEASURE`?** Yes, up to the halving. The share map from any positive shares is covered too (take x_0 = 0). If some shares are zero, that map can lose meanings (one pair, shares 1/2, 1/2, 0), and nothing is claimed.
- **Side result.** R also proves the "newest items" shortcut of that note, whose support was called heuristic in its own audit (ADH-22).

## 3. O (average motion), line by line
- d/dt ln worst(s) ≤ -2 x(s)(r - 1/r): **right**. The algebra behind it is in Lean (`O_ineq`), and it held exactly on 800 ratios in 11 larger families.
- Maximum reached at several w: right. The rate of a largest value is at most the largest rate among those that attain it, and the bound holds at each.
- The integral of |x| is infinite: right. d|x|/dt ≤ |x|², and |x| goes to infinity because ratios are bounded.
- **To add:** after any time t > 0 every reached meaning has a positive amount, so start the argument there. Without this, worst(s) can be infinite at the start.
- **Reading of F20 (judged).** F20 speaks of "an ordered collection of enacted interactions" and leaves open "which one is enacted (selection A2)". The average motion has fractional amounts and no acts, so it is not a trace. "Equally likely" is a supplied selection. T2 below removes the average, but not the supplied selection.
- **It does not obey the law.** A given pair is drawn with chance about 1/N² at N items. The sum of these is finite, so it may never perform. By N items at most N of about N² pairs have performed. It also lets a pair perform twice, while the rounds perform each pair once. The note states neither.

## 4. What the law alone gives
"Every positive pair performs" plus "one act at a time" does not fix the shares, for any size:
- **One pair, oldest first:** never settles. After the first |x_t| items are done, the counts are exactly x_(t+1) of the rounds. That these never settle is `two_beat` (`checks/WhatFiringMakes.lean:110`). (`law_or_order.py`)
- **One pair, mostly random:** at act number k² perform the oldest waiting pair, otherwise pick at random. Every pair performs in the end, and the shares settle (1.005 after 250,000 acts; the proof of T2 allows these extra acts).
- **Family of 10, stretched:** the same obligatory acts, and between them long stretches that favour one meaning after another. Every pair performs in the end, and the shares never settle (the favoured share returns to 0.75 each time). (`lemma_checks.py`)

So the title "The law forgets its start" is too strong. Rounds forget. Oldest-first forgets. Random choice forgets. The law without an order does not say.

## 5. Two stronger results

**T1. Single acts, oldest first.** Item k+1 is performed with each of the k earlier items, one act at a time. S hangs together and has more than three members. Then all shares tend to 1/|S|.
*Proof.* Y(m) is the count by meaning among the first m items. While item k+1 is being done, the present items are x_0 + M(Y(k)) (half of M for one trace) plus the part already made by item k+1. That part is at most 1/min Y(k) of what M gives, because v = the meaning of item k+1 has y(v) ≥ min Y(k). The x_0 term is just as small. So each worst(s) changes by at most a factor 1 + e_k. Also min Y(m) ≥ 2 (min Y(k))², so along a chain of predecessors the e_k have a finite sum, and all ratios stay bounded. Let L be the lim sup of worst(s) over m. Take m_j reaching L, with shares tending to p. Pass to the third predecessors, with shares tending to q (a subsequence). Then p is q after three rounds, and worst(s) of q is at most L. If L > 1, S3 with the ratio L gives worst(s) of p < L, a contradiction. So L = 1 for each s.
This puts R inside F20's single acts, and it obeys the law. "Oldest first" is still a supplied order.

**T2. Random single acts.** Each ordered positive pair of present items is equally likely next. S hangs together and has three members or more. Then with probability one all shares tend to 1/|S|.
*Notation.* M(w) is as in the note, N is the number of items, T = sum of x(w)M(w), P(w) = M(w)/|M| is the chance that w is made.
1. *The shares approach finitely many points.*
   - Let F = ln T - (3/2) ln(sum of x(w)²). Making w adds exactly 3M(w) to T, and M(w)/T ≤ 1/x(w).
   - So the expected change of F is at least G - err. Here G = (3/|M|)(sum of M(w)² / T - T / sum of x(w)²), with the first sum over present w. G ≥ 0 by Cauchy-Schwarz, and G = 0 only if M(w) = λx(w) for all present w. And err ≤ 4.5 · sum of P(w)/x(w)² + 1.5/(sum of x(w)²).
   - The expected total of err is finite: each time w is made x(w) goes up by one, and the sum of 1/k² is finite. F is bounded above. So F converges, and the total of G is finite.
   - G is 1/N times a continuous function of the shares, and shares move by at most 2/N per act. So every limit point has M = λx with λ > 0. (An absent w with M(w) > 0 at a limit point would be made, with probability one.)
   - Such a point lives on a closed set S'. On each silent part of S', S4 forces equal weight. So there are finitely many such points, and the shares converge to one of them.
2. *It is not a smaller S'.*
   - Suppose S' is not all of S. Some start item outside S' is other to a member of S'; if not, S would fall apart. Let O be the members outside S' that are other to some member of S', and Y the number of items in O. If v is in O and u in S' is other to v, then v + u is in O.
   - **Lemma.** If P is a closed part where each member has D others, and v is other to some u in P, then v is other to at least D/2 + 1 members of P. (For t other to u, exactly one of t and t + u is other to v. That gives D/2 of them, plus u.)
   - So near this point Y goes up with chance at least about (1 + 2/D) Y/N per act. As in step 1, the noise in ln Y has a finite total. So Y grows like N to a power above 1, which is impossible since Y ≤ N.
3. So S' = S, and the point is equal weight.
- *Checks.* The bound in step 1 at 13,976 random states; the lemma on 11 families; runs of 21 to 120 meanings to 10^60 or 10^120 items (batches beyond 20,000 items).
- *It can be extremely slow.* From 1,000 : 1 on 21 meanings, five meanings had no item yet at 10^60 items.
- *Not covered:* random choice where no pair may repeat.

**Silent parts.** *Rounds:* let a_i be (pairs per member) times (items) / (members) for part i. Then ln a_i doubles each round up to a bounded error. So one part takes all, unless the parts tie, and then each tied part keeps a positive share. Smallest counterexample to the note's line: x other to y, x' other to y', the rest silent, one item each; each part keeps half for ever (`ties.py`). `MEASURE` line 230 has the exception, "unless the pieces are exactly tied". *Random acts:* run each part with its own clock. The parts run away at different random moments, with probability one, so one part gets all but finitely many items, even from a tie.

## 6. Attacks that found nothing
- S1, S3, S4 and the O bound, exact: edges on 7 to 11 marks, full rank 6 and 8 (63, 255), quadratic sets of 28, 36, 120, 136; counts up to 10^60; 800 ratios. (`attack.py`)
- Real starts with equal readings, dependent and silent items, uneven copies up to 10^6, one or two traces: 236 parts with more than three members, all settled. (`attack_starts.py`)
- Share map in log form, ratios up to e^200,000. Some of the most extreme starts had not finished when I stopped; in the ones I followed the largest ratio kept falling. (`attack_log.py`, `attack_log2.py`)

## 7. Already in the collection, or known
- **In the collection:** the claim, checked but not proved (`MEASURE`, lines 253, 281); the one-pair flip (`MEASURE` 46 on; `CHAIN.md` step 58; `two_beat`); ties between silent pieces (line 230). I found no earlier proof, no ratio across a turn, and nothing against S1 to S4 on the three branches or in `3-studies` (keyword search, not a full read).
- **A quote to fix.** The note says `PREMISE-LEDGER.md` calls the rounds "a session's choice". Those words are used there for S2, S3 and S4 (lines 69 to 71). For the rounds (S1, line 68) it says "Not register, and in tension with it". `MEASURE` line 13 says "a session's chosen schedule".
- **Outside, very close to T2:** the urn model of Diaconis. Draw two balls labelled by elements of a finite group, add a ball with their product; the shares tend to equal with probability one. Siegmund and Yakir, "An urn model of Diaconis" (arXiv math/0412333; read); Yang, Hu and Bai (arXiv 2211.15982; read in part), which also cites Abrams and others (2007; not read). Here a pair counts only if its two items are other, so those theorems do not apply directly. Step 2 of T2 follows the same plan as theirs.
- **Outside, the general setting:** quadratic stochastic operators, and the power method for symmetric three-index forms (Kolda and Mayo 2011; title and record only). General theorems there do not give one limit from every start, as far as I know. I did not find S1 there, but the search was short.

## 8. Not checked
- Whether S1's quantity is known under another name.
- T1 and T2 are written proofs by me. They are not in Lean, and nobody else has checked them.
- Whether decisions 1 to 4 give the law (`CHAIN.md` step 79 leaves it open), or which order Billy wants.

## Strongest corrected version
Finite start; meanings are rows (F7); weights are item counts; the reached nonzero meanings S hang together.
1. More than three meanings, every positive pair performed once, in rounds **or one act at a time oldest first**: every share tends to exactly 1/|S|.
2. Three meanings or more, one act at a time, each positive pair equally likely next: the same, with probability one. This order does not perform every pair.
3. One pair, every pair performed, in rounds or oldest first: from F2's start x, y the shares flip for ever (`two_beat`). A balanced start stays equal. Other starts: checked by the other session only (31 of 36 one-qubit starts never reach equal weight).
4. The law without an order fixes none of this.
