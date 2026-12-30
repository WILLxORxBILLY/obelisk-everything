# 27 · The same second moment, three different experiments

[Observer 03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-03.md) · [04](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-04.md) · [05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-05.md) · [Bivector lift](../../structure/planes/README.md) · [Fixed spectrum](../../geometry/README.md) · [Clifford replay](replay.py) · [Ledger](rays.csv) · [Lean](Bridge.lean)

**Results.** All twelve minimum designs have exactly the proposed $1/80$ excess in $S+T/8$. Inside the full preparation polytope the price of retaining a shared design has an exact variance formula. For the two hidden orbits the first distinction takes three labeled tables, nine individual passive calls, or five lifted points observed up to a simultaneous unitary. The last experiment has total variation $99/625$ at five and zero at four. If only mutual cosines are available, no sample size suffices. At the crossing all twenty signed cut directions together are excluded even with unrestricted radii, signs and masses, with a stability bound in §6.

## 1. What the original preparation forces

Use the passive simultaneous responses of Observer 03. Five fair signs with correlations $-1/5$ have $\mathbb E(\sum Z_i)^2=1$. Each sum is odd, so the sum is $\pm1$ almost surely. Append $Z_5=-\sum_{i<5}Z_i$. This coordinate is derived. The sign second moment becomes $(6I-J)/5$ with J all ones. For any balanced sign vector w the squared inner product with Z is 36 on its unoriented cut and 4 otherwise. Its expectation is $36/5$, forcing exactly $1/10$ per cut.

Index the ten cuts by edges e of the five original addresses. The representative $r_e$ is the sign vector positive exactly on $e\cup\{5\}$ divided by $\sqrt6$. Write $v=Z/\sqrt6=\sigma r_e$, $b_e=\mathbb E(\sigma\mid e)$. Then $|b_e|\le1$ and fairness is exactly $\sum_{e\ni i}b_e=0$ at every address. Summing the five equations gives zero total bias. The unsigned incidence matrix has rank five since a row dependence changes sign along each edge and vanishes on a triangle. The box therefore has five affine degrees of freedom. A ten-atom minimum selects exactly one orientation per edge. The plus edges have degree two everywhere, giving the $4!/2=12$ labeled pentagons. They are also the only extreme laws. For $x=(1+b)/2$ a fractional component at a vertex must have minimum degree two by integrality of residual degrees and independent columns by two-sided perturbation. Consequently it is a cycle, necessarily odd by alternating perturbation. Residual degree one on each such cycle requires an even number of them, impossible on five vertices.

Averaging the product of the three signs at original addresses outside e gives $-2b_e/5$. Indeed the representative product is negative for e itself and the three disjoint edges, positive on the six neighbors. The sum of biases on the neighbors is $-2b_e$ and on the disjoint edges is $b_e$. This is a complete third-order coordinate system for the previously invisible choice.

## 2. Equivariance and normalization

Write $u=\mathbf1/\sqrt6$ and $P=I-uu^t$. Both $v$ and the uniform signed axes of any orthonormal basis of $u^\perp$ have mean zero and second moment $P/5$. Send them to $\alpha=u\wedge v$ and to $U=H(\alpha)$ by Report 07. This is an isometry, using $\tau=\operatorname{tr}/4$ for matrices. All pair wedges vanish. In bivector coordinates C is one fifth the projector onto the star, $\mathbb E P_\alpha=uu^t+P/5$ and $A=uu^t/5$ in Report 07. Thus $C=L_A$ and the symmetric-square defect is zero. The replay checks $\mathbb E(U\otimes U)=I/5$ **on the symmetric square** directly.

For explicit coordinates put
$$
 a_i=e_i-\tfrac15\sum_{j<5}e_j+(1,1,1,1,1,-5)^t/\sqrt{150},\quad i<5.
$$
The columns $(a_0,\ldots,a_4,u)$ are orthonormal with determinant one. Choose the Clifford convention $H(u\wedge a_i)=\Gamma_i$, with generators $XI,ZI,YX,YZ,YY$ in Pauli tensor notation. This specifies the lift using the adapted frame, including its orientation convention. Permutations of the first five coordinates permute the $a_i$ identically. Conjugation by $(\Gamma_0-\Gamma_i)/\sqrt2$ gives **minus** the transposition $(0i)$ on the five generators by anticommutation. Hence the unitary $(\Gamma_0-\Gamma_i)(\Gamma_0-\Gamma_j)/2$ gives the exact paired turn $(0i)(0j)$, rightmost first. All admitted even permutations follow. Their action is by conjugation, without a need to choose a multiplicative section of implementing unitaries.

