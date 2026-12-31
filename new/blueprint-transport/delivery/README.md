# Report 19 · Verified distribution

[Reading edition](Report-19.html) · [Interactive execution atlas](../visual/index.html) · [Six mathematical plates](../visual/plates.pdf) · [Replay archive](Obelisk-Transport-19.zip) · [Digest](SHA256SUMS)

The snapshot contains the 265 new research paths at Git commit `e2767509921c0bac2e6b064b1b0cefc92129b6d6` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. Those paths were compared against a separate checkout. The packaging commit adds only this directory. The ZIP includes source dependencies, the historical engine inputs and programs, a report and a print copy, with 418 total entries. Installation requirements and the cold command are in [REPLAY](../REPLAY.md).

From this directory run

~~~sh
sha256sum --check SHA256SUMS
python3 -B check.py
python3 -B inspect_report.py
~~~

[check.py](check.py) uses only the Python standard library. It verifies paths, digests, the checkout inventory, 119 historical inputs, 35 dependency pins, all 183 positive and deliberately inverted judgment digests and the executed body for every controller invocation. It independently constructs each installed chart, checks each residual and computes the scalar by contracting the three arguments in the recovered orthonormal frame. The script [output](check.log) is reproducible without the compiler. The [offline browser check](inspect.log) uses Chromium with Python Playwright. The optional [renderer](reader.py) uses Pandoc to regenerate the edition.

[Cold log](extracted.log) includes the historical replay and a fresh Rust build. After a formula rendering correction in the reading edition, every entry except that HTML and the ZIP's internal manifest was compared byte for byte with the extracted cold run. [Final replay](rechecked.log) is the exact distributed extraction using that rebuilt executable and the browser pass. It has the same results after removal of the compiler bootstrap line.

An extra detail in the [cost rows](../evidence/costs.json) matters for program selection. The alternative four-turn word `43,77,113,232` uses 11 prepared XORs in the supplied implementation. It shares more with the pulse preparation, giving 363 assignments for data, 685 for setup and 710 for reuse. The main comparison uses the word `23,142,178,212` with 10 prepared XORs and 365, 687 and 712 assignments respectively. Both are length optimal. Minimizing the actor preparation alone can miss sharing across phases. The alternative was tested on all 256 inputs and the native E/U controls. The full adaptive replay and reported wall times use the main word.
