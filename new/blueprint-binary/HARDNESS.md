# 04A · Two actual letters suffice

## Theorem

Use the explicit, sharp, partial deterministic controller of [03](../blueprint-cyclic/REPORT-03.md). Every label can start. An inverse is told the actual letter and gets one saved bit. For **two letters and radix two**, each of the following decision problems is NP-complete.

1. Is the least positive integer capacity at a designated label at most a binary bound?
2. Is the least total number of live codes at most a binary bound?
3. Can the live index fit in $b$ bits, i.e. is the least total at most $2^b$?

These lower bounds hold on instances guaranteed feasible at two and impossible at one. They even allow an underlying undirected dependency graph of bounded treewidth. The input has no weights, no hidden selection and no letter carrying an undeclared slot. A separate quantitative gap excludes an FPTAS for total **copies** unless P = NP. [04B](ALLOCATION.md) gives an approximation scheme for **bits**.

Membership follows from report 03's polynomial-bit capacity bound $n!2^n$, min closure and direct checking. Compare the bit length of the total minus one directly with $b$. No exponential-size shift is needed. We prove hardness below.

## 1. Accounting for both source slots

First draw an uncolored network. Each positive integer variable is a node with at most two outgoing edges **counting multiplicity**. There is one constraint per node, twice its capacity covers the sum of incoming source capacities. A loop consumes one outgoing edge and contributes one incoming term.

Convert each node $i$ into two visible labels $(i,0),(i,1)$. Give its at most two outgoing edges distinct local indices $j=0,1$. For an edge $i\to t$ of index $j$ send copy $(i,b)$ on the actual letter $a=b\oplus j$ to $(t,a)$. At a given source there is at most one successor for each letter. All incoming edges at each target label use the same letter. Parallel edges cause no problem. Every other action is disabled.

A symmetric vector solves the resulting constraints exactly when its single-layer vector solves the uncolored ones. The simultaneous least vector is symmetric because globally complementing the layer and the letter preserves feasibility, and taking the lesser value coordinatewise preserves feasibility. Equivalently, replace any feasible pair by the minimum of itself and its global complement. This never increases the total or the common value relative to either designated copy. The minimum total therefore doubles, and all individual minimum capacities are unchanged. This construction uses exactly two observable letters, with no decoding phase or additional reversal information.

## 2. Wiring the arithmetic

A wire below means **one unused outgoing edge** of a node carrying that node's capacity. Every use consumes the wire.

* To return a sum of wires on one wire, feed them to a node with a self-loop. Its capacity must cover their sum. The loop consumes one output. The other carries the aggregate. A single input gives a delay of value at least its source.
* A new node without a loop can take one input and emit two wires at half its value rounded up. A full depth-$k$ tree creates $D=2^k$ wires each at least $\lceil T/D\rceil$ for input $T$. The least values can be attained together. There are $D-1$ splitting nodes, not exponentially many nodes in any place where we use this tree, since the requested fanout is polynomial.
* For an arbitrary polynomial-sized divisor $m\ge3$, choose the least power of two $D\ge m$. Feed $D-m$ of the leaf wires back into the root alongside the external input $T$. If $a$ is the minimum of **all** leaf values then $Da\ge T+(D-m)a$. Thus each of the $m$ unused outputs is at least $\lceil T/m\rceil$. Equality is attained by setting every leaf to that ceiling and each preceding level to twice the level below. Use all $m$ free output wires in the return sum. This charges precisely $m\lceil T/m\rceil$ at minimum.
* To add a nonnegative integer offset $h$, feed $h$ distinct unit-source wires to that splitter root alongside its input. All offsets used as wires are polynomial in magnitude. Each new source has no incoming edge and at minimum has capacity one.
* To lose a small fraction of a wire $Y$, form a **chain**, not a tree, of $k$ splitters. At every level return one output to the final sum. Pass the other down the chain, leaving the last unused. With $B=2^k$ the least return is $L(Y)=\sum_{i=1}^k\lceil Y/2^i\rceil$. The loss satisfies
$$Y/B-k\ \le\ Y-L(Y)\ \le\ Y/B.$$
This takes $k$ nodes even for an exponentially large $B$.

These are lower bounds for any feasible vector. When proving sufficiency we assign the stated simultaneous equalities. Each splitter sends both outputs once, and each self-loop leaves one other wire. This is why an unrestricted fanout assumption is unnecessary.

## 3. A constant baseline and one excluded residue

For each exclusion $Y\not\equiv r\bmod m$, choose $h\in[0,m-1]$ with $h\equiv-r\bmod m$. Consume $m$ input wires of common value $Y$. For $j=0,\ldots,m-1$ use the divisor construction with input $Y+j$. Replace the offset $h$ by $h+1$ on that one branch. The sum of returned wires is at least
$$
 mY+m(m-1)+m\,\mathbf1_{Y\bmod m=r}.
$$

Indeed the $m$ consecutive ceilings $\lceil(Y+j)/m\rceil$ sum to $Y+m-1$ by writing $Y=qm+s$ and counting the carries. Increasing the selected offset changes its ceiling by one precisely on divisibility. The extra cost is zero on every allowed residue. All branches can attain the bound. The same lower bound holds when the inputs are individually at least $Y$ even if their true values differ. Only monotonicity of each actual branch is needed.


