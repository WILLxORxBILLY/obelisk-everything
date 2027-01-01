# Detached GitHub replay

Fetched [0e969406](https://github.com/WILLxORxBILLY/obelisk-everything/tree/0e969406384df4ec210ced307acb6252c18e07d0/new/discovery-care) into a separate checkout. All 122 manifest entries passed before and after short replay, width scan and figure generation. Git status was clean. The full raw-relation rebuild is in the [main ledger](../ledger/bill.json). This repeat used the previously built pinned tools on the same host.

* [Log](remote.log) and [bill](bill.json) show 20 deterministic file matches plus Lean output, native checks, product matching, full truth tables and both benchmark checksums in 21.684 seconds. This skips randomized search.
* [Packed execution](packed.json) took 26.502 vs 27.506 ns on returns and 27.022 vs 27.141 ns on mixed for 185 and 238 Split respectively. Paired median gains of 0.724 / 0.498 ns, 19 of 25 wins on each stream.
* [Byte class pairs](queue.json) took 0.764 / 0.766 ns. The [offset width scan](blocks.json) matched the archived checksums and found the same winning widths, four for returns at 0.543 and two for mixed at 0.717 ns/request.

Run `sha256sum --quiet -c verification/SHA256SUMS` from the parent directory at the verification commit.
