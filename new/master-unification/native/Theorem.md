# When can the contact code implement its own input shifts?

## 1. What is forced

The [distributed contact](https://github.com/WILLxORxBILLY/obelisk-everything/blob/698b9e129806a8346010fb2fbdc15400f938306c/new/joint-acquisition-frontier/delayed-production/ONE-TURN-DISTRIBUTED.md) and its [single-charge count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/698b9e129806a8346010fb2fbdc15400f938306c/new/joint-acquisition-frontier/delayed-production/SINGLE-CHARGE-RANK.md) implement one logical Toffoli. Does the **same code** permit the translations used in the future query? The first published rank-six code fails. This section determines exactly how often the composition works. All notation outside the executable files is ordinary mathematical notation.

**Theorem.** Let $V$ be a nondegenerate alternating binary space of finite dimension $D$ with pairing $B$. Supply a quadratic refinement $q(x+y)=q(x)+q(y)+B(x,y)$. Require six distinct grades of charge $q=1$. Actor values for $a=0,1$ are $s,d$. Target values for $(b,t)=00,01,10,11$ are $P,Q,R,S$. Assume the single issued contact $T_c(x)=x+B(c,x)c$, actor unchanged, implements $t\mapsto t+ab$ on these eight pairs. For a shift, issue a fixed word of charge-one turns on its designated role alone. Fixed actors may be chosen at design time. No data-dependent choice, temporary contact with the other role, or encoding change is allowed. The logical code must be restored at the end of each command.

Both shifts $a\mapsto a+1$ and $b\mapsto b+1$, holding the other two bits fixed, exist **if and only if**

$$
B(P,Q)=1,\qquad
B(P,R)=B(P,S)=B(Q,R)=B(Q,S)=\lambda .
$$

The minimum number of issued fixed turns is two for the actor shift. For the target shift the minimum is three at $\lambda=0$ and two at $\lambda=1$. Failure cannot be cured by a longer word. For $D\ge6$, put $K=2^{D-3}$ and $N=|q^{-1}(1)|$. Of the $N(2^{D-2}-1)K(K-2)(K-3)$ ordered one-contact codes the fraction supporting both shifts is

$$
\frac{K}{4(K-3)} ,
$$

split equally between the two prices. This is a counting ratio. Turning it into a probability requires a sampling law. Dimension six is attained for either quadratic type and is minimal. The distinction persists at large rank, where the ratio tends to $1/4$.

### Proof of the criterion and lengths

The contact table forces $S=R+d$, $B(d,R)=1$, $B(d,P)=B(d,Q)=0$ and $s$ orthogonal to $P,Q,R,S$, hence to $d$. Conversely these relations suffice. Each fixed turn preserves $B$ by expanding both arguments and cancelling the cross terms. It preserves $q$ because an effective displacement by a charge-one actor adds $1+1=0$ to the charge. Consequently the target permutation $(P\ R)(Q\ S)$ must preserve the six pair comparisons. The pair $(R,S)$ has comparison one. Moreover $B(P,S)=B(P,R)$ and $B(Q,S)=B(Q,R)$. Preservation forces exactly the displayed conditions. This gives a missing distinction in the control problem even with all charge-one actors available.

For sufficiency let $i=P+R$ and $j=Q+S$. They are nonzero and distinct, since equality would imply $P+Q=d$ and then $B(d,P)=1$. Their pairing is zero and $q(i)=q(j)=\lambda$.

* If $\lambda=1$, $T_i$ interchanges $P,R$ and fixes $Q,S$. The turn $T_j$ does the other interchange. One fixed turn has only one possible nonzero displacement, so two are necessary.
* If $\lambda=0$, all three nonzero grades in $\langle i,j\rangle$ have charge zero. Every displacement of a fixed word lies in the span of its actors. Two actors cannot contain both displacements in their span without lying in that plane themselves. Three suffice. Use the pairwise orthogonal charge-one actors $s+i,s+j,s+i+j$. On each target $x$ their turns sum their displacements, yielding
  $$x+B(i,x)j+B(j,x)i.$$
  Indeed $B(s,x)=0$. The coefficients of $s$ cancel. For $P,R$ only the displacement $i$ occurs, and for $Q,S$ only $j$ occurs.

For the actor shift, $s,d$ are distinct and orthogonal, so a single transvection cannot swap them. Its actor would have to be $s+d$, which misses both. There exists $X$ with $B(X,s)=B(X,d)=1$ and $q(X)=1$. The two independent linear equations have a nonempty affine solution set with tangent $L=\langle s,d\rangle^\perp$. If $q$ were zero on that set, polarization would give $B|_{L\times L}=0$. But $\dim L=D-2>D/2$ at $D\ge6$, impossible by nondegeneracy. Put $Y=X+s+d$. Then $q(Y)=1$, $B(X,Y)=0$ and both actors hit both operands. The two turns swap $s,d$. This part works even for codes failing the target criterion. Every word just constructed has a lawful inverse under the same stock by reversing the word.

### Proof of the count

Choose $s$ in $N$ ways. Adding $s$ toggles $q$ on $s^\perp$, so $d$ has $2^{D-2}-1$ possibilities. Choose $R$ with $B(s,R)=0$, $B(d,R)=1$, $q(R)=1$. The same involutive pairing gives $K$ choices, each forcing $S$. The silent grade set in $s^\perp\cap d^\perp$ contains $K$ charge-one points, of which $s,d$ are forbidden. Without the shift requirement this gives $(K-2)(K-3)$ ordered choices for $P,Q$. At rank four none are possible, and rank two already fails at $d$.

Fix the cross value $\lambda$. In $W=\langle d,R\rangle^\perp$, write $P=\lambda d+u$ and $Q=\lambda d+v$. These decompositions are forced by the two pairings with $d,R$. The remaining requirements are

$$
u,v\in W\cap s^\perp,\qquad q(u)=q(v)=1+\lambda,\qquad B(u,v)=1 .
$$

The plane $\langle d,R\rangle$ is nondegenerate, $W$ is nondegenerate and contains $s$. The radical of $W\cap s^\perp$ is precisely $\langle s\rangle$. In its quotient of dimension $D-4$, an ordered positive pair can be chosen in $(2^{D-4}-1)2^{D-5}$ ways. In each coset exactly one lift has the required charge because translation by $s$ toggles it. Neither lift can project to zero in a positive pair. This also excludes $P,Q$ equalling the actors. They miss $d$ while $R,S$ hit $d$, so all six grades are distinct. Double this count for the two cross values, divide by $(K-2)(K-3)$ and simplify. This derivation uses no classification by Arf sign.

### Consequence for reading the target

In a compatible code $P,Q,R,S$ are independent. Their Gram matrix in two-by-two blocks has the alternating plane on both diagonal blocks and constant $\lambda$ on both cross blocks. A radical vector with coefficients $(x,y,u,v)$ satisfies $x=y=\lambda(u+v)$ and $u=v=\lambda(x+y)$, forcing all four zero. The linear functional taking values $0,1,0,1$ on these grades therefore extends to a comparison probe by nondegeneracy. The same probe after contact reads $f=t+ab$. This proves existence, conditional on having the probe available. Applying the inverse contact restores the computational input while retaining the answer only if a separate record is allowed. Thus a nondestructive *classical* query by this recipe costs two issued contacts, one positive-or-silent read and one output bit, apart from placement and storage. A terminal query may omit the inverse. The shift words compose through every finite string by induction at command boundaries. No assertion of optimal probe acquisition or of a universal gate-routing architecture follows.

## 2. Supplied structure and failing examples

The initial binary query bank comes from [compass_matched.obl](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/exchange-and-witnesses/gamma-growth-01a2913b/physics/compass_matched.obl). Bits $a,b,t$ are its last three readings $q_{17},q_{18},q_{19}$, with $t$ varying fastest. All eight rows are admitted. The new question, commands and contact encoding are **chosen** computational extensions. The comparison table below is a second supplied historical object. There is no derivation of physical curvature measurements or of interventions on an actual spacetime from this row identification.

For the historical rank-six rows $(36,20,11,4,2,1)$, use bitmask basis order, least significant first, and $q(e_i)=1$. The first row of this table is the [historical witness](https://github.com/WILLxORxBILLY/obelisk-everything/blob/698b9e129806a8346010fb2fbdc15400f938306c/new/joint-acquisition-frontier/delayed-production/SINGLE-CHARGE-RANK.md). The other two are selected by the enumeration. Each has $(s,d)=(1,2)$. Words give fixed actor masks in issue order.

| $(P,Q,R,S)$ | Shift of $a$ | Shift of $b$ | Native execution |
|---|---|---|---|
| $(8,11,16,18)$ | $4,7$ | Impossible since $B(8,11)=0$ and $B(16,18)=1$ | [failed condition](forbidden.obl) |
| $(8,52,16,18)$ | $4,7$ | $57,7,31$ | [zero cross terms](lambda0.obl) |
| $(8,52,45,47)$ | $4,7$ | $27,37$ | [unit cross terms](lambda1.obl) |

An actuator must address the named role and access the named operands. A word pays for all attempts including misses. Intermediate operands may leave the code, stay in charge one and require exclusive access. Time is counted serially in attempts, with no physical clock, energy, coherence or latency inferred. No mandate to fire has been added. Waiting forever satisfies the static rules. The code is conditional on ordered placement. A recorded hit bit could disclose $ab$ or dephase a superposition. Neither a coherent signed lift nor a supply of the stock follows from these calculations.

## 3. Minimum repair under a stated measure

For the first code no number of extra charge-one fixed actors can repair the $b$ shift under the word contract. Changing exactly one installed code grade suffices, $11\mapsto52$ in the $Q$ slot. It is necessary because the unmodified code fails. This is a minimum in the Hamming distance of the six-entry codebook. The actual task of preparing the replacement grade has separate cost.

For the memory contract, [Futures.obl](Futures.obl) computes the all-future quotients itself with the current view and the endogenous transformations as inputs. In this separate comparison representation the case is $A'+B'+T'+aA+bB+tT$ in three orthogonal alternating planes, primed and unprimed vectors dual. Each fixed turn by $A$ or $B$ flips precisely the indicated bit. Its output is cross-checked with the historical chart and distributed code. This is a conjugacy at logical command boundaries. Internal steps carry different prices. The distributed program keeps both roles and their full code throughout.

| View and allowed shifts | Least failed merge (zero-based) | Closed record | Classes | Minimum added raw probes |
|---|---|---|---:|---|
| $f$, shift $a$ | $(0,2)$ | $(f,b)$ | 4 | $b$ |
| $f$, shifts $a,b$ | $(0,2)$, then $(0,4)$ after retaining $b$ | $(f,a,b)$ | 8 | $a,b$ |
| $ab$, shift $a$ | $(0,2)$ | $(ab,b)$ | 3 | $b$ |

Indeed $f_A=f+b$, $f_B=f+a$, $f_{AB}=f+a+b+1$. These translations commute and square to the identity. The stated records determine all continuation values and are recovered by adding the indicated pairs of answers. In the control, $ab$ and $(a+1)b$ also determine $b$, with exactly three occupied pairs. Every omitted coordinate permits a collision. The largest numbers of distinct futures behind one present answer are $2,4,2$ respectively, so the added binary widths are $1,2,1$ even with unrestricted re-encoding of the supplement. Each fixed update is an involution on the compiled quotient. In the first contract there are only four required response classes, although the distributed hardware still represents eight preparations.

With unital XOR and shared products the entire four-output panel costs one product. The four rows $0,2,4,6$ have even parity on each input and on the unit but odd parity on $f$, so affine synthesis fails. The displayed formulas reuse one product and require no further products after the repaired record. The native `derive` tree for $f$ actually costs two products. The separate native `build` search certifies the one-product budget. This distinction matters when using the output of the algorithm.

### A different price for single-resident affine storage

For a single resident encoded by an affine injection of an $n$-bit cube with $h$ independent translations, each implemented by **one** fixed F18 turn on that resident, the minimum alternating rank is $2\lceil(n+h)/2\rceil$ for $n\ge1$. This separate contract drops the charge-one restriction. Let $L$ be the tangent of the affine slice. Each nonzero displacement must equal its actor and compare positively everywhere on the slice. Thus the $h$ independent actors lie in $L^\perp$. Nondegeneracy forces total rank at least $n+h$, rounded up to even. For attainment use $h$ alternating planes with the first members as displacement axes and sum of the dual members as origin. Place the other $n-h$ axes in an orthogonal summand of dimension $2\lceil(n-h)/2\rceil$. Coefficient reads extend to linear probes. This is sharp under the stated single-turn contract even if $h=0$. At $n=3,h=1$ the minimum is four and at $h=2$ it is six. The common rank-six comparison chart in Futures.obl supports both menus. There is no inference from this bound to distributed or nonaffine storage.

### Exact stock test for the shortest implementations

Let the stock be a **specified** set of permitted charge-one fixed actors for each role. Sufficiency of the realizations above does not assume a universal stock once the following small subsets are actually supplied.

* The two-turn actor shift requires and suffices to have $X,Y=X+s+d$ as above, both hitting $s$ and $d$. Indeed neither input can move by only one such actor since $q(s+d)=0$. Both operands must be hit by both. Consequently the two distinct actors sum to $s+d$ and are mutually silent.
* For $\lambda=1$ a two-turn target shift requires and suffices to have $i,j$. They are the only charge-one points in the required displacement plane.
* For $\lambda=0$ a three-turn target shift requires and suffices to have the triple $Z+i,Z+j,Z+i+j$ for some $q(Z)=1$ with $Z$ orthogonal to all four targets. To prove necessity, the three actors are independent. Otherwise their span would have to be the charge-zero plane $I=\langle i,j\rangle$. Their three-space contains $I$, hence all three lie in its one outside coset. Call the omitted fourth point $Z$. On the coset the charge is affine because $B$ vanishes on $I$. Being one on three points, it is one throughout. Thus $Z$ is orthogonal to $I$ and the actors commute. On the targets the displacement equals
  $$
  B(Z,x)Z+B(i,x)j+B(j,x)i.
  $$
  Membership in $I$ forces the first coefficient to vanish. Conversely the remaining two terms implement the desired swap. One possible $Z$ is the original $s$.

### How much fixed stock is unavoidable at any word length?

Suppose one fixed stock can serve either role. Count distinct fixed actor values used, charging a value once across both words. Count even an already familiar grade if used as a fixed actor. Keep the data-dependent contact separate. Put $U=\langle P,Q,R,S\rangle$.

**Corollary.** For every compatible code the minimum stock is four, with exactly one exception. At $\lambda=0$, if $U^\perp$ contains no charge-one $Z$ with $B(Z,s)=1$, five are necessary and sufficient. All these minima occur simultaneously with the shortest shift lengths. The exception occurs only at rank six, when $U^\perp$ is a hyperbolic quadratic plane. This last terminology means that its two independent isotropic basis vectors have charge zero and compare positively.

**Proof.** Every stock span contains $J=\langle i,j,s+d\rangle$ by displacement. This space has dimension three, as $i,j$ are independent in $U$ and $s$ is a nonzero vector in $U^\perp$. Everything in $J$ misses $s$, which must move. This proves the lower bound four. Two pairs give the upper bound at $\lambda=1$. If $\lambda=0$ and the specified $Z$ exists, the triple $Z+i,Z+j,Z+i+j$ for the target can share $X=Z+i$ with the actor pair $X,X+s+d$ because $B(i,d)=1$ and $B(Z,s)=1$. If no such $Z$ exists, use $Z=s$ for the target and the earlier pair for the actor. The exceptional case requires $\dim U^\perp=2$. Indeed for dimension at least four the hyperplane $B(Z,s)=1$ cannot have charge zero everywhere by polarization. In a nondegenerate plane $s$ has charge one. The two grades hitting $s$ have the same charge and in the exceptional case both are zero.

It remains to exclude arbitrary four-actor words in this exceptional plane. A putative four-dimensional span equals $J+\langle Y\rangle$ with $B(Y,s)=1$. Adding $i,j$ as needed kills the $P,Q$ coordinates of $Y$. Adding $s+d$ if necessary kills its $S$ coordinate. Hence $Y=Z+gR$ for $g\in\{0,1\}$ with $Z\in U^\perp$, $B(Z,s)=1$, $q(Z)=0$. In the ordered basis $P,Q,R,S,s,Z$ use masks $1,2,4,8,16,32$. The polar pairs are $(1,2),(4,8),(16,32)$ and just the last basis vector has charge zero. Evaluating the sixteen sums of masks $5,10,28,32+4g$ gives these complete charge-one lists.

| $g$ | Available masks in the span | Failure |
|---|---|---|
| 0 | 22, 25, 51, 60 | Their XOR is zero, so their span has dimension at most three. |
| 1 | 22, 25, 33, 36, 50, 56 | The triples $(22,36,50)$ and $(25,33,56)$ are mutually orthogonal across triples. |

In the second row every fixed turn preserves the property of being orthogonal to the span of the first triple. A turn outside the triple leaves all three readings unchanged, and a turn inside is an invertible transformation of that span. But $R$ misses all three while $P$ hits $22$. Thus no word can implement the required interchange. This finishes the arbitrary-length lower bound. [Independent reduction check](stock.py) enumerates the collapsed sixteen-element spaces and checks the orbits for the two representative planes.

## 4. Next reduction

With the stock minimum settled for arbitrary freely chosen charge-one actors, what is the least cost to **obtain** that stock from a specified initial bank by permitted positive fusions, with operand custody enforced? A stock count does not prove accessibility. The archived [cyclic compiler](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md) allows a different distribution of data, helpers and routing. The local word lengths cannot be compared as end-to-end compiler costs.

The contribution relative to the cited contact count is the translation criterion, exact compatible fraction, shortest designated-role words and the one-entry correction. The general preservation and quotient arguments use standard bilinear algebra and finite automata. This is a local comparison to pinned results. No literature priority claim is made.
