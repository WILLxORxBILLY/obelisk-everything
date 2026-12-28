# Which law is being tested?

A statement about the number of possible reports survives a change of weights. A claim about how fair a parity is can change completely. In the same seven-state experiment we can put weights directly on distinctions, or we can take the distinctions produced by independently preparing two states.

## Sharp entropy at fixed width

For a nonempty finite covered table of width $d$, put

$$q_*=\frac{2^{d-1}}{2^d-1},\qquad h_2(q)=-q\log_2 q-(1-q)\log_2(1-q),$$

with zero terms understood by continuity. At least one nonempty XOR is odd with probability $\ge q_*>1/2$. Since $h_2$ decreases strictly from $1/2$ to 1, its entropy is $\le h_2(q_*)<1$. This follows from the [missing zero argument](README.md).

Can all parities simultaneously reach at least this threshold?

* **For a given law**, yes exactly when the aggregate mass on each nonzero word equals $1/(2^d-1)$. If one bias were below its mean, that parity would violate the entropy threshold. Thus all biases equal the mean. Apply inversion. Conversely uniform nonzero mass gives the same odd probability $q_*$ for every nonempty subset.
* **For a given table**, such a law exists exactly when every nonzero word occurs. Choose one representative per nonzero word and assign equal weight there. Repeated sites may have weight zero. One can instead divide each word's mass equally within its nonempty fibre.
* **For a minimum XOR cover**, the archival saturation theorem supplies that support. Consequently the highest achievable value of the smallest parity entropy is exactly $h_2(q_*)$. The characterization by support applies even when the table was found without a minimality argument.

[Attainment](Attainment.lean) proves the law's existence criterion for bias. [AttainmentEntropy](AttainmentEntropy.lean) proves the entropy bound and its attainment criterion. [Uniform](Uniform.lean) gives the fixed-law equivalence and applies `CriticalCover.saturation` in `minimum_attains`. These statements quantify over laws. They do not instruct any agent to find or use an extremizer.

## Can two independent preparations realize it?

Let $V,V'$ be independent samples with the **same** distribution on binary state records. Set $G=V\oplus V'$ and $C=\Pr[G=0]$. Include all ordered pairs for now. Let $b_s=E\chi_s(V)$. By multiplication of signs and independence,

$$E\chi_s(G)=b_s^2,\qquad E[\chi_s(G)\mid G\ne0]=\frac{b_s^2-C}{1-C}\quad(C<1).$$

[TwoDraws](TwoDraws.lean) proves the first identity and the following equivalence for the unconditioned law. The proof works even with signed input weights.

$$[\forall g\ne0,\ \Pr(G=g)=c]\quad\Longleftrightarrow\quad
[\forall s\ne\varnothing,\ b_s^2=C-c].$$

Forwards, sum the signs over nonzero words. Backwards, invert the transform at zero and at any $g\ne0$ and subtract. Conditioning is then simple normalization. For $C<1$, the desired threshold for all nonempty gap parities requires $c=(1-C)/(2^d-1)$. In particular **one balanced state parity and one biased state parity rule out simultaneous attainment**. A restriction to opposite answers of one target may select only some unequal pairs. That is a different conditioning event.

## An exact separation for finite orders

Use the historical model of [exponential-29199](../../3-studies/exchange-and-witnesses/exponential-29199/Read.md). Supply a finite nonempty partially ordered set, one independent fair switch per element, and let the observed state $J$ be the downward closure of the active set. Read all membership bits, without recoding.

**Corollary, hand proof.** Two independent preparations conditioned on distinct ideals attain the sharp parity entropy threshold on those gap coordinates if and only if the order is an antichain. A maximal point is on with probability $1/2$. Any point strictly below another is on with probability at least $3/4$. Their squared biases cannot agree. Conversely an antichain gives the uniform cube and the XOR of two such draws is uniform. Conditioning removes zero. The event has positive probability because both empty and full ideals occur. This uses only the two-draw criterion, not any conjecture about execution.

The state model and the IID criterion have different roles. For a height-two order every nonzero gap occurs, so a law chosen **directly** on gap sites attains the threshold. If this order actually has a comparable pair, the law obtained by independent fair preparation fails. This is the distinction between saturation, existence of a common law, and generation of that law by a process.

