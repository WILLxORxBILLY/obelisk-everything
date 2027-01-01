# Blueprint 31 · Hard exact counts with no saved draw

[Exact Python controls](count.py) · [Run log](replay.log). Run `python3 -B check.py` in this directory for all three studies. No installed packages, graph input, private labels or solver are required.

**Theorem.** Start the line at zero. The whole input is a chronological list of fresh unit-weight length-two prefix draws and single-coordinate equality taps. A draw at site $i$ XORs one of $00,10,11$ into $i,i+1$. Every tap must agree at the time it is made. Nothing in the list depends on earlier responses. Count the labelled draw strings surviving all taps.

This count is #P-complete under a **single-call polynomial-time metric reduction**, already in either of the following subclasses.

1. Between any two given tap segments on neighbouring sites there is **at most one draw**. Each segment is incident with at most three draws. The prescribed tap differences are just the parities of the numbers of incident draws starting at that site.
2. All tap targets are **zero**. Each adjacent pair of interacting segments has two consecutive identical commands, always with independent draws. Each segment is incident with at most six draws. In this case the all-empty history survives every request.

Section 6 attains both simplicity and zero targets simultaneously by a polynomial nonadaptive reduction. Section 7 proves exact count and mass are polynomial at degree at most two. Both classes allow unboundedly many sites and taps. A segment runs from just after the preceding tap at its site, or the initial state, through the next tap there. Witness bits encode each draw by 00, 01, 10 with 11 rejected. Every legal history has one witness. Checking the list is polynomial. The reduction below uses arbitrary signs **only in the proof and the output decoder**. Every physical command is a positive fresh draw or a persistent tap. This theorem has no implication of NP-hard support on this family. See also [the width-two support algorithm](../two/README.md).

## 1 · Attainable grid graphs

Let $G$ be any finite subgraph of the ordinary square grid. Write $N=|V(G)|$. Number its lattice points by
$$
 s=x-y-\min(x-y),\qquad t=x+y.
$$
At clock position $2t+2$ tap site $s$ for this point. For a grid edge between times $t,t+1$, schedule a block of $b$ fresh draws at $2t+1$ on the two adjacent sites, with $b=1$ or $2$. Sort ties by site. These clock positions are a way to **serialize** a prescribed input. No clock is inferred or read by the evaluator. Shift or omit empty time slots. The previous point on a given site is at least two time units earlier. Thus a point's tap difference sees exactly its incident edge blocks. Isolated points, missing edges and missing intermediate points cause no difficulty.

Complement the left bit of every local mask, leaving a menu $10,00,01$. Tap the cumulative XOR of the known left complements at that site to require even parity at every point after translation. For $b=2$ all such tap values are zero. For a bit $r$, the even indicator $[r=0]=(1+(-1)^r)/2$. Expanding these indicators with one binary index per grid point gives
$$
 2^N C(G)=\sum_{\sigma:V(G)\to\{0,1\}}\prod_{uv\in E(G)} M_{\sigma_u,\sigma_v},\qquad
 M_{ij}=(1+(-1)^i+(-1)^j)^b.
$$
The exponent here is **entrywise**. For $b=1$ use $(c,h)=(1,2)$ and for $b=2$ use $(5,4)$. Then
$$
 M=cI+B,\quad B=\begin{pmatrix} h&1\\1&-h\end{pmatrix},\quad B^2=dI,\qquad d=h^2+1.
$$
No matrix is supplied to the receiver. A chain of $L$ unit grid edges has effective interaction $M^L$ by summing its internal binary indices. This time the power is ordinary matrix multiplication. Extra adjacencies of a non-induced embedding cause no effects since the program never draws along those edges.

A useful simpler contrast permits unbounded parallel draws. Choose the same even $K>N$ at every edge and tap only zeros. The scaled total becomes $\sum_{S\subseteq V}3^{K e(S)}$ where $e(S)$ counts edges with both ends in $S$. The residue modulo $3^K$ is exactly the number of independent sets on this grid. The proof below removes this multiplicity and supplies its own circuit source.

## 2 · A planar source using four formal interactions

We reduce counting satisfying input assignments of an ordered acyclic Boolean circuit with one output. This is the standard complete witness-counting problem. A polynomial-time deterministic verifier can be unrolled by time and tape location into Boolean gates, with one input per witness bit. The internal gate values are determined. For variable witness lengths use a unique length and zero padding. Thus the same source covers the usual #P definition without any planarity theorem.

