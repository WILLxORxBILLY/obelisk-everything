# Two-partition counting · exact preflight and sharp worst-case exponent

[Preflight code](preflight.py) · [Direct comparison](preflight.log)

The model is complete cross-hit, arbitrary finite quotas, a fixed initial bit per actor, and a prescribed final histogram. Remove zero-quota actors. A fixed transparent marker inserts uniquely and requires no extra key in a paid-only calculation. Selective interior tests are outside this theorem.

Let $L$ be paid length, $n$ the remaining number of actors. A key consists of two integer partitions, the multisets of current positive counts in the two **initial** classes. Here a positive count means a nonzero number of payments. The partitions are sufficient for the scalar total by relabelling within each initial class when counting histories **to that profile**. In particular the grouped predecessor recursion can delete one part of value $j$ in class $p$ at current weight $k$ exactly when $p\oplus((k-j)\bmod2)=1$. It replaces that part by $j-1$ and multiplies by the multiplicity of $j$. The final quota of the deleted actor need not be part of the key.

A key is *live* if some assignment of its parts to actual actors occurs along some complete successful history. Let $M(L)$ be the maximum number of distinct live keys in one instance of length $L$. With natural logarithms,

$$
\log M(L)=\left(\frac{2\pi}{\sqrt3}+o(1)\right)\sqrt L.
$$

The same leading constant holds for the worst number of distinct keys visited by exhaustive grouped predecessor memoization, including failed children. This is a bound on this recurrence. It places no lower bound on arbitrary algorithms for a single scalar.

## A polynomial preflight

Sort the quotas $Q$ decreasingly within each class. In each class, pad its partition $v$ with trailing zeroes and sort it the same way. A matching exists precisely when $v_i\le Q_i$ at every row. Indeed any part $u$ requires at least as many capacities $\ge u$ as there are parts $\ge u$. The sorted assignment realizes all these constraints simultaneously.

At depth $k$ an actor of class $p$ and current count $u$ has guard $p\oplus(k\bmod2)\oplus(u\bmod2)$. Some assignment allows an enabled actor to have spare quota iff the sorted assignment does. If a part of size $u$ has spare capacity in any assignment, there are strictly more capacities $>u$ than parts $>u$ in its class. The first copy of $u$ in sorted order therefore has spare capacity and the same guard. This also covers $u=0$.

For completeness the alternating-stream criterion has a short proof. Each actor requests alternating colours of paid slots. Initially positive actors start at even depth and negative actors at odd depth. A family of streams fills an alternating clock iff the total numbers of each colour match the clock and a first colour is available unless empty. If an opposite stream exists, any matching payment leaves the next colour available. Otherwise take a matching stream with a second payment if one exists. If all streams are matching singletons, balance permits only one. Subtracting the chosen slot preserves balance. Induct on length.

Check the criterion once for the full quotas, returning zero live keys if it fails. Apply it to the sorted profile and to its remainder. For the prefix the colour excess must be

$$
\sum_i(2P_i-1)(v_i\bmod2)=r,\qquad r=k\bmod2.
$$

A nonempty prefix needs an initially positive actor with a nonzero part. Full balance minus prefix balance already gives suffix balance. The remaining condition is that a nonempty suffix has an enabled spare, tested exactly as above. The same sorted assignment realizes the prefix and suffix simultaneously. Moreover the recursive deletion path along any such completed history reaches this key after reversing its suffix. Conversely every reachable positive-mass node in the predecessor recursion is live. To see this, assign each deletion to any actor with the indicated class and current count, then prepend a legal realization of the resulting labelled counts. Only immediately failed children need separate accounting.

The [preflight](preflight.py) counts all such pairs without listing them. For each proposed $r$ scan the two sorted quota arrays in turn, recording the previous part of the current class, the signed excess so far and four Boolean flags. These flags record any nonzero part, any used initially positive actor, any spare and any enabled spare. At a new row choose $0\le v\le Q_i$ weakly below the previous part. A descending suffix sum over previous parts performs every such transition at once for each excess and flag combination. Reset the order constraint between classes. Keep excess $r$ at the end. That equality itself enforces the proposed parity. Filter by the two first-hit tests. Every pair follows exactly one chain of row choices.

