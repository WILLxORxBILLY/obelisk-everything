# Rev A · bench prototype

**Unbuilt release.** The board can be ordered and hand assembled from this directory. No production yield, actuation, retention or current has been measured here. First build one. The relay's low-level contact service and switch-off waveform require qualification on the actual parts. Keep away from magnets and shock. Use isolated, current-limited low voltage only. Never attach mains or external loads to any contact.

[Board](board.png) · [Schematic](Schematic.pdf) · [BOM](BOM.csv) · [Fabrication ZIP](VI-fab.zip) · [Signal map](pins.csv) · [Electrical limits](ELECTRICAL.md)

## Fabrication and assembly

* Use VI-fab.zip as a flat set. Two-layer FR-4, 152.40 × 111.76 mm, 1.6 mm, **2 oz finished copper on both layers**, plated holes, solder mask both sides, front white legend, ENIG. Order against the Edge.Cuts centerline. KiCad’s job extents include the 0.05 mm profile stroke. Send both drill files in mm, no mirroring. Ask for electrical test. Require 0.32 mm nominal routes, ≥0.28 mm finished width, ≥60 µm copper, ≥20 µm hole plating, 0.20 mm clearance capability, 0.35 mm plated via capability. Confirm hole sizes as finished PTH and acceptance of 0.05 mm mask expansion. Confirm the fabricator can hold the relay land pattern ±0.1 mm. Use insulating mounting hardware.
* The Gerber stack has 221 plated holes including 32 vias, plus four 3.2 mm NPTH. Before ordering, check the vendor preview against board.png and try the actual components on a 1:1 print or drill coupon. The library is project-local. The schematic symbols are labeled pin blocks with passive pin types. ERC alone does not check polarity. The board rendering shows bare copper under the mask, without populated models.
* Top view throughout, labels upright. Check the unpopulated board against pins.csv before soldering. Probe continuity and isolation, especially P to GND. Verify each loose winding resistance at 20 °C. Check 1–5 and 10–6, not 1–10. Drive one winding at a time. Coil A takes positive on 1 and negative on 5. Coil B takes positive on 10 and negative on 6. Identify which coil yields which state by continuity, never by guessing from the shipment. Use a suppression part across each coil during loose testing.
* Fit R1–6, D1–6, Z1–6, headers, LEDs, then relays. Confirm actual lead fit and body clearances before bending or soldering. The 1N4148 cathode stripe goes left on the square pad. Each LED cathode likewise goes left. The two devices face opposite electrical directions. Z parts must have the bidirectional **CA** suffix. Observe manufacturer lead-forming restrictions and support the lead during bending.
* K1–3 use the standard straight-pin dual-coil package. The manufacturer's **bottom view** becomes pin 1 at lower left and pin 10 at upper left here. Stripe left. Lower row 1–5 left to right, upper row 10–6. Verify against the actual locator and coil pairs before soldering. Panasonic lists hand soldering at tip ≤350 °C for ≤3 s. Avoid ultrasonic cleaning. Check for bridges, especially at J2–4. Verify the isolated 3–2 and 8–9 connections in state 0 and 3–4 and 8–7 in state 1. The opposite outputs must remain open. Check both poles in both directions under representative low-level load. Reject false closures, anomalous contact drops, double pickup, or changes after switch-off.
* Keep the J1 cable visibly keyed by color. Disconnect it before touching shunts. Never plug the supply into the shunt field. A wrong patch can operate the wrong winding or both windings. There is no onboard reverse-polarity or simultaneous-coil interlock.

## Build the driver on separate perfboard

Use a floating current-limited bench supply, a single-shot logic pulse generator and the following external parts. Set the supply **off** for wiring. No power reservoir is needed for this build.

~~~text
isolated +5.19 to +5.20 V ─────────────── J1.1  (+ upper)
                                 │
                              10 kΩ
                                 │
                          ┌────────────── J1.2  (− lower)
                          │
                       D 2 (also tab)
0 to +5 V ──270 Ω──┬─G 1  IRLZ44NPbF
                   │   S 3
                100 kΩ   │
                   └─────┤
                       0.22 Ω   Kelvin sense
                         │
supply − and generator 0 ┴── fixture reference
~~~

The 10 kΩ goes across J1. The 100 kΩ goes gate to source. Use 1% resistors, ¼ W or higher, with a low-inductance ½ W sense resistor. Use short insulated leads, an insulated tab and a separate pair of sense wires. Wire by pin numbers in the Infineon drawing. The generator sees only the gate network. Set 0–5 V **as measured into high impedance**, 20 ms high, one pulse per trigger, normally low, no negative offset. A generator set for a 50 Ω termination may double its output when unloaded. Confirm VGS high 4–5.25 V and low near zero. Limit the supply to 80 mA. Check first on a 120 Ω ½ W dummy across J1. Adjust under load to meet the J1 limits. Disconnect before swapping in the board.

J1.2 is a **switched node**. Do not bond it or any coil terminal to earth or supply negative through a scope clip. Use isolated differential probes or a suitable isolated recorder. Measure J1.1 minus J1.2, coil 1 minus 5, coil 10 minus 6 and shunt voltage divided by calibrated resistance. Include probe loading and use sufficient resolution. Check the drain transient separately. Reject drain excursions outside the part ratings. A simple flywheel diode may load the coupled winding. Do not substitute one for the bidirectional clamps without requalification. Turn off the supply and unplug J1 after each command, wait ≥1 s between writes and verify release before repatching. Repeated reads can use the same brief pulse, captured electrically or on video. J14 and J15 are contact reads and can instead be probed cold.

