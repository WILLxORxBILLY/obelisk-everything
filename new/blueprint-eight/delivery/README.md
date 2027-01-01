# Blueprint 23 · Verified release

[Download the replay](Obelisk-Eight-23.zip) · [Illustrated report](Report-23.html) · [Offline explorer](../visual/index.html) · [Print plates](../visual/plates.pdf) · [Commands](../REPLAY.md)

The archive is **1,676,500 bytes**. SHA-256 is `993e23cf3cb150abfa3036b119b4932772303efacafaf0bf493f08a823e5b00e`. Building it from the independently fetched [source checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/fa4654278ec1efa9859307bf1d55886d8933155f/new/blueprint-eight) matched a second local build byte for byte.

[Cold replay](cold.log) covers the unmodified historical build, original suite, 2,573 evaluated native cases with 7,541 judgment flips, denials, Rust checks, eight Lean modules and responsive browser tests. [Coverage](coverage.txt) records the unchanged cold-run inputs and files added during that run. The extracted final ZIP also passed its [supplement](supplement.log), checking all 2,552 generated source files against individual native runs and the additional Lean carrier module. The standalone release contains the Markdown reports and interactive HTML. The HTML reading edition linked above is a separate presentation of those reports.

In a checkout use `python3 -B delivery/check.py` to compare the publication, archive, manifest and native bodies. To reproduce the reading edition use `python3 -B delivery/reader.py` with Pandoc. [Reader inspection](inspect.log) uses `python3 -B delivery/inspect_report.py` and offline Chromium.
