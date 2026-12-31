# 32 · An eraser is a possible first maker

[31 · Establishment and persistence](REPORT-31.md) · [Lean count](partition/Counts.lean) · [Exact tests](partition/law.py) · [Results](evidence/partition-law.txt)

**At a fixed marked value, exactly the same incidence controls how that mark could have been made, how it can be erased, and which distinctions its observation compresses.** This gives a test for uniform preparation from two experiments. Even a perfectly uniform distribution of actual marks alone fails that test as evidence about preparation.

## 1 · A reversible incidence

Fix one of the compatible plus refinements of [31](REPORT-31.md) on a separated binary alternating space of dimension $r=2m>0$. Put $s=2^m$, $N=s^2$. Use nonzero values only. Write $X$ for the zero class (fresh), $Y$ for the one class (marked). Define

$$F=|X|=(N+s-2)/2,\quad M=|Y|=(N-s)/2,\quad D=N/4,\quad k=(N+2s)/4,\quad \ell=(N-2s)/4.$$

For $z\in Y$, set $E_z=\{x\in X:B(x,z)=1\}$. Sending $x$ to $(x,x+z)$ bijects $E_z$ onto the ordered fresh makers of $z$. The same $x$ turns $z$ back to $x+z$. All other fresh actors fix $z$. Every actor in $Y$ preserves the partition. These claims follow from polarization and alternation, including the converse. They are identities of possible calls.

**Proof of the counts.** Write $\chi_w(v)=(-1)^{B(w,v)}$ and $\epsilon(v)=(-1)^{Q(v)}$. Then $\sum_v\epsilon(v)\chi_w(v)=s\epsilon(w)$ by translating by $w$. At zero this follows by multiplying the sum $1+1+1-1=2$ on each hyperbolic plane. Nontrivial characters sum to zero by a sign-reversing translation. Summing $(1+\epsilon)(1-\chi_z)/4$ counts $k$ fresh neighbors for marked $z$, and $D$ for nonzero fresh $z$. Zero contributes nothing. Subtract from $N/2$ to get $\ell$ marked neighbors for each mark, $D$ for each fresh value. A marked neighbor of a mark likewise indexes one ordered marked pair producing it. Hence $FD=Mk$. In [Lean](partition/Counts.lean) the translated-sum proof takes the unshifted Gauss sum, a translation-invariant enumeration and a positive witness as inputs. [Transport](partition/Transport.lean) supplies the inverse on each edge. If the sign is minus the same computation uses $-s$ in place of $s$. Maximum safe preparation selects the plus case in [29](REPORT-29.md).

## 2 · The process has to supply a law

For independently drawn fresh parents with laws $p,q$, when each sampled opportunity is issued, define

$$g_z=\sum_{x\in E_z}p_xq_{x+z},\quad G=\sum_zg_z,\quad \pi_z=g_z/G,\quad
\rho_z(x)=p_xq_{x+z}/g_z.$$

$G$ is the probability of a hit. $\pi$ is the resulting mark law conditional on a hit. $\rho_z$ is the conditional law of its ordered pair, indexed by the first maker. Conditional expressions require positive denominators. For correlated inputs or selective execution replace the products by actual joint mass of issued pairs per trial. An unissued offer contributes zero. Algebra does not specify this mass.

For uniform independent fresh inputs $G=D/F$, the mark is uniform, and each posterior is uniform on $k$ ordered pairs. For a subsequent independent fresh actor with law $t$ the erasure probability at $z$ is $(Ct)_z$, where $C_{zx}=B(z,x)$ for $z\in Y,x\in X$, treated as a real 0–1 matrix. Its average is $\pi^\top Ct$. For uniform $t$ this is always $k/F=s/(2(s-1))$. For uniform marks it has that same value for **any** independent $t$.

A sequence of independent uniform fresh turns on a nonzero recipient gives a two-state chain with probabilities $D/F$ for fresh to marked and $k/F$ for marked to fresh, including silent turns as stays. Its stationary marked weight is $M/(N-1)$. After $h$ turns the difference in marked probabilities between starts of opposite class is $(-1/F)^h$, taking marked minus fresh. This loss of information is for hidden independent commands with a fixed reader. Known commands can be undone. The [transported reader](REPORT-31.md) preserves the initial bit exactly.

### A family of indistinguishable preparations

Let $u$ be uniform on $X$, and $v$ uniform on the nonzero members of a maximal totally singular $m$-plane $L$. Take $p=q=(1-\tau)u+\tau v$. Any mark lies outside $L=L^\perp$, so exactly $s/2$ elements of $L$ hit it. Two draws in $L$ cannot hit. Each cross term therefore has a constant contribution per mark. For $0\le\tau<1$,

