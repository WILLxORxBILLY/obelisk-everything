# Obelisk · Six sessions

Open [Reader.html](Reader.html) in a browser. It includes the synthesis, calculations, six readings, three cross-session studies and searchable conversation text. The main argument also stands alone in [Synthesis.md](Synthesis.md). Start with [Copy.md](Copy.md) for the price calculation and [Reversible.md](Reversible.md) for its general proof.

**Private material.** The package contains session text and local paths. The snapshot is fixed at 18 December 2026, 14:53:43 UTC, with completions of the three turns already in progress. [Coverage.md](Coverage.md) explains exactly what was read and checked. [Ledger.tsv](Ledger.tsv) maps all 243 user entries to the source texts. Some links to earlier studies require the original workspace.

## Checking the package

Run these commands in a working copy of the extracted directory. Verify the checksums before regenerating files. Python checks use assertions, so leave optimization off.

```sh
shasum -a 256 -c SHA256SUMS
python3 independent.py
python3 certify.py
```

The first Python program reconstructs the future classes and exact dimensions through horizon 20 from the included price table. It compares them to the other calculation. The second checks the square's clique, triangle witnesses and literal probe obstruction. To regenerate the full collision list and check the supplied 20 codes, allow about 186 MiB for the intermediate file.

```sh
for name in census choice advice tri verify_hint
do
    clang++ -std=c++17 -O3 "$name.cpp" -o "$name"
done
./census < masks.txt
./choice
./advice
./verify_hint
./tri
python3 triangles.py
python3 certify.py
```

The 20 codes in hint.txt are a feasible construction. The optional search in partition.cpp rewrites that file. The exact optimum is open.

## Workspace checks

The original layout has a sibling obelisk-core directory with the checksum-checking Obelisk launcher. The native request generators include compile.py, native.py, exchange.py and copy_capacity.py. The latter performs the first dimension calculation and a smaller native comparison. The script verify.py also needs the private original log paths in manifest.json. It checks the conversation prefixes and replays all 16 receipts. Its recorded outputs are verification.json and verification.log. No binary or raw execution log is distributed here.

The assembled reader needs no server or build step. The optional build.cjs and test.cjs scripts use the local Codex Node installation and its browser tools.
