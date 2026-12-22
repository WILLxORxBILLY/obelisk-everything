# The Obeliskal Theory of Otherness
## IV · What survives a choice?

[Illustrated edition](Read.html) · [Search the record](Index.html) · [Claim and proof audit](Audit.md) · [Earlier foundations](../Otherness-Foundations-2036/Read.html)

A record can be sufficient for every exact answer so far and still fail to tell us how well those answers can be approximated together. A record can preserve every comparison of changes and still lose the answer to a single comparison. Both phenomena occur in very small systems. They give us a way to ask which parts of a theory actually follow from its first distinction.

The [source history](history/Lineage.md) preserves the researcher's words “it is just charge and otherness” and “the dualities emerge”. The phrase “the axiom is the algebra. y = binary x sign” occurs in a separate exchange. I leave their identification open. What follows is a mathematical construction from explicit readings and operations. It gives a common theory of recovery, with different physical commitments in each application.

## 1 · The meaning of an available difference

Choose the possible cases $X$, a reading $r$ and a question $g$. The [v6 theorem](native/Obelisk/Recovery.lean) says

$$
\exists d\ \ d(r(x))=g(x)\ \text{for every }x
\quad\Longleftrightarrow\quad
\forall x,y\quad r(x)=r(y)\Rightarrow g(x)=g(y).
$$

The decoder needs a value only at readings that occur. A failure comes with two witnesses. To require every future question in a family, use the function taking a question to its answer as the target. To require stability under actions, use the entire history of answers still possible after each action word. This makes explicit what the word “every” ranges over.

Three extra requirements lead in different directions.

* A **permanent bit** must remain different once different under the same future action.
* An **exact quantum record** must reproduce a later measurement distribution for every allowed input state. The physical encoder and reader must exist. A table of answers computable from a classical state description does not supply such a device.
* A **robust prediction** must control the variation in the answer across all readings allowed by the uncertainty model. A zero-width prediction at one exactly known input can be unstable nearby.

[Finite checks](records/recovery.log) give witnesses and positive tests at all three interfaces where a deterministic reading is available. The operator and uncertainty arguments supply their own feasibility conditions.

## 2 · From four readings to a geometry

For a table $F$ in an abelian group retain

$$K_{ij}=F_{ij}-F_{i0}-F_{0j}+F_{00}.$$

Two tables have equal $K$ exactly when their difference is $u_i+v_j$. Indeed subtraction kills such differences. Conversely if the residual is zero then $F_{ij}=F_{i0}+(F_{0j}-F_{00})$. Thus every question invariant under separate offsets factors through $K$. Changing anchors changes the coordinates and leaves the recoverable questions invariant. This is proved in [Corners.lean](input/Contrast/Corners.lean) using Obelisk recovery.

Over any field, rank $K$ counts the fewest product terms needed in addition to those offsets. Each product contributes at most one to the rank. Conversely factor the interior block of $K$, extend its factors by zero at the anchors and restore the offsets. This supplies a common interpretation of rank across the binary and real cases.

### One bit and two changes

Let $D$ be a symmetric zero-diagonal binary table on a finite nonempty set $X$ with anchor $o$. Now $K(x,y)=D(x,y)+D(x,o)+D(o,y)$. The three terms are the parity around a triangle. The following statements are equivalent.

1. Every triangle has parity zero.
2. $D(x,y)=b(x)+b(y)$ for a single bit assignment.
3. The entire anchored table vanishes.

Choose $b(x)=D(x,o)$. These implications are immediate, and [Corners.difference](input/Contrast/Corners.lean) gives the difference form over an arbitrary additive abelian group. A nonzero pairing of changes is therefore direct evidence against a single bit assignment for that original comparison.

Extend $K$ bilinearly on formal names and divide by its radical. This gives a minimal nondegenerate alternating space $V$ with $v_o=0$, $B(v_x,v_y)=K(x,y)$ and
$$
D(x,y)=B(v_x,v_y)+g(x)+g(y),\qquad g(x)=D(x,o).
$$
The dimension is $\operatorname{rank}K$, since the images span and the quotient removes precisely the kernel. Every realization has at least that dimension by its Gram rank. The form identifies $V$ with its dual. The rank is even because every nonzero vector can be paired with a partner and the resulting two-dimensional nondegenerate plane can be split off. Neither an ordering of those planes nor a time scale has been chosen.

