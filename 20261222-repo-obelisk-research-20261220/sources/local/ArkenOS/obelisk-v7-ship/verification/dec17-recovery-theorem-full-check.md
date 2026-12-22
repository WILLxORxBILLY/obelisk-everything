# Full check of `Obelisk.recovery_iff_constant_on_fibres` and everything built on it

Referee check, 17 December, 05:35 to 06:20. All compiling was done in the referee's scratch folder with single-file `lean -j1` runs on Lean 4.36.0. Nothing was written to any repository.

## Result

The theorem, the fourteen registered modules built on it, and the native program are sound on every test run here. Two items are open and are listed under "Not yet airtight".

## 1. The theorem itself

- Compiled from the registered source (`core/Obelisk/Recovery.lean`) by the referee. It passes with warnings treated as errors.
- The kernel object in the referee's compile and in the compiled copy the sessions import (`obelisk-v7/.lake/build/lib/lean`) is the same: same kind (theorem), same statement, same proof term.
- One axiom: `Classical.choice`.
- The referee wrote a separate proof of the same statement. It compiles.
- Two equivalent forms were proved from it: a decoder defined on all readings when the answer type has a default value, and the statement "the target factors through the record". So the restriction of the decoder to readings that occur loses nothing.
- Four sanity cases give the right answer: a record that forgets everything cannot recover a bit; a record that keeps everything recovers any target; one coordinate of a pair is not recoverable from the pair's parity; an empty state space makes every target recoverable.
- 230 files define a theorem of this name across `obelisk-v7`, `obelisk-v6-wt`, `obelisk-v7-wt` and `obelisk-v6`. All 230 have the identical statement and proof. No file defines a different statement under this name.

## 2. Registered modules built on it

Fourteen modules in `core/` use the theorem: `Readings/{Ceiling, InteriorGradients, BinaryRigidity, CalibratedPowers, ClosureMemory, ControlledExchange, OddRouting, PortRecovery, RationalRecovery, WitnessExchange}` and `Bridges/{CosetSquare, ExchangeSelectors, GluingRecovery, ReturnRecovery}`. Twelve of them were landed tonight between 04:07 and 05:24.

- All fourteen compile from their current source with warnings treated as errors.
- 857 theorems in total, 82 of them built on the recovery theorem. None uses an axiom outside `propext`, `Classical.choice`, `Quot.sound`.
- All fifteen guard files (the theorem's and the fourteen modules') pass against the referee's own compiles.
- Each module's own word for recoverability (`Recovers`, `Reads`, `via`, `readable`, `detected`, `identifies`, `Distinguish`) is defined as exactly the theorem's decoder statement. None is a weaker notion.
- All fourteen are tracked, guarded and listed in `WALL.md`.

## 3. Research files built on it

2,233 Lean files cite the theorem. They are 212 distinct contents: the 14 registered modules and 198 research files.

- Text scan of all 212: no `sorry`, no `admit`, no declared axiom. Three files use `native_decide` (below).
- 186 of the 198 research files compiled in the referee's setup: 4,573 theorems, 991 built on the recovery theorem.
- 8 of those theorems, in 3 files, depend on `native_decide`. Every other theorem uses only the three standard axioms.
- Tonight's repair-lattice study (`RepairLattice`, `ModelFaithfulness`, `ContinuousAndQuotient`: 1,224 theorems, 173 on recovery) compiles from unedited sources. Its own replay script edits copies of 25 dependency files to silence warnings before compiling; the unedited originals pass too.
- 12 files were not replayed. Ten are older content-addressed check inputs whose sibling versions the referee could not identify (`Obeliskal-Theory/checks/input/...`, `codex-composition-audit/Interfaces.lean`, `checks/fresh/Otherness.lean`). One is an old validation file (`obelisk-local/.validation/Joined.lean`). One is a scratch test that looks up a name that does not exist (`.build/Test.lean`). None is from tonight and none is registered.
- 17 of the 186 depend on an import for which several versions exist on disk; the referee used the nearest one.

## 4. The native program

`obelisk-core/obelisk` (operation `finite`, then `apply`) was compared with the referee's own implementation.

- Every question with 4 cases, 2 record labels, 2 targets and one binary probe (4,096), and every question with 3 cases, 3 labels and 3 targets (729).
- 6,004 random questions with up to 14 cases and 8 probes, including four with 500 cases and 12 probes.
- 10,829 questions, 0 disagreements. Checked on each: the yes or no; that a reported collision is a real one; the minimum number of probes; the count of minimum probe sets; that the returned probe set is one of them.
- 9,751 returned decoders were replayed through `apply`. All give the right answer on every case.
- The launcher verifies the executable's checksum on every run and runs it in a sandbox with no file writes and no network.

## Not yet airtight

1. **`native_decide` in a live lane.** `obelisk-v6-wt/admissible-operations/{Joint, Recruitment, ResultClosure}.lean`, last changed between 04:31 and 05:18 today. Eight theorems: `Joint.certificates`; `Recruitment.nativeRound`, `certificates`, `roleLower`; `ResultClosure.held`, `carrier_repair_lower`, `carrier_unreadable` and one more. `native_decide` trusts the compiler, not the kernel, and the repository's rule excludes it from anything recorded as proved. These need `decide +kernel` or an ordinary proof before landing.
2. **Six commits since the last full check.** The stamp `.lake/obelisk-check-passed` names `a45359db` (05:01). `main` was at `8955e3a8` (05:51) when checked. Three registered modules built on the theorem (`BinaryRigidity`, `OddRouting`, `RationalRecovery`) landed after the stamp. The referee compiled them and ran their guards, and they pass, but the repository's own full check has not covered them yet.

## What no check of this kind can cover

The theorem takes the state space, the record and the target as inputs. It cannot tell whether a session chose them to match what the write-up says. That comparison, statement against write-up, is a separate task and is still owed for tonight's landings.

The theorem is exact, deterministic and places no limit on the decoder. A "no" with a collision is a strong result. A "yes" says a decoder exists and nothing about its cost.
