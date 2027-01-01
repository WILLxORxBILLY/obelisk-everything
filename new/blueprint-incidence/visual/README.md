# Blueprint 28 · Sign incidence

Open **index.html** offline. It embeds the admitted cases from `../evidence/local.json`, the solver and the controls. Its unit of analysis is an independent complete nine-event gate with a known incoming sign at the start of the panel and a retained final sign at its end.

1. **Mixed** uses six gates by default. Gate 2 keeps the four repaired taps, gate 4 retains the exit sign, and the panel retains its final sign. The generated groups are {1,3,4}, {2} and {5,6}. The orange path changes q₁ while reproducing the complete retained record. The certificate lists two actual spellings for each gate.
2. **Complete groups** changes the requested parity to include all members of every group touched. The original record now suffices. Alternatively, reset and retain event 9 on gate 1 to recover q₁ itself.
3. Select any of the 16 cells in the single-gate table to see its contributing spellings. This table always uses the grammar’s four repaired taps. The editable passive readings above it determine the maximal parity family whose answers are priced against this table.
4. **Repeat this panel** uses exact integer powers. Each copy retains its own terminal sign. The two curves count bits for different tasks. Their sum has no claimed optimality.

**incidence.svg** shows the opening panel and **scaling.svg** shows repeated panels with 64 highlighted. The vertical axis is bits for the globally packed alphabet and the horizontal axis counts independent panels. Neither plate assumes that native sign acquisition happens automatically.

## Reproduction

Run in this directory with Python 3 and Node 18 or later.

```sh
python3 -B replay.py
python3 -B replay.py --browser
```

The optional second command requires Python Playwright and Chromium. Set `CHROMIUM` to override the executable. It injects the generated HTML into an offline document, exercises all panel sizes and controls across eight viewport widths, and compares regenerated HTML and SVG bytes. The recorded run is **audit.log**. To update generated files after an intentional source change, use `python3 -B build.py`.

**verify.js** independently grows the grammar from entry and actor comparisons, checks each tap and phase, classifies all 131,072 local masks by propagating supersets, and checks one witness of each relation type against the page engine. It groups complete one- and two-gate observations for every sequence of representative types. It directly enumerates every boundary path for every zero-preserving relation sequence through four gates and checks every query. For each induced grouping through three gates it computes the two prices by direct row and spelling counting. These are checks of the mathematical model against the generated evidence. The parent replay owns Core discovery and actual native verification.

The compiler panel shows the exact input and output strings. Run `python3 -B wire_check.py` for the independent cross-check against the sibling `compiler/path.py` over all presets and additional mixed panels. The receipt is `wire.log`.