### Which updates are invisible to the geometry?

Let $T:X\to X$. A rectangle may use the same label as a row and a column. Define
$$h_T(x)=D(Tx,To)+D(x,o).$$
Preservation of all rectangle parities is equivalent to
$$D(Tx,Ty)+D(x,y)=h_T(x)+h_T(y).$$
Use the rectangle with both anchors $o$ to prove necessity. In the reverse direction each correction enters the sum twice. Normalization $h_T(o)=0$ makes the correction unique. The original readings are preserved exactly when the correction vanishes everywhere. In composition the anchor moves, so
$$h_{U\circ T}(x)=h_T(x)+h_U(Tx)+h_U(To).$$
[Gauge.lean](input/Contrast/Gauge.lean) treats the difference and composition identities. The cut criterion needs only zero diagonal. The geometric interpretation here uses symmetry.

**Affine extension theorem, written proof.** Such an update induces exactly one affine symplectic transformation taking $v_x$ to $v_{Tx}$. Put $w_x=v_{Tx}+v_{To}$. Its Gram matrix is $K$. The $w_x$ span $V$ since their Gram rank is $\dim V$. Any linear relation among the $v_x$ gives a combination of the $w_x$ orthogonal to their whole span, hence zero. The unique linear map $A v_x=w_x$ therefore exists, preserves $B$ and is onto. The desired map is $v\mapsto Av+v_{To}$. Conversely bilinear pairings of differences are invariant under that map. It may identify different names only when they already have the same vector. Equivalently their original rows agree or are complements.

**Two boundaries.** First, add a second name $r$ at $v_o=0$ with $g(r)=1$ and set the other offsets to zero. Replacing $r$ by $o$ preserves every rectangular contrast and destroys the distinction $D(o,r)=1$. Second, testing only rectangles with four distinct names can fail. Take an isolated $o$ and a path on $1,2,3,4$. Fix $o$ and send $(1,2,3,4)$ to $(3,1,4,2)$. This complements all edges among the four nonanchors. Any distinct-name rectangle has two or four complemented entries, so it misses the change. The anchored test detects it. [All four-name instances](records/gauge.log) were also checked independently.

## 3 · What survives every continuation

The geometry above is built from changes of a given comparison. A complementary construction asks for **all** readable comparisons of the triangular kind preserved by a specified action family. In the free binary vector space on states impose the relations
$$
e_x-e_y=0\quad(r(x)=r(y)),\qquad
e_{T_i x}-e_{T_i y}=e_x-e_y.
$$
Write $v(x)$ for the class of $e_x$ in this new quotient. A bit assignment satisfying the requirements extends linearly. Conversely every linear functional gives a persistent difference. Dual separation and recovery show that equality of the classes is exactly invisibility to all allowed bits. This quotient need not equal the symplectic space in §2. In particular each update here acts by translation and therefore commutes on the quotient.

For reachable states with finite minimum word image $I$, if the span of attained differences has dimension $d$, then $2^d$ divides $|I|$. The [general proof and Lean references](input/Quotient/Quotient.md) show every offset occurs equally often. A least image of odd size may still remember different futures. All permanent triangular bits are then constant.

Two illustrations explain why the order and persistence sessions fit together.

* In the [nine-test model](input/Persistence/Fifth.lean), four states suffice and force permutations at that size. A fifth permits a total reset. The word XXZX detects it. Thus passing all nine tests alone cannot decide whether a distinction survives.
* A quarter turn at a register changes the stored phase by one modulo four. Its square changes the sign while leaving every persistent bit unchanged. Individual phases or local parities plus the total preserve the same family of triangular tests. Storing just the total with the addresses reduces that family to the address bits and total parity. [RegisterCuts.lean](input/Quotient/RegisterCuts.lean) proves these comparisons on fixed-length tuples. The choice of what the device stores comes first.

## 4 · Which part of a quantum state must survive?

A quarter turn acts on Pauli labels by $T_q x=x+B(x,q)q$. Choose an initial probe $s$, enabled axes and budget $k$. The reachable set $R_k$ includes every word of length at most $k$. Its span equals that of $s$ and all enabled axes reached by a path of at most $k$ positive pairings from $s$. Each successful move exposes its own axis as the difference of two reachable labels. A positive pairing on a span is positive on some generator. Induct on the budget. [Horizon.lean](input/Motion/Horizon.lean) proves this and the equivalence of recoverability for **arbitrary deterministic targets** given the full comparison bits.

