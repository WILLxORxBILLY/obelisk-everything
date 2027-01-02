# One view can force all three capabilities

## Statement

Work in the same finite J8 bank. The cases are ordinary frame words and the path hits of [Clock](CLOCK.md), with the mode, length and endpoint grade supplied. Make an update by adding its displacement. Start at zero on words and at 85 on hits. Use a **single binary view** at a stop. Compute the XOR of product-output changes attributed to refreshing first arguments in a minimum panel circuit, with a fixed timing program indexed by age from the end. Allow ordinary common future appends. No probe trajectory, change-of-frame operation, repeated input, or query about a particular prior cut is in this service.

A fixed four-symbol timing alphabet suffices. It has a baseline and three exceptional settings, all computing the same unsigned membership function with four products per evaluation. The three exceptional settings can be chosen so that their differences from baseline assign three-bit codes bijectively to the eight frame letters and injectively to the seven hit addresses, separately. These are the only exceptional settings needed. For this alphabet and $m\ge2$ with $T=m-1$:

| Required distinction | Sharp minimum period of the terminal timing program |
|---|---:|
| All $m$-hit returns to 85, even $m$ | $3T+1$ |
| Signed frame result alone with grade supplied | 1 |
| All frame spellings (hence all frame substitutions), plus all returns for even $m$ | $3T+1$ if $m$ odd, $3T+2$ if $m$ even |
| Signed frame result plus all hit returns, even $m$ | $3T+2$ |

The last two rows concern **F21 recovery from the future row of the timing view alone**, with all ordinary suffix lengths available. Simply installing a separate signed accumulator could output a sign at any clock period. The theorem instead asks when every encoder sufficient for that one view must already know the sign. Whenever this is true and the clock separates all hit returns at that even horizon, the entire spelling is recoverable. In particular, at 18 steps the joint threshold is **53**, versus 52 for hits alone. For the sparse infinite clock of [Clock](CLOCK.md) the joint distinction holds simultaneously at all finite horizons.

## Build the common timing alphabet

Write $a,b$ for the four first and four second pins of [Gates](GATES.md). Refreshing first arguments first everywhere gives $D(x,h)=b(x)^t a(h)$. Setting 1 reverses the order on mask 5 of the gates and setting 2 on mask 3, counting bits from the low end. In setting 3 replace the two lists by $Aa$ and $Cb$, with binary row masks

$$A=(15,14,13,9),\qquad C=(11,9,6,12).$$

Their dot products give $A^t C=I$. Thus the static panel answer and the **entire baseline bilinear increment** are unchanged. Reverse the order on mask 3 of this equivalent circuit. The choice of implementation is made for the whole update, evaluating both old and new inputs through that same implementation. No changes due to physically switching out a circuit are included in the view. The additional XORs, evaluation of old inputs, selection and control must be priced if executed.

The three differences are obtained by taking the parity of $a_j(h)b_j(h)$ over the selected gates in the respective circuit. [Native replay](data/Joint.obl) on all 15 displacements gives decimal labels in setting order, low bit first.

| Mode | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Letter | 2 | 6 | 1 | 3 | 7 | 5 | 0 | 4 |
| Hit | 7 | 6 | 2 | 0 | 5 | 1 | 4 | |

**Why two factorizations matter.** In a single zero-bypass factorization each frame letter's four products have odd total. At most four weight-one patterns occur. Among weight-three patterns at most two can occur on a mutually positive frame. Such a letter is $(1,1)$ in three pairs and has an exceptional pair of type $00,10,01$. Positive comparison of letters exceptional in different positions requires exactly one of the two exceptional pairs to be $00$. Three distinct positions cannot be pairwise positive. Therefore at most six different codes occur. No choice of order masks on that one factorization can separate eight frame letters.

In particular $ii$ and $jj$ for two equal codes have the same grade, same square and same timing answers after every common continuation. A shortest substitution by actor $i$ leaves one spelling at length two and expands the other to length four. It cannot act on this full temporal quotient if length is visible. This obstruction coexists with the well-defined substitution on the coarser **signed** quotient. For full spelling recovery at least two such factorizations are needed. With at most two exceptional binary responses besides baseline there are at most four letter labels. Thus three exceptional settings are minimal in this architecture.