## Operate the board

1. J2, J3, J4 are **vertical** calibration pairs. Begin all in A, each with 1–3 and 2–4 shorted. B is 3–5 and 4–6. Always move both together with power removed. Never bridge across a row here.
2. J5, J6, J7 set X, Y, T. Upper shunt 1–2 means 0, lower 2–3 means 1. Leave unused data headers empty.
3. Select **one** of J9–15 by bridging **all five rows horizontally**. Pins 1–2, 3–4, 5–6, 7–8, 9–10. All other banks and J8 empty. Use five separate narrow caps, or move them together in an insulating carrier. J15's last two pairs are parking spots. The only alternative is J8 alone with one horizontal cap. Never combine banks.
4. Apply a single verified pulse for each selected operation. J9 needs X and Y only. Remove X and Y before J10. J10 needs only the new T. Remove it before J11. Later operations use no data shunts. The relay retains its position with all leads removed. Do not count an LED that flashes as the new destination state. It may be indicating the path that selected it.

| Bank | Action | Energized indicators by pair N D R |
|---|---|---|
| J8 | Force a bit, rows from top N0 N1 D0 D1 R0 R1 | none |
| J9 | LOAD N from X AND Y | none |
| J10 | UPDATE D from N XOR T | command, —, — |
| J11 | RETURN or FIX R from N XOR D | N, command, — |
| J12 | FIX N from D XOR R | —, D, command |
| J13 | FIX D from R XOR N | command, —, R |
| J14 | Prefix parity | N, N XOR D, N XOR D XOR R |
| J15 | Direct read | N, D, R |

Left lamp of each pair means 0 and right means 1. Require exactly one per active pair and none per idle pair. A blank or double is a failure. For independent cold reads disconnect the supply and all instrumentation, fit just the trims and J14 or J15. Measure from J1.1 to the **left lead of R1 through R6** with a floating low-voltage resistance instrument (≤100 mV compliance). Compare pairs R1/R2, R3/R4, R5/R6. Require exactly one path below 5 Ω per pair and the other above 1 kΩ. Remove the meter before powering. This tests continuity without relying on brightness. Validate the limits on the actual board.

## Acceptance and falsifiers

* Copy logic.csv and parts.csv into a separate run folder. Log part lots, serializer or board ID, ambient temperature near 20 °C, fixture settings, cap positions, instrument IDs, calibration, measurement errors, settle times and trace files. Do not overwrite the distributed blanks. Use named traces relative to the working directory. The tools check the records, not the identity or authenticity of instruments.
* With trims A, execute four rounds X Y T = **000, 110, 001, 000**. Each round uses J9, J10, J11, J14, J15 with the input withdrawals above. Write down the three actual bits of each read. Let the first J14 be abc. Across the tour J14 must be abc, (1−a)bc, a(1−b)c, abc. J15 must equal the successive differences of the three prefix bits starting from 0. Any inconsistency stops the test. Inspect actual switching on both poles. Then change to B only for the positions reporting 1 on that first J14. Leave the others at A.
* With calibrated trims test all eight triples as listed. For each, use J8 to force the opposite of N, read it back, reconstruct with J12, verify both reads. Repeat for D with J13 and R with J11. Each trial starts from the repaired word. A dash in the J14 column of a flip row is written literally as a single minus sign. After the final repaired 111 trial, unplug everything for at least one hour, then read again. The expected final J15 is 101. A longer lifetime requires separate evidence.
* For each winding collect both transition and repeat writes, including J8 and every applicable routed path. Record extrema with uncertainty in parts.csv across the applicable trials for each calibrated logical command. The shunt caps include both header interfaces. Measure complete path loss under load including solder and contact drops. Use four-wire measurements where necessary. A trace entry may name an index of raw files. Require observation after removal and again before the next write. Record actual idle-coil voltage and reject unintended motion of any relay. The 18 V peak screen is an engineering stop criterion, **not** a winding insulation or reliable-actuation guarantee.
* Use trace.py separately on **each write**. Export CSV with header `time_s,j1_V,active_V,other_V,feed_mA`, ascending seconds, ≤10 µs sampling steps, ≥2 ms before and ≥101 ms after. Use faster captures to check edge spikes, bounce, shunt common mode and aliasing. An example invocation with absolute instrumentation errors is `python trace.py trial.csv 0.005 0.5 0.000001`. Replace errors with defensible values. The checker evaluates sampled points, skips the outer 0.2 ms of each edge in the plateau test, screens late idle voltage and off tails, and integrates signed input energy. It cannot establish what happened between samples or infer position. Reject failures and inspect the traces even on success.
* Finally run `python qualify.py run/logic.csv run/parts.csv` from the directory resolving the trace names. For each scalar report a positive uncertainty whose entire interval lies in the specified range. The parser requires all 61 logic rows and 95 measurements with nonempty evidence files. It cannot replace the separate waveform, low-load, continuity and motion checks. No populated board is accepted by this release.