For now allow four edge classes in a **formal** planar tensor sum. A binary variable at each vertex is summed over, multiplying incident-edge entries. Set
$$
 E=I,\quad H=hI+B=\begin{pmatrix}2h&1\\1&0\end{pmatrix},
 \quad S=-I+B,\quad
 D=\begin{cases}-13I+3B & h=2,\\ -43I+7B & h=4.\end{cases}
$$
Use class order $E,H,D,S$. An $E$ edge identifies endpoint bits. Attach an $S$ edge to a fresh terminal and sum over the latter. Its two row sums are $h,-h$, so this supplies a negative sign on one, with common scalar $h$. A dangling $D$ similarly gives $-2h,-(2h)^2$. Put one at each endpoint of an $H$ edge. Summing over both leaves gives
$$
 (2h)^3\begin{pmatrix}1&1\\1&0\end{pmatrix}.
$$
This forbids the double-one pair. All indicated scalars are known. Split any high-degree bit into a tree of copies joined by $E$, preserving cyclic order in a small disk. Assign one attachment per leaf. There is exactly one extension per bit and degree at most three suffices.

In the following paragraph an ordinary edge means the forbidden-pair interaction after dividing by its known scalar. A negative internal vertex uses the sign leaf after dividing by its scalar. Connect a negative bit to several ordinary bits. Summing the negative bit contributes zero when all its neighbours are zero (two terms cancel), and one otherwise (only zero is legal). In particular a negative leaf pins its neighbour to one. A negative auxiliary joined to $a,z$, plus the edge $az$, enforces $z=\neg a$. For $z=\operatorname{NOR}(a,b)$ put edges $za,zb$ and a negative centre joined to $a,b,z$. The centre requires a nonzero input among its three neighbours, and the two edges enforce the NOR truth table. The three pins lie on the exterior face of this triangle drawing.

**Planar layouts without a cited counting black box.** Fan-out uses an equality junction. A planar XOR block uses
$$
 t=\operatorname{NOR}(a,b),\quad u=\operatorname{NOR}(a,t),\quad v=\operatorname{NOR}(b,t),\quad
 w=\operatorname{NOR}(u,v),\quad z=\neg w .
$$
Take $a,b$ at $(0,0),(6,0)$, $t$ at $(3,2)$, $u,v$ at $(0,4),(6,4)$, $w$ at $(3,6)$, and $z$ below. Use the four triangles $abt, atu, btv, uvw$ with disjoint interiors. Put each NOR inside its own triangle, routing its terminals to tiny disjoint sectors by the indicated corners. Place the NOT triangle below $w$. Pass $a$ down the external left side to obtain the adjacent update $(a,b)\mapsto(a,a\oplus b)$. This update, its reflection, and this update again implement adjacent SWAP with unique logical values. The cancellations inside the signed gadgets matter, so this is a statement about the **sum**.

Run the source gates in order on parallel tracks, copying as needed, permuting adjacent tracks by these blocks, applying NOR or NOT and terminating unused copies freely. A free unused input is summed once. Pin the output by a negative leaf. Polynomially many tracks and rows suffice by shifting one track per layer and using adjacent transpositions. Channels between tracks carry $E$ connections. The abstract edges can be kept as single edges along each bend, or equality wires can be split into additional $E$ edges at tile boundaries. Each block is a constant planar diagram. To obtain a constructive orthogonal grid template, take disjoint small rational disks around vertices and disjoint narrow rational corridors around open polygonal edges. Assign incident compass ports in cyclic order at each degree-at-most-three vertex. Connect them to their corridors inside the disks in that order. Refine a square mesh until disjoint staircase paths fit the corridors. The same argument works with boxes and polygonal sectors in place of disks. There are finitely many constant templates, so one can even find the templates by searching increasing constant meshes for disjoint paths in the indicated rotation with the required ports. The search bound is independent of the circuit. Tile translations and empty track cells then give a polynomial-area grid drawing, with explicit paths and polynomially many vertices and unit steps.

Let $n,m$ be the numbers of vertices and edges of this expanded **four-class** graph, including dangling leaves and all splits. Let $p$ count the forbidden-pair constraints and $q$ the negative bits. Its formal tensor sum $Y$ satisfies
$$
       Y=(2h)^{3p} h^q\cdot \#\mathrm{SAT}(\text{circuit}).