[Even.obl](Even.obl) and [native.py](native.py) independently realize the twelve ordered pairs of distinct swaps on the binary frame $[1,2,7,11,15]$ using actors formed by adding the exchanged frame elements. Four comparison coordinates recover every output. The 48 judgments pass, each reversal fails in isolation, and closure on addresses gives exactly $A_5$. The native test checks the address action. The Clifford sign choice, the observer's admitted menu, the sampling protocol and the physical spectrum are separate inputs. The geometry gives an equivariant comparison of laws, with no identification of instruments or additional topology.

## 3. The price and its exact dependence on context

For the supplied physical operator $(I+\sqrt2 U)/4$ and cosine $m=v\cdot v'$ the product before division by 16 has characteristic polynomial $(t^2-2(1+2m)t+1)^2$. This follows from the two involutions or [Report 16](../../support/codes/README.md). Put $s=64S$. Averaging the two roots, including contacts, gives
$$
 s=\mathbb E\,4m_+(1+m),\quad 16T=1+s,\quad S+T/8=(3s+1)/128 .
$$
In a minimum design the off-diagonal cosines are $\pm1/3$, and zero mean forces three positive and six negative entries in each row. The positive graph is Petersen, verified by the adjacency identity $A^2=2I-A+J$ and direct enumeration in [check.py](check.py). For W the row is $1,-1,8\times0$.

| Law | $s$ | $S$ | $T$ | $S+T/8$ |
|---|---:|---:|---:|---:|
| W | $4/5$ | $1/80$ | $9/80$ | $17/640$ |
| Each minimum | $4/3$ | $1/48$ | $7/48$ | $5/128$ |
| Fair on both signs of every cut | $6/5$ | $3/160$ | $11/80$ | $23/640$ |

The angular remainder in the fixed-spectrum gap is $24(-m)_+(1+m)$ here. Its expectation is zero on W and $16/5$ on each minimum, accounting for the full difference $(16/5)/256=1/80$. The latter violates the old budget by $1/30$. Covariance does not determine the distribution of a pair's inner product.

**Bilinear identity.** For any two laws on the twenty rays put w equal to the line masses, h to the plus-minus mass differences, and $\bar v$ to the mean. Use independent draws, one per law. Since the representative Gram D has entries $\pm1/3$ off the diagonal,
$$
 s(P,Q)=8/9+(28/9)w\cdot w'+(8/3)\bar v\cdot\bar v'+(4/3)h\cdot h'.
$$
Expand the price as $2(|m|+m^2)+2(m+m|m|)$ and separate same-line terms. Also $m^3=m/9+(8/9)m\mathbf1_{\rm same\,line}$. For two fair preparations this gives
$$
 s(P,Q)=6/5+b\cdot b'/75
       =6/5+\tfrac32\langle M_3(P),M_3(Q)\rangle,\qquad M_3(P)=\mathbb E_P v^{\otimes3}.
$$
Thus every fair preparation is infeasible, with the least price at zero bias. With a random conditional preparation indexed by L, independent draws given L have **more** mean $S+T/8$ than separate draws of L, by exactly
$$
 \frac{\mathbb E\|b_L-\mathbb E b_L\|^2}{3200}
 =\frac9{256}\mathbb E\|M_3(P_L)-\mathbb E M_3(P_L)\|^2 .
$$
For either uniform six-design orbit the increment is $1/320$. The shared experiment averages conditional prices. Only the separate experiment evaluates the quadratic functional on the marginal law. These are conditional sampling assumptions. No latent randomizer is forced. The zero-bias law agrees even with W's zero cubic tensor, but $\mathbb E m^4=1/9$ there versus $1/5$ on W. This last statistic uses independent draws from the respective law.

## 4. A single cubic test for descent

Assume only an exchangeable sequence on these twenty rays extendible to arbitrary lengths. For distinct slots put
$$
 p(m)=m+m^2-1/5+\tfrac9{16}(1-m)(m^2-1/9).
$$
Then $\mathbb E p(m)\ge0$, with equality **if and only if** the entire law is a mixture of independent repetitions of the twelve minimum preparations, using one shared design. Degree three is minimal among polynomial cosine tests, even with all lower moments given. The unbiased twenty-ray product matches those lower moments.

Indeed the last summand is exactly the indicator of $m=-1$ here. On any probability P, independent sampling gives
$$
 \mathbb E_{P^2}p=\|\bar v\|^2+\tfrac89\sum_e(w_e-1/10)^2+\tfrac12\sum_e(w_e^2-h_e^2).
