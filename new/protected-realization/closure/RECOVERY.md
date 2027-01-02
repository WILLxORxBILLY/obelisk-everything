# One flag for six checks

## Theorem 4. A noisy correction cut at distance three

On the level-one block, one reusable syndrome qubit plus **one persistent flag read once** suffice across all six checks. For the serial circuit and decoder below, exactly **68,096 of 191,102,976** ordered schedules work. If each X row uses the same ordering as its Z partner, exactly **128 of 13,824** work. Zero extra binary information fails for the bare serial circuit even with unlimited later perfect stabilizer snapshots.

This strengthens the [first implementation](../REALIZATION.md) in a restricted noise regime. Assume an ideal code state with arbitrary spectators. Allow either a correctable incoming column with perfect extraction or one faulty elementary location on a clean input, including meter preparation, coupling, idle, data correction and physical readout. A faulty location may act arbitrarily on its operands. Read faults are local before the classical interface. Classical storage, decisions, routing and fresh state factories remain trusted. No leakage. A clean cut removes an incoming column exactly. A single fault in a cut on clean input leaves the correct logical state up to a correctable error. Neither conclusion licenses two faults in that rectangle.

### Circuit

Index sites by the nonzero three-bit vectors, displayed as integers. Measure the three X checks then three Z checks on these ordered supports in each half.

| Row mask | a | b | c | d |
|---|---:|---:|---:|---:|
| 1 | 7 | 5 | 1 | 3 |
| 2 | 6 | 2 | 7 | 3 |
| 4 | 7 | 6 | 4 | 5 |

Start flag f in zero. For each check start meter m in plus. Use m as control in this order

    a    f    b    c    f    d

where f always receives CX. Data receive CX for X checks and CZ for Z checks. Read m in X and reuse. Read f in Z **after all six**. The two flag couplings cancel ideally. An X already on f persists without acting on data. A Z there can only affect the meter phase and cancels over a complete pair.

If all seven results vanish, do nothing. Otherwise take a fresh unflagged six-check snapshot. With flag zero use separate single-error Hamming corrections for X and Z. With flag one ignore the first six values and use only the fresh syndrome and flag. The file flag.json lists rows [i,j,v]. Here i is the XOR of X error sites from Z checks, j the XOR of Z error sites from X checks. Apply X at i and Z at j, skipping zeros. Additionally multiply by all-site X for low bit of v and all-site Z for high bit. Combine to one Pauli slot per site. Unlisted flagged inputs are outside the guarantee.

### Why it works

A pure X word is a stabilizer exactly when its XOR is zero and its weight even, by the dimension-three simplex description. Likewise Z. Thus for fixed syndrome one extra parity per component determines the correction class. An X on a meter propagates to a suffix of the four data sites. Without a flag event it leaves at most one site modulo the full check, including a possible second Pauli component on the faulty data operand. The only dangerous suffix is the last pair. A meter X introduced between the two taps flips the flag. A fault on either tap may corrupt that bit too, but can then propagate to at most a single site modulo the check. A flagged X check in order a,b,c,d permits exactly the following syndrome pairs

    (0,0), (a,0), (d,0), (c+d,0), (a,b), (c+d,b), (d,c), (c+d,c).

Here + is XOR. A deviation from ordinary X correction is needed precisely when the first coordinate is c+d. This follows by propagating X past a faulty contact b or c with an optional Z on that site, or by corrupting a tap. For Z checks exchange components. These sets are exact for the fault model, including Z on the flag and idle errors. [flag.py](flag.py) also propagates Pauli components independently through the six contacts for all 1,674 placements and types including duplicates, and compares the sets and residual stabilizers.

A fresh pass is safe because a nonzero first result implies a spent fault or an incoming error with fault-free recovery. A fault in a later correction on an otherwise clean, trivial branch can introduce only a single-site error. For an all-zero first result the absence of a flag ensures at worst that residual. In the fault-free incoming case any nontrivial one-site Pauli has nonzero syndrome. Expanding arbitrary local faults in the Pauli basis proves the same statements for coherent errors. For each measurement record the residual operators, modulo stabilizers acting on the input code, either are scalar or belong to the correctable span. Hence the record carries no logical information. A coherent superposition of correctable errors need not have a definite site.

