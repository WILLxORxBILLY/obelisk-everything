# Detached GitHub repeat

Fetched [e3b407af](https://github.com/WILLxORxBILLY/obelisk-everything/tree/e3b407af0fb10000fe6bd743915c9c816f44e277/new/discovery-uniform) in a distinct sparse clone, detached HEAD, checked all 121 manifest entries, then ran bash verify.sh using the same already built engines. Exit 0 in [113.952 seconds](../ledger/remote.json). Clean checkout afterwards. It rebuilt the demand, reproduced native, Core and Lean results, compared the generated plans, receipts and headers, rebuilt and exercised every timing variant, repeated both Grassmann counts and the bridge audit, and regenerated both original plates byte for byte. The index, packing plate, bill and this repeat record are subsequent packaging.

[All samples](results.json) · [Preparation trials](preparation.json) · [Paired comparisons](../bill.json)

| ns per 77-bit step | Returns | Mixed | Independent |
|---|---:|---:|---:|
| Tree | 14.778 | 14.775 | 9.282 |
| One | 14.330 | 14.321 | 9.506 |
| Raw64 | 2.309 | 2.148 | 1.672 |
| Symbol | 4.420 | 4.422 | 1.398 |
| 179 scalar | 119.144 | 119.315 | 118.897 |
| 381 scalar | 632.603 | 632.721 | 625.927 |

The dictionary again beats raw64 on 40/40 independent cells, losing every dependent cell. The paired independent saving fell from 0.896 to 0.277 ns. One wins 35/40 cells on each dependent stream against Tree and loses every independent cell. All comparisons reuse the hardware environment. These are repeats on one host, with no cross-machine confidence guarantee.
