# Blueprint 25 · Derive the controller

[Proof and countermodels](REPORT-25.md) · [Interactive atlas](visual/index.html) · [Print plates](visual/plates.pdf) · [Assumptions and costs](LEDGER.md) · [Rebuild](REPLAY.md)

Start with the original E/U eight, [comparison and case bank](contract.json) and the stated installation and continuation obligations. The [compiler](compiler/make.py) invokes [the historical Swift Core](core/README.md) and the unchanged `.obl` interpreter. It generates [47 circuit outputs](native/DeriveControl.obl), an [executable native panel](native/ApplyControl.obl) and an [occupied Rust gate](generated/service.rs). The previous controller file is unnecessary. Its independent reconstruction matches every byte.

The main result is the **any-completion lower bound**. For this fixed-inventory service, even a restartable machine required to give just one complete valid suffix must preserve the entire 60-state legality quotient, or the 85-state quotient for a signed answer. Exact unlabelled undo requires 231 recoverable prefixes, 59 at the busiest grade. Under independent late target and witness faults with unknown initial orientation, 103 demands fit one identical signed bank.

For insertion into arbitrary left and right contexts, the [direct composition law](compiler/law.py) yields 328 legal or 453 signed behaviors including failure. [Native progress](native/Progress.obl) determines which choices are unique conditional on taking a step. [Stopped worlds](native/Stopped.obl) explain why it cannot cause one. No physical reference, scheduler or dictionary operation was added.

Run `python3 -Bu replay.py --browser` with the [listed toolchains](REPLAY.md). The [build log](evidence/build.log), [Lean verification](lean/checks.log), [native mutations](evidence/native.json) and [atlas audit](visual/audit.log) are included.
