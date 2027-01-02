# A turn carried by charge alone

## What is actually removed

Coast.cir is a finite initial-value problem. After preparation the circuit has **no voltage source, current source, data waveform, clock signal, sensed transition, controller, behavioral gate or independent measurement process**. It contains 110 enhancement-mode nMOS devices, resistors and capacitors, including reciprocal gate-drain capacitances. A charged tank powers the network. Discharging capacitors determine windows in which facts can propagate. The prepared target is electrically masked from the update until later. Its value is already in the initial state. Return.cir tests a different contract with a genuinely later target supplied through a finite impedance, and repeated overwrite and repair. That deck explicitly pays for external commands and a supply.

The computation is the same native delayed experiment as IV. Given controls x,y form n=xy. Later write d=n⊕t. After the target drive disappears, recover r=n⊕d=t. The receiver has no direct target connection. Each of n,d,r can in turn be erased and regenerated from the other two. This realizes the settled comparison layer. For the original rate equations see [FIELD.md](FIELD.md). There is no claim that silicon implements every point of the 18-mode trajectory.

## Comparison, collision and physical repair

A single low rail confuses an absent fact with a learned zero. Destructive consequences follow when a rule consumes zero before the source is ready. Use two affirmative assertions per bit, zero and one. Both low means unknown. This is minimal for a blank and two possible facts using monotone binary flags with no deletion during a write. The two learned states must be incomparable above the blank. One flag has no such pair. Contradictory assertions are outside the contract.

Each assertion F has its own opposite node B. Each rule has a node A. The following equations describe the settled states of resistor-loaded transistor nodes, each with finite capacitance.

    A = NOR(clear of destination, B of each premise)
    B = NOR(F, all rules concluding F)
    F = NOR(B, clear of destination)

In hardware every listed argument is the gate of one nMOS pull-down in parallel on the output node. No series logic stack or abstract current comparator is used. External premise complements are simple one-transistor inverters. On the charged deck the two target lines are formed by NOR(wait, complement of charged target lead). Source and drain polarities, two-rail coding and routing are supplied design information.

Four input rules form n, four form d from n and the external t, and twelve rules complete the even parity triple n,d,r in all three directions. Clear blocks the corresponding write rules and discharges both F nodes of the selected bit. Other bits remain powered. The device derives a contact from the voltages of the other two. Probes of the output files are passive simulation diagnostics. Each F drives a 2.2 MΩ load as well as its own feedback gate.

**Closure lemma.** Begin with blank or consistent stored facts, no contradictory input requests, and external inputs rising from blank only on their intended rails. Every rule for a wrong fact has at least one false premise or is inhibited. Its A stays low. The wrong F therefore stays low and its B stays high. This simultaneous invariant follows by the first exit argument below. A true premise may be lost during an erasure but never turns into its opposite. Once enough correct premises persist, the relevant A rises, B falls and F rises. With F high and B low the latch sustains itself after its premises vanish. Induct on rounds of derivation. A fact that never belongs to the logical closure cannot spontaneously appear from blank, by the same invariant on the complement of closure. Hence the settled network computes the least closed set. Arbitrary relative gate delays are harmless given the required dwell and reset bounds. This is a bounded-delay implementation.

Every single missing member of the triple is forced by the other two. Two missing members leave two possible words. Three positions are minimal for four possible payloads with single known erasures, since two remaining bits must distinguish four words. This corrects a *known blank*. An arbitrary polarity flip is different. The received triple 100 has three neighbors at distance one among the four even words. There is no canonical single-error correction.

## Component inequalities

The following sufficient envelope is a separate mathematical claim about currents and lumped capacitances. margins.py checks the numbers with real balls. The netlists are independent level-1 simulations of examples. A fabricated part would need measured bounds including stray charge and thermal behavior.

Use volts, kΩ, mA. For a logic node with capacitance Cᵢ including incident mutual capacitances Cᵢⱼ, set

    qᵢ = Vᵢ − Σⱼ (Cᵢⱼ/Cᵢ) Vⱼ,
    Cᵢ qᵢ′ = (S−Vᵢ)/Rᵢ − Σ MOS currents + disturbance.

Assume 100–130 pF total, nonnegative constant mutual fractions summing to ≤.02, 42–52 kΩ pull-up, rail S in [3,3.5] and per-node current error ≤2 µA including any DC output load. A 2.2 MΩ shunt spends at most 1.75 µA of this budget. The two main graphs have at most 13 incident gate-drain capacitors per logic node, each ≤.15 pF. The scale experiment uses ≤34 of .05 pF. Extra voltage-dependent capacitances must fit within the bounds or be charged separately.

Take q in [−.12,3.75]. The voltage offset is <.08 by the maximum norm inequality, since 3.75/.98<3.83 and all timing and external nodes also satisfy the voltage bound. At either outer face pull-up current points inward with more than 2 µA headroom. Channels are dissipative with the sign of the drain voltage. Thus V stays between −.20 and 3.83. The certified low and high boxes are q≤.35 and q≥2.5. They imply V<.45 and V>2.4 respectively.

