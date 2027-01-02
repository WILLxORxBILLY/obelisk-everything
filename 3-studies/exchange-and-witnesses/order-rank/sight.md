# What two invisible controls can reveal

On sixteen addresses, two complementary Lagrangian stocks of references can each rearrange addresses without changing **any** of their own internal comparison bits. Alternate those rearrangements and read one fixed bit. With zero, one, two and three layers the observation ranks are respectively **2, 5, 13 and 15**. The last rank recovers every balanced-cut response. No number of layers exchanges just one pair of addresses.

## The experiment

Let \(W\) be a binary vector space of even dimension \(d\ge2\), with a nondegenerate alternating bilinear comparison \(B\). Put \(n=2^d\). Choose two proper subspaces \(U,V<W\), called stocks. Inside a stock use one address input, constants in that stock, joins (addition), reuse, and flips
\[
 \tau_v(y)=y+B(y,v)v.
\]
Either argument can be computed. A **layer** is any permutation expressible with one stock which leaves all that stock's internal comparisons unchanged. Only the resulting address goes to the next layer. Pooling the stocks inside an expression or passing auxiliary wires between them would change the experiment.

One query is a word of layers followed by a single fixed reading \(x\mapsto B(x,w)\) with \(0\ne w\in U\cup V\). Each such cut is balanced. Write \(L_j\) for the binary span of the cuts at depth **at most** \(j\), including the constant one. A rank is the dimension of this span. Linear combinations are taken *after* querying. We do not assume a device that can compute arbitrary combinations of the readings for free.

For a partition with block \(P_x\) containing \(x\), the reply to a cut \(c\) is the vector with entries
\[
 R_P(c)(x)=\sum_{y\in P_x}(c(x)+c(y)).
\]
This map is linear in \(c\) and kills the constant. Since balanced cuts have even weight, the largest possible rank is \(n-1\). At that rank every balanced-cut reply follows. For partitions into at most two blocks, with at least one nonconstant query available, the exact number per attainable reply list is
\[
 2^{n-1-\dim L_j}.
\]
Indeed, two binary labelings differing by \(z\) have reply difference \(\langle z,c\rangle\mathbf1+\langle z,\mathbf1\rangle c\), by summing the label differences across a half of even size. The invisible differences therefore form \(L_j^\perp\) for the ordinary dot product. Quotient by complementation. If both stocks are zero there is no query and every binary partition remains possible.

## The Invisible Layer Theorem

Write \(A=U^\perp\), \(R=U\cap A\). A layer of stock \(U\) is **exactly** an independently chosen translation by an element of \(R\) on each coset of \(A\).

**Proof.** Put \(\lambda=B(x,\cdot)|_U\). Its fibers are the cosets of \(A\). Every wire has the form \(p(\lambda)x+F(\lambda)\) with \(F\) valued in \(U\). Comparing it with \(q(\lambda)x+G(\lambda)\) gives
\[
 p\lambda(G)+q\lambda(F)+B(F,G).
\]
Thus the form is preserved by flips and joins, and every internal comparison depends only on \(\lambda\). Injectivity forces the final \(p=1\) on every fiber since \(A\ne0\). Preserving the comparisons with constants forces \(F\in A\), hence \(F\in R\).

For the converse put \(J_v(y)=\tau_v(y)+y\). The identity \(J_{p x}(u)=p\lambda(u)x\) for \(u\in U\) builds a mask times \(x\) by successive binary factors, using joins to complement each factor if needed. For any nonzero label \(\mu\), take the mask \([\lambda=\mu]\). Applying \(J_u\) to the masked input yields \([\lambda=\mu]\mu(u)u\). The vectors with \(\mu(u)=1\) span \(U\), since differences with any one of them give the kernel of \(\mu\). Hence any translation vector can be added on this fiber. First add the desired zero-fiber translation globally, then correct all the other fibers. Offsets in \(R\) preserve \(\lambda\), and each such map is its own inverse. This construction has no length bound.

## The Two-Stock Theorem

