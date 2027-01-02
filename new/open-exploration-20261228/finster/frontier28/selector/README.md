# 190 · A five-request switch in the native frame decoder

[Conference construction 187](../native/README.md) · [December 21 selection and F18 transport](../../frames/README.md) · [Earlier parity problem 175 §6](../../coherence27/balanced/README.md) · [Exact reader](check.py) · [All selector vertices through five](selectors.csv)

## What six comparisons buy

In one fixed star and spare axis, take the eight valid conference frames in 187. Let column signs $b\in\{\pm1\}^4$ modulo overall sign choose the frame. Put $e_{ij}(b)=b_i b_j$ for the six unordered pairs. These are just relative sign comparisons. Given b and c, take one uniform signed site from each independently, both at squared radius two. In normalized units at the crossing the exact excess over $.94$ is
$$
 D(b,c)=\frac4{75}\#\{i<j:e_{ij}(b)\ne e_{ij}(c)\}=\frac4{75}d(4-d)
$$
where d is Hamming distance before quotienting. Hence even under **arbitrary coupling of the two frame settings**, the excess is $2/75$ times the sum of the six one-minus-correlation values, provided the conditional site sampling is as stated. The finite comparison signs in the native model compute these disagreements by otherness. The calibrated price per disagreement uses the supplied spectrum.

Indeed the sign-averaged excess above the determinant floor at absolute cosine m is $2m(1+m)$. Each changed row of equal missing index goes from 4 to $8/9$, and there are three changed rows at $d=1$ or four at $d=2$. An ordered pair of different missing indices gains $20/9$ precisely when the two remaining column signs disagree in their change, giving $2d(4-d)$ such pairs. Divide the total change by 25. The spare axis contributes no change. Complement symmetry covers all d.

Retaining a uniform common setting gives $.94$. Fresh independent uniform settings give $1.10$, with **the same single-site law**. In the second experiment the six sign means suffice for price and miss exactly the fourth-order parity coefficient of the eight probabilities by the character basis of the quotient. The first experiment conditions the two sites on the same setting. Only the second evaluates the independent price of the one-site mixture.

## A declared map from the original selector

Encode the six marked F18 star endpoints **injectively** into these eight settings, using a fixed table. This is an extra decoding experiment. It neither rotates an actual instrument nor identifies the six stars with a set of real axes. Injectivity is the requirement of preserving endpoint identity and is essential, since otherwise a constant encoding wins.

Use the exact two-pair Beal target of the cited frame proof. For a finite almost surely nonnegative integer count N independent of its iid uniform actors,
$$
 E(3/8)^N=3/28,\quad E(-1/8)^N=1/28,\quad
 Z=(5/8)^N,\quad 1/7<\lambda=EZ\le4/13 .
$$
Conditional on Z, masses of the initial and five remaining labels are $(1+5Z)/6,(1-Z)/6$. Compare fresh independent histories ($r=\lambda^2$) with sharing just N and redrawing the actors independently ($r=EZ^2$). More generally r is the product moment of the two biases with independent actor streams given the counts. Let k of the five noninitial settings have opposite parity to the initial setting. Exactly $k=2,3,4$ are possible because each parity has four settings. Different settings cost $16/75$ extra for equal parity and $12/75$ for opposite parity. The exact mean excess is therefore
$$
 \frac{16}{75}\frac56(1-r)
 -\frac2{75}\left[\frac{2k}3(1-\lambda)-\frac{k^2}9(1-2\lambda+r)\right].
$$
Sharing a count strictly reduces this excess at each k, since the coefficient of r is negative and an exact selector cannot be constant. Retaining the entire endpoint makes the excess zero.

Three always beats two (use $r\le\lambda$). Four beats three precisely when $8\lambda-7r>1$, with equality a tie. For independent draws this holds strictly throughout the bias range. The four-opposite excess decreases with bias, giving minimum $568/4225$ at $4/13$. For shared counts the **first possible reversal is cap five**. At cap four every vertex has $8\lambda-7r>1$. At cap five take the probabilities $(261,655,4096)/5012$ on $(0,1,5)$. Then the difference from 1 is $-105587919/1313865728$. The exact reader solves all three-column systems on counts zero through five and verifies invertibility. This suffices since normalization and the two constraints force every vertex onto at most three columns by a two-sided null perturbation. The two selectors at caps three and five can also be mixed to attain a tie. The switch concerns the decoder minimizing price under the specified coupling. It does not alter the original Beal target.

The cap-five witness uses mean $21135/5012$ requested actors per stream. In the original implementation each uniform actor costs four fair bits and moves a given star with probability $5/16$. Producing the count and supplying the six-to-eight table are separate. The table occupies 18 raw bits if stored as six three-bit rows. Conditional uniform signed-site preparation costs $\log_2 10$ bits of entropy. With fresh fair bits the exact minimum mean length for this preparation alone is $23/5$. After k bits any exact sampler leaves probability at least $(2^k\bmod10)/2^k$ unresolved by integer counts per output. Splitting unresolved prefixes in two and using as many complete groups of ten as possible attains each bound. Sum using the cycle $2,4,8,6$ from k one. None of these calculations supplies a source of random bits or an occurrence rule.
