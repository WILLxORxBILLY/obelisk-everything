# 04 · A forgotten turn becomes visible on the third preparation

[Experiment](index.html#shared) · [Derivation of the twelve preparations](REPORT-03.md) · [Exact checker](shared.py) · [All 512 probabilities as counts](evidence/shared.json)

What does it mean to **reuse** an unknown operation? One can read every sign of a prepared table, then every sign of an independently prepared second table under the same unknown turn, and still have no evidence of the family that was used. Three tables suffice. Over all adaptive passive tests, **nine individual calls are necessary and sufficient for any distinguishing advantage**.

The effect is small and exact. At nine calls the largest total variation distance is $16/375$. With equal prior probabilities the best success probability in one run is $391/750$ (about 52.13%). The memory is in the correlation induced by the shared control. Section 5 then recovers the entire mixture from finite data under a weaker assumption of conditionally independent, identically distributed passive tables.

## 1 · The two experiments that must be kept separate

Use the minimum passive preparations at $r=-1/5$ from [03](REPORT-03.md). A five-cycle $C$ on labels 0 through 4 specifies a uniform law on ten positive triples. For edge $e$ use $e∪\{5\}$ if $e∈C$, and the three original vertices outside $e$ otherwise. Label 5 is a derived sign. Only positions 0 through 4 can be read. The two hypotheses are the standard pentagon $C=(01234)$ and its complementary cycle $C^*=(02413)$. More generally these can be any representatives from the two orbits below.

1. A supplier chooses a **uniform even permutation** of the five positions, independently of the hypothesis and of the prepare draws. Some word realizes it using the paired turns of [01](REPORT-01.md). Timing, word and permutation stay hidden. An invocation supplies no observation besides the requested sign.
2. Each preparation is a fresh independent draw under the same hypothesis. The supplier applies the **same** hidden permutation once to each, before any reads. The reader may access any address of any prepared table passively and may choose later queries based on previous replies. These are classical tables. No access to the supplier's record, no control of the hidden permutation and no coherence between draws is granted.
3. Compare with **fresh** uniform even permutations, one per table. An alternative control uses one shared permutation uniform on *all* permutations, allowing single exchanges.

Uniform sampling, memory at the supplier and independent preparation are supplied resources. This is a different experiment from averaging over a finite group as a proof technique. Nothing in F18 prescribes this random operation. Also, the four questions in Report 03 are queries for **exact moments** of a fixed law. Here a call returns a **single sign**.

## 2 · Two orbits, one law on pairs of entire tables

The stabilizer of a pentagon in the symmetric group consists of five rotations and five reflections, all even. Its even orbit has size $60/10=6$. There are twelve cycles and multiplying the labels modulo five by two exchanges the pentagon with its complement by an odd permutation. Thus complementation swaps the two orbits. The partition concerns **labeled designs under the supplied turns**, not an orientation of the nonorientable surface.

After the shared hidden word, the design is uniform on its orbit. Given it, each draw chooses a uniform edge $e$ independently and reports a table revealing the edge and whether it belongs to that design. Write $X_e$ for that membership bit. For either orbit,

$$
 E X_e=1/2,\qquad E X_e X_f =
 \begin{cases}1/2 & e=f,\\ 1/6 & e,f\text{ adjacent},\\1/3 & e,f\text{ disjoint}.\end{cases}
$$

Indeed there are 30 unordered adjacent edge pairs and 15 disjoint pairs in the complete graph. A cycle contains five of each kind. Even permutations act transitively in each class. An odd map on adjacent pairs can be corrected by interchanging the two unused points, and one on disjoint pairs by exchanging two ends of a single edge. These moments determine the whole joint distribution of two bits for any two named edges.

It follows that one table is uniform on the twenty signed faces and **the full joint law of two tables agrees across hypotheses**, even when their hidden permutation is shared. Independent forgotten permutations therefore erase the distinction at every sample count. A shared uniform permutation of unrestricted parity also erases it, since both hypotheses then give the same random design among twelve.

## 3 · A nine-call detector

Take the edges $01,12,23$ of one length-three path. In a pentagon containing them the fifth vertex has to join the two free ends. Exactly one cycle contains the path, the standard pentagon. Thus $E X_{01} X_{12} X_{23}$ is $1/6$ in the first orbit and zero in the second. Complementation reverses each centered bit $2X_e-1$. The lower moments coincide, so the mean product of these three centered bits is $+2/3$ versus $-2/3$.

For a fixed design the mean sign product on the three positions **outside** edge $e$ is $-(2/5)(2X_e-1)$ by [03 §4](REPORT-03.md#4--the-smallest-change-of-experiment-that-reveals-it). Use these three preparations and multiply all nine answers.

| Preparation | Read in that table | Omitted edge |
|---|---|---|
| A | 2, 3, 4 | 01 |
| B | 0, 3, 4 | 12 |
| C | 0, 1, 4 | 23 |

Conditional independence multiplies the three means. Averaging over the shared turn gives **$-16/375$ versus $+16/375$**. Predict the pentagon on negative product and its complement on positive product. If each table has its own forgotten turn the expectation is zero under both hypotheses. If a single forgotten turn can have either parity with equal probability and is uniform within parity, it is also zero. Those controls isolate reuse and the permitted motion separately.

## 4 · No earlier or better adaptive test at this budget

Fix any deterministic adaptive decision tree. Along a particular leaf, all query choices and results are fixed. Conditional on the hidden design the probability of that leaf factors over the tables. A table queried at most twice contributes a factor independent of the design, by the original fair pair laws, even with repeated addresses. If at most two tables have three or more calls, the rest of the probability therefore follows from their shared two-table law, which agrees by §2. Every leaf of depth at most eight has this property.

At depth nine, only three groups of three distinct reads can contribute, with distinctness required within each group. A specified pattern $s=(s_1,s_2,s_3)$ on one such group has conditional probability

$$
 \frac18\left(1-\frac15\sum_{i<j}s_i s_j + s_1s_2s_3\,m_e\right),\qquad m_e=-\tfrac25(2X_e-1).
$$

This follows by expanding the product of the three sign indicators. Multiply three such expressions and subtract their averages between hypotheses. All terms except the product of the three $m_e$ cancel. For any ordered selection of three edges the difference of that last expectation has magnitude at most $2(16/375)$. To check the bound, repeated edges reduce to first moments. A triangle, a three-edge star and a two-edge path plus a disjoint edge each have an odd automorphism, so averaging over the two orbits gives identical values. The sole other shape is the length-three path of §3. Relabeling it preserves or exchanges the two orbits.

Consequently each depth-nine leaf has absolute probability difference at most $2(16/375)/512$. There are at most 512 leaves and total variation divides the sum by two. The displayed schedule attains the bound on every leaf with sign determined by the product. Randomized policies are mixtures of deterministic ones, so convexity gives the same upper bound. The equal-prior decision formula follows by choosing the larger probability on each leaf.

## 5 · A converse without assuming a pentagon or a group

Suppose the supplier keeps **some** latent record $L$ fixed. Given $L$, tables are independent draws from the same distribution of five passive signs. Allow an arbitrary distribution of $L$, even a continuum. Assume access to the exact probabilities of the indicated scripts, with a common law of $L$ across runs. No hidden permutation, minimum preparation, geometry or number of latent values is assumed.

**Theorem.** If all scripts through eight calls agree with §1 for the shared even turn, the possible laws of the conditional table distribution form exactly one line segment. Its endpoints are the two uniform six-design families. One more script, the nine-call product in §3, fixes the point on that segment and therefore all finite passive predictions. At either endpoint the least number of latent values is six. Interior points need twelve.

**Four calls fix conditional pairs.** For any one sign or pair product $Y$ repeat $Y$ on a separate preparation. Conditional independence gives $E[Y^{(1)}Y^{(2)}]=E[(E[Y\mid L])^2]$. The target makes this the square of the marginal mean. Zero variance forces $E[Y\mid L]$ to equal that mean almost surely. There are finitely many such constraints. Hence the full argument of [03 §§1–2](REPORT-03.md) applies inside almost every condition. In particular each edge bias $2x_e(L)-1$ lies in $[-1,1]$.

**Six calls force extremality.** Repeat the same complementary triple on two preparations. The observed product mean is $4/25$. The conditional triple mean has magnitude at most $2/5$, so its square saturates the bound almost surely. Thus every $x_e(L)$ is zero or one. This forces precisely the twelve projective-plane designs of Report 03 as the list of possibilities. The equality argument removes the minimum-size promise completely.

**Six calls leave only one parameter.** Take the six vectors $u_i=(2X_e-1)_e$ of the first orbit. The other six are their negatives. Each has squared norm ten. Distinct vectors from the first orbit have inner product $-2$. To see this, each edge is in three cycles of that orbit. For one fixed cycle let $k$ count the common edges with one of the other five. Summing $k$ gives ten. Each adjacent pair occurs once in the orbit, and each disjoint pair twice by §2. Therefore summing $\binom k2$ over the five others gives five. It follows that $\sum(k-2)^2=0$. Exactly two edges are common, giving the asserted inner product. Thus their Gram matrix is $12I-2J$. Their sole linear relation up to scale is $\sum_i u_i=0$.

Let $p_i,q_i$ be the probabilities of $u_i,-u_i$. The observed zero first moment of the bias vector gives $\sum_i(p_i-q_i)u_i=0$, so the differences are constant. Every entry of its second moment is observed with two complementary triples on separate preparations. Project it onto $u_j$ on both sides. The result is $4+96(p_j+q_j)$ by the squared inner products. The target has $p_j+q_j=1/6$ for all $j$. Consequently for some $0≤\alpha≤1$,

$$ p_j=\alpha/6,\qquad q_j=(1-\alpha)/6. $$

Conversely every such mixture agrees through eight calls by §4. The nine-call mean is $(1-2\alpha)16/375$. After this measurement the entire mixture is fixed. Each distinct conditional law needs at least one latent value and choosing the design itself attains the count. This prices the record shared between preparations. It excludes the fresh draw inside each conditional preparation, the address controller and the temporary storage of a sign table.

The proof needs the unconditional and repeated first and second products, the single and paired complementary triples and one path statistic. It does not require all possible eight-call experiments as input. The conclusions identify the distribution of the response law. They cannot identify redundant parts of the source's physical memory.

## 6 · What this changes

Averaging over hidden turns is legitimate for single-copy forecasts. Replacing the resulting state by its marginal and drawing from that marginal again silently changes the reuse rule. With $P_g$ the law after a particular turn, the two-table mixtures $E_g P_g^{⊗2}$ need not factor even though they agree between the two hypotheses. At three copies $E_g P_g^{⊗3}$ distinguishes what the first two levels miss. This supplies a small test for any proposed criterion of operational identity that is meant to survive parallel use.

In [Integration 03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f412952/new/integration/report-03/02-conditioned.md) the experimenter conditions on a retained result. Here the shared record is never disclosed. In [Witness 02](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aca20c47/new/fork-beal/after/witness/REPORT.md) shared names already warn against replacing a common assignment by independent ones. Here the precise cost of that replacement is measurable.

**Evidence and next test.** Written proofs plus finite verification, with no formalization or priority claim. The [enumeration](shared.py) directly counts one- and two-table laws, all 1,000 ordered choices of triple probes and every sign transcript of the displayed schedule. It checks the simplex Gram matrix and feature ranks 1, 6, 11, 12. The next test is stability of §5 with finite sampling errors. Even a perfect passive table model with correlated draws given the supposed record need not satisfy the square identities. Conditional independence is the crucial remaining premise.

### An operational comparison with the reversal condition

[Finster 21](https://github.com/WILLxORxBILLY/obelisk-everything/blob/379663d9/new/open-exploration-20261228/finster/joint/even/README.md) imposes a measure inequality $\mu≤19R\mu$ for reversal of an oriented plane at fixed radius. In this finite experiment define $R$ instead by complementing a design. Within §5 the same inequality on the latent design law is equivalent to $1/20≤\alpha≤19/20$. It is therefore equivalent to the single operational bound $|E[\text{nine-sign product}]|≤24/625$. The algebra is $0.9·16/375=24/625$. This shows how a two-sided mass hypothesis can be tested in a finite model. There is no identification of these designs with oriented variational planes or transfer of the variational bound.

[Report 05](REPORT-05.md) shows how to obtain the conditional representation from a consistent exchangeable source and what breaks for a single finite batch.
