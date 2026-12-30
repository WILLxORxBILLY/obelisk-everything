# 03 · How many presentations distinguish populations without an absolute frame?

[02 · Relative comparison](REPORT-02.md) · [Two exact populations at three hidden directions](evidence/k3.csv) · [Certificates](evidence/populations.txt)

**At three hidden directions, seven can be necessary.** There are two lists of 512 presentations each. They have the same possible presentations. Each nonfixed fusion has exactly the same number of occurrences at each of its eight possible values in each list. Take any six ordered entries with replacement, record all internal and cross comparisons, and count how often each table occurs. Every count agrees between the two lists. At seven, even the count for the seven presentations to coincide differs by 645,120.

This is a finite statement about two lists. F15/F16 alone never count multiplicity. We specify the Cartesian-power counting experiment to ask a precise version of the entropy question. It requires no assumption that visits of a physical system are independent. Using it as a stochastic prediction would require a sampling model.

## 1 · Sharp bound

Continue under the hypotheses of [02, section 2](REPORT-02.md). In particular $K=A^\perp\subseteq A$ has dimension $k>0$ and the internal table is full and spanning. The presentations form a set on which the additive group of symmetric binary matrices acts freely and transitively. Choose one origin for calculation. Write $H$ for this group, $m=k(k+1)/2$ for its dimension and $f(s)$ for the multiplicity at $s\in H$. Use nonempty lists throughout.

A common translation of all entries preserves every comparison and is implemented by simultaneous turns. By 02 the complete table for $r$ presentations recovers precisely their differences $t_i=s_i+s_1$ for $i=2,\ldots,r$. Accordingly the counts are exactly

$$C_r(t_2,\ldots,t_r)=\sum_{s\in H} f(s)f(s+t_2)\cdots f(s+t_r).$$

The least maximum order guaranteeing recovery of the population up to common translation, in the worst case, is

| Assumptions on population | $k=1$ | $k=2$ | $k\ge3$ |
|---|---:|---:|---:|
| Arbitrary counts | 2 | 4 | $m+1$ |
| Every nonfixed single fusion uniform | 1 | 2 | $m+1$ |

Counts through the stated order include the total size $C_1$. Counts at the largest order alone also give lower orders by summation and division by the total, recoverable from the sum of those largest counts. These bounds concern identification from a complete histogram of comparison tables. They do not give a number of random draws sufficient to estimate a histogram.

## 2 · Proof of the upper bound

Identify $H$ with $m$ bits by the upper triangle. For a mask $z$ define the signed sum

$$F(z)=\sum_s f(s)(-1)^{z\cdot s}.$$

The signs for a nonzero mask sum to zero by pairing inputs differing at any set bit of the mask. Hence the inverse is $f(s)=2^{-m}\sum_z F(z)(-1)^{z\cdot s}$. These are ordinary finite Walsh sums. No new question about a single Obelisk world has been added.

Taking the same signed sum of $C_r$ over all its difference columns gives, by substituting $s_i=s+t_i$,

$$F(z_2+\cdots+z_r)\prod_{i=2}^r F(z_i).$$

Equivalently the comparison counts give all products along zero-sum lists of masks, and these products give back the counts by inversion. Each product is itself a difference between counts of two answers to an XOR of cross-comparison bits.

At order two we know $F(z)^2$ for every $z$. Pick a basis $b_1,\ldots,b_d$ from the nonzero masks where $F$ is nonzero, spanning that support. A translation multiplies $F(z)$ by $(-1)^{z\cdot h}$. The independent basis equations admit a translation making all basis values positive simultaneously. Every other nonzero support mask $z$ is the sum of some of the basis masks. The product of their coefficients times $F(z)$ is known at order at most $d+1$. Divide by the nonzero basis values. Zero frequency is the total. This recovers a translated copy of $f$ by inversion, including when $d=0$. Thus order $m+1$ always suffices.

## 3 · Why maximum individual entropy does so little

For a column $p\ne0$, a single fused expression shifts by $S p$ in the silent coordinates. Its histogram is uniform exactly when