$$
Vanishing forces fair means, uniform cuts and one sign per cut, precisely §1. For a symmetric batch of size N let $P_N$ be its empirical distribution. Including the identical slot with probability $1/N$ gives
$$
 \mathbb E p(m_{12})=\frac N{N-1}\mathbb E\mathbb E_{P_N^2}p-\frac9{5(N-1)} .
$$
The resulting lower bound is attained exactly at multiples of ten, by uniformly permuting equal multiplicities from any minimum design, or mixtures thereof. Equality requires each empirical distribution to be such a design, forcing divisibility. For arbitrary extensions take a weak limit of the laws of $P_N$ on the finite simplex. For every fixed k, sampling slots with replacement changes the k-slot law by at most $\binom{k}2/N$ in total variation by the collision bound. Thus the limit mixture of products agrees on every k. The nonnegative identity forces its support on the twelve solutions at equality. This is the observable representation argument of Observer 05 in the cosine experiment. It needs the twenty-ray hypothesis.

### What the calls recover

The stabilizer of a labeled pentagon is dihedral of order ten and all its vertex permutations are even. Complementing it takes a step-one cycle to a step-two cycle by multiplication by two mod five, an odd permutation. Thus there are two even orbits of six exchanged by $b\mapsto-b$. Under a **uniform** shared even turn every edge bias has mean zero in either orbit by transitivity. All even products agree by complementation. Full one- and two-table laws therefore agree since the signed table probabilities are affine in b. Given a fresh independent uniform turn per preparation both hypotheses give the same product law at every length.

The exact TV with **three complete labeled tables** is $6/25$. The three cut labels are independent uniform edges. Given them only the third orientation product differs between the two hypotheses, so expanding the three binary indicators gives conditional TV equal to the absolute first-orbit expectation of that product. It is zero unless the three edges form a simple path of length three. Indeed a repeated edge reduces to a single bias and every other three-edge simple graph on five vertices admits an odd permutation preserving the edge set (exchange two leaves, two triangle vertices or the ends of an isolated edge). This exchanges the orbits, which have opposite third products. Exactly $6(5!/2)=360$ of the 1,000 ordered triples are paths. Each gives absolute expectation $2/3$ by the calculation below and permutation symmetry, proving the value.

Under one retained turn take edges $01,12,23$. Exactly one cycle contains them and it lies in the first orbit. Expand the product of their inclusion indicators $(1+b_e)/2$. The difference between orbits gives third bias moments $2/3,-2/3$. Taking the complementary sign triple on a separate table for each edge gives means $-16/375,+16/375$. The [complete enumeration](reuse.csv) of $10^3$ choices bounds the absolute means by $16/375$. Along any adaptive leaf conditional table probabilities multiply. Fewer than three informative tables cannot separate. Every informative table needs three calls, by the common pair law. At exactly nine calls differences require three distinct addresses per table on three tables. In the probability of one prescribed answer triple only its cubic term depends on the design, with coefficient $\pm1/8$ by expanding indicators. All lower products cancel between hypotheses. The absolute leaf difference is at most $2(16/375)/512$. Summing over at most 512 leaves and halving gives TV at most $16/375$, attained by the path. Randomization averages deterministic tests. This uses the passive table contract.

## 5. A different experiment, with addresses removed

Observe an ordered list of k lifted matrices only up to one simultaneous unitary. All cosine Gram laws agree between the two uniform orbits at **every** k since negating every vector maps the two laws into one another. For lists spanning dimension below five Gram equality suffices for unitary equivalence. Extend the span isometry to a determinant-one map of the five-space by choosing the unused complement orientation, then implement it by Clifford rotations. Through four points even unrestricted unitary invariants have zero distinguishing power.

For five points one additional coordinate suffices,
$$
 \tau(U_1 U_2 U_3 U_4 U_5)=-\det[(a_j\cdot v_i)_{i,j}]
 =\det[\mathbf1^t; Z_1^t;\ldots; Z_5^t]/216 .
$$
The five displayed generators multiply to $-I$. Terms with repeated indices have zero trace since a proper nonempty odd product changes sign by conjugation with an unused generator. This proves the first equality by multilinearity. Moving u from last column to first gives the second sign. For full rank, equal Gram and equal signed volume force a determinant-one isometry. Trace invariance under every unitary rules out further identifications.

For one base cycle take each five-subset. Record a bit for each pair in lexicographic order, 1 for positive cosine. Use the least string over all 120 orderings and record all raw determinants at that string.