Require cutoff when a gate is low, apart from the leakage allowance. For a conducting input require at least .15255 mA for V≥.27. These follow in the specified square-law model with β≥1 mA/V², nonnegative channel length modulation and zero body coefficient. For ordinary wiring use threshold .72–1.3. For the charged variant use 1–1.2, allowing external timer levels ≤.75 and ≥1.9. Even the possible reverse-source offset .20 leaves a low input below threshold. A true input has overdrive ≥.7. The current at .27 is at least .7·.27−.27²/2 in mA, increasing to saturation.

* With any high input the worst discharge to .35 takes ≤130 pF·3.4 V / (.15255−3.5/42−.002) mA, less than 7 µs. It stays low while enabled.
* With all inputs low the comparison charging voltage is at least 3−.08−52·.002=2.816. The worst RC time is 6.76 µs. From −.12 to 2.5 takes <16 µs. It stays high.

Use 20 µs per logic level. A single rule plus latch takes ≤60 µs from premise complements. After 40 µs of common clear, F and all write terms have gone low and B high, regardless of the stale state. Clear is also applied to the terms so that erasure removes the evidence on the complementary node. On release an intended true assertion may start forming at any point in the transition band. The wrong one remains inhibited by a false premise.

### External cyclic experiment

Return.cir has 38 logic nodes and 104 transistors. The drive pins have 2.2 kΩ series resistance and 120 pF shunt capacitance plus feedthrough. A full 3 µs boundary ramp followed by 2 µs suffices to reach a valid level by the same comparison, using rail commands of 0 or 3.1–3.49 V. An independent supply through 4.7–10 Ω drives 470 nF. At S=3 the supply delivers at least 10 mA against ≤3.7 mA of load. At S=3.5 the reverse margin is at least 1 mA against ≤.33 mA.

All times in the following schedule are µs relative to the transaction, after a 10 µs startup. Each transaction lasts 1,320. First clear all, release n,d at 90, present x during 120–290 and y during 150–270, then t during 390–520. Release r only at 610. Clear n during 730–810, d during 910–990 and r during 1090–1170. No further data input occurs. Every erase has time to blank both rails and every recovery has two remaining witnesses. The nominal run and three perturbations check all eight triples sequentially without reinitializing the simulated capacitors. The four settings are specific tests. The interval argument supplies the sufficient ranges.

### Charged autonomous experiment

Coast.cir adds four gates and six MOSFETs to mask an already prepared target. Supply initial conditions are 3.32–3.38 V on 4,700 µF and 470 nF separated by 4.7 Ω. There are at most 42 pull-ups. With the tank minus rail voltage between −.003 and .020, the difference has inward drift at both ends. At .020 the resistor supplies 4.255 mA against ≤3.7 mA. At −.003 its reverse current exceeds .63 mA against ≤.33 mA. The much larger tank capacitance makes even an additional .1 mA tank leakage harmless for these signs. Over 100 ms the tank can fall by less than (20/4.7+.1)·100/4700 V. A first-exit argument gives S in [3,3.5] throughout. This is a finite reservoir guarantee.

Ten 1 µF timing or data capacitors have initial normalized charge 3.31–3.39 on asserted lines and within .005 of zero otherwise. Assume time constants within 2.1% of nominal, coupling fraction ≤.00002, parallel disturbance ≤5 nA and resistance ≤57 kΩ. Comparing the normalized charge equation to free discharge shows that V differs from q(0) exp(−t/τ) by <.001 V, including offset at both ends. Each hot line is above 1.9 until half its nominal time constant and below .75 after 1.6 times nominal. A cold line never becomes high. These conservative windows allow the following autonomous order.

| Hot line | Nominal τ in ms | Guaranteed high through | Guaranteed low from |
|---|---:|---:|---:|
| Clear n and d | .18 | .09 | .288 |
| One rail per x and y | 1 | .50 | 1.6 |
| Mask on t | 4 | 2 | 6.4 |
| Selected target reservoir | 15 | 7.5 | 24 |
| Clear r | 55 | 27.5 | 88 |

Wrong primary inputs are cold and their complements have settled before reset ends. The mask holds t low until both controls are gone. After the mask releases, the target encoder, inverter and write path have more than enough overlap. The target is gone before the return is enabled. All 24 trajectories hold the recovered triple at 89–100 ms. In this variant no external instruction is delivered after initialization. It still spends initial charge, a prepared graph, a tolerance-bounded order of decays and positive physical evolution. Reuse past the tank lifetime needs recharge. A fresh target chosen online requires the cyclic interface.

### Energy boundary

At least six latch nodes are low in a valid three-bit word. The six pull-ups alone dissipate at least 6(3−.45)²/52 > .75 mW under the voltage contract. Thus a finite initial-energy system of this kind cannot guarantee unbounded retention at these levels. More generally, integrate the power balance over any proposed horizon. Zero further supply implies total load dissipation cannot exceed the initial recoverable energy. A reservoir selected for one horizon does not supply a new act for free. The 10 µF negative control loses every valid high level. This finite-power obstruction is architecture-specific.

The two decks measure different resources. Return.cir draws about 61.36 µJ from the nominal supply over eight transactions, plus input pin work. Coast.cir starts with about 26.37 mJ in the nominal tank and spends about .624 mJ of that in a single 100 ms run. Report preparation, static hold, unused stored charge and recharge separately. The traces use idealized lumped parts and measured simulation voltages, with no claim of silicon yield or lab verification.
