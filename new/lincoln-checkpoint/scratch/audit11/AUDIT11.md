# Audit 11 of "What the law fixes with no order at all"

Agent-written, Dec 27, 2026. Files under test: `../depth/` (unchanged; I worked on copies in `copy/`). "Verified" means I ran it or proved it below. "Judged" means a reading.
MR = branch `claude/modest-ramanujan-xt1cwm`, folder `deep-pass-20261222`. WT = branch `claude/obelisk-framework-walkthrough`, folder `framework-20261223`. CL = branch `claude/charming-lamport-jwhw0a`.

## Short answer
- **The mathematics holds almost everywhere.** D1 and D2 are right in Lean, and complete runs exist. D4 is right after premises are added. D5 is right and can be made sharper.
- **The most serious problem is "the rounds are not a schedule" and "need no order".** A sort of this kind *is* a schedule. "All items of depth at most d" is exactly what is present at certain moments of one complete order of single acts (Lean: `sort_is_a_schedule`). "All items of size at most n" is exactly what is present at certain moments of another ("smallest first"). So the choice of order was not removed. It got a new name, "how to sort". The two rows of the table are two orders.
- **The line "By depth it forgets amounts. By size it does not." is wrong in scope, both ways.** One pair sorted by depth does not forget. Sorted by size, the start is partly lost when it falls into silent parts, and the shares never show the total amount.
- **K(v) can be singular.** I found a start on the 36-meaning family (three pairs) where it is. Two different starts there have the same shares of very large items. On the full families and the others I found none, but I have no proof.

## Verdicts

| Claim | Verdict | In short |
|---|---|---|
| D1 | holds | empty if the start has no positive pair |
| D2, depth and round rule | holds | "each made once" should be "each listed once" |
| D2, "the rounds are not a schedule" | **holds with a change** | the list is not a schedule; choosing to read shares along it is one |
| D2, "the interchange holds because an act adds an item and changes no other" | **holds with a change** | the reason given is not enough; already on record |
| D3 | holds with a change | true of the list; "need no order" is the point above |
| D4.1 | holds with a change | four missing premises; F2's own start alternates |
| D4.2 | holds as a conditional | the condition can fail (36-family) |
| D4.3 | holds, and more | true for every connected family checked, not only the full ones |
| D5 | holds, and more | the triangle is always acute, and not every acute triangle occurs |
| Table: depth, more than three | holds with a change | add "hanging together" |
| Table: depth, one pair | holds with a change | from x, y. An equal start stays equal |
| Table: size, more than three | **holds with a change** | shares, not amounts; hanging together; K(v) invertible |
| Table: size, one pair | holds with a change | shares, not amounts; from x, y the plain shares alternate for ever |
| So, sentence 1 ("needs no order to fix what there is") | holds | for the set of items |
| So, sentence 2 ("no answer until one says how it is sorted") | holds | this is audit 10's "the order decides", in other words |
| So, sentences 3 and 4 | **fails as written** | see section 5 |
| Limits 1, law and completeness | holds | |
| Limits 2, no copies | holds with a change | F14 does not decide it |
| Limits 3, neither sort is Obelisk's own | holds | it should stand in D2 and D3 |
| Limits 4, K(v) not proved invertible | holds, now settled | it can fail |

## 1. Rerun (verified)
- `ByDepth.lean`: exit 0. No `sorry`, no `native_decide`, no axioms of its own. Uses `propext`, `Quot.sound`, and `Classical.choice` in `once` and `round_rule`.
- `orders.py`, `size.py`, `tri.py` reproduce every number.
- The Lean statements say what the English says. A run may repeat an act; a repeat makes nothing new. `Complete` is exactly "no positive pair of present items waits for ever".
- **Not empty.** `Exists.lean` (mine): a complete run exists exactly when the start holds a positive pair (`complete_run_exists_iff`, any start, any size). If not, no run exists, because `Run` needs an act at every moment. The four rules on comparison have an instance (`rules1`).
- "14 unequal starts" is right (2 in `size.py`, 12 in `tri.py`). All used amounts 0 to 6. Very unequal starts were not tried.

