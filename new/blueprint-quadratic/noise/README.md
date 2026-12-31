# 18B · Coding a comparison before asking it

**Theorem.** Suppose the installation serves a single fixed reusable orthonormal frame on the public rank-`r` space. Count each scalar cubic answer, including each repeated read. For every raw read assume that, conditional on all prior history and the current request, the chance that this scalar response is wrong is at most a known \(p<1/2\). This includes a binary symmetric channel and permits adaptive changes in error probability. Inputs, issuer randomness, calibration, arithmetic, reset and installed connections are reliable. In particular fresh random probes are independent of past channel behavior. No assumption on the independence of errors beyond the conditional bound is needed.

For \(r\ge4\) and \(0<\delta<1\) the implemented decoder returns the exact unordered frame except with probability at most \(\delta\), counting refusal as failure. It uses

\[
O\left(\frac{r^2+\log(1/\delta)}{(1-2p)^2}\right)
\]

**expected scalar requests**, with a polynomial cap on work. For any fixed \(0<p<1/2\) and \(\delta\le1/4\) this is optimal in order in both arguments. The dependence on \(p\) is also optimal in order uniformly for \(1/4\le p<1/2\). Thus even \(\delta=2^{-\Theta(r^2)}\) preserves the quadratic scale. There is no claim of certainty under full-support random noise. A separate deterministic local guarantee corrects arbitrary errors of weight strictly below half the design distance of each rectangular readout.

## 1 · What a coded query buys

Use [the public split](../algebra.py) in orthonormal coordinates. For a cell of size \(s\ge4\) and nontrivial selector \(x\), pull back the contraction minus its public reference to \(k=s-2\) complementary axes \(u_i\). Write the resulting matrix as \(A\). The same code would work with the paper's full \(s\)-dimensional matrix, losing only finite constants. For generator masks \(m_a,m_b\), acquire

\[
 m_a^T A m_b =
 C\left(x,\sum_i m_{a,i}u_i,\sum_j m_{b,j}u_j\right)
 + \text{public reference on these inputs}.
\]

This costs one actual scalar request. No return is corrected by summing other noisy reads. The masks combine **input** vectors. The reference is added to that one response. Queries remain on the original comparison interface, with the active three-turn path, readout, opportunity, issuer and restoration charged for each. The decoder's field arithmetic never acts as a physical comparison. This section uses a full square including repeated and known entries. The main report prices smaller alternating panels separately.

## 2 · Explicit binary code for every length

[rows.py](rows.py) exposes `code(k,pad=0)`, its `masks`, `length`, `distance`, `decode` and the product decoder `decode_matrix(c, bits)`. A message is a nonnegative integer of at most \(k\) bits. Its codeword has entries \(m_a\cdot w\), bit zero first. With no padding the length \(n\le16k\) and its proven distance \(d\ge n/10\).

* For \(1\le k\le12\) take a systematic shortened Hamming code. Check columns are distinct nonzero binary indices, keeping powers of two and the first \(k\) remaining indices. No word of weight one or two survives. Columns 1,2,3 sum to zero. Thus \(d=3\). The exhaustive decoder has at most 4,096 candidates, a fixed cutoff.
* Otherwise take the smallest \(m\) with \(2^m\ge2D\), \(D=\lceil k/m\rceil\). Pack the input into \(D\) polynomial coefficients over \(\mathbb F_{2^m}\), with high unused bits zero. Evaluate at \(2D\) distinct points. Two polynomials differ at at least \(D+1\) points. Here \(2^m=O(k)\). The code finds an irreducible binary polynomial by enumerating monic candidates and testing divisors through degree \(\lfloor m/2\rfloor\).
* Encode each evaluation by a binary linear inner code of length \(b=4m\). Choose the greatest integer \(d_i\) with \((2^m-1)\sum_{j<d_i}\binom{b}{j}<2^b\). Then \(d_i\ge\lceil b/5\rceil\) by the binomial volume bound \(H_2(1/5)<3/4\). Independent uniform columns give expected bad-word count below one. After a prefix, for each nonzero message of current weight \(w\) assign score \(\binom{R-1}{d_i-1-w}\) with \(R\) positions left, zero outside range. Choosing a column maximizing the total score of messages taking bit one minimizes the conditional expected number of bad words after that choice. Indeed this is exactly the mass at the cutoff of the remaining binomial. A Walsh transform computes every score. The zero column has minimum benefit and can be dropped. Conditional expectation never increases. The terminal integer count is zero. The implementation measures the actual inner minimum and uses it if higher.
* The total base length is \(8mD\le16k\), design distance \((D+1)d_i\ge n/10\), and all evaluations and inner functionals are binary linear. Repeating the whole code \(L\) times scales both length and distance by \(L\). A received word below half this distance has at least one base copy below half its distance. Decode each copy as needed, accepting only after re-encoding and checking the full distance.

