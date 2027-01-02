# Two fives · Reading the atlas

[Open the offline explorer](index.html) · [Main report](../REPORT.md) · [Native evidence](../native/README.md) · [Report 25](../../price25/atlas/index.html)

The four views share one chosen input. Changing the case updates the displayed coordinate, eight products, class totals, alias and XOR value. Open the local HTML directly. Data are embedded. Links to other files need the study directory.

| View | What to inspect | Source |
|---|---|---|
| [Bank](bank.png) | A square represents one basis function. The two 67-element factors each contain the unit, five blocks of thirteen contrast labels and a class sign. Select the matrix or enter indices to trace an output. Color distinguishes roles. The adjacent table counts both directions and products. | [All 4,489 coordinates](basis.csv), [native source](../native/TwoFives.obl) |
| [Eight slots](slots.png) | Pick a row to see the participating sites, binary product inputs and mixed-term correction. “First failure” loads a witness for deleting that product. “Locate its output” jumps to the affected square in the bank. | [Compiler](../native/five.py), [deletions](../native/certificate.json) |
| [Calibration](calibration.png) | For each of six selectable readings the grid gives values on 256 calibration rows. The held case is outside the grid. It breaks a 4,453-product substitution despite full coverage of each cross-class pair. | [257 cases](cases.csv), [alias source](../native/Alias.obl), [witness](../native/alias.json) |
| [Residues](residues.png) | Choose any mask on the eight slot products. The panel identifies exactly which masks give the same direction modulo the demand. The orange outline is the selection. All dark cells represent the zero residue. | [256 masks](masks.csv), [symbolic check](../native/symbolic.json) |

In the slot view, P and D are the two factor bits. Each Δ is the XOR of the same-site products after cancellation of the mixed pairs. The tap names and local indices are those of the checked program.

## The residue table

The mixed terms of each slot are in the required span. The remaining site term $a_id_i$ differs from $q_i$ by a local contrast. Thus a mask contributes, modulo demand, the XOR of the signs on the sites with odd slot incidence. On each class the demand restricted to its axis contains only the unit, local contrasts and the sum of all five signs. A parity vector belongs to this subspace precisely when its five entries are all equal. To see necessity, restrict to each site in turn and compare the coefficient of the sign outside the local contrasts and unit. Sufficiency follows from the class sum. Therefore subtracting each class's initial bit from its other four bits gives a canonical eight-bit residue ID. This ID is a label, with no distance or order meaning. The 256 masks occupy 64 distinct labels, with four masks at each. The zero residue consists of masks 0, 31, 231 and 248. The [symbolic audit](../native/symbolic.py) checks that list independently by polynomial elimination on the native program.

## Scope and replay

All plotted counts are exact for the specified domain. They carry no probability or timing assumption. A spelling in the site table is a representative of an attained cell. The 256 calibration rows were used for the native construction check. The extra row was used in the native alias test. On that row the correct answers are computed by the tensor definitions. The all-input proof is symbolic. Deletion controls exclude the named modifications only. The rank of this circuit alone cannot establish a lower bound against every program.

Run `bash replay.sh` with Python 3.12, Python Playwright and Chromium at `/usr/bin/chromium`, using the environment described in [Report 25](../../price25/README.md). [Builder](build.py) checks regenerated source and receipts before reconstructing the [embedded data](data.json), CSV files and HTML from [the template](page.html). [Browser replay](render.py) checks the four screenshots, six widths from 320 through 1,280 pixels, each named basis coordinate and its values on all 257 inputs, 2,048 calibration slot values, all masks, alias interaction and eight omission witnesses. See [build](build.log) and [render](render.log). Screenshot bytes depend on Chromium and fonts. To render on a different host run `python3 -IB render.py --write` in a separate copy.

## The independent shift experiment

[Inspect all shifts](shifts.html) · [Plate](shifts.png) · [Mathematical proof](../probes/README.md) · [All words and differences](../probes/rigid.json)

The 128 by 128 table is a categorical lookup, not a geographic projection. One square represents exactly one shift in fourteen bits. Its color gives the set of attained two-bit answer differences, listed in the legend. Choose any shift by number, toggles, the table, or the legend. Selecting a difference gives the first witnessing pair by numeric probe order, with both original ten-cell representatives. The two active domains are the separate class axes. This record does not purport to compute the full bank.

[Rebuild](shift.py) checks all 16,384 unmarked pixel centers against the mask data, the linked controls and the selected pair in every legend class on six viewport widths. [Receipt](shift.log). The four full-bank views and this independent view use different domains, each with its own inputs.
