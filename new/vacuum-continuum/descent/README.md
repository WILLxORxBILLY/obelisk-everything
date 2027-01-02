# Vacuum, Thermodynamics and Continuum · VI
## The doubled word

[Animated atlas](atlas.html) · [Main theorem](UNMATCHED.md) · [Mathematical and source ledger](SOURCES.md) · [Sibling handoff](HANDOFF.md) · [Complete archive](descent.zip)

**Five bits of state can be enough to force 512 different actions.** At the J8 minimum, an ordinary unmatched-letter question forces the signed exchange law on every letter pair. Right appends are the only inputs. The construction starts without a raw mask register, execution inverses, sign, prescribed quadratic form, geometric coordinates or a demand to distinguish orders.

### The question

Receive two identical copies of a word in succession without being told where one ends. In a single copy at most two names occur an odd number of times. Is there at least one such name? Reordering the half and repeating it never changes the correct answer. The device is deterministic with finite retained state. It must work for all promised spellings, including repetitions, from one blank.

Both halves of `1212` contain two unmatched names. The correct answer is one. The half of `11221122` has none, so the answer is zero. Both complete inputs have zero XOR. Treating the answer as a question of the final XOR loses this distinction.

| What the device must do | Least states at J8 | Consequence |
|---|---:|---|
| Read ordinary charge without the repetition task | 256 | Raw grade suffices, all reorderings agree |
| Answer the unmatched question on doubled inputs | 32 | Every minimum has 512 word actions and the same central exchange flip. Only 16 grades of prepended blocks act unambiguously on a given minimum recorder. |
| Also reject inputs with nonzero total XOR | 512 | Full grade and sign are recoverable, both left and right multiplication descend to the record |

The two rows involving doubled inputs imply the entire square bit $q(x)=|x|+\binom{|x|}{2}\pmod2$ even at untested half weights 3 through 8. The [packing and rigidity proof](UNMATCHED.md) allows every deterministic transition table. It deduces that each known letter acts invertibly. It does not postulate reversible dynamics. With rejection, each individual singleton or pair test family is essential for the full exchange law.

![Compression, finite tests and time mixing](descent.svg)

### The three missing premises

1. **Order sensitivity.** [Unmatched](UNMATCHED.md) forces the distinction from a promised scalar outcome. No signed-word inputs enter the lower bound. The native square measurements independently realize the law. A controller with a supplied halfway signal can instead freeze a first-pass result.
2. **Two-ended reuse.** [Compression](COMPRESSION.md) gives an exact criterion for a specified left action and the additional bits needed to recover all of them. Under the full square promise, suppressing false positives on the 135 nonzero singular masks suffices and each such exclusion matters if no other comparison is owed. Alternatively six chosen linear comparisons suffice and five cannot. The consequence is computability of left insertion from the state. Physical permission to perform it remains an execution choice.
3. **Anonymous local cancellation.** In [History](HISTORY.md) a signal stream of hits is followed by an independently chosen probe run. Ask only for the XOR of charges of their aligned differences. A fixed binary mixer $W$ combines the time cuts before charging them. On an even path of size at least six, exact recovery for all endpoints at the given horizon is forced iff $W^TW$ has full column rank over the binary field. For several possible mixers, their Gram matrices must have trivial common kernel. With this condition at every horizon the previous record is a function of the new one even without the actor. A missing $s$ dimensions admits an explicit family with $2^s$ indistinguishable histories per row. There is no request to read an individual past cut. A simultaneous probe, in contrast, can compute the identity-mixed answer with a running bit alongside the two profiles.

### Exact finite experiments

* [Depth](DEPTH.md) proves the shortest worst-case doubled test at J8 has 16 letters in the grade-plus-bit candidate class. If the transitions are already known bijective, a minimum battery has 1,793 binary tests. Its [saved halves](basis.tsv) total 8,220 letters, or 16,440 after duplication. The depth theorem and battery size concern different competitor classes.
* [Probes](PROBES.md) identifies any of the 109 four-hit returns from mask 85. Exactly eight fixed probes or seven adaptive probes are needed in the worst case. The answer is always the same scalar comparison with another legal four-hit return. The stored adaptive tree has 19 leaves at depth six and 90 at seven. A fixed run uses 32 probe hits, an adaptive run at most 28 plus decision and routing work. Input preparation, clock alignment, preservation of the signal and charge operations remain charged separately.
* At 18 hits from 85 back to 85 the single delayed aligned charge service forces 207,251,920,759 labels, hence 38 fixed bits. This is the number required *before* the comparison path is selected. It is not the width of the one-bit answer. The signal history register is separate from the word controller.
* [Atlas](atlas.html) animates the doubled input and probe decoding. The compression panel checks the actual stabilizer of each example. The final panel recomputes complete answer rows for any of 512 three-by-three time mixers. Exactly 168 of those mixers separate all 109 returns.

### Why the original rules still allow forgetting

Hold the same F8 bank, word alphabet and ordinary F18 turns fixed. With only grade comparisons on ordinary concatenation, storing XOR passes F15 and every F21 continuation. All permutations with the same letters agree. If the action law only admits right appends, ability to calculate a prepend does not itself authorize execution. On hit histories, 85 → 86 → 85 and 85 → 83 → 85 have identical futures for every view of current membership and every prescribed sequence of forward swaps. Thus even a fully separated current profile and known-actor inverses together fail anonymous recovery.

F12 leaves the outcome, admission and price open. The repetition and later comparison services are explicit alternative premises, with sharp conditions **inside their respective families**. No formulation-independent weakest physical law follows. The [earlier dimensional ledger](../LEDGERS.md), [spectral selection](../selection/HANDOFF.md) and [integer storage response](../service/RESPONSE.md) retain their own hypotheses. Counting distinguishable histories supplies neither a distribution of realized actions nor physical energy or elapsed time.

### Reproduce

From the extracted ZIP root run

```sh
sha256sum --quiet -c MANIFEST.sha256
cd descent
bash check.sh ../inputs ../check-out
python3 test_atlas.py
python3 bundle.py ../inputs ../check-out/descent.zip
```

Compare with the [external ZIP digest](ZIP.sha256). All six studies are included with their staged interpreter inputs and original relative layout. Nested ZIP files and external ZIP digests are omitted. In a Git checkout use the parent `stage.sh` with the required pins, then provide the absolute staged path. [Replay](Replay.txt) and [UI results](Atlas-check.txt) give the checked outputs.

Tested on Linux with Bash, GNU coreutils, Python 3.12.14, NumPy 2.3.5, Matplotlib 3.10.8, z3-solver 4.13.4.0, Lean 4.19.0 Std, Rust/Cargo 1.85.1, Playwright 1.62.0 and Chromium on PATH. Cargo needs cached locked crates or registry access. Matching fonts and versions matter for graphic bytes. The atlas is offline.

Four native programs run twice with source digest checks. Only `Lost` exits 2, at the deliberately incorrect judgment 1. Other exits are zero. The archived interpreter uses the documented v8 dependency replacement. Twelve [Lean components](Echo.lean) cover the packing, centrality, polarization and recovery steps, with standard axioms reported and no holes. The group classification, rank theorem and asymptotic scope are written proofs, with independent finite checks. No physical experiment or global priority claim is made.
