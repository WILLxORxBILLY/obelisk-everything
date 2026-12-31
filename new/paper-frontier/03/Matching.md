# L3 · exact matching relaxation in all canonical strips

For the canonical pair of [Liu–Chen Thm 15](https://arxiv.org/pdf/2612.43367v2#page=10) write $p=(A^k,B)$ and $q=(C^k,D)$ using superscripts for repetition. Assume interior parameters, so $A>B>0,C>D>0$. Put

$$
M=kAC+BD,\quad d=(A-B)(C-D),\quad e=BD,\quad g=\min(d,e).
$$

**Derived formula.** For the matching capacity (13) in the paper, $W(0)=0$, $W(k+1)=1$ and

$$
W(j)=jM-(j-1)g\qquad(1\le j\le k).
$$

The surrogate is $W^*(j)=jM$ for that same range. Thus the actual output entropy obeys the explicit lower bound

$$
H(Z)\ge H\big(M,(M-g)^{k-1},1-kM+(k-1)g\big).
$$

**Proof.** Partition a selection into $j$ matchings by bipartite edge coloring. To see this, complete the two sides to a $j$-regular multigraph by pairing stubs and peel off perfect matchings by Hall. At most one matching uses the rare–rare corner. Its weight is at most $M$. A matching omitting that corner either uses both cross types, costing at least $d$ relative to $M$, or has weight at most $kAC$, costing at least $e$. For the first case there are at most $k-1$ heavy pairs. For the second, all its at most $k$ entries have weight at most $AC$.

If $d\le e$, color by the sum modulo $k+1$. The class containing the corner has weight $M$, every other class has weight $(k-1)AC+AD+BC=M-d$. Select the corner class and any $j-1$ others. If $e<d$, color just the heavy square by the sum modulo $k$, select $j$ classes and put the corner in one. This attains the bound at each capacity. The entropy conclusion follows by majorization as in [Lemma 7](https://arxiv.org/pdf/2612.43367v2#page=6).

**Sharpness and failure.** For $d\le e$ the cyclic table simultaneously attains all prefixes. It therefore minimizes entropy over **all output alphabets for these fixed laws**. For $e<d$ and $k\ge2$ no table attains the matching entropy. Equality would force at most $k+1$ output labels by strict Schur concavity, hence a Latin square. Its weights must be $M$ once and $M-d$ otherwise, so its second prefix is too small. The obstruction is compatibility across capacities. For $k=1$ there is no conflicting intermediate capacity.

In parameters $u,v$ the change occurs at $uv/k^2=(1-u)(1-v)/(k+1)^2$. This is a bound for fixed canonical inputs. It cannot replace [L1](Liu.md) when the optimization ranges over all inputs with given entropies. Conversely L1 does not give this explicit value. [Plate](latin.svg) and [interactive controls](lab.html) compare the cyclic output and both relaxations.
