# Blueprint 19 · Reversible transport atlas

[Open the self-contained atlas](index.html) or [download six print plates](plates.pdf). All mask values use decimal notation, with the first coordinate in the least significant bit. The visualization is an independent computation against the archived native receipts. Altering a control explores the model offline. It cannot perform a physical intervention or attest to the identity of an external source.

## Suggested experiments

1. [Transport](turns.svg) starts at rank six with input 21. The 13th step leaves 738, corresponding to ordinary mask 34 and auxiliary mask 11. Step through the inverse to return 21 and zero. Enable **Clear auxiliary at cut** to see what the same inverse does after discarding the four coordinates. For a nonzero initial auxiliary, try input 64 under the five-turn and seven-turn paths. They agree on every clean input and disagree on 768 of the 1,024 total inputs.
2. [Defect](defect.svg) distinguishes the pairing on the original two arguments, the projected coordinates and the contribution of the extra slots. With 21 and 4 the first and third values are one and the middle is zero. Switch to rank eight to see the entire defect vanish.
3. [Contact](echo.svg) follows the same input through the U6 bank. The final changes sum to 31. The correct adjustment is 17, returning 14. Using the projected pairing while keeping the same raw signal gives 27. The serial implementation actually changes an actor, so its raw signal also changes. It evaluates its correction on the arguments it really used. **Show reuse** on the full path exhibits the next signal 492 and repeated result 14.
4. [Schedule](schedule.svg) compares the order in which three independent initialized input lifts enter and leave. Only live ingress auxiliary slots are counted here. The six extra serial projection bits represent ordinary payload in a separately retained profile. Physical bindings, temporary values, site identity, protected capture and issue remain chargeable. The band widths illustrate order, without assuming equal duration.
5. [Cost](cost.svg) switches between assignment counts, source length, logical memory, turns and individual words. The rows use [the archived XOR-prepared programs](../evidence/costs.json) before diagnostics. The **Direct** toggle applies to the replacements. The original Dwire implementation remains unchanged. The expandable table includes preparation, ports, auxiliary storage and produce calls. The separate positive-product construction is outside this set.
6. [Dependencies](dependencies.svg) follows the data and control dependencies of one command at X = 21, Y = 4, Z = 8. Change the intervention to compare a missed pulse, an equal copy, damaged return data and a stopped schedule. The diagram represents a fixed model and a protected interface. Numerical equality can survive physical substitution.

## Why clearing the four coordinates fails

Let the auxiliary start at zero, and write the forward result as $(Dx,Fx)$. Invertibility of the full map implies that inverse execution from $(Dx,0)$ restores the complete input exactly if and only if $Fx=0$. The rank-six factor has rank four, hence its kernel contains exactly four of the 64 initial profiles. This applies to both the full-map and clean-graph specifications. It does not imply four bits of entropy for every command distribution. The [checker](check.js) tests the complete paths, including nonzero initial auxiliary masks.

## Reproduction

From this directory with Python, Node and optional Python Playwright plus Chromium, run

~~~sh
python3 -B check.py
python3 -B check.py --browser
~~~

[build.py](build.py) reads the cost data, the [signal model](model.js), [plate renderer](plates.js), [controls](ui.js) and [shell](shell.in). Run `python3 -B build.py` to regenerate the HTML, SVG and PDF. The checker regenerates all HTML and SVG bytes in memory and compares them exactly. Chromium can include varying PDF creation metadata. Browser checks cover six print pages, the interactive controls and eight viewport widths.

The JavaScript verifier evaluates every clean pair on each actor list, checks the [forward and inverse sequence digests](../evidence/exhaust.jsonl), and recomputes the clean scalar and live auxiliary masks for every [issued request](../evidence/pipeline.jsonl). Noise injections are checked against the stored disagreement counts. It also verifies the relationship between primitive words and the recorded turn counts. The full research replay separately invokes the original interpreter.