## 4. Closing the controller

Take a three-distinct-variable 3-SAT instance. As in [03B](../blueprint-cyclic/INTEGER.md), assign different odd primes $p_i$ to variables. Exclude residues $2,\ldots,p_i-1$ modulo each prime. For each clause exclude the unique local falsifying residue modulo its three-prime product. With $P=\prod p_i$, a satisfying assignment is equivalent to an integer avoiding every exclusion, and when such an integer exists every interval of $P$ consecutive integers contains one. The first required odd primes and every three-prime product have polynomial magnitude. Sieve and ordinary residue computations suffice. Assume at least one clause.

Choose $k$ so $B=2^k>P$ with $k$ minimal. Repeat each exclusion group $k+2$ times. Let $C_0$ be the sum of $m(m-1)$ over these repeated groups. Choose $H$ the least power of two greater than $C_0+k+2$ and put $C=H-k-2$. Add $C-C_0$ unit wires to the final return. Let $M$ be the least power of two covering the total number of group input wires plus one.

Use a hub $X$ with one self-loop. Its other wire feeds the $M$-output full binary tree. Send one tree output through the loss chain, send the required groups their inputs, and return any unused outputs directly. All final return wires enter $X$ alongside its loop. Set $Y=\lceil X/M\rceil$ in any feasible assignment. The necessary inequalities are
$$
 MY\ge X\ge MY+C+\text{penalties}-(Y-L(Y)).
$$
The total baseline includes exactly one $Y$ per tree wire before loss. For sufficiency we can choose $X=MY$ and all tree outputs equal.

* **Satisfiable.** Pick an allowed $Y$ in $[B(H-2),B(H-1))$. Loss is at least $H-2-k=C$. Taking all auxiliary equalities gives $X\le MB(H-1)$.
* **Unsatisfiable.** At least one exclusion fails at every $Y$. Its repetitions cost at least $3(k+2)$. Hence $Y/B\ge C+3(k+2)=H+2k+4$, so $X>M(Y-1)\ge MB(H+1)$.
* **Promise.** Taking $Y$ sufficiently large always pays even the sum of all possible penalties, since the loss grows without bound. Radix one fails on the hub self-loop together with a positive return in the symmetric projection. Equivalently min-symmetrize a supposed radix-one solution first. Thus radix two is always feasible and optimal.

All graph sizes are polynomial. $B$ may have exponential magnitude but only its logarithm is used to build the chain. $C,H,M$ have polynomial magnitude. Convert the whole construction by §1. This proves the designated-coordinate result.

## 5. Total size and the live-bit boundary

Let $N$ count all non-hub nodes of the uncolored construction so far. In the satisfiable witness every auxiliary value is at most $X$. For a divisor tree the largest internal value is at most $(D/2)\lceil(Y+m)/m\rceil\le Y+2m$ since $D<2m$. This is at most $MY$ by $Y\ge B>m$ and $M\ge4$. All other bounds follow directly.

Choose a power of two $Q>2NH$. Insert $Q-1$ delay nodes in series on the hub output before the tree. This costs polynomially many nodes. Each delay has its own self-loop and forwards at least its input, hence at least $X$. Equality is possible. The previous lower bound still holds because every tree input remains at least its stipulated value. Put $D_0=MB$.

After the two-layer conversion, the total number of live codes in a yes instance can be at most
$$2(Q+N)D_0(H-1)<2QD_0(H-1/2),$$
while in a no instance it exceeds $2QD_0(H+1)$. The threshold $2QD_0H$ is a power of two. Thus even the exact number of fixed-width globally packed bits is NP-hard to compute. An algorithm guaranteed **strictly less than one** additive bit above optimum for this integer objective would be exact. This proof does not rule out an additive one-bit algorithm.

A fully polynomial approximation scheme for total copies run with relative error $1/(4H)$ would separate the two cases by comparison to the same threshold. Here $H$ has polynomial magnitude. Therefore no such scheme exists unless P = NP. This does not rule out a PTAS for copies. For the bit objective the gap is a threshold crossing. No constant relative lower bound for bits follows from it.

## 6. Width and proof audit

Forget loop and edge multiplicity for undirected treewidth. Deleting the hub leaves a tree of splitters with attached test subgraphs. In each test deleting its root leaves a forest, since only feedback to that root added cycles there. A forest has width at most one. Add the test root to its forest bags to get width two. Glue pieces across bridges and add the hub to every bag for width at most three. Putting both layers of each vertex into each bag proves width at most seven after conversion. This is the **state dependency graph**, with potentially large incoming fibres. The argument does not bound the clique width induced by expanding one large sum into pairwise dependencies.

[Lean](lean/Binary.lean) checks the rounded-window identity, single offset jump, conservation and splitting arithmetic. The complete network reduction is a mathematical proof. [Native Feedback](native/Feedback.obl) executes the two-layer rounding jump at three. [Controls](check.py) verify the local integer formulas and the exact costs of small feedback trees. The reduction uses only ordinary legal rows of the original capacity contract. The controls instantiate no SAT solver.
