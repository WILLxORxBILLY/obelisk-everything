# How much evidence disappears?

## Actual walks at the stationary cut

At $h=1$ let n be a unit axis. High-high makes a tangent of radius one and exponent two. In the positive order the first addition to $n/2$ returns n. The next such attempt would produce $2n$ and overflows. A high-low tangent has exponent zero and gives **exactly n from n**. [Signed checks](return51.py) cover all six endpoint choices. For mixed walks the drive and the requested edge both overflow after the first success. The original walk code takes the fallback. At this cut the receipt has 4,000,043 attempts, 1,500,045 successes and three walks of 500,000 additions, each billing 499,999 fallbacks. The [calls and estimates](return.json) include the entire startup-to-fixed-cut sequence.

Give the observer the actual candidate product and every overflow. At each interior addition numbered 2 through 499,999, with the original two slots, the just-produced candidate and the pre-addition input can both supply the same numerical operand at the next use. Let 0 mean adopt the new candidate and 1 retain the older input, discarding the other at each handoff. The first and last additions are fixed fresh. As a restrictive rival contract forbid consecutive 1s so an input may be retained over at most one extra completed addition. Every such string leaves all product values, counts, intended addresses and numerical futures unchanged. No failed product is counted as a success and no candidate computation is omitted. The old and new slots must both be eligible at the switch for this test. An authenticated read address with enforced slot tenure or mandatory immediate retirement excludes it.

## Exact memory after the switch

There are $q=499998$ optional sites per walk. Splitting by the first digit gives $F_{q+2}$ possibilities with $F_0=0,F_1=1$. For r independent walks the exact full-history alphabet is $F_{500000}^r$. Arbitrary retrospective questions separate every string. Indexing them in order suffices, or one may use a prefix tree with transitions extended to permutations at each stage when the committed symbol and position are supplied. Indeed appending a fixed symbol is injective on its permitted prefixes, and at each depth the number of prefixes is at most the final number. This prices additional retained state, excluding inputs and addressing. Integer fast doubling gives **347,120 bits** for one walk, **1,041,360** for P and **2,082,719** for P and Q. With unrestricted retention choices the price is rq bits. These are worst-case exact requirements for the stated rival histories. No randomness is implied.

For a single specified binary edge one acquired distinction suffices. For just “all fresh” a sticky failure bit suffices irreversibly, but each site must be covered since a single 1 can occur there alone. For a closed reversible monitor updated by permutations controlled by the incoming symbols, even allowing position-dependent updates, the exact size is
$$
                          1+r\lceil q/2\rceil .
$$
Increment on each 1 modulo that number. For necessity, restrict to alternate optional sites per walk, so every subset is possible. Change coordinates after each position by the inverse cumulative all-zero update. Now zero acts identically and 1 acts by a permutation. The all-zero state must be separated after each prefix, since all-zero suffixes are available. At each free site, the previous reachable set stays and its permuted copy omits the all-zero state. Their union grows by at least one. This proves the bound. Thus P needs 749,998 states or 20 bits for the reversible yes/no test. The input events and possible disposal of other records are outside this monitor price. An indefinitely reusable closed finite test of this form is impossible over unbounded horizons without clearing the evidence somewhere.

## Even perfectly bound histories coalesce

Vary the common startup high by $t\in[-6e,6e]$ using equal final-tree errors $t/6$, then take zero future error. For n common selections of m vectors, two initial offsets produce a final difference $7^n(t-t')$ on every high. The allowed width 2.07 gives a necessary transcript count at least $\lceil12e\,7^n/2.07\rceil$ for a controller whose only information is the decision transcript. In particular binary branching requires at least $n\log_2 7-O(1)$ decisions along some path. [Rate](lean/Rate.lean) proves the expansion and packing. Branches are an acquisition cost. They need not all be stored for forward use.

A stronger lower bound for retrospective recovery follows by restricting to
$$
 t_i=(2i+1)/7^n-h_0,\qquad |t_i|\le6e .
$$
There are exactly as many such offsets as odd integers in the scaled interval, $6e\,7^n+O(1)$. Every one yields the same final stock by the odd-residue proof, yet every m history differs by the common-selection expansion. There are 24 at nine and 170 at ten. Future gains and walks can agree forever. Any exact history read from the stock plus memory must separate at least this many prior programs. Independent later forwarding choices multiply this lower bound. The count is relative to the stock alone. Preserved counters, transcripts or other external evidence count toward the repair. None of this supplies the selection law for an error sequence.
