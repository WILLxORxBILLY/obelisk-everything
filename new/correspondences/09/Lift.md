# II · Exactly what one central wall remembers

We use additive integral bar chains and multiplicative circle-valued cochains. A product of letters such as xxy denotes the sign $(-1)^{x(g)x(h)y(k)}$ in slot order x,x,y. A **wall** here means a pointed fusion category with associator the inverse transgression of the specified bulk at a central element, up to monoidal equivalence. This is a compactification contract. Identifying an actual laboratory wall with this construction is a separate experiment.

## Theorem II · general kernel formula

Let K be finite, $G=K\times C_2$, t the second generator. Use integral homology, positive degrees, and write $A=H_1(K)$, $B=H_2(K)$, $C=H_3(K)$, $D=H_4(K)$. Denote by $e(A)$ the number of direct cyclic factors of order exactly two in the 2-primary decomposition. For central slant $s_t:H^4(G;U(1))\to H^3(G;U(1))$,
$$|\operatorname{im}s_t|=|C/2C|\,2^{e(A)},\qquad
|\ker s_t|= |D|\,|B[2]|\,|A/2A|/2^{e(A)}.$$
Consequently a single marked central wall determines every bulk class precisely when D vanishes, B has odd order and the 2-primary part of A has exponent at most two. This test also handles odd-primary contributions to D.

**Proof.** The circle is divisible, so cohomology is dual to homology. On the normalized bar complex insertion of t in all positions with alternating signs is the shuffle with $[t]$ followed by multiplication. This uses the group homomorphism $G\times C_2\to G$, $(g,u)\mapsto gu$ and centrality. Endpoint faces cancel, adjacent faces cancel by centrality and remaining faces give the chain boundary with the degree shift. Thus $s_t$ is dual to this homology product.

Integral Künneth gives cross-product pieces $D,C/2C,A/2A$ in degree four, with Tor quotient $B[2]$. In degree three the pieces are $C,B/2B,C_2$, with Tor quotient $A[2]$. Here $H_{2j+1}(C_2)=C_2$ and $H_{2j+2}(C_2)=0$ for $j\ge0$ by the periodic resolution. On the degree-three pieces the product hits $C/2C$ surjectively and kills both others. The only issue is the Tor quotient.

For $a\in A[2]$ choose a representing 1-cycle z and a 2-chain P with $\partial P=2z$. A Tor lift is $P\times[t]+z\times[t|t]$ since $\partial[t|t]=2[t]$. This is the chain formula for the Künneth connecting term, obtained by lifting the relation $2[t]=0$ in the second factor. Multiplication by t kills the first summand already on chains by opposite shuffles. The second gives $z\times[t|t|t]$ with coefficient $1-1+1$. The triple generates $H_3(C_2)$, detected by the cubic sign. Thus the additional image is precisely $A[2]\to A/2A$, of rank $e(A)$ by cyclic decomposition. The two images are in independent cross-product summands. Taking orders proves both formulas without choosing a natural splitting.

**Sharp failure.** For $K=C_4$, D and B vanish but the order-two element in A is twice a generator. Exactly two bulk classes have the same attainable wall. There is no all-group inverse, even with all three-interval phases. The result uses standard Künneth, universal coefficients and the bar product. The explicit kernel test is the deduction used here.

## Theorem III · the cone case

Use the v6 marking $G=Q_8\times C_2$, t the nappe, x and y the quaternion characters dual to i and j, a the nappe character. Take the Q8 spin lift and independent central bit as stated input. A preferred-axis dihedral lift is a different input. Then
$$s_t:H^4(G;U(1))\ \xrightarrow{\sim}\ \ker\left(H^3(G;U(1))\to\prod_{L\le G\ \mathrm{abelian}} H^3(L;U(1))\right).$$
An explicit inverse in this basis is
$$\gamma=b\,xxy+u\,xaa+v\,yaa\quad\longmapsto\quad
\Omega=b\,xxya+u\,xaaa+v\,yaaa.$$
Sums denote multiplication of signs, bits are in the binary field. The cone C76 instance is $(1,0,0)$. This places *all eight* marked completions on one footing.

