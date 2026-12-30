# Report 07 · Seed movement on disclosed circuits

[Native source](Replace.obl) · [Native output](Replace.json) · [Exact inputs, paths and models](fixtures.json) · [Lean proof](Move.lean) · [Replay](verify.py) · [Log](verify.log)

## 1. What these experiments test

The cases enumerate the eight three-bit words $abc$ in order. Each source has one enable and one payload, both equal to the indicated parity. Four of eight words enable in each experiment. Every success returns answer 1. A seed certificate for this bit can be checked directly by evaluating the disclosed circuit. A failed trial emits blank, represented by `null` in the path tables. The answer is valid relative to the promised common payload. A single successful trial alone cannot certify that promise.

The [serialization](../../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) uses gamma headers, explicit input references, AND and NOT gates, and a tagged one-prefix CNF. An XOR is implemented as $\neg(x\land y)\land\neg(\neg x\land\neg y)$, costing three ANDs and four NOTs. The slack seed remains declared. The checker verifies a complete model for each enabled seed, both possible prefixes at all seeds and every individual nonseed flip of a valid model. Gate equivalences prove uniqueness of the wire extension. This small experiment uses no complexity assumption.

| Enable and payload | Circuit bits | AND | NOT | CNF bits | Variables | Clauses | Successful seeds |
|---|---:|---:|---:|---:|---:|---:|---|
| $a\oplus b$ | 73 | 3 | 4 | 309 | 13 | 22 | 010, 011, 100, 101 |
| $a\oplus b\oplus c$ | 144 | 6 | 8 | 636 | 20 | 39 | 001, 010, 100, 111 |

## 2. Greedy descent can keep unnecessary history

For the first source a move is allowed here only between enabled words. Flipping either of the first two coordinates alone disables every success. The local rule that clears any 1 that can be cleared while keeping the word enabled has two minima, 010 and 100. Clearing $c$ then toggling both $a,b$ when $a=1$ yields 010 from every success. Alternatively one can directly return the constant valid certificate 010 on every tape because this particular source is known. These are explicit procedures on this family. No general procedure is assumed.

| Input | Clear $c$ | After pair repair | Alternative sampler |
|---|---|---|---|
| 010 | 010 | 010 | 010 |
| 011 | 010 | 010 | 010 |
| 100 | 100 | 010 | 010 |
| 101 | 100 | 010 | 100 |

The alternative returns $(t,1\oplus t,0)$ on enabled tapes for $t=ac$. It emits two valid certificates even though one predominates. Using the alternative certificate itself as the payload would violate a single-word promise. Its first coordinate varies, whereas the verified answer is constant. The [bounded-output filter](../../glue/FILTERS.md) can use this kind of small support. No conclusion about tails of unbounded support follows here.

The [Obelisk build model](../../../ALGORITHM.md) counts shared Boolean products after giving the raw input bits and constant 1. The parity, complements, greedy result and pair repair are affine. In particular the repair is $(a\oplus a,b\oplus a,c\oplus c)$ and costs zero paid products. The marker `stuck` for a live minimum and the alternative bit `tail` each take exactly one paid product from the indicated raw bank. Marking the rare enabled output via `rare` takes one further product from `ok,tail`. These are separate build judgments for the stated banks. The costs of recognizing a source from arbitrary syntax, checking an external certificate and decoding a record are distinct. The control `failed` joins enable with enable after flipping $a$. Its empty fibre produces an infeasible Force result. No guessed answer or fallback is assigned.

## 3. One-flip obstruction at every length

For the second source, no enabled word has any enabled one-bit neighbor. The native two-step repair toggles $(a,c)$ if $a=1$ then $(b,c)$ if $b=1$. Both intermediate and final states are enabled and every final word is 001. Disabled input rows are excluded from this path experiment.

For arbitrary length $\ell\ge1$, use odd parity as enable and payload. It is realizable by a chain of $\ell-1$ XORs. Exactly half the seeds enable since each prefix has exactly one completing bit. [Move.lean](Move.lean) proves that **every** path between enabled words with consecutive distance at most one stays at its starting word, regardless of the algorithm's knowledge of circuit syntax. Allowing consecutive distance two suffices to route any enabled seed to $0^{\ell-1}1$ in $\ell-1$ steps counting stutters. The proof appends a parity-completing bit and clears prefix bits one by one, flipping the last bit with every cleared 1.

Consequently, if a sampler starts with a uniform seed, may abort, and on success must emit the final seed of an enabled one-flip path from that start, then $p$ distinct output seeds permit success fraction at most $p/2^\ell$. Extra private bits cannot increase the fraction of possible starting seeds. The same bound applies if each output decodes to one such final seed. At inverse-polynomial success this is exponential in the seed length, whose circuit description takes $O(\ell\log(\ell+2))$ bits. With polynomially many uniform starts the union bound introduces their number as a factor. These restrictions are hypotheses of this obstruction. Returning the known target directly violates none of the original unrestricted sampler conditions.

## 4. Reproduction

The script reuses [the reviewed replay class](../../../native/replay.py) and the [prior native certificate procedure](../../glue/native/README.md#4-replay). Use Python 3.12, Lean 4.36.0, the [pinned CLI and dictionary](../../../native/README.md#reproduction-and-limits), and the [independent replacement import](../../../standard/README.md#unedited-native-certificates) with its Mathlib dependencies on the enclosing Lean path. Run from this directory.

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

The expected counts are 34 Force, 16 build and 10 coverage judgments. Each individual reversal returns code 2 only on the changed judgment. The isolated dictionary first reproduces the missing `StandardComplexity` diagnostic. The [edited export](Replace.cert.lean) omits only that unused import. With the independent replacement the [raw export](Replace.raw.lean) also compiles directly. The checks compare both payloads and the [60 dependency reports](Replace.lean.log). The [10 handwritten reports](Move.lean.log) cover distances, parity, immobility and routing. Only ordinary Lean dependencies are used. The uniform counting bound and the connection between native columns and the disclosed circuits are separately justified above and by the Python enumeration.