## 3 · Half-distance decoding without frame search

The same generalized minimum distance argument applies inside the concatenation and again to the comparison matrix. Suppose inner distance is \(a\), outer distance is \(b\), and fewer than \(ab/2\) bits are wrong. Decode each received inner word within strict radius \(a/2\). Give a failed decode erasure score \(a\), otherwise score \(w=2\) times distance to the decoded word. Keep scores at most a threshold selected uniformly from \(0,\ldots,a-1\), erasing the rest.

If the inner estimate is correct, its expected cost (one for erasure, two for wrong retained symbol) is \(w/a\). If wrong, it is \(2-w/a\). In both cases it is at most twice the true number of flipped bits there divided by \(a\), by the triangle inequality. A failure also satisfies this bound. The expected total cost is strictly below \(b\), so **some threshold** has \(2E+S<b\) for retained errors \(E\) and erasures \(S\). Try all distinct cuts. This is deterministic.

* For the field outer code, after dropping erased locations retain \(h\) pairs \((x_i,y_i)\). With \(t=\lfloor(h-D)/2\rfloor\), solve \(Q(x_i)=y_i E(x_i)\) with \(E\) monic of degree \(t\), \(\deg Q<D+t\). A locator vanishing at all errors, padded to degree \(t\), gives a solution. For any solution, \(Q-fE\) has at least \(h-t\ge D+t\) roots and hence vanishes. Divide and check. This is Berlekamp–Welch with erasures.
* For the product, inner decoding a row returns a vector of \(k\) bits. Each of those columns is an outer binary codeword. At the good threshold, each column satisfies the same cost bound. Fill all erased positions with zero or all with one. At least one fill incurs at most half the erasures as errors. Decode both as needed and verify \(2E+S<d\) against the unerased positions. Two different answers cannot both meet this inequality. Transpose and re-encode, accepting only inside strict radius \(d^2/2\). This proves the claimed matrix guarantee for arbitrary concentrated error patterns. The unrestricted product distance is at least \(d^2\) since a nonzero encoded column forces at least \(d\) nonzero rows. At \(k=2\) a weight-nine difference attains it. The alternating subclass can have more distance.

All tables have polynomial size. For explicit conservative costs let \(n\) include padding. Masks require \(nk\) bits, the observed square \(n^2\) bits, and field elimination \(O(n^2\log n)\) bits. A single row call takes at most \(O(n^5)\) field or coefficient operations by trying up to \(n\) thresholds with cubic elimination on each copy and checking at most \(n\) copies. The product tries at most \(n\) cuts with \(O(n)\) row calls per cut. Thus \(O(n^7)\) is a loose polynomial bound before charging bit arithmetic. Field elements have \(O(\log n)\) bits. Integer indices and mask operations cost polynomial bit time. Exact rational channel planning uses polynomial bit lengths in the parameter encoding, \(n\), and repetition count. Bounded caches in [rows.py](rows.py) retain publicly generated data only.

## 4 · One protected adaptive traversal

Use [`block(r,p,epsilon)`](rows.py) with the public acquisition routine. For each split set \(L\ge1\) minimal with \(2^{-t}\le\epsilon/r^2\), \(t=\lceil (Ld)^2/2\rceil\). Use an \(Ln\) square and an odd majority of fresh calls per scalar. Choose the majority length so its error bound \(q\le d^2/(16n^2)\). This takes \(O((1-2p)^{-2})\) repetitions by Hoeffding. Even given the history, the tail is dominated by the corresponding binomial, by one-step conditional coupling. The code uses the exact odd-tail recurrence and also considers finite smaller panels if their direct union bound passes.

