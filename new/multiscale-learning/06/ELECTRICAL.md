# Electrical contract and evidence

## What follows from the copper

audit.py reads the flat ZIP, compares it to the layer files and reconstructs the centerline graph in KiCad 9's specific orthogonal Gerber dialect. Tracks on different layers only meet through the Excellon plated holes. Each copper layer's pads and vias must match the drill set. The checker compares every pin pair with the schematic XML and coordinate table, checks mask opening centers, hole diameters and the profile, and computes inter-net spacing on the grid for the emitted circular and rectangular apertures. It does not depend on Gerber net attributes. KiCad separately checks schematic parity and clearance. Both schematic and layout share a pin plan, so neither can prove the manufacturer's pinout. This is why the independent contact and coil tests matter.

For the electrical graph close actual shunt pin pairs and relay contacts. Check both windings and every lit branch reachable from J1.1 without traversing loads. Treat each destination pole as an arbitrary two-bit set of connected throws. J8 and J9–13 therefore cover 16 destination configurations. Enumerate the eight old words and eight trim choices, with all data triples on J9 and J10, and check both read banks. This totals 25,728 cases, including repeats of irrelevant controls. The raw Rust turn fixture checks all eight compositions from every stale word. Contact faults in **sources**, accidental patch combinations and PCB defects are outside the healthy graph.

Assign upper weights as follows.

* 1.6 mΩ per 1.27 mm track step. Resistivity 0.020 Ω mm²/m and a finished 0.28 × 0.060 mm section give 1.512 mΩ per step. Require the effective section after etch.
* 10 mΩ per plated transition. A 1.6 mm long barrel of 0.35 mm diameter at 20 µm plating would contribute about 1.46 mΩ at that resistivity. Check the actual stack.
* 50 mΩ per complete shunt and 150 mΩ per closed pole. These are required low-level assembly limits. The Panasonic 50 mΩ initial figure is measured at **6 V DC, 1 A**. It cannot certify this contact service.

Sum a shortest path from J1.1 to the chosen coil and from the other end back to J1.2. The largest sum is 1.8552 Ω on J13. Allow up to 3 Ω measured end-to-end excluding the winding, to cover remaining solder, terminal, spreading and build variation. The budget counts the maximum source current on each series section even where part branches off into indicators. In a passive DC network with one source and sinks returning to that source, no edge current can exceed total supply current by potential ordering and conservation. Measure the sum of positive and return path voltage losses divided by feed current as a loaded cross-check. J14 and J15 have no intended coil, recorded as zero cost in the loop column only.

## Voltage, leakage and time

Require a regulated pulse measured at J1 of 5.16–5.20 V flat. The measured coil resistance window at 20 °C is 112.5–137.5 Ω. One selected winding, at most two LED branches during writing, the external bleeder and 0.10 mA allowance for other steady losses draw at most

    5.20/112.5 + 2×5.20/1782 + 5.20/9900 + .00010 < .053 A.

This intentionally gives the LEDs zero forward drop for current budgeting. Six bidirectional suppressors at the sheet's 5 µA standoff leakage would contribute 30 µA under those test conditions. Verify the aggregate on the assembly. The steady lower bound is 5.16 − .053×3 = **5.001 V**. Using route weights alone would give 5.061674 V. Neither is a guarantee of transient terminal voltage. A 4 Ω loop loses the 5 V guarantee, and a supply set to exactly 5 V has no path margin at all. The useful plateau must be verified at both ends of the selected winding. Nominal write time 20 ms, require the central plateau and test against the 10 ms manufacturer recommendation. At 21 ms and the stated flat bounds the energy budget for a rectangular write is at most 5.79 mJ at J1, plus any edges outside those bounds. Reads have at most three lamp branches, with no intended coil. Trigger, instrumentation, shunt work and supply conversion have separate costs.

The external fixture uses an isolated supply with actual switch, leads and shunt. At 5.19 V upstream the feed can spend 0.03 V or 0.566 Ω at 53 mA. Budget 0.22 Ω on sensing, ≤0.10 Ω at the FET and ≤0.20 Ω for the remainder. Verify loaded J1. The Infineon 35 mΩ maximum at 4 V gate is at 21 A, not a calibrated low-current value. VGS threshold alone cannot establish switch resistance.

Position changes only need occur at the destination. For the logical refinement require each qualified command to leave that cell in the indicated state after release, with all others unchanged, lasting to the next specified operation. No ideal bounce time, reversibility of a failed contact, or indefinite retention is deduced. In particular, DC resistance values alone are compatible with two different hidden mechanical outcomes. Even the lumped pair L and k need not be constant during pull-in. Substitution of a welded armature into a fixed RL circuit leaves every predicted electrical variable invariant and breaks the write. A post-release contact observation is an independent and necessary test in that model class.

## Finite-source sensitivity experiment

Pulse.cir is one generated deck. pulse.py runs 36 ngspice cases with a charged external reservoir **instead of** the regulated supply, a generic transistor with finite gate drive, 0.20 Ω lead plus 0.22 Ω shunt, 2 Ω path, two lumped indicator branches, opposed windings and back-to-back avalanche diode models. The external timing edge is specified. L ∈ {5,50,250} mH and |k| ∈ {.25,.95} are exploratory because no inductance surfaces were supplied. C and V start at (37.6 mF, 5.19 V), (56.4 mF, 5.20 V) or (2.2 mF, 5.19 V). These are simulation inputs, not additions to the build or a claim of measured SPICE parameters.

Over the 24 large-reservoir cases the lowest winding voltage between 1.2 and 21 ms was 5.04376 V, worst switch-off voltage −12.38688 V, and largest induced idle-winding current magnitude 13.01731 mA. Reservoir loss was 3.936–5.120 mJ. All twelve small-reservoir controls missed 5 V, down to 4.65232 V. No test of mechanical actuation occurs here. The reservoir version is allowed to droop, so its J1 waveform is **not qualified under the regulated build specification**. The idle transient motivates measuring both windings and subsequent contacts. A bidirectional clamp is intended to avoid a direct forward diode path under opposite drive. Actual peak suppression depends on both windings, wiring inductance and the diode curve. Verify on the article before extending duty cycle.

The bench scripts contain software fixtures for parser tests. No measurements are included or imputed. CAD validation, a simulated voltage trace, a passed CSV schema and physical qualification are four different conclusions.
