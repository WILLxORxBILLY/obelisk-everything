# 165 · Two complete rounds can make a single price decision require the whole bank

[Bank and native controls](../charged/README.md) · [Peer spectrum](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98474f95c671f7ba8bc43123c2b982c4122d6f6f/new/joint-acquisition-frontier/CHARGED-PRODUCTION-MEASURE-20270102.md) · [Peer rounds versus fair schedules](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f54241cf3c2a056275edd1ed4b3a6db663aaf6d/deep-pass-20261222/visual-atlas/RESULTS.md) · [Matched derivative](../../advance25/Reuse.md) · [Exact reader](verify.py) · [Log](verify.log)

## 1. What is forced

On the 120 grades of 164 start with arbitrary strictly positive real weights x. Count ordered hit productions by
$$
 Q_w(x)=\sum_{B(i,w)=1} x_i x_{i+w},\qquad X_0=x,\quad X_{r+1}=b x+Q(X_r).
$$
For $b=1$ these are cumulative complete rounds starting with x, with one production per ordered occurrence pair, counted once. The base occurrences remain. For $b=0$ these are generation-only rounds. Both are mathematical conventions. With positive integer inputs the cumulative formula is literal counting. With arbitrary positive inputs it is the weighted extension. Neither is forced by comparison.

**Exact minimum number of real linear statistics of x with arbitrary decoding, separately at each horizon, for either convention**

| Single decision | Now | One round | Two rounds |
|---|---:|---:|---:|
| Does the even-parity D price tie W at $7/172$? | 15 | 89 | **120** |
| Is it cheaper than W at $1/32$? | 16 | 91 | **120** |
| Does the iid action slope for a fixed triple rise? | 7 | 99 | **120** |

Each question has one Boolean output. In particular **the exact equality check** at the target crossing has full rank after two rounds. Full rank here measures the minimum linear state before production. A binary readout, the real dimension of the physical matrices and the number of output bits are different quantities. No total count is given free. The lower bounds allow nonlinear, discontinuous decoding. They do not extend automatically to arbitrary real encodings of a bounded set of integer vectors.

### The two observation maps

Read only the 64 sensitive grades after the indicated number of rounds.

* For a D experiment condition on positive fivefold sign, take the observed signed row divided by $\sqrt2$ as the traceless vector of a trace-four shape in the supplied Clifford star, and take two independent draws. With probabilities $\pi$ on the sixteen rows, $C=\lambda(3/2)^2+10\sum\pi^2$ for $\lambda=4\kappa/(1+4\kappa)$. This follows from the actual product spectrum in [10](../../structure/probes/README.md). W has $.8+\lambda$. At $7/172$ the price gap is ten times squared distance to uniform. At $1/32$ the gap is $(225\sum m_j^2-13)/360$, with m the fifteen nonconstant conditional Walsh means. Use Parseval on the parity class.
* For the slope experiment fix axes 1–3 and use their three measured signs as the three preferred signs in [162](../../advance25/Reuse.md). Take **fresh** draws. At Hamming distance k the distance d of [166](../entropy/README.md) is $9k-k^2$ (twice the number of coordinate pairs touching a difference). Thus
$$
 E d=21/2-3\sum_i m_i^2-\tfrac12\sum_{i<j}m_{ij}^2
