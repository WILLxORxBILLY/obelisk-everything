# Report 31 · Replay and evidence

[Proof](REPORT.md) · [Reusable lemmas](Family.md) · [Crossing](Crossing.md) · [Offline atlas](atlas/index.html) · [Checksums](SHA256SUMS) · [Handoff](HANDOFF.md)

Use `bash replay.sh` in this directory or `study/after/close31` of the archive. This invokes the complete [Report 30 chain](../rigid30/README.md), then checks the new files. Alternatively run that prior chain from `../rigid30`, compare its standard output with [prior.log](prior.log), and run `bash replay.sh --current` here. No external data are needed to open the self-contained HTML. The archive includes the research files. The command-line checks also require compiler installations and the specified historical Git objects.

## Inputs and checks

Use the same REPO, SWIFTC, BIN, FAST, M, V6, Mathlib and PATH settings as [Report 30](../rigid30/README.md) for the full chain. For the current part, use the following inputs.

* Set REPO to the absolute path of an Obelisk Git checkout containing `b2f02922558bfaf4bf1c8ac11f0aa12c6337d578`. Set SWIFTC to the absolute Swift compiler path (6.0.3 Linux, GNU ld.bfd). The inherited [build wrapper](../dynamic23/finite/original.py) checks the three pinned Swift sources before adapting Darwin imports to Glibc.
* Supply BIN and optionally FAST as absolute paths to the [native CLI](../../native/README.md). Reference release FAST SHA-256 `45f6f01dcac34db0d9a26ef97249276a8e982f1f75c64c02de4c21cc1eec4c03`. The [harness](../closure21/native.py) checks the source digest and verdicts. It adds a reversed verdict after every original one and requires each reversal to fail with unchanged values and evidence.
* Use Lean 4.36.0 Std, Python 3.12, GNU C++17 with assertions on, coreutils, Bash and Playwright with Chromium at `/usr/bin/chromium` (override with CHROMIUM). Exact PNG replay depends on the same renderer and fonts. Every result log is compared as text.

| Evidence | What is checked |
|---|---|
| [Core](core.py), [data](core.json), [log](core.log) | All 110 support tables and affine lifts. Low residual bit 0 is redundant in the menu. Bit 2 is the uniquely least repair. Each solver batch preserves entire coarse fibres. Each `hits` triple gives two conflicting twelve-bit words and the batch size. Solver and application bytes are hashed after exact comparison across two runs. Importing the pinned wrapper also runs its original three requests. |
| [First use](First.md), [counts](rect.csv), [route list](routes.csv) | Every nonvertical direction tested against three residual directions. [Ledger](ledger.py) independently recomposes all 125 supports and counts the first applicable proof once per ID. |
| [Local tests](single/README.md), [one pair](one/README.md), [two pairs](two/README.md) | Python and C++ finite obstructions. Includes a full-rank affirmative control and single-entry reversal, missing directions, repeated gates, all coupling maps and rank-sensitive endpoint transfers. These checks use bounded explicit tables. |
| [Crossing](Crossing.md), [control](cross.py), [exact rows](cross.json) | Six-product isolated prefix on 7,776 presentations, three missing-by-parity points, all 16 cross polars. The installed instance supplies the actual linear readings as input columns. Each is reconstructed from cells by Core replay. Targets and witness filters in the harness are excluded from the operand list. |
| [Rect](Rect.lean), [Cross](Cross.lean), [Single](single/Single.lean), [Four](one/Four.lean), [Peel](two/Peel.lean) | Boolean, algebraic and conditional implications with axiom logs. In particular `Crossing.price` is the last arithmetic implication given both bounds and exclusion. The general rank and gate proofs, reduction to these cases and exhaustive programs are outside Lean. No additional axioms. |
| [Native](native.log), [single](single/check.log), [one](one/native.log), [two](two/native.log) | Eight files with 49 satisfied judgments and 49 failed opposite judgments. The 4,454-product program itself is [Report 26's](../fives26/native/README.md), tested on 256 native rows and audited symbolically on all 2⁴⁰ assignments in the inherited chain. |

## Visual checks

[Source](view.html) · [Renderer and checks](atlas.py) · [Profile ledger](atlas/ledger.png) · [Multiplicity](atlas/support.png) · [Product counts](atlas/cost.png) · [Endpoint counts](atlas/endpoints.png)

Select a numbered profile, address and solver batch, then inspect the separate crossing, cost and endpoint views. All addressing starts at zero. A count of absent rows does not estimate error probability. The chart lengths encode exact gate counts or shares of enumerated extensions in the selected case. A successful extension in the positive control counts a representation passing the test. The visualizations cannot certify the written reduction, authenticate a physical source or estimate discovery time from state counts.
