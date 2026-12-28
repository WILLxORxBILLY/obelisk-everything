# One random set for every nonincident request

The vertices are $L_x,R_y$ for two copies of the binary $r$-cube. Incidence means opposite sides with Hamming distance one. A request is any two distinct vertices. The commutator of requests is the parity of the four cross incidences. Write $q$ for a probability law on requests, $p$ for its incident mass, $g(q)$ for the optimum signed operator norm and $w(q)$ for the optimum mean-vector length with unit vectors orthogonal at every anticommuting pair of requests. The infima are $G_2,W_2$ respectively. Write $E_r$ for $g$ at uniform incidence. See [the original four-class construction](../../../../../../../../../../../../../../../../../../../../../../../../../../complex-pair-shell/README.md) and [the earlier edge comparison](../../../../../../../../../../../../../../../../../../../../../../../../../../hypercube-rate/sharp/leading/README.md).

## The cover

Give a vertex $v=(s,x)$ the component bit $c(v)=s+|x|\pmod 2$, with $s=0$ on the left. Choose independent uniform $a_i\in\{-1,1\}$, and two independent uniform buckets $b_0,b_1\in\mathbb Z/3$, independent of the tags. Select
$$
 S=\left\{(s,x):\sum_i a_i x_i=b_{c(s,x)}\pmod3\right\}.
$$
Incident endpoints share their component and their labels differ by one mod 3 up to sign. Thus $S$ is an independent set of **coordinate vertices**. Every request with both endpoints selected commutes with every other such request.

For endpoints of different components the joint hit probability is $1/9$, even if the labels coincide. For endpoints in the same component at Hamming distance $d$, it is $P_d/3$, where $P_d$ is the probability that $d$ independent fair signs sum to zero mod 3. Indeed each differing bit contributes a signed independent tag. Distinct vertices of the same component cannot have distance zero, and distance one is exactly incidence. Now
$$
 P_0=1,\qquad P_{d+1}=(1-P_d)/2,\qquad P_d=(1+2(-1/2)^d)/3.
$$
From $P_2=1/2$ the interval $[1/4,1/2]$ is invariant. Every nonincident pair is therefore hit with probability at least $1/12$, attained at distance three. This is sharp for this sampler. No optimality among all samplers is asserted.

## The same construction has two uses

**Physical.** Give the left qubits in $S$ state $|0\rangle$ and all other qubits $|+\rangle$. Every selected left $Z$ has eigenvalue one. Every selected right star is a product of $X$ on qubits in the plus state. Consequently all hit requests have absolute response one in the same state. Average and then maximize. This proves $1-p\le12g(q)$. The earlier edge-transitivity argument gives $pE_r\le g(q)$. Adding yields
$$
 \boxed{\frac{E_r}{1+12E_r}\le G_2\le E_r},\qquad
 0\le r(E_r-G_2)\le12r E_r^2.
$$

**Vector.** Give each nonincident request its hit indicator normalized to unit length in the real $L^2$ of seeds. Conflicting requests have disjoint events. The constant-one vector has inner product at least $1/\sqrt{12}$ with each of these vectors. This combines the old three costs $1+1+18$ into one cost $12$.

## Improving the incident part at finite dimension

For $r\ge3$, take a uniformly random $(k+1)$-subset $Z$ of directions, $k=\lfloor(r+2)/4\rfloor$. For an edge $(x,x+e_i)$ put
$$
 f_{x,i}=\sqrt{r/(k+1)}\,1_{i\in Z}(-1)^{Z\cdot x}.
$$
It has squared norm one. On a conflicting pair $(x,i),(z,j)$, after a possible exchange, $x+z=e_j+e_l$ with $i,j,l$ distinct. Indeed precisely one of $|x+z+e_i|,|x+z+e_j|$ is one. Conditioning on $i,j\in Z$, the third direction is present with probability $(k-1)/(r-2)$. Thus
$$
 \langle f_{x,i},f_{z,j}\rangle
 =-\frac{k}{r-1}\left(1-\frac{2(k-1)}{r-2}\right)=-b_r.
