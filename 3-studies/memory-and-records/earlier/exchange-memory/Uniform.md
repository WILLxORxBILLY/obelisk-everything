# A uniform 54-bit lower bound

**Theorem.** Choose any $2^{64}$ distinct rational projective ports $x$ in the family below. After one simultaneous round, a decoder using at most ten ternary exchanges per label needs **at least 54 fixed backup bits** to recover $x$ exactly. One label can succeed on at most **1,977** starts. This is a lower bound on the minimum, proved here by a written argument.

## The record and the decoder

A port $[a:b]$ is a nonzero rational pair up to common nonzero scale. Multiply ports as complex numbers $a+ib$ modulo scale. Write $J[a:b]=[-b:a]$ and $[a:b]^{-1}=[a:-b]$. For column representatives put $\Delta(A,B)=\det(A,B)$. The exchange $S_{A,B}(C)$ returns $C$ when $A=B$ as ports. Otherwise its representative is

$$
H(A,B,C)=\Delta(C,B)A+\Delta(C,A)B.
$$

In the basis $A,B$ this negates the second coordinate projectively. It fixes the anchors, is an involution, and commutes with simultaneous projective changes of coordinates. Thus $S_{y,Jy}(x)=y^2/x$ by transporting inversion at $1,J1$ through multiplication by $y$.

