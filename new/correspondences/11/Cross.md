# One shared port is exactly the scalar obstruction

[Coherent cover](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md) · [Mixed signs](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md) · [Audit](Audit.md)

## Setting

Use a binary alternating comparison B, quotienting its ambient radical if necessary. The ambient grade space in the theorem is nondegenerate. In its signed charge algebra over a characteristic-zero field containing the needed scalars, homogeneous lines are independent, multiply by grade addition and commute with sign $(-1)^{B}$. These are **conditional** signed-lift hypotheses. Use four independent grades p,q,r,s with $B(p,q)=B(r,s)=1$ and signed involutory representatives x,y,z,w. Absorb the four arbitrary endpoint signs into those letters, once for the whole experiment. Let

$$
U=(x+y)/\sqrt2,\quad V=(z+w)/\sqrt2,\quad R=UV,\quad
M=\begin{pmatrix}B(p,r)&B(p,s)\\B(q,r)&B(q,s)\end{pmatrix}.
$$

Both U and V square to one. Conjugation by U on a homogeneous word of grade t gives F18 with actor $a=p+q$. In the expansion the diagonal terms survive exactly when the two parent comparisons agree. Otherwise just the two cross terms survive, with grade t+a. Write b=r+s for V. Coherent effect means a literal product in this algebra. Full signed effect means conjugation on the **ambient** algebra. Grade effect forgets homogeneous signs. None of these definitions asserts that an encounter is issued or a coherent sensor exists.

## Theorem 1

**Two contacts admit opposite literal words of the same multiset and identical full signed effect exactly when the cross map has binary rank one.** Equivalently the two parent planes have exactly one shared port in the elimination sense of Steps 32–33. The minimum calls **per alternative** are 2, 4 or 6 as follows. A dash means impossible at every length for this alphabet.

| Cross type up to swaps and transpose | Masks in row-major low-bit order | Ports | Grade order of R | First scalar power d | $R^d$ | Minimum |
|---|---|---:|---:|---:|---:|---:|
| Zero | 0 | 0 | 2 | 2 | +1 | — |
| All ones | 15 | 1 | 2 | 2 | −1 | 2 |
| Full row or column only | 3,5,10,12 | 1 | 2 | 4 | −1 | 4 |
| One entry | 1,2,4,8 | 1 | 3 | 6 | −1 | 6 |
| Permutation | 6,9 | 2 | 2 | 4 | +1 | — |
| Three entries | 7,11,13,14 | 2 | 3 | 6 | +1 | — |

In particular **eight mixed patterns have a delayed scalar obstruction**. Noncommutation of the two signed actions does not settle the longer-word question. The number of shared ports is rank by pivoting one nonzero encounter, clearing its row and column by disagreement, and iterating. The Pfaffian of the four-parent Gram is $1+\det M$. Thus rank two requires two additional directions for independent realization in a nondegenerate bank. The four-parent restriction has rank two there. Adjoin duals for its two radical directions to attain six. Ranks zero and one need only four. A four-by-four comparison table alone does not witness independence in the singular cases.

### Proof

The four summands of $2UV$ have grades p+r,p+s,q+r,q+s. They are distinct, and the corresponding coefficients of $2VU$ acquire exactly the four signs from M. Thus $UV=\lambda VU$ iff M is constant, yielding +1 or −1. The ambient centre is scalar, since every nonzero grade anticommutes with some ambient word and coefficients cannot cancel across grades. This proves the full signed commutation criterion. It also explains why a degenerate **restricted** observer can disagree.

The transvections have distinct independent actors a,b. Their product has order g=2 if $B(a,b)=0$ and g=3 otherwise. In the first case they are distinct commuting involutions. In the second case the plane is symplectic, the three nonzero vectors cycle and the perpendicular is fixed. The bit is the parity of the four entries of M. Thus any scalar power is a multiple of g.

For the nonconstant even cases take first the full top row. Then V anticommutes with x and commutes with y. Hence $R^2=U(-x+y)/\sqrt2=xy$, with square −1. For the identity permutation pattern V conjugates x to $-xzw$ and y to $yzw$, by direct expansion. Hence $R^2=xyzw$, of square +1. The latter commutes with all four parents, but its grade a+b is nonzero. An ambient test can see it.

For odd parity put the exceptional entry at top left. If it is the only one, the other three pairs commute. Write $P=xz$ and $A=xw+yz+yw$. Then $2R=A+P$, $2R^{-1}=A-P$. Consequently $R-R^{-1}=P$, $P^2=-1$ and $R^2+R^{-2}=1$. Multiplying out gives $R^3=P$. With a unique zero at top left, $R+R^{-1}=P$, $P^2=1$ and $R^2+R^{-2}=-1$, giving $R^3=-P$. In both cases the residual grade p+r is nonzero. Its square distinguishes the two cases. Swapping within pairs or transposing M just relabels or inverts. This proves the table of first scalar powers including signs.

Reduce any words using involution. If two words have equal length n, one times the inverse of the other reduces to $R^j$ with $|j|\le n$. Equality of their signed effects forces scalarity. If $R^d=1$, no such word can be −1. Otherwise $n\ge d$, and $R^{d/2}$ versus $R^{-d/2}$ attain equality with d calls each, the very same multiset. Fixed rephasings of U,V cancel. In fact an exact multiplicative choice of ambient representatives exists for this two-generator quotient iff the sign is positive. In that case projection is injective since odd words cannot be scalar (their support has odd parent parity). For negative sign, a multiplicative choice would identify the two balanced products, impossible even after scalar rephasing. This proves the theorem.

### What independence buys

For the first two-call expansion it suffices that a,b be nonzero and distinct. When a=b the expansion has collisions. Even the same cross matrix can yield either answer. Take the same positive pair twice. With lifts $(x+y)/\sqrt2$ and $(x\pm y)/\sqrt2$ the cross matrix is the swap matrix in both examples. The plus choice commutes, the minus choice anticommutes. This example needs only a single positive plane. On the actual 7,39,103,71 square the opposite pairs also have equal actor 32. The four grades sum to zero. In a signed realization the square of the two-contact product collapses to a scalar ±1, flipped by changing one endpoint sign. Applying the independent permutation row to that square would be incorrect.

For the eight rank-one mixed cases independence is automatic from the Gram. For rank two the missing two directions matter. Even in the independent permutation case the parent-only observer sees commuting conjugations because the commutator is locally central. [Orbit](Orbit.md) calculates this loss on the supplied cycle.

## Readout and obstruction

With a permitted common signed two-route preparation, comparison with $R^{-d/2}$ and retained route distinction, the sum and difference outputs are $(A+B)x/2,(A-B)x/2$ for the competing words A,B and nonzero x. Exactly one is zero. This is an algebraic conditional witness. A constant chart lets a receiver compute a predicted sign without performing either route. The prediction cannot certify an actual order, the same signed installation on both routes, an original endpoint or a coherent readout.

For a full signed action observer after a sealed call, $A$ and $-A$ induce identical conjugations, also after any jointly chosen continuation. Induction on replies proves the same for adaptive classical branching on these observables. Order logs can separate histories if they are available. They do not verify relative sign in two worlds with identical logs and a common versus reversed sign on one route. For an exact task distinguishing the two compatible cases every deterministic decision is wrong in some world. A correct receiver with a refusal outcome must refuse this fibre. No distribution is used. On the two formal copies let P average the coordinates and let T negate the second. Then $PTP=0$ and $PT(I-P)TP=P$. This is the F09 compression identity over a field, with no experienced measure.
