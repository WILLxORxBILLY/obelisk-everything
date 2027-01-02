# Which parts of the loop are proved?

## Causal event chain

The logic signals have the same names in logic.py, gates.json, KiCad and the board CSV. K1 is index zero. Each Cell presents W=NO₀ AND NO₁ and Z=NC₀ AND NC₁. Require W XOR Z on each cell at a boundary. Opposed or both-open poles inhibit acceptance. A single welded path can still be masked, as can correlated faults. This is agreement sensing.

At cold RUN the logic accepts a valid clean request or autonomously repairs. A delayed PERMIT clocks LAUNCH. One 574 freezes N,J,H (H is b), REP and unused bits. BUSY prevents a second launch. ACQ waits for capture. In live mode ACK rises for user data, and release of IN enables START. Automatic and repair transactions release internally. GO starts the delay chain. The second 574 clocks the seven discrepancy bits on TAKE before A and clocks them anew after A. Masks are immutable during each wave. RC gates advance even with a zero mask.

| Event | Consequence |
|---|---|
| GO rising | TAKE for A while D1 is low |
| D1, D2, D3, TA | Start A, enter test A, leave test A, cut A |
| D4 | After settling, TAKE for B while D5 is low |
| D5, D6, D7, TB | Start B if A healthy, test B, leave test, cut B |
| D8 | Latch failure for disputed contacts or unequal word |
| D9 | Clear BUSY then GO. Reverse edges are inhibited by GO. D9 falling allows a new transaction |

Each test compares all seven selected-bank voltage bits with the frozen mask, including zeros. A mismatch of sufficient duration for the logic and preset sets a persistent failure. An A failure prevents B drive. The existing sequence still drains and the B check can also fail. Faults inhibit subsequent transactions. The voltage alarm does **not** cut off a stuck drive. Both monitors on the opposite bank are outside that test's multiplexed view. Checks of pulse shape, other-bank pickup and no-load overvoltage require instrumentation.

## Sufficient timing contract

Require a monotone cold rail settling with all delay nodes initially discharged, valid power and initialized clears before RUN, no false clocks during power-up, no contact disturbances while ready or during setup, monotone full logic swings, and every asynchronous preset, setup, hold and removal time satisfied. Treat a transaction as a fundamental-mode asynchronous sequence, with logic settled before the next relevant edge. Require bounded skew/propagation within 20 µs per separated event, no hazards at clock, preset or driver pins, and verify all RC edges including retrigger from residual charge. This is a sufficient interface contract, not delay-insensitive synthesis. Live data must obey the handshake.

For drive-chain rising edges qualify effective delay factors in [0.30,1.90] times actual RC including loading, threshold and history. Representative isolated charge and discharge factors are −log(1−V₊/Vcc) and −log(V₋/Vcc). The TI thresholds at 4.5 V are not a calibration at 5.20 V. Require first and repeated edges to satisfy the envelope in situ. With 1% R and 10% C use multipliers 0.2673 through 2.1109 of nominal. Require the backward chain to reset all earlier gates and both side delays before D9 falls. Test cold supply, short and extended idle and the shortest automatic cycle.

* GO→D1 and D4→D5 give at least 0.588 ms for the mask. D1→D2 and D5→D6 give at least 1.256 ms for loaded drive and detector settling. Require settling in 1 ms. D2→D3 and D6→D7 give at least 12.56 ms for voltage observation. The 2.2 ms nominal trailing delays leave ≥0.588 ms from the end of test to cutoff. Drive width is bounded above by (4.7+47+2.2)×2.1109 ≈113.78 ms before skew.
* D3→D4 and D7→D8 have 100 ms nominal delay. Subtract the **maximum** trailing delay of 4.645 ms from the minimum 26.73 ms. More than 22 ms remain before the next sample, allowing a 20 ms release-and-settle requirement and the specified skew. D8→D9 gives an additional 26.73 ms minimum. Require a healthy supply through drain. The same timing counts in automatic mode, including the reverse sequence.
* The high-level event model reads scheduled RC connections from the schematic netlist and fitted values. It integrates each normalized capacitor exactly between input changes and schedules its next threshold crossing from its present charge. Schmitt fractions for the nominal run are 0.556 and 0.355. Stress cases use fixed-seed values in [0.46,0.69] and [0.20,0.43] with RC multipliers in [0.891,1.111]. Nominal first drive is 43.763066 ms and test is 38.160744 ms. The event model settles zero-delay logic, models ideal monitor bits, changes contacts at cutoff and starts with zero capacitor charges. It cannot rule out ringing, slow CMOS inputs, narrow asynchronous hazards, power-on transients or metastability.

