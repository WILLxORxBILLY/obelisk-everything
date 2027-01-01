# A moving XOR comparison

[Best 238 program](reference/7/net.json) · [185 result](BEYOND.md)

Apply exactly the same four 42000-round runs to the [published 238 / 1060 net](../discovery-compact/shared/net.json). Each output passes the symbolic product matching test and all 524288 response bits. The smallest XOR count falls to **976**. The new 185 program crosses the old threshold. It still uses 72 more XORs than the repriced 238. Its nonlinear advantage is 53 products, so under a price of one per XOR the break-even price per product is 72/53. Neither point dominates the other on both resources. No lower bound is asserted. The 185 program also benefited from preceding exploratory trials. This comparison equalizes the later four seed budgets only.

| Seed | Products | XORs | Wall s | User s | System s |
|---|---:|---:|---:|---:|---:|
| 3 | 238 | 985 | 40.339 | 39.845 | 0.048 |
| 5 | 238 | 981 | 39.268 | 38.780 | 0.047 |
| 6 | 238 | 991 | 38.786 | 38.316 | 0.031 |
| 7 | 238 | 976 | 40.063 | 39.610 | 0.038 |

Use the [same commands](BEYOND.md) substituting ../discovery-compact/shared/net.json in both commands. CPython 3.12.14 and g++ 14.2.0. Exit 0. Do not infer timings from gate counts.