For stock \(V\) put \(C=V^\perp\), \(S=V\cap C\). Work on
\[
 K=A\cap C,\qquad X=W/K,\qquad h=\dim X.
\]
Bars mean images in \(X\). Put \(a=\dim\bar A\), \(b=\dim\bar C\), \(r=\dim\bar R\), \(s=\dim\bar S\). Then \(\bar A\cap\bar C=0\). Call a stock active if its radical has nonzero image in \(X\).

**The ranks stabilize by depth two.** The initial rank is \(h+1\). All later ranks are given below.

| Active stocks | Depth one | Every depth from two on |
|---|---:|---:|
| Neither | \(h+1\) | \(h+1\) |
| Only \(U\) | \(2^{h-a}+a\) | \(2^{h-a}+a\) |
| Only \(V\) | \(2^{h-b}+b\) | \(2^{h-b}+b\) |
| Both | \(2^{h-a}+2^{h-b}-2^{h-a-b}\) | \(2^h-2^{h-r-s}\) |

When both are active, the final span consists of **all** functions on \(X\) having even sum on each coset of \(E=\bar R\oplus\bar S\), pulled back to \(W\).

**Proof.** All layers commute with translation by \(K\), all readings factor through \(X\), and \(U+V=K^\perp\). Thus the starting span consists of the affine functions on \(X\). An inactive stock acts trivially there.

If \(U\) is active choose \(u\in R\setminus K\). Some \(v\in V\) detects it because \(u\notin C\). Apply a translation by \(u\) on a single \(A\)-coset. The difference of the readings against \(v\) before and after this layer is exactly that coset's indicator. Conversely any one \(U\)-layer changes a linear reading by a function constant on \(\bar A\)-cosets. If only \(U\) is active these functions stay unchanged by every subsequent pullback. They have dimension \(2^{h-a}\), and the affine functions add \(a\) more dimensions by restriction to \(\bar A\). The other case follows by symmetry.

With both active, the depth-one span is the sum of the two coset-constant function spaces. They already contain the original probes, and their intersection consists of functions constant on \(\bar A+\bar C\) cosets. This gives the first rank.

For any \(x\in X\), start with the indicator of \(x+\bar A\). Pull it back through a \(V\)-layer translating \(x+\bar C\) by \(0\ne t\in\bar S\), and add the old indicator. The two cosets met only at \(x\), so the result is the pair indicator on \(x,x+t\). This costs at most two layers per original query. Interchanging the stocks gives the analogous pairs along \(\bar R\). These edges connect each \(E\)-coset, and summing a path gives its endpoint pair. Thus all even functions on each coset are obtained. Conversely every layer preserves each such coset. Affine functions sum to zero on it since \(r+s\ge2\). This proves the upper bound for words of any length and gives the final rank.

With both active the depth-one rank divided by \(2^h\) is at most \(3/4\), and the final fraction at least \(3/4\). Equality between ranks holds precisely when \(a=b=1\).

## The Complementary Stocks Theorem

Suppose \(d=2k\ge4\). Full rank \(n-1\) is possible **if and only if** \(U,V\) are complementary Lagrangians, meaning
\[
 U=U^\perp,\quad V=V^\perp,\quad W=U\oplus V.
\]
It then requires exactly two layers with both stocks' readings available.

**Proof.** A nonzero \(K\) bounds the rank by \(n/2\). With \(K=0\), zero active stocks give only \(d+1\), and one gives at most \(2^{d-1}+1\) since \(2^{d-a}+a\) decreases weakly for \(1\le a\le d\). With both active, full rank requires \(R+S=W\). Each radical is isotropic, hence has dimension at most \(k\). Both must have dimension \(k\), forcing \(R=R^\perp\) and \(R\subseteq U\subseteq R^\perp\), and likewise for \(S,V\). Conversely complementarity gives \(K=0\) and \(r=s=a=b=k\), so the ranks follow directly. For \(d=2\) any two distinct lines already give full rank at depth zero.

## The Single Probe Theorem

