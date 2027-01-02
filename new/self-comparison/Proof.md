# Does self-application force otherness?

**Review Codex Sessions · continuing 82b8ce47 · 2 January 2027**

## 1. What the two roles force

**No unique comparison follows.** In the linear grade space the roles allow many comparisons. Requiring every Boolean product to occupy both roles under one reciprocal law forces the self-silent comparison to vanish.

The distinction matters for D1. In the preceding result the identity $B(f,r_a)=f(a)$ represented the argument $a$ by a query once the comparison was known. Recovering the assignment from the bare queries is a different F15 target. Function evaluation already determines $f(x)$ for a supplied argument $x$. It leaves open which argument corresponds to a question $g$.

Fix a binary vector space $V$ of grade expressions with XOR. Let $B(f,g)$ mean the answer to question $f$ at the argument assigned to $g$. F4 in the question slot imposes

$$B(f+g,h)=B(f,h)+B(g,h).$$

If we retain F2 reciprocity, this same law follows in the second slot by swapping. Alternatively require XOR in both slots and only diagonal silence. Expanding $B(f+g,f+g)=0$ then proves reciprocity. The ability to occupy both slots by itself does not stipulate either law.

Thus with these rules the possible tables are exactly alternating bilinear forms. Impose separation of grade profiles, as in the F8 quotient, and they must be nondegenerate. Conversely every such form works. In finite rank the assignment of each grade to the question it asks is a bijection onto the entire dual space.

**Precise prior to identification.** Equivalently let the given questions be all linear functions on a fixed space $X$. Keep those functions and their arguments unchanged. The missing assignment is an isomorphism $j:X^*\to X$ with $B(f,g)=f(j(g))$. Finiteness identifies $X$ with its double dual. Thus each perfect alternating form on the questions supplies one such $j$. The truth tables, XOR, pointwise products and function evaluation can all be held fixed while this assignment varies. If $j$ itself is declared, the comparison is already encoded in it.

\newpage

## 2. The smallest ambiguity

Use four independent binary grade expressions $a,b,c,d$. Put a one on the named edges in each list, reflect across the diagonal, put zero elsewhere and extend by XOR.

* $M$ has edges $ab,cd$.
* $P$ has edges $ab,bc,cd$.

For $t=0,1$ respectively, the four basis readings of $(x,y,z,w)$ are

$$(y,\ x+tz,\ w+ty,\ z).$$

The first and last entries recover $y,z$. Subtract their known contributions to recover $x,w$. Hence both tables separate all grades. They have the same linear questions as a set, identical Boolean closure and even the same entire named turn $T_a(v)=v+y a$. Yet $M(b,c)=0$ and $P(b,c)=1$. F15 refutes recovery on this two-case fibre. Distinct edge counts preclude a permutation of the named ports identifying the two presentations.

All perfect alternating forms of a given finite dimension are isomorphic by arbitrary changes of basis. This follows by choosing a positive pair, splitting off its plane and iterating on its orthogonal complement. Consequently the abstract type is forced at fixed rank. The comparison on particular expressions remains undecided. Indeed the full linear group acts transitively on independent ordered pairs. A natural comparison invariant under all these relabelings would have to be constant there. For independent $a,b,c$ the value at $(a,b+c)$ would equal that constant added to itself, forcing zero. Rank two is the exception. There is only one alternating perfect table in rank two. Odd rank admits none.

**Exact count.** Write $N(r)$ for the number on fixed coordinates and $D=\binom r2$. Starting with $N(0)=1$, choose any nonzero first row among $2^{r-1}-1$ possibilities. Choose its first positive partner in a fixed search order. That partner has $r-2$ unconstrained other entries. Split off this known plane. On the remaining coordinates an arbitrary perfect alternating form completes the table uniquely by undoing the elimination. Thus

$$N(r)=(2^{r-1}-1)2^{r-2}N(r-2).$$

The first three positive ranks give 1, 28 and 13,888. Rank four is minimal for ambiguity among separated grades respecting the stated laws. F2 tables on unquotiented names are a weaker problem.

\newpage

## 3. The obstruction at one product

Suppose every F9 question could also stand as an argument under that very same reciprocal comparison. Only a single product is needed to refute this proposal. Choose $a,b$ with $B(a,b)=1$. Put $h=a+b$ and demand a grade $c$ satisfying

$$B(c,x)=B(a,x)B(b,x)\qquad\text{for all }x.$$

Self-silence and reciprocity give the following three columns.

| Question | $a$ | $b$ | $h$ |
|---|---:|---:|---:|
| $a$ | 0 | 1 | 1 |
| $b$ | 1 | 0 | 1 |
| $c$ | 0 | 0 | 1 |

But XOR in the argument slot gives $B(c,h)=0+0=0$. Contradiction. There are just two input expressions, one fusion and one product. The no-product theorem requires neither separation nor finiteness. It does not put the F9 reading back into the F8 grade bank by assumption. It refutes exactly that attempted promotion.

