# Four variable-index bits behind one guarded disjunction

[Obelisk program](Index.obl) · [Native evidence](Index.json) · [Exact clauses, words and translations](fixtures.json) · [Replay](verify.py) · [Log](verify.log)

## 1. The guarded formulas

Use independent copies of the [guard](../../witness/Guard.lean)
$B(F)=(x)\land\bigwedge_{D\in F}(\neg s\lor D)$ with prefix $x$. A commitment appends $(s)$. Take

$$
G_e=(w)\land[w=e],\qquad
F_{e,a,b}=G_e\land(\neg z_0)\land(z_1)\land(z_2)\land(z_3)\land(z_a\lor z_b).
$$

A is $B(G_e)$ in order $x,s,w$. B is $B(F_{e,a,b})$ in order $x,s,w,h,z_0,z_1,z_2,z_3$. The declared variable $h$ is unused. The two indices $a,b$ range independently from 0 to 3. The ordered clause keeps both occurrences even if $a=b$. Let $u$ denote their four low bits, in order from the high bit of $a$ through the low bit of $b$. The syntax bit `live` is $[u\ne 0000]$.

Every base has only prefix 1. With $s=0$, A accepts 100 and 101, and B accepts all 64 assignments starting with 10. With $s=1$, A accepts 111 exactly when $e=1$. B then also requires $z=0111$ and $u\ne 0000$. Its two possible committed witnesses are 11100111 and 11110111. At $e=0$, all 16 layouts have identical base model sets. All their committed model sets are empty. The base pair of prefix labels is 11 throughout. A failed commitment has no label, represented by JSON null.

| $e$ | $u$ | Base counts A, B | Committed counts A, B | Independent pairs before / after | Survival | Rank |
|---|---|---|---|---|---|---|
| 0 | all | 2, 64 | 0, 0 | 128 / 0 | 00 | 0 |
| 1 | 0000 | 3, 64 | 1, 0 | 192 / 0 | 10 | 1 |
| 1 | other 15 | 3, 66 | 1, 2 | 198 / 2 | 11 | 2 |

Here rank is the number of surviving commitments. Every committed joint witness count has even parity, including the 15 cases with positive support. The assignment test for either fixed B witness, viewed as a Boolean function of $(e,u)$, has **odd** support size 15. These two parity calculations sum over different domains.

## 2. Bit accounting

The [encoder and decoder](../../witness/scale/scale.py) use $g(t)=2\lfloor\log_2 t\rfloor+1$ bits for the gamma code of $t$. The header of a guarded CNF with $v$ variables and $C$ clauses costs $g(v)+g(1)+g(C+1)$ bits. A clause of length $l$ costs $g(l+1)+l(1+\lceil\log_2 v\rceil)$. Each occurrence stores its zero-based variable index followed by the sign.

| Component | Variables | Clauses, literals | Header | Clause bits | Total base | Total committed |
|---|---|---|---|---|---|---|
| A | 3 | 3, 5 | 9 | $6+2\cdot9$ | 33 | 39 |
| B | 8 | 8, 16 | 15 | $7+6\cdot11+17$ | 105 | 112 |

The extra unit preserves header lengths. The $g(2)=3$ bit list frame gives **141 bits before and 154 after**. At fixed $e$, the only varying B positions are offsets 98, 99, 102, 103 from zero, unchanged by commitment. The selected indices have fixed high bit 1 and both signs are positive. The verifier round-trips all encodings and compares A to the [previous guard fixtures](../../bridge/native/fixtures.json).

## 3. Finite cost and scope

In this section $s$ counts paid products and $w$ denotes exposed width. The matrix in `translation` has entry $1-\mathrm{live}(i\oplus j)$ in row $i$, column $j$, indexed from 0 through 15. It is the identity over the binary field. The [translation bound](../../sensitivity/SignCost.lean) therefore requires $s+w\ge4$ with $w\ge1$ for any $w$ exposed bits computed with $s$ shared products from this raw layout and freely decoded to the corner or its complement. Indeed all raw bits are constants or the four coordinates at fixed $e$. The direct costs below attain equality.

| Width | Paid products | Exposed wires for free decoding |
|---|---|---|
| 4 | 0 | Four raw bits |
| 3 | 1 | $[a=0]$ and the two bits of $b$ |
| 2 | 2 | $[a=0],[b=0]$ |
| 1 | 3 | $1\oplus[a=0][b=0]$ |

The [degree bound](../../../GATES.md) applied to the two wire supports on four and five bits gives costs at least 3 for the syntax wire and 4 for the committed B witness wire. Each has odd support on its own full input cube, so its degree equals the cube dimension. Computing the first wire as above and multiplying by $e$ also computes both jointly for 4. These are costs for specific outputs. The rank 2 omission at the corner and rank 1 omission elsewhere are locally sound on the table, as seen directly from the three survival ranks. There is no assertion that a general verifier must choose those outputs on this finite instance. The [prior argument](../../sensitivity/FIBRE.md) distinguishes a fixed certificate at a selected corner from pairwise discrimination of all syntactic variants.

## 4. Reproduction

The native program uses nine membership columns. A splits by the prefixes 0, 10, 110, 111. B splits the last class further according to whether the four pinned variables equal 0111. The Python verifier independently evaluates every literal list, expanding those columns over all $32(8+256)$ assignments before and after commitment. It checks the 16 translated corner columns on both slices. Native coverage checks include the failure of the two varying membership columns to determine the syntax wire. The build checks test each of four individual products from the indicated banks and refute one product from the three-wire intermediate bank. The general lower bounds above are deductions from the cited theorems.

Use Python 3.12, Lean 4.36.0, the [pinned CLI and dictionary](../../../native/README.md#reproduction-and-limits) and the [replacement import](../../../standard/README.md#unedited-native-certificates) on the enclosing Lean path. From this directory run

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

All 49 judgments passed, comprising 36 force, 8 coverage and 5 build judgments. Each individual reversal returned exit 2 at the altered index only. Following the [earlier replay protocol](../../sensitivity/native/verify.py), the isolated dictionary run confirms the missing StandardComplexity diagnostic and checks the [certificate omitting that unused import](Index.cert.lean). With the independent replacement the [unedited export](Index.raw.lean) passes. The [49 dependency reports](Index.lean.log) involve only standard Lean axioms or none. Lean checks the concrete exported judgments. Python checks the correspondence to the encoded CNFs.
