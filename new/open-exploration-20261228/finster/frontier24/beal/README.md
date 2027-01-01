# 151 · What the Beal selector can certify about a population

[Universal one-record price exclusion](Single.md) · [Original experiment](../../../beal/Experiment.md) · [Positive mixture and sharp convergence](../../../beal/Proof.md) · [Request lower bound](../../../beal/Budget.md) · [Quarter turn and stationary stability](../../../beal/predictive/README.md) · [Compact price, 72](../../consistency/charge/README.md) · [True transition, 142](../../closure23/phase/README.md) · [Conditional phase experiment, 147](../../closure23/switch/README.md)

Grounding follows [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d8a09da123652825239d2fbed33156794d84911/algorithm-20261223/ALGORITHM.md#41-the-protocol), the [original dictionary §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d8a09da123652825239d2fbed33156794d84911/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) and [D1–D7, F1–F22](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d8a09da123652825239d2fbed33156794d84911/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec). Text outside executable terms is adjacent mathematics. In the algorithm's order, §§1–2 give the forced implications, §3 the supplied premises and failures, §4 the minimum repair and §5 the remaining reduction.

**Results.** Repeated exact F18 intersection readings give an equivalent sign problem for the unrestricted crossing if arbitrary deterministic assignment of actual matrices is admitted. There is a sharp arithmetic threshold for assignment and a different, sharp stability law for predictive memory. No finite depth of the original intersection readings by itself can produce either uniform optimizer candidate. A single reading fails even in the limit of the sharp convergence theorem.

## 1. Independent reading blocks and the actual price

Use compact Hermitian z with $\tau=\operatorname{tr}/4$, $\tau(z^2)=1$, $t_z=\tau z\ge0$, at most two eigenvalues of each strict sign. For all four product root moduli $r_i$ put
$$
 C=.215\sum r_i^2-.045(\sum r_i)^2,\quad
 K=C-.94\,t_z^2t_y^2,\qquad I(q)=E_{q\otimes q}K .
$$
Then $0\le C\le M=68/25$ by Cauchy, $\sum r_i\le4$ and $\sum r_i^2\le(\sum r_i)^2$. Inertia gives $t_z^2\le1/2$. Report 72 transforms the original finite positive-trace price by squared trace weighting and norm weighting. For trace-four shapes X with law $\mu$ put $\ell=\tau(X^2)$, $z=X/\sqrt\ell$, $dq=\ell\,d\mu/E_\mu\ell$. The normalized independent price $L=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$ satisfies
$$L-.94=(E_\mu\ell)^2 I(q).$$
Testing $I\ge0$ on all compact probabilities is equivalent to the unrestricted sign assertion, including singular matrices and the zero-trace boundary as in 72. In particular the law to encode here is **after** the two weight changes.

### 1.1 Input from December 21

Under the Beal experiment with m silent-across positive pairs, R the first-member span, start at R. For each request act on the entire current space by one actor via $T_a x=x+B(a,x)a$ (F8, F18). Actors are iid uniform on all $4^m$ profiles including zero. The request count is chosen independently. Record only the final intersection dimension J. [The exact positive mixture theorem](../../../beal/Proof.md) supplies counts at most $2m$ with
$$
 \Pr(J=j)=\frac{D_m/D_j}{S_m},\quad D_j=\prod_{i=1}^j(2^i-1),\quad
 S_m=\sum_{j=0}^m D_m/D_j .
$$
It reaches the infinite law conditioned on $J\le m$. The minimum total variation error from the unconditioned infinite law equals its omitted tail and $-\log_2 d(m)=(m+1)(m+2)/2+O(1)$. The general positive mixture theorem is a dependency of the all-m statements here. At $m=2$ only the direct [exact certificate](../../../beal/Count.lean) is needed. Counts $0,2,3$ have respective masses $(3,24,64)/91$, giving J probabilities $(3,3,1)/7$. All exact selectors with that J law give the same results below under independent repetition.

Take h fresh independent blocks for **one** sample. Decode the ordered J readings by a fixed deterministic table f into actual compact sites. For two samples keep f fixed and use fresh blocks. This is a product population.

### 1.2 All-depth equivalence and a uniform finite error

Write $\delta$ for the minimum of I and $\delta_h$ for its minimum over decoders at $m=2$, allowing arbitrary actual matrix entries. With $c=19/49$,
$$
 \boxed{\delta\le\delta_h\le\delta+M c^h .} \tag{1}
$$
Indeed write $w_s$ for the mass of record s. To prove existence only, choose the table entries independently from any q. Averaging the prices of the resulting deterministic tables yields exactly
$$
 I(q)+\left(\sum_s w_s^2\right)(E_qK(z,z)-I(q)).
$$
The factor is $c^h$ and the difference is at most M since the subtracted term in K contributes a nonpositive variance. The factor M is a safe upper bound. The collision factor multiplying the measured difference is exact. Choosing one table no worse than average proves (1). Every depth is a compact semialgebraic problem. The same argument at arbitrary m replaces c by $\sum_j\Pr(J=j)^2$. If the decoder changes between samples this proof no longer describes a single fixed table.

For a normalized shape saving $\eta>0$, Report 72 gives $I(q)\le-7\eta/752$. Hence every h with $M(19/49)^h<7\eta/752$ admits a strict negative table. It has at most $3^h$ entries and at most $3^h(3^h+1)/2$ symmetric price positions without merging. This is an exact reduction with high discovery cost. The sharper total variation exponent in m does **not** enter (1).

## 2. Price stability under the predictive assumptions

Use the exact stationary hypotheses of [the predictive theorem](../../../beal/predictive/README.md). The process has a finite observed alphabet, specified stationary frequencies and change flows, and minimum run length $m_a\ge1$ for each symbol a. The discrete predictive state S consists of the current symbol and conditional law of the future from the past through now, with finite entropy. Z retains symbol and age capped at $m_a$. Use **nats** and write
$$
 \Delta=H(S)-H(Z),\qquad \mathcal L=H(\text{next}\mid Z)-H(\text{next}\mid\text{past}).
$$
Write P for the true next distribution and $Q=E(P\mid Z)$. At each Z use one fixed stochastic map from a next symbol to compact matrices, arbitrary in spectrum and orientation. Denote the pushed predictions by p and q, so $q=E(p\mid Z)$. The decoder can use extra independent randomness, identical in law in the two experiments. It cannot depend on hidden history beyond its declared inputs.

**For either kernel $G=C$ or $G=K$, with $I_G(p)=\iint G\,dp\,dp$,**
$$
 \boxed{ |E I_G(p)-E I_G(q)|
      \le M\min(1,\mathcal L,\sqrt{2\Delta}). } \tag{2}
$$
Here two draws share the conditioning history in the first experiment and only Z in the second. In contrast, with fresh histories for the two draws their *unconditional iid* prices agree exactly since $E p=E q$. This statement needs no stability assumption. If the decoder always outputs sites of one common $t>0$, divide (2) by $t^4$ for the normalized shape reading. With varying trace the compact statement is the homogeneous control, and unweighting each conditional law separately generally changes its denominator.

### 2.1 Kernel range on signed differences

For any two probabilities u,v and $a=\mathrm{TV}(u,v)$,
$$
 |I_G(u-v)|\le 2M a^2 . \tag{3}
$$
Normalize the positive and negative parts to probabilities r,s if $a>0$. For C both signs follow immediately. For K the upper bound survives the extra negative square. To bound the opposite sign, for compact z,y note
$$
 2\operatorname{tr}(z^2 y^2)
 \le \operatorname{tr}(z^2)\operatorname{tr}(y^2)+(\operatorname{tr}zy)^2.
$$
Indeed diagonalize z. The diagonal terms in the difference on the right are the sum over $i<j$ of $(z_i y_{jj}+z_j y_{ii})^2$. Each off-diagonal coefficient of $|y_{ij}|^2$, counting an unordered pair, is $2(\sum z_l^2-z_i^2-z_j^2)\ge0$. Schur triangularization gives $C(z,y)\le.17\operatorname{tr}(z^2y^2)$, while the trace gives $C(z,y)\ge.14(\tau(zy))^2$. Put $c=E_{r\otimes s}(\tau(zy))^2\le1$. Since the squared inner product is PSD, the sum of the two internal C prices is at least $.28c$ and twice the cross price is at most $M(1+c)$. The excess subtraction costs at most $.94/4$. Thus $I_K(r-s)\ge .28c-M(1+c)-.235>-2M$. This proves (3) for arbitrary dependence of spectral marks and directions within a draw.

### 2.2 Two conditioning steps

Conditional centering cancels the mixed terms exactly, giving $E I_G(p)-E I_G(q)=E I_G(p-q)$. Pinsker and stochastic contraction give the $\mathcal L$ bound in (2). Since $E I_G(p-q)=\tfrac12 E I_G(p-p')$ for conditionally independent copies of the entire prediction given Z, (3) directly gives M in both cases.

For the storage bound use d, the earliest possible time of a symbol change, including infinity. The predictive theorem provides $b=H(S\mid\text{symbol},d)$ and u such that
$$
 \Delta\ge b+2u^2.
$$
Among ready slots, group $d=1$ separately from the rest, whose prediction stays on the current symbol. The sum over ready symbols of the minority group masses is at most u. These are exactly the storage and minority estimates in the cited proof, with $u=\sum_a(R_a-\max(v_{a1},v_{a\infty}))$. No decoding of Z from S is assumed.

First center p within these groups and Z, then center the group averages at Z. The two contributions add because the mixed term again has conditional expectation zero. The within-group term vanishes except at $d=1$, and costs at most $Mb$ there by Pinsker and the bound of conditional mutual information by conditional entropy of S. Indeed $d=1$ implies ready, and the next law depends on S. The between-group term, at relative mass w, is exactly $w(1-w)I_G(r-s)$ for the two group means r,s. Thus its absolute integrated cost is at most $2Mu$. Early predictions are deterministic. This gives $M(b+2u)\le M\sqrt{2\Delta}$ for $\Delta\le1/2$ since $2u\le1$, $b+2u\le1$ and $(b+2u)^2\le2b+4u^2$. Above that point use the unit bound.

### 2.3 Sharp controls and the quarter turn

Use two orthogonal compact pure sites $z_i=2|i\rangle\langle i|$ and map the next bit to the named site. Diagonal C is M, off-diagonal C is zero, and the trace subtraction is constant. For a conditional Bernoulli parameter P the gap in (2) is $2M E\operatorname{Var}(P\mid Z)$.

* For minimum binary runs of two, change with probability $1/2+\epsilon$ at age two and $1/2-\epsilon$ at all later ages. The masses of ages one, two and later are equal by the stationary balances. Ready probability is $2/3$. The price gap is $(2/3)2M\epsilon^2$ and $\mathcal L=(2/3)(\log2-H_b(1/2+\epsilon))$, asymptotic to $(2/3)2\epsilon^2$.
* For the even-run family of the predictive proof, change only after even copies, with probability $1-2\epsilon$. Symbol and parity are the four equiprobable predictive states. Ready mass is $1/2+\epsilon$, including even mass $1/2$. Thus the gap is $2M\epsilon(1-2\epsilon)^2/(1+2\epsilon)$ and $\Delta=\log2-H_b(1/2+\epsilon)\sim2\epsilon^2$. Both constants in the two small-error bounds are sharp even on actual admissible sites. Here $0<\epsilon<1/2$, $H_b$ is binary entropy in nats.

At saturation of binary change frequency $1/2$, minimum two forces runs of exactly two. The four entered phases with minimum predictive memory give the shift $(a,b)\mapsto(b,1-a)$, as in the [deterministic proof](../../../beal/predictive/Reversal.lean). Then the conditional gap is zero. Even zero gap does not force minimization of the independent population price. The same four states and symbol map above give compact independent price $M/2$ (C), whereas mapping the two bits to the same pure site gives M. Neither realizes the ten-word optimum. Conversely mapping bits to fresh uniform sites in the W or D carrier gives a **negative** centered gap by [147 §1](../../closure23/switch/README.md) for the trace-four price whenever their conditional mixing weights vary within a Z class. Thus a positive variance cost cannot be assumed for an arbitrary decoder.


## 3. What has been supplied

The formulation of F12 and F14 has cases X consisting of ordered J readings, retained columns S consisting of their values or the specified coarsenings, and target T consisting of assigned site labels or a comparison judgment on those labels. Permitted constructions are Boolean combinations of the declared readings and, for the source experiment, the F18 action. The equality tested is exact output law or exact agreement on attained cases as indicated. The cost C of the formulation counts blocks, requested turns, actual subspace changes, Boolean changes and table positions separately.

* D1–D3 and F1–F8 supply query formation and binary comparison. D4 and F15–F17 supply the fibre test. D5–D7 and F9–F11 allow Boolean change without adding a new primitive. We use F18 for a turn, F20 for the enacted trace, F21–F22 for observable futures. F19 reorderings are unnecessary. All other mathematical constructions, including the matrix price, are supplied externally to this register.
* The positive pairs, starting space, uniform independent actors, independent request count, fresh repetitions and the choice to discard actors and lengths are experiment data. One common history in two slots destroys (1). A deterministic table sending J to different pure sites then has shared C price M, even when its independent price is strictly lower. An extra randomizer inside a table can generate W without reading J and erases the arithmetic obstruction below. An arbitrary table of **actual matrices** is an additional resource. Confining it to four traceless dimensions excludes all crossing optimizers by [145](../../closure23/four/README.md).
* The stationary source, minimum runs, observed frequencies, predictive equality and fixed decoder are inputs to (2). The conditional experiments share a history or a baseline label. Asking a site map to depend on the hidden phase beyond these declared inputs breaks the implication even at zero predictive excess. For example, with a deterministic phase orbit, sharing a further hidden fair bit to choose the same orthogonal pure site in both draws raises C by $M/2$ compared with resampling that bit independently. This does not change the orbit.
* The execution and selection laws are stipulated per F12, with their costs separate. For the above $m=2$ selector each h-block sample needs at most $3h$ requests, attained with positive probability. It has $240h/91$ expected requests and $180h/91$ expected subspace changes since four of sixteen actors are silent on any current maximal plane. A changed plane need not change J. Two fresh samples double these counts. No bit-sampling time or matrix arithmetic cost is included.

### Sharp scope of the original convergence rate

For any fixed (possibly stochastic) decoder from the nonnegative integers to compact sites, compare the output under the unconditioned infinite reference and its exact finite conditioning. The raw compact price C differs by at most $M(2d(m)-d(m)^2)$ by conditioning on both samples lying in range. The worst-case difference is at least $2M d(m)(1-d(m))$ by mapping the two parts to orthogonal pure sites. Hence the sharp leading constant is $2M$ and the worst-case negative base-two logarithm is $(m+1)(m+2)/2+O(1)$. This matches the hypotheses of the Beal convergence theorem. It gives no universal approach to a prescribed minimizer. In fact with a deterministic decoder the output from J alone contains an atom of mass at least $\Pr(J=0)\ge1/3$, since $D_j\ge2^{j-1}$ for $j\ge1$. Its total variation distance to W or D is at least $1/3-1/10$ or $1/3-1/16$ respectively.

## 4. Exact repair and a sharp fixed-support law

### The residue obstruction and its threshold

For any one $m\ge2$ and finite number h of independent copies the deterministic decoder cannot attain **any** finite uniform law with at least two atoms. With denominator $S_m^h$ every record numerator except the all-m record is divisible by $2^m-1>1$, and that exception has numerator one. The bin containing it is the only bin of nonzero residue. Even $m=3$, where the denominator 50 is divisible by ten, fails. This is a statement about the retained intersection dimensions. It does not cover actor histories or supplementary randomness.

For $m=2$ put $N=7^h$. Given integer bin targets $a_i\ge0$ summing to N, a deterministic decoder attaining $a_i/N$ exists exactly when for every $1\le j\le h$
$$
 \sum_i (a_i\bmod 3^j)\le\sum_{l=0}^{j-1} H_l3^l,
 \qquad H_l=\binom hl 2^l . \tag{4}
$$
There are $H_l$ records of weight $3^l/N$. The lower digits must be paid by smaller weights, proving necessity. Conversely distribute the weights in decreasing order. At level j larger placed weights changed no residues modulo $3^j$. The sum of the integer capacities left for $3^j$ is the total remaining numerator minus the residue sum, divided by $3^j$. By (4) this is at least $H_j$. Assign the weights to any available bins. Ones finish the assignment.

**Sharp threshold.** For $h\ge2$ the first residue test alone suffices for up to $h+1$ bins. It fails in general at $h+2$. Indeed remove the unique one and divide the remaining targets by three. Their residues mod three sum to at most $2(h+1)$ and agree with $2h$ modulo three, so sum to at most $2h$. This proves level two. For $j\ge3$, $H_{j-1}\ge4h\ge3(h+1)$ proves the rest. For $h+2$ bins take $h+1$ targets equal to six and one equal to three, adding the unused numerator to the first. Here $N\ge 6(h+1)+3$ and the added numerator is one modulo nine. After stripping the one and dividing, the digit sum $2h+3$ exceeds the supply. This proves sharpness, allowing no hidden coefficient precision.

### Matching costs at fixed support

For any law q on $n\le h+1$ sites at $h\ge2$, there exists an assignment with
$$
 I(f)\le I(q)+\frac{9Mn}{4\cdot49^h}. \tag{5}
$$
Choose an index e with $Nq_e\ge1$. Round the nonnegative entries $b_i=(Nq_i-1_{i=e})/3$ to integers preserving the sum and expectation. Always choose two fractional entries and move along their difference until one reaches its adjacent integer, choosing between the endpoints to keep conditional expectation. No coordinate leaves its original unit interval, and the integer total prevents a final singleton fraction. Each coordinate variance is at most $1/4$. Off-diagonal covariances are nonpositive because the product of any two coordinates has nonpositive conditional drift. Restoring the factor three and the designated one gives an attainable vector by the sharp threshold. Taking expectations, the unscaled C cross contributions to the variance correction are nonpositive by these covariance signs and entrywise nonnegativity. The baseline contributes another nonpositive variance. The diagonal gives the displayed bound, so a deterministic assignment attains at most this price.

The order $49^{-h}$ is sharp even on the known optimal carriers. On either fixed model support of size $k=10,16$, take $h\ge k-1$. Write $(N-1)/3=kb+r$, $0\le r<k$. The exact minimum L excess on these sites is
$$
 \boxed{\frac{\alpha}{49^h}\left(9r+1-\frac{(3r+1)^2}{k}\right)},
 \qquad \alpha=8\text{ for W},\quad \alpha=10\text{ for D}.
$$
By [147](../../closure23/switch/README.md) the excess is $\alpha$ times the squared Euclidean deviation from uniform. A transfer of three from any larger numerator to a smaller one strictly decreases this cost if they differ by more than three. It preserves the residue condition. The minimizing numerators are therefore $3b+3$ on r bins, $3b+1$ on one and $3b$ otherwise. These attain the displayed value by (4), and the coefficient is positive on the finite set of residues. L and compact I here differ in excess by the fixed factor $(1+a)^2$ for squared radius a, so the same rate is necessary in (5). The optimizer statement in this paragraph is restricted to those site sets.

### A native joint repair

On the nine ordered J pairs in lexicographic order let A,B indicate whether each reading is two. The exceptional record is the target $AB$. Keeping only $A\oplus B$ loses it. Behind XOR zero the first and ninth cases collide, and XOR one forces zero. One additional bit A suffices and also recovers B after composition. Zero extra bits cannot suffice. In the Boolean computation metric the indicator needs one change from A,B since its truth table on all four attained bit pairs has odd parity and every affine function has even parity. The given implementation uses one. [Carry.obl](Carry.obl) declares the comparison columns, including a supplied constant for verification. The [runner](native.py) also replays the original 256 turns, 15 planes and the four-state future control, checking every refuted and proved judgment after individual reversal.

## 5. Next irreducible reduction

For every h and every fixed assignment of $3^h$ ordered records to admissible compact sites, is the exact independent excess nonnegative? By (1) this is equivalent to the unrestricted sign problem. A bounded h without another argument cannot certify the limit just by the positivity of its finite minimum. The all-depth condition does not describe equality at W or D since no finite table in this interface produces their uniform laws. The arithmetic and stability results explain exactly which transfers use original selector information and which require supplied assignments, contexts and independent execution.

[Codes](codes.csv) · [Entropy enclosures](stability.csv) · [Rational checks](check.py) · [Independent replay](replay.py) · [Lean scalar lemmas](Bridge.lean) · [Replay script](verify.sh) · [Formal dependencies](lean.log) · [Native output](native.log). Run the script twice with the tools and absolute B of the release replay. The two arithmetic scripts use exact rational bounds. The first encloses binary entropy loss by its even-power series through order 32 with geometric remainder. The other expands each log by the atanh series through order 499, with absolute combined remainder below $3^{-499}$ since the argument has modulus at most $1/3$. The general probability, arithmetic packing and matrix arguments are written proofs. Native cases replay declared finite inputs. Lean checks eight indicated scalar facts and uses only standard dependencies. No physical event, selector, source authentication or new primitive is derived.
