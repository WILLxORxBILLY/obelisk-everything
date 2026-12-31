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

## F4. Discovering a family from a fixed panel

[Compiler](compiler.py) · [Exact inputs and outputs](compiler.json) · [Tests](compiler.log)

Here is a uniform sufficient procedure on any printed list of scalar triples. Its accepted class is recognizable without a supplied partition or frame.

1. Subtract the reference tensor. Impose the replies as linear equations on the $D=\binom{r-1}3$ alternating coordinates with unit quotient. In orthonormal coordinates the basis uses determinants of $t_i+t_{r-1}$ for triples of non-anchor indices. Eliminate. Write a remaining candidate as $w+Up$ with independent columns and free bits $p$.
2. Stack the entries of $M_x^2+M_x$ for basis elements and their pair sums. This residual $R(p)$ is quadratic as a Boolean function. Values at weights zero, one and two determine the constant, linear and mixed columns. If all vanish the current cube is exactly the reusable extensions. Otherwise project the linear system with the mixed monomials replaced by independent bits onto the $p$ coordinates. Equivalently reduce constant and linear columns modulo the span of mixed columns, then solve. Every true extension survives. Empty is definitive. On a strict dimension drop impose the new equations and repeat. At a nonzero residual with no drop return **unresolved**. A solution to the relaxation need not be a product.
3. On a closed cube, use A2 to recover frames on those same low-weight parameters by evaluating the synthesized tensors. Run F2. For the fourth moment it suffices to inspect distinct indices below the anchor, since the mixed difference on repeated arguments or a unit leg reduces to the mixed difference of the affine cubic, which is zero. Degree zero of the parameter space gives a unique reusable extension. Positive dimension gives explicit distinct extensions. This is inference about all completions of the record. It cannot validate what ran at an unobserved input.

There are at most $D+1$ elimination rounds, $O((D+1)^2)$ evaluations per round, $O(r^4)$ residual bits and binary elimination on polynomial matrices. The implementation uses nonnegative integers as bit arrays and charges their lengths. Rank is a physical dimension input charged at least linearly (if needed use a unary dimension field). The small-panel hard instances in H already exceed this size. The compiler does not call the testing enumerators. On the [peer's five-bit rank-six panel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md), all 32 words go from dimension five to zero in one projection. For unobserved rank five the relaxation stalls even though exactly six frames work.

**Sharpness.** At rank six the following eight triples, all answered zero, leave the plane with defect masks $0,256,767,1023$.
~~~
1 2 12     1 2 20     1 4 10     1 4 18
1 8 18     2 4  9     2 4 17     4 8 17
~~~
All four complete tensors are reusable. Every cubic is affine on the two parameters. The fourth moment on $1,2,8,16$ is $0,0,1,0$. Thus even multiplication followed by just one more multiplication and a linear reader can break the affine description. Below six no such plane exists. Through four there are at most two frames, and at five the 15 pairwise cubic XORs are distinct. Among planes through the reference frame, all 15 at six and 105 at seven break affinity. At eight, 4,088 of 4,123 do. These are finite censuses, separate from the general proof. The other 35 at eight have the two-group form of F2 (the 35 unordered four-plus-four partitions already give that many distinct planes).
