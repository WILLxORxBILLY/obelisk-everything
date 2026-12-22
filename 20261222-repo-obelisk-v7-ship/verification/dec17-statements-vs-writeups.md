# Registered statements against the words, for tonight's landings

Referee check, 17 December, 06:25 to 06:50. Four independent readers compared the written claims (commit messages, `STATUS.md`, `ledgers/dec17.md`, module headers, study write-ups) with the registered statements in `WALL.md` and the definitions behind them, for the 22 modules registered between 04:07 and 05:51 (commits `327884a4`, `472fe328`, `bdc3da81`, `756e08a4`, `a45359db`, `374f2734`, `8955e3a8`). The referee then checked each reader's leading finding against the source. Read-only; no Lean was run for this part.

## Result

No registered statement was found to be false, and none uses an axiom outside the standard three. The words say more than the statements in the places listed below. Each is a wording or coverage gap, not a broken proof.

The file Gemini cited as this audit (`verify_wave2_signatures_vs_prose.txt`) lists module headers and theorem signatures for 7 modules. It contains no comparison.

## Where the words outrun the statements, most serious first

1. **"The separation is at least 2ᵏ" (`STATUS.md` line 22; 128ᵏ versus 64ᵏ).** `central_vs_pauli` registers the lower bound 128ᵏ ≤ d for devices meeting the calibrated test with central squared products. The 64ᵏ side is a defined number (`dimension k := (2^5 * 2)^k`), an arithmetic identity and identities in a symbolic calculus. No registered theorem says a 64ᵏ-dimensional device passes the test, and none shows the lower bound's hypotheses can be met for any k ≥ 1. The matching construction and the reduction from general devices are written arguments (`research/v7/two-qubit-gap/README.md`, line 39). `mixture_bound` and `exchange_mixture` assume the spectrum and Gram data they need.
2. **"Prove the all-size parity price" (commit `472fe328`).** `ParityPrice.dual_price` is one combinatorial inequality. The two-sided bound on the price is in the write-up only.
3. **Coset loops: "the two boundary contributions cancel for every shared boundary table".** The definition `loop` adds and subtracts the boundary table (`+ ψ a b c - ψ a b c`), so the statement over all tables is built in. The header declares this as a stated choice. In `joint`, "independent permutations of the eight labels" only reorders a list that is then counted. The counts themselves (32 and 0) agree with the referee's own computation from the paper earlier today.
4. **Mixed writes: "identifies the executable transformations ... as exactly I, R and R²".** `exactMixed` classifies the visible letter map, not the transformations. The header says the mixed-write condition is required in addition to the single-input one; the module's own `writeLaw` shows the two are equivalent.
5. **Odd routing: "two borrowed registers necessary".** Proved against words over the same six writes, on one input. The ledger gives that scope; `STATUS.md` does not.
6. **Shared boundary: "16 states for C76, 32 for the trivial bulk".** Both directions are registered. `STATUS.md` omits five hypotheses. Every registered worked instance is on the 32 side; none attains 16. "A mismatched C76 kit can still need 32 states" (ledger) rests on a script.
7. **Exchange selectors: "each select C76".** The test and the table share their parameter by the definition `Admits`, so the selection is assumed. `STATUS.md` states that condition.
8. **"Derive five guarded core studies from recovery on fibres" (commit `327884a4`).** Each module calls the recovery theorem once, to restate an inequality or disjointness as "a decoder exists". The main results in those modules (`small_collision`, `classification`, `impossible`, `restored`) do not depend on it. In `ControlledExchange.detected`, `ReturnRecovery.endpoint` and `CosetSquare.recovery` the word "recovery" adds no strength.
9. **Wyner paper.** The main theorem now matches: uniqueness, the explicit formula at both signs with endpoints, the two-variable case, finite attainment. Not registered: the equality discussion in section IV-E; the abstract's "per variable tends to |λ| bits" (only κₙ/n → log 2 is registered, and the module header glosses it as the stronger claim); two rows of the paper-to-Lean map are narrower than the paper.
10. **Names and comments that promise more than the statement.** `central_vs_pauli` (a lower bound, not a comparison); `noncentral_pair` (an inequality between two integer expressions); namespace `Markov` in `RationalRecovery` (algebra on rationals, no chain); `tensor_coordinates` (a defined number and slot-by-slot checks); a comment in `ClosureMemory` naming C76 where nothing in the module ties its parameter to C76.

## Hypotheses with no registered example

Not shown inconsistent by anyone; simply not shown satisfiable in the registry.

- `central_vs_pauli` and `central_dimension` (`ZeroTable`, for k ≥ 1).
- `ActiveFamily` in `AnchorExchange`.
- `Pairing` in `BinaryRigidity`.
- The hypotheses of `WitnessExchange.recovery_exchange` (a reader's hand check says the two-point XOR table satisfies them).
- A decoration with `Table A H`, the 16-state branch of the shared boundary.

## Clean matches

Return-action classification and its rival (under `Chart` and `Tests`); slots one to three ruled out; the eleven comparisons necessary and sufficient; the three-register impossibility and the 345-write program; the 414-write restoration; classification of normalised quaternion three-cocycles; closure memory (eight states, six fixed or four adaptive tests); `CosetTransport.end_iff`; both rational recovery orders; the shared-boundary equivalences and the register results; the Wyner main theorem.

## Not registered, and the words say so

The fusion census of `c76-fusion-2cat`; the seven-mode entropy result (a written, computer-assisted proof; its README says the new arguments await independent review while `STATUS.md` heads it "proved in research"); the public-record price bounds.

## Limits of this check

- Readers took `WALL.md` as the record and did not run Lean. The referee separately compiled the fourteen modules that use the recovery theorem (see `dec17-recovery-theorem-full-check.md`).
- That the registered object `twist` is C76 was taken on the repository's naming by the readers.
- Seed tables and hex constants were not compared with their source scripts.
- Whether `overlap`, `alpha`, `beta`, `square` transcribe the cited paper's formulas was not determined by the readers.
- Three source studies the ledger names for binary rigidity, odd routing and mixed writes were not found in the repository.
- Whether the unwitnessed hypotheses are in fact satisfiable was not determined.
