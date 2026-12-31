# The embedded charge-preserving receipt has sharp rank 22

[Starting contract, §7](../../REPORT-37.md) · [Arithmetic in Lean](Counting.lean) · [Independent finite exclusion](scan.cpp) · [Construction and native checks](lift.py) · [Replay](verify.sh)

**Theorem.** In the orthogonal linear lift of Report 37, the minimum ambient nondegenerate polar rank that preserves the actor charge is **22**. This is independent of the quadratic type chosen for the complement. No common symmetry of the physical wiring or common rule for choosing the hidden coordinates at different sites is assumed. The ten fixed tag reads must recover the specified bank. Adding charge preservation to the same-site polar contract raises its optimum from 20 to 22. Requiring preservation of all cross-site comparisons still gives 28.

## 1. Scope and reduction

Write $K=\mathbf F_{64}$ with $t^6+t+1=0$, $Y=\langle1,t,t^2,t^3\rangle$, $U=Y\oplus K$. The tag sent by site $i\in K^\times$ projects to $(y,iy)$, a vector of $G_i\le U$. Each graph contains all 15 nonzero $y$ values. The total required nonzero image is
\[
 S=Y^\times\times K^\times,\qquad |S|=945,\qquad |U\setminus S|=79.
\]
The payload is the original nonsingular eight-space. Its orthogonal complement $V$ holds the tags and has quadratic form $q$ whose polar form is nonsingular. Only ordinary binary nondegenerate quadratic spaces are considered. Cost is rank of this ambient space, excluding any wires, controls or reservoirs. Fixed linear tag readings give a surjection $R:V\to U$ since $S$ spans. At each site we require a linear section on $G_i$ whose image has zero charge. Indeed charge preservation of a lifted actor means its tag has zero charge. Even if the installation is specified solely on positive actors, all 15 nonzero $y$ occur at each site. For each of the four basis directions choose any positive actor with that $y$. Its tag has zero charge. The four chosen tags are mutually polar-orthogonal by same-site polar preservation, since the payload comparisons already give the prescribed answers. Their span is totally singular, with the four corresponding independent graph vectors as its image. This produces the required linear section even if the original actor-to-tag assignment was nonlinear, depended on $x$, or was supplied by a table. No claim here covers a different nonlinear readout of the tags.

A nonsingular quadratic form in dimension $2m$, including an affine translate and an added constant, takes value one $2^{2m-1}\pm2^{m-1}$ times. Squaring the sum of its signs and grouping by translation gives $2^{2m}$ since each nonzero translation produces a balanced derivative. At tag dimension ten, $R$ would be invertible and at least 496 output symbols would have charge one, but only 79 are outside $S$. Smaller dimensions cannot span. A nondegenerate alternating form has even rank, so the only remaining candidate below 22 is $\dim V=12$.

## 2. The hidden plane

Let $D=\ker R$, of dimension two, and use $B$ for polarization on the space under discussion.

**Polar-isotropic kernel.** On $D$, $q$ is linear. Pick $v$ with $B(v,d)=q(d)$ for all $d\in D$, possible by nonsingularity. Every point of $v+D^\perp$ has charge independent of its choice of preimage modulo $D$. On $(v+D^\perp)/D$ the induced affine quadratic has nonsingular eight-dimensional polar part. It therefore excludes at least 120 symbols, impossible since at most 79 are outside $S$. This argument needs no linearity of the sections.

**Nonsingular kernel.** Write $V=D^\perp\perp D$ and identify $D^\perp$ with $U$ by $R$. Denote its nonsingular quadratic form by $Q$. Each section amounts to a linear map $h_i:Y\to D$ satisfying
\[
 Q(y,iy)=q_D(h_i(y)).
\]
Thus each restriction has polar rank zero or two. In rank zero the number of ones is zero or eight. In rank two $h_i$ is onto. The number of ones is four for a split plane and twelve for an anisotropic plane.

### Excluding a split plane

Set $W=0\oplus K$. The polar restriction $B_W$ is nonzero, since a six-space cannot be isotropic in a nonsingular ten-space. The polar restrictions to the graphs, pulled back to $Y$, are alternating matrices whose entries have binary degree at most two in $i$.

The matrices on $i\ne0$ span dimension at least two. Otherwise their rank bound supplies a common radical vector $u\ne0$. For any $z\in Y$, $B((u,iu),(z,iz))$ then vanishes for every $i\ne0$, hence for every $i$. Here and below, a function supported only at zero in six variables is zero or has degree six, by its unique multilinear expansion. Polarizing in $i$ gives
\[
 B_W(w,rw')=B_W(rw,w'),\qquad r=z/u.
\]
Choose $r$ of degree six, possible since its proper subfields together have only ten elements and $Y/u$ has sixteen. Multiplication by any field element is a polynomial in multiplication by $r$, so all field multiplications are now self-adjoint for $B_W$, so $B_W(w,w')=B_W(1,ww')$. Alternation and surjectivity of squaring force $B_W=0$, a contradiction.

