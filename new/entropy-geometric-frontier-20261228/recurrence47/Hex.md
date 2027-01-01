# Six exact phases from the counted crossing

## The missing interface

The [joint hexagon](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf14a519a1836880635f28abfb4647792a412032/new/joint-acquisition-frontier/delayed-production/COHERENT-HEXAGON.md) at bf14a519 couples an independently carried native grade triangle to a real clock. The phase product G accepts exactly $i-j=2\bmod 6$, outputting $i-1$. The supplied regular hexagon has $d=1/4$, $r^2=1/8$ in the counted chart. The [compiler](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf14a519a1836880635f28abfb4647792a412032/new/joint-acquisition-frontier/delayed-production/EXCLUSIVE-COMPILER.md) needs this partial table and reusable references. Does it need that prepared scale?

**No for every phase-only composition. Yes to a change of supply or operations for an indefinite positive floor at age four.** We prove both claims. The input bank here is exactly the six reusable Reentry directions of [the floor test](Floor.md). The actions here change ray. They belong to a different menu from its two-step returns.

## Eighteen products suffice

Write $b=8/21$, $B=(18,2,-2)/21$ and let $L(a,b,c)=(b,c,a)$ rotate the spatial coordinates through $120^\circ$. Form $S_{2j}=b^2 L^j B$ for $j=0,1,2$. This is one initial product and twice the two-gate contraction, using the corresponding shifted unit operands. Form $S_i=K(S_{i+1},S_{i-1})$ for odd i, indices modulo six. This costs $3(1+4)+3=18$ legal products with storage. No rotation is an additional gate. It describes the given input labels.

The even cells have slope $t=d/r=\sqrt{27/28}$, with their angles spaced by $120^\circ$. For any such triple with common depth d, radius r and $1/2<t<1$, the odd cells bisect those angles with depth $2r^2$, radius $4dr$ and slope $1/(2t)$. Their products in the same orientation return to the even rays with gain $g=32dr^2$. These statements follow on substituting the angles in K. Here
$$
 r^2=(16/21)b^4,\quad d=(6/7)b^2,\quad
 g=(1024/49)b^6=268435456/4202539929<1 .
$$
Both sets lie strictly inside the upper wall. Using one contraction per seed instead would give $g>1$.

All positive multiples $uS_i$ with $u\le1$ obey the same rule. Depth vanishes at differences 0 and 3, is negative at 4 and 5, and at difference 1 the squared ratio of depth to radius is
$$
 \frac{3/4}{t^2+1/(4t^2)-1/2}>1 .
$$
At difference 2 the actual result on $uS_i,vS_j$ is $uvg^{i\bmod2}S_{i-1}$. Thus **every** finite partial product program has exactly the peer availability, output phase and refusal, inductively even with reuse. A positive product may be arbitrarily faint. The six classes are necessary under the six fixed probes, each hitting exactly one class. A nonzero detector threshold, a new probe or a scale question can invalidate the quotient.

The [36 exact tests](hex.json) agree with the [independent peer receipt](hex-peer.log). With a separately attached grade $i\bmod3$, every admitted pair has distinct grades which add to the output grade in the three-nonzero-element plane. [Hex.obl](Hex.obl) checks the missing sheet and the three-probe repair. Given grade, at least one probe per antipodal pair is needed, and that suffices. The sign remains free over each grade. Its F09 loss is one under equal counts on a six-lap and can be arbitrarily small at positive support under other laws. The sheet is an actual operational distinction, even though all these products have **zero** native parity under the direct reduction of [Service](Service.md). The grade attachment is a separate resource.

This transfers the peer partial-term normal form and exclusive phase-only logic by induction, including absent inputs. For example $G(Y,G(G(X,1),0))$ on phases $X=3x,Y=3y$ exists exactly at $x=y=1$. No additional truth selector enters this expression. A common output address, readable availability, continued delivery and preservation of possible alternative operands are still separate obligations. Overlapping candidate outputs cannot in general be merged by XOR.

## All age-four feedback has a six-step direction law

