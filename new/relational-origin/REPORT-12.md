# 12 · What a repeat tells us about occurrence

[Interactive counts](histories.html) · [Histories](REPORT-09.md) · [Mixture theorem](REPORT-10.md) · [Entropy](REPORT-11.md) · [Lean](Transport.lean) · [Exact checks](evidence/transport-counts.txt) · [Native check](Transport.obl)

There is a way to separate the question an occurrence puts to the target from the motion it causes. It works even if the initial target is unknown. This gives a counting identity before any probability enters. With the precise equal-weight hypothesis of 10, the long-run fraction of immediate repeats measures the number of initial profiles that remain possible forever. Finally, in a larger class of laws, a single comparison on four tests characterizes the entire equal-weight hypothesis.

## 1 · Carrying every test back to the start

Work on the generated comparison profiles of 05. A nonzero actor $a$ turns $x$ into $T_a x=x+B(x,a)a$. A call is effective if $B(x,a)=1$. For a chronological word $a_1,\ldots,a_l$ use the **total** turns to define

$$G_0=I,\qquad G_i=T_{a_i}G_{i-1},\qquad b_i=G_{i-1}^{-1}a_i.$$

The $b_i$ ask questions of one and the same initial profile. The construction is defined even on an infeasible word. No initial profile or numerical coordinates are needed to construct it. The inverse reads $a_i=G_{i-1}b_i$ and updates $G_i$ in order. Relabeling all profiles by a comparison symmetry just relabels this whole calculation since it preserves fusion. We are working within one full profile structure. A map between two independently given structures would be extra data.

This uses the test transport of [06, section 3](REPORT-06.md) and [Observer 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/067ad533b9bef1e9522622b94954fde547e5f9e3/new/observer-composition/REPORT-16.md). Three properties matter here.

1. All calls move their target from $x$ exactly when $B(x,b_i)=1$ for every $i$. Indeed $B(G_{i-1}x,a_i)=B(x,b_i)$.
2. The two prefix spans agree at every length. Each transported letter differs from the original by a combination of earlier letters. This triangular relation is invertible.
3. $a_{i+1}=a_i$ exactly when $b_{i+1}=b_i$, because $T_{a_i}$ is an involution fixing $a_i$.

[Transport.lean](Transport.lean) checks the inverse in both directions, the common-input test and the adjacent-equality equivalence. The actual actor order remains essential for reconstructing outputs. In particular permuting the tests need not preserve a full effect.

One event can therefore be completely redundant as a test and still move the target. In particular a second identical actor reverses the first move. It cannot refine the set of initial targets.

## 2 · A probability-free identity

Now take finite comparison rank $N\ge2$. Let $D$ be a nonempty affine set of possible starts avoiding zero. Define its common hitting tests by

$$A_D=\{b:B(x,b)=1\ \text{for every }x\in D\}.$$

If $D=x+W^\perp$ and $r=\dim W$, this is $\{b\in W:B(x,b)=1\}$. Its size is $q=2^{r-1}$. The hit set spans $W$, so the starts hitting all its members are exactly $D$. The dual statement follows by exchanging sides. Thus these two assignments are inverse on all nonempty affine sets avoiding zero.

**Every finite sequence drawn from $A_D$ translates into a unique sequence of calls successful from every point of $D$, and conversely.** This is the full shift on $q$ tests. The equality of adjacent calls is preserved by translation. Specify any pattern of repeats and changes between successive calls. If it has $c$ changes, the number of compatible words is exactly

$$q(q-1)^c.$$

Choose the first test freely. At each change there are $q-1$ options and at each repeat there is exactly one. For $q=1$ take the zero exponent to give one. This counts initial domains containing $D$.

In particular, with $d=2^{N-1}$,

$$\boxed{|D|\,q=d.}$$

One additional bit of unresolved starting ambiguity halves the number of choices per step that work simultaneously for every possible start. If the word must have **exactly** domain $D$, its probes must span $W$. At most $(2^r-1)(q/2)^l$ of the $q^l$ words fail this span condition by the hyperplane count of 10. Exact domain therefore has the same exponential rate. Even fixing a compatible final effect has that rate along attainable lengths by 09.