## A second difference-set theorem, now with a free sign

For a frame word $w$ let $p(w)$ be the baseline parity starting at zero. Compare words $u,v$ of the same length and grade. Let $d$ be the positionwise XOR of their three-bit codes and $b=p(u)+p(v)$. Then the set of possible differences is **exactly**

$$\{(0,0)\}\ \cup\ \{(d,b):0\ne d\in E_m,\ b\in\mathbb F_2\}.$$

For inclusion, equal grade means equal multiplicity parity at every letter, so the code differences sum to zero. Zero code difference identifies the entire word. For the converse walk in the eight code names. Start at code zero, and at each position take a step by $d_t$. Use the departure names as one word and arrival names as the other. The walk closes, so the words have the same multiset. Their common XOR is some grade, which need not be prescribed in advance.

Now swap the two names at the **first differing position** across the words. Their common grade may change, but remains common. The difference string stays fixed. Put $h=e_i+e_j$ for the change there. The XOR of the two later suffix grades is also $h$. The baseline sign of a word is the sum of $D$ over ordered pairs of positions. Contributions from earlier positions cancel in the difference of differences. Contributions from later positions give precisely $D(h,h)=Q(h)=1$. Thus this single swap toggles the sign gap. Both gaps occur, as claimed. The result ranges over all grade fibres. It does not assert both gaps in each prescribed fibre.

## Consequence for any clock, periodic or otherwise

Let $A_s d$ denote the sequence of future differences from timing alone, as in [Clock](CLOCK.md). Each setting is zero or one of the three coordinate selectors. The actual difference sequence for frame words is

$$b{\bf1}+A_s d.$$

Indeed the suffix starts in the same grade and the baseline difference persists. On hit returns the constant is always zero.

* Full frame spelling is forced iff no nonzero $d$ maps to a constant sequence. Both directions use the preceding construction.
* The signed result alone is forced iff the constant **one** sequence is absent from the image. A nonzero kernel is in principle a distinct obstruction. In this specific end-relative service at a single fixed length, a kernel can indeed lose spelling while preserving sign (take the baseline only).

## Exact scope of the joint minimum

For full hit distinction $A_s$ must be injective on $E_m$ by the certified difference theorem. For odd lengths use this same injectivity requirement algebraically, since the alternating path has no odd returns. Under injectivity, recovering the signed word is equivalent to recovering the whole word. Without injectivity, the baseline-only counterexample above shows why a standalone sign price would be false.

A periodic clock has image in the even-parity subspace on $P$ phases. Therefore $P\ge 3T+1$ for injectivity. If equality holds the image is the entire even subspace, containing the all-ones vector precisely when $P$ is even. This rules out equality at even $m$. At either required odd period use exceptional settings 1, 2, 3 at ages $0,T,2T$, baseline elsewhere. The arc argument in [Clock](CLOCK.md) gives injectivity for every $P\ge3T+1$. Odd period then excludes constant one. This proves the stated **joint** and full-spelling prices. One signed answer without a hit or spelling requirement needs only constant timing.

For an unbounded family of lengths, the sparse powers-of-two schedule in [Clock](CLOCK.md) has isolated pulses in each channel **and** empty windows. The latter identify the baseline. The former identify every code. Given the same end-sensitive service at all horizons, future equality is therefore literal spelling equality within each source mode and clock. Every shortest frame substitution is now a function of the record, even on this finest quotient. The less expensive signed quotient is recovered by projection. This is a constructive conditional answer to the three questions.

## Missing premise

No signed event need be an input. A comparison of intermediate product outputs suffices. The price is a serial timing convention and a request for the resulting parity under a specified clock. Plain endpoint observation, fixed timing, a clock anchored at the start, or a single factorization each loses a stated implication. The original D6 and F12 allow those alternatives. No algebraic argument here mandates execution, reconfiguration, a laboratory observation or a physical time arrow.
