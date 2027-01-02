# The installed encounter · Blueprint 37

[Technical reader with interactive installation](Report.html) · [Printable plates](Plates.pdf) · [Verified replay source](Obelisk-Installed-37.zip).

Source checkpoint `50e12e6791bf68a4149f420a13e3d22d69580c0d` on `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`. This delivery directory is deliberately outside the source ZIP. The reader embeds the station explorer and three print plates and requires no network. Source links point to the pinned GitHub documents. Open the saved reader in a modern browser.

| Receipt | Value |
|---|---|
| ZIP | 2,650,871 bytes |
| SHA-256 | `7a079fd792f0322d137606879b777a3f7cf7773e4f816382506240bd1682cc92` |
| Inventory | 466 members including manifest, 465 hashes and 464 source matches plus the root README |
| Uncompressed | 9,265,525 bytes |
| Tests | [Cold build](../logs/cold.log), [extracted warm replay](bundle.log), [independent source inventory](inventory.log), [offline browser](browser.log) |

The independent Git checkout, local tree and extracted ZIP produced byte-identical archives. [Replay instructions](../REPLAY.md) list the required external toolchains. To verify in a repository checkout, run the following from this directory.

~~~sh
sha256sum --quiet -c SHA256SUMS
python3 -B inventory.py
python3 -B check.py
~~~

Use `python3 -B reader.py` with Pandoc for the HTML, and `python3 -B plates.py` with Playwright and Chromium for print output. PDF metadata may vary between runs.

