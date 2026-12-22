Run in this order, from a scratch folder outside the repo (`S`) that contains a `scripts` folder with these four files:

1. `python3 -I S/scripts/scan.py REPO S > /dev/null` opens every zip under `S/x` (start with it empty) and writes `S/all.tsv` and `S/errors.txt`
2. `python3 -I S/scripts/units.py S/all.tsv > S/units.csv`
3. `python3 -I S/scripts/build.py S OUTPUT_FOLDER` writes `items.csv` and `exact-duplicates.csv`

They only read the collected files.

`plan.py` worked out the 2026-12-22 moves. These scripts expect the layout from before the sorting.
