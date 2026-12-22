# Can a purely relational object be indispensable?

**Yes, relative to a set of originals.** Every nonzero profile in the completed comparison algebra can be expressed using two other profiles. Those two profiles can themselves depend on the original we are trying to replace. A reconstruction from the remaining originals is a stronger demand.

An indispensable original has a precise role. It is the only original able to detect a particular nonzero distinction made entirely from the others. Removing it as both a generator and a probe costs exactly one four-element Obelisk charge cell.

## A four-object proof

Let every two distinct originals compare positively, with no self-comparisons. A word lists answers on the named probes $A,B,C,D$ in order. The four rows are $0111,1011,1101,1110$. The XOR of the first three is

$$u=A+B+C=0001.$$

Thus $A,B,C$ can construct $u$. Each of them answers zero on $u$. Only $D$ among the four originals answers one. Every expression made of $A,B,C$ answers zero on $u$, so none can equal $D$. Each other original is indispensable by permutation symmetry.

Without $D$ the surviving rows are $011,101,110$. All three remain distinct and active. The formerly nonzero $u$ now has profile $000$ and is indistinguishable from silence. The survivors generate eight old words, which collapse in pairs to four internal words.

| Reachable words on A, B, C, D | Answers on A, B, C |
|---|---|
| 0000 and 0001 | 000 |
| 0110 and 0111 | 011 |
| 1010 and 1011 | 101 |
| 1100 and 1101 | 110 |

The same example exhibits an ambiguity about the missing object. $D=1110$ and $D+u=1111$ agree on $A,B,C$, compare positively to each other, and either one completes the same comparison table on four originals. In the second presentation the fourth probe is itself replaced by $D+u$. The answers on the old fourth probe are shown in the original coordinates.

**Parity for ordinary inequality.** With $n\ge2$ originals, take the XOR of the $n-1$ remaining rows. On the missing probe it has parity $n-1$. On each remaining probe it has parity $n-2$. For odd $n$ this expression is the missing original. For even $n$ it is the unique distinction detected by that original alone among the originals. Thus every original is recoverable for odd $n$ and indispensable for even $n$. [General Lean proof](Clique.lean)

## Precise question and assumptions

Use the [open comparison construction](../recursive-otherness/Terms.lean) and [identification by complete profiles](../identity/Identity.lean). In the completed space $W$ two questions compose by asking whether their answers differ on the same probe. Write $+$ for that pointwise XOR. The inherited comparison $B$ is symmetric, has zero diagonal, separates profiles and satisfies

$$B(a+b,t)=B(a,t)\oplus B(b,t).$$

The binary vector space laws follow by testing on every probe. The assumptions above specify the calculus. A general symmetric, irreflexive relation need not be ordinary inequality. No assumption of time, probability or physical selection is used.

Take a finite generating set $S=R\cup\{x\}$ of distinct original profiles, with $x\notin R$. Define

$$H=\operatorname{span} R,\qquad H^\perp=\{u:B(h,u)=0\text{ for all }h\in H\}.$$

Two counts matter. $H$ describes the results constructible from $R$ when all old coordinates are available to identify them. The internally distinguishable algebra after removing $x$ also as a probe is

$$W_R=H/(H\cap H^\perp).$$

Indeed two surviving expressions agree on every remaining probe precisely when their sum belongs to this intersection. Replacing a representative by an equivalent one preserves every comparison on $H$.

## The exact alternatives

**Recoverable.** If $x\in H$, then $H=W$. Agreement on $R$ forces agreement everywhere. There is exactly one candidate for the missing object given its answers on $R$, every symmetry fixing the survivors pointwise is the identity, and $W_R=W$ up to the natural identification.

**Indispensable.** If $x\notin H$, the [double perpendicular theorem](../origin/Span.lean) supplies $u$ with

$$u\perp R,\qquad B(x,u)=1.$$

The values on $R$ and $x$ determine a profile uniquely because these generators span $W$. Thus $u$ is unique and $H^\perp=\{0,u\}$. Taking the perpendicular again gives $H=u^\perp$. Alternation now gives the essential step

$$\boxed{B(u,u)=0\quad\Longrightarrow\quad u\in H.}$$

The others generate the very distinction that they cannot detect among themselves. Conversely, if a nonzero $u\in H$ is silent on all of $R$, then $x$ must detect it by separation. No combination of $R$ can do so. This proves the equivalence without assuming a partner for $x$. [Dual.lean](Dual.lean)

There are exactly two possible realizations of the old answers of $x$ on $R$, namely $x$ and $x+u$. Both complete the same original table, and $B(x,x+u)=1$. The sole nonidentity symmetry fixing every survivor individually is

$$T_u(t)=t+B(t,u)u.$$

Its two cross terms cancel in the pairing, so it preserves comparisons. It fixes $H$ pointwise and exchanges the two candidates. These exhaust the possibilities since the images of $R$ and $x$ determine the images of all sums. [Symmetry.lean](Symmetry.lean)

