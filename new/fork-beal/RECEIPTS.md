# Branch and verification receipts

Worktree `/workspace/obelisk-saturation` · branch `codex/fork-beal-saturation-24d3d68` · [study](README.md) · [verification index](INDEX.md). The task started at the [existing checkout base](https://github.com/WILLxORxBILLY/obelisk-everything/commit/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d) in a separate worktree. All changes are confined to `new/fork-beal/`. The only push destination was the task branch.

## Research increments

| Commit | Checked work |
|---|---|
| `1bbc02739c3edb513e6eaa34f0b5375a815c39e3` | Protected computation |
| `fbc46038232b6194fe2dd7641ddcd90a8c3c31d0` | Transfer sources, projected words, dual cutoff and full-degree examples |
| `b42dbd6f7a916feb249e2609e6724d488a22333f` | Exact shared row minimum, including the finite-set display |
| `dc3f71b7c5e577ffb7b338de053f249ab28feedc` | Program equivalence, Fano and the first three native programs |
| `567996b1c433d537350751039035bfb5817b00a3` | Expansion for every gate sequence, simultaneous boundary and common obstruction |
| `690782d2abbb6be4f3d95408e7d63978b4fde323` | Translation and interaction ranks, four more native programs |
| `f9de669c1992535262cb06e70fa8cc60a97489ff` | Uniform quantifiers, omission counterexample, selectors and archive replay |

The commit adding this receipt also includes [the unedited native replay](standard/exports.log). Its own hash is in the Git history. All checks ran locally. No CI pass is implied.

## Branch comparison

[PINS.tsv](PINS.tsv) compares the [previous balance snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bedf8ac9baff6e9af5736346cb8a198bada58865/new/report-parity/operation/BALANCE-PINS.tsv) with the eight fetched Claude refs at the closing source check. Six advanced by ancestry. Two stayed fixed. The [algorithm extract](ALGORITHM.md) is pinned at `02fdb3f4ddc2cf0e479339bf4376e797d3f98c77`. The newer `49e0d6c4` adds the interaction section after the relevant program definitions. The [rank note](RANK.md#earlier-uses-of-the-same-name) distinguishes the earlier affine-product row counts and the new bound. [Selector](SELECTOR.md) credits the earlier derivation. This is a check of the identified sources and overlap, with no priority claim across unsearched materials.

Protected remote tips observed during this work were `243185caaf5a09a96cb0eba3c5782907bdcf5c40` on `main` and `d92abba426b55635cc47e15e88d22c280556e9bf` on `codex/consolidated-20261228`.