With arbitrary quantum inputs and one delayed binary question, the [storage proof](domains/Horizon.md) applies the earlier [operator argument](../Otherness-Foundations-2036/domains/WhatChargeRemembers.md). Write $2r$ for pairing rank and $z$ for nullity on the span. With $m$ flag values and $d$ quantum levels available at each flag the criterion is
$$m\lfloor d/2^r\rfloor\ge2^z.$$
An independent direction can create a new central bit. Alternatively it can pair away an old one. In the second case a classical sector label becomes part of a coherent degree of freedom. Total levels can remain unchanged.

For example take $A=XI,B=ZI,C=YZ,D=YX$. These anticommute pairwise. Starting at $A$, enabling $B,C$ for one turn gives $A,A+B,A+C$, with radical generated by $A+B+C=IZ$ up to phase. Enabling $D$ adds $A+D$, pairing away that radical. At minimum coherent dimension the resources change from two flags of two levels to one flag of four. This is an operational form of a distinction previously detectable only from outside a chosen subspace.

### A strict separation at six steps

Take $N=2n+2$ endpoints and identify a label with an even subset modulo complementation. Pair by overlap parity. Consecutive pairs generate the path. Starting at $\{1,2\}$, allowing all adjacent swaps makes exactly the pairs with $i+j-3\le k$ reachable. Disabling the first swap fixes $i=1$. Both spans have dimension $s=\min(k+1,N-2)$, rank $2\lfloor s/2\rfloor$ and nullity $s\bmod 2$.

Only a classical record now survives. A future sign must have the original mean multiplied by a fixed nonnegative visibility for each requested question, on every input state. The task maximizes the smallest visibility. The same span and the same exact memory bill have two different answers.

| Steps | Six endpoints, first disabled | Six endpoints, all enabled | Eight endpoints, either |
|---|---:|---:|---:|
| 0 through 3 | $1/\sqrt{k+1}$ | $1/\sqrt{k+1}$ | $1/\sqrt{k+1}$ |
| 4 or 5 | $1/\sqrt5$ | $1/\sqrt5$ | $1/\sqrt{k+1}$ |
| 6 | $1/\sqrt5$ | 0.435381862744… | $1/\sqrt7$ |
| 7 | $1/\sqrt5$ | 0.433611432708… | $1/\sqrt7$ |
| 8 or more | $1/\sqrt5$ | $(3+2\sqrt3)/15$ | $1/\sqrt7$ |