After sorting, this uses $O(1+n(L+n))$ integer additions since the excess lies in $[-n,n]$ and the sum of previous part bounds across rows is at most $2L$. Counters need $O(1+\sqrt L)$ bits by the partition bound below, also for partially filled rows with trailing zeroes. The Python implementation uses hashed counters. Dense arrays suffice for deterministic bounds. This prices logical live keys, excluding any failed calls, control overhead or scalar count bit widths. For the original four actors it returns 18 live keys. For 16 actors with quotas $2,4,\ldots,16$ in each class it returns 19,734,134,136. Direct labelled prefix and suffix searches agree on 10,885 small banks.

## Upper bound

Let $p(s)$ count ordinary partitions of $s$ and $p_2(s)$ ordered pairs of total weight $s$. For every $t>0$,

$$
\sum_{s=0}^L p_2(s)\le
 e^{tL}\prod_{j\ge1}(1-e^{-tj})^{-2}.
$$

The logarithm of the product is $2\sum_{h\ge1}1/(h(e^{th}-1))\le\pi^2/(3t)$, using $e^u-1\ge u$ and the Basel sum. Taking $t=\pi/\sqrt{3L}$ for $L>0$ gives the upper constant. Even an immediately failed deletion is still a pair of partitions of weight at most $L$. The empty input has one key.

## Matching exponent inside a single feasible bank

The only asymptotic input needed is the ordinary [Hardy–Ramanujan partition formula](https://doi.org/10.1112/plms/s2-17.1.75),

$$
p(s)\sim \frac{\exp(\pi\sqrt{2s/3})}{4s\sqrt3}.
$$

Take large $s$. Discard partitions of $s$ having more than $D=\lceil10\sqrt s\log s\rceil$ parts or largest part exceeding $D$. There are at most $2s p(s-D)$ discarded. For a fixed large part, remove it and bound the remaining partitions by monotonicity. Conjugate diagrams to handle the other tail. This is $o(p(s))$ since $\sqrt s-\sqrt{s-D}\ge D/(2\sqrt s)$ and the prefactors have bounded ratio.

Choose an even integer $d\sim\sqrt s/(\log s)^2$. Cover each retained Ferrers diagram by every cell of an aligned square grid of side $d$ intersecting it in positive area. The result is a larger Ferrers diagram with even row lengths. Rounding first the lengths up to multiples of $d$ adds at most $dD$ squares. Then round the column heights of this enlarged diagram up to multiples of $d$, adding at most $d(D+d)$. Thus each envelope has area

$$
s\le U\le s+2dD+d^2=s+(20+o(1))s/\log s.
$$

At grid scale each envelope fits in a square of side $\lceil D/d\rceil$. A monotone boundary path specifies it in at most $2\lceil D/d\rceil=O((\log s)^3)$ bits. Split the retained partitions by common envelope and number of odd parts. There are only $\exp(o(\sqrt s))$ groups even after including the at most $s+1$ odd-part counts. One group therefore contains at least $\exp((\pi\sqrt{2/3}-o(1))\sqrt s)$ partitions.

For **each** sufficiently large desired $L$, use $s=\lfloor L/2-40L/\log L\rfloor$. Choose the common envelope just obtained as the quota list in both classes and add one initially positive actor of quota $L-2U$. The area bound makes this spare quota positive, of parity $L\bmod2$. The full profile is balanced. Choose two partitions independently from the common group and give each to its class inside the envelope, with zero payments on the spare. The resulting prefix has length $2s$, equal numbers of odd parts in both classes and an initial positive hit. It is attainable. The spare is enabled at the even boundary, so the balanced remainder is attainable too. Distinct pairs give distinct live keys at this one depth. Both classes grow, since an envelope covering $s$ cells of width at most $D+d$ requires at least $s/(D+d)$ rows.

Squaring the common group size and using $s\sim L/2$ gives the lower constant $2\pi/\sqrt3$. The same argument forces that many distinct live keys even in one layer of the exhaustive recurrence. No assumption of equiprobable histories, implicit actor identity, or an invocation rule enters the proof.

## Recheck

~~~sh
python3 -B preflight.py | diff - preflight.log
~~~
