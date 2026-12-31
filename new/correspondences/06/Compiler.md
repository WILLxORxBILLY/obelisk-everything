# An exact compiler with a bounded number of extra contributions

## Theorem B

Work in a public binary orthonormal chart of dimension r. The service is fixed during acquisition, test and reuse. Its only mathematical answers are **scalar bits**
$$C(x,y,z)=\sum_{j=1}^m(w_j^tx)(w_j^ty)(w_j^tz),\qquad m\le r+t.$$
The hidden columns may repeat, have any weight, be zero, or be linearly dependent. Each station contributes its own whole term with coefficient one over the binary field. No identity of any station is a query. Count actual contributions with multiplicity. A circuit that can silently insert extra products is outside the hypothesis. [Receipt](Receipt.md) gives a separate check and a concrete service model.

For every **fixed** t:

* Given any proposed unordered frame, one can deterministically certify or refute equality to its entire cubic with $O_t(r^2)$ scalar queries in polynomial time. The panel can be fixed from the proposal before any answer. A bad proposal does not imply no other frame works.
* With no proposal, an adaptive zero-error algorithm **discovers the frame or proves nonexistence**, in expected $O_t(r^2)$ scalar calls and polynomial time even on invalid installations. Each run has finite $O_t(r^3)$ worst-case query count. Randomness affects cost alone. Successful transcripts can be checked by rerunning the recorded tests.
* The expected order for discovery is optimal in this scalar model, since this class includes all true r-column frames. For the uniform distribution on those frames every exact decision tree must distinguish $M_r$ leaves, and the prefix bound gives $\log_2 M_r=\tfrac12r^2-O(r\log r)$ as in [Quadratic acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6908bc54a24dec79622bbb145a50c59b1550a039/new/joint-acquisition-frontier/Quadratic-acquisition.md). The conditional theorem does not price contacts, tags or alias evidence as free scalar answers.

The weaker promise is meaningful already at t=2. [Origin 47](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aa555f63/new/relational-origin/REPORT-47.md) constructs nonassociative installations with two spare contributions despite full calibration and all basis tests. The previous r-column acquisition theorem could not be applied to this population.

## 1. Check the laws that can fail

Symmetry and trilinearity follow from the specified source. Query $C(e_i,e_i,e_j)$ and require $[i=j]$. This is exactly $WW^t=I$, where W lists the hidden columns. Repeating a binary input produces a linear functional of that input. Thus this check establishes the full diagonal, including idempotence of elements. Test the off-diagonal entries of $C(c,-,-)$ against zero, with c all ones. Its diagonal entries are already known. Reject failure. Both are necessary for any frame. This costs $r^2+\binom r2$ in the implementation. Some supplied circuits may also establish the first part by commissioning.

## 2. What a single successful projection buys

A current cell U is a nondegenerate orthogonal direct factor for the multiplication. This means the cubic vanishes whenever one input is in U and another in its orthogonal complement. Initially $U=V$. Its characteristic vector is its unit, by projecting c. Choose $x\in U$ distinct from zero and the cell unit. Read the symmetric map $M_x$ on U in a public orthonormal basis with $\binom s2$ scalar calls at size s. The diagonal is known. It is zero outside U by the induction hypothesis. Reject unless this map is a projection. If checking a proposal instead, use x equal to the sum of the first half of its columns in U and require the specific projection onto that half.

Put $A=\operatorname{im}M_x$ and $B=U\cap\ker M_x$. These are nonzero orthogonal nondegenerate children by self-adjointness, $M_xc=x$ and the selector choice. Their characteristic vectors are x and the cell unit plus x, both nonzero. They admit orthonormal charts by the elimination of checkpoint 05. A successful projection alone need not give multiplication factors.

**Mixed rank bound.** For every z the matrix $C(A,B,z)$ in bases of the two children has rank at most $h=\lfloor t/2\rfloor$. To prove this, partition the **whole original** W according to $w_j^tx=1$ or 0 as $W_1,W_0$. Then
$$W_1W_1^t=M_x=P_A,\qquad W_0W_0^t=I+P_A.$$
The second projector includes the entire outside of U. Write $m_i$ for the two column counts, $d_i$ for the two projector ranks and $k_i=\operatorname{rank}W_i$. The range of each projector lies in the corresponding column span. The dimension lost under the corresponding complementary projection is therefore $d_i$. Hence $P_B W_1$ has rank at most $k_1-d_1$ and $P_AW_0$ at most $k_0-d_0$. Since the image of $W_i^t$ meets a kernel of dimension at most $m_i-k_i$, we have $d_i\ge2k_i-m_i$. Thus
$$\operatorname{rank}(P_A M_zP_B)\le (k_1-d_1)+(k_0-d_0)\le (m-r)/2.$$
The first inequality follows by splitting the sum defining $M_z$ into the two column sets. This bound uses neither orthonormality of W nor a stationary choice of independent columns within each child. In particular the excess budget never grows with depth. For $t=0,1$ no mixed checks are needed.

## 3. Explicit linear-size tests for fixed matrix rank

Here is a self-contained rank test for an $a\times b$ matrix N of rank at most h. A query must be one scalar $u^tNv$ with binary u,v. We need a deterministic list of $O_h(a+b)$ pairs detecting every nonzero such N. This is a low-rank identity test, related to the small-field hitting-set literature. [Implementation](certify.py) uses the following elementary construction.