$$
All formal negative weights will be removed in the one physical query.

## 3 · One graph query, with even prescribed path lengths

Write $m_i$ for the four class sizes and $w_i=\prod_{j<i}(m_j+1)$. Let $k=n+5m+4$. Choose an even integer $G_0\ge 8k$ and replace each edge of class $i$ by a simple grid path of length $L_i=G_0 w_i$. The lengths will be polynomial. Different paths have disjoint interiors and meet only at the intended endpoints.

Here are details guaranteeing a uniform choice of $G_0$ even on an asymmetric drawing. In the initial orthogonal drawing let $P\ge 1$ bound the length in unit steps of each edge. Scale by $T=10000(P+1)(\max_i w_i+1)(k+1)$ rounded up to a multiple of 100. Choose $G_0=2PT$. A path of original length $l$ now has length $Tl$, at most its requested length and of the same parity. In the middle half of one scaled elementary segment reserve a rectangle of height $T/10$ to one side. Its middle-half placement keeps the box clear of all other grid paths and boxes, including perpendicular ones at the endpoints. On $T/4$ alternate unit steps of this middle half insert a perpendicular out-and-back detour, crossing one unit along the old direction at its chosen height. Each detour adds any even number between zero and $2T/10$, independently, with the intervening straight steps keeping paths simple. The available $T^2/20$ extra steps exceed $2PT\max_i w_i$. A greedy fill therefore realizes the requested lengths exactly. No contact is made along unused adjacent grid sites.

Apply §1 to this graph and read the **one ordinary integer count**. Multiply by $2^N$ to get $Z$ where $N=n+\sum_i m_i(L_i-1)$ counts all grid vertices. Write $L=\sum_i m_iL_i$, $r=\sqrt d$, $\lambda_\pm=c\pm r$ and $\rho=\lambda_-/\lambda_+$. Direct multiplication using $B^2=dI$ gives
$$
 M^l=\frac{\lambda_+^l}{2r}\big((rI+B)+\rho^l(rI-B)\big).
$$
Consequently
$$
 X=\frac{(2r)^m Z}{\lambda_+^L}
    =\sum_{j=0}^{J-1} a_j x^j,\qquad x=\rho^{G_0},\qquad J=\prod_i(m_i+1).
$$
The digits of $j=\sum_i w_i j_i$ count the number of minus choices in each class. Here $a_j$ sums the corresponding products of entries of $rI\pm B$ over all spins of the original graph and all choices giving that digit. Each $a_j$ belongs to $\mathbb Z[r]$. Both it and its conjugate have absolute value at most
$$
 2^n 2^m (r+h)^m\le 2^{n+5m}=H_0.
$$
The number of coefficient positions $J$ is polynomial since there are only four edge classes.

## 4 · Exact coefficient extraction

We have $0<x<2^{-G_0}$ since $G_0$ is even and $|\rho|<1/2$ in both cases. At a step let $X'$ be the current expansion with leading coefficient $a$. The remaining tail has magnitude less than $2H_0\,2^{-G_0}$. Put $U=h+r$, whose inverse is $r-h$ and whose conjugate is $-1/U$. Thus $4<U<9$. If $U^k a=A+Br$ (here $A,B$ denote integers), then
$$
 |A-Br|\le H_0/U^k <1/8,\qquad
 |U^k X'-(A+Br)|< 9^k 2H_0\,2^{-G_0}<1/8.
$$
Hence nearest integer rounding of $U^k X'/2$ and $U^k X'/(2r)$ recovers $A,B$ exactly. Multiply by $(r-h)^k$ to obtain $a$. Replace $X'$ by $(X'-a)/x$ and repeat. No numerical precision or algebraic oracle is used. For $X'=(u+v\sqrt d)/D$ with $D>0$, floor the numerator using integer square root of $dv^2$, taking $-\lfloor\sqrt{dv^2}\rfloor-1$ when $v<0$ since $d$ is nonsquare. Use $1/r=r/d$ for the other rounding.

For a target edge matrix $aI+bB$, the coefficients of $rI+B,rI-B$ are $(a+br)/(2r),(a-br)/(2r)$. Recover the target contraction by summing each extracted coefficient multiplied by
$$
 \frac{\prod_i(a_i+b_i r)^{m_i-j_i}(a_i-b_i r)^{j_i}}{(2r)^m}
$$
for the four matrix specifications in §2. The result is exactly $Y$. Divide by the common scalar in §2. This finishes the single-call proof.