$$
Use the unit vectors $(\sqrt{b_r}, f_{x,i})/\sqrt{1+b_r}$, in a space orthogonal to the nonincident construction. This enforces all conflict zeros. Project each part of the mean on its own constant direction. For every law,
$$
 w(q)^2\ge (1-p)^2/12+p^2 b_r/(1+b_r)\ge \frac1{13+1/b_r}.
$$
The last step is completion of the square. Since $|4k-r|\le2$,
$8k(r-2k)=r^2-(4k-r)^2\ge (r-1)(r-2)$.
In particular $W_2\ge1/\sqrt{21}$ and the finite expression is strictly stronger for $r\ge3$.

## Why the clipping estimate applies at even dimensions

Work directly in the original Pauli representation with generators $Z_x$ on the left and products of $X$ on the right. A one-qubit Clifford cyclically permutes $X,Y,Z$ in the direction taking $Z$ to $Y$ and $X$ to $Z$. On an edge choose the Hermitian sign $-i$. We get $P_{ij}=-iY_iQ_j=X_i Z^{A_j+e_i}$. Split the **incidence graph** by $c(v)$. Each component uses a disjoint set of $M=2^{r-1}$ left qubits, with $M$ centers and $N=Mr$ edges. The two components are isomorphic by bit translation. The normalized whole operator is half the sum of two operators on different factors. The triangle inequality gives the upper bound by the single-component maximum, and identical maximizing signings and a tensor square of an extremal state give equality. Thus for all dimensions
$$
 B_r^{\rm amp}=\sqrt r E_r=\max_\sigma\left\|\frac1{M\sqrt r}\sum_{i\sim j}\sigma_{ij}P_{ij}\right\|.
$$
Here the superscript distinguishes the amplitude from the binary form. The crossing matrix in [the four-face proof](../../Proof.md) uses only real cross inner products, support, distinct directions, signed faces and ordinary spectral calculus. None of these steps uses an inverse over the binary field. The same proof gives $B_r^{\rm amp}<1.60576$ for **all** $r\ge5$. It follows that $r(E_r-G_2)<30.9415821312$ there. Oddness remains important for the [two-basis argument](../Proof.md) and [the entropy argument](../Frustration.md). The latter uses the star flips as a binary basis. Dropping oddness there has no justification from this split.

## The borderline dimension

At $r=53$ insert $d=1/53$ into the four-face moment inequalities. With the notation of [the price proof](../../Proof.md), its upper price is at most
$$
 \operatorname{flat}(d)+2(1-d)\max(0,-0.00004+0.070036d-1.16508d^2)<0.6369.
$$
[Compose.lean](Compose.lean) verifies the price directly by linear arithmetic on the moment constraints and applies the imported continuous polynomial bound. This yields $B_{53}^{\rm amp}<1.6057$. Squaring avoids a rounding decision.

| $r$ | Vector cost $C=13+1/b_r$ or upper bound | Amplitude cap $u$ | Certified $r-Cu^2$ lower bound |
|---:|---:|---:|---:|
| 53 | $185/9$ | 1.60570 | $391787/180000000$ |
| 54 | $144/7$ | 1.60576 | $65439594/68359375$ |
| $\ge55$ | 21 | 1.60576 | 0.8522312704 |

All three rows give $G_2\le E_r<u/\sqrt r<1/\sqrt C\le W_2$. Thus **$r\ge53$ suffices**. The least dimension of an actual separation is unknown. In the limit,
$$
 \liminf_{r\to\infty}\frac{W_2}{\sqrt r\,G_2}\ge\frac1{1.60576\sqrt{21}}.
$$
This conclusion uses $G_2$ defined with complex Hermitian normalization. A vector feasible for $W_2$ need not be a quantum state.
