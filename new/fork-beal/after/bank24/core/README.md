# From actual histories to a closed bank

[Report 23](../../dynamic23/REPORT.md) · [Acquisition](Cell.obl) · [Original Core requests](solver.json) · [Build](Build.obl) · [Orbit](orbit.json) · [Lean replay](CellReplay.lean)

## 1. Start at the collision

Use [Report 23 at ce21ee528](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ce21ee528958022e965d54ea2a2ae08ef388832c/new/fork-beal/after/dynamic23). [Replay](replay.sh) first rebuilds [the original Swift Core](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2f02922558bfaf4bf1c8ac11f0aa12c6337d578/3-studies/apps-and-tools/earlier/obelisk-core/Sources/Finite.swift) and checks the [historical solver requests](../../dynamic23/finite/root.py) and [results](../../dynamic23/finite/root.log) on the two 231-prefix fixtures. The turned actor gives 125 continuation classes, 133 with minimum global membership tests and 137 with full intersections. In particular early C is refused at old state 21. Below the **new continuation service** acts on a record made from four taps on a *completed* history. No denied action is smuggled into the original prefix grammar.

The [acquisition replay](prep.py) reuses the earlier trajectory expressions in [Contacts.obl](../../dynamic23/Contacts.obl) through the zero reading. It retains the original comparison matrix and every prefix action. A, B, C, D act by their paid turns. E occupies time without a hit. For each of the 44 actual successful words test the [same seven post-hit comparisons](../../dynamic23/SOURCES.md). The sign is the complete word's negative bit. No sign is a port. The sign list in the file is a test target. Starting from a constant record the [new Swift request](solver.py) has first collision rows 0 and 3, AACBEBDDC and ABBDECADC. The unique smallest repair among the seven probes is their zero-based indices 1,3,5,6, independently confirmed by enumeration. Call the answers a,b,c,d. Their pairs (tick,mask) are (2,68),(3,103),(6,103),(7,68).

All sixteen cells occur in [the native evidence](cell.json). Code a cell by $z=a+2b+4c+8d$. Force on the four-read list takes indices in **first appearance** order. [Cell.obl](Cell.obl) uses the corresponding reindexing. It proves both values on the uninformative fibre, infeasibility at the opposite blank, the sign at every attained pattern, joint coverage and derivability. Early or late answers alone fail. Dropping any one tap fails. These four observations determine sign and do not identify the earlier spelling.

## 2. Make the four coordinates composable

Let B be the original pairing. In binary arithmetic write $T_n(g)=g+B(n,g)n$. Then
$$
l=T_n(g)+g,\qquad T_u(l)+l=B(u,n)B(n,g)u.
$$
For the four probes n in order use $u=p_0,p_4,p_5,p_2$ (masks 1,16,32,4). Each required $B(u,n)=1$. Thus the sum of those four expressions is exactly $a p_0+b p_4+c p_5+d p_2$ and is independent of the chosen representative. No fresh hidden input occurs. A straightforward evaluation at the four ticks uses eight turns plus eleven profile XORs, excluding fixed mask definitions and acquisition of the source grades. Read comparisons against all eight roots to use the register. They separate its coordinates by rank of the original form. Routing is linear. It costs zero Boolean `change` products in this tariff. It still requires the grades or a lawful capture of the taps. The routing and successive turns are operations on the auxiliary register, with no assumed in-place modification of the original recipient. Formula counts and realized event counts differ.

Allow exactly the four turns by these u as the subsequent menu, on that whole sixteen-element register. They are closed and invertible since each map is a transvection on its span. A stationary turn is a legitimate map of this register. We do not assert that such an operation constitutes a successful physical hit. The native file constructs one actual representative term for each z. In addition to `compile` it carries out all 64 one-step transforms and records their eight comparisons. The [checker](prep.py) recovers their images without a supplied transition table, and checks them against the formula.

