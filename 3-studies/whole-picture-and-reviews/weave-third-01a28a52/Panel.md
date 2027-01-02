# One bit without damage, 75 checks with four damaged replies

[The 75 questions](panel.tsv) · [Direct distance calculation](verify_panel.py) · [All weights](panel.log) · [Search](packing.py) · [Full spectra, low weights](parents.log)

This ties together the [28-parent return experiment](../Foundation-01a28995/Duality.md), [PORTS](S01.md), [HISTORY](S05.md) and the active products. It concerns a **fixed nonrepeating panel** of calibrated sign comparisons. A fault changes a reported parity. Changing the installed sign itself is a different experiment.

## One population, two experiments

Take the 28 pairs of three-bit words x=u+8v with v·u=1. Write β(x,y)=vₓ·uᵧ and B=β+βᵀ. The signed law has offset β. If B(x,y)=1 the sum is again a parent. Take a fixed but unknown sign change f on those 28 parents. All readings compare to the nominal law.

* **Encounter**. Compare the signed product of x and y to the form installed at x+y. Its discrepancy is f(x)+f(y)+f(x+y) modulo two. There are 56 distinct triples, with the same discrepancy in every ordering.
* **Return**. On four distinct mutually silent parents summing to zero and having nominal product −I, compare the actual product to that nominal value. The discrepancy is the sum of their four f values. There are 28 such quartets. For ordered labels the nominal exponent is the sum of β over all earlier–later pairs by bilinearity. Silence makes order immaterial here.

The return checks require extra access to commuting products. A device restricted to active encounters need not supply them. An absolute operator sign is also invisible to ordinary conjugation alone.

The target is f modulo the six linear sign changes. Every allowed check vanishes on these, because its labels sum to zero. The six directions are independent since the labels span. Exact elimination on the incidence matrices gives the following results. Distances are between different **realized response words** for each menu.

| Panel | Rank | Minimum distance | Number at minimum from zero |
|---|---:|---:|---:|
| Returns | 21 | 4 | 315 |
| Encounters | 21 | 6 | 28 |
| Returns and any one encounter | 22 | 1 | 1 |
| All 84 | 22 | 10 | 28 |
| Selected 75 | 22 | 9 | 28 |

Each 21-bit menu loses one bit of the 22-bit target. They lose **different** bits. In the return experiment the missing direction is simultaneous reversal. It changes every triple. Thus any one encounter completes the return experiment in the absence of faults. The two full menus have 20 independent linear questions in common by the dimension formula. With a uniform target this gives 20 bits of mutual information, with a private bit on each side. This is the vector-space case of [the common-record calculation](../grand-synthesis-1218-d/IndexTheorem.md). Uniformity is unnecessary for the ranks.

## Sharp price of correcting four substitutions

Two different answers at distance at most eight can be corrupted to the same word by splitting their differing positions. Distance nine suffices by disjoint radius-four balls. Consequently each single parent must still occur at least nine times. Flipping that parent changes exactly those replies and is visible on the full panel. Each occurs ten times originally, six triples and four quartets, by direct incidence count. Omitted checks must therefore be disjoint. Each consumes at least three of 28 parents. At most nine can be omitted, so **at least 75 must remain**.

Omit these nine, which partition the parents.

    9 18 36 63
    11 22 29       13 38 43       15 51 60       19 41 58
    23 37 50       25 44 53       26 46 52       30 39 57

For an independently reproducible finite proof fix f=0 at labels 9,11,13,18,19,36. They are a binary basis, so every target has exactly one such representative. Make the 22 remaining incidence columns into 75-bit integers. Split them into halves and generate the 2,048 subset XORs in each half. Count the weights of every XOR of one entry of each list. Among 4,194,304 words, exactly one has weight zero, 28 have weight nine, and every other word has weight at least fourteen. Differences are themselves words. This proves attainment. The same loop decodes by comparing to the received word and returning the unique representative within four changes when promised. All 84 questions together have distance ten, insufficient for five adversarial substitutions.

If the 28 return readings are already installed, deleting only triples is a different optimization. The [eight seven-parent sets](packing2.log) each contain seven labels, and each triple meets exactly three of these sets in two labels apiece. At most three disjoint pairs fit in each set, so no more than eight triples can be deleted. The [eight deletions](packing.log) attain distance at least nine. The full words of weight below 18 have weights 10 and 16 only. The search checks those explicitly and larger weights cannot fall below ten. Thus the price with the returns fixed is 48 additional encounters, compared with one when clean.

## Why the two distances add

The following derivation explains the small spectra and extends them. Use the eight seven-parent sets in [the check](packing2.log) as vertices. Every label lies in exactly two sets, and all 28 pairs occur. Positive comparison is edge intersection. Active triples become the 56 triangles of the complete graph. Every mutually silent quartet is a perfect matching. These are finite incidence identities checked in [the script](packing.py).

A flip pattern invisible on all triangles is a cut. Fix a vertex, assign each other vertex its edge value to the root, and use the triangle equations to recover all other edge values as endpoint XOR. The cut space has dimension seven. On every perfect matching the cut evaluates to the sum of its eight vertex bits. Even cuts have dimension six and are precisely the six linear changes, since those are cuts and vanish on every matching. Odd cuts are detected on every matching.

Every nonzero triangle syndrome has weight at least six. For one marked triangle adjoin each of the other five vertices. The four triangle values on that tetrahedron sum to zero, requiring a different additional mark for each vertex. One flipped edge attains six. Conversely, if the return syndrome vanishes, only a linear change or its simultaneous reversal is possible, by the rank and kernel above. That reversal marks every triangle.

Now enlarge the quartet menu from the 28 elementary returns to all 105 matchings or all 315 zero-sum quartets. Their respective distances are 4,15,45 and they all have the same seven-dimensional kernel by the [parallel threshold study](../Foundation-01a28995/Thresholds.md). If both parts respond their distances add as a lower bound, attained by a single flipped label. If just triangles respond the weight is 56. If just quartets respond it is at least the number of matchings included, respectively 28,105,105. Therefore the joint distances are **10, 21, 51**, verified independently by [enumeration](parents.log). The corresponding guaranteed substitution counts are 4, 10, 25. All three combined panels have rank 22. The larger menus buy robustness with zero additional noiseless information.
