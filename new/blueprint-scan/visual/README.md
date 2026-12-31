# Report 08 · Inspect the live register

Open [index.html](index.html) in a modern browser. All gate data, receipts and graphics are embedded. No network connection or local server is needed.

1. Choose the final ordinal and pop once. The prior register and recovered actor appear in the preview. Apply pop and choose push. The recovered actor is copied explicitly into the push field. Applying that push recovers the original register.
2. Load call ten again, type a new ordinal, and select Load. Try 8796093022208. The effect stays fixed while the chronological actors change. Try padding to present the first out-of-range ordinal.
3. Select a route bit. For pop the current residual takes the right branch exactly when it reaches the displayed left count. For push the known branch determines which left counts are added. The last residual on pop is the predecessor ordinal.
4. Select a different example to inspect smaller spans. The equation display computes surviving starts independently, using the alternating form on adjacent coordinates. The complete effect, phase and supplementary index are separate costs.

## Execution boundary

The native receipts in [live.json](../evidence/live.json) come from the original evaluator. The atlas uses an independent browser interpreter on the AND/XOR networks in [Push.obl](../native/Push.obl), [Pop.obl](../native/Pop.obl), [Store.obl](../native/Store.obl) and [Load.obl](../native/Load.obl). Its custom runs do not constitute new native receipts.

[build.py](build.py) reads literal inputs, named gates and output aliases in source order. Each gate becomes two backward wire references and a single operation bit. The byte stream uses variable-length integers and Base64 for reproducible embedding. [bench.js](bench.js) expands these references locally and evaluates one bit per wire in order. The push and pop circuits receive only the 42 row bits, six displacement bits, 44 ordinal bits, four phase bits and, for push, six actor bits. The display uses counts and other diagnostic outputs, but the evaluator never takes them as additional inputs. Gate evaluations involve individual bits and integer fields up to 44 bits. The browser uses BigInt for the concatenated 63-bit packet. Store and Load translate the 48 geometry bits to and from a 19-bit address. A duration and index check follows loading before accepting the packet.

Startup replays every saved lane from its root through ten pushes, then feeds that final record into ten pops. Each result must match the saved pins, geometry, branch choices and left counts. A custom index triggers an independent run with that proposed record. The displayed actor sequence is obtained by repeating pop on a workspace copy. A previously recovered actor can subsequently be supplied for push using the external field. The caller chooses the next operation.

## Rebuild and test

Run these commands from this directory. The generator uses the Python standard library. The optional browser check uses Python Playwright and a local Chromium executable on PATH.

```sh
python3 -B build.py
python3 -B check.py
```

The browser test checks all saved operation pairs, literal actions on all nonzero starts, ordinal padding, malformed input, all 63 possible first actors and all 63 possible final actors for a selected nine-call predecessor. It also exercises custom indices, invalid actors, undo to root, route navigation, example selection, downloads, plate zoom, six viewport widths and offline operation.

[Pipeline](pipeline.svg) · [Geometric scan](structure.svg) · [Native inverse](route.svg) · [Conditional bit widths](register.svg) · [Gate counts](costs.svg)

The historical comparison values are drawn from Report 07 in [scaling.csv](../../blueprint-exterior/evidence/scaling.csv), [wire.jsonl](../../blueprint-exterior/evidence/wire.jsonl) and [six.jsonl](../../blueprint-exterior/evidence/six.jsonl). The old rank-six circuit covered one incoming effect at the terminal stage. Gate totals cover different operation sets. The appearance of an architecture in this comparison implies no general bound on evaluator memory, gate optimality or physical execution.
