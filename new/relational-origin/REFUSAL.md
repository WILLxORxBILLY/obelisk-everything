# Can otherness make refusal persist?

**Origin 78–79** · [Base e3ae0715](https://github.com/WILLxORxBILLY/obelisk-everything/tree/e3ae071595d1329ad9a86692a4549a8bebdcf9b9/new/relational-origin) · [Interactive laboratory](refusal.html) · [Weakest local condition](REPORT-78.md) · [The first failing gate step](REPORT-79.md) · [Replay](refusal/replay.sh)

No. A third resident that hits both ends of a silent pair can turn one end and make the pair positive in one write. F19 carries the refusal through the crossing by **also transporting the other operand**. Its former role need not hold that new operand. In every one of the 44 histories on E and U the issued middle refusal is followed immediately by such a write.

![Original script versus common transport of every protected neighbor](evidence/rf-cut.svg)

### What the other lanes can use

* [78](REPORT-78.md) gives the minimum countermodel, the unique transported nonzero profile on the full probe domain and two exact tests. For a common turn, put an edge at every protected silent pair hit at both ends. The set that moves must be a union of connected components. For a single refused pair in a static actor menu, use the **positive** comparison graph instead. The first possible breach costs distance minus one. Separation makes the refusal permanent while that menu holds.
* [79](REPORT-79.md) applies the result to the signed original-eight preparations. The first A hit of [77](REPORT-77.md) preserves negative W replies to residents. It already breaks a negative W reply to their recomputed positive product. Extending persistence to all such products forces the whole W row to remain constant. Under per-cut renewal this raises the minimum number of release boundaries from three to six in the eight-hit script.
* A protected answer entails a constraint on future requests. F11 binding keeps an earlier expression fixed. F21–F22 preserve answers to equal future probes on equivalent states. Neither grants future use of a previous bit as the answer for changed occupants. The particular attachment, negative response and any release operation remain supplied under [71–73](SUCCESSION.md).

### Explore

Open [refusal.html](refusal.html) locally. Choose any history, toggle recipients of the fifth hit, compare the least simultaneous repair with the least edge cut, then play a serial order minimizing peak conflicts. Below it the signed timeline shows the release boundaries. In the final experiment vary the internal actor set and step through a shortest breach. All diagrams export as SVG. The choices are offered to the reader, without inferring them as a physical actor menu.

[Cut plate](evidence/rf-cut.svg) · [Release timeline](evidence/rf-history.svg) · [Distance plate](evidence/rf-distance.svg)

### Premise and source ledger

[Original F1–F22 and D7](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) · [32-word dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L113-L144) · [Successor ledger](SUCCESSION.md#source-ledger) · [Input bytes](succession/inputs/eight.json)

| Source and original words | What enters the proof |
|---|---|
| F1–F3, F12 · `model port line case word` | Supplied elements, distinct ends, a declared comparison and case domain. A valid line can already join two silent ends. A signed word is a value. |
| F4–F11 · `bit read compare other change branch` | The current reply, linear fusion and Boolean conflicts on available arguments. Single assignment leaves old readings fixed. It does not update a resident. |
| F8, F18–F19 · `turn braid produce` | The shear, comparison under common transport and positive product. The actor after passage may differ from the held one. |
| F12–F14 · `witness compose compile enact` | Line composition consumes a shared junction in a formula. The crossing test and the signed product use separate sorts. Equality for a required trace and actual permissions belong to the formulation. |
| F15–F17 · `covers force switch perp cancel derive` | The old bit can determine its opposite after a turn. Its persistence is stronger than recoverability. |
| F20–F22 · `reuse reversible` | The example has a reversible two-state quotient. A new state can have a new answer. A live obligation limits which continuations are admitted. |
| F9–F12, F17 · `build encode decide perp_inf` | Resource and derivability tests do not supply a right to operate or a boundary at which promises expire. The counts use the declared write and release menus. |
| F13–F16, D7 · `prove refute` | Tested model judgments and their inversions. External verification of a proposed trace does not commission a contact. |

The full-roster joint movement, independently protected pairs, release intervals and the right to use any actor on C are separately stated experiments. The actual gate has a one-position target. There is no clock, added event tag, sampling assumption or free probe. Report 77's persistence rule remains conditional.

### Replay

Run `python3 direction/bundle.py /path/to/unused.zip` from this directory at the committed tip. The package includes the complete strand, source specifications, dictionary, and the locked interpreter and core stand-in of [73](SUCCESSION.md#replay). Extract the archive into an empty directory. Starting at its root, run

```sh
(cd native/w/fundamental/rust && cargo build --locked --release)
export B="$PWD/native/w/fundamental/rust/target/release/obelisk-lang"
cd new/relational-origin
bash refusal/replay.sh --visual
```

Expected exit 0. Use Cargo 1.90, Python 3.12, Lean 4.15.0 and, for `--visual`, Python Playwright 1.62 with Chromium 156. Set `LEAN415` and `CHROMIUM` to absolute paths if needed. Cargo needs cached crates or network access on first build. The offline HTML needs no build or external assets.

* [Release.lean](refusal/Release.lean) proves the two-sided update, the local criterion and counterexample, preservation of a hit, least closure, held-site feasibility, complement rigidity and induction over unreleased paths. [Lean output](evidence/rf-lean.txt) reports no admitted proofs, and only `propext` where used. The distance law, signed interpretation, matrix facts and resource bounds are mathematical arguments with finite checks.
* [law.py](refusal/law.py) checks 502,170 directed writes on 33,866 alternating tables through six roles. It tests the distance bound at the distinguished pair, sufficient by relabeling, and the attaining words. Independent breadth-first searches cover every internal actor subset through five roles, with 8,466 comparisons. It checks both whole-row static menu classifications on 16,932 cases. The [exact output](evidence/rf-law.txt) includes both banks, all 44 middle cuts on each, the simultaneous movement census and serial optimum. The signed timelines use the all-positive initial representatives. Their comparison proofs ignore central phase.
* [Wedge.obl](refusal/Wedge.obl) checks line composition, common transport, unilateral change, the reversible quotient and F19 on a basis. [RefusalE.obl](refusal/RefusalE.obl) and [RefusalU.obl](refusal/RefusalU.obl) replay the 88 requested scripts from the original eight. [Generator](refusal/fixtures.py) and [native output](evidence/rf-native.txt) verify 460 computed target terms, 704 hit steps and the 88 stationary requests. [All 33 judgments](evidence/rf-reverse.txt) pass in the originals, and each reversed alone exits 2 with precisely that judgment rejected.
* [Browser test](refusal/visual.py) and [output](evidence/rf-visual.txt) check 1,062 mask and timeline settings, 74 distance states, narrow displays, controls and SVG download. Recreate the checked outputs from `refusal/` with `python3 law.py --write`, `python3 fixtures.py --write`, `python3 build.py --write` and `python3 visual.py --write`. The replay checks [artifact hashes](refusal/artifacts.sha256).