## 2. Is "an item is how it was made" right?
**Yes (judged), with three things to name.**
- For it: decision 2 as recorded, "A performed trace is a new item: a derivation, with the profile of the item it equals in meaning" (CL `beal-pickup-20261223/NEW-RESULTS.md`, section 11). Also, in the register's D3: "Every program is a finite binary tree" and "Trace order is fixed by the tree itself" (line 38).
- **F13 also has a line the note does not quote:** "A derivation is a sequence; the same DAG admits several orders. The trace uses textual (program) order." (F13, line 21). So the tree is the derivation with the order of making left out. D3's line says the tree has one fixed order of its own, so the two fit. The note should say so.
- **"Same pair, same item (F14)":** F14 lists six equalities, and "Same construction" is only one. Which one counts is open there (O14.1). So "no copies" is a premise. The ledger says of "each pair once": "A session's choice; the register's free monoid of actions (F20) allows repetition, and nothing in B rules it out" (MR `PREMISE-LEDGER.md` line 71). With no copies, F20's repetition is harmless.
- **"Each ordered pair makes one item"** is also a choice (ledger line 70: "One trace per performed pair (not two)"). It changes no share by size. It changes one sentence of D5: with one item per unordered pair the amounts at z_c are the cosines, not half of them.
- **F19's crossing** replaces the target. Then D1 fails: from {x, y}, x acting on y first leaves {x, x+y}, y acting on x first leaves {x+y, y}. So D1 needs decision 2 in the strong form "nothing is replaced".

## 3. Is "the rounds are not a schedule" fair?
The two texts it answers, exactly:
- `MEASURE` line 13: "grouping the comparisons into rounds is a session's chosen schedule, not forced. The register's traces are ordered sequences of single enacted interactions (F20), and the Blueprint allows merging orders "only under a proved interchange law", which turns do not satisfy (F19). Every share and weight result depends on this choice; see `../PREMISE-LEDGER.md`."
- `PREMISE-LEDGER.md` line 68: "Not register, and in tension with it: traces are ordered sequences of single enacted interactions (F20, F13), and order matters (F19)."
- And line 55: "So "perform every positive comparison" has no sequential meaning under the register without a selection that the decisions do not supply."

**What D1 and D2 really answer.** For the *set of items*, no selection is needed: every complete order of single acts makes the same set. That answers line 55 and the F19 reason, for an adding law. This is a real gain.

**What they do not answer.** The last sentence of line 13, which the note does not quote: "Every share and weight result depends on this choice." It still stands.
- *Verified:* one complete run of single acts holds exactly the round-D items at one moment, for every D in turn (`sort_is_a_schedule`). Smallest first does the same for size (`smallest_first.py`).
- So "sort by depth" and "run oldest first and look at the ends of the rounds" are one choice in two wordings. D4 proves that the choice matters: the other sort gives other shares.
- In general (by hand): take a sort whose first level is the start, whose levels are finite, grow to cover every item, and hold the parts of their items. It is a complete order read at its milestones.
- F20 still counts different runs as different: "two runs agree iff their traces are equal as sequences" (F20, line 7).

**The reason given for the interchange is not enough (verified by hand).** Take the law `noCopy` of `CHAIN.md` step 79: perform a positive pair only if nothing present means u + v. An act still "adds an item and changes no other". From {x, y}, one order leaves {x, y, [x, y]} and stops, the other leaves {x, y, [y, x]} and stops. What is needed is: *what may be done stays allowed when more is present*. The pair law has this. (N2 of `NOCLOCK.md`.)

## 4. D4, line by line

**4.1. What to add**
1. *Amounts at least 0.* "The largest z where this has a finite solution" is wrong for real numbers of either sign. Start (1, 1, 1), z = 1: (3/2, -1/2, -1/2) is a solution, far beyond z_c = 1/8.
2. *A positive pair in the start.* Without one, A = z x_0 for every z, and there is no z_c.
3. *The reached nonzero meanings hang together.* Otherwise v is not positive everywhere (section 5).
4. *The meaning that is silent to everything is left out.* Its amount cannot be read back.

**4.2. The proof, completed (verified by hand; numbers checked on 8 families)**
- *Finite.* If x and y are other and both present, A_x ≥ 2 A_y A_(x+y) and A_(x+y) ≥ 2 A_x A_y, so A_y ≤ 1/2. So every amount is at most 1/2, z_c ≤ 1/(2 · largest start amount), and A_c is a finite limit from below. It is positive on every reached meaning.
- *Value 1.* For z < z_c, A' = (I - 2K(A))⁻¹ x_0 is finite and positive; multiplying by the leading eigenvector shows the largest eigenvalue is below 1. At z_c it is at most 1. If it were below 1, the solution could be continued past z_c with positive amounts.
- *Limit of A'.* K is symmetric and its graph is connected, so the leading eigenvalue is simple and v > 0. v · x_0 > 0. So the direction of A' tends to v.
- *The known theorem* (Drmota; Lalley; Woods) needs: polynomial system with coefficients at least 0, nonlinear, one connected system, sizes not alternating. All hold under the premises above.

