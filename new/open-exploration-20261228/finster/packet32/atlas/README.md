# Packet atlas · Reports 216–221

Open [Population.html](Population.html) offline. Select a tab, move its slider or drag either projection. The arrow keys rotate a focused projection. Displayed numbers are rounded. Exact prices and proof checks use the report sources and the rational calculation below.

| Plate | Data and scope |
|---|---|
| [246](246.png) | Reports 216 and 221. A translated triangle on the even five-bit words and its ten W potentials. The projection only displays incidence. |
| [247](247.png) | Report 216. Add equal W masses to five low rows of one D atom, then normalize. The threshold is 73/400 per row. |
| [248](248.png) | Report 217. Slice the 516 Bernstein leaves in [cells.csv](../analytic/cells.csv). The colors show certificate margins and blend weights. |
| [249](249.png) | Report 218. Independent sampling versus repeating one of two complementary projections. |
| [250](250.png), [251](251.png) | Report 219. Compare analytic norm bounds and inspect the 2,891 rectangles from [ledger.csv](../charges/ledger.csv). |
| [252](252.png) | Report 220. Two aligned probe paths through the band. The full test includes other orientations. |
| [253](253.png), [254](254.png) | Report 221. Packet interactions and the exact optimum on every support size in this orbit. |

## Support envelope

Let P have columns given by the even XOR translates of the law (104,73,73)/250 on (0,3,29). The Gram matrix G = PᵀP splits into four identical blocks indexed by cosets of {0,3,29,30}. On every nonempty principal submatrix B of the first block, [build.py](build.py) verifies that B⁻¹1 is strictly positive. For an allowed list take the concatenation y of these solutions on its nonempty blocks and write c = Σ yᵢ. The minimizing weights are y/c. Subtracting these from any feasible weights leaves a zero-sum vector, so the cross term in the quadratic vanishes and the remaining quadratic is nonnegative. Thus the exact minimum is 63/200 + 10/c. Enumerating the 16⁴ − 1 nonempty lists and maximizing c at each cardinality gives the rational strings in [data.json](data.json) under `prices`. This restriction counts available packets from this orbit only. Other decompositions of the resulting D law need not use as many packets.

## Reproduction

Run `bash verify.sh` with Python 3, SymPy, Playwright and system Chromium in the original rendering environment. It rebuilds the data and self-contained page from sources, exercises every slider position at two widths offline, and compares all nine PNG hashes. Browser or font changes can alter raster bytes. Run the parent report verifiers separately to establish the mathematical claims.
