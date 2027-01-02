# Protected Quantum Codes and Realization · physical access

[Intermediate stop theorem](INTERRUPT.md) · [Whole-turn criterion](FACE.md) · [Verified factory](VERIFIED.md) · [Interactive lab](lab.html) · [Plate](physical.svg) · [Pulse schedule](pulses.json) · [Checks](replay.log) · [Cumulative ZIP](physical.zip)

**One repeatably interruptible original turn suffices to build K.** This result uses the initial eight calibrated endpoint matrices, movable four-site interactions, fresh zeros, ordinary reads and reset. It does not assume a supplied Toffoli, complex phase, CCZ state or coherent switch. The interruption is a physical access assumption. An alternative is a compact coherent signed-reference action. The same mathematical grade rule on the published redundant encoding has a different physical cost.

### Decision table

| Available interface | Exact consequence |
|---|---|
| Whole data turns and published affine label updates, stabilizer preparation and readout | Impossible to make K even on an accepted branch from clean resources. K would produce a nonstabilizer state from two sharp labels. |
| Compact coherent signed action of actor 1 | On grades 0,1,2,3 it maps (u,v,s) to (u⊕v,v,s⊕uv). One CNOT completes Toffoli. A four-call echo removes unknown fixed phases on the square. |
| General phase-free legal basis permutation port | Necessary and sufficient that one legal four-point affine square maps to four affinely independent points. For systematic signed reference redundancy there is an exact combinatorial test. |
| One pure, repeatable, continuously interruptible actor 1, unknown path | Exact offline resource on an announced success. A fixed expanding schedule has finite expected work for every admissible path. No uniform expectation over unrestricted paths. |
| Uniform generator and accurate midpoint of actor 1 | Eight stops give deterministic CCZ. A complete straight-line K schedule uses 33,112 whole turns and 168 midpoint stops on the loaded narrow chart. |

On the [previous all-affine chart](../closure/COST.md), a single CCZ resource and K convert to one another with stabilizer processing. The one-resource statement is exact in this currency. It does not impose a unique physical technology. The 74-wire schedule trades more resources for less storage. Any [nine-command program](../closure/ACTION.md) can now substitute the compiled conditional with the chosen interface. This closes the logical gate supply under explicit assumptions. Device continuity alone is insufficient if no intermediate state can be obtained, if it leaks to an environment, or if the preparations vary adversarially.

### Read the deliverables

* **pulses.json** is an unencoded calibrated instruction list, chronological [actor,site0,site1,site2,site3]. Here **0 means the uniform midpoint of actor 1**. This differs from the outer word catalogues, where 0 means K. Positive integers are the original one-hot grades. Wires 0–36 and 37–73 are the controller and signed reference. Data are 74–77. Start work 78 in zero. Sites 79–81 are borrowed. Whole-turn words restore temporary sites, including any idle work site borrowed inside a gate. The 82-site schedule must not be read as a fault-confining transversal circuit. Its literal action is checked independently on a sparse superposition in [pulsecheck.py](pulsecheck.py).
* **words.json** gives the five positive Clifford words with the operand sites first. **midpoint.json** contains the exact CCZ subroutine in local wire order. The file gates.json in the parent ZIP directory gives the logical K circuit with restored work. [schedule.py](schedule.py) checks the controller, reference and data maps and expands it. Invert the protected logical action by reversing its elementary gates and preparing fresh resources. To invert the calibrated unencoded list literally, reverse the order and replace whole turns by seventh powers and midpoint stops by fifteenth powers.
* **cube.json** supplies six verified-state preparations, H sites followed by ordered CX pairs, and integer-mask X and Z check supports. [VERIFIED.md](VERIFIED.md) gives the cat and teleportation schedule. One faulty location anywhere in the lot, including a whole bad raw triple, is covered on acceptance. One output error may remain. This needs the subsequent clean correction specified there. Two concurrent faults can evade the parity tests.
* **lab.html** works offline. Explore the timing curve, the 37- versus 36-bit square and the parity checks. The timing plot uses the uniform trajectory. It is not a fit to experimental samples.

### Cost of one protected K

Use level one with the [narrow or wide measured-work circuit](../closure/COST.md), [shared flag](../closure/RECOVERY.md), the verified factory and the calibrated midpoint raw source. Count just-in-time provision or prebuild with separately reserved storage. The following table assumes every lot passes, with recovery bounds for first pass alone through a padded retry and maximum correction on every block. No retry rate is inferred.

| Per loaded K | 74 label wires | 4,440 label wires |
|---|---:|---:|
| Live block sites at peak, excluding meters | 574 | 31,136 |
| Live transversal slots | 2,478 | 76,258 |
| Block recoveries | 1,797 | 13,337 |
| Verified CCZ triples | 20 | 1 |
| Raw successes | 160 | 8 |
| Calibrated half stops | 1,280 | 64 |
| Whole turns including service, work, factories and cuts | 5,158,188–7,968,696 | 31,719,296–52,578,364 |

