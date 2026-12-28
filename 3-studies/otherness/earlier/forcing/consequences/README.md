# What follows from the single exchange axiom?

**The two answers that both read “neither” form a minimal record of an arbitrarily long reduced history on the rational line.** The axiom also forces a pairing of every port, a test for incidence and an order-four action on pairs. A counterexample shows why incidence alone need not give the real cone.

All results start with the [single exchange law](../axiom/README.md) and a choice of three distinct ports. The proofs use different levels of structure. This distinction is important for reading the conclusions.

## The same two probes recover the history

Choose $a,b,e$. Using only $S$, form
$$
p=S_{ab}e,\qquad q=S_{ae}b,\qquad r=S_{be}a .
$$
The only allowed moves in this experiment are $A=S_{ab}, B=S_{ae}, C=S_{be}$. Each undoes itself. Delete adjacent repeated moves until none remain. A final action cannot tell us where a cancelled pair was inserted.

The [generated-line argument](../universal/README.md) identifies the closure of this triple with the rational projective line under the nonreturn condition [derived from the axiom](../axiom/Derive.lean#L78). For the proof give the inputs temporary labels $\infty,0,1$. Then $p,q,r$ have labels $-1,2,1/2$. All three have charge *neither* under the rational readout. The moves are
$$
A(x)=-x,\qquad B(x)=2-x,\qquad C(x)=\frac{x}{2x-1}.
$$
Infinity is handled explicitly. The coordinates and regions below verify what exchange responses can distinguish.

**Three probes give a decoder.** The regions $x<0$, $x>1$, $0<x<1$ contain $p,q,r$ respectively. Each move sends the other two regions into its own. For a nonempty reduced history, the two probes beginning outside the first move's region end in the last move's region. Thus the majority region identifies the last move. Undo that move on all three outputs and repeat. One probe in each region signals the empty history. [History.lean](History.lean#L124) proves uniqueness. In its list convention the first letter acts last.

**Two probes suffice.** The integer columns $(-1,1)$ and $(2,1)$ represent $p,q$. Their sum represents $r$. Each move acts by an integer matrix of determinant $-1$. The columns remain equal modulo three and have determinant of absolute value three. If a composite fixes the two directions, its two output columns must be multiples of the respective originals by integers whose product is $1$ or $-1$. Their congruence forces the same sign, fixing the sum's direction too. Apply this to one history followed by the inverse of a second history. Agreement on $p,q$ forces agreement on $r$. [Two.lean](Two.lean) proves the result for arbitrary lengths. One decoder using two outputs enumerates reduced histories in order of length until their two answers match. The actual history guarantees termination. This gives uniqueness and a procedure without claiming efficient search.

**One rational probe always fails.** For a nonzero integer representative $(m,n)$, some move decreases $|m|+|n|+|m-n|$ unless $m=0$, $n=0$ or $m=n$. Repeating reaches a corner. A nonidentity exchange fixes that corner. Append this exchange and reduce. The two actions remain different while giving the same response at the probe. [MinimalHistory.lean](MinimalHistory.lean) proves the lower bound. It applies to probes in the generated rational line. An additional port outside that line need not have this limitation.

**What the labels lose.** The two outputs keep the same charge as each other at every prefix. Their common charge may change. Even the entire final table of charge responses for all rational inputs misses a nonempty action. In time order, apply $A,B,A,B,A,B$. This sends every finite $x$ to $x+6$ and preserves every final charge. Repeating gives infinitely many different actions with precisely the same final charge table. [Hidden.lean](Hidden.lean) verifies this. [Readout.lean](Readout.lean) gives the two recovery bounds and the disagreement projection from [Cohen.lean](../Cohen.lean). The forcing amplification uses independent copies. The single collision already prevents exact decoding.

For positive length $n$ there are exactly $3\cdot 2^{n-1}$ reduced histories. The exact outputs can grow in representational cost with the length. Two ports do not mean two bits. This is a record of composed actions without a primitive time variable. It does not establish physical memory capacity.

## A pairing on the entire carrier

For any $t$ outside $a,b$ set $F=S_{ab}$, $G=S_{t,Ft}$ and $J=FG$. Reciprocity makes $G$ trade $a,b$, while $F$ trades $t,Ft$. Transport gives $FG=GF$. Hence $J$ is an involution and exchanges both pairs.

The stronger statement is that **$J$ has no fixed port anywhere**, even outside the generated rational line. If $Jx=x$, the two original anchors are impossible and $Gx=Fx$. Both $b$ and $Fx$ then belong to the response set for the earlier [exclusion](../axiom/Derive.lean#L34) based at $a,b,x$. The exchange $S_{a,S_{b,Fx}a}$ sends $b$ to $Fx$ by reciprocity, which violates that exclusion. See [Partner.lean](Partner.lean#L51).

Call a candidate interior point $J$ incident with an unordered pair $x,y$ when it exchanges them. For distinct $x,y$ the axiom gives
$$
J S_{xy}=S_{xy}J \quad\Longleftrightarrow\quad Jx=y.
$$
Commutation preserves the fixed pair, and the absence of any fixed port forces a swap. The converse is transport. This gives an incidence question in the original language. Every port belongs to exactly one pair of a given $J$. Distinct pairs sharing an endpoint cannot have a common such $J$. At fixed $a,b$, varying $t$ gives the same map exactly when the two choices are $t,Ft$. Thus every anchor pair has infinitely many incident maps and each map pairs infinitely many ports.

**Where a global cone proof breaks.** [Countermodel.md](Countermodel.md) verifies the full axiom in a noncommutative division-ring example, with two different pairing maps exchanging the same two disjoint pairs. This refutes uniqueness of intersection for this construction under the axiom alone. It leaves the real representation intact. [Collision.lean](Collision.lean) checks the exact square-root obstruction in the division-ring argument. An intrinsic next condition to study is whether two disjoint paired observations determine the whole pairing. This would exclude the example. It would still leave the separate question of real completion.

## A quarter-turn without a metric

On ordered pairs of ports define $X(u,v)=(v,u)$, $Z(u,v)=(u,Jv)$ and $C(u,v)=(Ju,Jv)$. These are constructed operations on observations. They introduce no new primitive on the port type. Direct substitution gives
$$
XZ=CZX,\qquad (XZ)^2=C,\qquad (XZ)^4=\mathrm{id}.
$$
Since $J$ has no fixed ports the joint reversal $C$ has none. Every pair returns after four applications of $XZ$ and no earlier. This is an order statement without an angle or elapsed time.

For a finite realization take one pair of partners. Each of its three nonempty subsets is a mark. The two singletons exchange under reversal and the whole pair stays fixed. Form ordered pairs of marks and omit the pair of two whole sets. Identifying simultaneous reversals gives the four names.

| Pair of marks | Name |
|---|---|
| Singleton, whole | is |
| Whole, singleton | isn't |
| Identical singletons | both |
| Opposite singletons | neither |

The induced $X$ and $Z$ give exactly the repository's two named swaps. There are eight records, two over every name. Any surjective realization of these names in which the square of the lifted turn changes every underlying record needs at least two records per name, so eight is sharp **under that requirement**. [Quarter.lean](Quarter.lean) checks the construction and the lower bound. On assigning simultaneous reversal the scalar action $-I$, the equation becomes $XZ=-ZX$. The abstract result does not select that representation, the quaternion group, a quantum measurement rule or a physical interpretation.

## Verification

Run `./check.sh /path/to/obelisk-v6` against a built checkout of the revision in [check.txt](check.txt). The clean replay builds the dependencies and the new modules in a temporary directory using warnings as errors. The arbitrary-port pairing, incidence, quarter-turn, finite cover, rational history bounds and charge collision are checked in Lean. The identification of the abstract generated subline with the full rational model uses the earlier written proof. The noncommuting model is also a written proof, with the algebraic criterion checked separately.