**Stronger classification.** Drop self-silence, keep reciprocity and require representability of every product. For any $a,b,x,y$, expand the product at $x+y$ and subtract its two evaluations at $x$ and $y$. The two cross terms must cancel, so

$$B(a,x)B(b,y)=B(a,y)B(b,x).$$

If $B(p,q)=1$, take rows and columns $p,q$ to deduce $B(p,p)=B(q,q)=1$. Taking rows $p,a$ and columns $p,b$ now gives $B(a,b)=B(p,a)B(p,b)$. Thus the only nonzero possibility has rank one. The two-element Boolean algebra with $B(a,b)=ab$ attains it. Reinstating self-silence leaves only zero.

**Exact surviving class.** In a fixed finite perfect grade bank the Boolean functions that can be represented as comparison with a grade are exactly the linear functions. Necessity is bilinearity, sufficiency is finite duality. An atom in a question algebra can still evaluate a question by multiplication as in 82b8ce47. That evaluation need not be a symmetric, self-silent comparison on the entire question algebra.

\newpage

## 4. What partial comparison data force

Grant exact rows on a subspace $U$ in a finite rank $r$ bank. A supplied full named turn on axis $a\ne0$ reveals that row because its displacement is either zero or $a$. No ability to read a turn for free is assumed. Suppose at least one perfect completion exists. Put

$$c=r-\dim U,\quad t=\dim\operatorname{rad}(B|_U),\quad k=c-t.$$

Then the exact number of completions is

$$\boxed{2^{\binom c2-\binom k2} N(k).}$$

**Proof.** Split off the nondegenerate part of $U$ using the known rows. Its orthogonal complement contains the $t$-dimensional radical $R$ of the restriction. The rows of $R$ are independent in the full space, so choose $t$ partners $P$ pairing by the identity with $R$. Complete a basis by $k$ vectors $K$ orthogonal to $R$. This uses known rows only. In order $R,P,K$ the remaining matrix is

$$\begin{pmatrix}0&I&0\\I&A&C\\0&C^T&F\end{pmatrix}.$$

Here $A,F$ are alternating. In a kernel vector the first block equation forces the partner coordinates to vanish. The last then requires the $K$ coordinates to lie in the kernel of $F$. The middle equation determines the radical coordinates. Thus perfection is equivalent to perfection of $F$ alone. The free entries in $A,C$ number $\binom t2+tk$. This proves the count.

**Sharp criterion.** The completion is unique precisely for $c\le1$ or for $c=2,t=0$. For example at rank four the known row $B(a,-)=(0,1,0,0)$ permits four completions. Two known rows spanning a positive plane determine the law. Two rows spanning a silent plane leave two choices.

Thus, when exact full rows are priced as single observations, for $r\ge4$ the optimal adaptive worst case is $r-2$ rows. Choose positive partners successively using elimination. Any smaller span leaves ambiguity. Fixed choices require $r-1$ rows because a codimension-two subspace can have a two-dimensional radical, by pairing those radical directions with two outside partners. Rank two needs none.

\newpage

## 5. Sharp scalar cost

Fix a stable unknown perfect alternating law on $r$ independent binary grade labels. Each call returns one bit $B(x,y)$ for a chosen pair. This contract supplies no free vector readings, external reference or authentication. For even $r\ge4$ the exact worst cases are

$$\boxed{\text{adaptive }D-1,\qquad\text{fixed }D,\qquad D=\binom r2.}$$

**Adaptive.** From section 2,

$$N(r)=2^D\prod_{j=1}^{r/2}(1-2^{1-2j}).$$

The first factor in the product is half. The sum of the losses in the remaining factors is at most $1/6$, so the product is at least $5/12$. Hence $N(r)>2^{D-2}$ and a binary decision tree requires at least $D-1$ calls. Read the first row and its selected partner as in section 2, update the remaining entries by the known elimination correction, and recurse. In the last plane its corrected comparison must be one. This saves precisely one call. Each corrected comparison uses just one named comparison XOR a known bit. The code takes $O(r^3)$ bit operations and $O(r^2)$ storage.

**Fixed.** Every fixed comparison is linear in the $D$ independent upper-triangle entries. Fewer than $D$ leave a nonzero invisible alternating difference $H$. Every such $H$ connects two perfect laws. In a basis for its nondegenerate part, $H$ has off-diagonal blocks $I,I$ of size $s$ and zero diagonal blocks. For $s\ge2$ replace those blocks by $C,C^T$ where both $C$ and $C+I$ are invertible. Take companion blocks for $x^2+x+1$ and $x^3+x+1$, since every $s\ge2$ is a sum of twos and threes. Extend by a perfect form on the even radical. Adding $H$ preserves perfection. For $s=1$ take two radical directions and pair them with the two active directions by the identity. The resulting four-dimensional block remains perfect when its active edge toggles. Pair off the rest. Thus an invisible difference always obstructs recovery. All $D$ entries suffice.

Both costs vanish in rank two. All bounds here concern learning a supplied stable law. They give no rule selecting one from the bare calculus.
