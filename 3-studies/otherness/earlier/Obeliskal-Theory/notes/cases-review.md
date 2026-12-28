# What the 44 finite checks establish

Independent reconstruction gave **18 recoveries and 26 collisions** on 391 inputs. The 44 tables contain 264 distinct record–answer pairs counted within each test. I compared the reconstructed supports with both key lists in `cases.json`, the literal Lean lists and verdicts in `fresh/Trials.lean`, the corresponding axiom reports and `Cases.md`. All agreed. The counts describe the test designs. They carry no statistical weight.

The two key lists number observations and answers independently. Equal indices across the lists need have no shared interpretation. For example, the transfer test gives an identity table in codes because the output keys are encountered in swap order. The two registers exchange contents. Multiplicity can be discarded because recovery asks only whether one observation has two different answers. `Trial.table` and `Obeliskal.fibre` prove this criterion for the listed support. Lean checks the encoded rows. Constructing the domain and realizing the observations remain separate obligations.

## Calibration

- **Comparisons and circuits.** Adjacent XOR uses a shared middle label. The probe tests allow all four answer patterns and retain one bit or both. Deletion ranges over the eight surviving words. The three transvections exchange the registers, so the right register retains the old left even though it loses the whole pair. The NAND result fixes three named color roles and allows hidden ports. The constant-bit illustration tests an arbitrary requested bit. In the diagonal argument $J(U(x,x))$ is computable from $U(x,x)$ whenever defined. The obstruction concerns representing that function in the same program table.
- **Probabilities.** Pooled rates assume independent preparations conditional on a shared axis and exact probabilities. Fixed weights $(1/4,1/2,1/4)$ give $7/16$ for axial inputs of squared radii $1/2,1/4$. The detector pair agrees on unmixed ties. A randomized tie requirement can exclude the second law. The five projection tests use eight cube vertices with fixed scales suppressed. Full-ball recovery needs the separate spanning argument. The path statistic can reach two. The code test fixes ten distinguishable positions and erases the answer names. At two positions both possible class splits have one pattern.
- **Histories.** The weak posterior assumes equal prior weights. A specified balanced word has probability $(4/25)^j$, including the empty word at $j=0$. The arc record uses slots 1 through 16 of a 32-slot turn numbered from zero. Simultaneous updates and vertex parities each lose a common flip. Indexed quadrature restores the side of the two mirror sensors. The fall and clock tables assume specified evolution laws. The local score collision compares each bag only to the centre.
- **Networks.** Traversal of all 105 matchings on eight endpoints confirms the four plotted distances. The Petersen numbers use three layers, one installed qubit per edge, arbitrary pre-run relocation within budget and free common randomness. The independent-link model without communication requires 20, 20, 22, 24 common bits at the four optima. The support check imports those optima. See [Placement, §§2–5](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/frontier/Placement.md).

## Exactly how much can the pair tables hide?

The [original study](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/realization/README.md) fixes occurrence of every triple involving at most two labels. Under renaming symmetry, any triple of distinct labels brings every such triple with it. Thus `joint` works on the two named collections. Dropping symmetry while preserving every pair frequency changes the answer.

**General criterion, proved here by counting and finite certificates.** Use arbitrary nonnegative integer multiplicities on triples of four labels in $\mathbb F_2^2$. Require every triple with at most two labels. Each of the three ordered pair tables must have $d$ on its diagonal and $m$ elsewhere. Every subset of the six optional changes $(a\oplus b,b\oplus c)$ can occur at these same marginals exactly when

$$
m\ge 3,\qquad d\ge 1+\lceil 3m/2\rceil.
$$

**Necessity.** An unequal pair has two compulsory completions. Any three-distinct row needs a third. For the empty optional subset, each nonconstant row spends two of the $36m$ unequal pair entries. The $18m$ such rows each use one diagonal entry. Four compulsory constant rows use twelve more. Hence $12d\ge18m+12$.

