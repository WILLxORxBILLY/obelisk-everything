# Which boundaries can actually supply this controller?

[Boundary](Boundary.md) gives an acquisition test. [Controller](Controller.md) needs exactly the hyperplane $W=h^\perp$, where $h$ is the class of the pair 78. Their combination gives a complete installation rule.

**Theorem.** For an even disk with $u\ge4$ free vertices and any nonzero logical h, form the components of the supported edges with the matched checks included. Drop components with no free vertices. The compressed algebra contains every grade in $h^\perp$ precisely in the following cases.

* One component or two odd components. All grades are available.
* Two even components, one representing h by its free vertex set.
* Three components, two odd, with the remaining even one representing h.

In the last two cases the accessible algebra is **exactly** the commutant of the h string in the ground matrix algebra. Its center consists of the span of identity and that string. It may be entirely disconnected in the original generator graph. The center here is for the available logical algebra inside one ground sector. It is distinct from the central character fixed before computing that sector.

**Proof.** Accessible rank must be at least $u-3$. The component formula leaves precisely the four size patterns shown. In the two codimension-one cases the even component indicator is nonzero modulo complement, and its dot product with every accessible pattern vanishes. Thus it defines the annihilator line, necessarily h. Conversely the dimensions give equality. Conjugation by a Hermitian h string grades the monomial basis by its commutator bit. The plus eigenspace is precisely the commutant. Its central monomials are in the radical of the hyperplane, which is the h line. This also proves that the two h blocks have equal size by conjugation with any hot partner. On ten free vertices they are two eight-dimensional complex blocks. Acquiring h by comparison *within* W is impossible since x and x+h agree there. Direct measurement of the central observable is a different interface.

Starting with separate free vertices, each added edge can reduce their component count by at most one. Thus $u-3$ edges are necessary. This is tight with arbitrary direct links. Choose an even representative of h, split its nonempty even complement into two odd sets and install trees on the three sets. An extra link between the odd sets still leaves only the hyperplane. A link between an odd and the even set gives everything. A compiler cannot bill all eighth edges as equal.

## A sharp seven-link strip with no bulk shortcuts

Use a single decagonal face with no matching. In cyclic order the vertices are **2 1 0 4 5 3 6 | 7 8 | 9**. This is a finite disk example, with no claim of a thermodynamic phase. Retain the six consecutive edges in the first run and 78. The table gives actual red factors, modulo a unit scalar, in each compatible irreducible sector.

|address|E|U|
|---|---|---|
|5|21 · 10|21 · 10|
|48|04|04|
|58|10|10|
|64|04 · 45|04 · 45|
|104|36|53 · 36|
|252|53|53|
|197|10 · 53 · 78|10 · 53 · 78|
|h|78|78|

The product for 197 has endpoints 013578, the complement of 2469. The complementary representation is the only one possible with 9 isolated. Three edges for this word are compulsory in **any** realization with 9 isolated since six endpoints must be supplied. The displayed order attains three as the worst cost. Among the 7! orders on the first run it also minimizes the total lengths of the eight distinct placements of the seven active addresses, giving 13. Each tree path is forced by its boundary. [wiring.py](wiring.py) checks the optimum and all 115,975 partitions of the ten free vertices for both placements. Exactly 66 partitions give W and 257 give full access. The exhaustive test is for ten, the proof holds in all stated sizes.

**The support gap survives execution.** Red products are available in the algebra. Primitive pair turns on these links act by permutations and cannot create 197 by conjugating a pair. Even the direct link 78 combined with the six path links as separate turns fails. The exceptional joint rotation must be realized or compiled with extra resources. In a circuit model granting controlled Hermitian red strings on individual links with calibrated phases, it can be compiled cheaply. A product L of at most three such involutions times a known phase can be made a Hermitian involution. Controlled L uses at most three controlled factors and one control phase. Hadamard, controlled L, Hadamard on a clean ancilla records its eigenbit coherently. Apply the signed diagonal phase $\exp(i\pi Z/4)$ there and undo the recording. This realizes $\exp(i\pi L/4)$ exactly and cleans the ancilla, by the two spectral projections. The negative sign uses the opposite phase. No bare Majorana gate is needed.

Hence **after calibration** one signed forward word of at most 14 turns needs at most 84 controlled red factors, 28 control phase corrections, 56 Hadamards and 14 phase gates, a clean qubit, a stored schedule and a prepared input. These are worst upper bounds for conjugating an axis, excluding its initial use and final inverse if required. The chart must already select the factor list and its phases, coherently if in superposition. No bound here on routing, phase discovery, lifetime or provenance. The eight original roots span the full algebra and cannot all be prepared inside W by its internal algebra alone. One can open 67 temporarily for full algebraic access, then remove it, or provision the seven words directly. A physical supplier of controlled factors is stronger than the F18 reader and stronger than the algebraic existence of red products.