[budget.json](budget.json) and [budget.py](budget.py) separate all contributions. The table substitutes the aperture words even for single-site gates and adds seven H for destructive work X read. It prices the six checks of each block with its own flag read, 12 H, 24 CX and 12 CZ. A retry adds 12 H, 12 CX and 12 CZ. Upper correction reserves seven X and seven Z. Charge seven meter preparations, reads and resets per block, six more on retry. If using one persistent global flag, reduce the flag preparations and reads to one per cut. Reserve two reusable meters and three isolated borrowed sites for serial Clifford contacts. Classical scheduling, feed-forward, decoder table and resets are separately supplied. No geometry beyond selectable contacts or idle-time noise rate is inferred.

Add the initial loader and encoders in budget.json for a trusted compact start. Unload by reversing those gates with the same self-inverse gate expansion when needed. One seven-site encoder costs 1,659 whole turns. The initial site count and scratch needs are in the two prior ledgers. One offline lot uses at most 102 sites plus three borrowed and 24 temporary raw preparation sites if using six parallel probes. Add 21 stored sites per finished triple kept in inventory. If a physical actor always takes label inputs, add an independent basis dummy controller and reference (74 sites on the narrow affine implementation) and track their deterministic values or freshly reset them. These interface costs depend on the apparatus. A calibrated raw triple uses three H and the CCZ schedule, 1,283 whole turns and eight stops. The alternative timed factory at half duration uses 48 **expected** starts and 5,936 expected whole turns per raw success, filtering rival 12 using one CX per start. With the compact signed port count one signed query plus 151 whole turns per raw success, assuming no hidden phases. The finite work bounds concern the displayed implementations. They do not optimize physical latency.

### Evidence and limits

* [Historical source ledger](../SOURCES.md), [initial inputs](../inputs.tsv), [second release](../closure/HANDOFF.md), [refreshed branch heads](heads.tsv). This extension builds on 14b8fc98e9de8f665571d135fe7a255562bb9655. The signed regular register is a sharp basis service and remains separate from free covariance, nonorthogonal tomography or source binding.
* [Master's protected sign analysis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/95b28fe532c25503d819dfaa448a8ebc7f8a836a/new/master-unification/recorder/PROTECTED.md) concerns projective lifts on silent families. We use the canonical reference conjugation and its nontrivial square. [Claude's updated closure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bf8554b3575d9fd3a58b436213f76febf75fe90/algorithm-20261223/joint-closure/README.md) discusses a native imaginary unit under a silent-charge hypothesis. Our real construction does not require that supply. [Integration 31](https://github.com/WILLxORxBILLY/obelisk-everything/blob/015996e36dbc0f6c56ee3bd0b8854d1fca930bda/new/integration/report-31/06-handoff.md) and the [phase-loss ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) separate operational access and coherent preparations.
* [Rizzo and Leone, Universal magic state concentration](https://arxiv.org/abs/2608.13376) already establish six-copy minimality and optimal universal CCZ extraction. Their probability agrees with the homogeneous polynomial here. Our use is the intermediate-stop reduction, with no need to know the path or phase. [Itogawa et al., Zero-level CCZ Distillation](https://arxiv.org/abs/2605.21867) use transversal T/T† on the eight-site cube with a different geometry and noise analysis. Here raw CCZ across three cubes is charged explicitly. The eight-input bound applies to the stated transversal class. No comparison of physical fidelity or global priority claim is intended.
* [Aperture calculation](aperture.py), [face certificates](faces.py), [homogeneous polynomials](concentrate.py), [radical matrices](midpoint.py) and [cube propagation](cube.py) support the written proofs. [Native replay](native.py) checks 2,048 signed products with the original Rust reader, passes 44 judgments and rejects all 44 reversals. It transports measured product signs into separate read programs. [Lean](component.lean) checks seven component identities including all successful polynomial coefficients. These are component checks. The access theorem, stabilizer induction, probability and fault arguments are written proofs. There was no physical device test.

### Reproduce

Use the [first release build instructions](../HANDOFF.md) for the pinned Rust reader including its repository stand-in. From new/protected-realization in the branch checkout with that scratch path set, run

```sh
reader="$scratch/build/reader/target/release/obelisk-lang"
cd physical
sh replay.sh "$scratch/physical" "$reader" > "$scratch/physical.log" 2>&1
cmp replay.log "$scratch/physical.log"
python -B pack.py "$scratch/physical" "$scratch/physical.zip"
cmp physical.zip "$scratch/physical.zip"
```

The cumulative archive unpacks under protected-realization. Run `sha256sum -c SHA256SUMS` there. It includes the prior files uncompressed by directory, omitting nested ZIPs. For rebuilding nested archives from the extracted tree first run `python -B package.py . protected-realization.zip`, then from closure run `python -B pack.py PATH_TO_SECOND_REPLAY_OUTPUT nine-commands.zip` using the [second instructions](../closure/HANDOFF.md). Use the repository checkout for the archived Rust sources. The tested extra package is SymPy 1.14.0. See [replay.log](replay.log) for versions and results.
