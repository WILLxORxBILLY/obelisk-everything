# The exact answer to PARTICIPATION’s five-mask example

**5,273 states.** The [book’s calculation](../participation-trace/session-book/horizons.py) gives a depth-20 interval of 2,685–12,387. [The turn ledger](S13.md) preserves the status at T60. This calculation replaces that interval under the exact fixed-device contract. [Run the construction](close.py) · [Read every bound](close.log) · [Inspect all five permutations](fifteen.json) · [Native quotient](receipts/fifteen.json)

Use all 15 nonzero even-weight five-bit strings as possible starts. Report 1 on weight two and 0 on weight four. A mask a acts by adding it modulo two precisely when its overlap with the current string has odd weight. The sole exception is that mask 3 sends 6 to 3. The masks are 3,6,12,24,15 in decimal. No external time index is available. One reversible command must work at every occurrence of its label. The observer may stop at any word of length at most 20.

The first four masks preserve weight, even at the exception. A two-state identity machine suffices. Mask 15 brings the lost distinctions into reach. Obelisk gives 15 stable classes with all five masks. The depth partitions have sizes 2,4,7,11,15 and then stop changing.

Apply the [finite minimum theorem](Theorem.md). The first 16 transfers use full classes because at least four more commands remain. They force 2,685 occupied dimensions. The earlier upper bound kept the identity of the whole logical state until the end. It is enough to separate the experiments still possible at each cut.

| Commands used | Remaining | Distinct answer trees | Required dimensions |
|---:|---:|---:|---:|
|16|4|15|2,685|
|17|3|11|3,806|
|18|2|7|4,549|
|19|1|4|5,084|
|20|0|2|5,273|

At the final cut 1,278 dimensions are needed in the zero subspace and 3,995 in the one subspace. This lower bound also holds for exact unitary execution. The witness JSON consists of the initialization vector in increasing order of the 15 starts, the binary readout and the five permutation arrays in command order, all zero indexed. The program checks bijectivity, starts with every initialized pair and repeatedly takes the union with its five simultaneous logical and physical images. It checks readout on the entire union after each enlargement. This induction covers every stopping word without enumerating 5²⁰ leaves. An independent implementation of the counting recurrence agrees with the constructed sizes at all 21 horizons.

The conclusion prices a reusable reversible executor with this observation and deadline. The unmodified binary transvections are reversible already. Neither the exceptional merger nor universal access to the fifth mask follows from charge alone.