There is a consequence for the cost of recording occurrence. If a record, supplied along with length and an exact nonempty effect of rank $r$, must recover its ordered calls without error, it needs at least $\lceil\log_2 C_l(g)\rceil$ bits in fixed length, by counting. Indexing those spellings suffices. From 09 the rate is exactly $r-1$ bits per call. Thus

$$\boxed{\log_2 |D|+\text{asymptotic record bits per call}=N-1.}$$

The two quantities measure different things. The first is the ambiguity of the initial state in bits. The second measures the growing cost of distinguishing actual histories having the same boundaries. When the boundaries identify the starting point exactly, the missing ordered record grows at the **largest** possible rate. This result needs neither a distribution on histories nor the occurrence of any particular word.

For a finite check, take rank four and eight effective calls. Exactly 225 complete effects identify a unique start. For **each** such effect between 991,872 and 1,075,200 distinct eight-call words give precisely that effect. The worst case needs 21 bits even after disclosing the length and complete partial map. This is the eighth row of [the enumeration](evidence/spellings-4.json), independently reproduced in the [explorer](histories.html).

This growth survives forgetting profile names. At fixed finite rank any orbit of simultaneous relabelings has at most $|\operatorname{Sp}(V,B)|$ members, independent of word length. Even allowing a cyclic shift and reversal where meaningful multiplies this bound by at most $2l$. Both have zero effect on the rate. Thus the ambiguity cannot be eliminated by regarding names and the origin of a cyclic record as conventional.

A clock and the complete boundary map still allow a growing number of alternatives. Intermediate observations or an exterior history record can distinguish them. The rate quantifies how much extra information such a record must supply for exact recovery. It does not imply that the record exists or that fresh randomness is physically consumed.

## 3 · Repetitions measure what remains hidden

Consider the laws of 10 on indefinitely continuing effective calls. Condition **(P)** assigns equally long words with the same full partial effect equal prefix probabilities. By the mixture theorem, one may draw $D$ with weights $\pi_D$, then draw the $b_i$ independently and uniformly from $A_D$ and translate to calls. This is equivalent to the component construction in 10 by section 2. Almost surely the eventual set of compatible initial points $D_\infty$ is this $D$.

Let $I_i$ be one if $a_{i+1}=a_i$ and zero otherwise. Within a component, the mask count in section 2 gives independent Bernoulli variables with parameter $1/q$. Overlapping pairs cause no complication since the count applies to every simultaneous pattern. The ordinary strong law of large numbers gives

$$\boxed{\lim_{l\to\infty}\frac{1}{l-1}\sum_{i=1}^{l-1} I_i
=\frac{|D_\infty|}{2^{N-1}} \quad\text{almost surely}.}$$

This statistic requires only equality of consecutive actors. It recovers the size of the surviving set, without its names. It does not require access to the values of $G_i$ or $x$. The mixture need not have a fixed rank. Even at a finite nonempty prefix $w$,

$$d\,\Pr(\text{repeat next}\mid w)=\mathbb E[|D_\infty|\mid w].$$

Both sides are conditional on a positive-probability prefix. The quantity on the right is the expected **eventual** number of starts, which can be smaller than the present number. At rank four the possible limiting values are as follows.

| Starts remaining | Common choices per call | Repeat fraction | Record bits per call |
|---:|---:|---:|---:|
| 8 | 1 | 1 | 0 |
| 4 | 2 | 1/2 | 1 |
| 2 | 4 | 1/4 | 2 |
| 1 | 8 | 1/8 | 3 |

A single admissible path can violate this statistical conclusion. In rank two start at 2 and repeat the word $1,2,3$. The path goes through 3 and 1 back to 2 each time. Its initial point is identified, and it never repeats an actor consecutively. It has limiting fraction zero. The law concentrated on this path violates (P).

The Shannon block entropy also admits an exact decomposition. At fixed $D$ all $q^l$ allowed prefixes have equal weight, so

$$H(a_1,\ldots,a_l)=l\,\mathbb E[\log_2 q]+I(D_\infty\,;\,a_1,\ldots,a_l).$$

The mutual information is at most the entropy of a finite variable. Dividing by $l$ gives the rate $N-1-\mathbb E[\log_2|D_\infty|]$ without assuming stationarity. The maximum rate within (P), eventual identification almost surely, and the minimum possible initial repeat probability $1/d$ are equivalent. Without name symmetry any distribution of singleton starts attains these. With invariance under every comparison symmetry, transitivity forces equal singleton weights by mixture uniqueness. This gives exactly the counting law of 11.

