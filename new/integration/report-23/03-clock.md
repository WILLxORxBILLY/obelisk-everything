# 23.3 · Sharp clock at the fixed minimum

Count distinct states at **stops**, including depth. Inside a delivery use the clean query convention of §23.1. At a fixed starting sign, list the eight live boundaries after hits 1,2,3,4, refusal,5,6,7. The eighth hit includes the final read. Let h be 2 with the early sign sample and 1 with the product. In lower bounds take the final orientation zero, so opposite saved baselines force opposite answers. With a held product fix its terminal relation bit for these comparisons. No freshness question yet.

| History menu | Least live widths per orientation with sufficient reads | Sum | History reads in certificate |
|---|---|---:|---:|
| 2 | 1 1 1 1 1 1 1 2 | 9 | 1 |
| 16 | 1 2 4 4 4 4 8 16 | 43 | 4 |
| 44 | 1 2 5 4 6 10 22 44 | 94 | 17 |
| 44, hidden panel at 13 fixed total | 1 2 6 6 7 12 22 88 | 144 | 8 projections sharing the panel |

The last row is an attaining vector with **minimum sum**. It need not minimize every coordinate. In the first three rows, all pairs with identical remaining grade paths and different words must have different states. At 4− include the repeated fourth grade in that suffix. At three in the 44 menu use the five prefixes ABC, ADC, CBA, CDA and AAC. Every pair has some common future, even if different pairs use different futures. Within each prefix the observed past is the same. All these witnesses lift by h. The exact pair lists and partial permutations are [replayed here](data/clock.json). The first three constructions do source work at the final hit using five adaptive or six fixed extra reads when hidden. The history controls use named bits and even AD, hence are uniform over all shifts.

## A suffix obstruction

Write D for the occupied width at a boundary. Fix the layout. Consider M word and baseline choices having identical future genuine grades. For each setting of three independent masks these give M distinct states. If a mask is absent from the suffix, change that mask between genuine and false with the others good. All suffix replies stay fixed and the answers separate the two sets, so $D\ge 2M$.

Suppose x then y each appear just once in the suffix. Fix the remaining mask good. Just after x the two sets for good y and opposite x are disjoint. For bad y they are identical, since matched words have the very same canonical final code and identical remaining inputs. For either value of x the map to this point is injective and independent of y. Each good set thus meets the common bad set in at least $2M-D$ points. They occupy disjoint parts of its M elements. Hence
$$
 2(2M-D)\le M,\qquad D\ge 3M/2.
$$
If y is absent from the prefix as well, the post-x states do not yet depend on it, impossible. If x is absent from the prefix, just before x both x values see the same inputs for fixed y. At bad y the two x permutations must agree pointwise there, while at good y they disagree everywhere on the reached set. These two input sets are disjoint, pulled forward by the same pre-x suffix segment. Thus $D\ge 2M$. The argument requires canonical cleanup on the bad charts.

## Why the final live width doubles

For any fixed tag and shift a useful inquiry on the route is an occurrence bit or AD up to a constant. Odd AD is also allowed here. At seven only the A/C choice varies. Eight fixed history inquiries are necessary. This is checked by hitting the pair differences of the 44 binary rows, granting all five directions even at odd cuts in the strengthened test [below](price.py). At least eight of thirteen queries must therefore be through seven. Put $M=44h$ at seven. Only static information remains. Unless the width is already $2M$, the suffix must cover all four slots a,2,3,4 across the two hard layouts.

* With five suffix reads, all preceding eight must be history-informative on **both** tags, so neither beta slot has appeared. At least one tag has a singleton beta and another singleton. Apply the strengthened obstruction.
* With four, each exterior direction is a singleton on its own layout. Omitting any mask before the suffix gives the same obstruction. Thus both beta slots occur earlier. Each wastes one comparison on the opposite tag, leaving exactly eight informative comparisons on that tag. The four slots must each occur as a history-sensitive mask before the suffix and as a static mask in it. No duplicates are possible. Add these eight hitting requirements to the panel search, relaxing the timing of the prefix. There are 108 panels on the old pair and zero on the new. For each panel take the prefix transcript as mandatory equalities, allow arbitrary other merges and run the suffix closure in all 24 orders. [All 2,592 fail](data/price.json). No prefix compressor can undo the contradiction.
* Shorter suffixes omit a direction on some tag.

Consequently the last width is at least $88h$.

## Why the preceding seven cuts cost 56h

If five or fewer queries remain after six, freeze one of the two seventh grades. It supports 22 words, so now $M=22h$. Missing a slot doubles the width. Otherwise at least one tag has two singletons. The overlap lemma gives at least $33h$ at six, already eleven above the ordinary bound. This exceeds the required six extra.

In the other case at most seven queries have occurred through six. Since seven supplies only one further independent history bit, exactly seven are needed and each must be useful. Reduce to eight binary history projections at fixed tag and fixed shift. At a cut, make a graph of its observed prefixes. Two conflict if their possible suffix **observations** intersect. Any clique costs its size times h, since the final sign sample can be fixed. The exhaustive check branches on every minimum eight-set and every placement of fourth-cut probes before or after refusal.

For reproducibility [price.py](price.py) includes odd AD at three and five, granting the decoder knowledge of its additive shift for this bound. At one and seven it duplicates A. All 876 minimal-budget separating sets generated here have eight distinct probes. Only those with a seventh-cut probe need enter this case.

For the candidate schedules, the sum with ordinary last width 44 is at least 100 except six sums of 99 with widths (1,2,5,5,10,10,22,44). For these, at 4+ also join two prefixes whose last two bits agree and whose earlier triples already conflict. Reversible cancellation justifies this edge. Sorted lexicographically, prefix indices 0,1,2,3,4,6,7,9,10,11,13 form a clique. This raises the bound by one. Replace the ordinary final 44 by 88.

**Attainment.** The first seven projections are AD at two, B and D at three, AD after refusal, A and C at five and B at six. Their partial permutations map one cut code to the next as given in [the certificate](inputs/fast.json). At seven use u,t,b,c,u, masking the contributions to p, clearing u, then XOR the moving slot-4 comparison into t and complement. This last reply effects the A projection. The code yields w together with p, and no panel residue. All thirteen addresses are fixed, including when their action is masked. No tag or branch bit survives.

## Totals

For the old Report 22 stops there are five initial labels, two at the baseline, six rollback labels, and six final levels of 176, with the sign correction internal to the final test delivery. Thus the fixed minimum at thirteen is $1069+2(144)=1357$. With sufficient reads the optimum is $1069+2(94)=1257$. The checked adaptive upper at ten is 1,373 with per-sign widths 2,4,6,6,10,24,32,68. At eleven another schedule attains 1,285. The absolute lower is 1,257. These bounds leave both the nine-read feasibility and the limited-read adaptive clock open. The older 585/589 result concerns a prescribed opening at sixteen and cannot be transferred by changing only the entry tariff.

For original-eight test stops with intervention and local correction as a separate delivery, §23.4 gives 1,801 samples or 1,833 product at thirteen fixed reads, versus 1,701 or 1,783 at sufficient budget, on the same membership and occupied-effect game without a stale challenge.