Let any five starting signed triples be followed by $X_n=K(X_{n-1},X_{n-5})$ for $n\ge5$. These are chronological products with the current cell on the left. In the original signed coordinates $K(x,y)=A(x\times y)$ with $A=2J-4I$ and J all ones. Since A is symmetric with determinant 32,
$$
 K(K(x,y),K(y,z))=32\det(x,y,z)y.
$$
This follows by the transformation rule for a cross and $(x\times y)\times(y\times z)=\det(x,y,z)y$. [Lean](lean/Section.lean) checks the polynomial and its feedback instance. For every $n\ge10$,
$$
 X_n=h_n X_{n-6},\qquad h_n=32\det(X_{n-2},X_{n-6},X_{n-10}) .
$$
Triple determinants must be strictly positive in a continuing legal run. Directions are periodic with period dividing six from index 4. This holds even for irregular initial data.

For an infinite run put $z_n=\log h_n$. By bilinearity $z_{n+1}=z_n+z_{n-4}$ for $n\ge14$. Let $\rho>1$ solve $\rho^3=\rho+1$. The recurrence polynomial factors as
$$
 x^5-x^4-1=(x^2-x+1)(x^3-x-1).
$$
The cubic has two nonreal roots of modulus $\rho^{-1/2}$ by its discriminant and product. The quadratic roots have order six. A nonzero periodic mode with zero average would increase some phase without bound if the growing mode were zero, since log radius changes by z along stride six.

More precisely form the unstable projection
$$
 T=z_{14}+\rho^{-4}z_{13}+\rho^{-3}z_{12}
                +\rho^{-2}z_{11}+\rho^{-1}z_{10}.
$$
Advancing its indices once multiplies it by $\rho$. Hence the coefficient of $\rho^n$ in z has the sign of T and vanishes exactly at $T=0$, by the distinct-root decomposition. Positive T violates the wall eventually. At negative T summing $z_n$ along stride six gives
$$
             -\log r_n=\Theta(\rho^n).
$$
At zero T the residual order-six part must vanish by the preceding wall argument. The remaining terms are absolutely summable, giving a strictly positive limiting radius on each phase. **Conditional on infinite legality, $T=0$ is necessary and sufficient for a positive floor.** To test distinguished real data without assuming legality in advance one must also check direction signs and every wall inequality. T alone is insufficient.

## Rational input forces collapse

For rational signed triples of odd common denominator all further coordinates have odd denominator. Every $h_{10},\ldots,h_{14}$ has exponent of two at least five by the determinant identity. If $T=0$, expanding the five logarithms by prime factorization gives a linear relation among logarithms of distinct primes with real algebraic coefficients. The coefficient at 2 is strictly positive. This is impossible by **Baker's linear independence theorem** for logarithms of algebraic numbers linearly independent over the rationals (A. Baker, *Transcendental Number Theory*, chapter 2). Rational independence here follows by unique factorization. This is an explicit external theorem in the written proof. Consequently **every infinite legal age-four run from this supply loses scale doubly exponentially**, regardless of the five preparations. Report 46's parity lemma covers every rational signed unit seed and its products. Changing delay, inserting fresh sides or granting exact real inputs changes this result's hypotheses.

For the constructed stock the obstruction is elementary. Start with $X_i=S_{-i}$ for $0\le i<5$. Induction gives $X_n=g^{e_n}S_{-n}$, where the five initial exponents vanish and
$$
 e_n=e_{n-1}+e_{n-5}+((n-1)\bmod2).
$$
In particular the gains across six steps are below one from index 10. This proves negative T directly. [The exact control](hex.py) also checks 20 actual chronological products and tabulates exponents through 512. A detector floor $2^{-p}$ needs and suffices through index N precisely when $p\ge\max_{0\le i\le N}(-\log_2 r_i)$, assuming exact arithmetic and this sole threshold. Required range in bits is $\Theta(\rho^N)$, distinct from phase storage, relative precision or a physical energy law. The six phase answers repeat forever in the mathematical model while the required absolute sensitivity diverges.
