# Four private qubits for a physical factor check

[Proof and sharp workspace price](MIXER.md) · [Emitter, simulator and scorer](mixer_circuit.py) · [Five OpenQASM 2 examples](mixer-fixtures/)

The setting is the **free preparation** case of Mixer §5. The verifier may replace the prior state. Four data wires S and four complementary wires E form the specimen. A further four wires R serve as the isolated Bell reference. One invocation of the second handle is sufficient **per trial**. The test estimates the overlap of two fixed algebras over repeated trials. It does not retain an unknown payload.

## Physical sequence

1. Reset the twelve wires. Choose an independent uniform computational vector v on S, wires 0–3. Prepare four Bell pairs between E, wires 4–7, and R, wires 8–11. The verifier needs physical access to the full complement of the first handle in this model. Extra uncontrolled multiplicities invalidate the stated price.
2. Choose one of the 255 nonzero original grades y uniformly. Issue it to the second handle exactly once, on S and E only. Replace the entire example body between the two barriers with this invocation. The illustrative decomposition U†, J_y, U supplies the action of the candidate inside that window. The verifier needs no gates for the unknown U. Keep timing and drives isolated from the private settings. The candidate acts on S in state v but receives neither a classical copy of v nor access to R.
3. Undo the Bell preparation. Measure only E and R. A return to eight zeros accepts. The private generator adds a fresh uniform detector mask after the inverse. Compare the raw string to the mask in this case. Shield all settings from the detector, including timing and optimization records. Keep all failed and lost shots.

The Bell return amplitude on S is (tr_E B_y)/16. Thus the mean acceptance over v is the squared normalized Hilbert–Schmidt norm of the projection onto A, as in Mixer. Write p for tr(P_A P_B)/256 on operator space. The rejection probability averaged over y is (256/255)(1−p). In particular all physically aligned factors pass even with unknown orientation. The distinct complete split is detected with certainty.

## Controls and a failure that every cross sign misses

All published fixtures take y=2, v=0 with detector masking off. The following means use all 255 settings. All probabilities are exact simulations.

| Fixture | Implementation | Mean rejection | Inferred p under fixed handles |
|---|---|---:|---:|
| [same](mixer-fixtures/same.qasm) | Unknown orientation R₁ on S | 0 | 1 |
| [split](mixer-fixtures/split.qasm) | Exchange S,E, act, restore | 1 | 1/256 |
| [twist](mixer-fixtures/twist.qasm) | U applies J₁ on S when E wire 4 is one | 128/255 | 1/2 |
| [partial](mixer-fixtures/partial.qasm) | U applies J₁ when E wires 4,5 are both one | 32/85 | 5/8 |
| [moved](mixer-fixtures/moved.qasm) | Redirect the preparation and return controls through the twist too | 0 | False appearance of 1 |

For a twist enabled on fraction r of the E basis, the inserted operator is J_y on S times a diagonal E sign. Only a native hit B(1,y)=1 reverses the enabled entries. Therefore every comparison against any J_x on S retains the original cross sign, yet a hit gives rejection 1−(1−2r)². There are exactly 128 hitting y. The partial example uses a Toffoli and its Hadamard conjugate **inside the example supplier**. All verifier gates in the actual four-private-wire protocol are real Clifford gates.

The moved example deliberately violates the anchored-control condition. Rotating the preparation by U and the readout by U† cancels the suspect twist. The change in disposition of the verifier's controls is decisive. The readout alone cannot establish their physical placement.

## Reproduce or design a trial

~~~sh
python3 -B mixer.py "$OBELISK_LANG"
python3 -B mixer_circuit.py
python3 -B mixer_circuit.py --new /tmp/mixer-plan --shots 100
python3 -B mixer_circuit.py --score /tmp/mixer-plan --csv observations.csv --delta 1/2 --allow 0
~~~

The native command verifies the comparisons. The second runs independently of Lean and needs no interpreter argument. It regenerates and compares the fixtures in memory, parses all 1,275 grade/implementation schedules and simulates signed amplitudes with exact powers of √2. For the two twists it also checks every active basis column of every inserted body, including all S inputs, and verifies the 65,536 cross signs. The masked tests vary all 16 S inputs at y=1 and y=2.

Use a fresh private directory and release only the current label to the candidate. A shared controller seeing the complete QASM and private.json would have the answers. Supply CSV columns trial,out starting at zero, in order, with raw readout result[7] through result[0] including leading zeros, or lost. Before collecting data choose one hypothesis about defect 1−p, a threshold δ in [0,255/256] and a justified additive tolerance ε on the conditional probability of the counted outcome. At most δ bounds rejection by 256δ/255 + ε. At least δ bounds acceptance by 1−256δ/255 + ε. The scorer computes the two corresponding exact binomial right tails and prints upper roundings. Use the preselected tail or adjust for multiple tests. Neither count credits losses. The guarantees require each cap to hold conditional on past history, private fresh settings, proper reset and a physically stable handle across settings. No apparatus was queried.
