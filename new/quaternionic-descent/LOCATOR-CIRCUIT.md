# An exchange that disappears at the endpoint

[Proof and physical assumptions](LOCATOR.md) · [Circuit compiler and exact tests](locator_circuit.py) · [OpenQASM 2 fixtures](locator-fixtures/)

An exchange before a pulse and its undoing afterwards can make a different object perform the operation while giving every incoming data state the same output. The elementary control in this experiment is the ability to apply a controlled grade to **a particular body**, during the interval when its payload might have been exchanged. The tests below deliberately move the controls as a negative control.

## Two bodies

Wires 0–3 and 4–7 label the two physical objects. The data are arbitrary. Wires 8–15 are the real locator workspace, initialized to zero. The supplier gets neither these eight wires nor their values. The four real comparison directions [6,9,105,151] are the first elements of [the calibrated hyperbolic pairs](calibration.py). Write y for the four B comparisons in that order with the first bit least significant. The workspace reports y for a pulse on body 1, 17y for body 2 and zero for idle. Unknown rotated skew directions can yield several values, all belonging to the same body.

For the first six files insert a physical J₁, which can be the double R₁R₁, or the specified idle. The examples simulate this call. Wires q[0] and result[0] are the least significant bits of their respective registers.

| File | Where the controls sit | Supplier | Readout integer |
|---|---|---|---:|
| [outer-direct](locator-fixtures/outer-direct.qasm) | Outside | Body 1 | 8 |
| [outer-detour](locator-fixtures/outer-detour.qasm) | Outside the exchange and return | Body 2 | 8 |
| [direct](locator-fixtures/direct.qasm) | Local | Body 1 | 8 |
| [detour](locator-fixtures/detour.qasm) | Local between the exchanges | Body 2 | 136 |
| [rerouted](locator-fixtures/rerouted.qasm) | Inside but moving with the payload | Body 2 | 8 |
| [idle](locator-fixtures/idle.qasm) | Local | No pulse | 0 |
| [other](locator-fixtures/other.qasm) | Local | J₂ on body 1 | 12 |
| [mix](locator-fixtures/mix.qasm) | Local between exchanges | (J₁+J₂)/√2 on body 2 | 136 or 204, half each |

Without exchanges the local and outside schedules coincide. With exchanges the only useful change is the placement of the arrays relative to the exchange. The locator has no source command line. It compares the actual operator against the two physical handles. The mixed example uses chronological J₁ then R₃ since η(3,1)=0 and J₃J₁=J₂. The complete unknown expression occupies one window. All its internal gates belong to the supplied operation.

For a real unit input the two data contributions in that mixed example are orthogonal. Discarding the workspace leaves fidelity 1/2 with the uninterrupted pure output. Correctly identifying the body does not give free delivery of the unknown oriented output.

## Return and coherence

[Return](locator-fixtures/return.qasm) uses two stable invocations of the mixed operation. After the first locator, copy the body into a fresh two-bit one-hot output on wires 16,17 and reverse the locator. The low nibble is nonzero for either active body. The high nibble is nonzero for body 2 alone. Reversible OR gates borrow wires from the other nibble and return them exactly. The copier is tested on all 1,024 workspace and report combinations. No measurement of an orientation is used.

For these skew rotations the inverse equals minus the original. Repetition therefore suffices if one compensates the minus by a Z on each of the two report bits. The idle case requires no compensation. With the same exchange pattern on both uses, all data return, the workspace returns to zero, and the only nonzero report bit is wire 17. [Idle-return](locator-fixtures/idle-return.qasm) returns all three registers unchanged. The output bits are extra to the single-call workspace price. The corresponding general unknown complex operation requires actual inverse access.

[Routing](locator-fixtures/routing.qasm) adds an **apparatus** selector on wire 18 prepared in plus, with controlled exchanges and a coherent choice of the addressed body. Both locator arrays still act on fixed physical wires. At return the data and all eight locator qubits factor out. In selector, report order the remainder is

    (|0⟩|1⟩ + |1⟩|2⟩)/√2.

[Routing-idle](locator-fixtures/routing-idle.qasm) replaces the first alternative by idle and returns (|0⟩|0⟩ + |1⟩|2⟩)/√2. This second comparison catches a relative sign error that would be global in the two-active case. The test compares exact amplitudes before the final readout. A report measurement projects the corresponding selector. A coherent alternative needs no prior classical history.

## Seventeen and more

The generator uses [images and physical](locator.py) to build the controlled arrays. Every workspace qubit controls the product of its local grade probes over the N bodies. Each probe is realized as signed controlled Z and X factors in the original ordered section. The inverse array reverses **all** gate order, including the gates inside each grade. This matters for simultaneous probes that fail to commute. The emitter labels the supplied interval by two barriers and measures only the workspace. The large cases issue one definite-site example per menu. The quaternionic example is iJ₆ and uses X,S factors to supply the scalar i on that call. The H here specifies the symmetry of the unknown operation. The tester itself uses ordinary qubit gates.

| Menu at 17 bodies | Data + workspace | Gates in one array, including initial Hadamards | Nonidentity site/direction checks |
|---|---:|---:|---:|
| Real | 68 + 8 | 287 | 2,040 |
| Quaternionic | 68 + 10 | 390 | 2,312 |
| Complex | 68 + 16 | 1,125 | 4,335 |

These are logical instructions before gate reduction. To verify a many-body schedule, parse the QASM, check that the arrays reverse one another, then propagate each supplied signed Pauli through the decoded gate list by exact conjugation on two integer masks and a power of i. For every direction at every site the result must equal the original signed data operation times X on exactly the predicted workspace positions. This is an operator equality on all inputs. Linear extension yields the continuous-menu assertion. The verification avoids allocating a state of dimension 2⁸⁴.

~~~sh
python3 -B locator.py "$OBELISK_LANG"
python3 -B locator_circuit.py
python3 -B locator_circuit.py --new /tmp/locator17 --sites 17 --site 17
python3 -B locator_circuit.py --new /tmp/locator63 --sites 63
~~~

The first command checks the original native program and comparisons. The second needs no interpreter argument. It checks fixture bytes, parses the emitted gate subset, tests all 256 plain data columns of the unobserved exchange, compares eight exact data columns per published fixture including the coherent branches and tests all signed Pauli transports at N=17. The optional export accepts 1, 2, 17 or 63 bodies and a fresh directory. Each emitted JSON maps a result integer to the one-based body number, with zero for idle. Reject unlisted values. A generator option selects the example source for simulation, never an extra identifying wire during diagnosis.

**Hardware limit.** Controlled exchanges, local couplings and source behavior in these files are simulations. The supplier must act between the physically anchored arrays at matched times, without a view of their workspace. A controller that can retarget the probes recreates the collision in rerouted.qasm. QASM barriers by themselves establish neither isolation nor stable body identity. Verify actual mapping and timing independently, disable optimizer changes across the relevant windows, and do not treat a coherent report as a transcript of a prior classical choice.
