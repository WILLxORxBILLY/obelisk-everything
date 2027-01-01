## 22.3 · Positive operations and actual mounts

Use [the signed chart](../21/REPORT-21.md) with eight low-bit-first binary coordinates, decimal masks, XOR addition and alternating comparison $B$ with columns
$$
              (22,41,73,134,97,146,148,104).
$$
Let $L$ retain the strict upper triangle with ones on its diagonal. Set $\sigma(u,v)=(Lu)\cdot v$. The multiplication law is
$$
       (u,s)(v,t)=(u+v,s+t+\sigma(u,v)).
$$
Bilinearity gives associativity, exchange exponent $B(u,v)$ and square exponent $q(u)=\sigma(u,u)$. Odd means $q=1$. A comparison of one enables right multiplication by the actor. Grade alone obeys the positive turn. A repeated odd actor stays enabled and four hits restore the signed value. The native word calculation and native turn calculation are separate judgments throughout.

**Mount.** For $63,94$ install $P,U,V,x$ at grades $27,91,58,7$. Keep the other four positions. From E, the coordinate basis, this takes thirteen positive changes. From stock U, with grades $(14,13,11,7,16,32,64,128)$, it takes ten. The role $U$ always refers to the right parent. The [complete lists](data/mount.json) use zero-based actor and destination pairs.

For $z<w$ with $B(z,w)=1$ in
$$
 M=\{63,94,97,104,134,176,185,209,216,238\}
$$
install $36+z,100+z,100+w,7$ instead. The proof is uniform. There are thirty such pairs. The prior formal exchange is negative for each aligned pair. Neither a coherent sum nor a physical phase is required here.

<!-- page -->

## 22.4 · Lifting the thirty pairs

Let $T_r u=u+B(r,u)r$. For odd $r$ this is an involution preserving $q$ and $B$. For each actual basis, start with its eight transvections and extend known spellings by
$$
                  T_{T_b a}=T_b T_a T_b .
$$
[The finite construction](mount.py) finds 120 grades on each stock. Starting at $(63,94)$, applying the ten menu transvections to both entries gives all sixty ordered incident pairs. Each fixes $36,100,7$ by direct comparison.

To implement a product on a basis without external actors, suppose the current basis is $g e_i$ in the original roster notation. Acting by $g e_j$ on every member with which it compares to one gives $g T_{e_j} e_i$. The actor never has to change in that sweep. Hence process an execution list in reverse when building the basis map by right composition. Apply the old installation to the transported roster. Preservation of comparisons proves legality and the asserted grades. The largest exhibited installation has 195 hits. No optimality of these scripts is claimed.

There are also arbitrary initial signs. Each hit adds the actor's sign to the destination sign plus a known grade constant. The linear part of the accumulated sign change is invertible. The four installed signs take all sixteen values, each sixteen times across the 256 inputs. Every result below is relative to those installed values.

**Notation.** Use lower-case $x$ for the initial signed value of the moving role $X$. Upper-case letters may stand for their grades in a comparison or XOR. Write $C=PU$ and $Q=VC$. The product $QV=C$ has exactly the same sign as $PU$. In particular $P=UC$ and $Q=VC$.

<!-- page -->

## 22.5 · The bank and its complete menu

Keep the eight installed roles. In order, create five retained ordered products by hits, preserving both parents in each birth.

| Child | Product | Initial grade | Subsequent use |
|---|---|---:|---|
| $Z$ | $PU=C$ | 64 | receives $X$ |
| $Y$ | $VU=D$ | 97 | receives $X$ |
| $-P$ | $CU$ | 27 | frozen |
| $Q$ | $VC$ | 122 | frozen |
| $-Q$ | $CV$ | 122 | frozen |

Numerals use 63 and 94. Each row has comparison one. For example $CU=PUU=-P$. The ready square has thirteen occupied positions. A birth is a derived term with an extra retained position. Physical allocation or discharge of that position is a separate permission.

**After entry** the only writes are from one of $U,V,P,-P,Q,-Q$ into $X$, or from $X$ into $Y$ or $Z$. The complete version adds fixed copies of $C,D$ constructed by their original hits, each allowed into $X$. The children never act back. The actors are fixed throughout the experiment. No arbitration or acceptance of a particular sequence is stipulated.

Write
$$
       o=x,\qquad m=x+U,\qquad h=x+C,\qquad n=x+V
