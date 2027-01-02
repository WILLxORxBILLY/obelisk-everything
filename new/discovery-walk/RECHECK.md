# Independent short-walk exclusion

[Results](evidence/second) · [Source](independent.py) · [Search](independent.cpp) · [Comparison](independent.sh)

The complete two-actor suffix search uses sign differences from the source and table-driven grade permutations. For a second route enumeration, rebuild the graph from the eight comparison rows and the ten starting grades, applying the elementary action directly. Generate the open distinctions geometrically as nonempty sets of points pairing positively with each of the 256 grades restricted to each support. Nondegeneracy means this gives every nonzero linear functional on every support. Deduplicate to exactly 4,050 sets.

At each chart compute the union of all distinctions that can be hit within zero, one and two more steps. During depth-first traversal reject a prefix if even one required distinction is outside this union at the remaining depth. This is a relaxation. The actual last steps are still visited, including immediate reversals. At zero remaining steps test all unsatisfied distinctions directly. This uses no 38-panel theorem and no lookup of two-actor combinations. Retain the same fixed-start and fixed-actor contract. Compare sorted-by-traversal lists of complete successful words at lengths eight through eleven, byte for byte. The logs give length, visited nodes, successful words and number of cuts with zero, one and two moves remaining.

Both implementations agree on every successful word at those depths. The exact reading lower bounds on these words use [the shared minimum-repair search](repair.cpp). The independent test addresses the walk search, including the preliminary reversal issue, and does not by itself verify the repair code.
