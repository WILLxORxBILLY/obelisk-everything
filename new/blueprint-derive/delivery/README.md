# 25 · Verified delivery

[Reading edition with embedded atlas](Report-25.html) · [Reproducible archive](Obelisk-Derive-25.zip) · [Source evidence](../evidence/build.log) · [Print plates](../visual/plates.pdf) · [SHA-256 manifest](SHA256SUMS)

The archive contains the 107 study files at [261eaf46775838fa936b493ed551877b650b942e](https://github.com/WILLxORxBILLY/obelisk-everything/tree/261eaf46775838fa936b493ed551877b650b942e/new/blueprint-derive) and the pinned historical inputs. It has 210 entries, 1,156,463 bytes and SHA-256 `d7ecf37ad218002a56c5aebb0f097681937de7a8c0fbb6a00992f1110dcd0921`. [Distribution code](../dist.py) reproduced the same bytes from the verified remote checkout and the working checkout.

The [cold run](cold.log) rebuilt both the historical engine and Swift Core. The [extracted replay](extracted.log) used the already verified language binary and independently rebuilt Core. Both runs made two fresh compilation directories and reproduced all 35 output files per build. See [instructions](../REPLAY.md) for toolchains. The [reader inspection](inspect.log) exercises the offline report at four widths and changes roster and composition contexts inside the embedded atlas. The separate [atlas audit](../visual/audit.log) covers all eight views.

## Additional removal test

The normal replay includes the original Rust source as a bank template and compiles it after synthesis to compare outcomes. The additional [stripping test](strip.py) removes its historical constants, named placements, wiring, driver and entire controller before the compiler starts. It retains the occupied bank code, opening and closing permissions, silent authority, socket restrictions, and literal splice markers. The only disabled step is the comparison against the now-absent prior service. [Result](strip.log).

From the published study directory, run the following commands with the named toolchains and interpreter. These additional delivery checks live outside their own ZIP.

~~~sh
python3 -B delivery/check.py
python3 -B delivery/reader.py
python3 -B delivery/inspect_report.py
d=$(mktemp -d)
bash core/build.sh "$d/finite"
FINITE="$d/finite" OBL=/path/to/obelisk-lang python3 -B delivery/strip.py | diff - delivery/strip.log
~~~

The self-contained report embeds the working atlas. The ZIP contains the atlas separately at `new/blueprint-derive/visual/index.html`. No web service or runtime API is required to explore the visuals.