$$
for the three signs and three pair products. Indeed $k=(3-\sum_i\epsilon_i\epsilon_i')/2$ and the two copies are independent. The right action derivative is positive iff $E d>134/15$. A pure threefold correlation is invisible. A retained common choice gives d zero for every distribution. This comparison concerns the specified paths and is independent of whether they minimize a price. In particular at $7/172$ even the shared slope of $S+\kappa T$ is $-1/40+(9/10)(7/172)>0$.

### Why the next price can change without any change in observed frequencies

Write $A_{ij}=B(i,j)$ as a real adjacency matrix. The graph calculation gives $A^2=32I+4A+24J$ where J is all ones. Normalize fresh Q by its total at uniform shares and differentiate on zero-sum perturbations. The derivative is $A/28$ by regularity and $DQ(x)[u]=2L(x)u$, $L(x)_{ij}=A_{ij}x_{i+j}$ on hits, zero elsewhere. This derivative is **not** a formula for finite cumulative counts.

For any nonempty subset I let $v=\sum_{i\in I}x_i$ using the representatives of 164 (in this formula only, the $x_i$ are binary grades). Put $h_I(a)=1_{B(a,d)=1}(-1)^{B(a,v)}$ and $u_v=e_v-e_{v+d}$ if charged, zero otherwise. Then
$$
 Ah_I=-4(-1)^{q(v)}h_I-32u_v,\qquad Au_v=-h_I\quad(q(v)=1).
$$
Indeed $h_I=(\chi_v-\chi_{v+d})/2$ and $\sum_M\chi_v=128\,1_{v=0}-8(-1)^{q(v)}$ by completing the quadratic character. Expand $B=(1-\chi)/2$ and use $q(v+d)=q(v)$. Since q is $|I|(|I|+1)/2$ modulo two, degrees three and four decay at the signed linear rate $-1/7$, while degrees one, two and five involve a **silent partner** and both rates $2/7,-1/7$. The slope sees exactly the first two degrees. The D decision sees the degree-complement sums.

Start at unit weights plus 168 copies of grade 1 or instead 168 copies of grade 104. Even their unordered lists of counts and therefore their count entropies agree. Both have exactly the same full current histogram on the 64. The next sensitive weights equal $56+b+336B(a,i)$, for added grade i. Grade 1 gives first sign bias $-168/(224+b)$, flipping the iid action slope to negative and breaking the D tie. Grade 104 biases only parity, leaving the fixed-triple law uniform and the D tie intact. These are genuine positive counts, using the original masks. Uniform selection requires understanding which grades carry the counts.

## 2. What is supplied

The operation table, retention, initial supply and sampling weights, the sign decoding roles, the geometric embedding and the physical objective are distinct. The construction uses hit production $i+j=T_i(j)$ on hits, F18, and does not assign multiplicity to every possible pair without the specified contract. Counting meanings only once would instead give finite closure. The [Ellis result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3f714902858bca428be590b432ec34a795512616/framework-20261223/closure/time/README.md) on saturated descriptions does not fix an occurrence weighting. The fair-schedule freedom in the peer atlas prevents using the complete-round spectrum to infer it.

## 3. Minimum repair and proof of the table

The collision test is exact. For linear memory M every displacement z in its kernel must preserve the decision along every segment in the positive orthant. Define the row matrix H with the 32 functions $h_I$, including the sensitive indicator for the empty subset. In binary mask order Y consists of $(H_i+H_{31-i})/2$, $0\le i<16$. These are the parity-restricted rows, the first the denominator. Use $K=Y_{1:}$ for equality, Y for price and $H_{0:7}$ for slope (half-open zero-based slicing). Now K suffices. One step later the row span of K together with the symmetric matrices $L(h)$ for every row h of K suffices since $hQ(x)=x^tL(h)x$. The exact ranks are the first two columns. For two steps store x.

**Equality lower bound.** Set $F(x)=KX_r(x)$ for the fifteen-row K. At $\mathbf1$ we have $F=0$. The derivative T there has full row rank as witnessed even modulo $p=1000003$ by invertibility of $TT^t$. Through each of eleven prescribed initial velocities take curves on this zero set as follows. Put $G=T^t(TT^t)^{-1}$. Starting at ones, at order one append the trial velocity a and subtract G times the resulting coefficient of F. At order two append zero then likewise subtract G times the new coefficient. These are the actual first two Taylor coefficients of a local analytic curve $\mathbf1+t a+G w(t)$ by the implicit function theorem since $TG=I$. The curves stay positive locally. Any invisible z annihilates every derivative row of F along every such curve because F must stay zero along z. It therefore annihilates the Taylor coefficients of those rows. Stack them in orders zero, one, two. The modular ranks are respectively
$$
 (15,88,89)\quad\text{and}\quad (15,104,120)
$$
for one and two rounds, for both values of b. These are lower bounds over the reals and attain the claimed final dimensions. At zero rounds the interior uniform point alone suffices.

**Strict decisions.** After multiplying by the positive squared total, the two tests are the positivity of
$$
 P=\sum_j w_j (K X_r)_j^2
$$
with integer weights $(13,-225,\ldots,-225)$ or $(47,-90,-90,-15,-90,-15,-15)$ in the indicated order. The following argument rules out compression even for a one-bit decision. The degree is $2^{r+1}$. For each polynomial the reader gives a straight-line specialization of that full degree irreducible modulo 101. Thus P is irreducible over the rationals (any factorization keeps both degrees on that line). It changes sign between ones and ones plus 256 copies each of masks 32, 71 and 103. A segment between nearby rational endpoints can be chosen with only simple roots. Indeed the discriminant in the endpoint coordinates is a nonzero polynomial by the same separable specialization. There is therefore a smooth real zero in the positive orthant.

For any real invisible z, $\partial_z P$ must vanish on an open smooth boundary patch by the decision property. If nonzero it would be coprime with P by the degree bound. Eliminate a coordinate transverse to the patch using their resultant. This nonzero polynomial would vanish on an open set of the other coordinates, impossible. This argument uses absolute irreducibility, which we now justify.

The gradients of P at the 150 integer inputs in the reader have modular ranks equal to the respective table entries, strictly greater than its degree n. For $n=2$ this already excludes factorization over the complex numbers. In general the absolutely irreducible factors would be distinct, conjugate and of equal degree by rational irreducibility in characteristic zero (normalize a leading coefficient). A product of linear forms has gradient span at most n, so their common degree would be greater than one. On the **same full-degree rational line** the univariate polynomial has disjoint simple roots grouped into blocks according to those factors. The Galois group preserves this partition. The reader exhibits a second prime with squarefree factor degrees $1,n-1$ on that line. The elementary Frobenius cycle theorem for factorization modulo a good prime gives an $(n-1)$-cycle. The block containing its one fixed point would be invariant, impossible for a proper block of size greater than one. This proves absolute irreducibility. Hence every invisible z annihilates P's full gradient span. The modular lower ranks and the explicit upper spaces agree.

**An arbitrary mergeable integer summary.** At horizon two even nonlinear encoding cannot combine two distinct positive integer inputs if it must support adding arbitrary further nonnegative integer counts before the two rounds and answering either strict decision. Suppose x and y collide, $d'=y-x\ne0$. For the homogeneous $b=0$ decision there is a smooth positive boundary point with nonzero directional derivative along $d'$ by the same proof. Pick two nearby positive points $u,u+s d'$ with strict opposite signs, $s>0$. At large N the integer chain
$$
 \lfloor Nu\rfloor+j d',\quad 0\le j\le\lfloor Ns\rfloor
$$
stays componentwise above x. Each consecutive pair is x and y plus the same nonnegative context. The decision must therefore be constant down the chain. But after division by $N^n$ the endpoint polynomials tend to the two strict opposite values. This works also for $b=1$ since its leading form is the homogeneous experiment. Contradiction. In particular for inputs in $\{1,\ldots,M\}^{120}$ with unrestricted subsequent additions this costs exactly $\lceil120\log_2 M\rceil$ fixed bits at the input, attained by mixed-radix indexing. This is a continuation theorem. It does not impose a memory requirement on a system with no such interface.

## 4. Reuse, entropy and cost

For an additional sharp operational comparison let the first frame be uniform among all 80. Allow a second frame jointly selected with the first. The least mutual information in bits for mean distance **at most** $d_0\in(0,243/20)$ is
$$
 \log_2(80/Z(q))+d_0\log_2 q,\qquad
 Z(q)=1+12q^7+3q^8+12q^{10}+24q^{13}+15q^{14}+12q^{17}+q^{18},
 \qquad q Z'(q)/Z(q)=d_0 .
$$
Every column and row has this partition sum by [162](../../advance25/Reuse.md). Conditional relative entropy to the Gibbs column bounds $H(F\mid G)$ by $\log_2 Z-d_0\log_2 q$, attained by uniform G and these columns. The distance is strictly increasing in log q by its nonzero variance. Endpoints give $\log_2 80$ for exact reuse and zero at independence. Thus at the derivative boundary use exactly $134/15$. This is a finite rate-distortion calculation under a supplied uniform first marginal. It does not price an executed turn. Fixing the frame once deterministically has zero information cost and a different marginal. [166](../entropy/README.md) instead asks about the collision entropy of one repeatedly resampled selector.

A table multiplication costs 6,720 ordered hit terms per round. Direct integer evaluation on t-bit counts through r rounds has bit width $O(2^r(t+\log 120))$ by the quadratic recurrence, with corresponding multiplication costs. Producing each occurrence would have much larger output size. The rank and irreducibility witnesses are finite-field polynomial arithmetic, not sampling estimates. The prime 1000003 products use signed 64-bit arrays reduced at each multiplication, with at most 240 products of residues per entry in a derivative step and no more than three additional convolution terms in the jet test. Interpolation primes are smaller. The direct two test populations have maximum input 257, first count at most $56\cdot257^2+257$ and second at most $56(56\cdot257^2+257)^2+257$, so even the 120-term row sums fit. Score squares are Python integers.

The next test would restrict continuations to histories actually authorized by a given producer. Additive context freedom is stronger than fair production and stronger than retaining a fixed starting supply. The exact lower bound must be rederived if that interface changes.
