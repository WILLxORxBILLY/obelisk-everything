# Full records at the last possible width

[Original question and hypotheses](../PROVENANCE.md#what-the-transfer-actually-says) · [Shared cost](../ALGORITHM.md) · [Uniform gap](../GAP.md) · [Native checks](native/width/README.md)

**New finite theorem.** Fix a positive prefix length $k$. For all sufficiently large $n$, there is a single family of $2^n$ promised CNFs, differing only in $n$ signs, for which **every** panel of width $n-k$ and up to $C_k 2^{n/2}$ shared products leaves a full prefix cube behind some attained record. Here $C_k>0$ is independent of $n$. The family is fixed before the panel. The panel can depend on the entire family. It chooses its own outputs, with unlimited sharing and arbitrary free decoding. The record can depend on the panel.

One more bit lets a panel avoid the full cube with zero changes for *every* possible labelling of the sign cube. And for positive widths the order $2^{n/2}$ in paid changes cannot be increased beyond a constant factor. The parameter $n$ is **the dimension of the varying signs**. The formulas themselves have exponentially many clauses in this construction.

| Varying signs $n$ | Prefix bits $k$ | Width $w$ | Products allowed $s$ | $s+w$ | Verification of existence |
|---:|---:|---:|---:|---:|---|
| 12 | 2 | 4 | 28 | 32 | Lean `twelve` |
| 18 | 2 | 16 | 25 | 41 | Lean `eighteen` |
| 20 | 2 | 18 | 69 | 87 | Exact integer check in [width.py](native/width/width.py) |

These are sufficient budgets, with no claim that the next product suffices to avoid a full cube. They are beyond the range of both the raw degree test and the earlier [translation-rank ceiling](../RANK.md). The conclusion concerns the record support itself. By [the finite selector theorem](../PARITY.md), this also gives the corresponding simultaneous parity certificate with the full allowed degree cutoff. No particular unweighted parity on the record is required.

## The formula family

Use $N=2^n$ addresses and $q=2^k$ possible prefix words. For any table $f$ from addresses to words, start with $n$ unit clauses fixing an old prefix to $x$. Move these variables behind a new prefix of length $k$. Include the fixed [codebook](Wrap.lean) forcing that new prefix to equal $f(x)$. There are exactly $n+k2^n$ clauses. The $n$ unit signs vary and everything else stays fixed. Each formula extends only $f(x)$ and admits every assignment of any extra free suffix variables. The formulas are pairwise distinct.

[Signs.lean](Signs.lean) checks satisfaction, label, injectivity and the first existence test. Extra free variables are declared as part of the variable set. A convention requiring every variable to occur can append the same tautologies in every row. All literal positions and indices are fixed. On this ordered sign representation, the whole raw input bank restricts to constants and the address signs, already available to the program. The same holds for any encoding with affine pulls, by `Can.sub` in [Protected.lean](../Protected.lean). An extra nonlinear preprocessing step would have to be accounted for.

## Counting unrestricted shared panels

Just before product $i+1$, the bank has at most $n+i+1$ generators including the constant. Each of the two factors is free to take any XOR of those generators. Output wires are arbitrary affine forms of the final bank. Thus the number of ordered width-$w$ panels of cost at most $s$ is bounded by $2^B$ with

$$
B=2\sum_{i=0}^{s-1}(n+i+1)+w(n+s+1)
  =s(2n+s+1)+w(n+s+1).
$$

[Count.lean](Count.lean) proves the recursive bound directly from `Can`. An added product at most doubles the number of available affine forms. Conditioning on both first factors leaves the same problem with one more generator. [Avoid.lean](Avoid.lean) checks cost padding. Narrower panels may be padded by zero outputs. This count allows cancellations, arbitrary reuse and dependence of every choice on the whole table.

### First test, useful at small width

A panel without a full record admits a table choosing one missing word for each of $2^w$ labels. There are at most $q^{2^w}$ choices, and then at most $(q-1)^N$ answer tables respecting the omissions. So a family defeating *all* these panels exists whenever

$$
2^B q^{2^w}(q-1)^N < q^N.
$$

This is `cover` and `hard` in [Avoid.lean](Avoid.lean). The factor for the decoder becomes costly as width increases.

### Second test, including the last width

Fix any panel and split each of its records into disjoint groups of $q$ rows, leaving fewer than $q$ unused rows per record. Any nonnegative $L$ with

$$
2^w(q-1)+Lq\le N
$$

guarantees at least $L$ groups. If the panel has no full record, **none** of those groups can receive a permutation of the $q$ words. On each group at most $q^q-q!$ of the $q^q$ colorings are available. Different groups are disjoint even if they lie in the same record. Counting all possible failures over all panels now gives the sufficient test

$$
2^B(q^q-q!)^L < (q^q)^L.
$$

[Occupancy.lean](Occupancy.lean) proves the group argument by induction, removing one group and restricting the table to the complement. [Wide.lean](Wide.lean) proves the union bound, the transfer to the actual formulas and the 18-sign instance. For that instance $q=4$, $B=2254$ and $L=16384$. Lean checks the integer comparison with `decide +kernel`.

At $w=n-k$ and $n\ge2k$ take $L=N/q^2$. Put $\lambda_q=\log_2(q^q/(q^q-q!))>0$. For any fixed $C_k<\sqrt{\lambda_q}/q$ with $C_k>0$, the choice $s=\lfloor C_k\sqrt N\rfloor$ works for all sufficiently large $n$. Indeed $B/N$ tends to $C_k^2$ and $L\lambda_q/N=\lambda_q/q^2$. The fraction of failing tables is at most $2^{B-L\lambda_q}$. This asymptotic deduction is by hand. The estimate concerns uniformly counted tables, with no distribution on promised formulas assumed.

## Sharpness

* **Width.** Expose $n-k+1$ signs for free. Each record has only $2^{k-1}$ rows, too few for $2^k$ words. [Edge.lean](Edge.lean) checks `projection_free` and `impossible` by injecting any purported answer cube into the remaining positions.
* **Cost order.** For any fixed table one can compute its first answer bit with $O(2^{n/2})$ shared products. Split the address into halves of sizes $a,b$ differing by at most one. Form all point indicators in each half. Extending a prefix indicator $p$ by a bit $x$ costs one product for $px$, since the other child is $p+px$. Each half costs at most $2^a-1$ or $2^b-1$. For each left address use the free XOR of right indicators prescribed by the first bit of that row. Multiply it by the left indicator and XOR all such products. This adds at most $2^a$ products. Exposing that one bit prevents a full cube. This matching order argument is by hand.

## The remaining uniform gap

The hard table is selected by counting. Its $k2^n$ guard clauses are part of each formula. A fixed question can read the unit signs and scan the chart for the matching entry in polynomial time in the **actual input length**. On this syntactic family it can therefore recover even the entire prefix. The circuit lower bound is exponential in the number of independent signs and only of square-root order in the number of clauses for fixed $k$. It does not defeat arbitrary polynomial-time questions on the complete encoding.

The [one-bit list criterion](LISTS.md) still quantifies over all those questions. To use a family argument there, the number of choices used to encode the labels and the cost of exposing them on the full input have to be controlled together. No complexity separation follows from the existence of the finite families.
