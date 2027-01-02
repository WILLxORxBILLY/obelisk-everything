# Parity proof review

[All threads](../README.md) · [Parent discussion](../Portfolio.md)

01a2950b-96c6-7383-b35d-4db613548a1f


<a id="entry-1"></a>

## Answer · 2026-12-20T20:05:03.766Z

[Parity.md](../../frontier-closure-20261220/Parity.md) contains the completed audit. The all-\(n\) formula holds, and I reproduced the numerical examples. I also proved the exact minimum support of every optimizing representation, a uniform asymptotic bound, and a strict gap between one-shot common entropy and Wyner common information for every interior correlation.

The introduction needs two corrections. [Witsenhausen](https://epubs.siam.org/doi/10.1137/0131026) studied Wyner’s quantity, and [Kumar, Li and El Gamal](https://arxiv.org/pdf/1402.0062#page=4) distinguish one-shot common entropy from the regularized exact rate.

The strongest prior overlap covers the [general symmetry reduction](https://arxiv.org/pdf/quant-ph/0010095#page=10) and the [scalar transition](https://arxiv.org/pdf/2005.03631#page=5). The search did not establish priority for the noisy parity evaluation. I checked Lean source declarations without running a build or kernel replay.