For h=0 take the empty list. Otherwise set $n=\max(a,b)$. Take a field K of size $2^d$, choosing d minimal with $2^d>(\ell-1)(1+2^{h-1})$, $\ell=\lceil n/d\rceil$. For fixed h this has $d=O_h(\log(n+1))$. Pad a binary vector by zeros and pack d-bit chunks into coefficients of a polynomial of degree below $\ell$. This is an injective binary linear map on either space. Write $E_u$ for the polynomial of u.

Factor a nonzero N as $\sum_{i=1}^k u_i v_i^t$ with the two lists each independent and $1\le k\le h$. The factorization is for proof only. At least one of
$$P_j(X)=\sum_i E_{u_i}(X) E_{v_i}(X)^{2^j},\qquad 0\le j< k,$$
is nonzero. Otherwise the square matrix of successive Frobenius powers on the independent $E_{v_i}$ has a nonzero kernel over the rational-function field. A left dependence would give a nonzero linearized polynomial of degree at most $2^{k-1}$ vanishing on all $2^k$ binary combinations, impossible by the root bound. This proves the assertion without computing factors.

Test j from 0 through h−1 on $1+(\ell-1)(1+2^j)$ distinct field points each. At some point a nonzero polynomial survives. Evaluate both vector maps linearly, **including Frobenius on the second evaluation**. The resulting d by d binary matrix has rank ≤h and is nonzero because multiplying and summing its field tensor entries gives the nonzero evaluation. To inspect this small matrix choose a greedy set of binary pairs hitting every nonzero rank ≤h matrix. A random independent pair hits any such matrix with probability at least 1/4 by rank-nullity. There are at most $2^{2dh}$ candidates by padded factorization. Each greedy step removes at least one quarter of those left. Thus $O(hd)$ tests suffice, found by full enumeration polynomial in n for fixed h. Pull each pair back along the two linear maps. Total query count is $O_h((1+n/d)d)=O_h(n)$. Dense fallback when smaller is allowed. A valid finite field is supplied by a small irreducible polynomial found by trial division.

The implementation applies Frobenius to the complete evaluation, including the coefficients. Raising only the evaluation point would in general implement a different map. The construction is not asserted optimal in h, and for large h the greedy compilation can be very expensive.

## 4. Test, split, certify

For each z in the old basis of U run that list of mixed queries on the children. A nonzero value proves incompatibility with the projection's being a factor split. This is impossible on a genuine frame for the directions chosen by discovery. For a proposed split the prior equality to the specified projection is checked first. If all tests pass, linearity in z and the rank bound give zero on $A\times B\times U$. Terms with the third argument outside U vanish by induction. Symmetry gives a genuine direct sum. Recurse. At dimension at most three the alternating defect on the quotient by the cell unit has no room. Thus the local product equals coordinatewise AND in the available orthonormal chart. Combining cells gives exactly the original product. The returned frame is unique by the intrinsic atom characterization. A valid representation with cancelling redundant actors need not identify the underlying actor list.

For a fixed proposal use balanced splits. At each node the local cost is $\binom s2+s|\mathcal H_{a,b,h}|=O_t(s^2)$. The sum over the balanced tree is $O_t(r^2)$. Preselecting every test, including all descendants, is possible. Acceptance certifies equality, failure rules out this proposal only. The query count is for a **proposed chart**, without a claim of a matching general lower bound for that task.

For discovery, draw x uniformly in U excluding zero and the cell unit. On a valid cell of size s, x is a uniform nontrivial mask. The expected sum of the two squared child dimensions is at most $(s^2+s)/2\le5s^2/8$ for $s\ge4$. Removing the two extreme masks only decreases that expectation.

On an invalid cell, every successful split requires $M_x$ to commute with all cell multipliers, since their mixed blocks vanish. The selectors with that property form a linear space containing zero and the cell unit. It is proper, since otherwise the product is associative by commuting the two outer multipliers on a middle operand. An associative calibrated product has a frame. Thus fewer than half the allowed directions can pass. Charging zero child work on rejection, the expected sum of squared child sizes is at most $s^2/2$. Induction on size now bounds the total expectation on **either** kind of cell by $8/3$ times a common quadratic local cost constant. Each run terminates after at most r−1 nontrivial splits or a rejection. The measured random seeds are fixtures. The theorem uses independent uniform draws on current cells.

## 5. Concrete bills and boundaries

The rank cap used by the panel code is on each mixed matrix. There is no SVD over real approximations. Exact tests include all nonzero 4×4 matrices of rank ≤2, and full-rank chart changes of valid and invalid installations through rank 64. These are [scalar counts](tests.txt) for t=2. The balanced bills include the initial calibration, exclude commissioning and sum the actually generated panel sizes. Ranks 128 and 256 use the bill recurrence only. The right column counts full calibrated tensor interpolation, whose assumptions and overhead differ.

| r | Proposed, balanced | One valid discovery run | One nonframe rejection | Full calibrated coefficients |
|---:|---:|---:|---:|---:|
| 8 | 228 | 280 | 120 | 35 |
| 16 | 1,248 | 1,353 | 609 | 455 |
| 32 | 6,000 | 7,176 | 2,016 | 4,495 |
| 64 | 26,688 | 31,238 | 25,410 | 39,711 |
| 128 | 115,392 | — | — | 333,375 |
| 256 | 488,704 | — | — | 2,731,135 |

For unrestricted calibrated tensors the exact cubic lower bound remains. A visible bound on neural parameters or numerical rank is insufficient. Under corrupted replies one may repeat a call $2b+1$ times for a fixed absolute budget b and take the majority. Independent full-support flips cannot give zero-error finite acceptance unless additional evidence excludes wrong readings. The earlier noisy acquisition theorem does not by itself prove this new compiler robust under a fixed positive fraction of time-domain corruptions.
