# Multiscale Geometry and Learning · VI

**Rev A is a build package for a carrier-free magnetic implementation of the delayed native turn.** Three dual-coil relays hold the relationship, the updated target and the recovered target. A passive wiring change lets the same three cells expose the discrepancy of **each** write in one read. There is no analog carrier, powered latch, onboard processor or detector feeding decisions back into the circuit. The external operator selects and times commands. The hardware has not been built or measured.

[Build and qualification](BUILD.md) · [Parts](BOM.csv) · [Schematic](Schematic.pdf) · [Fabrication ZIP](VI-fab.zip) · [Theory](THEOREM.md) · [Electrical contract](ELECTRICAL.md) · [Offline atlas](atlas.html) · [Plate](plate.pdf) · [Evidence](SOURCE.md) · [Handoff](HANDOFF.md)

![Unpopulated Rev A KiCad render](board.png)

## What changed

1. A public two-rail bus passes the settled truth table yet can connect both coil commands during contact skew. The new banks isolate the destination. Every contact combination at the moving relay is admissible for the routing result.
2. The first two operations write N=XY and D=N XOR T. Remove X,Y before supplying T, then remove T. The third writes R=N XOR D. The record persists between operations by magnetic latching, conditional on real actuation and retention. A known stale coordinate can be overwritten directly from the other two.
3. If the local write discrepancies are a,b,c, J14 reads (XY XOR a, T XOR b, c). For fixed unknown winding order, one zero challenge determines all three reversals. Four challenges are necessary and sufficient to witness both transition directions at all cells from arbitrary initialization in the stated protocol. The cancellation identity holds for chains of arbitrary length.
4. For the earlier analog dynamics, a first-exit argument gives simultaneous lower bounds on peak and integrated squared forcing. Changing physical representations preserves the decoded service, not the field trajectory.

![Proof and circuit stress tests](plate.png)

## Costs under matched history

The task is a sequence of discrete inputs and reads with manual scheduling available to **all** implementations. X,Y are withdrawn before T, and T before inverse. No external history is available for restoration except the address of the suspect bit. This service does not test prediction on unseen data.

| Representation | Required or sufficient resources and qualifications |
|---|---|
| Deterministic state-space or minimal future-answer machine | Two distinguishable states after product, four after update. Two binary bits suffice using Boolean read logic. A three-bit parity representation attains protection of any one known erased cell. These counts are phasewise with phase supplied. |
| Binary threshold network | The same state lower bounds apply to binary recurrent coordinates. One threshold computes AND. For each XOR two thresholds compute sum ≥1 and ≥2, then one threshold of their difference gives XOR. Seven threshold evaluations suffice for product and two XORs, plus state writes, readout, clock and routing. A repair costs three more evaluations. No analog precision or weight-memory advantage is inferred. |
| Rev A | Three storage relays, six windings, six switched poles, six each of LED, resistor, diode and TVS, 15 headers, 6 trim shunts, 5 bank shunts and up to 2 active data shunts under withdrawal. A pulser with one FET and four resistors, source, generator, external sequencing and cabling are additional. Three 20 ms write pulses, 3 source-contact traversals and 3 bank settings per transaction. Each repair costs one write and two source contacts. Each powered scan costs a bank selection, three source contacts and a read pulse. Cold reads cost meter work. At ≥1 s spacing manual work dominates. |
| V reference | 104 generic transistors in cyclic Return.cir with a different interface, 110 in the source-free initialized Coast.cir. Neither number is a measured device cost. Rev A gives up autonomous timing and changes retention physics. |

At the rectangular 5.20 V, 53 mA, 21 ms budget three writes cost ≤17.37 mJ at J1 before edge, supply and instrumentation costs. No refresh is specified between operations. Retention duration and service life must be tested. Logic and package counts do not support a speed, energy or learning advantage.

## Reproduce

Inside the extracted Obelisk-Scale-VI directory, use the system tools in SOURCE.md. Install the pinned Python dependencies in an isolated environment. The playback directory needs write access.

~~~sh
sha256sum --check --quiet SHA256SUMS
python -m pip install -r requirements.txt
sh replay.sh
~~~

The replay uses a new work directory and prints its path. It builds the compatibility Rust interpreter offline from the bundled vendor tree, runs Lean, verifies the archived generator and barrier, executes the native fixtures including a false proof, checks 36 ngspice cases, runs the bench parser self-tests, and reconstructs the fabrication graph both before and after regenerating the PCB. Set CHECK_BROWSER=1 with Playwright and /usr/bin/chromium installed to exercise the offline atlas. CHECK_CAD=0 skips regeneration only, retaining the audit of supplied Gerbers. EXTRA_PYTHONPATH can locate a separate python-flint installation. The full tested command used CHECK_BROWSER=1 with default CAD checks. The release build uses python package.py from a branch checkout with the pinned Git objects and Cargo cache.

For a quick check with standard Python alone run python audit.py from this folder. This checks the exported copper against the **supplied** native results. Use the full replay to execute the interpreter. Open VI.kicad_pro with KiCad 9 to edit. Make generator changes in the design sources to keep the replay consistent.
