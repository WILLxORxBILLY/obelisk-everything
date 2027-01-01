# Report 25 · Verification and replay

[Numbered proof](REPORT.md) · [Interactive atlas](atlas/index.html) · [Static plates and figures](atlas/README.md) · [Manifest](SHA256SUMS) · [Study index](../../INDEX.md)

Open `atlas/index.html` locally. It contains four linked views with embedded data. [The matrix](atlas/price.png) is a basis of functions, [the live history controls](atlas/live.png) show actual register transformations, [the table](atlas/sizes.png) compares proved endpoints and [the two-cell readout](atlas/answer.png) tests a requested joint product. The charts do not assign probabilities or physical provenance. A positive interval width is a gap between the short proofs. It is not an observed error bar.

## Source and proof ledger

| Item | Evidence | Limits |
|---|---|---|
| [Report 24 at 7f0dbfeca](https://github.com/WILLxORxBILLY/obelisk-everything/tree/7f0dbfecabaa69246fe58f4571d73717200596c2/new/fork-beal/after/bank24) | [Source pins](../bank24/pins.json), [core](../bank24/core/README.md), [four turns](../bank24/FOUR.md), [regression](previous.log) | Full same-future bank only. Replay checks the previous manifest, historical solver, acquisition, native menu and priced four-turn fixtures. |
| [Rigidity](derivative/PROBES.md) · [Equality case](derivative/EQUALITY.md) | Written proof by projection and alternating forms. [Separate three-site argument](derivative/README.md) with [finite checks](derivative/verify.log) | The equalities are for optimal individual projections. They give no assumption of independent execution of arbitrary shared gates. |
| [1,659](PAIR.md) · [Stronger lower bound](SLICE.md) | [Wedge](wedge/README.md) and [slice](slice/README.md) give 11 and 12 Lean dependency reports. The zero-slice lower bound, polar identity and count contradiction apply under their stated hypotheses. | The proof from arbitrary programs to the projected masks and the all-size probe classification remain written. |
| [Rank criterion](EXACT.md) | [Lean](Closure.lean) and [5 dependency reports](Closure.log). [Checks](checks.log) cover all 67 auxiliary spaces on three bits, 496 local phase checks and the six-cell lift. | General rank reachability is formal. The application to the actual local spaces, termination estimates and code correspondence have written proofs. |
| [TwoTriples.obl](TwoTriples.obl) | [Receipt](certificate.json), [native log](native.log), [all-input log](full.log). Six judgments with six failed opposite controls. Full bank of 1,680 nonconstant directions. | Native on 1,681 rows. Independent bit-parallel verification on 16,777,216. |
| [Lift.obl](Lift.obl) | [Receipt](lift.json). Five judgments and five failed opposites. The rank search is run without shortcut through the first successful budget on a parallel pair. | Complete 256 inputs. [Other routes](checks.py) list actual row counts. |
| [Requests.obl](Requests.obl) | [Receipt](requests.json) · [tests](request.log). Six judgments and six failed opposites. 15 readouts on 256 inputs compared to the acts and switches. | The exact number of selected basis coordinates depends on encoding. [Readout theorem](READOUT.md) gives the algorithm. |
| [Many classes](MANY.md) | [Label tests](palette.log) and [constructions](colors.py). The active diagonal columns are evaluated from real paths. | The very large bills follow from proved rank counts and checked decompositions. Native execution is confined to the stated fixtures. |
| [Browser tests](atlas/render.log) | Four rendered plates, six widths from 320 to 1,280 pixels, 2,640 history/turn pairs, 136 intervals and 3,840 readout entries | Discrete calculations and interaction checks. |

All 17 new native judgments are accompanied by the changed polarity with unchanged values and goal evidence. The three new Lean files provide 28 dependency reports. No new axioms are introduced. This study concerns the original executable mathematics on admitted captures. See [the historical complexity qualification](../../GAP.md) for the separate missing quantifier.

## Run

In this directory, or `study/after/price25` after unpacking the complete study, run `bash replay.sh`. The [toolchain and external Git history](../bank24/README.md#run) are exactly those of Report 24. Use absolute paths for `REPO` with the required historical objects, `BIN` for the Rust CLI, `SWIFTC` for Swift 6.0.3 and `M` for built mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Lean 4.36.0 at `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` must be on PATH. Use Python 3.12, Git, Bash, coreutils, Python Playwright and Chromium 156.0.8078.79 at `/usr/bin/chromium` for the archived renderer bytes. Renderer versions and fonts matter. The standalone Python price and readout commands use the standard library only.

```bash
echo 1111110111111000010011001001111001100000100000100 | python3 -IB price.py price
echo 1101001010 | python3 -IB price.py bounds
echo 1100101 | python3 -IB price.py compile
echo 1100101 | python3 -IB request.py 5 0 1 1 2 0 2
printf '1100101\n0\n' | python3 -IB price.py run
```

`bounds` prints B, D, L and the two **excesses**. `price` and `compile` run the exact search if necessary. The latter writes a header, then two hexadecimal operand masks per paid product, then one XOR mask per output. Wire zero is the unit. The next 4m are the raw taps, low bit first per site. Products follow in order. Output indices are zero-based in the [basis order](price.py), with the unit omitted. `request.py` takes a decimal mask on physical rows starting at bit zero, then pairs of zero-based site and turn indices. It prints the output indices to XOR, with the empty sum equal to zero. `run` expects 45m bits on a second line, five one-hot bits per letter, nine letters per site. On a valid path it emits status 0 for a bad spelling, or 1 followed by the basis values for admitted spellings. The last example is an intentional refusal. The two-triple demonstration uses a simpler tensor basis order than the general compiler. Use each receipt with its own named program.

[Replay script](replay.sh) regenerates evidence in comparison mode, rebuilding Lean objects in temporary directories. It checks all study files under this report against [SHA256SUMS](SHA256SUMS), excluding the manifest itself, and also checks Report 24 before and after. The toolchains and historical Git objects are separate replay inputs.