### Two lower points under two upper points

[SevenIdeal.obl](SevenIdeal.obl) supplies the seven possible records once each. [Ideals.obl](Ideals.obl) starts from the sixteen switch settings with their actual multiplicities. Separate from the language, assign each setting weight $1/16$. When neither upper switch is on there are four lower settings. Each nonzero upper setting forces both lower bits, giving three more records with four preimages each.

| Quantity | Value | Reason |
|---|---:|---|
| States | 7 | Four with empty upper set and three with nonempty upper set |
| Nonzero differences | 15 | Any nonzero upper pattern can be crossed with an arbitrary lower setting. The lower-only differences occur as well |
| Least affine width on the four membership bits | 4 | A nontrivial kernel loses a realized gap |
| Unrestricted binary width | 3 | Count seven states. Send $L\oplus B,R\oplus C,B\lor C$ |
| State entropy | 2.5 bits | Four probabilities $1/16$ and three probabilities $1/4$ |
| Collision probability | $52/256$ | Sum the squares of the seven probabilities |
| Lower and upper mismatch rates given distinct states | $14/51,\ 32/51$ | Of 204 ordered settings pairs, 56 and 128 respectively differ at the specified coordinate |
| Equal-mass threshold for a parity to be odd | $8/15$ | Eight of fifteen nonzero words are odd at that parity |

The disjunction in the code is $B\oplus C\oplus BC$. It uses one product **after** the membership readings have been acquired. Computing the ideal itself from switches is a separate cost. The native checks establish cover, collision and force claims. Arithmetic and the all-orders corollary above are separate. [Independent enumeration](check_ideal_entropy.py) checks all 5,231 nonempty naturally labelled orders through six points, with integer counts and an exhaustive search over possible linear kernels. [Output](logs/order-enumeration.txt). Multiple labellings may represent isomorphic posets.

### How large can width be with little state entropy?

For $a$ lower and $b$ upper points completely joined, the same argument gives $2^a+2^b-1$ ideal states but $2^{a+b}-1$ nonzero gaps. The upper bits are exposed and the lower bits are free only when all upper switches are off. Thus $H(J)=b+a2^{-b}$. Taking $b=\lceil\log_2(a+b)\rceil$ gives logarithmic entropy at linear principal width.

A stronger historical example is recorded in [the recovered portfolio](../../5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip), member `sources/SRC-7083744415b69071-portfolio.md`, lines 1864–1957. Here width $d$ refers to the **best affine recoding** of the ideals, which can have far more than $d$ principal coordinates.

Take a chain of $n=2^{d-1}$ points with the same fair activation. The highest active position $K$ (or 0 for none) determines the entire ideal. There are $n+1$ states. Assign column $j$ of an affine encoder the XOR of the $d$-bit writings of $j$ and $j-1$. Summing along a prefix telescopes to the binary writing of $K$. Counting forces width $d$. More than half the cube is used, so each nonzero translate intersects the image and all nonzero differences occur. The top switch reveals the full ideal when on and leaves a shorter chain otherwise. Hence $H_0=0$ and

$$H_n=1+\tfrac12 H_{n-1}=2-2^{1-n}<2.$$

For general finite posets the fair model gives $H(J)=\sum_x 2^{-|\{y:y>x\}|}$. Conditional on the ideal, maximal members are forced on, outside points are forced off, and all remaining switches are free. The bit at $x$ is constrained exactly when no higher switch is active. In a nonchain, repeatedly strip a unique maximum while possible. At least two maximal points eventually remain, contributing at least two bits. Reinstating a unique maximum sends $H$ to $1+H/2$, preserving this lower bound. For chains, $d=\lceil\log_2(n+1)\rceil$ and $H_n$ is increasing. This proves the portfolio's sharp lower bound $2-2^{1-2^{d-1}}$ at affine width $d$. The upper bound $d$ follows by lossless encoding and is attained by the $d$-point antichain.

These last order-theoretic arguments reconstruct recorded mathematics. They are hand proofs here. No fair input, uniform law, physical energy scale or clock is derived from the register.
