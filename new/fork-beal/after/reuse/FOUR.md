# F · Four inputs decide every Boolean continuation

[Report 17](REPORT.md) · [Lean theorem](Four.lean) · [Dependency log](Four.log)

## F1. The four-frame theorem

Let $F_i$, $0\le i<4$, be any four orthonormal frames of the same binary metric. Repetitions are allowed. Put
$$
 P_F(x,y,z,t)=\sum_{f\in F}g(f,x)g(f,y)g(f,z)g(f,t)=g(x*_F y,z*_F t).
$$
Then the following are equivalent.

1. The XOR of the four fourth moments $P_{F_i}$ vanishes identically.
2. Every possible atom occurs an even number of times across the four frames.
3. The XOR vanishes for **every** common per-atom weight summed over each frame.

The reverse implications are immediate. For the forward direction suppose some $v$ occurs oddly. Test with first leg $v$. In every other frame retain only atoms hit by $v$. Each retained set has odd cardinality since the XOR of its members equals $v$ and $g(v,v)=1$. It is a singleton precisely when it consists of $v$. The three remaining legs may be chosen among any hit atoms or $v$. A frame containing $v$ contributes one. If three contain $v$, use two distinct hits from the last frame as two legs. It gives zero by orthogonality, a contradiction.

So exactly one contains $v$. The other hit sets $A,B,C$ each contain at least three atoms. For $a\in A,b\in B,c\in C$, abbreviate $g(a,b)$ by $ab$. Choosing these three legs gives
$$
 (ab)(ac)+(ab)(bc)+(ac)(bc)=1.
$$
At most one of the three edges can be missing. All cross edges cannot be present. For distinct $a,a'\in A$ use legs $a,a',v$. The three sets would give $0,1,1$, with sum zero. Say $ab=0$. Both $a,b$ then see all of $C$. Choose distinct $c,d\in C$. If $c$ sees all of $B$, compare legs $(a,c,d)$ and $(a,v,d)$. The $A$ terms are both one, the $B$ terms are unchanged, and the $C$ terms are zero and one. Impossible. Hence $c$ misses a member of $B$. Likewise, using $b$ in place of $a$, it misses a member of $A$. This contradicts the triangle equation. The argument works even if some of the sets intersect. See Lean's **four_iff** and **all_weights**.

## F2. Precise compiler consequence

Consider any affine parameter cube $p\in\mathbb F_2^d$ of **reusable** cubic forms in public coordinates. Every point must already have passed the frame condition by proof. A continuation here is any fixed vector circuit of constants, public inputs, XOR, unit and this same binary product, followed by any fixed linear readout. The same atom coordinates carry all operations. A branch on a released scalar, a cross-atom transformation between products or an independent change of frame is outside this class.

Every such scalar answer is affine in $p$ **iff** every fourth moment is affine. Necessity uses the linear readout $g(\cdot,t)$ on $(x*y)*z$. For sufficiency take any affine square in parameter space. An affine fourth moment sums to zero on that square. F1 implies even incidence, so every per-atom Boolean calculation with a fixed final reader sums to zero too. This covers arbitrary circuit depth and sharing by induction on gates in atom coordinates. A function with zero sum on every square is affine by taking the square $0,p,q,p+q$. Thus this is an exact criterion for the entire language just specified.

The check is polynomial. The product table is affine in $p$. Each fourth moment is quadratic, so evaluating on $0$, the unit directions and their pair sums detects every mixed term. Multilinearity reduces vector arguments to public basis quadruples. A failure exhibits four actual products and a two-product continuation with a nonzero mixed coefficient. A pass makes *every* requested output computable by interpolation on the origin and $d$ basis points, even when direct symbolic evaluation could have exponential degree expansion.

For a stronger description, every atom membership is now affine. Only atoms in the $d+1$ interpolation frames can ever occur. If two distinct active vectors are nonorthogonal, their indicators cannot both be one. Two nonconstant affine bits with this property are complementary. Group changing atoms by their common nonzero linear part. Different groups and all fixed atoms are mutually orthogonal across groups. Within a group exactly one of two lists occurs, according to its affine bit. The two lists span the same space. Indeed, in any frame containing the first list, every vector of the second is orthogonal to all the other groups and fixed atoms, hence lies in the first span. Reverse the roles. Conversely such orthogonal two-choice groups controlled by affine bits suffice, even if the bits are correlated. These lists, their switch equations and their spans are all constructible from those $d+1$ frames. There is no bound of four on a group's dimension here.

## F3. Force and resource accounting

For fixed public inputs and readings stack the resulting answers as $Ap+a$. Further affine observations or guards $Bp=b$ can be imposed by elimination. Empty means impossible. On a nonempty record a requested bit is forced exactly when its row annihilates $\ker B$. Otherwise solving twice supplies opposing witnesses. The answer set has exactly
$$
 2^{\operatorname{rank}[B;A]-\operatorname{rank} B}
$$
members, a full cube on independent output rows with every output having the same number of extensions. The exponent is also the exact additional fixed-bit record width for recovering those answers if the chosen independent readings are actually available. Free decoding does not manufacture missing row access. An adaptive path adds the equations for its actual choices. Taking an arbitrary union over exponentially many paths has no polynomial guarantee.

This is the attained-record distinction of [December 21](../../PROVENANCE.md) applied to unknown products. Given one compiled frame, a runtime product of two unrestricted independent vectors costs exactly $r$ paid binary ANDs with XOR and fanout free. Use the orthonormal transform, coordinate AND and inverse. For necessity, the $r$ bilinear output monomials are independent modulo affine functions. Each paid gate adds at most one dimension to that span. Likewise a scalar cubic on three independent vectors costs exactly $2r$ by the disjoint-triple case of the [shared-product theorem](../../ALGORITHM.md). These are full-domain costs once the frame is available. They do not charge a constant answer on an instantiated input, or acquisition, monitoring, memory or physical installation. No separation of complexity classes follows.
