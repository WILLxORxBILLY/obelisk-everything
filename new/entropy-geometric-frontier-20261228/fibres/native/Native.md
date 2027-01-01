# Native signed closure and the invisible complement

## Which future separates the two orientations?

Use the [all-size guarded kernel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md) on $2\le p\le N-2$ with all total guarded calls. Write $D=\binom Np$ here for the number of grades. Order the ordinary indices from zero and put the star last. A state $(M,b)$ consists of the paid actor mask and inversion bit. Its grade is $S=(M\triangle P)$ with the star adjoined for odd mask size. A hit at $i$ toggles $M_i$ and adds $\sum_{j>i}M_j$ to $b$ in binary arithmetic. A miss changes nothing. The historical four-actor frame has $N=5,p=2,P=5$ in integer mask notation. The removed quotas and independent stable sign reading are declared premises.

A four-cycle with opposite vertex pairs $a,b$ and $c,d$ flips precisely when $(s_a+s_b)(s_c+s_d)=1$ on membership bits. Two vertices lie on different sides of the grade exactly when one such cycle with that first pair flips. Indeed two sides of size at least two leave another split pair available. Thus the loop signature determines the grade up to complementation. Loops also connect both signs over every grade.

Any reusable partition separating the two signs at one grade separates them at every grade by transitivity. It cannot merge states from grades with different signatures, since a loop fixing one and flipping the other would then collapse both signs at the latter grade. Outside $N=2p$ such a partition must be discrete. In the middle layer any remaining merger pairs each state with precisely one over the complementary grade. This holds everywhere by transitivity on signed states. The matching commutes with the action, since its mate is unique. Write $\bar M$ for complement on ordinary bits. The mate is $(\bar M,b+h(M))$, since each fibre is binary.

Put $O=\{1,3,\ldots,2p-3\}$ and $f(M)=\sum_{i\in O}M_i$ modulo two. A hit at $i$ changes the two canonical inversion bits by amounts differing by $i$ modulo two. Both guards agree. Thus $h$ and $f$ have identical increments on every generator, so $h=f+\epsilon$ for a constant bit. Applying this matching twice changes the bit by $|O|=p-1$ modulo two. There are **exactly two** such paired partitions for odd $p$, none for even $p$. For odd $p$ the reading
$$
 t_\epsilon=b+M_0(f(M)+\epsilon)
$$
has this precise future partition. It agrees on mates, distinguishes both signs at every grade and its responses through loops distinguish all noncomplementary grades. One `change` suffices given raw mask and sign bits with `other` free. Zero products cannot give a binary generator of either paired partition, because an affine function separating the signs would require a constant bit adjustment on complementing $M$. Here $f$ varies. This is a price on those input wires.

## The entropy consequence, including equal rank and different maxima

Declare one count per signed state. In a matched fibre the canonical sign $(-1)^b$ is fair exactly where $f+\epsilon=1$. Every other fibre is pure. The signed sum of the adjustment over grades is
$$
 (-1)^{|O\cap P|+\epsilon}[x^p]\,(1-x^2)^{p-1}(1+x)^2
 =2(-1)^{|O\cap P|+\epsilon+(p-1)/2}\binom{p-1}{(p-1)/2}.
$$
This follows by counting occupied odd positions. If this sum is $J$, then $d=0$ and $U=C=r^2=(D-J)/(2D)$. Neither paired partition can retain maximal conditional entropy under any full-support law, because each contains pure fibres. With the equal counts the two squared radii are symmetric about $1/2$. The larger wins in $S+C$. Indeed for $0<x<1/2$ and $F(x)=g(\sqrt x)$, the entropy series gives $F(x)-F(1-x)<1-2x$. The positive series coefficients sum to one and $(1-x)^j-x^j$ equals $1-2x$ at $j=1,2$ and decreases strictly thereafter. This comparison uses spectral and conditional entropy on the same counted state set.

**A common present maximum.** Take $N=6,p=3,P=7$ with the same forty signed cases for each experiment. The following four binary readers are listed in [the native source](Subset6.obl) as `testG`, `testA`, `testB` and `testB2`. Write $m_i=M_i$.

$$
\begin{aligned}
 G &=m_0+(m_0+m_3)(m_1+m_2),\\
 A &=b+m_1+m_4+(m_1+m_2+m_4)(m_1+m_3),\\
 B &=A+m_4,\\
 B'&=b+m_3m_1+(m_3+m_4)(m_2+m_4).
\end{aligned}
$$