**4.3. When sizes alternate (verified).** Two start items x, y that are other give x at sizes 1 and 3 ([[x,y],y]). In one connected system all meanings share one period. So the only possible period is 2.
- **F2's own start x, y alternates for ever.** Size 2k+1: 4^k C(3k,k)/(2k+1) items for x and the same for y, none for x+y. Even sizes: only x+y. Among *all* items of size at most n, the share of x+y runs 0.746, 0.103, 0.746, 0.103.
- **So does every start whose meanings are independent.** On two pairs, 4,431 of 15,338 connected start sets alternate.
- The exact rule held in all 15,338 cases: sizes alternate when one probe reads every start item as 1, or when some quadratic form belonging to B is 0 on every start item. Example of the second kind: e1, f1, e2, e1+e2, f2.
- For these starts "the shares of the very large items" means: size n weighted by z_c^n, both parities together. The note says this only in a bracket, and the table does not say it.

**4.4. D4.2, the recovery.** The algebra is right, and the determinant for one pair is 2abc. **K(v) can be singular.**
- *Where:* the 36-meaning family (three pairs; the larger quadratic set; one of the reaches in `MEASURE`).
- *Evidence:* at the equal start K(v) has 15 negative eigenvalues. At the whole-number start `t 0.3` in `whole36.py` (largest amount 1,000,000,000, smallest 3) it has 16. Starts vary without a jump, so between them there is a start with K(v) singular. `hp4.py` finds one to 40 digits, with every amount above 0.
- *And then the start cannot be read back.* If K(v)k = 0, the amounts A_c + t k have the same v for every small t. `hp4.py` gives two starts, all amounts above 0, with the same v to 40 digits. For two of the 36 meanings the start shares differ by a factor of 6 (2.22e-9 and 1.39e-8).
- *How rare:* I needed very unequal starts (about 10^7 to 1). About 630 random whole-number starts on this family showed no change. I did not find two *whole-number* starts with exactly the same v; the 40-digit pair has real amounts.
- *Other families:* I sampled positive amounts at z_c, most of them without even asking that the start be at least 0. No change of the count: more than 700,000 samples on the 15-family, more than 380,000 each on the 10-, 21- and 28-families, about 20,000 on the 63-family, only 1,900 on edges with 9 marks. So for one pair it is proved, for the others it is only a search. For *arbitrary* positive v it fails already on 10 and 15 meanings, so any proof must use that v comes from a start.

**4.5. D4.3 holds more widely (verified).** The only thing used is that the table of otherness on the reached meanings has equal row sums and an inverse.
- Edges on n marks: eigenvalues 2(n-2), n-4, -2. Zero only for n = 4, where meanings are not told apart (F7).
- Quadratic sets of 10, 28, 36, 120 and 136 meanings, and the full families of 3, 15 and 63: no eigenvalue 0 (computed).
- So "with all nonzero meanings reached" can become "when the reached meanings hang together", for all these families.

## 5. "By depth it forgets amounts. By size it does not."
- **One pair, by depth: it does not forget (verified).** The two-step cycle depends on the start. From (1,1,0) the shares swing between .413, .413, .174 and .228, .228, .544. From (2,2,0): .447, .447, .106 and .160, .160, .679. So depth even shows the total amount here. Of all one-pair starts with up to 12 of each, only the equal ones end equal. The collection says the same: "One qubit is the one connected exception" (`MEASURE` line 229).
- **By size, the total amount is always lost from the shares (verified by algebra).** Smallest case: (1,1,0) and (2,2,0) have the same shares at every size. The growth rate 1/z_c gives the total back, but it is not a share.
- **By size, silent parts are lost.** Smallest case I found: one pair with one item of each meaning, and a second, silent pair with x', y'. The second pair's share is 5e-12 at size 60 and goes to 0, for one x', y' as for any amounts with a larger z_c. The part with the smallest z_c takes all.
- **By size the order is reversed on one pair.** The meaning that starts with most ends with the smallest share. "Read back" needs the formula.

## 6. D5 (verified: proof, and 300 whole-number starts up to 8,000 to 1, worst error 3e-15)
- Right for every start with at least two of the three meanings.
- **Always acute.** The cosines are twice the amounts at z_c, and those are above 0.
- **Not every triangle, nor every acute one.** With angles α, β, γ the start is proportional to cos α - cos β cos γ, and its two mirrors. This is at least 0 exactly when tan β + tan γ ≥ tan α. So a triangle occurs exactly when it is acute and the *tangents of its angles* also obey the triangle rule. In a random draw 865 of 20,000 triangles occur (about 5,000 are acute).
- Equality means that meaning is missing from the start. From x, y the sides are √3 : √3 : 2.
- Very unequal starts give thin triangles, never flat ones. (1000, 1, 0): angles 7.2°, 86.4°, 86.4°.