The [simultaneous round](../forcing/reversibility/Balanced.lean#L13) applies each old pair as anchors to the two ports of the other pair. Consequently

$$
s(x)=(x,Jx,x^{-1},J(x^{-1}))\longmapsto s(u),\qquad u=x^{-3}.
$$

Here $u$ determines the whole record. It even identifies $x$ uniquely over the rationals, since the second coordinate of $[a:b]^3$ is $b(3a^2-b^2)$, zero only for $b=0$.

A $b$-bit label may choose its own straight-line program with arbitrary fixed rational ports, the four live wires of $s(u)$, and free copies and reuse. Each exchange adds one wire. The output is any available wire. There is no input-dependent choice of program after the label is given. The internal rule for coincident anchors remains in force. Pad shorter programs with unused gates to reach ten.

## Two degree facts

Fix one program. Compute each wire as a rational function of the projective variable $u$, using the skip rule if the anchors coincide *identically*. Call this its generic value. We count points where the actual computation can differ separately. Represent each generic function by two coprime homogeneous polynomials of equal degree. A constant has degree zero. Each of the four distinct live functions has degree one.

1. **Raw formula.** The generic output degree is at most the sum of the three input degrees, by trilinearity of $H$. If two input functions coincide identically, the gate just returns an existing generic value. For three distinct functions attaining the full sum, the raw pair has no common zero even on the complex projective line. A common zero would give a common linear factor and lower the degree. At a point where two arguments coincide, the raw pair represents their common port or vanishes. If all three coincide, it vanishes. These statements concern the polynomial formula, independent of how an actual gate handles a skip.

2. **Expressions in a single triple.** Any exchange expression using only three generically distinct wires $A,B,C$ has generic degree at most $\deg A+\deg B+\deg C$, regardless of its length. Indeed the projective frame with columns $\Delta(C,B)A,\Delta(A,C)B$ takes $[1:0],[0:1],[1:1]$ to $A,B,C$. Evaluate the expression on those three fixed ports and transport its fixed answer by this frame. Each column has the stated degree bound. With fewer than three distinct functions an expression can only return one of them.

## Degree ceilings for ten gates

Let $G_j$ denote the generic value created at gate $j$. Indices refer to creation times, even when a gate repeats an old value. Copies are identified with their source. Use the ceilings $T_j=1$ for $j\le 0$, then $T_1=3$, $T_2=5$, $T_3=8$ and

$$
T_j=T_{j-1}+T_{j-2}+T_{j-4}\qquad(j\ge4).
$$

| Gate $j$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $T_j$ | 3 | 5 | 8 | 14 | 25 | 44 | 77 | 135 | 237 | 416 |

The first two ceilings follow from the raw formula. In any attempt to exceed a ceiling, the three inputs must be generically distinct, so each prior gate contributes at most once.

**A common configuration.** If $G_1,G_2$ have degrees $3,5$, gate 1 uses three distinct live wires and gate 2 uses $G_1$ and two distinct live wires. If both live wires at gate 2 were among the three at gate 1, the single-triple bound would limit $G_2$ to degree three. Thus one is the fourth live wire $W$. Name the reused wire $Z$ and the other two inputs of gate 1 $A,B$. These names impose no anchor or target positions.

For either choice $X\in\{A,B\}$ there is a complex projective point where $X=Z$, since $\Delta(X,Z)$ is a nonzero homogeneous quadratic. At that point the full degrees of the first two gates force

$$
G_1=X=Z,\qquad G_2=G_1=Z.
$$

Indeed each raw pair sees two equal arguments and cannot vanish at full degree.

**Gate 3.** Degree nine would require degrees $5,3,1$ from $G_2,G_1$ and a live wire. This is the common configuration. The live wire cannot be $Z$ or $W$, since the entire gate would then be an expression in the triple $G_1,Z,W$ of total degree five. It is therefore some $X\in\{A,B\}$. At the point just found all three arguments of gate 3 agree. Its raw pair vanishes there, excluding degree nine. Hence $\deg G_3\le8$.

**Gate 4.** Unless all of $G_3,G_2,G_1$ are used, the degree is at most $8+5+1=14$. Suppose all three are used.

* If gate 3 used both $G_2,G_1$, gate 4 is an expression in the three inputs of gate 3, of total degree at most $5+3+1=9$.
* If gate 3 omitted $G_2$, it had degree at most $3+1+1=5$, so gate 4 has degree at most $5+5+3=13$.
* Otherwise gate 3 used $G_2$ and omitted $G_1$. Its degree is at most $5+1+1=7$. To exceed fourteen, gate 4 must attain $7+5+3=15$. This requires the common configuration, with gate 3 using $G_2$ and two distinct live wires. They cannot both be $Z,W$ by the single-triple bound on $G_1,Z,W$. Choose one of them $X\in\{A,B\}$. Where $X=Z$, gate 3 sees $G_2=X$ and its full degree seven forces $G_3=G_2$. Now $G_3=G_2=G_1$, so the raw pair of gate 4 vanishes, excluding fifteen.

**Later gates.** For $j\ge5$, any choice other than the latest three gates gives the stated ceiling by the raw formula and monotonicity of the table. If all three are used and gate $j-1$ used both $G_{j-2},G_{j-3}$, the single-triple bound applied to the inputs of gate $j-1$ gives at most $T_{j-2}+T_{j-3}+T_{j-4}\le T_j$. Otherwise gate $j-1$ missed at least one of those two wires, so its degree is at most $T_{j-2}+T_{j-4}+T_{j-5}$. Adding $T_{j-2}+T_{j-3}$ gives exactly $T_j$ by expanding $T_{j-1}$. This proves the table.

## Counting skips in pairs

Outside the points already counted, a gate with generically equal anchors skips as predicted. For generically different anchors add every point where they coincide. Elsewhere the raw formula is nonzero and agrees with the actual gate, so induction covers every discrepancy. Write $e_j$ for the number of newly added points at gate $j$. The homogeneous determinant of the two anchors gives $e_j\le T_{j-1}+T_{j-2}$, including the point at infinity.

For each even $n=4,6,8,10$, set $a=T_{n-1}, b=T_{n-2}, c=T_{n-3}, d=T_{n-4}$. Then

$$
e_{n-1}+e_n\le\max\{2(b+c),a+b+c+d\}.
$$

* If gate $n$ does not use $G_{n-1}$ as an anchor, both counts are at most $b+c$. A gate with identical generic anchors has zero new exceptions. If either member has that property the displayed bound follows as well.
* Otherwise let the anchors of gate $n$ be $G_{n-1},Y$. If $Y$ is an anchor of gate $n-1$, outside the already counted points a bijective exchange fixes $Y$. Thus its answer equals $Y$ exactly when its target equals $Y$. The target is generically different from $Y$, since otherwise gate $n$ has generically identical anchors. The cost is at most $b+c$ at each of the two steps.
* In the remaining case the two anchors of gate $n-1$ and $Y$ are three distinct earlier wires, whose degrees sum to at most $b+c+d$. Adding $\deg G_{n-1}\le a$ proves the bound.

The first two gates cost at most six points together. The four subsequent pairs cost at most $17$, $52$, $160$ and $493$. Hence there are at most **728** exceptional final ports. These counts are independent of the number of forward rounds.

## Counting successful starts

Off these exceptions the decoder returns a rational projective function $R(u)$ of degree at most $416$. The equation $R(x^{-3})=x$ has homogeneous determinant of degree at most $3\cdot416+1=1249$. It is nonzero. Over the complex numbers the invertible coordinate change $z=(a+ib)/(a-ib)$ turns $x\mapsto x^{-3}$ into $z\mapsto z^{-3}$. Two generic $z$ values differing by a nontrivial cube root of unity give the same input to $R$, precluding an identity.

Thus there are at most $1249$ ordinary successes. Each exceptional final port permits at most one further success because it fixes all four input wires for this label. The total is at most $1249+728=1977$. Finally $2^{53}\cdot1977<2^{64}$, proving the stated lower bound. Recovering the whole initial state entails recovering its first wire, so the bound applies to that task too.
