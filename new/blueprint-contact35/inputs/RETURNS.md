# Every possible first hit can disappear

**Theorem.** Work on an ordered independent resident basis under the single-slot hot turn. Prescribe any directed hot pair in a connected component of at least three slots. For **every length L ≥ 4** there is a word of exactly L effective hits starting with that pair and returning every resident grade to its original slot. It has no adjacent repeated directed hit, including at the cyclic seam. The shortest such length is four. Without that restriction the exact positive lengths are 2 and every L ≥ 4.

The quantifier over first contacts matters. For the eight original actors, even specifying an exact positive elapsed count of a million and the entire initial and final grade basis, equal at both ends, leaves **all 24 first contacts possible**. This does not extend to an appended trace, a sign-sensitive lift or an externally given policy.

## Construction by native search

Rename the prescribed actor 0, recipient 1. Choose any third resident 2 touching at least one of them. Such a resident exists by connectedness of their component. There are exactly three possible internal incidence patterns. In the table, each two-digit symbol gives actor then recipient. A block of length six is always 01 10 01 10 01 10.

| Additional positive edges | 4 | 5 | 7 |
|---|---|---|---|
| 02 | 01 02 01 02 | 01 12 01 12 02 | 01 02 01 10 12 02 10 |
| 12 | 01 21 01 21 | 01 12 01 02 12 | 01 10 12 10 01 02 12 |
| 02 and 12 | 01 02 01 02 | 01 02 12 01 12 | 01 02 01 10 02 10 12 |

[returns.py](returns.py) searches these blocks using the truth table synthesized from native turn. [Out](data/ReturnOut.obl), [In](data/ReturnIn.obl) and [Tri](data/ReturnTri.obl) embed the three patterns as independent charged triples of the original algebra. Rust force tests every contact before acting and compares every returned grade against all eight separating ports. Opposite judgements are required to fail. For example in the first length-five block, b becomes b+a, c becomes c+b+a, b returns to b, c becomes c+a and then c. Each addition is hot by the displayed pattern.

Independently [Blocks.lean](Blocks.lean) computes contact by polarization on three abstract columns, checks legality, nonrepetition and exact column restoration for all twelve blocks, and proves a partition into valid blocks for every L≥4. These coefficient identities transport by linearity to any ambient basis. Outside slots are untouched. Concatenation is valid because each block ends at the initial basis with last symbol different from 01. Repeatedly subtract four until the remainder lies between four and seven. Construction takes O(L) output time, constant block storage and the initial neighbour search.

A recipient touched exactly once cannot finish unchanged since a nonzero actor was added and the basis remains independent. Hence a return in at most three hits must use just one recipient. Its actors are then unchanged independent basis columns, so each occurs evenly often. Only the double hit survives, and it repeats the directed pair. This proves sharpness.

## Consequence for a beginning

Choose any one of the blocks and repeat it in both directions. This gives a legal active history without a first hit, through the very same state that supports the empty word. In the finite-word model a nonempty word has a first symbol by definition. Allowing local transitions without a lower time boundary does not give well-foundedness. Removing adjacent undo, prescribing odd return length, forbidding cold acts and checking every current grade still leave these examples.

More generally, any finite subsequent experiment whose inputs depend only on the current grades and on responses since its own start has identical transcripts after these returns and after the empty word. Couple its choices on identical prefixes and induct. This also works conditionally on a common random seed. An actual persistent record of the earlier interval lies outside this observation class. [MEMORY.md](MEMORY.md) prices it under stated update assumptions.