The long route and ribbon loads merit special attention. Check **at each receiver** against the selected HC data sheet. For instance 10 kΩ and 25 pF give about 550 ns 10–90% fall time, already longer than a 500 ns criterion. The comparator pull-ups are 4.7 kΩ. A long cable, high probe capacitance or a slow contact input may require a lower impedance, Schmitt buffer, termination or a revised layout. The Gerber check tests net membership and separation, not signal integrity or supply distribution.

## Direct winding comparison

Current and supply fail to fix the voltage across a winding. At 5.20 V with 120 Ω total resistance, both (119 Ω coil, 1 Ω loss) and (113 Ω coil, 7 Ω loss) draw 43.33 mA, yet see 5.157 V and 4.897 V. Both coil values are inside the cold nominal range. If the loss lies outside the voltage-sense nodes these histories are now separated. Unobserved losses inside the sense points remain a problem.

On each card P feeds K1 pins 1 and 10 through R1 from supply. Each comparator has plus input αP, α=10/(30.5+10), and minus input (D/c+Vref/d)/(1/c+1/d+1/e), with c,d,e=10,5,10 kΩ. D is the corresponding switched drain. A high output therefore detects

    P−D > 2 Vref + (1−4α)P

at nominal ratios. It is a lower threshold only. Require P in 5.05–5.25 V, effective resistor errors within 0.05%, Vref in 2.4975–2.5025 V, combined loaded input error including offset, bias, leakage and noise within ±7 mV, and at most 10 mV differential mismatch between sensed and actual terminals. These are **qualification requirements**. The ordinary LM393P and reference markings alone cannot establish them. Check actual reference current, recovery, ground shift, threshold and polarity under load. The nonlinear threshold is separately fractional-linear in each resistor and affine in each independent voltage/error. The 256 corners in load.py give 5.02310–5.10415 V. Thus even the lowest trip less mismatch exceeds 5.00 V. No protection against excess voltage is implied. Verify the upper limit separately. A transient shorter than propagation or outside the test window can escape.

## Coupled electrical stress screen

[Deck](Load.cir) · [Generator](load.py) · [All 144 results](load.json)

Two opposing linear windings, k=0.25 or 0.95, L=5, 50 or 250 mH each, R=112.5 or 137.5 Ω, equivalent path before FET of 0.55 Ω at 5.22 V, 0.70 Ω at 5.18 V or a degraded 7 Ω at 5.18 V. The 0.30 Ω common feed includes R1. Use trapezoidal and Gear integration. Both variants use level-one NMOS devices with body paths, gate and drain capacitances, a stiff 2.5 V reference, passive sense dividers and the nominal event width. The initial screen used a bidirectional TVS surrogate and 380 Ω total gate drive. The revised board uses four forward diodes in series from drain to P and 4750 Ω modeled gate drive including 50 Ω source. Component models and stress grid are hypothetical. The comparison changes both clamp and gate drive. It does not isolate their individual effects.

| Normal-path model across 48 runs each | Worst negative selected voltage | Peak absolute idle current | Selected test span |
|---|---:|---:|---:|
| Earlier TVS and fast drive | −12.421 V | 37.850 mA | 5.145–5.200 V |
| Fitted diode string and slower drive | −3.144 V | 8.267 mA | 5.145–5.200 V |

All 24 degraded revised cases stay below 4.958 V during test. The revised unselected winding still reaches **5.925 V transiently** in the normal grid. This needs measurement and assessment even with the lower current. A low modeled peak does not prove absence of secondary pickup. No real magnetic core, bounce, lot, temperature, harness, simultaneous-card supply network, LM393 time response or EMC model has been validated. Test the actual loaded assembly and reject it if any contract fails.
