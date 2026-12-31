# What the anonymous ingress alone forces

[Fixed schedule](../schedule.py) · [Results](counts.json) · [Full enumeration](gram.cpp) · [Independent audit](audit.py) · [Lean](Boundary.lean)

The source experiments are [Origin 56](../peer/OREPORT-56.md), [Origin 57](../peer/OREPORT-57.md), [Blueprint 19](../peer/BREPORT-19.md) and Papers 07 on [invisible contributors](../peer/PMoments.md) and [monitor memory](../peer/PMonitor.md).

## The exact finite service

Count committed whole arrivals at an unavoidable, exclusively fed input boundary. A contribution counts even if its payload is zero. A fixed actual root bank receives at most one deposit per arrival, possibly no deposit, possibly to the wrong root. During loading a destination adds its actual input by disagreement. END is authoritative. A seventh arrival has an unavoidable separate overflow passage visible before release. Later traffic cannot erase this evidence. A persistent rejection or physical exclusion after the seventh is necessary for this particular construction. A missed count, fake success or a reader that can follow a clone violates a premise. Arrivals need not be bounded in advance.

Treat the six loaded roots as the **actual operands** in every measured application, with no separate return selection, omission, injection or port read by the observer. Zeros, equal values and cancellations are permitted. The rank-six ambient alternating pairing $B$ has columns $(36,20,11,4,2,1)$. All profiles are six-bit words until transport. In particular no invisible additional coordinate participates in these probes. The held pair is an effective anchored $x=7\to y=39$ with $B(x,y)=1$. These coordinates describe the bench. The internal observer sees only comparisons of live versions. There is no assumption that the marking actuator, whose difference is 32, already belongs to the list being inspected.

For loaded list $F$, write $\delta_v p=T_v p+p$. The very first displacement on a lane acts on the second input. Thus

$$
 A(p)=\sum_{v\in F}\delta_v p,\qquad
 Y(p,q)=\sum_{v\in F}\delta_{\delta_v p}q
       =\sum_{v\in F} B(v,p) B(v,q)v .
$$

Use $S=A(x)$ and $C=Y(x,y)$ together, then $L=A(y)$, $H=A(S)$, $T=A(L)$, $Y=Y(H,T)$. The last use is symmetric in $H,T$. Direct comparison of $S,C$ is the Origin discriminator. With no prior that the installation is a twin, measure the following **thirteen direct comparisons**, in this order.

~~~text
TY HT LY LT LH CY CH CL SY SH SC yY yC
~~~

| Frame | x | y | S | C | L | H | T | Y | Response |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| E | 7 | 39 | 59 | 58 | 58 | 55 | 19 | 48 | 0111111001100 |
| U | 7 | 39 | 59 | 48 | 58 | 55 | 19 | 53 | 0101110101000 |

**Finite theorem.** Suppose END has arrived with no overflow. A response in this table is equivalent to the loaded list being the indicated frame, up to order and a $B$-isometry fixing both held versions. Consequently the measurement forces six distinct nonzero loaded values and, under the deposit law, exactly six arrivals, one effective deposit at each root. Indeed six nonempty roots require at least six arrivals. This also rules out an aliased input load, a missing contributor, zero deposits and repeated arrivals at one root. There is no prior width bound on arrivals. The conclusion concerns which original roots were filled and the unordered geometry. A required association to specific remote issuers, a prohibition on equal substitute actuators, a physical history after this loading cut, and the absolute external chart are separate demands.

### Proof by finite exhaustion and an orbit count

Reduce the list to distinct nonzero profiles of odd multiplicity. Every displayed aggregate is unchanged by this reduction, by induction even across feedback. The resulting set has size at most six. Enumerate all $\sum_{s=0}^6\binom{63}s=75,611,761$ possibilities. [gram.cpp](gram.cpp) computes the 27 pairings other than $B(x,y)$ for each set. Across the queried subsets it obtains 22,437 distinct records across all set sizes. Exactly 720 **sets** match each complete target record. They all have size six. [audit.py](audit.py) independently reconstructs each distinct record from a representative. Within the census, the stated thirteen coordinates isolate precisely the two full target records, distinguishing them from one another too.

Every isometry fixing $x,y$ preserves the observation record of its transformed list. The pair spans a nondegenerate plane. On its orthogonal complement the isometry is an arbitrary four-dimensional symplectic transformation. Choosing a first nonzero vector, a vector pairing to one and then another symplectic pair in the complement gives $15\cdot8\cdot3\cdot2=720$ transformations. The target list has trivial stabilizer in this group. Any stabilizer fixes each generated word, and $x,y,S,L,H,T$ form a basis, as witnessed by the six recovery masks $(12,62,51,39,18,3)$ in that order. Therefore each orbit already supplies all 720 matching sets. A reduced set of size six under the cutoff leaves no room for deleted entries. This proves the equivalence. A transported chart obtained from those masks is calibrated relative to this generated basis. A fixed external orientation needs its own measurements.

### Sharpness of the comparisons

Fix this generation and restrict questions to the 27 direct pairings of the eight generated vectors. Include $SC$ as the required mark read. For each target word $t$ and each different record $w$, take the nonempty set of indices on which they disagree. A panel works exactly when it meets all these sets. Include compulsory coordinates, discard constraints already met and remove supersets. For a remaining family $\mathcal F$ and any member $D$ the exact minimum satisfies

$$
 h(\varnothing)=0,\qquad h(\mathcal F)=1+\min_{i\in D} h(\{A\in\mathcal F:i\notin A\}).
$$

