# Orthogonality, entropy and SAT

The original [sign identity](../../../minimum-recovery/entropy/Entropy.lean#L16) gives the entropy of a binary disagreement from a weighted sign inner product. The original [asymptotic escape theorem](../../../minimum-recovery/asymptotic/Asymptotic.lean#L55) gives a sequence of opposite-answer pairs whenever no finite panel of questions determines the answer. Their composition on an equal-weight pair is as follows.

Let $X$ be uniformly distributed on a valid SAT/UNSAT pair. Write $A=\mathrm{SAT}(X)$ and $R=(q_1(X),\ldots,q_n(X))$ for the target and the recorded test answers. A single test $q$ separates the pair exactly when its sign vector has zero inner product with the constant sign vector, using weights $1/2,1/2$. This is equivalent to $H(q(X))=1$ bit. The target has conditional entropy

$$
H(A\mid R)=
egin{cases}
1 & 	ext{if the two records agree},\
0 & 	ext{if the two records differ}.
end{cases}
$$

When the records agree, observing the record leaves the targets equally probable. When the records differ, the record identifies the target. This is a worst-case pair test. No distribution over input sizes is needed.

Let $E_n$ be the maximum of this conditional entropy over valid SAT/UNSAT pairs, using the first $n$ tests in an exhaustive enumeration of deterministic polynomially clocked Boolean programs. If $E_n=0$, SAT factors through the $n$ bits. A fixed truth table on those $n$ bits together with their polynomial clocks gives one uniform polynomial-time decider. Conversely, if SAT has a polynomial-time decider, some prefix contains it and has $E_n=0$. If every prefix has $E_n=1$, choosing one collision per prefix gives the [archived asymptotically orthogonal sequence](../../../minimum-recovery/asymptotic/README.md#L23), since each fixed test eventually belongs to every subsequent prefix. Thus $P=NP$ iff some $E_n=0$, and $P\ne NP$ iff every $E_n=1$.

The [critical exponent](../critical-binomial/README.md) counts the least width that separates the required distinctions in the specified linear record. When the target is a continuation profile, any collision between two different profiles leaves one bit of profile entropy on the equal-weight pair. The corresponding [exchange-cost theorem](../../../Otherness-Propagation/README.md#L62) turns record growth into a worst-case move count for the specified linear controls. Applying that cost to general SAT decision would require a cost-preserving simulation or a separate lower bound for arbitrary polynomially clocked tests.

## Native deterministic replay

From the workspace root:

```sh
./obelisk-core/obelisk run < obelisk-core/replay/entropy-chain/request.json
```

The [inputs](request.json) come from the [archived panel](../self-v1/requests/08-archived-panel.json). The native core recomputes the two satisfying-assignment counts, 64 and 0. The first eleven probe columns are the supplied historical outputs on those two examples. The core computes the twelfth column with the archived parity circuit and returns `[false,true]`. For each prefix the core determines whether the records collide and produces a decoder when they separate.

In the [saved result](result.json), the empty prefix and prefixes 1–11 leave one bit of target entropy on this pair. Prefix 12 leaves zero bits on this pair. The expected receipt is pinned in the request. Two invocations produced byte-identical output.

This example measures the conditional entropy on one pair. To establish zero worst-case entropy for its panel would require proving that every opposite-answer pair is separated. The general theorem leaves the universal claim $E_n=1$ for every polynomially clocked prefix, or the construction of a prefix with $E_n=0$, open in these sources.
