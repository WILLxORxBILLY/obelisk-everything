# Hostile audit of Nguyen §11, questions 4 and 5

Base [2e3718c3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e3718c33294e9dc6fc82211c1e8645138fb4926/new/paper-frontier/06/README.md). [Nguyen v1, p.19](https://arxiv.org/pdf/2612.40351v1#page=19) still the only submission on recheck. [PDF and source hashes](../06/sha256.txt). Natural logarithms throughout this part.

* [Theorem 1.6](https://arxiv.org/pdf/2612.40351v1#page=3) concerns every square **row-stochastic** matrix in every dimension. One tolerance controls entry error and omitted blocks divided by n. The rate in [06/N2](../06/Stability.md) survives. The symmetric lower construction is sharp to leading order only. [Exact small-deficit answer](Modulus.md) below uses Lemma 8.2 as a theorem and bypasses the finer constants of §4.
* [Theorem 1.5](https://arxiv.org/pdf/2612.40351v1#page=3) uses a row-dependent bound and a separate common cap. [06/N2b](../06/Cap.md) answers for the common cap and fixed k. No uniform-in-k claim. Unequal maxima with individual prices give a different question. Under the cap the square-root leading constant survives.
* Q5 imposes symmetry and invariance under adding zeros, with the product test in **all** sizes. Even without a sign convention every nonzero row has positive price by testing against singleton rows completing a positive diagonal. The singleton price is positive by size one. Zero has minimum zero. [06/N4](../06/Row.md) survives. [The three-entry answer](Triple.md) minimizes at one vector allowing changes elsewhere. It disproves existence of a simultaneous least factor. N4 gives a simultaneous strict improvement over R. Requiring attainment of a pointwise optimum while never exceeding R is an extra constraint.

## Rebuilding and strengthening the two-order test

For any permutation law let p be its marginal matrix, U the free columns when row i is visited in an independent uniform row order, M its marginal mass on U, u the conditional law given order and earlier assignments, v the marginal normalized on U. Ignore null histories. Each true outcome has positive predicted mass almost surely. Conditional on the full assignment the column order is uniform. Thus by [Nguyen (1.3), Prop. 2.1](https://arxiv.org/pdf/2612.40351v1#page=6)
$$E_i=E D(u\Vert v),\qquad \sum_i E_i=\sum_i\Lambda(p_i)-H(\sigma).$$
For $i\ne r,j\ne k$, put $q=P(i\to k,r\to j)$ and $B=\{r\text{ earlier},r\to j\}$. Tower expectation allows replacing $u_k$ by the realized indicator inside $1_B M u_k$. Six times its mean is $q(1-p_{ij}+2p_{ik})$ since the owner of k is i and all owners except i and r have probability 1/6 of coming after i with r before i. Six times the mean for v is $p_{ik}(p_{rj}+2q)$ by separating the case that i owns k. This includes dimension two. Their difference is
$$e=(1-p_{ij})q-p_{ik}p_{rj}.$$
Reverse both rows and columns to obtain $f=(1-p_{rk})q-p_{ik}p_{rj}$. Consequently
$$(1-p_{rk})e-(1-p_{ij})f=p_{ik}p_{rj}(p_{rk}-p_{ij}).$$
Testing unweighted predictions, treating q as a product, or reversing just the rows breaks the identity.

**Alternative overlap proof.** Pinsker gives $|e|\le6\sqrt{E_i/2}$ and similarly for f. If two retained rows share j but only i lists k, the right side has magnitude at least $c^3/2$ for $c=1/(k_0+1)$, where $k_0$ is the block size, once listed probabilities exceed c and unlisted ones are below c/2. Choosing the threshold small forbids this. This bypasses both sequential forcing events in N2.

**Summation audit.** Write $h_{ik}=E(\sqrt{u_k}-\sqrt{v_k})^2$, $H_j=\sum_r h_{rj}$, $T=\sum h_{ik}\le\sum E_i$ by $-\log t\ge1-t$ at the square root ratio. For fixed i,j,k, $\sum_{r\ne i}|e|\le12\sqrt{h_{ik}}$ since the B events are disjoint and the squared sum-of-roots factor is at most $2(u_k+v_k)$ in expectation at most four. For reversed tests events need not be disjoint. Instead $\sum_{r\ne i}|f|\le12\sqrt{H_j}$ follows by Cauchy–Schwarz across r and histories with $M_r^2v_j^{(r)}\le p_{rj}$ and $E u_j^{(r)}=p_{rj}$. Both sums use one unit column, even with zeros.

Put $S_{jk}=\sum_{r\ne i}p_{rj}|p_{rk}-p_{ij}|$. Then $p_{ik} S_{jk}\le12(\sqrt{h_{ik}}+\sqrt{H_j})$. For a distinct ordered triple j,k,l with masses x,y,z, write $d=\min(y,z)$ and $w=\min(x,y)$. The triangle inequality gives
$$x|x-y|\le x|x-p_{rl}|+p_{rk}|p_{rl}-y|+|x-p_{rk}|.$$
Multiply by $p_{rj}$ and sum outside i. Bound $x,p_{rj}$ by one in the first and second terms respectively. Thus $x(1-x)|x-y|\le S_{jl}+S_{kl}+S_{jk}$. Multiplication by d alone clears all three denominators. Choose the triple maximizing
$$B_i=\sqrt w\,d\,x(1-x)|x-y|$$
with empty maximum zero. We get
$$B_i\le12\sqrt w(2\sqrt{h_{il}}+\sqrt{h_{ik}}+2\sqrt{H_j}+\sqrt{H_k}).$$
Squaring the two groups costs 2, and each group costs 5. Summing the first weighted pair of squares costs at most T/2 since $w\le1/2$. The column pair costs at most T since $w\le p_{ij},p_{ik}$ and the two selected columns are distinct. Hence
$$\sum_i B_i^2\le2160\left(\sum_i\Lambda(p_i)-H(\sigma)\right).$$
This dominates N4 since $xy^2 z\le\sqrt w\,d$ (divide by d when positive). The Gibbs variational step therefore gives a universal log factor $\max_p(\Phi_a(p)-B(p)^2/2160)$.

**Optimizer-only variant.** Replace $\sqrt w$ by w in the score, calling its maximum C. It still dominates the old score since $xy^2z/d\le xy\le w$. Each of the four factors $w,d,x(1-x),|x-y|$ is bounded by one and 1-Lipschitz in the one-norm, including at ties. So C is 4-Lipschitz. At the old optimizer $p^*$ the positive support is full. Transferring t from a donor to a missing coordinate gains at least $t\log(1/t)/2-O(t)$ from orders with the donor later, while each existing positive summand varies smoothly for this fixed row. Uniformity would force a constant log input by the first variation. By [Lemma 2.2 and (2.4)](https://arxiv.org/pdf/2612.40351v1#page=6) concavity of $\Lambda-H/2$ gives
$$\Phi_a(p^*)-\Phi_a(p)\ge D(p\Vert p^*)/2\ge\|p-p^*\|_1^2/4.$$
Weighted Cauchy–Schwarz applied to $C(p^*)\le C(p)+4\|p-p^*\|_1$ proves the simpler price
$$R(a)\exp[-C(p^*)^2/2224].$$
Thus both old denominators 5184 and 5248 are safe. No assertion of optimal constants. Strictness holds exactly off the flat supports and the pairs or singletons, where respectively a constant square and the reversed pair force equality. In particular this proof covers mixed matrices of unbounded support. [The independent sparse proof](Triple.md) does not assume any of these entropy estimates.

## Attempts to break the estimates

* Boundary marginals and tiny positive coordinates remove any uniform interior derivative bound. Only the fixed-row strictness step uses differentiability. All summation bounds are dimension free. The law on the two cyclic shifts of three sites has pair supports and true entropy $\log2$ versus $3\log2/2$ predicted. A vanishing penalty cannot certify saturation of a matrix.
* Fixed block size matters. Many tiny tail coordinates have arbitrarily large entropy. [The empty-subset estimate](Modulus.md) cancels the normalized tail entropy before taking a limit. For k at least three, in the proof of [Prop. 7.2, (7.1)–(7.2)](https://arxiv.org/pdf/2612.40351v1#page=14) every occurrence of m needs only an upper bound. The derivative gap $0.674-0.6492>0.024$ multiplies $\sum a_j(m-a_j)$, forcing uniform proximity independent of the number of tiny entries. The estimate relies on that paper's inequalities. Its listed ancillary verification script was absent in the retrieved source archive.
* Under the cap each large entry loses at most the total tail $\delta$. [N2b](../06/Cap.md) uses $\log R=-\delta+\log R(U)+O_k(\delta^{1+1/k})$ uniformly. The normalized internal vector differs from U by $O_k(\delta)$ and the linear perturbation averages to zero at U. Strong concavity absorbs the displacement quadratically. The empty-subset calculation below works with $k/(k+1)$ instead of $2/3$. Thus each failing block costs at least $(1+\log(1-1/k)-o(1))t$. Deficient groups consume a fixed cost per discarded row. Pairing just over tn individual leaking blocks in twos gives exact permanent ratio $(1-h)^2+h^2$ per pair, with both margins preserved. This checks the factor of two. At k=2 the cap changes the exponent, so extrapolating from the uncapped case fails.
* The random-order proof never assumes operational access to matching samples. The two-order law is an analytic device. [Stress suite](stress.py) and [prior rational tests](../06/orders.py) distinguish identities, analytic inputs, finite enumeration and numerical probes.