Keep complementary stocks and \(k\ge2\). Write \(x=(a,b)\in U\oplus V\), put \(m=2^k\) and retain just one fixed probe \(\ell(x)=B(b,w)\), \(0\ne w\in U\). The layers are exactly
\[
 H_f(a,b)=(a+f(b),b),\qquad G_g(a,b)=(a,b+g(a)),
\]
for arbitrary functions \(f:V\to U\), \(g:U\to V\). The ranks at depths zero through three are
\[
 \boxed{2,\quad m+1,\quad m^2-m+1,\quad m^2-1.}
\]
At depth two the remaining binary ambiguity is \(2^{m-2}\) partitions per reply list.

**Proof.** Depth one gives \(\ell\) plus the space of all functions of \(a\), since \(B(g(a),w)\) can be chosen arbitrarily. At depth two every cut has form \(\ell(b)+p(a+f(b))\), allowing zero functions. Consequently all row sums over \(a\) at fixed \(b\) are equal. This gives \(m-1\) independent constraints. Starting with \([a=a_0]\) in the depth-one span, pull back by a translation confined to one row and add the original. This gives every pair in that row, hence the entire space with zero row sums. The original indicator itself has row sums all one, giving the extra dimension.

A third layer of type \(G\) can translate just one endpoint of a row pair in the \(b\) direction. Adding the old pair gives any desired column pair. Row and column pairs connect the grid, giving full rank. Each pullback of a linear combination means prefixing the same layer to each actual query in it.

## The Restricted Flip Theorem

Still with complementary Lagrangians and \(k\ge2\), count a flip once if its direction depends on its layer input. Joins and fixed directions cost zero. **Full rank requires exactly \(d-2\) variable flips per query in the worst case**, even allowing arbitrarily many queries and layers. This minimum and the minimum layer depths hold simultaneously, with either both stocks' probes or one fixed probe.

**Lower bound.** Within one isotropic stock condition on the earlier variable flips' control bits. On that branch a wire has form \(p x+F(\lambda)\) where \(p\) is constant and both \(F\) and \(\lambda(F)\) are affine in \(\lambda\). This holds for the input and constants and is closed under joins. A fixed pulse adds \(p\lambda(u)u\), whose pairing with \(x\) is \(p\lambda(u)^2=p\lambda(u)\). Every fixed direction lies in the stock, as seen by evaluating the direction at input zero. The next variable flip tests
\[
 p\lambda(G)+q\lambda(F),
\]
an affine bit because the stock is isotropic. Once that bit is specified the update is a join or no change. Thus on any branch the next layer also starts with an address affine in the original input. Across all layers, a path of at most \(t\) such tests has indicator of degree at most \(t\), the product of its affine matching bits. The output on that path is affine. Summing over paths bounds the Boolean degree by \(t+1\). Full rank includes the pair indicator \(x_1\cdots x_{d-1}\), of degree \(d-1\) in binary coordinates, by uniqueness of multilinear Boolean polynomials. Hence \(t\ge d-2\).

**Construction.** On a nonzero row \(b_0\), choose \(u\in U\) with \(B(b_0,u)=1\). A translation by \(u\) on precisely this row costs \(k-1\) variable flips. Complete \(u\) to a basis of \(U\). Starting with \(x\), multiply the current mask times \(x\) by each of the other \(k-1\) matching bits using \(J_{p x}(u_i)\), joining back \(p x\) when a zero is required. Finally \(J_u(p x)\) adds the last factor \(B(b,u)\) and puts the result on \(u\). Join it to the original address. The dual construction works on nonzero columns.

For each \(a_0\ne0\), choose \(v\in V\) with \(B(a_0,v)=B(w,v)=1\). The equations coincide if \(a_0=w\), and otherwise are independent by the perfect pairing. The dual column translation by \(v\) changes \(\ell\) by \([a=a_0]\). This gives all column indicators in the span, including \(a_0=0\) by complementation and sums. Prefixing a row translation and taking a difference gives row pairs at total cost \(2(k-1)\). For each nonzero row, the allowed \(u\)'s span \(U\) because the differences of vectors pairing to one fill the kernel. Hence paths give every row pair there. To isolate a pair on row zero, add its copies on all nonzero rows to the sum of the two corresponding column indicators.

