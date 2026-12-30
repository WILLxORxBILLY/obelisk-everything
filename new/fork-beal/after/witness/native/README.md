# What one unit clause can change

[Native source](Witness.obl) · [CNFs and bit strings](fixtures.json) · [Native payload](Witness.json) · [Raw export](Witness.raw.lean) · [Verification log](verify.log)

## 1. The promise under compatible and incompatible choices

Take variables $x,z,t$ in that order. Only $x$ is in the prefix. For both $b=0,1$ use

$$
F_b=(x=b)\land(\neg z\lor t)\land(z\lor\neg t).
$$

The following values refer to assignments of this **one formula**. Each positive count here has only the prefix $x=b$. The positive weights for $z=0,1$ are $2,3$ respectively, and the signed weights are $1,-1$.

| Column | Appended units | Bits | Suffixes at $x=b$ | Count | Parity | Positive mass | Signed mass | Exists |
|---|---|---:|---|---:|---:|---:|---:|---|
| $F_b$ | none | 33 | 00, 11 | 2 | 0 | 5 | 0 | yes |
| $Z_b$ | $z=0$ | 39 | 00 | 1 | 1 | 2 | 1 | yes |
| $T_b$ | $t=1$ | 39 | 11 | 1 | 1 | 3 | −1 | yes |
| $D_b$ | $z=0$, $t=1$ | 45 | none | 0 | 0 | 0 | 0 | no |

Each individual choice preserves the forced prefix. Even though the two units refer to different variables, **their combination destroys the promise**. At $x\ne b$ all four supports are empty. Ordinary parity and signed mass both vanish on a nonempty support and on an empty support. Strictly positive weights avoid cancellation. Equal counts in the middle rows have different positive mass.

The [atlas encoding](../../atlas/scale/README.md) gives 9 header bits for each formula. The three initial clause lengths take 9 bits and the five literals take 15 bits. A new unit costs 3 bits for its length and 3 bits for its literal. The gamma code of the clause count plus one stays at 5 bits throughout these examples. The verifier checks exact round trips. A literal in the JSON is a pair of a zero-based variable index and its satisfying value.

## 2. Sharp shared cost for the eight membership columns

The raw inputs are the assignment bits $x,z,t$ on all eight rows. The targets are the eight membership indicators in the table, two per row for the two $b$ values. Parsing an input formula and obtaining a witness lie outside this calculation.

Write $e=1\oplus z\oplus t$. Obtain $F_1=xe$ with one paid change. Then $F_0=e\oplus F_1$ is free. Two more products give $Z_1=F_1(1\oplus z)$ and $Z_0=e(1\oplus z)\oplus Z_1$. Both $T_b=F_b\oplus Z_b$ are free. Both $D_b$ are zero. The native build steps check this budget, permitting reuse of intermediate results.

For necessity, the truth columns $1,x,z,t$ have binary rank four. Adjoining both $F$ columns gives rank five. Adjoining all eight membership indicators gives rank seven, as the [verifier](verify.py) checks by enumerating the binary spans. Each paid change adds at most one dimension even if its factors mix all previous products. Thus the exact cost of emitting the base pair is one, and the exact cost of emitting all eight wires is three.

A free decoder changes the conclusion. The base pair has three distinct output patterns, so it needs at least two bits. Exposing $x,e$ suffices at zero paid cost. All eight targets together have five patterns, so they require at least three bits. Exposing $x,z,t$ suffices at zero paid cost. These counts use the [shared bank and coverage convention](../../../ALGORITHM.md). They concern finite membership columns only.

## 3. What the checks establish

The interpreter uses the eight assignment cases in lexicographic order. For each base column the last native tests substitute the four fixed suffixes and compare their XOR with their disjunction. The mixed suffixes always fail, leaving two possible contributions. Thus their disjunction equals the four-term XOR plus the product of the 00 and 11 contributions over the binary field. The resulting existence and parity columns are functions of the proposed prefix $x$. The native collisions refute determination of existence by parity. The verifier independently checks every substitution against the literal lists and tallies all models, weights, ranks and decoder partitions.

The archived interpreter reads Boolean cases. Its Lean export checks finite judgments, including the explicit affine obstructions at zero budget. The rank lower bound and composition of successful build steps are written arguments supported by exact integer checks. There is no run-time or uniform recovery conclusion here.

## 4. Reproduction

The tested environment uses Python 3.12.14, Lean 4.36.0 on PATH, the [pinned binary and dictionary](../../../native/README.md#reproduction-and-limits) and the [independently rebuilt missing dependency](../../../standard/README.md#unedited-native-certificates) on LEAN_PATH. From this directory run

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

The [verifier](verify.py) reuses [replay.py](../../../native/replay.py) and follows the earlier [two-pass check](../../atlas/native/verify.py). The first pass runs the program, reverses all 41 judgments one at a time, and expects each reversal to fail only at its changed index. Dictionary-only certification exits 2 for the missing StandardComplexity import. The [filtered certificate](Witness.cert.lean) omits just that unused import. Its Lean run exits 0. With the independent replacement dependency the second pass checks the unedited [raw export](Witness.raw.lean), exits 0 and gives the identical [41 dependency reports](Witness.lean.log). The command above exited 0. The optional `--record` flag regenerates the evidence.
