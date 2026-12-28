# The Polynomial Signed LCS Dimension Gap Theorem

For every integer $k\ge 1$, an explicit binary linear constraint system has

$$
N=1201k,\qquad M=1290k+1764\binom{k}{2},\qquad
d_{\rm unitary}=64^k,\qquad d_{\rm central}=d_{\rm Pauli}=128^k.
$$

All rows have weight three or six. Exactly $28k$ are odd. The Hilbert dimension ratio is **exactly $2^k$**. In qubits the two minima are $6k$ and $7k$. The only inputs are signed incidence rows. There is no state, support condition, prescribed Gram matrix, injectivity assumption, or required commutation on pairs absent from rows.

| copies | variables | rows | unrestricted | central and Pauli | gap |
|---:|---:|---:|---:|---:|---:|
| [1](poly-1.txt.gz) | 1,201 | 1,290 | 64 | 128 | 2 |
| [2](poly-2.txt.gz) | 2,402 | 4,344 | 4,096 | 16,384 | 4 |
| [3](poly-3.txt.gz) | 3,603 | 9,162 | 262,144 | 2,097,152 | 8 |
| [8](poly-8.txt.gz) | 9,608 | 59,712 | $2^{48}$ | $2^{56}$ | 256 |

The old signed double used 1,048,931 variables and 1,049,109 rows. This construction removes all 1,046,529 composite variables and replaces their defining rows with just 1,764 joint equations. The one-copy instance is unchanged.

## The contract

A solution in positive finite complex dimension assigns a unitary of order dividing two to every variable. Equivalently these are self-adjoint reflections. Each row requires pairwise commutation on its support and product $(-1)^p I$ for its bit $p$. A central solution requires every multiplicative commutator $ABAB$ to commute with every assigned operator. Its signs may vary between irreducible summands. Pauli solutions use signed tensor products of $I,X,Y,Z$ in a common tensor convention. Simultaneous change of basis preserves all costs. Dimension counts the single operator space. A binary row's right side is the final field of each ASCII line, all preceding integers are distinct one-based variable IDs with coefficient one. There is no header.

**Local rows.** Copy the 1,084 triples in the order scalar, mixed, frames of [seed.json](replay/seed.json), each with bit zero. Append [signed.json](replay/signed.json)'s 206 triples in their given order. The original digits are 1 through 1023. The 38 commuting pairs use one fresh product each. Each of 28 squares uses five fresh products. The last ID is 1201. For copy $i$ starting at zero add $1201i$ to each ID. In Lean digit zero is a fixed identity constant outside the variable set. Every existential product in a row or square is fresh for that occurrence, with the five square outputs shared within its six equations.

**Joint rows.** Use the 42 zero-based indices in [Bridge.lean](Bridge.lean), independently derived by [verify.py](verify.py). For each $i<j$ and every ordered pair of indexed triples $(r,s)$ including $r=s$, concatenate the translated $r$ in copy $i$ with $s$ in copy $j$ and append bit zero. These are ordinary equations over $\mathbb Z_2$. The product condition follows from the two local equations. The co-row commutations are essential. With at most six entries per row, explicitly listing all within-row pairs also costs $O(k^2)$. This counts sparse rows, not the bit size of dense incidence matrices.

## The 42-Triple Generation Theorem

Greedily scan the ordered seed. Start with no marked digits. When a row has at least two unmarked members, retain it, mark its members, and close under taking the remaining member of any row with two known members. This gives 42 triples. No minimality claim is needed. The kernel independently checks the resulting fixed list and its closure. Start with the 93 distinct members of those triples. After successive ordered passes through the seed the marked counts are

    93  156  261  429  595  723  816  870  918  969  996  1012  1022  1023

[Rotate the dependency plot](closure.html) and click a digit to see its first deriving row. [visualize.py](visualize.py) regenerates it offline.

If a matrix commutes with two members of a positive triple, it commutes with the third because that member equals their product. For each pair of copies, every starting digit in one commutes with every starting digit in the other by the six-variable equations. Propagate first on one side, then on the other. This proves all cross-copy commutations among originals. All auxiliary variables are local products, so they commute across copies too. Conversely these commutations suffice for every joint row. Thus the original composite words can always be restored as products in increasing copy order. No composite is needed in the new presentation.

