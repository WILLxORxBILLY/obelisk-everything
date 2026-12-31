# What can a private tag erase?

[Exact exchange certificates](exchange.py) · [Dimension data](exchange.json) · [Source boundary](Boundary.md)

## 1. A comparison before any odds

Keep one signed public row $x\in\mathbb Z^d$ for each distinct private tag. Reversing the whole row is invisible, a blank can be padded freely, and a permuted tag has no public name. Write the resulting pool as a sum of letters $[x]=[-x]$, $[0]=0$. Pooling places rows under distinct tags. It does not add the rows coherently.

Consider the balanced change $H(x,y)=(x+y,x-y)$. Compare two four-row pools after applying $H$ to slots 1,2 and 3,4 on each side. Permit a replacement if the resulting pools are literally equal. This requires private rematching, including blanks, with the right to hide that change from the public experiment. It requires no inner product. A step on four slots can be written $H_{\rm pair}^{-1}\Pi H_{\rm pair}$ with a signed permutation $\Pi$. The inverse divides by two only on the promised image. This is neither a bijection of all integer tables nor a native binary turn. Allow unchanged disjoint contexts.

**Theorem.** Two pools $X,Y$ agree after finitely many such replacements with the same finite extra pool present at both endpoints if and only if
$$
                 M(X)=M(Y),\qquad M(X)=\sum_{x\in X} xx^T .
$$
Here $x$ is displayed as a column. Equivalently $M$ is the complete record seen by **all** additive readings into abelian groups respecting these changes. Any individual reading may forget more. The diagonal and signs of off-diagonal terms are consequences. The proof never counts ordered pairs.

Indeed $H$ doubles $M$. Conversely, for arbitrary $a,b,c$ compare
$$
 [a+b+c]+[a]+[b]+[c]\quad\longleftrightarrow\quad
 [a+b]+[a+c]+[b+c]+[0].
$$
Both images are $[2a+b+c]+2[b+c]+[b-c]$ in different orders. It is enough to allow just this pattern. In formal differences put $B(a,b)=[a+b]-[a]-[b]$. The replacement states exactly that $B(a+b,c)=B(a,c)+B(b,c)$. Symmetry gives biadditivity and $B(x,-x)=-2[x]$ gives $B(x,x)=2[x]$. Hence
$$
 [x]=\sum_i x_i^2[e_i]+\sum_{i<j} x_i x_j B(e_i,e_j).
$$
These generators map to the independent diagonal units and symmetric off-diagonal units of the integral matrix lattice. This proves completeness without division, even for finite-valued additive readings.

## 2. Converting formal equality into actual comparisons

Expand a row of length $n=\|x\|_1$ in signed unit letters. When adding letter $j$, expand $B$ of the preceding sum and that letter by $j-2$ triple relations for $j\ge2$. Each pair needs at most one additional relation, by using $B(a,b)+B(-a,b)=0$ to reverse a sign or to evaluate a repeated axis. For $n\ge1$ this takes at most $(n-1)^2$ relations. The [ledger](exchange.py) checks the signed coefficients directly.

For equal $M$, collect the two expansions and orient the relations so $X-Y=\sum_i(L_i-R_i)$ as formal multisets. Then $X+\sum_iR_i=Y+\sum_iL_i$ literally. Start with $X$ and the common extra pool $\sum_iR_i$, regroup and exchange each $L_i$ for $R_i$. Thus at most four extra slots per relation suffice. This establishes a stable equivalence. It makes no assertion that an apparatus supplies arbitrary extra rows or admits each required private change.

**A common context can be indispensable.** One row 3 and nine rows 1 have identical $M$. Divisibility of every entry by 3 survives padding, signs, permutations, $H$, and its inverse wherever defined, since 2 is invertible modulo 3. Direct conversion is impossible. One extra row 1 suffices. The pool $(3,1,0,0)$ has the same paired image as $(2,2,1,1)$ up to permutation. Each 2 with blanks similarly exchanges for four units. We finish with ten units and return one. This example also supplies a nonadditive reading which survives the private mixer but distinguishes equal Gram matrices.

## 3. Which part really needs four slots?

Retain just the formal pair identity $[x+y]+[x-y]=2[x]+2[y]$, with sign and blank as above. The universal additive group is exactly
$$
 \mathbb Z^{d(d+1)/2}\ \oplus\
 (\mathbb Z/2)^{\,2^d-1-d-\binom d2}.
$$
Indeed $B(x+z,y)+B(x-z,y)=2B(x,y)$. The pair identity gives $B(-x,y)=-B(x,y)$. Interchange $x,z$ and add to obtain biadditivity of $2B$. Thus twice every letter has the quadratic expansion doubled. Subtract the quadratic expression from each letter. The remainder is killed by two and itself satisfies the pair identity, hence has period $2z$ for every $z$. It vanishes on zero, units and sums of two distinct units. Conversely the count modulo two of rows in each remaining parity class obeys the pair identity and evaluates independently on these remainders. This proves the direct sum. Real additive charges already ignore all those bits.

In three coordinates take the axes for $a,b,c$. Left and right have the same matrix with diagonal 2 and off-diagonal 1, but only the left contains parity 111. This is the first possible dimension. It is also a smallest witness in total nonblank rows. For a nonzero parity discrepancy, append a possible parity-zero point to make the number of discrepant classes even. All binary monomials of degree at most two sum to zero there by matrix equality. Such a nonempty set needs at least eight points. In general degree $j$ requires $2^{j+1}$ points, by splitting on a coordinate taking both values and multiplying the degree $j-1$ tests by the indicators of the two sides. The base is even cardinality. At least seven nonblank rows were necessary. The displayed exchange uses exactly seven.
