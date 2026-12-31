# Blueprint 18 · Execution atlas

Open [the self-contained HTML](index.html) locally or use [five print plates](plates.pdf). Each integer represents a binary vector with the first coordinate at the least significant bit. The viewer recomputes intermediate values from declared inputs, known after the experiment. The actual one-bit controller never receives the site's value or the expected bit.

1. [Contact](contact.svg) shows the first U8 query. Select a clean or coded run, a split and a reading. Walk and Third in the trace menu show all requests in the rollback and stochastic trials. “Next flip” moves within the current block. “Read” in each lane is its local contribution to the uncorrected scalar. The receiver sees only the delivered corrected bit. The total turn count covers capture and signal operations, including inverses. Setup, issue, protected collection, routing, storage and arithmetic have separate costs.
2. [Split](split.svg) follows the reference bases and the two images of each projection. The row and column labels use the displayed cell basis. The complement need only complete the two known radical directions to a basis. The terminal answer is sorted independently of discovery order.
3. [Repair](noise.svg) starts at U6noisy. The received word is the channel output after subtraction of the public reference comparison. Positions run along the upper triangle in row order. Toggle bits to test all error patterns, or load one of the sharp counterexamples. The browser enumerates the 64 messages as an independent small-instance check. The [polynomial decoder](../triangles.py) works by a different method.
4. [Rollback](walk.svg) inspects the recorded 24 rounds of prefix verification. Follow the failed check at round four and the impossible completion discovered at round ten. In the contact tab, position 45 within each round is the data slot. The 24-round replay is a directed control. The [probability theorem](../WALK.md) has its own budget and private randomness assumptions.
5. [Scaling](cost.svg) compares the clean expected acquisition laws, frame entropy and the calibrated alternating defect dimension. The purple curve uses the paired-column recurrence. Choose a paired trace under Contact to inspect each new direction. The other two expectations use the packet recurrence with their respective local split charges. The extra radical direction removes s−2 reads per nonterminal cell. A high-rank expectation is a calculation under free scalar choices, separate from finite execution.

## Reproduction

Run from this directory with Python 3 and Node. The browser checks and print export also require Python Playwright and Chromium. The HTML and SVG files reproduce byte for byte. Chromium can embed variable creation metadata in PDF output.

~~~sh
python3 -B check.py
python3 -B check.py --browser
python3 -B build.py
~~~

The checker ties 218 recorded reads to 16 splits, 1,080 reads to the rollback example and 433 to the stochastic trial. It independently recomputes the 1,731 baseline scalars and 30 paired-column scalars from pulse and echo arithmetic, verifies the displayed channel bits against the [request receipts](../evidence/requests.jsonl), compares the residual block after reference subtraction and checks all 1,330 three-error patterns on that message. Translation by a codeword preserves distance. The finite code census covers every nonzero alternating message for dimensions two through six. The browser audit checks controls, offline operation, eight viewport widths, SVG text bounds and five print pages. Use `--snapshots PATH` with the checker to save preview images. The plots are descriptive calculations. Native execution and the assumptions on installation and binding are assessed separately in [Report 18](../REPORT-18.md).
