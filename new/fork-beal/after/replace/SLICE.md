# 4. How to replace a seed without retaining it

[Base theorem](../glue/FILTERS.md) · [Bit-level reduction](../exclusion/PROMISES.md) · [Formal overlap calculation](Slice.lean)

## 4.1 What we are trying to sample

Let $C$ be the full input, $L$ its length. All algorithms below have polynomial clocks on all strings. On the dense single-colour promise, at least half of the uniform seeds enable, and every enabled seed gives the same legal colour. Take fixed $m\ge1$ and assume $D_m$ only where stated. Two distinct tasks matter.

* For **seed replacement** a valid output is any successful seed of the original circuit. Verification evaluates that circuit. Applying this requirement even to constant payloads asks for dense search.
* For **bit recovery** allow a word $(b,z)$ with a fixed polynomial-time check. On every legal source, every accepted word must name the correct bit. A successful seed is one proof format. No requirement to exhibit one is imposed on the general verifier.

In either case the [Report 06 filter theorem](../glue/FILTERS.md#41-polynomially-many-outputs-suffice) says that under $D_m$ a uniform inverse-polynomial success sampler with polynomially many distinct valid outputs exists iff the corresponding deterministic search is possible. In the bit case the verifier is allowed to be part of the construction and the reverse direction uses an empty proof. Thus this existence question is already an exact formulation of the missing implication in that case. We seek **sufficient structure** that can actually be tested against proposed replacements. The new route permits exponentially many distinct outputs and does not require decoding the original tape.

## 4.2 A criterion with no bound on the number of outputs

For each $C$ consider a polynomial-length outer tape $r\in\{0,1\}^N$. On $r$ construct one or polynomially many explicit inner samplers with polynomial-length **word** outputs, padded to fixed lengths. On a useful tape at least one is legal and its unique nonblank word passes the original check. Legal means blank or one identical word over all runs with success at least half. No requirement is put on other inner samplers. Alternatively allow deterministic polynomial lists of candidate words on $r$, in which case a tape is useful if at least one passes.

Let $G_C$ be the set of useful outer tapes. Write $\chi_P(r)=(-1)^{P(r)}$ for a multilinear binary polynomial $P$ of degree at most a **fixed** $D\ge1$. A sufficient condition is that $G_C$ contains the solution set of an arbitrary finite system of degree-$D$ equations of uniform density at least $1/p(L)$ for some fixed polynomial $p\ge1$. Neither the system, its size, a useful tape, nor the values of the certificates need to be supplied. A more general condition suffices. Suppose that on each legal $C$ a real function
$$ h(r)=\sum_i c_i\chi_{P_i}(r)\ \le\ \mathbf1_{G_C}(r) $$
exists with $\sum_i |c_i|\le B(L)$ and $\mathbb E_{\rm unif} h\ge 1/p(L)$, for fixed known polynomial bounds $B,p\ge1$. It may be negative. The bounds alone are needed by the program.

**Conclusion.** Under $D_m$ there is deterministic polynomial-time recovery. For deterministic candidate lists the conclusion holds unconditionally. In both cases it gives a sampler with one possible successful certificate.

**Proof.** Take a uniform multiset of test tapes fooling all these signs to additive error $\epsilon=1/(2Bp)$. The average of $h$ on this multiset is at least $1/(2p)$. Therefore at least one tape is useful. For equations use $B=1$. Each equation indicator is $(1+\chi_P)/2$ after moving the right side into $P$. Multiplying indicators takes XORs of their exponents, of unchanged maximum degree, and the sum of absolute coefficients is at most one. The number of equations does not enter. [Slice.transfer, finds and verified](Slice.lean) give the intersection argument with integer cross-products for unequal list sizes and the verified scan. Negative weights in the more general version are handled by the triangle inequality in this written proof.

Here is an explicit uniform size bound. Use [Viola, Theorem 2](https://www.ccs.neu.edu/home/viola/papers/d.pdf) ([journal DOI](https://doi.org/10.1007/s00037-009-0273-5)). The sum of $D$ independent distributions fooling degree-one signs to $\beta$ fools degree-$D$ signs to $16\beta^{1/2^{D-1}}$. Take $\beta=(\epsilon/16)^{2^{D-1}}$ and choose the least power of two $Q\ge\max(2,N/\beta)$. For one summand enumerate two elements $a,b$ of the field of order $Q$ and take bits $\langle b,a^i\rangle$ for $0\le i<N$ in a fixed binary basis with $a^0=1$. A nonempty parity averages to zero over $b$ unless the corresponding nonzero polynomial in $a$ vanishes, on at most $N-1$ values. This is the standard small-bias construction, see [Alon, Goldreich, Håstad and Peralta](https://www.wisdom.weizmann.ac.il/~oded/PSX/aghp.pdf). A basis presentation can be found in polynomial time in $Q$ by enumerating monic binary polynomials of degree $\log_2 Q$ and testing divisibility by lower-degree monic polynomials through half that degree. The multiset has exactly $Q^{2D}$ indexed tapes with repetitions and is polynomial in $L$ for fixed $D$. A zero-length tape can be checked directly.

On each tape construct the inner descriptions. A legal word instance of width $d$ yields a list of at most $m$ words containing the right word with at most $d^m(m+1)^{2^m}$ calls on the explicit recodings of [Report 05 §3](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization). If the inner sampler has $\ell$ coin bits, $a$ ANDs and $b$ NOTs, the recoded query has $k=\lceil\log_2(m+1)\rceil$ payload bits, $A=a+(m-1)2^m+k(2^m-1)$ ANDs and $T=b+m+3k(2^m-1)$ NOTs. Its true length is
$$ g(\ell+1)+g(A+1)+g(T+1)+g(k+1)+A+T+
(2A+T+1+k)\lceil\log_2(\ell+2+A+T)\rceil $$
with $g(x)=2\lfloor\log_2x\rfloor+1$. Zero-width words need only checking. Input generation and verification are charged. Inspect every candidate with the original check, returning the first success. The program never searches for $h$.

**Legality.** On the useful branch all recodings preserve blank and the unique output. Elsewhere run the code of the assumed total clocked program, normalize malformed replies, and use only independent verification. This permits arbitrary behavior outside the promise. If queries must all be legal, instead require legality of every constructed inner sampler on every enumerated tape. Promised inputs do not automatically confer legality on restrictions. No failed query supplies an answer or a negative certificate. No verification procedure needs to recognize $G_C$.

## 4.3 Rare outputs may fill the entire cube

Consider a polynomial-time proposal map $Y(C,r)$ before an arbitrary blanking decision. It must be evaluable even where the sampler blanks. Suppose one checkable word $w$ occurs with mass $\delta\ge1/p$ on successful runs, measured against **all** tapes. It is enough that for fixed syntax $Y$ is computed from any number of degree-$D$ features of $r$ using XOR, constants and at most $s=O(\log L)$ further shared products. A named final wire means its actual Boolean value, including all nonlinear decoding costs. No bound applies to the verifier's degree.

As in [§1](BUDGET.md), fix one operand per product successively, obtaining at most $2^s$ leaves. Each leaf is defined by degree-$D$ equations in $r$ and the proposal bits there have degree at most $D$. The intersection with $Y=w$ is another such system. Some leaf intersection has mass at least $\delta/2^s$. Every tape in that intersection supplies a passing candidate if the raw proposal is inspected, even where the original sampler would blank. Apply §4.2 with $p$ replaced by $p2^s$. This version uses **no exclusion hypothesis**. It suffices that such representations exist, provided the raw evaluator is actually available.

If $Y$ has at most $P$ distinct successful outputs and success at least $1/S$, use $p=PS$. But exponentially many other distinct successful outputs are allowed. For example on an always-enabled circuit, let $r=(t,x)$ with $x$ a $d$-bit string and propose the seed $t x$ coordinatewise. The zero word has mass $(2^d+1)/2^{d+1}$ and every other word occurs once. The threshold is met with degree two although no polynomial bound on the entire image holds. The all-zero seed is easy on this control. More generally, if only an implicit list from $D_m$ is available, it suffices that it contains $Y(C,r)$ on all tapes giving this passing proposal. This latter condition needs a proof of containment, for example via an always legal single-word inner sampler. Mere existence of a low-degree extension on the nonblank tapes does not provide an evaluator.

## 4.4 A disclosed obstruction to the success-set route

Density of a start set alone gives no polynomial-mass system of bounded degree inside it. The obstruction applies even when every successful trial produces exactly the same valid replacement.

Take $h\ge2$ groups of $b$ bits and one extra bit $z$. Set
$$ F=z\oplus\bigoplus_{i=1}^b \prod_{j=1}^h x_{ji} . $$
Enable iff $F=0$, payload 1. Density is exactly half. One can propose all zeros on success. With the common XOR implementation in [the native controls](native/README.md), compute $b(h-1)$ ANDs for the products, $b$ XORs starting at $z$, then one NOT. The counts are $a=b(h+2)$ ANDs, $T=4b+1$ NOTs and $N=hb+1$ inputs. A tagged model is unique given an enabled tape, and the bit is always 1.

For any polynomial $P$ of degree below $h$,
$$ \left|\mathbb E\,(-1)^{F+P}\right|\ \le\
 \rho=(1-2^{1-h})^{b/2^h}. $$
This is the generalized inner product argument of Babai, Nisan and Szegedy, in the iterated Cauchy–Schwarz form used by [Viola and Wigderson, §3.3](https://www.math.ias.edu/~avi/PUBLICATIONS/MYPAPERS/VW07/vw07.journal.pdf). Fix $z$. Square the absolute average and use Cauchy–Schwarz on the other groups, duplicating the first group independently. Repeat with each group, keeping previously duplicated groups outside the average over the next one. The resulting $2^h$-fold product cancels every monomial missing a group, hence all of $P$ and the fixed $z$. What remains in the exponent is the sum over $i$ of $\prod_j(x^0_{ji}\oplus x^1_{ji})$. These products are independent with mean $2^{-h}$. Taking the root and averaging over $z$ proves the bound.

If $V$ is any simultaneous solution set of degree-below-$h$ equations, its sign expansion has absolute coefficient sum at most one. Hence
$$ |\Pr[V\cap E]-\Pr[V\setminus E]|\le\rho,\qquad E=\{F=0\}. $$
In particular a system wholly inside $E$ has mass at most $\rho$, even with arbitrarily many equations. If at most a fraction $\theta<1/2$ of $V$ is bad, its mass is at most $\rho/(1-2\theta)$. A union of $T$ wholly valid systems covers at most $T\rho$. At degree $h$ a single equation gives mass one half. Choosing $h=2+\lfloor\log_2(b)/4\rfloor$ yields $\rho\le\exp(-\sqrt b/8)$ simultaneously against every smaller degree. The disclosed circuit length is $O(b\log^2(b+2))$.

**Even signed minorants fail.** If $f\le\mathbf1_E$ then on the complement $f\le0$, so $\mathbb E f\le\mathbb E[(-1)^F f]\le B\rho$ for every expansion in the indicated signs of absolute coefficient sum $B$. This excludes every polynomial-norm inverse-polynomial-margin minorant at these degrees. The graph is an easy example for direct replacement. Reading the all-zero proposal even on rejected tapes removes the obstacle. An argument using only the geometry of the successful *starts* misses precisely that possibility.

## 4.5 Exact alternative for the test family

For a fixed tape length and good set $G$, let $\Psi$ be any finite collection of signs including 1. Normalize the coefficient budget to one. The largest uniform mean of a signed minorant from this collection equals
$$
 \min_{\nu\ge0,\ \mathrm{supp}(\nu)\subseteq G^c}
 \max_{\psi\in\Psi}
 \left|\mathbb E_{\rm unif}\psi-\sum_r\nu(r)\psi(r)\right|.
$$
The measure may have arbitrary total mass. Indeed write each signed coefficient as a difference of nonnegative coefficients with sum across both signs at most one. The condition $f\le1$ on good tapes is automatic. In the maximization of the uniform mean assign a nonnegative dual variable $\nu(r)$ to each remaining inequality $f(r)\le0$ on a bad tape, and a nonnegative scalar to the budget. The constraints for the two signs of each coefficient say this scalar dominates both signs of the displayed difference. Finite linear programming duality gives equality since the primal is feasible and bounded. If the optimum is $\tau<1$, the constant sign forces the optimizing mass to be within $\tau$ of one. Normalizing gives a probability law on failures with error at most $2\tau$. Conversely a failing law of error $\tau$ upper-bounds the margin by $\tau$.

Thus, for fixed degree, a disclosed **failure-supported distribution** fooling every allowed sign can falsify the proposed criterion. For §4.4 just take the uniform law on disabled tapes. Its error is at most $\rho$ because its density relative to uniform is $1-(-1)^F$. It can even be sampled directly by choosing the group bits and setting the opposite $z$. This duality is a mathematical classification of the sufficient condition. Optimizing the exponentially indexed program is unnecessary for the positive algorithm.

## 4.6 What is left

The conditional implication $D_m\Rightarrow D_1$ follows if the useful-tape condition of §4.2 can be uniformly realized on arbitrary legal binary inputs with a sound bit verifier. The analogous seed claim needs the seed verifier and would give deterministic dense search. An unrestricted procedure can replace first and check afterwards. The cost, path and intersection obstructions concern different restrictions on that move. None proves that all such unrestricted procedures fail.

## 4.7 A closed form on the start-cost example

At $h=2$ with all affine signs, the exact optimum in §4.5 for the enabled graph in §1 is **$1/(2^b+1)$**. Write $\chi=(-1)^{z+x\cdot y}$. Its Fourier expansion on ordinary parities has nonzero coefficients only on characters containing $z$. For each pair of frequency vectors $u,v$ the coefficient on $z+u\cdot x+v\cdot y$ is $2^{-b}(-1)^{u\cdot v}$, by averaging over $y$ first. Hence the coefficient norm of $1+\chi$ is $1+2^b$. Dividing by that number yields an admissible nonnegative minorant with the indicated mean. Conversely give the uniform law on disabled tapes total mass $2^b/(1+2^b)$. The constant-sign discrepancy and every discrepancy with a nonzero Fourier coefficient of $\chi$ equal the proposed optimum in absolute value. All remaining discrepancies vanish. These are matching explicit primal and dual witnesses. The degree-two system uses the full enable test and recovers a minorant of mean one half.