**Independent count.** For K the unit quaternions of order eight, $A=C_2^2,B=0,C=C_8,D=0$. One way to see this is the oriented sphere bundle $S^3\to EQ_8\times_{Q_8}S^3\to BQ_8$. The total space is homotopy equivalent to the spherical space form. Its first homology is the abelianization, its second is zero by duality, and its third is infinite cyclic. In the homology spectral sequence only rows zero and three survive. The potential differential from $H_4(K)$ to $\mathbb Z$ vanishes by finiteness, forcing $H_4(K)=0$ since total degree four vanishes. The fibre map on third homology is multiplication by eight by covering degree, giving the quotient $H_3(K)=C_8$. This also verifies the inputs without assuming the conjecture on Morita detection by centres.

II gives injectivity and order eight. Inserting t into the three displayed bulk signs gives the stated three cubic signs since one or three identical terms survive. To see these span all blind classes, first $|H^3(G;U(1))|=8\cdot2\cdot4=64$. The a-cube detects two values on the t subgroup. Restriction from Q8 to $\langle i\rangle$ detects four values independently. Indeed the map of spherical space forms is a cover of degree two, hence the generator of $H_3(C_4)$ maps to twice the generator of $C_8$ by the same fibre argument. Thus the blind subgroup has order at most eight.

Every abelian subgroup lies in a cyclic quaternion axis times the nappe. On an axis write r for the exponent modulo four and p for its parity. For xxy only the k-axis can contribute. There $p\cup p=\delta\lfloor r/2\rfloor$ mod two. For xaa or yaa a nonzero character on the axis is p and $\delta(r(g)a(h)/4)=p(g)a(h)a(k)/2$ modulo one. These are circle coboundaries, which can require fourth roots in the chosen cochains. Independence follows also from the cycles below. This proves III, including a recognition criterion for any coherent wall. It is consistent with the v6 resolution and blind-group proofs. We do not claim the underlying ranks or the C76 signature as discoveries.

### A short complete readout

For $p,q\in\mathbb F_2$ embed Q8 by $g\mapsto (g,px(g)+qy(g))$. Push forward the four-term cycle from QuaternionShaThree
$$Z=[i|i|j]+[i|j|k]-[j|j|j]+[j|k|k].$$
Its boundary cancels by $ij=k,jk=i,ki=j$ and $i^2=j^2=k^2$. Evaluate the *actual* overlap on these triples, inverting the third. A pair-gauge coboundary cancels because the boundary is zero. Direct evaluation gives
$$r_{pq}=b+uq+vp$$
in sign bits. Thus three graph reads recover $(b,u,v)=(r_{00},r_{00}+r_{01},r_{00}+r_{10})$. Any three suffice and the fourth is their XOR. These four responses form exactly the even binary words of length four. They detect a single bad response and cannot locate it. Identical C76 answers on all four graphs coexist with trivial restrictions of the **bulk** to the graphs. Slant inserts t outside each graph before restriction.

**Eliminate the blind-wall promise after checking coherence.** Test $f(t,t,t)=1$ and $\prod_{j=0}^3 f(i,i^j,i)=1$. The latter bar cycle is closed by telescoping and generates $H_3(C_4)$, as is seen by evaluating the cyclic cocycle $\exp(2\pi i\,r(g)\lfloor(r(h)+r(k))/4\rfloor/4)$ on it. The carry identity proves the cocycle equation. These two tests cut out an index-eight subgroup by the preceding restriction proof, hence precisely the image. This gives a five-character decoder without a marking of the splitting phases. The two tests alone are optimal for image membership by the quotient $C_4\times C_2$.

### What if the axes are unmarked?

All four quaternion graphs are intrinsic. A quaternion subgroup projects injectively to Q8, since otherwise the preimage of a cyclic quotient would be abelian. Thus it is one of the four graphs. Its nontrivial order-two class in $H^3(Q_8;U(1))$ is fixed by every automorphism. The number of negative graph readings is therefore intrinsic. It is 0, 4 or 2. Conversely $\operatorname{Aut}(Q_8)$ induces every permutation of the three axes, giving $GL(2,2)$ on characters. The shears $(g,a)\mapsto(g,a+L(g))$ act by translations on graph labels. They fix t. This affine group acts as the full symmetric group on the four graphs. The graph code is injective, hence its Hamming weight classifies the unmarked walls in the image. The same conclusion holds for bulk classes by naturality and injectivity. Even if an automorphism moves t, it can only send it to t times the central quaternion sign, which all three bulk representatives ignore. The three orbit sizes are **1, 1, 6**. In particular the C76 class needs no axis marking for recognition here. Unknown multiplication labels still have to be reconstructed, for example by Xu's method or the tested block procedure.

[Construction and cost](Receiver.md) · [Exact implementation](check.py)
