# A calibrated switch inside one positive bank

All vectors here are binary. Number coordinates from zero, with bit 0 worth one. Use $B$ both for the alternating pairing and its matrix with rows
$$
 (34,29,10,6,2,1).
$$
It is nonsingular, with inverse columns $(32,16,24,20,46,17)$. The reference axes are coordinates, not six assumed positive actors. Choose the first row of the following table as the six seed Ports. Allow the positive production of $x+y$ when $B(x,y)=1$. Hold fixed the resulting bank K of 36 profiles. An admissible resident list has entries in K and generates K by these same productions. We explicitly allow dependent sites when measuring the extra cost of a spurious tensor. If an elementary list must be a basis, discard those lists.

| List | Residents | Selector | $M_5(8)$ | $M_5^2(8)$ |
|---|---|---|---|---|
| Red | 38,37,35,8,16,7 | 100 | 0 | 0 |
| Green | 42,41,4,35,16,11 | 010 | 34 | 34 |
| Blue | 50,49,4,8,35,19 | 001 | 0 | 0 |
| Triple | 7,11,19,35,37,38,41,42,49,50 | 111 | 34 | 0 |

These are masks, so for example 5 means $e_0+e_2$. The words Red, Green and Blue name mathematical alternatives. The measurements below have no access to their names.

## What is released

For a fixed list F let $T_vx=x+B(v,x)v$ and $L=\sum_v(T_v-I)=FF^tB$. In all four cases $FF^t=I$. The first three bases replace the four axes of $\{0,1,5,j\}$ by their complements in that subset, for $j=2,3,4$. The ten-site set is their symmetric difference. Thus it also has the same L. For normalized inputs $x,y$ launch $B^{-1}x,B^{-1}y$. The [same-resident operation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md#L40-L69) gives
$$
 M_x y=\sum_{v\in F}(v\cdot x)(v\cdot y)v,\qquad C(x,y,z)=z\cdot M_xy .
$$
The four lists have odd columns, so $M_{\mathbf1}=I$. Calibration $M_xx=x$ follows from $FF^t=I$. The full aggregate cannot distinguish them.

**The local specification.** Use the [packet calibration and unit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md#L5-L36) with symmetric cubic and identity metric. On increasing triples from indices 0 through 4 require seven zeros, leaving only
$$
 s_j=C(e_0,e_1,e_j),\quad j=2,3,4,\qquad s_2+s_3+s_4=1.
$$
The sum is binary. This last reading is one query with the third leg 28. These are explicit constraints on allowed experiments, independent of any proposed solution. Calibration fixes repeated indices. The unit equation on two distinct axes determines all coefficients involving index 5 by summing the other possible third slots. There are exactly four tables. The four lists realize them by the four-site complement formula from [Aperture](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md#L15-L23) and XOR. There is another positive basis in K with the same aggregate. It fails the specification. No assumption of only three hidden bases is needed.

## Exact costs

Each one-hot table needs exactly six sites by aggregate rank and the construction. They are coordinatewise AND in their own bases. The fourth passes **all six basis reuse tests** and has a genuine same-resident expression. Yet it fails exactly the nine cross-pair tests between $A=\{0,1,5\}$ and $D=\{2,3,4\}$. The [two-extra-lane calculation](Panel.md) proves this and gives its unrestricted minimum of eight. The eight masks are $4,8,16,28,31,61,62,35$. Four are outside K.

**The exact positive minimum is ten.** For each permitted mask v form a column indexed by the 41 nonempty coordinate subsets of size at most three. Its entry at S is one iff $S\subseteq\operatorname{supp}v$. These are exactly the repeated and distinct coefficient tests. The 36 columns have binary rank 35 and their sole nonzero dependence uses every column. The [short certificate computation](check.py) processes masks in increasing order, XORing columns having the same highest bit and carrying their index sets. One obtains 35 different leading bits and one zero carrying all 36 indices. Thus every representation reduced modulo pairs is either the indicated ten-set or its 26-element complement. Repetitions can only increase length. The ten-set generates K by the same closure calculation as the three bases. The positive lower bound uses only membership. All values including K and the fourth basis are in [evidence](evidence.json).

Individually even the six complete basis slices of the spurious product extend to unrestricted six-site bases, one unique extension per slice. The extensions disagree. The three slices indexed by A have no such extension inside K. This last distinction matters when speaking of individual affordability. The network below uses the three positive one-hot alternatives as local optima and the fourth as a strictly more expensive relaxation.

## Why this tests reuse

The [packet argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md#L7-L24) is valid for the actual calibrated bilinear map. Polarizing $M_x^2=M_x$ yields commutation, and commutativity of the product turns this into associativity. Conversely commuting calibrated slices give a Boolean algebra. Its minimal nonzero elements form the unique unordered orthonormal basis by invariance and nondegeneracy. This agrees with [Papers C](https://github.com/WILLxORxBILLY/obelisk-everything/blob/265ac7c05647dfdaae099f3392d61e5b526359ca/new/correspondences/02/Sites.md#L12-L28). Thus a single stable list of real contributors in the stipulated algebraic model can pass basis tests while failing reusable elementary selection. The counterexample needs dependence. With exactly six sites and full rank the frame conclusion already follows by inversion.
