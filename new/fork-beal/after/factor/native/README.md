# 09 · Eliminate a product and lift a witness

[Native program](Stages.obl) · [Native judgments](Stages.json) · [Circuit, CNF, witnesses and counts](fixtures.json) · [Lean proofs](Sections.lean) · [Replay](verify.py) · [Log](verify.log)

## 1. Disclosed circuit

In the sixteen ordered cases $xyzt$, form $p=xy$, $q=pz$ and $e=q\oplus t$. Use $e$ as both enable and payload. Exactly eight seeds enable. Each successful seed certifies 1 on the common-bit promise. Fixing $t=0$ leaves only one of eight triples enabled. A failed density test on this restriction would give no answer. The existence of the triple 111 follows by the actual product equations.

Under the [explicit format](../../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) there are five AND and four NOT gates. The last seven gates implement XOR as $\neg(qt)\land\neg(\neg q\land\neg t)$. The encoded circuit occupies 91 bits. Its tagged CNF has 16 variables, 28 clauses and 403 bits. In [fixtures.json](fixtures.json), source lists the gate operations and outputs using zero-based indices, the raw bit strings, the clauses as variable-value pairs and every satisfying assignment. The tagged variable order is prefix, four inputs, constants 0 and 1, nine gate outputs. All 65,536 assignments were checked against the clauses and the eight models were compared to gate evaluation.

The [original shared bank](../../../Algorithm.lean#L13-L24) gives a different cost for **forming** $e$. With constant 1 and arbitrary free XOR available, `change` produces $p$, then $q$, for two paid products. The one-product test for $q$ on $xyz$ fails. Any single-product realization of $e$ on $xyzt$ would restrict at $t=0$ to one for $q$, so two is minimal. At that restriction a circuit with at most one product is affine plus the product of two affine forms, setting one factor zero if the product is unused. In [Sections.lean](Sections.lean) `noOne` excludes every such form by summing the face modulo two. Access to $p$ and $z$ already covers $q$, but explicitly forming $q$ from that bank still costs one.

## 2. What a record licenses

The [pinned dictionary](../../../native/modules.txt) at `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d` uses [otherBit and changeBit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L29-L32) for XOR and AND. [evalForce](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L410-L465) distinguishes an empty fibre, a unique false or true answer, and both answers. [evalCovers](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean#L518-L550) tests whether equal records give equal target values. Its collision witnesses refer to ordered case indices.

| Record $pq$ on enabled seeds | Multiplicity | Force on $x$ | Constructed seed |
|---|---:|---|---|
| 00 | 6 | Free | 0001 |
| 01 | 0 | Infeasible | None |
| 10 | 1 | True | 1101 |
| 11 | 1 | True | 1110 |

For every attainable record take $(x',y',z',t')=(p,p,q,1\oplus q)$. Its two products are $p$ and $pq=q$. Its enable is 1. These assigned seed coordinates are affine in the supplied record. Completing all gate wires still uses the disclosed circuit, and obtaining the record itself is a separate task. The representative preserves $p,q$ and, on enabled inputs, $t$. The two enabled seeds 0001 and 1001 have identical records but disagree on $x$, so no function of the record can recover that historical bit. The representative need not be that original seed. The Lean lemmas `sectionAt`, `supported` and `noHistory` formalize all three assertions. They do not treat a contradictory port as an available input.

For unrestricted continuation $K$ of the product alone, $\exists x,y.\ K(xy)$ is equivalent to $\exists p.\ K(p)$ by taking $x=y=p$. For a natural-valued continuation, summing over all $x,y$ gives $3K(0)+K(1)$. Lean checks both in `dropPair` and `countPair`. Other constraints involving $x$ or $y$ would violate that local scope unless separately carried across the boundary.

## 3. When a port is shared

Add the read $r=yz$ for this test. The local left counts indexed by $(p,y)$ and right counts by $(y,r)$ are
$$
 L=\begin{pmatrix}2&1\\0&1\end{pmatrix},\qquad
 R=\begin{pmatrix}2&0\\1&1\end{pmatrix}.
$$
The true joint count at $(p,r)$ equals $(LR)_{p,r}$ because assignments to $x$ and $z$ are independent **conditional on the same $y$**, and $t$ has a unique enabling value for every triple. In Lean, `join` proves the existential form for arbitrary sorts. The natural-number weighted form for a binary separator is `countJoin`.
$$
 LR=\begin{pmatrix}5&1\\1&1\end{pmatrix},\qquad
 (L\mathbf 1)(\mathbf 1^\top R)=\begin{pmatrix}9&3\\3&1\end{pmatrix}.
$$
The latter counts two copies of $y$. Even normalization changes the answer, for example $5/8$ versus $9/16$ at 00. For a failure of **support**, impose $p=1$ on the left and $(z,r)=(1,0)$ on the right. The first forces $y=1$ and the second forces $y=0$. Both hold locally somewhere. The native joint test `collision` is infeasible. No fallback answer or witness is introduced.

## 4. Replay and limits

Run here with Python 3.12, Lean 4.36.0, the [pinned CLI and dictionary](../../../native/README.md#reproduction-and-limits) and [StandardReplay](../../../standard/README.md#unedited-native-certificates) with its Mathlib dependencies on the enclosing Lean path.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

The replay adapts [Report 08](../../propose/native/verify.py) and the [common driver](../../../native/replay.py). The positive run returns 0. Each of 49 individual reversals returns 2 at precisely the changed judgment. There are 29 Force, ten coverage and ten build judgments. In the isolated dictionary the unused StandardComplexity import is missing, giving certify exit 2. The replay checks the [export omitting only that import](Stages.cert.lean), then the [unedited export](Stages.raw.lean) using the independent replacement. Both give the same [49 dependency reports](Stages.lean.log). [Eleven handwritten dependency reports](Sections.lean.log) use only standard Lean dependencies or none. This is a finite check of the syntax and native results, with the indicated general lemmas. No broader efficient factorization, interpretation of failed exclusion calls or class separation follows.
