# Reproduce Papers 11

From the extracted Obelisk-11 directory run

```sh
python3 -I replay.py
```

Python 3.10+ standard library. Leave optimization off. This verifies SHA-256, SVG and Lean log structure, recomputes the cross expansions, moment and PairFold controls, orbit ranks, relations, phase repairs and square enumeration, checks embedded atlas data, regenerates six native sources in memory and checks local copies against pinned digests. The mixed replay copy omits a trailing space on line 11, restored for digest comparison. External proofs and software are separate checks.

For full verification export any or all of these absolute paths before the same command.

| Variable | Check |
|---|---|
| REPO | Git clone containing all 373 records in inputs.tsv. Verify commit path, blob and SHA-256. A shallow checkout can lack peer objects |
| PRIMARY | Directory of eight original PDFs named in papers.tsv. Compare digests. Rebuilt bytes may differ |
| LEAN | Lean 4.24.0 executable with Std. Recheck Ports.lean with trust zero and warnings fatal |
| OBELISK | Pinned obelisk-lang executable. Run six new programs, six negative inversions and seven peer histories. Check receipts and outputs against native.txt |
| NODE | Node executable. Run both cover enumerations and the selected-square replay, compare parsed JSON |

Build the Rust interpreter with Cargo 1.90.0, locked dependencies and d92abba4 using `bash native-build.sh /absolute/new/build/path /absolute/clone`. Use the printed B path. This checks the pinned language tree and stand-in core. The historical unavailable core is not restored.

Additional commands

```sh
python3 -IB square.py
python3 -IB checks.py
"$LEAN" --trust=0 -DwarningAsError=true Ports.lean
python3 -IB native.py "$OBELISK"
python3 -B browser_test.py
```

The last command requires Python Playwright and Chromium on PATH. It checks exported SVGs, widths 360/1080 and all interactive selections. Browser serialization may vary. Open atlas.html directly. No online dependencies. The archive is self-contained for arithmetic, local proofs and figures. Sibling 08 citations resolve in the repository, also linked from Ledger. External papers and toolchains are excluded.

Grid, Square and Twins output four cross bits, four actor parities, positivity, reversal errors and the actor comparison. Shield tests two translation masks in all 256 cases. Shadow tests an invisible central grade against six internal operands and s. Lag tests actual pulled-back adjacent and separated marks. The inversions change one expected judgment in each file. Host grading sees extra diagnostics. Ports.lean checks local Boolean identities, invisibility, reversal and quotient arguments. Full algebraic classification, orbit dimensions and optimality proofs are written proofs with separate finite checks.
