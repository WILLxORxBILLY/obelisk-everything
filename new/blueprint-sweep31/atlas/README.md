# Blueprint 31 · Reading a conditioned interval computation

Open [index.html](index.html) in a modern browser. The page contains the schedules and the solver. It needs no server or network. The two independent SVG plates cover the [full 21-draw path](addition.svg) and [counting and conditional AND](precision.svg).

## Experiments

1. Choose a direction and input. Addition to the right maps `(a,b)` to `(a,a XOR b)`. Addition to the left maps it to `(a XOR b,b)`. Each draw tries every fresh prefix and filters on the requested scalar tap bits. Histories reaching the same word add with exact integer multiplicity. Compare the two bar series to see where a single raw word represents multiple histories. The highlighted path is reconstructed only after establishing final multiplicity one.
2. Step through a draw or select an earlier column. Bit 0 is the low bit. Amber marks a comparison. The frame gives the compiler's known XOR translation before the next draw, including adjustments for reflected moves. At the end it gives the final decoding translation. Intermediate positions need not have their endpoint meanings. In the compact rightward example `10` starts at word 4. It ends at 22, which XOR 50 gives 36, the word with both data bits set.
3. Switch to inverse. The reverse solver receives the final raw word and the generated inverse schedule. The previous forward path is used only for the subsequent equality test. Reversing an XOR step moves its observations to the predecessor side and charges the initial clean-site constraints. This is inversion of a conditioned relation. Existence of a successful path supplies no mechanism for making a physical draw realize that path.
4. At a chosen draw, replace the comparison with the previous one, toggle its first requested bit or drop the comparison. The program recomputes the whole population. A stale comparison can preserve the correct endpoint. The test concerns mathematical conditioning and does not authenticate a physical contact.
5. Toggle links on the six-window example. The solver compiles the chosen edges to chronological width-two draws and taps. It compares a digit of the exact count to an independent enumeration of vertex subsets. Support and odd parity stay fixed. See [the width-two proofs](../two/README.md).
6. Set both inputs and a proposed output in the AND experiment. The page replays 1,080 fresh width-four draws on 26 sites. The test includes 2,181 tap bits plus two explicit input pins. The proposed output supplies a conditioned query. Every accepted run has multiplicity one and ends with a cleared word.

| Addition layout | Sites | Data sites | Width 2 draws | Width 4 draws | Forward tap bits | Inverse tap bits |
|---|---:|---|---:|---:|---:|---:|
| Compact | 8 | 2, 5 | 4 | 17 | 39 | 41 |
| Uniform | 14 | 4, 8 | 0 | 27 | 57 | 66 |

## Replay

Run from this directory with Python 3.11+ and Node.js 18+.

```sh
python3 -B build.py
python3 -B check.py
```

`build.py` imports the [compiler](../compiler/sweep.py), [uniform variant](../compiler/strict.py) and [grid experiment](../two/grid.py). It serializes operations, location and frame data into `view.in` alongside `app.js`. The small simulator uses a sparse map from raw words to BigInt counts. This can take exponential space in line size. It is an independent checker for the displayed cases. The width-two asymptotic algorithms are in the linked proof directory.

`check.py` compares all three generated artifacts byte for byte, invokes `verify.js` and cross-checks the solver against Python on both layouts, directions, all four inputs, both traversals and individual comparison faults. It also checks the 128 grid subgraphs and eight AND cases. The optional browser check uses Playwright and Chromium, exercises controls at four widths and measures SVG text bounds. Use `python3 -B check.py --browser --shots /tmp/blueprint31-atlas` for screenshots. [Recorded replay](replay.log) includes the optional check.