The general measurement framework comes from [McNulty, Calegari and Oszmaniec](https://doi.org/10.22331/q-2025-11-17-1914), [McNulty](https://arxiv.org/abs/2511.15954) and [McNulty, Facchi and Pascazio](https://arxiv.org/abs/2611.06592). In particular the support-function method and complete-family conference condition have prior sources. Here the control budget selects a nested family. The [fixed-parity argument](endpoint/Endpoint.md) permits switching the signs at one endpoint to select the desired sector. It also derives a three-row obstruction when $N\equiv2\pmod4$. The [Lean count](input/Parity/Stars.lean) proves the divisibility step.

At six endpoints the extra questions through step five fit alongside the original star. At six steps three full stars become compulsory. [Rational certificates](intermediate/Intermediate.md) solve the remaining two intermediate budgets by matching the upper bound of a weighted signed observable to a mixture of two optimal seeds. [An independent SVD computation](witness/polar.log) enumerates all 8,192 and 16,384 signings and recovers the same strengths within floating precision. The written proof uses exact inequalities. At eight endpoints [seven signed permutations](intermediate/Eight.md) give every budget. Their integer support, skew symmetry and orthogonality are [proved in Lean](input/Parity/Eight.lean).

### The six-endpoint arithmetic in Lean

Switch vertices to normalize the first row of a six-by-six skew sign matrix. Ten free signs remain. If $l$ of the fifteen signed terms in its Pfaffian are negative, the absolute Pfaffian is $|15-2l|$. Of the fifteen principal four-index Pfaffians let $j$ have all three terms aligned. Their sum of squares is $15+8j$. [Match.lean](input/Six/Match.lean) checks all 1,024 normalized patterns inside the kernel, giving $3\le l\le12$ and $j\le6$. The [generator](input/Six/generate.py) expands the matchings.

Let $p,q,r$ be the positive-half singular values including zeros. Comparing coefficients of $\det(xI-S)=(x^2+p^2)(x^2+q^2)(x^2+r^2)$ yields the sum of their squares 15, the pairwise sum of products of their squares $15+8j$, and their product $|15-2l|$. This identification uses the expansion into principal minors and the determinant–Pfaffian identity. These are written inputs to [Bound.lean](input/Six/Bound.lean). It proves the bound for $t=p+q+r$ from
$$
(t^2-15)^2=4(15+8j)+8tpqr.
$$
The extremal bounding polynomial is $(t+3)^2(t^2-6t-3)$. The upper root is $3+2\sqrt3$. The explicit product-state measurement and the [65,536 independent determinant checks](domains/replay.txt) supply an independent route at the full endpoint.

## 5 · Stability in a wave and in a response table

An exact reconstruction can be useless if it amplifies small errors. In two experiments the same recovery question gives contrasting stability results.

**Wave.** Let $c$ be even and normalized. Require positive semidefiniteness on $0,y,-y,x$ of the matrix with entries $c(p_i-p_j)$. Orthogonalize the vectors for $x$ and the sum for $\pm y$ against the origin. Their Gram determinant gives
$$
[c(x+y)+c(x-y)-2c(x)c(y)]^2
\le(1-c(x)^2)[2+2c(2y)-4c(y)^2].
$$
With that hypothesis at every $x$, the recurrence holds everywhere at spacing $y$ exactly when $c(2y)=2c(y)^2-1$. [The proof](input/Gram/Gram.md) includes degeneracies, equality and [Lean verification](input/Gram/Gram.lean). Earlier [sensor work](input/Sensor/Gram.lean) gave the bound without the factor $1-c(x)^2$. Distinct integer sites show the stronger version is sharp. The physical clock and positive kernel remain hypotheses.

**Response.** Write the residual two-by-two table in row order $p,q,r,s$. A single interaction component requires $ps=qr$. If only the ninth original cell is missing, $s$ is uniquely determined iff $p\ne0$. The amplification from an error in $q$ is $r/p$. For the whole table the smallest uniform raw correction to lose rank is $|\det K|/(4M)$ for nonsingular $K$, where $M$ is the largest absolute mixed difference. Singular inputs already have radius zero. [The proof](sessions/Contrast.md) also covers weighted rectangular tables. In the worked example, fixing five anchors changes the radius from $1/8$ to $1/2$. The correction model belongs in the conclusion.

The [recovered biology fork](sessions/synopsis.md#the-user-created-biology-fork) reports zero exact primary matches in nine identifiable cases and four of nine wins on system mean error. The rotated observations overlap. The 81 entries are not 81 independent experiments. These retrospective results offer no general empirical validation. A test of biological transfer would require a specified observational dataset, uncertainty model, held-out comparison and baseline. There is no deduction of biological causation from binary algebra.

## 6 · Which distinctions must coexist?

The [split-offset witness](inputs/split/README.md) separates a single signed encoding from a more general implementation in which the occupied support can depend on the source offset. A five-qubit construction overprices a specific 26-triple task whose true optimum is four. With the prescribed cross-copy constraints the difference grows as $2t-1$ qubits. The [seven-question law](inputs/frontier/Law.md) instead restricts the source and asks about a common priority floor. The [original model](inputs/frontier/README.md) and [finite curve proof](input/Signals/Curve.lean) explain why success is $1-b/7$ through $b=1/3$. These two input conventions and the arbitrary-state delayed-readout experiment have different feasible devices.

The same caution governs geometric readings. Independent recombination is stronger than pairwise independence. A shortest repair path gives a metric after the allowed repairs are fixed. An outward current under a uniform rule still needs a law for how matter responds. A reversible implementation of a visible loss can carry a clock while leaving the choice of future direction open. The [session-by-session account](sessions/synopsis.md) tracks these and the remaining claims about counting, closure, curvature and orientation.

The strongest common statement is conditional and testable. A proposed record must separate every pair whose required answers differ. Its permitted operations determine which separations can persist. Its implementation determines which answers must coexist. Its error model determines whether exact sufficiency survives approximation. The six- and eight-endpoint experiments show why all four questions matter.
