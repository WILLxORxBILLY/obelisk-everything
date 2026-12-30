# Three thresholds behind one prefix record

[Native program](Nested.obl) · [Exact fixtures](fixtures.json) · [Native output](Nested.json) · [Proof reports](Nested.lean.log) · [Replay log](verify.log)

## 1. Two independent guards

The ordered variable list for each input is $x,s,u$. The prefix contains only $x$. Reuse the two [guard fixtures](../../witness/controls.json) from [the preceding construction](../../witness/Guard.lean). Each is

$$
B_a=(x)\land(\neg s\lor u)\land(\neg s\lor [u=a]),\qquad a\in\{0,1\}.
$$

Each base has 33 bits, three clauses and five literals in the [explicit format](../../atlas/scale/README.md). Appending either switch unit gives 39 bits. The fixed pair payload therefore occupies 66 or 78 bits. A list header for length two adds three bits. In particular all three cases below have identical framing. The sign of the last literal of each base carries $a$.

The two base witnesses 100 and 101 always exist. At $s=1$ only 111 is possible, and only for $a=1$. Thus the first bit remains 1 on every feasible branch. The other branches are infeasible, marked by a dash in the table and by JSON null. Use $t$ for the number of successful switch commitments.

| $t$ | Pair tags | Old labels | Labels after $s=1$ | Independent witness tuples before / after | Sound omitted ranks | Binary choice | Cyclic choice |
|---:|---|---|---|---|---|---:|---:|
| 0 | 00 | 11 | – – | 4 / 0 | 1, 2 | 1 | 1 |
| 1 | 10 | 11 | 1 – | 6 / 0 | 0, 2 | 0 | 2 |
| 2 | 11 | 11 | 1 1 | 9 / 1 | 0, 1 | 0 | 0 |

## 2. Failed restrictions and omissions

All promised answers agree. A completion of the reply contract that returns 1 on failure as well gives record 11 in all three cases. A common omission cannot be sound, since every rank is realized there. Even a multivalued verifier depending only on this record would have to accept a nonempty set of exclusions disjoint from all three ranks, which is impossible. This is a counterexample to inferring survival from guaranteed prefix labels alone.

The extra information needed here is small. On these fixtures the binary choice excludes rank 1 if the first tag is zero and rank 0 otherwise. It is a single affine wire. Its record 0 still hides both ranks 1 and 2. The cyclic choice uses three one-hot wires in order $a_2,1\oplus a_1,a_1\oplus a_2$. Each is free from the supplied signs and exactly one is high on each of the three rows. Each selected rank differs from the actual rank. These are sound exclusions for a finite syntactic family. The table provides no uniform certificate for arbitrary guarded predicates.

## 3. What the replay checks

Each of the three rank blocks in the native program contains eight $x,s,u$ probes. The two sets of membership indicators share the same probe indices to compare their truth tables. For the independent witness counts, the verifier takes Cartesian products of the two separate model sets and never equates their suffixes. The program evaluates the base as $x((1\oplus s)\oplus sua)$, equivalent to the three clauses since the two inner terms are disjoint. It checks each enabled restriction, two infeasible controls, the assignment probes at 100 and 111, six coverage counterexamples, one coverage proof, and the two affine choices. In particular `failA` tests the first committed formula at rank zero and `failB` the second at rank one. Both give the native status `infeasible`.

[verify.py](verify.py) recomputes the six literal lists and their binary encodings, compares them to the earlier exact data, enumerates the eight possible assignments per input and checks the native columns. The projected assignment counts and the set intersection argument use the exported table. Native Lean certification checks the finite judgments. General complexity assertions are outside this replay.

Run with Python 3.12, Lean 4.36.0, [the pinned interpreter and dictionary](../../../native/README.md#reproduction-and-limits) and [the independent replacement dependency](../../../standard/README.md#unedited-native-certificates) on `LEAN_PATH`.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

All 44 judgments passed. Each single reversal returned exit 2 with exactly one failed judgment at the reversed index. The isolated dictionary pass encounters the documented missing `StandardComplexity` import, checks that exact error and replays the [filtered certificate](Nested.cert.lean) after omitting just the unused import. The second pass checks the [unedited export](Nested.raw.lean) against the independent replacement dependency. The proof payloads and reports agree. The command above exited zero.
