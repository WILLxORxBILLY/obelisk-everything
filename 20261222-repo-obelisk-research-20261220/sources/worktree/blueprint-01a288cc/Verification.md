# Reading and checking this edition

Open [Blueprint.html](Blueprint.html) locally. Its ten chapters and contract explorer work offline. The first seven chapters are the new blueprint. Three earlier studies are included in the HTML as historical appendices. The interactive explorer switches among the four checked examples and the 16 recorded conversions. It does not execute an arbitrary source program.

The source chapters, four example inputs, four certificates, test code and verification logs are included. The source index records paths in the original workspace. Linked prior studies, private transcripts, binaries, external sites and the full research repositories stay at their original locations. Opening those links requires access to the original resources. The package contains local path names and thread identifiers.

## Reproduce the checks

From this folder after extraction, use Python 3.9 or later with normal assertions.

~~~sh
shasum -a 256 -c SHA256SUMS
python3 -B check.py
~~~

The Python command checks the bundled example outputs, runs the exhaustive three-state oracle and the 16 migrations, and evaluates the five summands by menu size in the separate 640-case result. It does not rerun the historical enumeration. The [recorded checks](checks.log) also include the original workspace checks and tests of the rendered page.

The [P versus NP assessment](cost.md) adds two independent checks. The default command runs the six-input, sharing, fold and bank-dimension tests. Add --matrices to rerun the full 8,388,608-case Pfaffian check. Its result is in [banks.log](reference/banks.log). The appendix documents why these finite checks leave the unrestricted problem open.

The additional option --workspace checks local reference targets, the presence of cited lines and the frozen binary digest at the original locations. Line presence alone does not validate a mathematical claim. Session and source links refer to the local snapshot. Subsequent edits can move lines.

The HTML was built in the original workspace with Node 22 and marked. The renderer requires the original adjacent study directories for the historical appendices. Pass the path of the marked module as the first argument to render.cjs if it is outside Node’s resolution path. The browser test uses check-page.cjs with the Puppeteer module path and optionally a Chrome executable path. The HTML itself has no external runtime dependency.

## Limits

The first seven chapters synthesize a historical record with explicit design proposals and new finite checks. Three independent review assignments covered session traceability, language semantics and proof status. This edition does not claim all historical results have been reproduced or translated. No Lean project was built, historical fixture replayed or protected source tree changed. The Python code shares parsing helpers between compiler and checker. The separate partition oracle checks the small finite family described in the reference chapter. It supplies no assurance about arbitrary programs or proof search.

## Cross-check with the parallel correction

The P VS NP lane acknowledged the fold correction during this review. Its [table log](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/correction2709/algebra.log) agrees with the three ranks in chapter 7. Its [target log](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/correction2709/target.log) and [independent log](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/correction2709/independent.log) report 131,839 relations across 257 selected six-spaces. These are source reports. This edition independently checked the folded example and the 4,096-table matrix bound using a separate method. It did not rerun the 257-space target census. The prior edition is preserved separately in Obelisk-blueprint-0.1.zip in the original study directory.
