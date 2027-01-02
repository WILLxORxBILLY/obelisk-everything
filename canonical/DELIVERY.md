# One guarded return

[Native case bank](fixture/guarded.obl) · [Receiver and controls](tools/guarded.py) · [Lean lemmas](fixture/Guarded.lean) · [Binding criterion](registry/THEOREMS.md#u42) · [Physical question](registry/THEOREMS.md#u51)

Run `python3 -I canonical/tools/boot.py` from the repository root with the [bootstrap prerequisites](BOOT.md). To replay the abstract guard lemmas separately, run `lean -DwarningAsError=true canonical/fixture/Guarded.lean` under Lean 4.36.0 with Std. The five axiom reports use at most propext and Quot.sound.

## Which bit must survive?

Offer p0 on the eight J8 grades spanned by p0, p1 and p2. Its comparison h is x₁ XOR x₂. The paid comparison b against p1 reads x₀. A hit flips x₀, so the post-turn comparison is h XOR b. The requested write is h AND (h XOR b). A miss costs one comparison and produces no write. A hit costs two and the delivered bit is the complement of b. Grades 2 and 3 have the same hit with opposite requested writes. No strategy using only that hit can decide both. One retained bit repairs this and one change node suffices.

For initial grade 2 the following traces are actual rows in the native model.

| Receiver slot | Grade before | Hit | Paid bit | Grade after | Written bit |
|---:|---:|---:|---:|---:|---:|
| 0 | 2 | 1 | 0 | 3 | 1 |
| 1 | 3 | 1 | 1 | 2 | 0 |
| 2 | 2 | 1 | 0 | 3 | 1 |

The current write alone merges 0 and 3 although their successors disagree. Compilation gives class labels 0,0,1,2,1,2,0,0 and transition 0,2,1. Independent checks compare current and successor answers on all 64 pairs. The turn is an involution, so those two answers also determine every later answer.

## Where the guard comes from

The native compiler supplies the numerical continuation. A separate serial receiver owns a monotone slot counter and one pending record. It holds the pre-turn evidence across the action and accepts a delivery only if that record and the receiver's current grade agree. Consumption clears the pending record before a new offer. The Lean lemmas prove uniqueness, single consumption and exclusion of an old record under monotonicity. The replay covers all eight starts for three slots, reverses all eight native judgments, changes each record field separately, attempts overlapping offers and retries consumed records. On slot 2 even the numerical payload of slot 0 agrees. Only the retained slot distinguishes it.

This guard assumes a unique receiver name, exact comparisons, trusted state and atomic serial updates. It rejects old records under those assumptions. An exact copy with all current fields is indistinguishable. The meter counts logical comparisons and ignores storage, scheduling and physical readout cost. No physical error rate was measured. To transfer the result to a device, the receiver would have to exclude a reassignment preserving the whole accepted view while changing the event, and price the reliability of that exclusion.

## Can the comparison itself certify issuance?

[U52 and U53](registry/THEOREMS.md#u52) distinguish a pass on future reuse from evidence that an action was issued. In the idle/enacted bank the original and current profiles agree on a fixed point. Worlds 0 and 1 have identical comparison records and opposite issuance bits. In contrast, displacement detects an enacted hit. Unknown issuance can also change the later answer, as worlds 4 and 5 show. The seven banks replayed 51 judgments and 51 single reversals. The generated receipt differs only in the Python patch version, 3.12.14 here and 3.12.3 upstream.

The receiver above supplies slot ownership as an independent premise. Dropping that premise leaves exactly the ambiguity of two numerically identical returns. Never use profile-based compilation on duplicate worlds to decide which duplicate occurred.

## Does the meter watch the same path?

[Master XII](registry/THEOREMS.md#u54) gives the words (1,14,243,252) and (53,58,199,200). Even the complete signed gates agree in both charts. In the integral E representation the products have opposite signs. The [4,480 certificates](registry/THEOREMS.md#u55) were checked individually for signed gate equality, opposite integral lifts, cube, action, charge and permutation. This check uses the supplied table. The search that found the words was not repeated. The [interior intervention](registry/THEOREMS.md#u56) uses two pulses about 4 after the first actor for the shortest pair. The replay regenerated the meter routes and arbitrary-input correction for that pair. A separate diagnostic arm can respond correctly while the production arm follows another path.

The bootstrap tests this ambiguity on the four hot J8 starts. Apply the raw turn once or three times under the same offer. The grade and the accepted write agree. With total slack two, a three-state cycle attached to every turn ends in states 1 and 0 respectively. A cycle attached to the single grant ends in state 1 in both histories. The [count test](tools/guarded.py) enumerates slack from 0 through 32 and periods from 1 through 33, including a substituted diagnostic and a current exact copy.

| Inference | Additional assumptions | Remaining ambiguity |
|---|---|---|
| [One delivery per window](registry/THEOREMS.md#u58) | n independent mutually silent displacements from a common probe, at most n fixed profiles, total at most n+1, correct aggregate parity | At n+2 a triple passes. A profile need not be a unique body. |
| [Moving actors](registry/THEOREMS.md#u60) | Honest changes feasible, independent menus, m+1 turns at most, all permitted actors hot at both endpoints | Cold insertions are invisible if either test is dropped. |
| [Bounded counter](registry/THEOREMS.md#u59) | Honest singleton parities and a permutation coupled once per delivery | A cycle first repeats after its period. Unbounded even detours defeat every finite period. |
| [Unique paired inventory](registry/THEOREMS.md#c108) | Saturated paired basis with at most n+7 turns | Counts can still differ by two. The first alternative inventory needs four axes and eight extra turns. |

The [lab](registry/THEOREMS.md#x68) reproduces 76 source pins, the split and menu enumerations, interactive atlas and two plates, 34 native judgments, two rejected mutations and eight axiom reports. Lean 4.36.0 generated the same reports as the archived 4.24.0 run. The [earlier record model](registry/THEOREMS.md#u61) also compiled in Lean 4.15.0 and 4.36.0. Deduplication is a choice of update rule.

The missing physical link is a justified correspondence between one slot, the path probed inside the word, and the source events that advance the counter. A test of that link must independently observe path substitution and triple delivery and bound the chance of accepting either.
