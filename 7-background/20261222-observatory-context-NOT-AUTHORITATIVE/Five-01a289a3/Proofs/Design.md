# The same 255 questions have several exact prices

O008–O010 contain more than the closure and omission problems. One group of experiments asks how to prepare a pair of systems before finding out which parity of two inputs will be needed. Another asks how to retain exact observables of a quantum system. A third counts the settings from which a controller draws questions. Here we derive the different prices using one choice of labels. The historical proofs are included in the Archives view.

## 1. The bound that uses both stations

Index nonzero parity questions by $t\in\mathbb F_2^{2m}$ and set $d=2^m$. Use a fixed nondegenerate binary pairing to write $\chi_t(x)=(-1)^{B(t,x)}$. At each station keep dimension at most $d$. The source is separable and independent of the data. No other input-dependent register survives. Require the product of the local binary answers to have mean $\beta_t\chi_t(x+y)$ at **every** input pair. Condition on the source's product component and common coins, so that the two station means factor.

With stored density $\rho_x$ and readout contraction $A_t$, define $\widehat\rho_t=d^{-2}\sum_x\chi_t(x)\rho_x$ and $a_t=\operatorname{Tr}A_t\widehat\rho_t$. Trace Cauchy–Schwarz, $A_t^2\le I$ and orthogonality give
$$
\sum_{t\ne0}a_t^2\le d\sum_{t\ne0}\operatorname{Tr}\widehat\rho_t^2
=d\left(d^{-2}\sum_x\operatorname{Tr}\rho_x^2-\operatorname{Tr}\widehat\rho_0^2\right)\le d-1.
$$
The two purity bounds are one and $1/d$. Extract the indicated character of the product law, obtaining $\beta_t=\mathbb E[a_tb_t]$ with the second station's coefficient $b_t$. Cauchy–Schwarz on the two vectors now gives
$$ \sum_{t\ne0}\beta_t\le d-1,\qquad \min_t\beta_t\le\frac1{d+1}. $$
The proof averages over the data as an algebraic device. It does not assume that the experiment receives independent uniform samples.

**Attainment.** Write the label plane over the field with $d$ elements. The trace of the determinant gives a binary symplectic form. For a nonzero pair the determinant with a variable second vector ranges over the field, and the trace is a nonzero linear functional. Each field line is therefore a maximal commuting binary subspace. Distinct lines share only zero, giving $d+1$ classes. Choose a class uniformly and prepare identical local copies of one joint Pauli eigenvector. Each writer displaces by the input Pauli. Reading $t$ from the chosen class gives signs whose initial factors cancel. For $t$ outside the class a class member anticommutes with it, forcing its mean to zero before and after displacement. Readers need no record of the class. Each nonzero $t$ therefore has strength $1/(d+1)$. For four qubits this is $1/17$ and the probability of the correct sign is $9/17$. [Archived comparison proof](archive/220)

## 2. Retaining exact observables changes the answer

On a single unknown $m$-qubit preparation allow future tests from either commuting class $L,M$, now not necessarily disjoint. Put $k=\dim(L\cap M)$. The span has dimension $2m-k$ and radical $(L+M)^\perp=L\cap M$. The generated algebra has $2^k$ central blocks with $m-k$ symplectic pairs per block. To see this, jointly diagonalize the shared independent generators. The projectors onto their sign sectors have trace $2^{m-k}$ since all nonidentity Pauli words are traceless. On each sector the remaining symplectic pairs generate all matrix units by diagonal sign selection and bit flips.

Exact recovery of sharp effects transfers products through the multiplicative domain. A representation of the resulting direct sum needs each block at least once. With $f$ flags and $D$ levels per flag the exact criterion is therefore
$$ f\left\lfloor D/2^{m-k}\right\rfloor\ge2^k. $$
For sufficiency dephase the central sectors and pack the indicated number of orthogonal sectors under each flag. For necessity an irreducible matrix block cannot be split across smaller classical choices. In the generated output algebra each required irreducible summand of its quotient must occur in at least one representing flag. This is the sharp-memory argument of P001–P003.

