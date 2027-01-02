# 28.11 · A second classical register is necessary

For **one write** with arbitrary legal shared turns and the three stop choices in 28.10, at the BM-010 design the sharp persistent prices are

| Commands before the terminal read | Quantum | Mixed classical | Point classical |
|---|---:|---:|---:|
| Closed, panel only | 120 | 256 | 256 |
| Closed, add the BM options $I,A,B$ | 120 | **512** | **768** |
| Open after choosing a BM gate, any length | 120 | 256 | 256 |

Initial state type is priced separately from terminal randomization. The first row is Integration 29.2. In the third row, use grade $x$ itself up to the switch. Implement each signed axis permutation by a bijection of grades (64 grades per label). With the open update, mix that permutation with its negated-label variant at probabilities $(1\pm a)/2$. The terminal means are $\lambda u(x)$. For the point-seed second row, the identity, A and B images of 256 different points each are pairwise disjoint since their response vectors have distinct lengths. Three banks suffice by exchanging the identity bank with the requested bank and storing its decoded values there.

**Hard case.** Keep every permutation and allow an arbitrary initial distribution on $M<512$ points. Put $N=256,c=1/225$. For each grade $x$ fix one legal write and let its probability at point $p$ be $w_{xp}$. Each row is a permutation of one seed. A point reachable with positive weight must answer its own return test certainly. Thus the $w_x$ mass meeting another grade's support is at most $c$. If all atoms were at most $c$, with $d_p$ the number of positive entries in a column,
$$
 N(1+255c)\ \ge\ \sum_p d_p\sum_x w_{xp}
 \ \ge\ \frac{N^2}{Mc}
$$
by Cauchy, impossible. An atom heavier than $c$ needs an exclusive point for every grade. There is therefore exactly one such seed atom. Write its mass $1-\tau$.

<!-- page -->

## 28.12 · The 40,320-triple obstruction

Let $L(p)$ be the set of nonzero even grades reaching $p$ by **any** write and sequence of legal turns before switching. A turn maps these sets exactly to their translates under that turn. For the reverse inclusion, a finite permutation's inverse is a positive power, and the grade action is an involution. Thus the multiset of lists is invariant. No assumption that the device implements the orthogonal group as a representation is needed. At least 256 points, those carrying the heavy atom in the diagnostic rows, have list size at most one.

If a list of size $2\le d\le13$ occurs, its orbit has size $t\le255$. The 135 possible grades, 4,725 unordered silent pairs and 4,320 positive pairs form individual orbits by 28.7. If $i$ is the number of silent pairs in that list, double counting over its orbit gives
$$
 135\mid td,\quad 4725\mid ti,\quad 4320\mid t\left(\binom d2-i\right).
$$
The only integer survivors $(t,d,i)$ are $(120,9,0),(240,9,0)$. But all 84 triples of such a list would be pairwise positive. The pairwise positive triples form **one** orbit of length 40,320. Hence $40320\mid84t$, impossible. The [short exhaustive proof](checks/tri.py) generates this orbit from $(6,33,36)$ by the actual turns and compares it with all sorted triples. Pair counts alone would leave a hole.

There are at most $511-121=390$ points with a singleton even list, since the heavy atoms at zero and the odd grades have empty lists. By transitivity at most two such points per even grade exist, one occupied by its heavy atom. For any fixed even nonzero $x$, the lighter atoms on singleton lists therefore contribute at most $c$. Every other point of its support belongs to at least thirteen other even grades' certainty sets. Summing the corresponding 134 false-return bounds gives
$$
                  \tau\le c+134c/13=49/975 .
$$

<!-- page -->

## 28.13 · A sharp construction with a common seed

In the identity and A columns the two sets of 256 heavy points must intersect if $M<512$. At an intersection the heavy contribution to both probe means is exactly the same, so the target vectors differ in sup norm by at most $2\tau$. But $S_0$ permutes the axes, hence they differ by at least $\lambda(1-a)>98/975$ at the design. This proves the lower bound. The tail estimate is global because the same seed is permuted, although we only counted even grades. A weaker false-return request, fresh initialization on each label or a decoder told the gate name could invalidate the argument.

For the matching price use two 256-point banks with seed masses $p=1/(1+r),1-p$ on grade zero in each, where
$$
 r=\frac{b-\sqrt{b^2-(1-a^2)}}{1+a},\quad
 v=\frac{\lambda(1+a)}{2p},\qquad
 w=\frac{\lambda(1-a)}{2(1-p)} .
$$
Use XOR write in each bank and the genuine turns. Ignore the bank for the panel law. The two means at identity are the vectors $vu$ in the first bank and $wu$ in the other. Gate A applies $S_0$ on labels in the first and $-S_0$ in the other. Gate B swaps banks and applies $S_1$ in both. Both are fixed permutations. The three coefficients are
$$
 pv+(1-p)w=\lambda,\quad pv-(1-p)w=\lambda a,\quad
 pw+(1-p)v=\lambda b
$$
by the quadratic for $r$. Here $0.207<r<0.209$, $0.53<v<0.54$, $0.34<w<0.36$. The proof applies throughout the region where $0<a,b<1$, $a\ne b$, the displayed roots are real with $r>0$, the two means are bounded, $\lambda\le7\sqrt2/15$ and $\lambda(1-a)>98/975$. No integrality of seed weights or early sign disclosure is assumed.