| Bits | Determinants | Subsets |
|---|---:|---:|
| 0000000011 | 0 | 30 |
| 0000001100 | $\pm96$ | 30 |
| 0000001101 | $-96$ | 60 |
| 0001001101 | 0 | 60 |
| 0001010110 | $96$ | 60 |
| 0011101100 | $-96$ | 12 |

[Generation](check.py) uses integer sign determinants. [Independent replay](replay.py) uses Clifford traces and counts **ordered** outcomes without canonical graphs. Repetitions contribute zero volume. Both signs at a canonical string imply an odd automorphism, hence equal counts of each sign. On the other 132 nonzero subsets every ordered invariant has disjoint support from its complemented law. Thus TV is $132\cdot120/10^5=99/625$, giving equal-prior success $362/625$. The induced pentagon in the last row detects orientation. This is a mathematical unitary observable with different sample costs from passive sign calls.

## 6. Exclusion at the crossing even after changing every mass and radius

Use balanced operators $(I+\sqrt a H(\alpha))/4$, $a\ge1$, drawn independently from one law. Set $A=\mathbb E a$, $d\nu=a\,d\mu/A$ and $L=64(S+7T/172)/(1+28/172)$. Label each plane by **any** one of the twenty signed representatives. Let $m_0$ be the cosine of the labels and m the true bivector cosine. Then
$$
 \boxed{ L\ge97/100+\frac{A^2}{9}\left(1/500-36\mathbb E_{\nu^2}|m-m_0|\right). }
$$
Weighted mean cosine error at most $1/18000$ therefore excludes the target $47/50$. Exact labels include completely asymmetric distributions on these twenty directions. The label assignment may depend on radius. At arbitrary trace use the normalized positive part weighted by squared trace, multiply the bound by the square of its total weight and drop other nonnegative costs as in [Report 15](../../support/mixed/README.md). At finite price A is finite by the second moment estimate there.

**Proof.** Put $x=\sqrt{3/a}$ and y analogously. By the [two-block formula](../../support/codes/README.md) the scaled pair excess $x^2y^2(C-97/100)$ dominates
$$
 P(m)=\tfrac7{50}(3-x^2)(3-y^2)-\tfrac{97}{100}x^2y^2+
 [(xy+3m)^2-(3-x^2)(3-y^2)]_+ .
$$
This drops a nonnegative variance and averages the two wedge-shifted cosines by convexity. The positive part is 36-Lipschitz in m because $|xy|\le3$. On labels let $z=\mathbf1_{\rm same\,line}$. Define four features by the rows below dotted with $(1,x-1,(x-1)^2,(x-1)^3)/10000$.

| | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| t | 0 | 4340 | −53 | 893 |
| f | 10000 | 6566 | −3318 | −2645 |
| g | 10000 | −315 | −13716 | −2637 |
| n | 10000 | 20298 | 5344 | −6018 |

With primes meaning evaluation at y, the following is positive semidefinite
$$
 K=tt'+6(z-1/10)ff'+3m_0(2z-1)gg'+3m_0 nn'.
$$
The even factor is the centered line-label Gram. The ten representatives have Gram D with $D^2=2D$ from their covariance, hence both D and $2I-D$ are PSD. Pull them back with the label signs. These are exactly the last two angular factors apart from 3. Therefore $\mathbb E_{\nu^2}K\ge0$ for **one common measure**.

The [91-leaf certificate](rays.csv) proves $P(m_0)-K>1/500$ on $[0,17321/10000]^2$ for each of $3m_0=-3,-1,1,3$. Bits halve y then x alternating, zero lower. A leaf takes either zero or the polynomial inside the positive part, both valid lower bounds. All sixteen bicubic Bernstein coefficients exceed the threshold, proving the bound on closed cells by nonnegative partition of unity. [rays.py](rays.py) interpolates at thirds and subdivides by de Casteljau. [replay.py](replay.py) rebuilds the polynomials, substitutes $x=(a+bX)/(1+X)$ for each interval $[a,b]$ and similarly for y, clears denominators and divides coefficients by binomials. It also checks prefix disjointness and exact area per label. Averaging and undoing $x^2 y^2=9/(ab)$ proves the claim. No angular approximation or floating-point tolerance enters the proof.

[Lean log](lean.log) covers scalar identities and the perturbation constant. [Native log](native.log), [generation](check.log), [cell log](rays.log) and [independent replay](replay.log) have different roles. The measure and equivalence arguments are written proofs.
