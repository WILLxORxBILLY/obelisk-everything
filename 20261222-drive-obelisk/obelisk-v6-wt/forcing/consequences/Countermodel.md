# Two different interior maps through the same two pairs

The full [exchange axiom](../axiom/Axiom.lean#L14) admits a model in which two distinct fixed-point-free maps of the proposed form exchange the same two pairs of ports. In this model the relation of being connected by one square response also fails transitivity. The construction uses no metric. The proof below is a written argument.

## A division ring with a useful exclusion

Start with finite rational linear combinations of formal monomials $u^i v^j$ with $i,j$ nonnegative integers. Multiply by the rule

$$
(u^i v^j)(u^k v^\ell)=(-1)^{jk}u^{i+k}v^{j+\ell}.
$$

Associativity follows because the sign exponents for a third factor $u^m v^n$ are $jk+(j+\ell)m$ and $\ell m+j(k+m)$. In particular $vu=-uv$. Lexicographic comparison of exponent pairs shows that the leading term of a product is the product of the leading terms. Hence there are no zero divisors.

The elements $U=u^2$ and $V=v^2$ are central and algebraically independent. Allow denominators from the nonzero polynomials in $U,V$. This gives a domain $D$ with basis $1,u,v,uv$ over $K=\mathbb Q(U,V)$, by separating the four exponent parities. Multiplication on either side by a nonzero element is an injective linear map on a finite-dimensional space and therefore surjective. The resulting left and right inverses agree, so $D$ is a division ring.

**No two squares in $D$ sum to $-1$.** Otherwise a common central denominator would give $P^2+Q^2+R^2=0$ in the polynomial ring above with $R\ne0$. Take the largest leading exponent $(i,j)$ among the nonzero polynomials. The coefficient at $(2i,2j)$ in the sum is $(-1)^{ij}$ times the sum of the squares of the corresponding nonzero rational leading coefficients. It cannot vanish. The lexicographic comparison is only a tool for this proof.

## The ternary exchange

Use the right lines in $D^2$ as ports. Represent $z\in D$ by the column $(z,1)^T$ and $\infty$ by $(1,0)^T$. Invertible matrices act on the left. A matrix with rows $(a,b),(c,d)$ sends a finite input to $(az+b)(cz+d)^{-1}$ when the denominator is nonzero, and to infinity otherwise.

Let $F(z)=-z$ and $F(\infty)=\infty$. For distinct anchors transport $F$ from the pair $\{\infty,0\}$ to the given pair by an invertible matrix. This is possible because representatives of two distinct lines form a basis. The pair stabilizer consists of diagonal and antidiagonal matrices, acting by $z\mapsto a z d^{-1}$ or $z\mapsto b z^{-1} c^{-1}$ on nonzero finite inputs. Both commute with $F$, including on the special pair. The exchange $S_{ab}$ is therefore independent of the transport and of anchor order. Put $S_{aa}=\mathrm{id}$. Every exchange is an involution. Every projective transformation $h$ satisfies $h S_{ab}=S_{ha,hb} h$ by construction.

For $x\ne0$ the exchange $G_x=S_{x,-x}$ swaps $0,\infty$ and has the formula

$$
G_x(z)=x z^{-1} x.
$$

Indeed the matrix with rows $(0,x),(x^{-1},0)$ acts by opposite signs on the basis $(x,1)^T,(-x,1)^T$. The exchange $S_{\infty,t}$ sends finite $z$ to $2t-z$ by translation of the reference pair.

## The full axiom, including both offsets

Use the [sample, pull and push expressions](../axiom/One.lean#L21). Transport any admissible anchors to $a=\infty,b=0$. If $c\ne b$, its new value is finite and nonzero, so left multiplication by its inverse followed by division by two puts $c=1/2$ while leaving the reference pair fixed. All expressions commute with the change of frame. Both anchor orders already agree.

Write $G=S_{ac}$. For either choice of $c$, transport through $F$ and cancellation of the bijection $S_{Fx,Fy}$ reduce the axiom's equality for **all** probes $x,y,z$ to

$$
F G(L_p z)=R_q z.
$$

If $c=b$, then $G=F$ and $Gb=0$. Every active response $G_t(0)$ is infinity and is excluded. The only samples are $p=q=0$. Both offsets are identities and the equality holds everywhere.

If $c=1/2$, then $Gz=1-z$ at finite inputs and $Gb=1$. Each allowed sample is a square, since $G_t(1)=t^2$ and the extra sample is zero. For $p\ne0$, translating by $-p/2$ takes $0,p$ to $-p/2,p/2$, so $S_{0p}(\infty)=p/2$. Consequently $M_p z=p-z$, $L_p z=z-p$ and $R_p z=z+p$ at finite inputs. The last two formulas hold for $p=0$ by the identity convention. The reduced equality is $z-p-1=z+q$, which would give $p+q=-1$. This is impossible. At $z=\infty$ both sides equal infinity. This proves the full biconditional in every case.

## Failure of uniqueness

Put $J_x=F G_x$. Since $F$ and $G_x$ commute, $J_x$ is involutive. It swaps $0,\infty$. A nonzero finite fixed port would satisfy $z=-xz^{-1}x$, hence $(x^{-1}z)^2=-1$, excluded above.

Take $x=u+v$ and $y=u-v$. Then $x^2=y^2=U+V$. Both $J_x$ and $J_y$ exchange the two disjoint pairs

$$
\{0,\infty\},\qquad \{1,-(U+V)\}.
$$

Yet $G_x(u)-G_y(u)=4v$ by expanding the two products with middle factor $u^{-1}$. Thus $J_x(u)-J_y(u)=-4v\ne0$. Incidence defined by the pairs a map exchanges does not make the intersection of these two pairs unique.

## Failure of transitivity

For finite nonzero ports write $c\sim d$ when $G_x(c)=d$ for some $x\ne0$. Then

$$
1\sim U \quad\text{via }u,\qquad
U\sim (1+v)^2/U \quad\text{via }1+v.
$$

If the last port were $z^2=G_z(1)$, then $z$ would commute with $(1+V+2v)/U$ and hence with $v$. In the basis $1,u,v,uv$, commuting with $v$ forces the coefficients of $u$ and $uv$ to vanish, since those terms anticommute with $v$. Thus $z$ lies in the commutative field $K(v)=\mathbb Q(v)(U)$. There $((1+v)/z)^2=U$, impossible because the exponent of the factor $U$ in a rational function square is even. Hence $1$ is unrelated by one response to the last port.

These failures concern the proposed global incidence and single-response relation. They are compatible with the rational subline generated by each distinct triple.

## What would restore uniqueness in this class of models?

For projective lines over characteristic-zero division rings with the exchange above, normalize the two pairs to $\{0,\infty\}$ and $\{1,d\}$. An interior map through the first pair has a matrix representative squaring to $-I$. To see this, first go back to its defining frame, where the representative of $J_x$ has rows $(0,-x),(x^{-1},0)$. Change frame by conjugation, preserving that square. Swapping $0,\infty$ requires the two diagonal entries to vanish. The square then forces the representative to have the same displayed form for some nonzero $x$ in the new frame. Pairing $1,d$ means $x^2=-d$.

The only ambiguity that leaves the map unchanged is $x\leftrightarrow -x$. Indeed $F J_x=S_{x,-x}$ fixes precisely that unordered pair, so equality of the maps recovers it. Hence uniqueness of all these intersections is equivalent to every nonzero square having only its two opposite roots, in models with the square exclusion above. A root collision at a nonzero square gives disjoint pairs since the square cannot equal $-1$.

[Collision.lean](Collision.lean) checks the algebraic criterion. Distinct roots up to sign exist exactly when some two nonzero scalars anticommute. If $u v + v u=0$, then $(u+v)^2=(u-v)^2$. Conversely if $x^2=y^2$ and $x\ne\pm y$, the nonzero elements $x-y$ and $x+y$ anticommute. This criterion concerns the scalars of a division-ring model. The operations on pairs in [Quarter.lean](Quarter.lean) act at a different level.
