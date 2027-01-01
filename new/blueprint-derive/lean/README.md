# 25 · The compiler law and the price of calibration

Run these commands from the Blueprint 25 study directory. Use Lean 4.36.0 on PATH or set `LEAN` to its executable, and set `OBL` to the pinned `obelisk-lang` binary.

~~~sh
python3 -B lean/replay.py | diff - lean/checks.log
python3 -B lean/probe.py "$OBL" | diff - lean/probe.log
~~~

The first replay is independent of other study files. It rebuilds nine standard-library modules in fresh temporary storage and checks 51 named theorem receipts. No Mathlib or native decision procedure is used. [Axiom inventory](axioms.txt) lists the exact dependencies of every printed declaration. Only propositional extensionality, classical choice and quotient soundness are permitted. The replay driver adapts Blueprint 24 at `c1f933a5`. All nine proof modules are new. The second replay links the comparison masks in [the contract](../contract.json) and the complete roster list in [the installation evidence](../evidence/installation.json) to the literals checked in Lean, then runs the two native comparison programs and 34 single-judgment inversions. Its per-input and per-mutation digests are in [probe.json](probe.json).

## 1 · What is forced

### Refinement and execution

[Closure](Closure.lean) formalizes the equality relation tested by Core's `closePartition`. At depth zero compare immediate observations. A new round compares the old record and every action's successor record. By induction on the test word, equality at round $k$ is equivalent to equality on all observation tests of length at most $k$. Thus a fixed point coincides with equality for every future. Every other stable record preserving the observation refines this one. The IDs assigned to cells do not affect this proof.

For a bank of $N$ states with $c$ distinct current observations, at most $N-c$ strict rounds are needed. A strict split adds at least one representative to a separated list. If neither side were new, each would already have a representative and both would coincide by old separation, contradicting the split. The bound is sharp. On a chain $0,\dots,n+2$ with one action decrementing toward zero and only zero visible as distinct, states $n+1,n+2$ first differ after $n+1$ actions. Count a denial sink as an extra state and its distinct observation as an extra cell when using this reduction.

[Descent](Descent.lean) proves that one visible absorbing sink computes the same equality as an explicit denial reply followed by a retry at the unchanged node. The first failed command distinguishes mismatched domains. For a common failure, a retry compares the original pair again, which is already known equivalent. An accepted miss that preserves the grade but disables a repeat is distinguished from its own predecessor by a single test. `tableIff` constructs a transition from the first bank representative exactly when each code cell has a unique next code or common denial per letter. `uniqueTable` makes the induced function unique on reached codes.

[Contexts](Contexts.lean) proves that testing each fixed slot of a product is necessary and sufficient for simultaneous replacement of both operands. One slot can fail even for an associative product. Take $x*y=f(y)$ with $f=[0,2,2]$ and current observation $[0,0,1]$. All fixed-right tests pass, but fixed-left replacement of 0 by 1 changes the output. Three cases are minimal since any observation on two cases is constant or injective. `residual` also proves the signed-suffix criterion under deterministic grade transport and the declared prefix language. The grade and the partial terminal answer on every suffix suffice because a prefix is live exactly when at least one suffix has an answer. Missing rows receive a distinguished denial.

[Return](Return.lean) proves that a deterministic pop emitting its own actor and predecessor code, with a different root answer, forces recovery of the complete history by induction. For one row per prefix, first-representative pop succeeds exactly when the whole visible plus supplementary key separates all rows. This includes every stationary accepted edge. The second half of the module proves the exact causal repair law. A tag chosen before a disturbance works precisely when no pair of differing demands with intersecting observation supports shares that tag. It supplies a first-compatible-row decoder and a general clique bound. The 85, 231, 59 and 103 populations are numerical obligations of the study compiler. These generic proofs place no fixture counts in the hypotheses.

[Choice](Choice.lean) treats the weaker obligation to choose any common command and carry only the next code. `sound` and `complete` implement a finite search of the supplied candidate pairs. A pair is safe exactly when every hidden representative admits the same command and returns that next code. Reapplying this test at every reached cell permits iteration. A two-case counterexample shows that one safe command can exist even when full reuse for all commands fails.

### Five fixed scalar comparisons are necessary even across mixed operands