## 4 · One four-call test for the whole hypothesis

We can now ask how to recognize (P) without comparing arbitrarily long products. An extra structural condition must be explicit. Assume a consistent law on indefinitely continuing feasible calls, with the **transported tests** exchangeable. This means every finite test vector has the same distribution after permuting its positions. It is a condition at all lengths. Neither the static pairing nor exchangeability of a single finite batch guarantees it.

Define two numbers using ordinary binary fusion on profiles,

$$R=\Pr(a_2=a_1)=\Pr(b_2=b_1),\qquad
F=\Pr(b_4=b_1+b_2+b_3).$$

**Theorem.** With this exchangeability, $F\le R$. Equality holds exactly for the laws satisfying (P). Conversely every law of 10 has exchangeable transported tests. Thus exchangeability together with **one scalar equality** characterizes the whole family.

**Proof.** An infinite exchangeable finite-alphabet sequence is a mixture of independent draws from some random probability vector $u$. For completeness, the empirical probability vectors through length $l$ have a subsequential limiting distribution on the compact simplex. For a fixed sample size $k$, drawing indices uniformly without replacement gives the first $k$ tests in law by exchangeability. Drawing with replacement gives a mixture of independent samples from the empirical vector. The two agree under a coupling except with probability at most $k(k-1)/(2l)$. Take the same subsequential limit for each fixed $k$, using continuity of each product of $k$ weights. This proves the representation. Almost every $u$ has support in a common hit set. Otherwise a finite infeasible list would have positive probability, since there are only finitely many supports.

Set $u(0)=0$. Within a component the repeat probability is $R_u=\sum_a u(a)^2$. The fusion probability is $F_u=\sum_{a,b,c}u(a)u(b)u(c)u(a+b+c)$. Translation permutes the full space, hence

$$\boxed{R_u-F_u=\tfrac12\sum_{b,c}u(b)u(c)
\sum_a\big(u(a)-u(a+b+c)\big)^2.}$$

Expanding the square gives the two equal norm terms and the fusion term. Equality in the mixture forces equality in almost every component. Whenever $b,c$ occur with positive weight, translation by $b+c$ then preserves the entire weight vector. Fix one supported $b_0$ and let $U$ be the span of all $b+b_0$ with $b$ supported. The support lies in $b_0+U$. Translation invariance fills that coset and forces one common positive weight there. This is uniformity on an affine set avoiding zero, necessarily $A_D$ for a unique $D$ by section 2. Translating back gives precisely a mixture of 10. Conversely a uniform measure on such a set has zero defect and the required symmetry of its independent test draws. This proves both directions.

In fact, with exchangeability alone the smallest possible $R$ is $1/d$. The support of each $u$ has at most $d$ points. Cauchy–Schwarz gives $R_u\ge1/d$, with equality exactly for uniform draws from an entire hit set. Hence under name symmetry the minimum repeat fraction again singles out the law of 11. Minimizing repetition would itself be a choice of criterion.

## 5 · Why three calls cannot certify this

In rank two let transported tests be drawn from $\{1,2\}$, both hit by 3. Choose a parameter $\theta$ once. Conditional on it, draw test 1 with probability $\theta$ independently at each position, otherwise test 2.

* Law A uses $\theta=0,1/2,1$ with weights $1/8,3/4,1/8$.
* Law B uses $\theta=1/4,3/4$ with weights $1/2,1/2$.

Their first three moments agree. Consequently every test prefix through length three, and therefore every actual call prefix through length three, has identical probability. Both laws are exchangeable in the required coordinates. Both have $R=5/8$. Law A has $F=5/8$ and Law B has $F=17/32$. Thus even the complete three-call probability table cannot decide the matter.

There is a direct witness in the original calls. The words $(1,1,1,3)$ and $(2,3,1,2)$ both succeed only on 3 and send it to 1. Law A gives each $3/64$. Law B gives them $15/256$ and $9/256$. [Exact enumeration](transport.py) checks the original products independently.

The equality of two frequencies is an assertion about a law. A finite sample cannot certify exact equality. The deterministic result in section 2 and the assumptions of sections 3 and 4 should be kept separate. The register counts the room for distinct histories. It does not choose what happened.