$$
for the four grades $7,92,71,61$. Direct substitution gives four independent odd vertices pairing to one off the diagonal. An edge sum $i+j$ compares to one precisely at its two ends and exchanges them. In circuit order $om,mh,hn,no$ the sums are $U,P,Q,V$. The other sums $oh,mn$ are $C,D$. Thus even the enlarged menu keeps the target in this exact four-vertex graph.

<!-- page -->

## 22.6 · The terminal forcing theorem

![Two service orders with the same signed service effects.](atlas/02.png)

**Theorem.** With at most eight effective writes after entry, a final grade triple $(X,Y,Z)=(7,122,58)$ forces the circuit $o,m,h,n,o$. The triple $(7,27,91)$ forces $o,n,h,m,o$. In each case the two marked changes on each child are forced, including the versions of $X$ used. This holds in both menus.

**Proof.** For the first endpoint the required displacements are
$$
  Y:\ 97+122=27=m+h,\qquad
  Z:\ 64+58=122=h+n .
$$
A child displacement is exactly the XOR of vertices from which that child received hits. Independence forces odd use of each displayed summand. This remains true at arbitrary work. It costs at least four taps. The target must visit all three interior vertices and return, costing at least four changes even with both diagonals.

<!-- page -->

## 22.7 · Why this forces the actual version

Equality leaves one visit to each interior vertex and exactly the indicated taps. In vertex order $o,m,h,n$, the initial hit rows are
$$
             Y:(0,1,0,1),\qquad Z:(1,0,1,0).
$$
Hence $Y$ must receive $m$ before $h$. The first tap toggles the comparison at $h$ to one. Likewise $Z$ requires $h$ before $n$. This proves the first order and constructs it. For the other endpoint the displacements are $n+h$ and $h+m$. The same two rows force the reverse order. This completes the proof.

In particular, for 63 first the only way out of the initial vertex into $m$ is the actual held $U$ acting on $X$. That resulting $X$ must itself be used on $Y$ before the next change to $X$. The move from $m$ to $h$ then requires a $P$ polarity. At $h$ both acquisitions use the same unchanged $X$. The second factorization proceeds through $n$ and requires $Q$ polarity and $V$. The second intermediate version acts on $Z$. For 94 first exchange the two banks.

This is continuity of a live computational value across successive uses. It does not assert that the selected right parent is itself the actor of the later tap. Report 21's direct $C$ contact has been **factored on the target**. The intermediate states are different and must be allowed. In particular this is no solution for an application forbidding intermediate disturbance.

The two taps at $h$ commute. Their chronological order is invisible even on the full signed bank. So are intervening misses. The result forces the dependence order, with exactly two possible effective interleavings once the polarities are fixed. It does not reconstruct the whole issue history.

<!-- page -->

## 22.8 · Signed effects and reference-free decoding

Let $t=0$ mean 63 first, $t=1$ mean 94 first. Write $(K,J)=(U,V)$ or $(V,U)$ accordingly and $L_i=iC$. Choose first and second left polarities $(-1)^a,(-1)^b$. List only the actors sent into $X$.
$$
                 K,\quad (-1)^a L_K,\quad (-1)^b L_J,\quad J .
$$
Along these changes $X$ takes the successive values
$$
 x,\quad xK,\quad (-1)^{1+a}xC,\quad
 (-1)^{1+a+b}xJ,\quad (-1)^{a+b}x.
$$
Indeed $K^2=J^2=C^2=-1$ and $CJC=J$. Matching both original signed outputs $xC,-x$ is equivalent to $a=1,b=0$. Matching only the final sign would also allow $a=0,b=1$.

For the children, $x$ anticommutes with $K,C,J$. Thus $(xK)(xC)=KC$ and $(xC)(xJ)=CJ$. Also $DU=-V$ and $DV=U$. It follows directly that
$$
           Y_f=(-1)^{a+t} L_J,\qquad Z_f=(-1)^{1+b}J.
$$
The signs of $L_J^{-1}Y_f$ and $J^{-1}Z_f$ are grade-zero reads on occupied values once the order is known. There is no need to preserve the original $x$ as a standard. All eight triples $(t,a,b)$ occur. Under the endpoint promise, one comparison $B(P,Y_f)=1-t$ and these two binary answers meet the information lower bound of three. Section 22.9 removes the promise. None of this measures an absolute phase.