[Calibration](Calibration.lean), [Probes](Probes.lean) and [Packing](Packing.lean) strengthen the calibration lower bound beyond single-axis probes. The twelve generated possibilities consist of the six permutations of slots B, D, E on each of two stocks. In the first stock these three values range over $72,75,79$. Translating all three by XOR 43 produces $99,96,100$ in the second stock. A changes from 15 to 36 by the same translation. C stays 67.

Represent one possibility by five bits. One bit chooses stock, and two bits each choose offsets for B and D in the plane spanned by 3 and 4. The third value follows from the XOR of the three. The six valid codes of stock zero have 15 distinct nonzero differences. Adding the translated copy shows that every element of the five-bit space occurs as a difference of two valid codes. `rosters` and `dense` check the actual twelve rows and all 32 differences in the kernel.

A fixed probe can compare **any two XOR expressions of arbitrary constant grades and the five uncertain role grades**. The result agrees on the valid cases with an affine bit on the whole five-bit chart. Indeed, constant-role terms are linear in the installed grades and every role-role pairing is fixed. `fixedPairs` checks this last condition in the actual comparison form. `raw` proves the extension by induction over both expressions. Outside the valid cases it is the affine extension that matters. The original bilinear expression can take other values there.

If two chart points agree under all affine extensions, their difference equals a difference of two valid codes. Those codes must agree on all probes too. Exact identification makes that difference zero. Thus the extensions separate all 32 points and there must be at least five output bits. The same reasoning applies to unlimited Boolean XOR and constant postprocessing. Arbitrary deterministic postprocessing cannot recover distinctions missing from the acquired raw bits.

## 2 · What is supplied

The formal statements concern declared cases, observations, contextual actions, response requirements and a stable chart. The layout lower bound assumes exactly the roster family linked above. It grants fixed comparison of much richer operands than the single-role menu. It does not include feedback-selected operands, nonlinear pre-measurements, additional unknown sources or a prior record narrowing that family. The Lean bridge checks the literal bank. The study compiler derives which layouts belong to it. These proofs do not verify the Swift, Rust or interpreter executables, nor do they create access to a resident.

`forceLetter` factors a forced actual command into progress and uniqueness of a legal letter on a nonempty menu. `stopped` gives a world with the same specified moves and no issued commands at any finite time. Even under progress, the next code can be forced when the letter varies. `forceRecord` gives its exact criterion and `orderIsExtra` reverses the first chosen candidate by changing list order alone. Choice of first representative for a forced function is immaterial. Choice of first command from a multivalued menu is policy.

## 3 · Exact minimum repair

Write $P(M,i)$ for comparison of role M with grade $i$. Use

$$
(a,b,c,d,e)=(P(A,1),P(B,1),P(B,2),P(D,1),P(D,2)).
$$

These five fixed comparisons separate every roster. To use four acquisitions, take $a,b,d$ then ask for $e$ if $a\oplus b=1$ and $c$ otherwise. Four is minimal by the twelve distinct possibilities. This schedule uses just one data-dependent probe position, also minimal since four fixed tests are impossible. Both upper bounds are checked by `achieve`.

If acquisition is fixed, all five inputs can instead be reduced to four retained bits by

$$
(a,b,d,\ c\oplus ((a\oplus b)\land(c\oplus e))).
$$

Exactly **one paid Boolean change** is necessary and sufficient to obtain four bits from fixed XOR/comparison probes when the remaining computations are XOR and constants. `xorOnly` rules out zero, and `oneChange` proves equality with the adaptive outputs. [PackE](PackE.obl) and [PackU](PackU.obl) execute this latter fixed-input calculation with one `change`, both original bases, the 12 ordered case rows, `covers` and `derive`. The five raw measurements are all computed in these programs. Their successful compression is no claim of physically adaptive acquisition. Controls delete each reading, remove the nonlinear gate and use the wrong selector. Every native judgment is inverted individually and checked for the exact changed status without any value change.

[Inventory](Inventory.lean) proves that a common complete signed answer forces identical consumed inventories and phase for a fixed quota and cancellable terminal shift. A single-valued restartable completion function thus implies full equality of answer sets.

## 4 · Next reduction

Given a compressed cell and its shared permissible next structures, the all-offers law determines a derivative for each command, while the weaker service needs only a common admitted pair. Any stronger implication of occurrence must eliminate the stopped world. Any unique-actor implication must also eliminate ambiguity among the enabled actors. Neither implication follows from the existence of a code table or its status as a minimum.