Expand the two rank-one basis projectors in Pauli signs and take their trace product. Shared labels alone survive. Disagreement of restrictions cancels the sum, while agreement gives $2^{k-m}$. **The reciprocal of the nonzero squared overlap equals the coherent block dimension.** At $m=4$ two distinct classes of the chosen 17 already cost all 16 coherent levels. One class needs only 16 ordinary labels. An intersection of dimension two needs four blocks of four. The bridge between strength and exact storage is the common partition. Their price functions differ.

## 3. What the number 85 actually counts

Inside every four-dimensional binary commuting class the field of 16 elements is a plane over its four-element subfield. Partition its nonzero elements into five subfield lines of size three. Thus $255=17\cdot5\cdot3$. This supplies 85 disjoint triples of the form $x,y,x+y$. No ternary setting scheme covering every nonzero label uses fewer. These triples are commuting in the stated partition. Requiring **active** triples with $B(x,y)=1$ for one fixed pairing changes the optimization. [Field tower](archive/326) · [Corrected setting hypotheses](archive/344)

## 4. Why one fixed form costs five more settings

Assign each active line positive weight so every point has incident sum one. The total is $s=85$. Unit lines are isolated. If at most $s+4$ lines suffice, removing the $s-q$ unit lines leaves $3q$ points on at most $q+4$ fractional lines. Each point needs at least two incidences, so $q\le4$.

A quadratic refinement $Q$ sums to zero modulo two on the full space by counting each monomial. Each active line sums to one under $Q$. Thus the residual point set $X$ satisfies $\sum_XQ=s-q\bmod2$, ruling out $q=0$. The XOR of its labels is zero. In the binary line-by-point incidence matrix $M$ the all-ones row cannot be a sum of rows. Such a sum would use $3q\bmod2$ rows by counting entries but $s-q\bmod2$ rows by pairing with $Q$. Each coordinate column of the labels is annihilated by both $M$ and this extra row. Hence $\dim\langle X\rangle\le3q-\operatorname{rank}M-1$.

* For $q=1$ three points admit at most one line. For $q=2$ six points require dimension three, leaving rank at most two. Two odd rows generate only two odd vectors, fewer than four.
* For $q=3$ nine points require dimension four, leaving rank at most four. Three basis lines covering nine points must be disjoint and cannot generate new lines. With four basis lines a fifth must be the XOR of three. Its weight is three only when the three pairs meet in three distinct points. They then cover six points. The fourth basis line must be disjoint and cannot occur in another weight-three sum. Five lines fall short of six.
* At $q=4$ eight lines give every point degree two. Form a simple cubic graph with lines as vertices and shared points as edges. If connected the incidence rank is seven, so the twelve labels span dimension four. The three missing nonzero points sum to zero and form an active line by quadratic parity. Its plane splits off orthogonally. If the remaining plane has zero form its nonzero points are radical and cannot lie on active lines there. Otherwise the nine points with both components nonzero require eighteen incidences, yet each active line contains at most two such points. Three would contribute pairing $1+1=0$. Eight lines permit only sixteen incidences.
* If disconnected the graph is two copies of the four-vertex complete graph. In each component the six labels span exactly three dimensions by incidence rank three and distinctness. They omit one nonzero point there. Their XOR equals that point, so the two missing points coincide. Their quadratic sums then cancel, contradicting odd parity.

The [weighted construction](archive/348) starts with ten half-weight lines in dimension four. Adjoin an orthogonal plane with basis $u,v$. For a permutation $f$ rotating the old inactive triples and fixing zero use $(x,u),(f(x),v),(x+f(x),u+v)$. Each of the three coordinate maps is a permutation since $x+f(x)=f^2(x)$. The old pairing is zero and the new plane supplies one. The two extensions add sixteen and sixty-four unit lines, yielding [90 settings](data/weighted.json).

With equal sampling probabilities every point has the same degree $k$, implying $85k$ settings. Degree one contradicts quadratic parity. The [second extension](archive/347) uses two disjoint lifted lists at each stage. On one old inactive plane $H$ pick $a\ne0$ in $H$. Define $g=f+a$ there and $g=f^2$ elsewhere. Both $g$ and $x\mapsto x+g(x)$ are bijections with zero old pairing, and $g$ differs from $f$ everywhere. Thus the two lists cover twice without repetitions. The counts are 10, 42 and [170](data/uniform.json). The [independent check](proofcheck.py) verifies every triple, activity, distinctness and all point weights.
