# Blind balanced trials with six wires

[Balanced proof](BALANCED.md) · [gate compiler, exact simulator and scorer](balanced_circuit.py) · [OpenQASM 2](balanced-fixtures/) · [replay](balanced_circuit.log)

The concrete experiment asks whether the command influences the process at accessible physical sockets. The three-call version keeps every tester gate independent of the command. The six-call version looks inside the doubles. All published readings here are **simulations**. A joint controller executing a complete QASM file sees the settings. It cannot establish the required physical separation.

## Wiring and sign convention

Start wires 0–3 in zero for these examples. The first Hadamard prepares route 4 in plus. At each barrier pair, the source receives 0–4, including the active route. Wire 5 starts in zero and stays inside the tester. It can interact with the route between calls. The marker control alone uses a seventh wire as a private device record.

Each screen uses data grades u,v on routes 0,1 and a power m on the private wire. To control on zero, surround the ordinary controlled grade by route flips. Compile both branches including their section signs as in [the single-route circuit](CIRCUIT.md). The power is m chronological CZ,CX pairs from route to wire 5, implementing Lᵐ=(XZ)ᵐ. After the call reverse these pairs. For individual pulses, reverse the controlled **transported** grade list returned via the [native table](native-bank.obl). For doubles simply reverse the exact input circuit, with no transported signs. Use the outgoing route on all inverse gates. The tester needs only real Clifford operations. For full examples the slot body contains the two route-controlled reference pulses for the requested branches. In each controlled pulse the outer conjugating CNOT and CZ gates stay unconditional. Control only the pivot's H and Z, using qelib1's ch and cz. When the control is off the outer gates cancel. When it is on the body implements exactly (I+J)/√2. A double repeats the operation inside the same window.

Measure route 4 after a final H. Thus raw bit one denotes X=−1. For the individual version the expected bit is one. In doubles XOR that expected bit with the parity of all six native comparisons between addressed letters and arm masks. At runtime the generator adds a separate fair secret readout mask by a last-moment Z before the final H. XOR the expected bit with that mask too. Matching the expected bit is a pass. A lost shot counts as a failure.

## Concrete interventions

For a=1, b=2, c=3, the six screens (u,v,m) of the fixed checked example are

    (6,39,1) (3,12,2) (245,235,3) (128,7,0) (19,41,2) (88,230,1).

Doubles use the first three screens. The fixed files omit the extra readout mask. The table gives single-setting probabilities, distinct from the averages below.

| File | Inside the windows | Raw P(1) |
|---|---|---:|
| [ordered](balanced-fixtures/ordered.qasm) | Six ideal pulses on each route | 1 |
| [drive-minus](balanced-fixtures/drive-minus.qasm) | All screens zero, only a direct route Z | 1 |
| [drive-minus-tested](balanced-fixtures/drive-minus-tested.qasm) | Same direct Z under the displayed screens | 0 |
| [switch](balanced-fixtures/switch.qasm) | Route X after pulses 1 and 2 | 0 |
| [split](balanced-fixtures/split.qasm) | Route H after pulses 1 and 2 | 1/2 |
| [record](balanced-fixtures/record.qasm) | Route copied to a fresh marker in slot 1 | 1/2 |
| [double](balanced-fixtures/double.qasm) | Three doubles with b=2 | 1 |
| [double-reverse](balanced-fixtures/double-reverse.qasm) | Same tester, b=3 and c=2 | 0 |

Both double files pass, including the file with raw bit zero. All tester fragments in those files agree byte for byte. The fixed six-call ideal circuit uses 213 elementary gates and the three-call one 126, counting ch as one and excluding measurements and barriers. Actual physical cost depends on device compilation and timing.

The simulator stores integer pairs for (a+b√2)/√2ʰ. A controlled H increments h everywhere and multiplies the inactive numerator by √2. It checks normalization and vanishing irrational part for the probabilities reported here. Replay verifies all 3,840 controlled pulse columns and both ideal circuits on each of the 6,720 ordered native hits for the displayed screens. It also checks the following separate averages.

