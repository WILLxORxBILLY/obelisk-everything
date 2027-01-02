# Reversible rate

[All threads](../README.md) · [Parent discussion](../Reductions.md)

01a295f3-0124-7d10-ada8-225e4687f98d


<a id="entry-1"></a>

## Answer · 2026-12-21T00:15:32.623Z

The proposed rate is correct for vanishing uniform trace-distance error. With \(b=\lceil\sqrt T\rceil\), \(\delta=b^{-1/4}\), and \(M_0=(2d)^b\), the cumulative failure probability vanishes and all auxiliary registers cost \(o(T)\) additional bits. Splitting at the start of the next block keeps the final output of each completed block available for decoding.

The key counting detail is that each eigenpath has contiguous ranks \(1,\ldots,N_a\) with \(\lvert N_a-M\prod_j\lambda_j\rvert\le bd\). Even with arbitrarily small nonzero eigenvalues, at most \(bd\) ranks per path exceed the threshold when the log-likelihood sum is typical.

For fixed positive error \(\varepsilon\), the rate extends to \(\min_{\tau_x:\,\mathrm{dist}(\tau_x,\rho_x)\le\varepsilon}\max_p\chi(p,\tau)\). Exact zero error can behave differently. For pure targets, the exact rate is the logarithm of their span dimension.

---

<a id="entry-2"></a>

## Answer · 2026-12-21T00:19:47.508Z

Completed [rate.md](../../obelisk-reductions-20261220/rate.md). It includes the proof, finite-horizon bounds, fixed-error minimax formula, exact pure-output result, and extension to arbitrary alphabets. I verified both cited passages and checked the math delimiters. I did not run a KaTeX renderer.
