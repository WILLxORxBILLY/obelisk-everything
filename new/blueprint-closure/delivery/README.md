# Blueprint 21 · Reader and reproducible release

[Illustrated report](Report-21.html) · [Eight plates](Obelisk-Closure-21-Plates.pdf) · [Complete replay](Obelisk-Closure-21.zip) · [Execution atlas](../visual/index.html) · [Independent starts](../scope/index.html)

Download and open the HTML files locally. Each renders without a network connection. Links to external sources require access to their repositories. The reading edition combines the numbered proof, [shared ledger entry](../LEDGER.md), prices and replay instructions. The same eight diagrams are available as the seven-page [execution series](../visual/plates.pdf) followed by the [alignment plate](../scope/alignment.pdf).

## Distribution

The [source checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b83ea7708a3adbc14045453588d7ff1a9416e41b/new/blueprint-closure) contains the 255 study files. The ZIP adds earlier required sources and manifests for **361 entries** total. It excludes this delivery directory. The package was rebuilt from a separate fetch, compared byte for byte with the local build, unpacked and checked against its internal manifest. The [clean build log](../evidence/verified.log) is included. The executed files match the isolated test extraction exactly. The remaining differences are documentation and this log.

| Artifact | Bytes | SHA-256 |
|---|---:|---|
| Obelisk-Closure-21.zip | 2,155,482 | `027af910f578d503fcc81082b81823567f5904f3e060172fca7aa5dc445485fa` |

From this directory with [dependencies installed](../REPLAY.md), run

~~~sh
sha256sum -c SHA256SUMS
work=$(mktemp -d)
unzip -q Obelisk-Closure-21.zip -d "$work"
cd "$work/Obelisk-Closure-21"
sha256sum -c --quiet SHA256SUMS
cd new/blueprint-closure
python3 -Bu replay.py --browser
~~~

To rebuild the reading copy in a checkout, run `python3 -B delivery/reader.py` from the study directory with Pandoc installed. Check with `python3 -B delivery/inspect_report.py`. The [inspection log](inspect.log) records four viewport widths. Reassemble the print copy with `pdfunite visual/plates.pdf scope/alignment.pdf delivery/Obelisk-Closure-21-Plates.pdf`. PDF metadata can differ between renderings.
