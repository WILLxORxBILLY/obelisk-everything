# The missing connection

**Origin 74–75** · [Reviewed tip 903b2aaf](https://github.com/WILLxORxBILLY/obelisk-everything/tree/903b2aaf61d9b33f5c8a7ea1db4a243c593c6c6c/new/relational-origin) · [Offline explorer](passage.html) · [Replay](passage/replay.sh)

The original language cannot make a chosen physical connection indispensable. Even the complete behavior of a reusable system can survive changing the connection. The strongest positive result in this round comes from asking which residents are necessary **in every explanation of an observed change**.

* [74 · Otherness and reuse](REPORT-74.md) gives the same-trace countermodel, the three-actor comparison bypass, the exact span of the future tests and the sharp symmetry cost of avoiding an actor. For the full alternative menu, bypass by deterministic equivariant effective turns must retain $r-1$ bits of orientation at the common intermediate target.
* [75 · A role, a path and an encounter](REPORT-75.md) derives a necessary outgoing use of a slot from its absence changing a span. In the original gate the two endpoint banks can force that use while failing to force a direct encounter. The protected witness and the temporarily writable witness have different causal implications.

![A five-write explanation with no path from the current A input to X](evidence/pa-bypass.svg)

Read left to right. The marked path from the current A input never reaches X. W already depended on the earlier opening. At the third transfer W can provide the same signed actor, even though the first outgoing write from A is still to come. The larger writable experiment restores all signed values. This is a control on replacing continuous custody by final equality.

[Direct](evidence/pa-direct.svg) · [Five direct](evidence/pa-repeat.svg) · [Relay](evidence/pa-relay.svg) · [Swap I](evidence/pa-exchange.svg) · [Swap II](evidence/pa-exchange2.svg) · [Perturbed input](evidence/pa-flip.svg) · [Protected W](evidence/pa-hold.svg) · [Gate](evidence/pa-gate.svg) · [Plane](evidence/pa-plane.svg)

## Proof dependencies

| Starting information | Deduction | Additional scope |
|---|---|---|
| F1–F8, F15, F18–F22 | Which comparison directions have to survive reusable total turns | Specified comparison view, actor menu and full input space |
| F12–F17 and [original words](SUCCESSION.md#source-ledger) | A hidden change of wiring can preserve all specified distinctions | A wiring-sensitive trace would change the formulation |
| [67](REPORT-67.md) and the two local ordered banks | A changed span after removing a slot certifies outgoing use of the slot | Fixed roster, only positive writes with resident operands |
| Independence, or the actual first hit with W untouched | A contribution from current A reaches X | No extra inputs, role changes only by the stipulated steps |
| Only X writable | A acts directly an odd number of times | No conclusion about physical delivery from abstract names |
| [71–72](SUCCESSION.md) | Exclusive discharge and continuing attachment | Working connections, admissible deliveries and release rules must be specified |

The firing law, authorized actor availability, source of the original bank readings and rights to open, write silently, refuse and close are not derived. The sign change after W opens is a separate input for distinguishing two functions. It supplies no physical probe. No schedule, clock or distribution occurs in the proof. The traces shown are test inputs.

## Replay

From this directory at the committed tip run `python3 direction/bundle.py /tmp/Origin-passage.zip` with a new output name. Extract the resulting archive in an empty directory. At its root run

```sh
(cd native/w/fundamental/rust && cargo build --locked --release)
export B="$PWD/native/w/fundamental/rust/target/release/obelisk-lang"
cd new/relational-origin
bash passage/replay.sh --visual
```

Use Lean 4.15.0 on PATH or set `LEAN415`. Tested with Rust/Cargo 1.90, Python 3.12 and Playwright for Python with Chromium. Omit `--visual` for the non-browser checks. The HTML is self-contained. The Rust interpreter and stand-in are the same pinned trees as in [73](SUCCESSION.md#replay). The installed cases come from its [pinned eight](succession/inputs/eight.json), [input hashes](succession/inputs/pins.sha256), turn and signed tables. The [source specifications](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) and original dictionary are included in the bundle.

Expected replay exit 0. [Role.lean](passage/Role.lean) proves the arbitrary-list test, transfer parity implies a path, deterministic continuation and the plane calculation. [Signed.lean](passage/Signed.lean) proves the product identities and independent-input obstruction. No admitted proofs. [Role log](evidence/pa-role.txt) and [signed log](evidence/pa-signed.txt) report standard axioms `propext`, `Classical.choice` and `Quot.sound` where used. The general span, symmetry and lower-bound arguments are mathematical proofs with [finite checks](evidence/pa-check.txt). [Native plane](passage/Triangle.obl), [bank E](passage/PathE.obl), [bank U](passage/PathU.obl), [term comparisons](evidence/pa-fixtures.txt) and [29 separate reversals](evidence/pa-reverse.txt) have exit 0 on the original files and exit 2 on each single inverted judgment. The [browser checks](evidence/pa-visual.txt) compare against Python on all 188 cuts of the 48 settings and 1,408 displayed relay choices. These cover two banks under the ten-role display. The numerical replay additionally checks nine roles, and every initial sign choice.