**Sufficiency.** The certificates below realize all 64 subsets at $(6,3)$. To reach $(7,4)$ let $x_i$ count constant triples $iii$. There are at most 54 nonconstant rows because each contributes at least two unequal entries. Hence $\sum x_i\ge6$. In increasing order of $x_i$, choose tournament outdegrees $s_i=(1,1,2,2)$ if the third count is at least two, otherwise $(1,1,1,3)$. Both fit $s_i\le x_i$. The first comes from a directed four-cycle with its two diagonals, the second from a directed triangle plus one source. For each arrow $i\to j$ add $iij,iji,jii$. Reset the multiplicity of $iii$ to $x_i+1-s_i$. Every cell of each pair table gains one. Adding one copy of every exactly-two-label triple then raises $(d,m)$ by $(3,2)$ as often as needed. Adding one copy of each constant raises $d$ by one. All these operations preserve the optional subset.

**Consequences.** The smallest total is 60. Preserving the original ratio $d=3m$ requires at least 72. At the study's $(12,4)$ every join count from 10 through 16 occurs with the same three pair tables. Exact recovery of the subset costs six additional fixed-width bits. Recovery of its size costs three. Those bounds permit unrestricted encoding and follow by counting 64 or seven required messages.

The edition also contains a separate [Lean proof](../checks/General/Supports.lean) over arbitrary subsets. Its [base tables](../checks/General/Seeds.lean) verify all 128 settings for $(6,3)$ and $(7,4)$ directly. The [threshold](../checks/General/Threshold.lean) then uses additions of $(1,0)$ and $(3,2)$ with arbitrary natural coefficients. This provides an independent route through the finite step below.

## Reproducible certificate for the general criterion

The ten representatives were found by integer optimization. The following independent integer check is sufficient to verify them. Each row gives a mask, orbit size and 64 multiplicities in lexicographic order from 000 through 333. In increasing significance, mask bits correspond to 12, 13, 21, 23, 31, 32. Slot permutations and permutations of the nonzero labels preserve the conditions. The latter act linearly because any two distinct nonzero labels sum to the third. The general criterion combines this finite check with the counting argument above.

```python
proof = """
 0  1 1212210010202001210011220210020110200210211200212001020100211113
 1  6 2211110110202001111022110210010220100120112201111002020110111122
 3  9 2211210010201002210012120120020110200120121210111002020110111122
 9  6 2121210011101002120012120120110110110120212101112001020100121122
11 18 2211111020101002111022110210010210110210113110112001010200121221
15  9 1221210010112001210013110120010210110120212101112001010201111122
25  2 3111110111101011111013110111110110111110113101111101011110111113
27  6 3111111011101002111013110111110110111110113101111101010210111122
31  6 3111120010111011111021120210020110110210113110111101011110111113
63  1 2121210010111101110113110120110120100111122100211101011110111113
"""
from itertools import combinations, permutations, product
T = list(product(range(4), repeat=3))
K = list(permutations((1, 2, 3), 2))
def check(bag, d, m):
    assert sum(bag.values()) == 4*d + 12*m
    assert all(bag[t] >= int(len(set(t)) < 3) for t in T)
    for i,j in combinations(range(3), 2):
        for a,b in product(range(4), repeat=2):
            z = sum(bag[t] for t in T if (t[i],t[j]) == (a,b))
            assert z == (d if a == b else m)
    joins = {(a^b,b^c) for (a,b,c),n in bag.items() if n}
    return sum(1 << k for k,w in enumerate(K) if w in joins)
seen = set()
for line in proof.strip().splitlines():
    mask, count, digits = line.split()
    assert len(digits) == 64
    bag = dict(zip(T,map(int,digits)))
    assert check(bag,6,3) == int(mask)
    orbit = set()
    for q in permutations(range(3)):
        for r in permutations((1,2,3)):
            p = (0,) + r
            b = {tuple(p[t[i]] for i in q): n for t,n in bag.items()}
            orbit.add(check(b,6,3))
    assert len(orbit) == int(count)
    seen.update(orbit)
assert seen == set(range(64))
```