* For a direct route Z with idle data, each individual bracket reduces to I or J according to one comparison. Replay checks both classes on all 16 basis states for each of the three actors and all 256 grades. Each class has size 128. Enumerating the resulting 4,096 equally likely combinations gives pass probability 63/128, hence signed mean −1/64. With grouped calls the raw bit remains one, but just varying the first mask over all 256 values balances the score exactly.
* Omitting only the first common pulse passes without screens. Fresh independent arm masks reduce its mean pass probability to 3/4.
* The two X or two H insertions cancel with all screens off. Averaging the 16 phase pairs at just the switching positions gives signed scores 0 and 1/4 respectively on either displayed or zero data masks. Using only m=0,2 with zero data masks leaves the double X undetected. The deliberate record removes the fringe on every basis input.

## Replay and independent shots

From this directory use the Rust executable built as in [NATIVE](NATIVE.md).

```sh
python3 -B balanced_circuit.py "$exe" > "$work/balanced.log"
cmp balanced_circuit.log "$work/balanced.log"
python3 -B balanced_circuit.py "$exe" "$work/paired" --draw 40 --grouped
python3 -B balanced_circuit.py "$exe" "$work/single" --draw 40
```

Each draw needs a new private directory. The generated `source.json` contains only the mode and chronological commands. The separate `verifier.json` contains per-shot tester fragments. Alternate these fragments with one source window apiece until two fragments remain. The last two fragments surround an isolated barrier before the readout mask. In grouped mode the generator verifies the tester fragments are unchanged under substitution of the fixed command (1,2). In individual mode the correction gates depend on the command, so the tester must be trusted with that dependence. Keep `settings.json` and the full QASM examples with the trusted design custodian. Give neither to the source or detector.

Bind each trigger to the physical candidate, retain every window, disable optimization across sockets, pad durations and test for leakage. Verify the private wire stays isolated from the source, the detector cannot read the mask and phase calibration holds. Seal the raw shot record before scoring. Maintain distinct acquisition, control and simulation logs. The [trial protocol](CIRCUIT.md) and the proof's interface assumptions remain essential.

With a CSV headed `trial,bit` in order starting at trial zero, values `0`, `1` or `lost`, use for example

```sh
python3 -B balanced_circuit.py "$exe" "$work/paired" --score paired.csv --tv 0
```

The scorer uses the three null bounds in [the proof](BALANCED.md) and the [exact rational conditional tails](circuit_score.py). A preregistered full-shot total variation allowance adds to each null pass cap. Bonferroni covers the three tests in one invocation. Adjust further for additional runs or selected hypotheses. These calculations require a fresh uniform command and fresh independent settings conditional on all prior history. The tool checks file structure and computes bounds. It cannot attest custody, blindness or physical execution.

### Fourteen-shot dimension threshold

Suppose the grouped command enters the entire tested process through one message as specified in [§3 of the proof](BALANCED.md). Preselect this hypothesis before acquisition. With zero allowance, any 12-bit classical message, 12 unassisted qubits or six entanglement-assisted qubits gives the same conditional upper bound

    p = (1+4096/6720)/2 = 169/210.

Then 14 successes out of 14 reject the corresponding resource cap at the one-sided 5% level. The exact tail p¹⁴ is about 0.047791. Thirteen perfect shots give p¹³ about 0.059385. The bound is attainable by reusing the optimal code independently, so 14 is sharp for this fixed-count, nonrandomized all-pass criterion. The comparison is a design calculation. Even a small positive allowance can change the threshold.

For grouped scoring, add `--alpha 1/20` to request a **separate** one-sided 95% lower confidence limit on the per-shot dimension budget. The script finds the least integer L in [1,6720] for which the right tail exceeds α at the conditional cap min(1,(1+L/6720)/2+δ). If the true budget is M, reporting L>M requires rejecting that true cap. Its conditional tail domination bounds the probability of this event by α. For prior entanglement substitute M², giving lower limit ⌈√L⌉. At 14/14 and δ=0 this gives 4,131 or 65 dimensions respectively. At 40/40 the limits are 5,751 or 76. These constrain a budget sufficient across trials under the assumed communication model. They do not measure the physical size of any named component. Allocate a separate error budget if claiming this result alongside the other tests.

Keep the complete source.json with the trusted custodian. Release only the current command at its trigger. Future commands must remain fresh conditional on past records and apparatus memory.