## The Six Independent Flips Theorem

In each square the rows are $(A,B,E),(C,D,F),(G,H,J)$ and the columns are also triples. Only the last column is odd. Thus
$E=AB,F=CD,G=AC,H=BD,J=GH=-EF=-FE$.
Cancelling $A,D$ from $ACBD=-ABCD$ forces $CB=-BC$. Using $CA=AC,DB=BD$ and cancelling $C,B$ from $CADB=-CDAB$ forces $AD=-DA$. Conversely these signs and the four edge commutations give all six equations by the displayed products. A positive triple on a prescribed pair forces commutation.

Index the twelve spine digits $1,2,4,8,16,32,64,128,256,512,362,134$ from zero. Their 66 signs are forced in every solution. Here are the six commuting words and corresponding flips by spine index.

| commuting word | flip |
|---|---|
| 1 | 0, 3, 4, 11 |
| 2 | 3, 7 |
| 5 | 0, 3, 7, 11 |
| 6 | 4, 9, 11 |
| 8 | 0, 4, 11 |
| 3, 10 | 7, 11 |

Read words recursively, multiplying by $i$ when the leading factor anticommutes with the remaining product, so the result squares to identity. Exchange signs are unaffected. The table of left against right signs is the identity over $\mathbb F_2$. Distinct copies commute. Thus $6k$ commuting reflections have independent flips. Their nonempty joint spectrum contains all $2^{6k}$ sign strings, forcing dimension at least $64^k$. This argument uses only the spine, even if all other commutators are unrestricted.

## The Seven Central Flips Theorem

Centrality descends to every invariant block. Restrict the original labels to a nonzero irreducible subspace. The seed rows, the cross-copy commutations and the first square's forced anticommutation all descend. On this block central multiplicative commutators are scalars and hence signs. Apply the guarded theorem `seed_alternative` from `ObeliskV6.Analysis.Games.CalibratedBound` to each local seed. The quiet alternative would have every axis-zero anchor commuting with the whole copy. It fails because 16 is such an anchor and anticommutes with 4. Thus each copy is rich in the precise sense required by `AnchorExchange.active_flips`. Twisted products from different copies commute. The guarded spectral argument now supplies $7k$ independent flips, so the block alone costs at least $128^k$. This argument never uses a rank condition on a state, and makes no assumption of common exchange signs on distinct summands.

## Attainment and model boundaries

For original digit $x$ in slot $i$ place the cached device `spin64 x` or `pauli128 x` there and identity in the other slots. Their formulas in `SeedDevices.lean` are a signed transformed five-qubit Pauli word tensored with either the normalized spin or its two-qubit Pauli replacement. The original positive rows hold by `spin_law` and `pauli_law`. The signed wiring check in [Upper.lean](Upper.lean) verifies the exchange signs on every required corner pair for both choices. The pair 362 and 134 uses the first frame row. Different slots commute by tensor multiplication. Extend by the products in [Base.lean](Base.lean). This gives dimensions $64^k$ and $128^k$. In particular a dimension-minimizing unrestricted solution for $k>0$ cannot be central.

The formal predicates `AllCentral` and `AllPauli` range over `Listed`, which includes the original labels and every fresh cell. Each cell has a unique value once the corners are given. `listed_closure` proves that multiplicatively closed predicates pass to every output. `PW` is the group of products generated by the common tensor layout of signed Pauli tensors, with the reflection condition checked on every observable. `pw_sign` proves the sign law on these products, and `extendCentral` proves centrality on the entire list. The auxiliary witnesses are locally quantified because different gadgets never share fresh variables. No formal result depends on a Python answer.

## The One-Bit Context Repair Theorem

