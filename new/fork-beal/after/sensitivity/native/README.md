# Three visible signs with identical negative model sets

[Program](Mask.obl) · [Native output](Mask.json) · [Literal lists, encodings and models](fixtures.json) · [Replay](verify.py) · [Log](verify.log)

## 1. Two ordered formulas

For a plain CNF $F$, use the [existing guard](../../witness/Guard.lean)
$$
B(F)=(x)\wedge\bigwedge_{D\in F}(\neg s\vee D).
$$
The single prefix variable is $x$. A commitment appends $(s)$. Set
$$
G_d=(w)\wedge[w=d],\qquad
F_{d,a,b,c}=G_d\wedge(z)\wedge([z=a]\vee[z=b]\vee[z=c]).
$$
A is $B(G_d)$ in order $x,s,w$. B is $B(F_{d,a,b,c})$ in order $x,s,w,z$. These are independent copies with separate assignment spaces. All occurrences in the last disjunction remain present, in the indicated order, even at repeated signs. For $s=0$ every assignment with $x=1$ works. For $s=1$ only 111 in A and 1111 in B can work. The first needs $d=1$ and the second also needs $a\vee b\vee c=1$.

| $d$ | $abc$ | Base counts A, B | Committed counts A, B | Independent pairs before / after | Survival | Rank |
|---|---|---|---|---|---|---|
| 0 | all eight | 2, 4 | 0, 0 | 8 / 0 | 00 | 0 |
| 1 | 000 | 3, 4 | 1, 0 | 12 / 0 | 10 | 1 |
| 1 | all other words | 3, 5 | 1, 1 | 15 / 1 | 11 | 2 |

Every nonempty formula has prefix 1. JSON null records the absence of a promised bit. At $d=0$ all eight sign words have the very same base model sets, namely 100 and 101 for A, and 1000, 1001, 1010 and 1011 for B. Both committed sets are empty. The same base label pair 11 persists at $d=1$ even as the model sets change.

In the [gamma encoding](../../atlas/scale/README.md) each variable index takes two bits in both layouts. A has three clauses of lengths 1, 2, 2. B has five of lengths 1, 2, 2, 2, 4. Each commitment adds a six-bit unit and leaves the header length unchanged. This gives 33 and 61 bits before, then 39 and 67 bits after commitment. Adding the three-bit pair header gives **97 and 109 bits**. At fixed $d$, the three varying signs in B occupy offsets 54, 57, 60 from zero in either layout. The program [round-trips](../../witness/scale/scale.py) every serialization and cross-checks A against the [older guard data](../../bridge/native/fixtures.json).

## 2. Native checks and shared cost

There are 16 sign cases and 24 assignment probes per case. The program evaluates A by $x((1\oplus s)\oplus swd)$ and B by multiplying that indicator by $(1\oplus s)\oplus sz(a\vee b\vee c)$. The two summands at each switch are disjoint. The verifier independently evaluates the original clauses against all assignments and compares the native indicators. Committed membership keeps exactly the probes with $s=1$.

Only A111 and B1111 vary. Even the two varying columns together fail to determine the sign disjunction. On these layouts no two signs determine it either. The three native one-step builds witness the successive products $(1+a)(1+b)$, its product with $(1+c)$ followed by a free complement, and multiplication of the resulting disjunction by $d$. Here $+$ denotes XOR. A one-product build of the disjunction from the signs is refuted. On the full sign cubes the disjunction and the B1111 wire have seven ones each, hence degree three and four on three and four inputs respectively. The [shared degree bound](../../../GATES.md) proves exact paid costs two for the disjunction and three for the joint pair of wires consisting of the disjunction and B1111. With zero paid products and free decoding, the disjunction needs affine width three on the three-sign cube. Its unique zero rules out any nonzero translation period, whereas any narrower linear part has nontrivial kernel.

These costs apply to the specified wires on fixed layouts. Neither model-set equality nor these costs say which omissions a general verifier certifies on the fixtures. There is no complexity-class conclusion from this finite replay.

## 3. Replay and limitations

Use Python 3.12, Lean 4.36.0, the [pinned CLI and dictionary](../../../native/README.md#reproduction-and-limits) and the [independent replacement dependency](../../../standard/README.md#unedited-native-certificates) on the enclosing Lean path. Run here with the isolated dictionary directory supplied to the verifier.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

All 44 judgments passed, consisting of 35 force, 5 coverage and 4 build judgments. All 44 individual reversals returned exit 2 at the altered index only. The isolated dictionary run checks the archived missing StandardComplexity diagnostic and replays the [certificate without that unused import](Mask.cert.lean). The [unedited certificate](Mask.raw.lean) passes with the independent replacement. The [44 reports](Mask.lean.log) use only standard Lean axioms. The [prior replay protocol](../../bridge/native/verify.py) is reused here. The declarations check concrete exported tables, with the correspondence to the CNFs independently checked by Python.