$$F(z(p,q))=0\quad\text{for every }q\ne0,\qquad z(p,q)\cdot S=q^T S p.$$

This follows from the same cancellation and inversion in $k$ coordinates. Every column is available by F4 because the original columns span. In the upper-triangle encoding, $z(p,q)$ contains the diagonal products $p_iq_i$ and the mixed coefficients $p_iq_j+p_jq_i$. These are the coefficients of the formal polynomial $(p\cdot X)(q\cdot X)$, keeping squares. Distinct unordered pairs of nonzero columns give distinct masks by uniqueness of factorization of polynomials over a field. The only nonzero scalar here is one. There are therefore

$$(2^k-1)2^{k-1}$$

nonzero masks tested by all single fusions together. For $k=1$ that is all. For $k=2$ just one nonzero mask survives, the parity of 02. Its sign is removable by translation and its magnitude is recoverable at order two. The lists uniform on all eight and doubled on only the four even triples have the same size and differ at order two. Hence the first two entries of the second row.

## 4 · The matching obstruction

For $m\ge2$, take any basis of masks $b_1,\ldots,b_m$ and append $b_*=\sum_i b_i$. Its only nonempty zero-sum subset is the entire set. Put

$$f_\pm(s)=m+2+\sum_{i=1}^m(-1)^{b_i\cdot s}\ \pm\ (-1)^{b_*\cdot s}.$$

All entries are positive integers. The two lists have equal size $(m+2)2^m$. Their Walsh sums differ only in the sign at $b_*$. A zero-sum list using $b_*$ oddly must use every other basis mask oddly as well, unless a zero coefficient already kills that product. Thus **all counts through order $m$ agree**. The product using the entire set once distinguishes them at order $m+1$. A translation preserving the basis signs would fix every sign, so no translation identifies the lists. For $m=1$ counts $(1,3)$ and $(2,2)$ already show the unrestricted lower bound of two.

For $k\ge3$ all $m+1$ masks can be chosen outside the single-fusion tests. For $k=3,4$ the following are certificates. Number the upper triangle in row order from the least significant bit. Add masks by XOR.

| $k$ | Ordered basis | Appended sum |
|---|---|---:|
| 3 | 58, 34, 15, 21, 44, 31 | 49 |
| 4 | 945, 929, 660, 581, 752, 188, 281, 205, 236, 1002 | 95 |

[The verifier](populations.py) enumerates all subsets for independence and all pairs $p,q$ for exclusion. It also tallies the actual individual outcomes of both lists. The coordinates are arbitrary and the witnesses are existence certificates.

For $k\ge5$ average over invertible changes of basis. Each of the $m+1$ masks separately runs equally often over the nonzero masks. The mean number of tested masks among them is

$$(m+1)(2^k-1)2^{k-1}/(2^m-1)<1.$$

At five it is $7936/32767$. On increasing $k$ by one the first factor grows by less than two, the next two together by less than six, and the denominator by more than $2^{k+1}$. Hence some basis and its sum avoid all the tests. This use of averaging proves existence by finite counting. It does not impose a law on the world.

## 5 · A smaller distinguishing question

A complete histogram at the sharp order is unnecessary for distinguishing the constructed pair. Just count how many ordered tuples consist of one repeated presentation. Equality here means that every relative matrix is zero, detectable entirely by the cross comparisons from 02. The count is $\sum_s f(s)^r$. On expanding the two powers and subtracting, sign cancellation kills every term through degree $m$. At degree $m+1$ the surviving terms use each mask once. Their difference is

$$2^{m+1}(m+1)!.$$

At $k=3$ this is $128\cdot5040=645120$. [The exact replay](evidence/populations.txt) checks the power counts directly through seven, all triple histograms directly, and the entire zero-sum sign condition by subset enumeration. It does not enumerate $512^7$ tuples.

An F16 test asking only what is possible would give identical answers **at every order**, because both lists give positive weight to every presentation. This separates the primitive conclusion from its counting extension. The proof uses standard binary linear algebra and finite Fourier inversion. The sharp bound here is for this stated comparison experiment. No claim of priority for a general reconstruction theorem is needed.