With both probes, the dual argument gives all column pairs at the same cost and depth two. With a single probe, use one further **fixed** flip
\[
 (a,b)\longmapsto(a,b+B(a,v)v).
\]
For any \(0\ne v\in V\) choose a row pair of difference \(u\) with \(B(u,v)=1\). Its pullback is a pair of difference \((u,v)\). Varying the starting row places either endpoint as desired. Adding a row pair removes the \(u\) displacement and gives the desired column pair. This third layer uses no variable flips. All costs count actual balanced queries before linear postprocessing.

## The Query Basis Theorem

In the complementary case with \(k\ge2\), exactly \(n-2\) actual cuts suffice and are necessary for full observation. Count layers afresh for each cut and add their depths. The least total is
\[
 \begin{array}{c|c|c}
 \text{available probes} & \text{cuts at depths }0,1,2,3 & \text{total layers} \\
 \hline
 U\cup V & d,\ 2m-d-2,\ n-2m,\ 0 & 2n-2m-d-2 \\
 \text{one fixed probe} & 1,\ m-1,\ n-2m,\ m-2 & 2n-7
 \end{array}
\]
Both schedules obey the \(d-2\) variable-flip limit per query.

**Proof.** Start with the free constant and extend a basis with actual cuts in increasing order of depth. The preceding constructions attain the full ranks at every depth within the flip limit. In particular the two directions of the restricted construction span all row and column indicators by depth one, giving rank \(2m-1\) with both stocks. Taking successive rank increments gives the schedules.

On any successful transcript the selected cuts and the constant must span dimension \(n-1\), or two binary partitions could give precisely the same transcript. This holds even for adaptive queries since matching the answers along that transcript forces each next choice. Each cut adds at most one dimension. For every \(j\ge0\) at least \(n-1-\dim L_j\) queries must have depth greater than \(j\). Summing these lower bounds gives the stated totals.

## The Corner Theorem

For complementary stocks with \(k\ge2\), the generated permutation group is exactly \(\operatorname{Alt}(W)\). The least nonzero support through depth three is \(m\), and from depth four onward it is three.

**Proof.** A nontrivial single-row or single-column translation is a product of \(m/2\) disjoint swaps, an even number. Whole layers are products of these. In a word \(H G H'\) with nontrivial middle layer, at least \(m\) inputs change their \(b\) coordinate, unaffected by the outer row operations. Otherwise the word reduces to one row layer. The other order is symmetric, and adjacent layers of the same stock merge. A single row attains \(m\).

A row translation and a column translation through the same corner have supports meeting only there. In their four-layer commutator, all transpositions cancel except the two through the corner, whose alternating product gives a 3-cycle. Every right-angled triple of grid points occurs. To see these generate all 3-cycles, fix the origin. Join two other points when together with the origin they form such a triple. The two punctured axes form a complete bipartite subgraph, and every off-axis point is joined to its projection on an axis. The graph is connected. Conjugating \((0,j,l)\) by \((0,i,j)\) gives \((i,0,l)\), so paths give every 3-cycle through the origin. Products give the remaining 3-cycles, which generate the alternating group. Thus no isolated swap is possible at any depth. Every balanced cut is nevertheless reachable from one fixed cut, since an odd permutation mapping one half to another can have its parity corrected inside the target half.

## Exact replay

Run `python3 -B sight.py` with Python 3.9 or later. The [checker and compiler](sight.py) enumerates every ordered pair of proper stocks in dimensions two and four, grows the cut span by single-fiber differences, and checks stabilization. It compiles the restricted shifts from joins and pulses in dimensions four, six and eight and checks ranks using balanced cuts. It also checks every corner commutator in these dimensions. In dimension four it enumerates the balanced orbit and tests the support bound through depth three by conjugating the outer layers together. The [recorded output](sight.log) gives the counts. These are finite checks of the arguments above.
