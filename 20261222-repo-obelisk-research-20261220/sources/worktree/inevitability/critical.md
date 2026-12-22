# The invariant in binary form

Take exactly the same incidence matrix $H$ as in the [three-message proof](README.md), but do arithmetic modulo two. A binary solution marks either zero or two inputs in every triple. How many such solutions must be superimposed before **every input** has been marked at least once?

Let $U=\ker_{\mathbb F_2} H$ and let $d(H)$ be that minimum, or infinity if some input can never be marked. Equivalently find the lowest-dimensional subspace of $U$ on which no coordinate vanishes identically. Taking spans preserves the union of supports, so the two definitions agree. This is the **critical exponent** of the binary code in the full-support problem, with infinity allowed for unused coordinates. See [Johnsen, Shiromoto and Verdure](https://arxiv.org/pdf/1505.05628#page=2) for the coding-theory formulation of the critical theorem.

For the connected three-port experiment there is an exact equality of decision problems.
$$
\boxed{K=3\quad\Longleftrightarrow\quad d(H)=2.}
$$

The real kernel decides the binary **message** question. The binary kernel covering number decides the third message. These fields play different roles. Throughout this note, $d(H)$ counts parity solutions.

## Why the four-label pairings appear

One covering solution is impossible. A vector of all ones fails every triple equation modulo two. Take two solutions $u,v$ covering every input. At each input $x$ write the pair $(u_x,v_x)$. Exactly three values are available.

| Pair | Translation on the four words $00,01,10,11$ | A possible phase label |
|---|---|---|
| 10 | exchange 00 with 10 and 01 with 11 | $1$ |
| 01 | exchange 00 with 01 and 10 with 11 | $\omega$ |
| 11 | exchange 00 with 11 and 01 with 10 | $\omega^2$ |

These are precisely the three perfect pairings on four objects. A triple of nonzero pairs adds to zero exactly when they are all distinct. Equivalently the three pairing operations composed on that row give the identity. If two coincide they cancel and the third moves every word. Conversely any use of the three labels once per row gives two covering binary solutions by reading the two bits. [Pairs.lean](Pairs.lean) checks the translations, row identities and arbitrary-family equivalence. The combined [phase_iff_two_markings theorem](Phase.lean#L112) takes the unit complex equations all the way to two binary vectors and back.

The table is a bijection on the three labels. It does not identify group multiplication of complex cube roots with composition of the pairings, which have order two. Choosing a different basis of the covering plane permutes the three labels. All six permutations occur since the first nonzero vector has three possible images and a second independent one has two. Thus a two-dimensional covering subspace is exactly **one solution up to global color names**.

The recent [four-label calculation](/Users/will/.codex/visualizations/2026/12/11/01a266e7-3e80-7882-aeef-aa69f9fac4bc/pair-geometry/Four-label-geometry.md) uses the same three pairings for three balanced contrasts. The identity above needs no gain, metric, boost or dynamics. The additional premise here is the specified collection of triples and the demand that each composition close without any input receiving the identity.

## The precise obstruction to erasing a distinction

A working three-message code supplies one covering plane $D\subseteq U$. Two named inputs $r,s$ have equal phase exactly when the coordinate maps $w\mapsto w_r$ and $w\mapsto w_s$ agree on $D$. In particular
$$
L_{rs}=1\ \text{in every successful code}
\quad\Longleftrightarrow\quad
w_r=w_s\ \text{on the span of all covering planes}.
$$
Indeed a linear functional vanishes on a family of subspaces precisely when it vanishes on their span. This statement is about the projected equality question. To predict arbitrary future joint tests retain the set of restricted patterns, as proved in [One final connection](boundary.md).

**Assume $\mathrm P=\mathrm{NP}$.** Start with an empty basis. Ask whether two binary kernel vectors cover every input and at least one lies outside the span already found. Membership in a specified span is decidable by elimination, so a yes answer has a polynomially checkable witness. Recover it bit by bit, enlarge the basis and repeat. At most $\dim U$ successful rounds are needed. When the search fails, the basis spans exactly the sum of the covering planes. Row reduce it for a canonical representation. Compare its columns to recover **every inevitable pairwise equality at once**. If any particular equality can fail, a saved generating pair already witnesses the failure.

Conversely, a polynomial procedure for that span, even given an initial covering pair, answers the one-edge reduction. So computing this subspace in polynomial time is equivalent to $\mathrm P=\mathrm{NP}$. Ordinary elimination computes $U$ with no such hypothesis. Replacing the span of covering planes by the full kernel is invalid. In the graph construction, vertex bits can be freely assigned in a single kernel vector, with each private edge bit then forced. Two vertices may nevertheless agree in every covering plane. The graph $K_4$ with one edge deleted forces its two nonadjacent vertices to coincide in every three-coloring.

## An exact hierarchy for graphs

In the graph construction each edge $xy$ has its private third label. With $k$ binary solutions the vertex values are $k$-bit words. The word on $\xi_{xy}$ is forced to be their bitwise sum. Coverage requires a nonzero word at every vertex and a nonzero sum on every edge. This is precisely a proper coloring by at most $2^k-1$ colors. Thus, for chromatic number $\chi(G)$,
$$
d(H_G)=\left\lceil\log_2(\chi(G)+1)\right\rceil .
$$

For general incidence systems, $d(H)$ is finite exactly when each coordinate is nonzero somewhere in $U$. If finite, a basis of $U$ suffices. The minimum and a realizing set can be found in polynomial time under $\mathrm P=\mathrm{NP}$ by testing successively larger numbers of vectors and recovering witnesses. Already the threshold two in the graph family implies the reverse direction.

## What differs between the prism and Petersen

Write $U_S=\{w\in U:w_x=0\text{ for every }x\in S\}$ for $S$ a subset of the input labels $X$. Form the polynomial
$$
P_H(q)=\sum_{S\subseteq X}(-1)^{|S|}q^{\dim U_S}.
$$

By inclusion and exclusion, $P_H(2^k)$ counts ordered covering $k$-tuples of kernel vectors. Indeed $(2^k)^{\dim U_S}$ tuples miss all coordinates of $S$. Hence $P_H(4)>0$ is precisely the third-message test. For a graph with private edge labels this counts proper colorings at $2^k-1$ colors. For the two cubic examples the incidence convention instead puts a label on each edge and a triple at each vertex.

The [binary replay](binary.log) enumerates the 64 vectors of each code, all coordinate subsets, all ordered tuples through length three and the minimum covers. Both codes have dimension six over the binary field and both have real incidence nullity five.

| Quantity | Prism | Petersen |
|---|---:|---:|
| $P_H(2)$ | 0 | 0 |
| $P_H(4)$ | **30** | **0** |
| $P_H(8)$ | 29,610 | 28,560 |
| Covering planes | 5 | 0 |
| Minimum number of binary solutions | 2 | 3 |

Their polynomials differ by just
$$
P_{\rm prism}(q)-P_{\rm Petersen}(q)=5(q-1)(q-2)(q-3).
$$
Thirty ordered pairs give ten solutions once the first phase is fixed, or five after also identifying conjugates. This agrees with the independent complex-equation search. The conditional algorithm uses only existence and witness questions. No efficient exact counting algorithm is asserted.