**Resources.** Every path has polynomial length since $T$ is polynomial in $P,n,m$ and $J\le(m+1)^4$. The schedule has $bL+N$ instructions, with binary addresses requiring $O(\log(L+n+2))$ bits after translating the connected layout or closing gaps between disconnected components. The count has at most $1+2bL$ bits. The decoder has $J$ coefficient steps. Even if denominators are never reduced, all integer coordinates, products and denominators have $O(L+G_0 J +n+m)$ bits by the explicit powers and the division steps above. School arithmetic, integer square root, the grid layout, address emission and writing the binary answer all take polynomial bit time. The polynomial is large. This proof concerns the uniform exact boundary, not a practical method to encode large circuits into short tapes.

## 5 · What the code actually checks

The [replay](count.py) implements the grid-to-program compiler, chronological fresh-draw DP, formal four-interaction contraction, mixed-radix recovery and local sign controls. Its worked case is a signed forbidden pair with one negative endpoint. Equality splitting, two compensation leaves and a sign leaf use all four classes. The source signed sum is $1-1+1=1$. The chosen tree shape fits the prescribed lengths directly, so it needs no padding rectangles. The executable uses an actual 6,441-vertex grid with 12,881 commands in the simple case and 19,321 in the doubled case. It obtains the scaled integer from the original fresh-draw transitions and independently checks it by path summation. Another 35 deterministic tests per bank check the decoder on other edge classes and contractions without constructing those circuits physically. The arbitrary-circuit layout argument is a written proof. No implementation of the general planar tile router or all-size formal verification is claimed.

## 6 · Simple and all-zero simultaneously

A separate reduction attains **both** restrictions at once under polynomial-time nonadaptive Turing reductions. Every tap prescribes zero. Between any two given tap segments there is at most one draw. Every segment involves at most three draws. The all-empty support witness is immediate. No repeated block is used, even for an interpolation sample. [Compiler and inversion](simple.py) · [controls](simple.log).

For targets zero remove the left-complement transformation. The same character identity on a segment graph now gives the oriented matrix
$$
 R=\begin{pmatrix}3&1\\-1&1\end{pmatrix}=2I+N_0,\qquad N_0^2=0
$$
along an edge oriented from lower to higher site number. Traversal in the other direction uses its transpose. In particular $R^v=2^v(I+vN_0/2)$. The $2^V$ scaling of the physical count uses the number $V$ of tapped segments, including all subdivisions.

Start with the orthogonal grid drawing of the four-class network of §2 with $h=2$. Let $P$ now denote its **total** unit steps. Mark a single unit step in each class-labelled path with that edge's class. Leave all its other steps unmarked. For integer $v\ge 2$ scale the drawing by $2v$ in both directions. Every old step is now a straight path of $2v$ unit edges, each pointing the same way in site number. Orient the step towards increasing site number, irrespective of the direction in which its original path is read. On an unmarked step there is only this path. On a step marked with class $i$, replace the $v$-th edge (one-based) by a chain of $2z_i+1$ edges alternating between its two sites. These are successive **distinct segments**. The chain interaction at the old step's two endpoints is
$$
 R^{v-1}R(R^T R)^{z_i} R^v=R^v(R^TR)^{z_i}R^v.
$$

To realize this split in time, schedule the scaled grid as before. The endpoints of the replaced edge are both internal vertices of a straight step, since $v\ge2$. Each has a single other incident edge, earlier at the earlier-time endpoint and later at the later-time endpoint. At the slot of the replaced edge issue a fresh draw. Tap the earlier-time endpoint's site to zero before issuing the next draw. Then tap the other site, and alternate, stopping just after the final draw. Keep the original point taps too. These $2z_i$ inserted taps end the first segment and successive new intermediate segments. The last original tap on the earlier-time site closes the last new intermediate segment there. The later-time site continues into its next edge. Tied events elsewhere use neither of these internal points. The new segment graph is exactly the prescribed chain. No two edges touch the same pair of segments. The intermediate vertices have degree two. In particular the construction never assumes an operation that directly multiplies matrices or writes a hidden bit.

For fixed $z_i$, divide the scaled count by $2^{2vP}$. Every old unit step now has an interaction polynomial of degree at most two in $v$ by the nilpotent identity, including all reversed steps by transposition. The contraction is a polynomial of degree at most $2P$. Evaluate it at $v=2,\ldots,2P+2$ and interpolate to zero. At zero all the unmarked steps become identity matrices and each class-$i$ edge becomes $(R^T R)^{z_i}$, symmetric and independent of orientation. The identities restore equality along bends too.