With \(N=(Ln)^2\), the probability that at least \(t\) post-majority errors occur is at most

\[
 \binom Nt q^t\le (eNq/t)^t\le(e/8)^t<2^{-t}.
\]

Every fixed set of \(t\) failures costs at most \(q^t\) in probability by conditioning in time order. A union bound over fewer than \(r\) splits gives failure probability at most \(\epsilon/r\). A failure includes a refused matrix or any misdecoded matrix, even a consistent one.

Each split costs \(O_p(s^2+\log(r/\epsilon))\), since \(L\le1+O(\sqrt{\log(r/\epsilon)}/d)\). Couple with noiseless selectors. In the ideal tree \(\mathbb E\sum s^2=O(r^2)\) by the paper's potential drop. A failed tree is capped at \(O_p(r^3+r\log(r/\epsilon))\) since invalid splits are refused and every accepted split reduces dimension. Its excess contributes only this cap times \(\epsilon/r\). This argument avoids conditioning the ideal selection distribution on success. The total expectation is \(O_p(r^2+r\log(1/\epsilon))\). Next remove the factor \(r\) on the reliability term.

## 5 · Validate the whole answer and restart

[certified.py](certified.py) sets \(\epsilon=1/4\) for candidate generation. A failed attempt restarts with fresh randomness. For a candidate first check orthonormality. Then make \(64h\) fresh uniform ambient triple tests, \(h=\lceil\log_2(8/\delta)\rceil\), each with majority error at most \(1/32\). Accept at mismatch rate at most \(1/8\).

A correct candidate has conditional mismatch probability at most \(1/32\). A wrong one has at least \((21/64)(31/32)\) by [the audited separation lemma](../packet/Quadratic-acquisition.md). Every distinct frame gives a distinct cubic since its nonzero minimal idempotents are the factors. In either case the threshold gap is at least \(3/32\). The conditional Hoeffding bound for either wrong verdict is \(\exp(-2(3/32)^2 64h)\le2^{-h}\le\delta/8\). These are checks against newly acquired measurements. A candidate is never itself the source.

Conditional on the past, a correct acceptance occurs with probability at least \((1-1/(4r))(1-\delta/8)>1/2\). Stop after at most \(h\) attempts. The expected attempts are at most two, the probability of exhausting the cap is at most \(2^{-h}\), and the probability of any false acceptance is at most \(2\delta/8\) by summing conditional risks over attempted trials. This proves the theorem, with worst-case \(O_p(h(r^3+h))\) scalar work. Sampling uses the same public uniform selector model as the packet. Random-bit rejection sampling, if used, is a separate expected-time resource.

**Converse.** Restrict the channel to independent flips of probability \(p\). A uniform prior on \(M_r\) frames and Fano's inequality require \((1-\delta)\log_2 M_r-H_2(\delta)\) bits of information. Each requested answer contributes at most \(1-H_2(p)\) bits even after conditioning on the decoder's coins and all preceding replies. Pad stopped transcripts by a constant symbol and sum by the chain rule. For the reliability term take any two distinct frames. Relative entropy of their transcripts is at most \(\mathbb E_1[T](1-2p)\log((1-p)/p)\) in natural units by the same stopped chain rule. The event of returning frame one has probabilities at least \(1-\delta\) and at most \(\delta\), so data processing gives the lower bound \((1-2\delta)\log((1-\delta)/\delta)\). Both per-query bounds are \(O((1-2p)^2)\) on \([1/4,1/2)\). Take the larger lower bound. The full-support channel also rules out finite almost-sure stopping with zero error on two frames, since every finite binary transcript has positive probability under both for fixed coins. None of these bounds certifies a source against wholesale replacement.

## Replay

From this directory run `python3 -B check.py` and compare stdout with [checks.log](checks.log). The tests use seeded simulated scalar responses for coding audits, including a complete frame substitution control. They exercise the public decoder callback and never supply a frame to its acquisition logic. Native evidence is separately identified in the parent report. The fresh-noise guarantee does not cover persistent label swaps, corrupted input requests, stale resets, selective activation, or a globally concentrating error budget.