This is an ambiguity between two placements in the retained completed algebra. It does not assert that both are original in one presentation. If the old answers of $x$ on $R$ are also forgotten, the two-candidate bound need not hold.

## Why the loss is exactly a charge cell

The pair $x,u$ determines the plane $C=\{0,x,u,x+u\}$. Let $L=C^\perp$. For any $t$ write

$$q(t)=(B(t,x),B(t,u)),\qquad P(t)=t+B(t,u)x+B(t,x)u.$$

Direct substitution shows $P(t)\in L$. Given $P(t)$ and the two readings one recovers $t$ by adding the same two terms. Every combination of a residual in $L$ and two bits occurs. Both coordinates respect addition. The comparison splits as

$$B(a,b)=B(P(a),P(b))\oplus \chi_B(q(a),q(b)),\qquad
\chi_B((i,j),(k,l))=il\oplus jk.$$

The labels of $x,u,x+u,0$ are respectively $01,10,11,00$. [Split.lean](Split.lean) proves the coordinates, inverse, pairing and survivor identification. [RepoBridge.lean](RepoBridge.lean) checks the labels, addition and comparison against Obelisk v6's actual `RefinementTable` and `Z2xZ2` definitions.

Since the surviving span has $B(t,u)=0$, it retains one cell coordinate. Survivor tests cannot see that last coordinate, as adding $u$ changes no surviving reading. Hence

$$W=C\oplus L,\qquad H=\langle u\rangle\oplus L,\qquad W_R\simeq L.$$

The projection uses the old $x$ as an external reference to choose representatives. Internally the equivalence classes suffice. For finite $W$, the counts are $|W|, |W|/2, |W|/4$. This is the loss of two binary coordinates. It entails no probability distribution, entropy assignment, complex amplitudes or physical destruction of a qubit.

**The previous 0011 experiment.** With the path $A,B,C,D$ and $E=A+C+D$, removing $B$ selects $x=B$ and $u=A$. The earlier count of eight used the four old probe labels. The survivors $A,C,D,E$ only distinguish four classes. Here $A$ itself becomes silent. In the complete four-object example above, only a composite distinction becomes silent.

## A sharp size bound

Let $r>0$ be the rank of the completed space and $n$ the number of distinct nonzero originals. If one is indispensable then $n-1$ nonzero survivors fit inside a hyperplane containing $2^{r-1}-1$ nonzero elements. Consequently

$$n>2^{r-1}\quad\Longrightarrow\quad\text{every original is individually recoverable}.$$

Equality can still have an indispensable original. Use every nonzero member of a hyperplane and one outsider. For a loss that leaves all surviving originals distinct and active the stronger bound is $n\le 2^{r-2}$, since there are only $2^{r-2}-1$ nonzero internal classes. The four-object example attains it at rank four.

More generally take a nondegenerate complement $L$ of rank $r-2\ge2$ and a comparison pair $x,u$ orthogonal to $L$. Start from all nonzero members of $L$, replace one $z$ by $z+u$, and add $x$. The unmodified elements still span $L$ because $z$ is the sum of two other nonzero elements. The survivors generate $L$ and $u$, and their internal classes are all distinct nonzero members of $L$. This attains the stronger bound in every even rank at least four. These bounds are written deductions. Rank here measures the entire response space, distinct from the minimum width of an edge cover.

## What is forced

In a universe whose objects are **all** completed profiles, any nonzero $x$ can be reconstructed as $y+(x+y)$ for a probe $y$ detecting $x$. Both ingredients are present under that interpretation. The smaller set of original objects is additional information. Ordinary reciprocity permits even the fully symmetric four-object counterexample.

Requiring that every object be uniquely specified *among all completed candidates by the other originals alone* is equivalent to individual recovery by the two alternatives above. Using that requirement as a premise would assume the conclusion. Requiring no nonzero profile fixed by all original-set-preserving symmetries is a separate sufficient hypothesis proved in [Parity.lean](../origin/Parity.lean). Even complete interchangeability of originals does not imply it. In the four-object example the nonzero sum of all four is fixed under all permutations.

## Replay

Run `bash check.sh` using the sibling built Obelisk v6 checkout, or pass its path explicitly. Run `bash check.sh --portable` for every proof except the repository import. The [Lean log](check.log) records the checkout, Lean 4.36.0 and the assumptions of the printed statements.

The [independent checker](verify.py) computes closures and restricted words for every marked deletion from every zero-free generating subset of the rank-four path algebra. Its [audit log](verify.log) counts 239,760 cases. Of the 11,040 indispensable deletions, 6,480 leave a silent original, 4,080 create equal surviving rows without a silent original and 480 hide a composite distinction while all surviving originals remain distinct and nonzero. The remaining 228,720 deletions preserve all sixteen profiles. These are exhaustive counts for that algebra, with no sampling or physical probabilities.