Each solution uses some $i$ from $D$ and every such choice with a residual cover works. For adaptive verification the questions on an accepting path must cover every rival of that target. Observing $SC$ first identifies the only possible target, after which its own minimum works. Costs below include that first bit. No adaptation reduces them further. Without compulsory $SC$ a fixed panel of twelve suffices and is sharp for the first row.

| Additional input restrictions | Fixed | E path with SC | U path with SC |
|---|---:|---:|---:|
| None | **13** | **11** | **10** |
| Queried list includes 32 | 9 | 8 | 8 |
| All profiles positive | 11 | 10 | 9 |
| Both | 9 | 8 | 8 |

The additional restrictions refer to the list queried by the products. They cannot be inferred for a list of XOR-pooled deposits merely from restrictions on the individual deposits. The numbers hold also when precisely six nonzero input terms are stipulated, allowing repetitions. For that variant reduce to even supports of size at most six. A 32 absent from such a support can be inserted twice exactly when there is room. The positivity filter uses $q(v)$ equal to the parity of the selected axes plus the parity of the edges they induce. The strong thirteen-bit result charges no pretest for any of these restricted subclasses.

[The result file](counts.json) gives the panels, support counts and small obstruction families. Each entry of `lower` is a target index and an explicit rival subset. Solving the same recurrence just on those rivals re-establishes the unrestricted lower bounds. The proof does not assume independent comparison outcomes. The price excludes physical acquisition of the words, load aperture, continuation, and undo. Allowing arbitrary XOR combinations as new comparison operands or a different generation changes this minimization problem.

### Why the last mixed return matters

In a chart normalized by the generated basis, compare the first seven vectors with the table. An independent meet-in-the-middle enumeration splits each sorted subset into its short prefix and suffix. For each target, 52,480 subsets match $S,C$. Adding $L,H,T$ leaves 79 false E candidates and seven false U candidates. Nine and one respectively are already orthonormal bases, so no number of additional ordinary sums can eliminate all the rivals. For example $(1,2,28,44,52,56)$ matches E at these stages and $(11,14,26,42,55,61)$ matches U.

One additional mixed return suffices. Among all unordered distinct nonzero input pairs exactly 36 work simultaneously, including the already present $19,55$. In the normalized chart measuring its output against $1,2,16$ gives respectively 110 and 000. No two linear readings can suffice even on the E path with six distinct terms, for any one further mixed return. The checker scans every input pair and every independent pair of functionals whenever the whole return separates. A smaller or dependent set can only lose information. On an adaptive approving branch the answers against the true target are determined in advance. This is a separate tariff from the full direct panel, since the prior normalization consumes observations.

## The price of a real cutoff

At seven, distinct positive profiles already counterfeit the **thirteen-bit record**.

* $(5,12,16,32,52,56,58)$ produces the E code.
* $(11,15,16,18,27,32,33)$ produces the U code.

Both contain the actual marking profile. These examples admit seven contributions to the unmonitored pool. They concern the numerical interface without a complete input boundary. Adding two identical profiles leaves every moment, and hence every generated word, exactly unchanged. Thus each nominal code is attainable at every length above six if repetitions are allowed. No fixed amount of extra numerical memory can recover the count. Even with only positive *distinct* profiles the entire degree-three moment table may fail. On this precise positive six-dimensional bank, evaluation of the 41 nonconstant square-free monomials of degrees at most three on the 36 positive profiles has rank 35, with all 36 columns summing to zero. Thus the only different positive simple realization of either frame's full cubic is its 30-member complement. The cubic contains the lower moments via repetitions. This reconciles [Papers 07's unrestricted thresholds](../peer/PMoments.md) with the tighter installed filter. The seven-term examples forge a compressed observation, without claiming cubic equality.

**Count-only price.** Give a separate deterministic terminal counter one unary tick per committed contribution. It can consult the thirteen-bit record only at END and keeps no external index. The minimum is eight states. If two prefixes $i<j\le7$ reached the same counter state, advancing both by $6-i$ would collide at six and a longer length. The identical code is available at both. Saturating at seven attains the price, with the absorbing state charged as a refusal. Requiring the unary update reversible makes **every** prefix pair distinguishable, since an equality of states cancels down to a collision of zero and a positive length. No bounded exact reversible terminal counter works for the unbounded service. This result concerns a unary side monitor with these observations. It neither assumes the delivered length nor lower-bounds arbitrary joint monitors with preserved tapes. A commissioned sequence of six aperture positions plus a seventh passage embodies that sequencing resource in hardware. A forced early stop or a protected irreversible overflow latch is an extra operational commitment. Restoring a valid six-arrival computation need not erase a real excess history.

This differs from [Papers 07's online exact roster monitor](../peer/PMonitor.md), where every tick reports its own role or a failure and every valid ordering is accepted. Here the measured products themselves force full support on acceptance. A trusted sensor reporting each individual role is unnecessary in this contract. Conversely even a perfect aperture proves nothing about the source if all actuators, readings and references can be moved together. Likewise the receipt cannot oblige future clean service. The acceptance proof relies on repeated use of the very loaded operands and actual delivery of the defined measurements.

## Reproduce

Run `bash verify.sh` here with Python 3.11 or later, g++ supporting C++20 and Lean 4.36. The exhaustive search uses a 128 MiB direct signature table. [Boundary.lean](Boundary.lean) checks the eight-state separation, reversible obstruction, saturation identities, the actual mark, code distinction, the two seven-term forgeries and arbitrary duplicate cancellation. The census and cover recurrence are independent executable proofs outside Lean. The core uses nine dependency checks without any native evaluator axiom.
