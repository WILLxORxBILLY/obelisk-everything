# Weight reduction

[All threads](../README.md) · [Parent discussion](../Portfolio.md)

01a2950b-b017-7203-8e78-957a6b4df1c5


<a id="entry-1"></a>

## Answer · 2026-12-20T20:06:09.033Z

[HLL.md](../../frontier-closure-20261220/HLL.md) gives a construction of binary CSS LDPC codes with **exactly one logical qubit and distance \(\Theta(N/\log N)\)**. The proof combines the Panteleev–Kalachev lifted product with a graph that lets us fix disjoint logical operators at constant overhead. It preserves both distance bounds and controls total qubit degree.

I verified the graph identities at nine sizes and the mixed \(X,Z\) construction on three small examples. The proof relies on published expansion and lifted-product results. I found no prior source establishing this exact fixed-dimension bound, but the search does not establish priority. Strictly linear distance remains open in this analysis.
