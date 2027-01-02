# Eight writable grades suffice for a scheduled endpoint

[Group proof](../Group.md) · [Seed expressions](seeds.json) · [Constructor](check.py) · [Verification](checks.log) · [Packed replay](live.sh) · [Trace counts](live.log)

Take the reversible tree rule of [Report 51](../../encounter/First.md), with the union of the forward and reverse permissions. The proposed actor and recipient occupy the first two arguments. The other six can be in any order. One fixed list of 357,180,390 directed F18 offers has exactly the desired endpoint on all orders of the 39 shapes. Eight writable grade cells suffice. The order of the offers is supplied. No result of a comparison is returned to the issuer. The only way a grade affects computation is by participating in a live turn. A silent offer is legal and costs one attempt.

This is an upper bound. The previous expression implementation used 7,151 operations per proposal with named intermediate values. Removing intermediate grade storage can have a large price in control. The word here has 23,985 blocks drawn from 37 templates. Its packed instructions occupy 644,868 bytes. No in-place realization of the instruction stream or of atomic visibility is assumed.

## 1 · Make a permutation affecting only three specified tables

An ordered table M is the graph of current comparisons, with fixed positions for this calculation. Call the set of grade rosters over one M its fibre. A word maps fibres bijectively, because the table update is determined by M and each literal offer is an involution. One instance of the table determines the action on its entire fibre by change of coordinates.

Freeze every grade except slot i. Two actors a,b act on i by transvections. Their alternating product has order dividing two when they miss one another, and three when they hit. For a requirement $B(a,b)=1$ use two repetitions of the ordered pair of offers. For a requirement $B(a,b)=0$ use three. The resulting word is identity if the requirement fails. Take commutators $X Y X^{-1}Y^{-1}$ in chronological order. Either subword becoming identity kills the entire commutator. Conjugation by other offers into i preserves this implication because none of the tests among the frozen actors change.

The supplied finite trees specify two such words A and B writing i and j respectively. Their tested frozen comparisons together cover exactly the 27 entries other than $ij$. No one subword need test the whole graph. Both words can have support simultaneously only over M. To see this, the remaining six slots have nonsingular comparison matrix K of rank six in each seed. Eliminate them from the full alternating matrix. In the resulting two-by-two alternating matrix the only free off-diagonal entry is $M_{ij}$ plus a known bit. Full rank makes this sum one. Thus there is exactly one completion. This argument uses nonsingularity of the **actual** eight and of this six-slot submatrix.

Let X and Y be the images of M by the inverse words of A and B respectively. The [seed verification](check.py) checks that M, X, Y are distinct and both X and Y miss at $ij$. The commutator in the previous paragraph moves M to Y, Y to X, and X to M. For example A takes M into its own support outside the intersection, so B does nothing, the inverse A returns to M, and inverse B takes it to Y. From any other table beyond those three, neither conjugation can encounter the other support except in cancelling pairs. The grade action there is exactly identity. On the three affected fibres one circuit is also identity, since the transport along each side cancels the corresponding inverse in the circuit. These facts are additionally checked on actual grade representatives. There is no unidentified residual grade change.

| Seed | A offers | B offers | Commutator offers |
|---|---:|---:|---:|
| E, 01 | 992 | 1,072 | 4,128 |
| U, 01 | 784 | 960 | 3,488 |
| U, 07 | 824 | 928 | 3,504 |

## 2 · Choose a single permitted swap

Let C and D be one adjacent pair of service tables related by the literal proposal a. The constructor transports one seed to C and another to D by conjugating with the printed path, optionally prefixed by a launch miss. It tries opening symmetries and checks four distinct spare tables. They and their a-images must be outside the service. A spare fails membership already on the sorted five walk counts, a necessary invariant of isomorphism. The orientations ensure each of C,D goes to a spare where a misses. Let r be the product of the two disjoint three-cycles.

Run the following chronological sequence.

$$a\quad r\quad a\quad r^{-1}.$$

On C or D the first a gives the required result, r sends it to a miss, and inverse r restores that result exactly. On any other service table the first a cannot land on C or D by invertibility. It cannot land on a spare by the extra exclusion. Both r and its inverse are then stationary and the two a calls cancel. The proof is on grades including all auxiliaries. The final block lengths for E, U and V are 16,606, 14,046 and 14,054 offers respectively.

For proposal 01, permute each printed service edge to this ordered proposal. Remove duplicate pairs. The program checks that these pairs cover the independently evaluated permission predicate on the 39 shapes in all assignments, in both directions. There are 47,970 distinct permitted ordered tables, paired by the raw update. Because each block is identity on every other service fibre, their concatenation implements the entire guarded proposal. An arbitrary other proposal uses the same program with the inputs permuted. Choosing and binding the actual input pair is external to the word. All 720 orders of the six auxiliary slots give the same endpoint in the caller's coordinates.

## 3 · Check an interruption

The program starts with raw 01. If the input is a positive refused proposal, that first write is forbidden by the service. Holding the endpoint unchanged after 357,180,390 attempts is compatible with a very large number of intervening changes. On the E refusal fixture 192,157,510 offers change grades. Every one is individually indispensable to the stated result on that input. Deleting any single hit makes the two rosters different immediately, and the common remaining suffix is injective. Deleting any one miss leaves the endpoint intact.

Run `bash live.sh` here. It builds the tape from [pack.py](pack.py), checks its symbolic construction and executes each offer on twelve supplied fixtures via [live.cpp](live.cpp), with no table-level shortcut. The in-place simulator precomputes the ordinary transvection table for speed. Its eight mutable grades are the data state. Loop indices, instruction storage, instrumentation and input routing are separate. The Rust interpreter independently evaluates the shorter literal programs described in the [ledger](../ATLAS.md).