$$G=(1-\tau^2)D/F,\qquad \pi_z=1/M,\qquad (Cp)_z=k/F.$$

At $\tau=1$ there are no hits. For $r\ge4$ and $0<\tau<1$ exactly $s$ out of $k$ ordered makers have one parent in $L$ and the rest have neither. This lowers the conditional entropy strictly. For example, in rank four take $L^*=\{1,4,5\}$. At $\tau=1/2$, the hit rate changes from $4/9$ to $1/3$ and the residual uncertainty from $2.584963$ to $2.392147$ bits. Even observing **every mark-specific erasure rate** would miss this change.

Rank two already permits a biased hit rate, a deterministic ordered pair or indefinite silence. Rank four is the first nonconstant mark alphabet. Giving 1 weight four and the other eight fresh points weight one in each draw yields $G=5/12$, nonuniform marks and mean erasure $7/10$ with that same actor law. Choosing just the pair $(1,2)$ gives point mass at 3. Nothing in the reversible equations requires even one issue.

## 3 · Exact diagnosis of preparation

Use $A_{xy}=B(x,y)$ on $X$, again over the reals. Write $J$ for all ones and $\|\cdot\|$ for Euclidean norm. Two matrix identities suffice.

$$ A^2=\frac N8(I+J)-\frac s4A,\qquad C^\top C=\frac N8(I+J)+\frac s4 A.$$

For distinct $x,y$ sum $(1+\epsilon)(1-\chi_x)(1-\chi_y)/8$ and use $\epsilon(x+y)=(-1)^{B(x,y)}$. Change the plus to a minus for the second identity. The diagonal counts are $D$. Thus on centered vectors $A$ has possible eigenvalues $s/4,-s/2$ and $C^\top C$ has respective eigenvalues $3N/16,0$. The multiplicity of the negative eigenvalue is $(s+4)(s-1)/6$, by zero trace, dimension $F$ and the constant eigenvalue $D$. This is exactly the nullity of $C$. In particular the erasure experiment alone has a large kernel.

**Uniformity test.** Under one common fresh law $p$ for both independent parents and the independent erasing actor, set $e=Cp$, $G=p^\top A p$. Then

$$\boxed{\displaystyle
\|p-u\|^2=\frac8N\|e-(k/F)\mathbf1\|^2+\frac2s(D/F-G).}$$

Indeed substitute $p-u$ into the second identity and use $Au=(D/F)\mathbf1$. This determines the full collision entropy $-\log_2(1/F+\|p-u\|^2)$ of the preparation. **Uniform preparation is equivalent to the nominal hit rate and constant erasure across marks together.** A constant erasure vector has its nominal mean by the column counts. Measuring only successful receipts cannot supply the denominator of the hit rate. The test needs exposure to every mark and trials with known opportunities. This is a diagnostic under the stated sampling hypothesis, never a certificate that all opportunities were issued.

There is another operational characterization. A fixed independent fresh actor law makes the partition a two-state Markov description for **every** initial recipient (strong lumpability) iff the law is uniform. Equal crossing rates on $X$ require $Ap$ constant. The spectrum above excludes a zero eigenvalue, forcing uniformity. The converse was calculated in section 2.

**One uniform parent.** With $q=u$, one gets $\pi=Cp/D$ and $\rho_z(x)=p_x/(Cp)_z$ on $E_z$. The hidden first maker and an independent future actor of law $p$ conditioned on erasing this same $z$ have exactly the same posterior. Thus every compressed probe has the same defect in both experiments. With $P_+$ the projection onto the centered $s/4$ eigenspace,

$$\Pr(\text{erasure}\mid\text{hit})=D\sum_z\pi_z^2
=D\,2^{-H_2(\pi)}=k/F+\tfrac34\|P_+(p-u)\|^2.$$

Here $H_2$ is Rényi collision entropy. This bound and coincidence of posteriors use the uniform second parent. General products use section 2.

## 4 · Exactly which symmetry suffices?

Assume the law of *ordered successful pairs* is invariant under every simultaneous turn with marked actor. This is a new hypothesis about weights. There is one orbit in rank two and every rank at least six. There are **two orbits of size 18** in rank four.