### Exact schedule count and impossibility

For each half enumerate 24³ independent row orders. Reject inconsistent demands on v for the same syndrome pair, then group identical dictionaries with multiplicity. Of the 148 distinct feasible dictionaries per half, 788 ordered dictionary pairs are compatible. Weighting by multiplicity gives the theorem. Conflicts are necessary failures **for the decoder that forgets the first six bits on a flag**, since the conflicting errors are attainable and differ by a logical Pauli modulo stabilizers. The sorted X orders alone conflict already on (1,0). The chosen order yields 39 flagged pairs. A plain Hamming decoder fails on 18 of them.

For the bare serial circuit insert meter X after contact two of an X check. It propagates X to c,d without changing the meter X read. A single X at site c+d at the same time has the same past record, same current read and identical future stabilizers. The difference is a logical line. No subsequent recovery from those syndromes can preserve arbitrary inputs in both cases. Thus this serial design needs extra information. One extra binary result suffices. This lower bound does not cover other couplings, alternative checks, extra data encoding or a different measurement model.

### End-to-end use and budget

For a block the first pass costs **36** two-site couplings, six plus preparations and X reads, one zero preparation and Z read. A retry adds 24 couplings, six plus preparations and X reads. Reset after each read. Reserve seven physical Pauli slots, at most fourteen one-site factors, and a 128-row table of 14-bit corrections indexed by flag and fresh six-bit syndrome plus the initial nonzero test. Both meters can be reused across blocks. For the 72-letter measured schedule at N=7 this gives 574 live block sites at peak plus two meters, 133,616 transversal gate slots, 10,248 destructive site reads, and 46,872 block recoveries with 1,687,392 to 2,812,320 meter couplings. These are bounds, with the other loads and factories in [COST.md](COST.md).

At destructive logical X or Z read, correct the seven reported bits by Hamming decoding **before** taking parity. One local reporting error or one residual site is then harmless since the ideal support lies in the Hamming code in either basis. Trusted parity alone would fail here. Run serial block recovery on all live blocks. A single incoming column may affect many blocks and is removed by a clean cut. A single extraction fault on clean input leaves at most a correctable span in one block. Subsequent transversal gates keep each term in one column. Therefore a sufficient composable condition is that each interval from just after one cut through the next cut has at most one elementary fault, and intervals containing faults are separated by at least one fully clean interval. Count destructive reads after a cut in the following interval. Start clean and append a clean final cut if exact unencoded output is needed. This induction covers the injection network and the extra measured work wire. It gives neither a threshold nor noisy-factory protection. Higher levels in this release retain the original ideal extraction contract.

### Corollary. One flag read for the entire live register

Under the same **global** fault promise, keep f through all 6L checks of L live blocks, then read it once. Retry all blocks if any first bit is nonzero. A preexisting flag Pauli passes straight through each later ideal tap pair. Its X never controls a gate and its Z touches the same syndrome control twice. It cannot couple a fault to the next block. If the flag fires there was no incoming column and at most one block has a data error. Apply the flagged table to every block, since its (0,0) row is identity. With flag zero the earlier proof works blockwise, even for an incoming error entangling many blocks within one column. The bare-meter ambiguity on one block also embeds into any L.

Thus a single additional bit per cut suffices for this serial scheme, independent of L. At peak L=82 it spans 492 checks. First-pass preparations and reads are 6L+1 each, retries add 6L each. The cost is persistent flag memory and possible whole-register retries. The grade-4 program uses 416 global cuts for 33,744 block recoveries. The grade-112 program uses 576 global cuts for 46,872 block recoveries. These counts omit any separately requested final clean cut. Simultaneous independent extraction faults in two blocks could cancel their flag bits and are outside this corollary.