Choose two independent entry functions. Each and their sum has weight at least sixteen on the full 64 indices. Indeed a nonzero polynomial of degree at most two has a top monomial whose chosen variables, for every fixing of the other variables, give at least one nonzero evaluation. Their three weights sum to twice the union size, so at least 24 indices are in the union. Deleting index zero leaves at least 23 rank-two graphs. In the split case the total weight in $U$ would be at most $23\cdot4+40\cdot8+79=491<496$.

### Excluding an anisotropic plane without any search

The decisive extra fact is that each restriction has a **linear zero set**, namely $\ker h_i$. For a fixed $y\in Y^\times$ and $z\in Y$, write $r=z/y$ and define on $K$
\[
 f(w)=Q(y,w),\qquad
 g(w)=Q(z,rw)+Q(y+z,(1+r)w).
\]
If $f(w)=0$ and $w\ne0$, take $i=w/y$. Since $h_i(y)=0$, the last two terms agree. Consequently $(1+f)g=0$ identically, including $w=0$, by degree at most four. Write $A=B_W$ and $N=\operatorname{rad} A$. The polar part of $g$ is
\[
 B_g(w,d)=A(w,d)+A(rw,d)+A(w,rd).
\]

**If $A$ has rank two or four**, pick $y\ne0$ so that the derivative of $f$ along $N$ is a nonzero linear functional of the direction. This is possible because the derivative is $Q(0,d)+B((y,0),(0,d))$ on $d\in N$. The second term as $y$ varies spans $N^*$ because a direction in $N$ annihilating all of $Y$ would annihilate all of $U$, contradicting nonsingularity unless that direction were zero. At most one fibre of this surjective linear map is excluded, of size at most four. Let $L\le N$ be the kernel of that derivative. The zero set of $f$ affinely spans $K$. In coordinates along a direction of derivative one it is the graph of a nonaffine quadratic function of five coordinates, since $A\ne0$. A proper affine hyperplane containing that graph would either constrain all five free coordinates or express the sixth as an affine function. Both are impossible. For every $d\in L$ the affine difference $g(w+d)+g(w)$ vanishes on this entire graph and hence everywhere. Thus $B_g(-,d)=0$. The formula above forces $rd\in N$ for every $r\in Y/y$.

For rank four this would put a four-space $(Y/y)d$ in the two-space $N$ for any nonzero $d\in L$. For rank two, $\dim N=4$ and $\dim L=3$, so $(Y/y)d=N$ for every nonzero $d\in L$. Fix one such $d_0$. All eight ratios $L/d_0$ stabilize $Y/y$ by multiplication into itself. These stabilizing scalars form a subfield, since nonzero inclusions are bijective and the scalars are closed under sums and products. Its degree divides both four and six. Its size is at most four, a contradiction.

**If $A$ has rank six**, take $y=1,z=t$. The only degree-at-most-two functions $g$ with $(1+f)g=0$ are $0,f$. To see this, put the quadratic part of $f$ into symplectic coordinates $x_1x_2+x_3x_4+x_5x_6$. In degree four every cross-pair term of $g$ must vanish, since multiplying it by the remaining pair gives a unique monomial. The coefficients on the three matched pairs must agree, by the equations on unions of two complete pairs. Subtract a multiple of $f$ to leave an affine function, which still obeys the equation since $(1+f)f=0$ as functions. It must be zero since the coefficient of any single coordinate is isolated by adjoining a disjoint complete pair to make a degree-three term, and $f$ has a zero by the weight formula. Thus $B_g=\lambda A$. By the formula above, multiplication by $t$ has adjoint multiplication by $t+(1+\lambda)$. Self-adjointness is impossible by the alternation argument already given. The other possibility has the same annihilating polynomial as multiplication by $t$, yet $(t+1)^6+(t+1)+1=t^4+t^2\ne0$. This closes the last case.

The exclusion also works for any four-space $Y\le K$ by taking $y\in Y\cap t^{-1}Y$ nonzero and $z=ty$ in the final case.

## 3. Independent finite check

For the specified $Y$, [scan.cpp](scan.cpp) gives a different proof of the anisotropic exclusion after the rank-two count. If $s$ graphs have rank two and $a$ graphs have weight zero, the weight on $S$ is $504+4s-8a$. Since $s\ge23$ and total weight is at most 528, at least nine graphs have weight zero. Choose five of them. Relabel by $i\mapsto(i+i_0)/(i_1+i_0)$, a change of coordinates $(y,w)\mapsto(y,(w+i_0y)/(i_1+i_0))$ preserving nonsingularity. Two chosen indices become $0,1$. One index among the 64 may now be absent, in any position.

Enumerate $\binom{62}3=37,820$ triples. Restriction to each of five graphs uses the four basis points and six pair sums, giving linear equations on 45 mixed and ten linear coefficients. Nullities 5–8 have counts 29,960, 7,240, 320, 300. Enumerating the 1,502,020 nonzero solutions with multiplicity gives 178,460 nonsingular forms. Only 1,120 vanish on nine or more graphs. Every one of these meets even the necessary weight test (0, 8, 12) on just **36** of the 64 indices, where 63 are required. [Independent Python](shape.py) verifies the initial nullity census. [Lean](Counting.lean) verifies the counting implications, an affine-span implication and the final single-bit repair. It does not formalize the finite scan or the complete field argument.