For the proof, fresh points are connected by hits. Distinct silent points have $N/8$ common fresh neighbors by the matrix identity. A hit $x,x'$ can be swapped by the marked actor $x+x'$. Fix $x$ and a fresh partner $f$. The other possibilities for the partner, including $f$ itself, are exactly $y_w=f+w+Q(w)x$ for $w$ in the orthogonal complement of this hyperbolic plane. The complement has plus type. Since $B(y_w,y_v)=Q(w+v)$, a step by a nonsingular direction is a swap via the marked actor $y_w+y_v$ fixing $x$. In complement dimension at least four these directions span. For a basis vector $a$ choose a separate hyperbolic pair $b,c$ and write $a=(a+b+c)+(b+c)$. Dimension zero is trivial. In dimension two there is just one such direction, giving at most two orbits. In the rank-four coordinates of 31, the marked hit graph splits into the triangles $3,13,14$ and $7,11,12$. Marked turns cannot exchange them. Each triangle indexes 18 ordered fresh pairs, proving the claim.

Thus symmetry forces equal weights in one orbit, leaving the relative masses of the two triangles free in rank four. Invariance under the entire orthogonal group also exchanges them, since any ordered fresh hit extends to a hyperbolic basis. Neither symmetry is an execution rule. Conversely under independent preparation with positive hit rate, uniform **ordered hits** in rank at least four force both marginals uniform. All edges must have the same positive product. Any two distinct fresh vertices have a common fresh neighbor by the formula for $A^2$, so their left weights agree, and likewise for right weights. At rank two equal biases on both draws already suffice.

## 5 · Information left in the mark

All entropies here condition on success. The map from an ordered pair to its mark and first maker is invertible. Consequently

$$H(mathrm{pair})=H(pi)+sum_zpi_z H(ho_z).$$

The deficit from $\log_2(Mk)$ is the sum of the deficit of the mark from uniform and the average deficit of the maker posterior from uniform on its $k$ possibilities. For full support the worst-case residual cost given the mark is $\lceil\log_2 k\rceil$ bits whatever the bias. With restricted support replace $k$ by the maximum conditional support. No entropy of occurrence times or of speculative unissued trials is included.

**Dec 21 compression.** Use the signed first-maker probes $\chi_w$ after fixing a mark $z$. Write $\mu_w=\mathbb E_{\rho_z}\chi_w$. Compression to the observed mark gives the mixed defect

$$\Delta_{uv}=\mu_{u+v}-\mu_u\mu_v.$$

This is the conditional covariance, obtained by subtracting the product of compressed multipliers from the compressed product. In the projection notation it is $PT_u(I-P)T_vP$. The diagonal is $1-\mu_u^2$, twice the disagreement probability of independent conditional replicas of that reading. This reconstructs the argument from the recovered Dec 21 OCR, lines 19916 and 20687–20729, SHA-256 as in [26](REPORT-26.md). The normalization here is explicit. For indicator probes use ordinary Bernoulli variance instead. The [continuation test](REPORT-18.md) must also include any required future reads.

For the complete set of $N$ masks the character columns are orthogonal with squared length $N$. Hence the defect has rank $|\operatorname{supp}\rho_z|-1$, by factoring through $\operatorname{diag}(\rho_z)-\rho_z\rho_z^\top$. At uniform ordered hits all $k-1$ positive eigenvalues are $N/k$. Directly multiplying the character into the first counting sum gives

$$4k\mu_w=N(\mathbf1_{w=0}-\mathbf1_{w=z})+
s\epsilon(w)(1+\chi_w(z)).$$

The probes 0 and $z$ are determined. All others have mean zero or $\pm2/(s+2)$. In particular maximal mark entropy coexists with substantial compression of maker information. Rank, variance and entropy measure different losses.

**[FAIR-LAW](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dfdfaeee/deep-pass-20261222/open-questions/FAIR-LAW.md).** For a uniform mark and nonzero mask $w$ the signed mean is $-\epsilon(w)/(s-1)$. For the word distribution $P$ of any $h$ independent linear probes of **one** mark, Parseval on the $h$-cube therefore gives exactly

$$\chi^2(P\|U_h)=\frac{2^h-1}{(s-1)^2},\quad
\mathrm{TV}\le\tfrac12\sqrt{\chi^2},\quad
h-H(P)\le\log_2(1+\chi^2).$$

The inequalities follow by Cauchy–Schwarz and Jensen. For fixed $h$ the word becomes fair asymptotically. At $h=r$ the entropy deficit is $\log_2(N/M)$, tending to one bit, and total variation is $1-M/N$, tending to one half. This differs from the full nonzero family, whose only missing word at full rank is zero. Independent probes need not yield independent readings, and these word bounds imply no temporal sampling law.

[Exact audit](evidence/partition-law.txt) counts all makers, neighbors and erasers through rank ten, checks rational weights, the two-experiment identity, the character formulas and projected histograms. Every conditional mask is checked on every mark through six and on two marks above six. Incidence products and successful-pair orbits are exhaustive through eight. Only displayed logarithms and entropy cross-checks use floating point.
