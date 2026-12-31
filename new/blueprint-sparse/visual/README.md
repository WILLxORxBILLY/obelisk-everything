# Blueprint 14 · Observation, execution and reversal

[Open the standalone atlas](index.html). All calculations run locally. The file embeds the register tape, its phase boundaries, the ten native fixtures, the field arithmetic and the four vector plates. **Print plates** prints four A4 landscape pages with fixed reference data. Changing the interactive controls leaves these reference plates unchanged.

## Suggested experiments

1. In **Contact** select **Twin1**. Scan one changes site 26, leaves receipt 789 and restores the site. The private response is 1, so the next address is 27. Move the slider to the second opportunity. Uncheck **Issue the follow-up**. The same address is present, but no second recipient changes. Each position of the slider is a model of an observation cut.
2. Compare **Bypass**, **Wrong** and **Shadow**. All restore the original bank. A substituted tap reading a copy can give the same receipt as a real turn. The code identifies a physical occurrence only when the tap connection and capture window are trusted.
3. **Wide** loads the first eight site values as profiles from separate basis ports. The ordinary fixtures use the first eight named sites as the basis. In both cases the six-bit request is only an address. It supplies none of the site data.
4. In **Codes**, click any cell, use arrow keys inside the grid or flip the ten bit buttons. Receipt 789 selects site 26 and difference 5. Dark cells show every other nonzero difference at that site. The left and top margins include the unused words.
5. In **Moments** try the two equal weights at sites 26 and 27. The sums are 0, 5, 5 and 19. The recovered polynomial has coefficients 17, 1 and 1 in ascending degree. Compare **Repeat and cancel**. Then **Exceed the promise** gives two nonzero sites with a legal singleton interpretation. This panel uses an independent field solver working only from the displayed moments. It displays up to four terms.
6. In **Costs** run the packed live tape on the current inputs. This checks the 126 intermediate site turns, both receipts, response, bank and work registers at the declared cuts and the final inverse. For other wiring or a withheld follow-up, this button explicitly switches to the reference two-scan live program. Native controls for the other installations are in the enclosing study.

## Rebuild and check

Run these commands from the study directory. The browser option requires Python Playwright and Chromium. The snapshot option also saves a PDF and rendered sections for inspection.

```sh
python3 -B visual/build.py
python3 -B visual/check.py
python3 -B visual/check.py --browser
python3 -B visual/check.py --snapshots /path/to/inspection
```

The builder reads [ledger.json](../evidence/ledger.json), [tape.bin](../evidence/tape.bin) and [native.log](../evidence/native.log). The offline browser tests check the ten fixture records, all 1,024 ten-bit words, all 29,295 unordered two-site choices with equal nonzero difference, controls, 390 full live tape runs, eight viewport widths and four printed pages. The 390 runs comprise all 64 requests at actor 0x53 on both installations, all 256 actors at site 26 on the second installation, and the six named live fixtures including Wide. These checks supplement the Rust and archived interpreter runs. The atlas does not issue commands to a device.

## Plates

- [What changes, what stays fixed, and what must be issued](capture.svg)
- [All ten-bit words and the fifteen site-26 codes](bank.svg)
- [Two distinct sites and a repeated-site cancellation](moments.svg)
- [Execution phases and memory charges](costs.svg)
