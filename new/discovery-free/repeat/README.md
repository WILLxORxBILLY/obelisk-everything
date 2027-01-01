# Detached replay from GitHub

In an independent checkout, fetch the isolated branch, check out [702ab9a4](https://github.com/WILLxORxBILLY/obelisk-everything/tree/702ab9a4b6679660895520fb8dc9e8699cb82d89/new/discovery-free) detached and run `bash verify.sh "$build" --short`. Exit 0, all 169 manifest entries checked, clean Git status. The [selected rebuild from bytes](../REBUILD.md) ran separately in the working checkout. This repeat used the prepared pinned tools on the same host. The paths used by timing and validation are described in [the index](../README.md).

| Measurement | Returns ns | Mixed ns |
|---|---:|---:|
| [Matched repeat](match.json), previous 185 | 25.397 | 25.192 |
| Matched repeat, changed 181 | 18.442 | 18.457 |
| Matched repeat, recompiled 185 | 18.374 | 18.438 |
| [Direct repeat](race.json), previous 185 | 24.966 | 24.992 |
| Direct repeat, changed 181 | 18.426 | 18.255 |
| Direct repeat, 53 directions | 16.491 | 16.496 |
| Direct repeat, 47 plus pins | 16.281 | 16.240 |

The 181 Cut beat the old 185 EarlyMask in all 80 matched cells. It beat the recompiled 185 in 42 of 80, with similar aggregate medians. The direct 47 version beat all six circuit entries in every cell. It won 63 of 80 against direct 53. Repeating the [raw deployment](deployment.json) took 0.433 s including the interpreter. Both standalone functions and all benchmark source hashes matched.