The sign of cells 0 and 3 agrees, and the first turn sends them to 0 and 2 with opposite signs. Accordingly `reuse` fails on sign, succeeds on the eight comparisons and `compile` yields sixteen classes, refuting fifteen. Independently, the second [Swift call](solver.json) takes current sign as the record, z as target and those measured images as actions. Its first current collision is 1 and 2. The four coordinate tests are all needed among this fixed menu, even retaining sign. Closure recovers z, since the sign views through zero, one, two, three turns produce 2, 12, 15, 16 classes. The solver's eight new decision graphs are executed twice, comprising 156 outputs per pass. [Core receipt](solver.log).

## 3. Discover products and the full four-turn question bank

[Discovery](discover.py) asks `build` for sign with precisely the four selected native columns and no product suggestions. [Build.obl](Build.obl) serializes the observed columns and target for the finite solver. The native two-product synthesis succeeds and one fails. [The lattice export](sign.bristol) and [its production rules](sign.prs) give the products
$$g=(1+b)(a+d),\quad h=(a+d+g)(1+a+c+d),\quad q=a+b+c+d+h.$$
Expansion with idempotent inputs gives $h=bc(a+d)$. Cubic degree on the full cube independently rules out one gate. The [log](discover.log) separates the CLI summary of nine internal XORs from the eleven XORs in the complete Bristol block, including the zero and copy pair. Two inversions and two ANDs give fifteen operations in all. [All nineteen wires](build.json) are replayed on every real history. The two text exports normalize final whitespace. JSON hashes cover original CLI strings. The model checker's syntactic count for Build.obl is zero because `build` is a synthesis judgment. The emitted circuit pays two.

A future question is the sign after a specified word in the four-turn alphabet. Prepending one action pulls the column back along its measured permutation. Breadth-first closure in [orbit.json](orbit.json) starts with sign, stores an actual word for every new function and verifies closure under all four extensions. Exactly 60 columns occur. The labels in `words` are executed from left to right, with 0,1,2,3 denoting the four turns above. The j-th entry of `nexts[i]` is the question obtained by **prepending** action j to question i. No probability is assigned to the menu.

| Maximum actions | Distinct questions | Distinguishable states | Rank | Rank modulo affine input |
|---:|---:|---:|---:|---:|
| 0 | 1 | 2 | 1 | 1 |
| 1 | 5 | 12 | 5 | 5 |
| 2 | 12 | 15 | 10 | 10 |
| 3 | 22 | 16 | 14 | 10 |
| 8 | 60 | 16 | 14 | 10 |

**Exact saturation.** Every pulled-back function has no constant and degree at most three, since the actions are linear. The fourteen nonempty proper squarefree monomials span that space. The [Lean equalities](CellReplay.lean) express all fourteen by XORs of fourteen actual words of length at most three. Independence follows from triangularity of the subset incidence matrix. The horizon-two quotient rank of ten already requires ten paid products in any shared bank starting with free affine functions of a,b,c,d, since a new shared gate adds at most one dimension. Conversely forming the six pairs and the four triples supplies every column, so the minimum at horizon two and at every larger horizon is ten. This prices an executable simultaneous answer bank. A receiver allowed unlimited free decoding from four bits poses a different problem.

## Evidence boundary

[Run](replay.sh) with `bash replay.sh` in this directory using Report 23's `REPO`, `SWIFTC`, `BIN` and Lean 4.36.0 on PATH. The tests check [30 acquisition judgments](prep.log) and [two synthesis judgments](discover.log), with each opposite failing under identical evidence. [Finite Lean replay](finite.py) checks the two emitted products on sixteen-bit truth masks, fourteen reached columns, and fourteen monomial certificates. [Dependencies](finite.log) are at most `propext`. This standalone Std replay uses no replacement of `StandardComplexity`. The CLI's separate `certify` path imports that module even for isolated build judgments, as documented in [the earlier export audit](../../../standard/README.md). No unmodified end-to-end CLI certificate is claimed. Connection of the masks to the actual native images, the exact 60-element enumeration and the rank computations are program checks and mathematical arguments. None supplies an occurrence scheduler.
