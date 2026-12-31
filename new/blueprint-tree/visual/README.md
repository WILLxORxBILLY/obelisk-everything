# Blueprint 10 · Offline operand explorer

Open [index.html](index.html) with JavaScript enabled. The HTML contains the gate references from Load, Join, Split and Open, the input and output columns of the archived runs, and the six vector plates. No server or network is required. The HTML evaluates the gates in JavaScript. The native receipts are independent saved readings from the historical interpreter.

## Try the register

1. Pick a ten-call example. Move the bracketing slider. The register shows the 13-bit shape, ten possible 5-bit hit digits and a six-bit profile field. The selected bracketing only specifies which initial joins to issue. Every reverse tree is recovered from the parent using Split at each node.
2. Type a decimal address under **Split a stored packet**. Inspect either child or edit both operand fields and join again. The register verifies a fresh split followed by exact rejoining. Refused edits preserve the previously accepted display.
3. Switch to **Word and tree**. The circuit computes a canonical witness and the actual endpoint outputs on Open are masked. To build a new pointed tree the interface asks you to choose a fresh start. Compatibility alone cannot supply evidence that a candidate was the historical start.
4. Compare the two repeated-actor parses. The plane columns and pivot types use Origin 21’s fixed three-profile example. The line example uses Origin 23’s four boundary labels. The controlled flip replays the 23-turn word of Observer 26 with explicit x, y and recipient inputs. These are separate diagnostic calculations.
5. Under **Checks**, choose a batch and read a successful packet in the register. Load and Join yield the output packet. Split and Open yield an input to inspect. Download a selected batch or a reconstructed tree as JSON. Wide values are encoded as decimal strings. In saved batches the Open word is the raw little-endian 60-bit output.

The typed form, expanded tree, downloadable trace and comparison panels belong to the explorer. None is an extra input to Split. Growth counts all supported histories including the empty load. It excludes unit joins. Gate costs use the invocation and liveness conventions of the report.

## Rebuild and verify

From the Blueprint 10 folder run

```sh
python3 -B visual/build.py
python3 -B visual/check.py
```

The builder uses the Python standard library and consumes `native/{Load,Join,Split,Open}.obl` and `evidence/{costs.csv,native.jsonl}`. It follows the gate stream encoding used in Blueprint 09. The checker additionally needs Python Playwright and Chromium on PATH. It runs offline in seven viewport widths, compares all embedded native fields, tests legal and illegal typed inputs, all 4,096 pointed load settings, both bracketing extremes at each possible root cut, the two plane columns, all eight reversible turn cases and the downloaded exports.

[Port layout](pipeline.svg) · [Two trees](collision.svg) · [Four ports](junction.svg) · [Cumulative widths](growth.svg) · [Gate counts](gates.svg) · [Live actors](turns.svg)