## 4. Attainment and the surviving gap

Use $V=K^2\perp\mathbf F_2^2$ with $q(u,v,s,r)=\operatorname{Tr}(uv)+sr$. Lift by
\[
 t_i(a)=(y,iy,c,c),\quad c=\operatorname{Tr}(iy^2).
\]
Squaring is binary-linear, so each lift is linear. Its charge is identically zero and its image is polar-isotropic. Ten trace-dual probes read $(y,iy)$. The total ambient dimension is $8+12+2=22$. The correction coordinate depends on the site and actor. It costs a whole hyperbolic plane, even though the two placed bits agree.

An actual F18 hit writes this tag into the recipient in the **same** step. It needs neither an old-payload copy nor a separate logging transition. It does require the indicated live actor and a clean tag, and the recipient or another retained record must remain readable. The inverse deletes the tag. Charge preservation constrains values. It has no means to determine whether the recipient was the real cell or its equal-valued shadow, or which sensor supplied a scalar. [The native trials](lift.py) give the same projected word for both routings before undo. A diagnostic on the actual independently located cell separates them, subject to exactly the additional placement hypothesis under examination.


### Two installed positions in the native control

[Hit](Hit.obl) and [Shadow](Shadow.obl) give both positions identical payloads and use a single expression body. Only the supplied actor placement and corresponding expected judgment data can differ. Position 26 and shadow position 27 receive one command each, with the zero actor on the unselected position. The observed word is the ten tag readings on the sum of the two results. One inverse command per position restores the inputs. There are four total turns, one profile sum, 26 declared names including 22 fixed dual probes, and a $26\times26$ comparison table. The harness evaluates 22 probe rows across seven values, costing 154 scalar comparisons including the ten released bits. The probe columns for the two distinct physical positions are private diagnostics here. Their association with actual hardware is an extra premise. Source judgments check one probe row of the seven values. The Python verifier checks all 154 entries, checks input hashes, and reverses each judgment separately.

| Trial | Position 26 | Position 27 | Released |
|---|---|---|---:|
| Actor 17 tagged 26 | 1 to 16 | 1 | 417 |
| Private variant | 3 to 18 | 3 | 417 |
| Tag 26 routed to shadow | 1 | 1 to 16 | 417 |
| Tag 27 at its own position | 1 | 1 to 16 | 433 |
| Stale tag in initial shadow | 1 | 1 | 417 |
| No hit | 1 | 1 | 0 |
| Different actor 19 tagged 26 | 1 to 18 | 1 | 417 |

This pair experiment uses prepared actors and genuine payload updates under the native evaluation semantics. Only two of the 63 positions are connected in it. The independent check covers all 63 lifted maps. Neither the command order, the original preparation, delivery nor the rank of the actual hardware is inferred from the source file. The quoted ambient rank concerns an interface satisfying all allowed inputs. A device specialized to seven selected trials can have a different cost.

## 5. A sharp drop back to rank 20 for isolated undo

Drop preservation of comparisons between distinct actors at the same site, and permit a nonlinear table for the prepared lift. Keep the original charge, ten fixed reads, any clean first input and its exact immediate inverse by the same actor. Then the minimum full rank is **20**. The ten-dimensional tag obstruction in §1 is unchanged. For attainment choose the ten output bits $u$ themselves as the first ten tag coordinates, with split quadratic $q_0(u)$ equal to the dot product of their low and high five-bit halves. Append two bits $(q_0(u),q_0(u))$ in a hyperbolic plane. Every tag has zero charge. The new payload and tag are correct at the first step by orthogonality, and the transvection undoes itself.

There is an explicit failure of continuation. At site 26 the tags on actors 17 and 136 have output masks 417 and 344. Their mutual polar pairing is one while the two original actors pair to zero. From a clean payload 9 the first turn takes 9 to 24. The next original actor 136 must take 24 to 144. The altered pair instead makes that second turn silent. [The checker](lift.py) verifies the exact counterexample. Thus the gap of two dimensions pays for preservation in actual sequences of different actors under this within-site contract. It does not cure a physically redirected actor.

In this fixed-lift interface the same-site polar condition is itself necessary for all two-step continuations. For distinct positive actor values $a,b$, choose a payload $p$ with $B(a,p)=1$ and $B(b,p+a)=1$. These are two consistent linear constraints since distinct nonzero binary vectors are independent and the original polarization is nonsingular. If the tags pair to one, the second hit becomes silent. Equal actor values with one fixed lift already pair to zero by alternation. Thus exact execution on all clean starts and all two-hit continuations forces the orthogonality used in §1. In the other direction, the rank-22 section keeps the accumulated tag orthogonal to every subsequent actor tag at that site, giving the original payload transitions at all lengths by induction. Recovering the order of those transitions remains a separate question.
