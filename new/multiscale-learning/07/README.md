# Multiscale Geometry and Learning · VII

**Rev B runs from DC, selects its own winding, ends its own pulse and checks whether the requested contact moved.** Seven magnetic cells retain the next request as well as the relationship. On a new device the compiled program commissions itself using internal challenges. In service the data source supplies XY and a later T. It never specifies an operation, coil, pulse time, correction address or answer.

**Build status** · Fabrication and firmware package, unbuilt. All execution results here come from software. No purchased parts or fabricated measurements.

[Build and flash](BUILD.md) · [Manufacturing ZIP](VII-fab.zip) · [Firmware](seven.hex) · [Source](seven.c) · [Schematic](Schematic.pdf) · [BOM](BOM.csv) · [Offline guide](atlas.html) · [Theory](THEOREM.md) · [Electrical limits](ELECTRICAL.md) · [Evidence](SOURCE.md) · [Handoff](HANDOFF.md)

![KiCad rendering of the unpopulated board](board.png)

## What the added cells buy

The controller must distinguish empty, two pending relationships and four completed answers. At minimum distance four, seven binary positions are necessary. The optimal cuts form the Fano plane. Every pair of committed records differs in exactly four cells. The three physical comparison bits are N=XY, D=N XOR T and R=N XOR D. Pending records reuse positions under a phase bit. At power-up the controller infers the phase from the corrected magnetic pattern. Each internal tap omitted from the scan hides a particular double change. The final tap also needs an independent check against a spurious read.

A completed word can be reused after power is removed, conditional on magnetic retention and guard integrity. A pending word requests the delayed target after reboot. A reset while a replacement is uncommitted discards that operation and asks for fresh data. There is no rollback log.

![Distance, observation loss, boot tests and supply risk](plate.png)

## Evidence obtained

* The programmed controller is an ATmega1284P, using a local crystal, timer compare, on-chip ADC and watchdog. The image includes 2,404 text bytes and 18 initialized SRAM bytes in the linked ELF, plus two EEPROM locations for commissioning and validity. It requires stack and peripheral state. No set/reset direction table or permanent digital copy of the payload is used.
* [Boot results](exercise.json) cover all 128 initial magnetic patterns under a valid guard. Seven pass, 49 single changes are repaired and 72 are rejected. All 147 ordered-by-center double corruptions land in rejected patterns. There are 21 unordered pairs of positions per original. All eight live and eight pending-resume cases match the Rust turn. Nine additional fault cases stop. Simulated CPU lock during an active pulse leaves hardware cutoff at 19,993 ticks. [Example trace](simulated.log) includes the automatic factory run and live 111. These are simulated pins.
* [Copper audit](audit.json) checks 410 component pads across 89 nets, 14 winding routes, 128 two-rail traversals and single-open cases. ERC, DRC, schematic parity and unconnected pad counts are clear. None of these tests measures a solder joint.
* [Pulse results](load.json) show how the current monitor can miss excessive path loss. One more independent voltage or resistance measurement is necessary even in the scalar DC example. The package includes a receive-only UART logger and a scope capture checker.
* [Lean](Seven.lean) and [native closure](closure.json) verify mathematical components. The ADC, GPIO and boot behavior have separate engineering tests. There is no derivation of new learning performance, quantum hardware or the full historical 18-mode trajectory.

## Costs with the same data history

For every implementation count the input pair, delayed target, power-cycle state, phase outputs, decoded answer, one unknown cell repair and all two-cell rejections. The code minimum concerns independent binary state positions carrying these seven meanings. A separately supplied phase reference changes this task.

| Implementation | Paid resources |
|---|---|
| State-space or future-class machine | Seven logical states, at least three binary state coordinates before redundancy. With the stated binary upset model, at least seven protected positions plus a decoder, actuator, measurements, sequencing and the same commit policy. A software FSM can use the same code. |
| Binary threshold network | The same protected state lower bound. With ±1 inputs each of seven centers can have one threshold detector for radius one (signed agreement sum ≥5). Seven detectors and seven OR thresholds suffice to present a corrected word, with an additional valid OR and gating against invalid writeback. This counts 49 first-layer signed connections. Product needs one threshold, each XOR can use three. Clock, retention, handshakes, thresholds, error sensing and routing remain additional. |
| Rev A | Three magnetic cells, known bad address only, manual banks and external pulse service. Cannot meet the new protected phase contract without adding state and control. |
| Rev B | Seven latches, 14 winding paths, 14 MOSFETs, 14 TVS parts, two decoders, seven contact permutations, MCU, reference and oscillator. 123 mounted positions including headers. Two persistent control bytes, one DC supply, optional read-only diagnostics. Eight changed bits per complete ordinary transaction, 8–16 pulses under the unknown-order model, plus scans and any corrections. At least one second is allocated after every pulse. |

At 5.20 V and 53 mA for 21 ms, rectangular winding-branch input is bounded by 5.79 mJ per pulse within those assumed limits, up to 92.61 mJ for sixteen pulses before edges. Add logic and sensing power, gate charging, wait time, supply conversion, factory test and any retries. The controller continues to consume power while scanning. Only passive retention is unpowered. No speed, lifetime or energy advantage is inferred.

## Replay

Extract Obelisk-Scale-VII.zip and enter its directory. Use the tool versions in SOURCE.md. On Debian the additional build packages include gcc-avr, binutils-avr, avr-libc, libsimavr-dev, libsimavr2, libelf1t64, g++, ngspice and KiCad. Install the Python requirements in an isolated environment. A C compiler and writable build area are needed. To rerun the optional GUI checks provide Playwright and Chromium at /usr/bin/chromium.

~~~sh
sha256sum --check --quiet SHA256SUMS
python -m pip install -r requirements.txt
sh replay.sh
~~~

The full test command used CHECK_BROWSER=1 sh replay.sh with SIMAVR_PREFIX set to the local Debian extraction's usr directory, its library directory on LD_LIBRARY_PATH, the tools on PATH, and REPLAY_PARENT pointing to scratch. Exit status 0. Default CHECK_CAD=1 regenerates the manufacturing files in scratch. CHECK_CAD=0 skips regeneration while retaining the copper audit. Rebuild the distribution from this checkout using python package.py with the pinned objects and populated Cargo cache. Inside the release Cargo uses its vendored tree offline.

For a quick read-only check use python audit.py and python record.py simulated.uart. For actual hardware, read BUILD.md first. Do not treat example telemetry as a device certificate.
