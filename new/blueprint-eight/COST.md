# 23A · Three separate bills

[Main proof](REPORT-23.md) · [Rust accounting](audit/README.md) · [Exact native ledger](evidence/costs.log) · [Receipt tests](evidence/commit.log)

## Occupied experiment

The prices below are sharp in the [separated contract](pins/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md). They count a successful structural action as one birth, close or effective role update. An attempted refusal, a signed observation, program issue and physical custody have their own prices.

| Item | Temporal | Terminal |
|---|---:|---:|
| Commissioned starts / peak usable roles | 8 / 9 | 8 / 10 |
| Retain J / supported silent mutation / installation | 1 + 1 + 5 | 1 + 1 + 5 |
| W birth / close | 0 / 0 | 1 / 1 |
| Effective calls / committed refusal | 8 / 1 | 8 / 1 |
| Inverse installation / inverse silent / discharge J | 5 + 1 + 1 | 5 + 1 + 1 |
| Structural subtotal | **22** | **24** |
| Calibrated signed samples | 2 | 0 |
| Terminal relative sign read | 0 | 1 |
| Successful actions including central correction | 22 or 23 | 24 or 25 |
| Successful actions with only stable H corrections | 22 or 28 | 24 or 30 |

The service must be issued. In the terminal central-repair case this is 24 structural operations, one negative response and one relative read, plus a correction opportunity. The worst case is 27 items counting those unlike operations together. It excludes installation of the hardware itself. There are 18 positive writes and two exceptional silent writes before correction. Retaining two children, then closing them, accounts for the other four. The signed closure checks on J and W, rank checks, algebra and commissioning tests are separate work. A reset to the same resource state including receipt and external output requires recovery or disposal of those records.

The lower bounds use the supported first-shear census, four-distinct prefix or prescribed eight counts, inverse entry, mandatory W opening and closure in the terminal menu, and the absence of a negative H-only return of length below six. Nothing here minimizes over interleaved installation, direct silent birth or arbitrary phase hardware.

![Action budget and repair](visual/price.svg)

## State, access and control

* **Bare logical values.** For a fixed signed chart, one role takes eight grade bits and one section sign. The 9- and 10-role lists use 81 and 90 bits in that representation. These are upper bounds on algebraic encoding. The Rust model redundantly stores an eight-bit grade plus an eight-bit word grade and sign per role. The Graph has 36 or 45 independent off-diagonal positions before using rank constraints. The prototype stores 9 or 10 full 16-bit rows. Adding a child requires 8 or 9 new comparisons or their exact bilinear derivations. A shear updates every related row and column. Computation and installation are separate.
* **Implicit W.** [Packed Rust](audit/packed.rs) uses 72 pivot bits and two 8+1 records. It does not reduce 90 algebraic bits for unconstrained masks. It removes a requirement for a separate stored grade bank while preserving signed payload. If the command fixes the coefficients, charge the program or recomputation supplying them. At a known terminal cut the mask is fixed by the product parents. Its **signed** residual still cannot be derived from those current parents against the stated faults. The streaming method retains one central bit beyond a known predictor, but requires a stable expected factor and simultaneous before/after words on nine edges. A physical implementation would need exclusive handoff and storage or simultaneous read access for the outgoing and incoming versions. No such port is free. This is a different observation contract from a single terminal read.
* **Access.** The conditional service commissions eight real initial occupants, one writable relationship J and, for terminal use, a protected W relationship. W has a distinct address even when its value matches X. Each accepted handoff checks the intended pair, revisions, owner association, live guard, and grade agreement. For the finite run the largest update revision is 14. Four bits per role suffice without wrap. The replacement test uses owner labels through 19, five bits per role. A request word can be supplied in 16 bits (eight 2-bit A–D letters) or indexed in six or four with the appropriate decoder. E and the refusal position are fixed wiring. A roster bit, interface selection, five 4-bit role addresses or their wiring, target address, commissioning, setup, correction and return control are additional. The ten gate positions 0–9 fit in four bits. A pending pair of 4-bit addresses and two 4-bit revisions plus validity costs 17 bits if stored separately. The ready distinction may already live in the gate position. No time input is available. Owner and revision fields are counted labels within a trusted service. They supply no proof against a clone with copied data.
* **Retention.** The order predictor uses one bit plus its three fixed comparison profiles or the circuitry to synthesize them. A temporal sample costs a further bit and stable calibration. The read answer costs a bit if exported. A pending/consumed distinction and one orientation bit are jointly necessary above the same signed checkpoint in the uncertain-orientation family. Storing the entire word or a full trace instead changes this bill. The Rust harness saves snapshots, both correction branches, fault position and evidence for testing. They do not select the production response.
* **Single-use vs replay.** Authorization concerns one transaction. There is no proof against stale calls after resetting a finite revision register or cloning a whole service. Retaining prior requests, returning the receipt to its issuer or invalidating an installation are different reset policies. A reversible exactly-one recognizer through a horizon N needs N distinct states for N at least two under repeated identical genuine callbacks. A trusted issuer that prevents repetitions avoids that stream by a stronger interface.