## 7. Other sorts
- *Number of acts, counted with repeats:* size minus 1. Same as size.
- *Number of different acts.* This is the least number of single acts after which a run can have the item, and it fits F13's "DAG". Exact counts on one pair (`dag.cpp`): from x, y after 10 acts .3325, .3325, .3350; from (3,1,1) after 8 acts .324, .338, .338 (by size .298, .351, .351). It comes close to equal, without a clear pattern. I do not know the limit. So the choice is not only between "forgets" and "keeps".
- *Shortest chain of acts:* infinitely many items at level 1. Not usable.

## 8. Earlier work the note does not name
- **The interchange inside a round, for adding:** "If a round adds one new item for each pair present at its start, the order inside a round does not matter, for labels or for words. If a turn rewrites its target, order does matter." (WT `related/Pusey-third.md` line 73; also `CHAIN.md` line 274). D2 calls this interchange "missing".
- **Items as trees, acts on positive pairs only, depth as the number of rounds:** WT `checks/pending/AuditKeeper.lean` (`Run`, `depth`, `mirror_depth`).
- **"Rounds are ordered by need: each round's comparisons need the traces of the round before."** `MEASURE` line 13, first sentence.
- **Counting by number of leaves was tried:** `MEASURE` lines 150 to 164, over all terms, not only positive ones. It finds the same alternation ("gives 1, 0, 1, 0 for ever", line 161) and warns: "This equal weight per term of one size is a supplied choice of counting; neither reading I nor D3 gives it." (line 156). That warning applies to D4.
- **Against it, and not mentioned:** `SEQUENTIAL-TRACES.md` line 31: the rich process "never arises this way. It needs the rounds, which merge orders without the interchange law the Blueprint asks for, or an authorized priority". D1 corrects this: it needs the law and completeness, not rounds. That note uses another rule (only what symmetry forces), so both can stand.
- I found nothing in the three branches or `3-studies` that already has D4 or D5 (keyword search only).
- **Outside.** The square-root theorem: Drmota, Lalley, Woods. Shares of values over all bracketings of size n, with a limit that is not equal: Cameron and Yildiz, "Counting false entries in truth tables of bracketed formulae connected by implication" (arXiv 1106.4443; abstract read). Trees counted by different subtrees: "compacted binary trees" (Genitrini and others 2019; Elvey Price, Fang, Wallner 2020; abstracts only). That fair orders of never-forbidden rules agree is standard. I did not find the triangle of D5 outside; the search was short.

## 9. The strongest version that holds
*Premises:* finite start with a positive pair; meanings are rows (F7); nothing is replaced (decision 2); one item per ordered pair and no copies; the law "every positive pair performs"; no pair waits for ever.
1. Every order of single acts makes the same items. Their number at each depth and at each size is fixed too.
2. Shares need one more choice: along which finite, growing collection of items they are read. Such a choice is the same as choosing a complete order and looking at its milestones.
3. *Oldest first (depth).* More than three meanings that hang together: equal. One pair: a two-step swing that depends on the start; it stops only from an equal start.
4. *Smallest first (size).* If the reached meanings hang together, the shares, with size n weighted by z_c^n, tend to v. They are equal only from an equal start. They fix the shares of the start whenever K(v) has an inverse: always on one pair, not always on the 36-family, open for the rest. If sizes alternate, the plain shares never settle, and F2's own start does this.
5. On one pair, v is the sides of an acute triangle whose angles' tangents also obey the triangle rule. Every such triangle comes from exactly one ratio of start amounts.

So depth and size give two orders that both perform every positive pair. One loses the start's shares and the other keeps them. That is a clean proof of audit 10's "the law without an order fixes none of this" for the shares.

## 10. Not checked
- Whether K(v) always has an inverse on the full families, on edges, and on the 28-family. Whether two *whole-number* starts can share one v exactly.
- The limit for "number of different acts".
- D4 and D5 are not in Lean. My completed proof in 4.2 was checked by me only.
- R itself ("equal by depth"): I rely on audit 10.
- The rule for alternation (4.3) is checked on two pairs, not proved.
- The outside theorem is cited from memory, not read.

## 11. Files
`Exists.lean` (complete runs; a sort is a schedule), `basics.py`, `d5.py`, `sizes.py`, `depth1.py`, `alt.py`, `smallest_first.py`, `dag.cpp`, `lib.py`; for K(v): `singular*.py` (searches), `hp.py`, `hp4.py`, `whole36.py` (40 to 50 digits), `whole.py`, `e5.py` (some changes seen on the 10-family were rounding, not real).