Each present value has ten positive and ten negative cases. All four have successive widths $2,12,20$ at depths zero, one and two. The final records are respectively grade, the first matching, the second matching and again the second matching. The [evidence](receipts.json) checks the exact classes and the [independent calculation](build.py) checks every signed split. For $G,A,B'$ even the unordered class sizes agree at every depth, with six doubles, four quadruples and two sextuples at depth one.

In all four cases the rank of all translated marginal totals with stock is 11. Paired same-case products give rank 20. The exact check starts with the sign-coded reading, adds generator translates of each accepted row whenever rational rank increases and continues to exhaustion. Invariance gives the upper certificate. Adding the unit and multiplying each accepted row by the first reading yields the full 20 directions, reaching the class bound. Despite these common ranks, the respective closure values of $U=C=r^2$ are **$1,2/5,3/5,3/5$**. [The exact layers](tests.json) also give intermediate residuals $1,2/3,29/40,43/60$. No measured distribution has been attributed to this counting panel.

## Sharp cost of a prefix before a loop

A prefix here means a fixed guarded word followed by the entire bank of grade-identity loops, all using the same starting inventory. We ask for the canonical signed discrepancy of each grade. A given prefix permits independent linear combinations over complement pairs, because distinct loop characters are orthogonal. Within a pair the relative orientation changes by $f(M')+f(M)$, where $M'$ is the new mask. A prefix supplies a second independent direction there exactly if it changes this parity.

With no prefix, all one-call prefixes, then also the two-call prefix $0,1$, the discrepancy ranks in the middle layer are $D/2,D-1,D$. Indeed any hit at an odd index separates the pair. The unique pair still hidden has all odd vertices on the same side as the star. These are already $p$ vertices. Calling index zero hits on both, after which index one hits and separates. Thus prefix depth two is sharp. The number of extra independent scalar totals after the unprefixed bank is $D/2$.

For **odd $p\ge3$**, exactly three additional prefix contexts are needed if each may be arbitrarily long. Each sends the odd-coordinate test to any $(p-1)$-set $T$ by a vertex permutation, hence tests the parity on $O\triangle T$. For two additional contexts put vertices in categories $00,01,10,11$ by their two test bits. Each test and their XOR have even weight at most $2p-2$. If category $00$ is present, choose one there and the remaining $p-1$ vertices in same-category pairs. At most three vertices are left unmatched after pairing the remaining $2p-1$, so this is possible. If $00$ is absent, each other category is present since each test and the XOR omit some vertex. Their sizes are even, because the tests have even weight and the total is even. Choose one from each and complete with pairs. In both cases a $p$-set passes both tests with zero, leaving a discrepancy hidden.

Conversely retain $p-2$ elements of $O$ and form two new sets by adjoining different vertices outside $O$. Take the third set to be all remaining vertices outside $O$. The three sets and $O$ XOR to the whole vertex set. Every odd-sized grade therefore changes parity for some prefix. This exact context count permits selecting just the required independent scalar totals. It does not price the length of each prefix or issue repeated contact. [Independent checks](prefix.py) cover middle layers through $N=16$.

## Native and reversed checks

The [four](Subset4.obl), [five](Subset5.obl) and [six](Subset6.obl) vertex fixtures use increasing grade masks and sign order $0,1$. The five-vertex case reuses the [eight-dimensional frame](../../service/native/service.py), the same four actors, initial target and [actual cut panel](../../centre/hinge/Hinge.md). It reconstructs all twenty counts from 5,120 cut contacts using signed loop totals and same-case products with the initial sign. The other two fixtures realize independent grade vectors by adjoining dual coordinates to the actor and initial-target comparison table.

Native `turn` on grades compiles the hit probe to $3,10,10$ classes respectively and the actual mask probe to $6,10,20$. On signed cases, `compare` samples the declared grade and orientation, while `other` and `change` implement guarded multiplication, including eight-call loops. `force`, `covers`, `derive` and `perp` test joint questions on all attained grades. For `reuse` and `compile` a separate register encodes each signed state by a single marked slot. Its slots compare trivially with one another. A `braid` therefore implements the permutation by adjacent swaps. For **every** actor and source the fixture brings the predicted destination slot to a probe and checks it lit. This is an explicitly constructed permutation carrier. It does not grant a physical sign reference or prove the minimal cost of the carrier.

Run `bash verify.sh` to reproduce the finite checks and audit saved receipts. With the prepared Rust tree and [pinned sources](pins.txt), `bash verify.sh --full` runs both engines and checks every judgment again with polarity reversed. [The run](execute.log) includes one isolated reversal per fixture, a single miswired slot per fixture, and a changed twist which preserves every compilation and reuse verdict while failing all twenty corresponding sign-fibre tests.
