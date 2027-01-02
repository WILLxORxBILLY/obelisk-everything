# Exact capacity with a discount for using a sign query twice

In the game below the minimum worst cost is **34**. This extends the [fresh guarantee analysis](../triangle-decoder/README.md) to include a comparison that starts a new exclusion and an arbitrary number of secondary attempts. It allows every balanced question and even arbitrary nonlinear changes of the logical labels. The [physical 34 controller](../causal-reuse/README.md) attains the bound using actual ports.

The unrestricted physical interval stays **12–34**. In particular, applying the lower bound to intermediate quantum states with extra matrix identities, cheaper issues or joint processing across purchases would require an additional theorem.

![Capacities and secondary price sensitivity](capacity.png)

[Replay and pins](HANDOFF.md) · [Kernel checks](Capacity.lean) · [Table generator](generate.py) · [Ledger](LEDGER.md)

## Exact contract

There are n logical binary labels and a specified set of k live strings. Initially $(n,k)=(0,1)$. Every live string must be handled, even if physical amplitudes could cancel. All moves use only this information and the mode. A question partitions the entire cube into halves of equal size and identifies each half with the smaller cube by any bijection. Empty branches disappear. A question needs at least one label. A relabelling is free.

* Stop when $2k\le 2^n$. Fresh purchases P and T cost 14 and 10 and take $(n,k)$ to $(n+2,3k)$ and $(n+3,7k)$ respectively, by adjoining a pair or triple with the all-minus string removed. Both purchases are always available.
* In ordinary mode A one may ask a free question and remain ordinary, switch to secondary mode S for free, or ask a primary question. On one designated answer to a primary question buy P at cost 6 after the split. On the other enter S for free.
* In S one may return to A at cost one, ask a free question remaining in S, or ask a secondary question. On one designated answer buy P at cost c after the split. On the other remain in S. Set $c=8$ unless stated otherwise.
* Every purchase returns to A. All costs include the question when bundled. There is no free insertion of additional logical dimensions before arbitrary permutations.

The prices model a particular accounting convention. An aligned comparison can use the six-call word. After a mismatch a pair in the second sector followed by a matching third opening can use the eight-call word. The game even lets a failed attempt go uncharged and permits abandoning for one. It grants the successful clauses abstractly. No physical synthesis of every abstract move is presumed. In particular the one-unit reset and the restriction on returning to primary questions are explicit rules. The c sweep varies only that secondary price.

The stop rule has independent motivation. For the port states with a common underlying matching, uniform averaging over the full cube gives a mixture of paired states. Indeed, averaging the normalized projections with their equal probabilities is nonselective parity measurement, equivalently random products of port parities. Each such product preserves pairing. Free processing of this mixture has overlap at most one half with the target cat. A sharp edge incident to a cat endpoint anticommutes with a stabilizer of the cat (use a two-mode parity or the cat flip), even with spectators. Thus the two edge outcomes have equal weight on the target subspace. Convexity and refinement give the bound. Exact free delivery on k individual labels gives overlap at least $k/2^n$. The game grants sufficiency at half, even when an actual port decoder might fail.

## Recursion and proof

Let A and S also denote the maximum feasible k at $(n,b)$ for remaining budget b. Negative budgets have capacity zero, charging only nonempty arms. Put $h=\lfloor 2^n/2\rfloor$ and

$$D=\max\{h,\lfloor A(n+2,b-14)/3\rfloor,\lfloor A(n+3,b-10)/7\rfloor,A(n,b-1)\}.$$

At zero labels both values are $\min(1,D)$. For positive n put $g=S(n-1,b)$. Then

$$S(n,b)=\min\{2^n,\max(D,g+\min(h,\max(g,\lfloor A(n+1,b-c)/3\rfloor)))\},$$

$$A(n,b)=\min\{2^n,\max(S(n,b),2A(n-1,b),g+\min(h,\lfloor A(n+1,b-6)/3\rfloor))\}.$$

Induct first on budget, then dimension, computing S before A. Stopping, fresh issues and reset give D. Free split capacities add. Each discounted arm consumes one label and adds two, giving the argument n+1. It accepts at most h old labels and three times their number must fit after purchase. The other arm has capacity g. These are necessary bounds. Conversely every smaller number fits by distributing live labels up to the two capacities, filling the halves with unused strings and choosing the corresponding bijection. This also proves downward closure. A can switch to S, which already covers all fresh options. All same-budget calls decrease the dimension or pass from A to S at fixed dimension.

The lower bound also holds with any finite number of independent dummy bits if operations on the joint cube are affine and questions are affine. Maintain the product of the old support and a free dummy cube in affine coordinates. A question involving a dummy leaves the entire old support on both answers by solving for that dummy. Choose the undiscounted answer. This amounts to keeping the mode or passing to S for free. Other nonconstant questions split the old cube evenly. Purchases preserve the product description and the stop density is unchanged. This extension does not permit mixing the enlarged cube by arbitrary nonlinear permutations.

## Certificate

At 33 a first P needs three labels at $(2,19)$ where only two fit. A first T needs seven at $(3,23)$ where only six fit. No question is available before the first purchase and resets can only waste budget. At 34 both obstructions vanish. Two P purchases yield nine live words. Ask $a\oplus c$ as a primary question on $ab=cd=0$. Difference has four words in three dimensions and equality has five. Buying P on equality leaves 15 words in five dimensions. Both arms meet the half test. The actual controller pays three on difference and six on equality and supplies the required decoder.

[Capacity.lean](Capacity.lean) checks all 198 cells with $10n+3b\le102$ by kernel reduction and checks the root and the two failed first purchases. The region is closed since a funded move costing p and changing n by j has $10j\le3p$. The induction identifying this table with game capacity is the proof above. For general budget B the table uses $O(B^2)$ entries and $O(B^3)$ bit work and storage with schoolbook addition, comparison and division by constants. This is pseudopolynomial in a binary budget. Synthesizing an arbitrary bijection can take exponential space. No approximation, hardware speed or mean optimum follows.

[Native E](E.obl) and [native U](U.obl) evaluate all 16 assignments on the first split. Difference forces the selected remaining label to zero. Removing either the question condition or the old guarantees fails. For example on equality the word $(0,1,0,1)$ makes the proposed difference output one. The price sweep for c from 6 to 10 gives 32, 33, 34, 34, 34. Only the stated c=8 table has been checked in Lean.