Now $R^T R=2(3I+B)$ for the $h=2$ matrix $B$ of §1. Write $(3I+B)^z=A_z I+D_z B$. For $z\ge1$, $D_z>0$, and the points $A_z/D_z$ are distinct since
$$
 \frac{A_z}{D_z}=\sqrt5\,\frac{1+u^z}{1-u^z},\qquad
 u=\frac{3-\sqrt5}{3+\sqrt5}\in(0,1).
$$
Both integers are obtained by the recurrence $(A,D)\mapsto(3A+5D,A+3D)$ from $(1,0)$. For $z_i=1,\ldots,m_i+1$ divide by $(2^{z_i} D_{z_i})^{m_i}$ for each class. The resulting contraction as a function of $A_{z_i}/D_{z_i}$ has degree at most $m_i$ separately in each variable. The coefficient mapping an evaluation node $x$ to the desired matrix $aI+bB$ for that class is the homogeneous Lagrange factor
$$
 \prod_{y\ne x}\frac{a-by}{x-y}.
$$
This also works for the equality class $b=0$ by directly taking the leading coefficient. Multiply factors across the four classes and sum over the Cartesian grid of evaluations. Recover $Y$ and divide by the same common scalar as before. There are $(2P+1)\prod_i(m_i+1)$ physical programs, all predetermined, of size polynomial in the layout size. Exact rational arithmetic has polynomial bit cost since there are polynomially many operations of explicitly bounded product depth, the Fibonacci-type recurrence has linear output bit length, and denominators can even be multiplied across the polynomial sample list. The $v=0$ step, the signs, and the homogeneous interpolation occur solely in the postprocessing.

For the same signed tree used in §5, [simple.py](simple.py) checks both directions of time in the vertical leg. Each bank consists of 264 generated chronological tapes of at most 289 instructions. All interacting segment pairs are unique and the degree bound is checked from the commands themselves. The two full interpolation runs both return 128, or one after division by the known scalar. A separate bent wire checks the equality limit on a path with an unmarked step.

## 7 · Sharp threshold in the number of contributions per tap

Degree counts incidences of actual draws in the interval ending at a tap, including repeated draws. The lower bound in §6 reaches degree **three**. Degree **two** admits polynomial exact count and mass for all target choices, even with binary-encoded nonnegative weights $a,b,c$ per fresh menu. Hence three is the first hard bound, subject to the usual FP versus #P distinction. This criterion counts local activity between observations. It is independent of the number of simultaneously open site segments.

Take the uncomplemented expansion from §6 and place a unary factor $(1,(-1)^r)$ at each constrained segment with tap difference $r$. An edge, oriented by site number, contributes
$$
 \begin{pmatrix}
 a+b+c&a+b-c\\a-b-c&a-b+c
 \end{pmatrix}.
$$
If the draw has no later tap at one site, give that end its **own** new dummy vertex pinned to index zero with unary $(1,0)$. Do not include dummies in the final power of two. The graph with maximum degree two consists of paths, cycles (including parallel pairs) and isolated vertices. Contract a path by multiplying the unary diagonal matrices and oriented edge matrices in order, transposing edges when necessary. Sum all entries of the product. For a cycle include the closing edge and take the trace. Multiply component results, then divide by two per constrained segment. Expanding the products sums over exactly the required binary indices. For $t$ constrained taps the intermediate numbers need $O(1+t+\sum_{draws}(1+\log_2(1+a+b+c)))$ bits by summing absolute weights and all binary indices. Ordinary integer operations and address sorting have polynomial cost. [degree.py](degree.py) checks this formula for arbitrary taps, omitted endpoints, zero weights and parallel two-cycles. See [degree.log](degree.log).

More generally, branch on the binary index of each degree-at-least-three constrained vertex. At fixed indices, edges from there into the remaining graph become unary factors. Edges with both ends assigned and all assigned unaries give scalars. Apply the path-and-cycle algorithm to each branch and sum before the final division. With $r$ high-degree taps the cost is $2^r$ times polynomial. This yields a further family with polynomial exact outputs at $r=O(\log L)$ for explicit input size $L$. The constructions in §§2–6 allow this parameter to grow.
