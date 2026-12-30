# From the signed defect to effective action

[Report 25](../README.md) · [Exact checks](origin.py) · [Log](origin.log) · [Spectrum](spectrum.json) · [Relational Origin 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/REPORT-12.md)

## 1. Which possible starts count?

Fix a retained record value. Work on the separated full profile space $V$ of binary dimension $N$ with nondegenerate alternating pairing $B$. Grant all actors. Write $X$ for a possible nonzero profile, $S$ for the nonempty set of possibilities and $F=x+U$ for its affine hull, $k=\dim U$. Put $d_*=2^{N-1}$, the number of actors that hit any specified nonzero target. A **common** effective actor must hit every member of $S$. This is a stronger demand than effectiveness on the actual target. Holding or making a silent call is outside either count.

Any common actor $a$ obeys $a\in U^\perp$ and $B(x,a)=1$. These conditions suffice. Hence the number $q$ satisfies
$$
 q=\begin{cases}2^{N-1-k}&0\notin F,\\0&0\in F.\end{cases}
$$
This proves the extension of the affine counting identity $|F|q=d_*$ to arbitrary supports with a common hit. In particular replacing $|F|$ by $|S|$ can fail dramatically. The common actors, when present, span $U^\perp$ since they form one nonzero level of a functional there. Hitting all of them recovers precisely $F$.

The successful first hit $a$ carries each $y\in F$ to $T_a y=y+B(y,a)a$. The involution $T_a$ preserves $B$ by expansion, so the next common actors are the images of the original ones under $T_a$. Induct on the prefix. At length $l$ exactly $q^l$ words are effective throughout for all possible starts. This is the transported-test argument of [Origin 12, sections 1–2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-12.md). For $q>0$ even requiring the **exact** domain $F$ and fixed compatible final effect costs only a bounded number of letters in the exponential count along attainable lengths. Indeed [Origin 09, section 2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md) extends every opening inside $U^\perp$ effective at $x$ with $2(N-k)+4$ available final calls. The bound and the trivial upper bound give rate $\log_2 q$ for the missing ordered record. Disclosing a boundary effect supplies no preference among spellings.

Now supply any probability law $\mu$ with support $S$, still conditional on this one record. When $q>0$,
$$
 H(X)+\log_2 q=N-1-D_{\rm KL}(\mu\Vert{\rm Unif}(F)).
$$
This is the entropy identity for comparison with a uniform law. Equality to $N-1$ requires uniformity on the entire affine hull. All entropies and divergences use bits.

## 2. A fourth-return test for the affine case

Use the December signed compression separately at each possible probe $a$. On the retained record its bias is $m_a=E_\mu(-1)^{B(X,a)}$. The visible compression reads $m_a$ and $L_a^*L_a$ reads $1-m_a^2$. Average these readings **arithmetically over all $2^N$ probes including zero**. This is a sum over a specified bank, without any occurrence assumption on actors. Define
$$
 M_j=2^{-N}\sum_a m_a^j,\qquad
 \bar b_j=M_j-M_{j+2},\qquad \bar W=\bar b_2 .