## Unchanged native language

The following exact counts come from every generated clean body, excluding the three acceptance judgments. The full ledger includes individual phase counts for the E terminal job. The variables are functional declarations and remain available in the evaluator. Register recycling in a destructive implementation is a separate obligation.

| Bank, mode | Bytes | Assignments | Graph turns | Profile turns | Comparisons | `produce` | Binary signed products | Inverses | Sign calls |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| E terminal | 33,282–33,287 | 430 | 23 | 60 | 604 | 2 | 103 | 8 | 11 |
| E temporal | 32,215–32,220 | 425 | 23 | 60 | 588 | 1 | 98 | 7 | 12 |
| E implicit | 34,327–34,332 | 463 | 23 | 60 | 604 | 2 | 136 | 18 | 11 |
| U terminal | 33,099–33,104 | 424 | 21 | 58 | 602 | 2 | 103 | 8 | 11 |
| U temporal | 32,032–32,037 | 419 | 21 | 58 | 586 | 1 | 98 | 7 | 12 |
| U implicit | 34,144–34,149 | 457 | 21 | 58 | 602 | 2 | 136 | 18 | 11 |

Each injected fault adds one multiplication and 13 source bytes. Each mode installs ten word constants (unit, minus, eight coordinate actors), selects 64 initial signed factors and uses 64 signed products to build the roots. The 84 list reads in the main terminal and temporal variants include those 64, five installation choices, nine signed request factors, one repair and five undo choices. Implicit spends one further read. The central repair emits one product even when its factor is identity. Ternary products count twice. Comparisons include redundant projections, refusal and guard consistency, all root coordinates, stale comparisons and full return checks. `covers` with a zero anchor checks equality of entries by testing whether the discrepancy vector is constant zero. These are source operations, with no claim that the interpreter or physical acquisition executes each in a single cycle.

The eight-rail encoding incurs 7+7 or 6+6 positive Graph turns for preparation and reversal, plus eight successful gate turns and one actual silent Graph turn. It runs alongside the logical installation. The 36 service profile turns are four per request, for the matching rail, true target and two-turn mask decoder. The sign calls in terminal mode include one relation read, one post-repair closure check, one child check and **eight absolute root audit checks**. Those last checks are a stronger formal audit channel. They are never used to derive the measured sign. The physical terminal observation theorem does not assume these extra sensors. The symbolic observation, hardware right to measure, and a subsequent test of that measurement are different items.

The [supplementary response](commit.py) adds no named port. It fixtures a paid response as zero or D. Beyond the common prefix through E it uses one conversion of the miss, two two-turn ANDs, and a conversion for each non-D suffix actor. The four suffix applications spend four profile turns, four comparisons, four list selections and four signed products. This is an authorization test, ending before teardown. It does not add a Graph cast or demonstrate a trusted strobe. The occupied Rust replay is the complete versioned execution with refusal and undo.

