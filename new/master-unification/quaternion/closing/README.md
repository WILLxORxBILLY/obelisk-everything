# The eleventh actor and the one-port test

[Earlier intake](../peers/PEERS.md) · [Closing snapshot](refs.tsv) · [Delta](delta.json) · [Verification](check.py) · [Exact outputs](check.log)

## Two settings suffice for all six contexts

The [hidden-context game](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50eaba19154defe7ba0881858de4385bd964c2b1/new/joint-acquisition-frontier/OPERATIONAL-HIDDEN-CONTEXT-GAME-20270102.md) prices each line of a magic square separately. Require the **same roster** of basis changes for all six line requests. Under each requested setting the instrument may choose any compatible product of local binary tests. Each word is charged once in the roster, with the local axes, measurement, sign correction, preparation and reversal priced separately. A setting does not supply the outcomes of incompatible lines on one copy. Programs below run in chronological order on observables. To pull a local measurement back to the requested observable on states, use the corresponding conjugating unitary on the input state and correct the sign.

**Theorem.** For each of the 100 squares obtained from two anisotropic planes, one per cell, the minimum is two shared settings with four turns in total. Three distinct actors suffice and are necessary on the named square, and the same is true of every grid by local relabelling. With just the ten [original one-turn tomography actors](../tomography/TOMOGRAPHY.md), the named square needs **nine** turns across its roster. Exactly one extra actor, **95**, restores the four-turn optimum. It is one of the three nonzero directions missed by the first six tomography comparison axes in the [nested panel](../peers/PEERS.md).

**Why two settings are necessary at any depth.** A transformed line of compatible local products consists of {x,y,x+y} with x,y nonzero local singular directions on opposite sides. In each cell the projection of the line lies in a singular subspace, of dimension at most one since distinct nonzero singulars pair positively. Hence the line exhausts that two-dimensional product plane. A double x+y lies on exactly one such line. If all rows and columns were accessible after one word, this double would occur on two distinct lines, impossible under a bijection. Even five lines cannot work. All lines of one orientation would be present, while each line in the other orientation needs its own double, already used. Thus one setting covers at most four lines.

**Turns and actors.** No single turn works on a complete line, by the triangle argument of the peer paper and exhaustive check below. Every four-turn roster must therefore have exactly two settings of length two. The following words work. Signed masks use a leading minus to mean the negative observable, in the original order of entries.

| Requested contexts on the published square | Observable word | Signed local results |
|---|---|---|
| R1, C2 | 53 then 113 | (−47,−9,38), (−9,45,36) |
| R2, R3, C1, C3 | 53 then 95 | (−9,45,36), (38,−85,−115), (−47,−9,38), (87,36,−115) |

Each word has a common prefix 53. Requiring each independent setting to restore its frame with charged adjoints doubles the rotation count to eight. Forward grade turns alone need not undo the signs. A retained hit log can disturb coherent operation.

For two distinct actors the unsigned generated group has at most four elements for silent actors and at most six for a hit pair, by the involution and order two or three of their product. The longest alternating word in the latter case reduces to the turn by the sum. Thus only the two ordered products could help. The replay checks every pair of successful settings with union of actor sets of size at most two and finds none covering the square. This also excludes any number of longer settings with only those actors. Each cell admits every permutation of its five singular vertices, so triangles, their orderings and thus all 100 grids are equivalent before imposing the ten-actor constraint.

## Proof of the finite minima

Read the native pairing, charged alphabet and two cell lists from [the regenerated machine](../data/machine.json). Form the ten charged triangles in each cell. On each pair of triangles apply the two Latin-square index maps i+j and i+2j modulo three. The 100 squares give 600 distinct lines. The ordered algebra products multiply to minus one over the six contexts for each square. For every line enumerate all length-two words. If after one letter the three grades are still hidden, the line still sums to zero and its two projections are charged triples, hence triangles. Such a line cannot be resolved by a single further turn. The check skips that branch. Each of 600 lines has exactly 72 resolving pairs. On each grid, 72 words resolve exactly one line, 108 resolve two, and 36 resolve four. Tabulate the six-bit coverage for every word and take unions. All grids attain two settings. Among the named grid's two-word solutions, minimize the number of distinct actors beyond the ten. The only possible singleton extra is 95. The ten alone resolve only R1 and C2 at depth two, both by (53,113).

**Longer words on the installed ten.** Starting with the local panel, breadth-first append each permitted actor, turn every grade and sort. Equal panels have identical successors and coverage. A line whose three grades lie in the panel is compatible by the projection argument above. Reverse each witness to carry the requested line to the local panel. There are 12,096 reachable panels. For each exact six-bit coverage retain a shortest word. Starting from cost zero at empty coverage, offer each retained word once, updating by union and adding its length. Repeated coverage cannot improve any solution. The minimum total at full coverage is nine. A two-word witness has lengths four and five.

    53 128 136 128
    53 128 138 128 113

Alternatively the least possible maximum word length with unrestricted roster size is four. These are different prices. The search is finite, with at most 64 coverage states and 64 retained coverage types after panel enumeration. The dependence on the number of requested lines is exponential in general.

## One common sharp port is already expensive