$$
These are the [Report 22 returns](../../gluing/README.md#21-the-hierarchy-intrinsic-to-a-specified-compression) for this enlarged family. In particular $\bar W$ need not be $W$ of the centre.

Character cancellation gives, for $j\ge1$,
$$
 M_j=\sum_{x_1+\cdots+x_j=0}\prod_i\mu(x_i).
$$
The right side is a polynomial of the posterior. Interpreting it as a probability uses independent copies. It has no assumed time interpretation. In particular $M_1=0$, $M_2=C=\sum_x\mu(x)^2$, and
$$
 \boxed{\bar b_0=1-C,\qquad
 \bar W=C-M_4=\tfrac12\sum_{b,c}\mu(b)\mu(c)
       \sum_x(\mu(x)-\mu(x+b+c))^2.}
$$
Expand the square and use translation to check the last equality. This is exactly the four-call difference $R-F$ of Origin 12 applied algebraically to the **origin law**. There it tests weights of exchangeable transported actors. No such exchangeability has been used here.

**The average fourth return vanishes exactly when the posterior is uniform on an affine flat.** Indeed equality forces invariance under every difference of supported profiles, hence under $U$. Conversely translations in $U$ preserve the uniform law on $F$. Since zero has no mass the flat then avoids zero. This recovers the equality case of the entropy identity in section 1 by a compression measurement. Neither a single balanced probe nor zero fourth return of that probe suffices.

The odd moments give an independent test. There is no common actor iff $0\in F$, equivalently some odd set of supported points sums to zero. If one exists, choose a smallest such set. Removing any proper nonempty zero subsum or its complement would contradict minimality, so all but one are independent. Its size is at most $N+1$. Thus $q>0$ iff $M_3,M_5,\ldots,M_{N+1}$ all vanish. The first obstruction, $M_3=-\bar b_1$, need not be the only one. In rank four the four basis vectors together with their sum give a five-term obstruction without a triple. The [checker](origin.log) finds 168 such supports among all 32,767 nonempty subsets of the fifteen nonzero profiles.

The hierarchy and $M_0=1,M_1=0$ recover every $M_j$ by subtraction. Even the number of common actors follows as $2^N\lim_{j\to\infty}(M_{2j}-M_{2j+1})/2$, by retaining exactly the biases $-1$. Naming those actors requires their individual labels.

## 3. Two entropy objectives for the next action

First allow **any** supplied rule for selecting an effective actor $Y$ given $X$. For a possible observed word $w$ let $S_w$ be the supported origins at which the calls are all effective. Under any law on such words, Bayes' formula gives
$$
 I(X;w)=E[-\log_2\mu(S_w)]
       +E D_{\rm KL}\bigl(\mu(\cdot\mid w)\Vert\mu(\cdot\mid S_w)\bigr)
$$
where $w$ in the information term denotes the random word. On each posterior support split the log likelihood ratio by the prior conditioned on eligibility. The first term is the identification from successful tests. The second term is information encoded in **which** successful word was chosen. It vanishes exactly when each positive-probability word has constant likelihood on every eligible origin, including any there that its policy might otherwise omit. This is the weakest condition for posterior updating by successful tests alone. It can be imposed at each prefix and requires no equal-weight postulate between words.

Suppose now that $\mu$ is uniform on a $k$-flat avoiding zero with $k>0$. Of the $2^N$ actors, $q$ hit the whole flat, $q$ miss it and $2(d_*-q)$ hit half. A nonconstant binary affine functional takes each value equally often. Let $z$ be the probability that the chosen actor hits half, and let $h_2$ denote binary entropy. Then
$$
 \begin{aligned}
 I(X;Y)&\ge z,\\
 H(Y)&\le h_2(z)+(1-z)\log_2 q+z\log_2(2d_*-2q),\\
 H(Y\mid X)&\le h_2(z)+(1-z)\log_2 q+z\log_2(d_*-q).
 \end{aligned}
$$
The first line follows from the word identity. For the second, reveal the type and maximize within each type. Subtraction gives the third. All bounds are attained together at every $z$. Give each target the same type probabilities and select uniformly among eligible actors of the chosen type. Every half-hit actor is eligible at exactly half the targets. Conversely the last equality requires both preceding equalities and hence this conditional rule, on types used. For $k=0$ only the common type exists.

Maximizing the visible actor entropy gives $z=1-q/(2d_*-q)$ and uniformity on the union of effective menus. Maximizing actor entropy given the actual profile gives $z=1-q/d_*$ and uniformity on each actual menu. These differ whenever $k>0$. The first generally admits other implementations. At rank four on a two-dimensional affine flat there are two common actors. In the maximizing construction for $H(Y)$, move a small amount from one common actor to the other at one target and do the opposite at another. The marginal is unchanged, the eligibility test still holds and the information strictly increases by the divergence term. At the other extreme, choosing one common actor constantly gives zero information. None of these preferences follows from the menu.

## 4. When geometry is exactly the expected information gain

For a general posterior on nonzero origins, **grant the unique maximum of $H(Y\mid X)$ under effectiveness**. Equivalently the next actor is uniform among actual hits for each origin. Then
$$
 \Pr(Y=a)=2^{-N}(1-m_a),\qquad H(Y\mid X)=N-1 .
$$
This channel is injective on origin laws. For $x\ne0$, $\mu(x)=-\sum_a\Pr(Y=a)(-1)^{B(x,a)}$ by character cancellation. The distribution of labeled actors is needed here. Allowing unequal conditional selections destroys this inversion, as constant common selection demonstrates.

Write $\bar H=2^{-N}\sum_a h_2((1-m_a)/2)$ for the average conditional sign entropy. With $c_j=1/[2j(2j-1)\ln 2]$,
$$
 \begin{aligned}
 I(X;Y)&=1-2^{-N}\sum_a(1-m_a)\log_2(1-m_a)\\
 &=\bar H+\sum_{j\ge1}\frac{M_{2j+1}}{2j(2j+1)\ln 2},\\
 \bar H&=\sum_{j\ge1}c_j(1-M_{2j})
 =\bar b_0+\sum_{i\ge1}\Big(\sum_{j>i}c_j\Big)\bar b_{2i}.
 \end{aligned}
$$
Indeed $(1-m)\ln(1-m)=-m+\sum_{n\ge2}m^n/[n(n-1)]$. This converges absolutely even at both endpoints. Symmetrize to obtain binary entropy, using $\sum c_j=1$ by evaluation at $m=1$. Telescope $1-M_{2j}$ in returns. Every odd moment in the correction is nonnegative by section 2.

Consequently **the information gained about the origin from the next effective actor equals the average conditional sign entropy iff there exists at least one common effective actor**. In general
$$
 I(X;Y)\ \ge\ \bar H\ \ge\
 1-C+\Big(1-\frac{1}{2\ln2}\Big)\bar W\ \ge\ 1-C .
$$
Equality to $1-C$ holds exactly for a uniform affine posterior, by section 2. The fourth-return coefficient cannot be increased. Give two distinct profiles probabilities $(1\pm\epsilon)/2$. They have a common actor and half the probes have $|m|=\epsilon$, the rest $|m|=1$. Dividing the excess over $1-C$ by $\bar W$ and taking $\epsilon\to0$ gives the stated coefficient.

For a whole history, grant this uniform choice conditional on every possible past **and** actual profile. Transport the probes back through the observed prefix. This permutes the full bank. The likelihood of that prefix is constant on its eligible origins. Their posterior is precisely the prior restriction and renormalization. After the first effective observation the last actor hits every possible current profile, so there is no further odd correction. By the chain rule, sum the expected $\bar H$ of the successive posterior banks, adding the initial odd correction once, to obtain exactly the expected identification in bits after any finite number of calls. At a uniform affine posterior the next gain is $1-2^{-k}$. Each cutting hit removes one affine dimension and each common hit removes none. With $k=0$ the gain is zero even as the next actor entropy is $N-1$.

These are statements conditional on the declared law. The equality of visible entropy to a specified scalar cannot by itself establish a choice mechanism. In particular a static maximum of the axial entropy of one sign alone determines neither the common menu nor the actor entropy.

## 5. Original packet and prepared orbit on the same full interface

Use precisely [Report 24's execution coordinates](../../prepare/install.py). There are 266 leaves, 266 matching listeners, the hub $s$ and the pair $h,t$. The hub pairs with the first twelve leaves. Its sum with their twelve listeners is radical. Removing the hub leaves independent hyperbolic pairs, so this is the entire radical. The separated quotient has $N=534$. The probe $e_9$ pairs to one with every active boundary state, so its support avoids zero even after affine closure. The 286 inactive flats remain outside this active calculation.

Grant the **full** actor set of this quotient for the following comparison. An effective actor in this experiment can leave the packet. Neither a demand to stay in the original address nor a restriction to the 527 fixed steps is imposed on it. The full-menu theorem therefore supplies an intrinsic diagnostic of the enlarged carrier, without asserting such a dispatch on the original words.

On each original address the counted ensemble is uniform on 512 words. The raw profiles fill an affine nine-flat. After either installation they span dimension 265 with constant reading one, so their affine dimension is 264. The [check](origin.py) verifies these ranks directly after quotienting, including all eight addresses. It follows that
$$
 \begin{aligned}
 H(X)&=9\quad\text{at both stages},\\
 q_{\rm raw}&=2^{524},\qquad q_{\rm prepared}=2^{269},\\
 \log_2(q_{\rm raw}/q_{\rm prepared})&=255.
 \end{aligned}
$$
Thus exactly 255 bits of common effective choice per call are lost on this interface although the number of possible origins and their entropy are unchanged. This is an affine dimension cost of the prepared image. It says nothing about the three additional temporary products spent in the prescribed loader. The selected 527-turn block can include misses. It is a total reversible word and need not be common-effective.

**All orders of the average return.** Restrict each probe to the 512 phases as a binary function. Nondegeneracy makes restriction onto the dual of their span surjective with equal fibres. The raw bank is the affine code with signed bias zero except for its two constants. For the prepared bank, in either assignment, restriction has rank 265. Taking opposite differences at 256 steps gives exactly
$$
 V_9=\operatorname{span}\{\tbinom{u}{j}\bmod 2:0\le j<9\},\qquad 0\le u<256.
$$
See [Report 23, Appendix E](../../cycle/Readout.md) or the independent rank comparison in the checker. Thus the kernel has dimension 256 and is every function on the pairs. Uniform enumeration of the bank is uniform in $V_9$ and in the 256 first-half bits independently.

The first eight binomial columns are all monomials on the lowest three bits by binary expansion of $(1+X)^u$. Column eight is the fourth bit. Hence the number of opposite differences of weight $w$ is
$$
 n_w=\sum_{l=0}^8[\,w=32l\,]\binom8l+256[\,w=128\,].
$$
The weight polynomial of the prepared probe bank, with multiplicities before repetition by the ambient kernel, is
$$
 \sum_{j=0}^{512} A_j t^j
 =\sum_w n_w(2t)^w(1+t^2)^{256-w}.
$$
Each split pair contributes one bit of weight in either orientation. Each unsplit pair contributes zero or two. Therefore $m=(256-j)/256$ has arithmetic frequency $A_j/2^{265}$. This is the entire [exact spectrum](spectrum.json). The complementary dual code consists of repeated half-words $(u,u)$ with $u\perp V_9$ by ordinary binary dot product, by testing the kernel and then the opposite differences.

Both banks have $C=1/512$ and a common actor. The raw bank gives $\bar W=0$ and $I=511/512$ bits under uniform actual-hit choice. In the prepared bank
$$
 M_4=\frac{203}{2^{24}},\qquad
 \bar W=\frac{32565}{2^{24}},\qquad
 0.998589657089995915<I<0.998589657089995916.
$$
The exact information is $\sum_j A_j h_2(j/512)/2^{265}$. The integer checker brackets it by the first 48 terms in section 4 with tail at most $M_{96}$, enclosing $\ln2$ by the positive series for $2\operatorname{atanh}(1/3)$ and a geometric remainder. The centre by itself remains balanced at every address under either loader. Even the full **unlabeled** probe histogram distinguishes raw from prepared yet cannot identify which assignment was used. The two linear codes actually agree as sets of phase readings. Their associations to raw origins can still differ.

## 6. Exact counterexamples at small rank

Use the alternating pairing of adjacent bits, beginning with the two least significant. At rank four consider the two uniform four-point lists $(1,2,4,7)$ and $(1,2,4,8)$. At probe 5 the same named sign column occurs in order on both, with two hits. Thus every geometry built solely from that sign, its record and its weights agrees, including the entropy maximum of a single fair mixed row. But their affine dimensions are two and three, $q$ is two and one, and $\bar W$ is zero and $3/32$. Four is the smallest common support size allowing different affine dimensions over the binary field, since up to three distinct points are affinely independent. Rank four is the smallest separated alternating rank with four nonzero points.

For a collision preserving even the exact complete effect, return to rank two. The words $112$ and $233$ both enact the total permutation $T_2$ and as guarded words both have exactly the domain $\{3\}$ and output 1. The [exhaustion](origin.log) finds exactly two such spellings and none shorter with equal nonempty guarded effect at this rank. This is an instance of the repeated-letter identity of Origin 09. At the end of either history the possible effective actors are the same two, 2 and 3. If an exterior controller is required to repeat the last actor it must remember which word occurred. One bit is necessary and sufficient. The reversible update on that bit and the profile holds the bit fixed and applies $T_2$ or $T_3$ accordingly. The respective outputs are 3 and 2. Without such a retained distinction the common final profile responds identically to every fixed continuation. Across ranks the shortest guarded collision is length two, by commuting independent actors 1 and 4 at rank four. A single successful letter is identified from its input and output by their sum.

These examples separate equality of a sign experiment, equality of state and equality of an occurrence record. A history-sensitive response needs a present carrier for its sensitivity. Neither an entropy maximum nor a level of the signed return series supplies that carrier.