The distinction between product and joint context matters even when every parity bit is known. On two copies forget the single bit recording whether the 1,764 extra product identities also impose co-row commutation. With only the identities, reuse one set of local operators, giving exact central cost 128 by restriction and attainment. With the joint rows the cost is 16,384. The two supplied assignments already fail reuse for 1008 and 126 on the first two starting triples. Thus the parity-only record collides for the target central dimension on these two inputs. One bit is necessary and sufficient. Decode by selecting 128 or 16,384. The only allowed future query here is the same dimension query. [Probe.lean](Probe.lean) checks recovery for this two-value cost table. [The native probe](replay/bit.out) checks the abstract two-case repair. This control concerns only those two records. It gives no minimality result for the number of bridge equations.

## Kernel checks and replay

The combined theorem is [Poly.signed_lcs_dimension_gap](Probe.lean#L197). Its three `IsLeast` statements give necessity and attainment over positive finite dimensions. The theorem holds also for the empty system at zero copies. The generator accepts positive counts only. The formalization uses the indexed row families directly with a separate cardinality computation for their variable and equation slots. Encoding the text files and matching the literal tables to source are external exact checks.

| Lean file | checked content | saved output |
|---|---|---|
| [Base](Base.lean) | local wiring, square equations, forced sign | [log](Base.log) |
| [Bridge](Bridge.lean) | 42 indices, saturation, joint rows equivalent to cross-copy commutation | [log](Bridge.log) |
| [Upper](Upper.lean) | exact tensor matrices, wiring table, shapes built from single-qubit Paulis | [log](Upper.log) |
| [Lower](Lower.lean) | restriction to blocks, activation, central dimension | [log](Lower.log) |
| [Exact](Exact.lean) | arbitrary unitary lower bound via the six flips | [log](Exact.log) |
| [Probe](Probe.lean) | ordinary binary semantics, all cells, counts, three exact minima and recovery control | [log](Probe.log) |

The following commands are run here. Each invocation of [single.sh](single.sh) uses the shared read-only cache, Lean 4.36.0, `-j1 -DwarningAsError=true` and one local output. There is no Lake step. All 52 local theorem axiom reports use only subsets of `propext`, `Classical.choice` and `Quot.sound`. See [audit.txt](audit.txt). Earlier transient missing-cache diagnostics are preserved in `canon/missing-*.log`. The final check imports Obelisk and the guarded modules successfully.

```sh
bash single.sh Base
bash single.sh Bridge
bash single.sh Upper
bash single.sh Lower
bash single.sh Exact
bash single.sh Probe
python3 -B verify.py
python3 -B verify.py 5
python3 -B visualize.py
node view-test.js
shasum -a 256 -c SHA256SUMS
```

[verify.py](verify.py) generates the default four instances or any specified positive copy counts. It independently parses every output line and checks the local rows, complete Cartesian products of bridge rows, variable bounds, counts and raw SHA-256 hashes. [verify.txt](verify.txt) records the uncompressed hashes and negative control. Its first section explicitly replays the **old** signed witness. Use its final section for polynomial counts. The generator uses only the Python standard library. [SHA256SUMS](SHA256SUMS) covers the shipped source, receipts, compressed instances and supporting data. Local Lean object files are disposable and excluded. For comparisons across compressor versions use the uncompressed hashes in verify.txt.

The table comparison [match.txt](replay/match.txt) comes from the read-only v7 `research/v7/two-qubit-gap/check_core.py`. The replay copies of seed.json and signed.json are byte-identical to the original study. [verify.py from the prior study](replay/verify.py) and [its output](replay/actual.log) retain the earlier calibration checks for provenance only. [device_matrices.py](replay/device_matrices.py) and [matrix.log](replay/matrix.log) independently check the exact one-copy devices using NumPy. Their outputs match the saved reference files. The frozen native force, group-curvature and quantum-memory replay inputs and checked SHA-256 responses are under [replay](replay/). The canon and closed query outputs are under [canon](canon/). The changed regime uses explicit odd binary constraints and joint contexts. It makes no inference of signs from unsigned order data.

The interactive [dependency view](closure.html) is self-contained. [view-test.js](view-test.js) checks SVG label counts at every pass and the final dependency in a JavaScript runtime, with [saved output](view-test.txt). The plot coordinates are diagnostic only.