In the exact [synchronized sector service](../peers/PEERS.md#4-synchronized-quaternionic-data-versus-an-independent-sharp-port), keep the full turn alphabet and demand just **one** common sharp data port for any nonidentity symmetric grade, for example square entry 26. The minimum is already **6,032** real dimensions.

Indeed Wₐ Eᵢ=E_{a·i} Rₐ. If the same selfadjoint contraction F compresses to the chosen grade on every label, then Wₐ* F Wₐ compresses to Rₐ* T Rₐ on every label. Iterate and correct any known sign. All 135 nonzero singular grades are reached from any seed in at most two charged steps. Directly, a positive pair x,y of singular grades is linked by x+y. For distinct silent x,y choose singular z hitting both. The two independent pairing equations are solvable, and adding x to any solution preserves the equations but reverses its charge. Then x+z and y+z supply the route. Two steps are needed for a silent distinct pair. The replay also obtains every such grade from 26 using only the original eight actors in at most seven steps. With the identity the resulting sharp tests span all symmetric matrices. The scalar-overlap and Gram proof of the earlier supplement applies unchanged. Its tensor implementation attains the price. This is a theorem about the hardware interface on arbitrary data, not a claim that a single setting gives tomographic data. A game strategy on a fixed supplied entangled state need not have this arbitrary-input port.

## Changed heads only

The [previous 53 heads](../peers/refs.tsv) grow to 54. Five old heads moved and one appeared. Count the new descent head from the last joint-frontier intake, its actual branching point, including both new commits. This gives 18 distinct IDs and 59 net changed paths counted by branch. The table links selected primary passages. No full audit of predecessor records or fresh Lean build is claimed here.

| Source | Result and limit |
|---|---|
| [One-mode reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/542f2e9f07aa7d922c1551bfd3f92874a51266c4/deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md) | Theorem M reduces the one-mode bounds to 4×4 skew contractions by Loewner convexity with a density step. This is independent of sharp port transport. |
| [Dimension audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ffc6e49ff0000825a87e1ef4ad993274be84b80/framework-20261223/CHAIN.md) | Steps 374 and 378 concern counts of conserved motions and a five-direction survivor beyond weak fields. A unique survivor does not select four dimensions. |
| [Kept links](https://github.com/WILLxORxBILLY/obelisk-everything/blob/78f924697b242650dcd966eb413c33a2d5aa3be6/framework-20261223/checks/turok/obl/common-gen/README.md) | Common_15 reconstructs the 5,504 order-sensitive three-bit links under four symmetry choices. Those contexts differ from the promised quaternion sectors. |
| [Third classes](https://github.com/WILLxORxBILLY/obelisk-everything/blob/102a403856bb48c5040e599c863d84885b59dbea/new/quaternionic-descent/ANOMALY.md) | For the order-512 group the peer filtration and rank certificates claim abelian-blind degree-three kernel C₂ in the unitary case and zero for every nontrivial internal sign twist. |
| [Signed descent](https://github.com/WILLxORxBILLY/obelisk-everything/blob/102a403856bb48c5040e599c863d84885b59dbea/new/quaternionic-descent/SIGNED-DESCENT.md) | Under signed positive production and involutive lifts, at least 1,620 silent pairs fail to commute. Honest conjugations retain the action at the cost of signed involutivity. |
| [Arithmetic panel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50eaba19154defe7ba0881858de4385bd964c2b1/new/joint-acquisition-frontier/NATIVE-ARITHMETIC-PARITY-20270102.md) | The reported six-prime experiment places a distance-three binary linear code on ten reads. Its rational precision and residue assumptions differ from grade tomography. |
| [Older obligations](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50eaba19154defe7ba0881858de4385bd964c2b1/new/joint-acquisition-frontier/OLDER-FOUNDATIONS-RECOVERY-20270102.md) | The pre-December-21 inventory keeps Track T cancellation, conformal scale, BM-004–011 joint capacity, nonpointed recoupling, learned geometry, Bethe permanent and rewriting distinct. |
| [Hidden context game](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50eaba19154defe7ba0881858de4385bd964c2b1/new/joint-acquisition-frontier/OPERATIONAL-HIDDEN-CONTEXT-GAME-20270102.md) | The named Latin square has contradictory product parity and exactly 72 ordered two-turn routes per context. |
| [Orientation compensation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50eaba19154defe7ba0881858de4385bd964c2b1/new/joint-acquisition-frontier/QUATERNIONIC-ORIENTATION-COMPENSATION-20270102.md) | A nonzero internal character leaves 224 or 336 of 1,120 quaternion planes untwisted. The compensating quadratic is q+χ if the quotient squares must equal χ. |
| [Observer release](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0b5e80f0ecc08fd6b4fa216cf623dc6e637fd920/new/observer-composition/releases/Receipt-5c32ef6c.md) | The release records the existing acquisition bundle and an offline replay. Physical bearer continuity remains a separate hypothesis. |

**Referee boundaries.** The twisted cohomology reports answer different questions. A representative may restrict nontrivially on 336 quaternion planes and *also* on an abelian subgroup. The latter possibility is exactly what prevents a nonzero internal twist from retaining the reported global blindness. The replay independently counts all 255 nonzero orientation choices. It does not reprove the filtration or the integer optimization of silent failures. A scalar class alone provides neither the joint measurement nor the entangled inputs to the game. For the fermionic reduction, the subadditivity step uses positive definite blocks. At the boundary one can first contract by a scalar below one, then make arbitrarily small generic perturbations of the finitely many two-row blocks within the strict norm margin. Continuity of the ratio transfers bounds. It does not establish either extremal value on the remaining four-dimensional problem.

The Turok and observer releases add independent reconstruction and packaging evidence. Neither gives an autonomous condition for the next commanded setting. The frontier's older-source inventory explicitly reopens the scale, memory, non-Abelian, variable-geometry learning and rewriting questions. Those comparisons belong to different continuation and calibration contracts. In particular the arithmetic ten-read panel and the ten elementary quaternionic settings do not have interchangeable effects.

Run from this directory in the checkout with both pinned history sets, Python 3.12 and the generated parent data.

```bash
set -eo pipefail
python3 -B check.py | diff check.log -
```
