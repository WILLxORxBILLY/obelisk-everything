# What survives deletion of the linear decoder?

Use the same [8192 replies](../discovery-marker/machine/raw.bin) and [delta contract](../discovery-free/QUOTIENT.md). [Extraction](relation.py) finds request bits by reply collisions and the copied state field from the repeated slice. XOR the copied state out of every reply. A state's demand is the tuple of these residuals over every request. State remains ten bits. Only the transient message to the decoder is being minimized.

Take any retained reading R. Within each value r count distinct demands, and let M be the largest count. **Exactly ceil(log₂ M) additional binary readings suffice and are necessary.** [D4][D4] forbids one message from answering two different demands at the same r. Conversely enumerate demands separately within each fibre and reuse the same labels across fibres. To decode any answer bit, match retained bits, label and request against each satisfying entry by complement with [other][D2] and conjunction with [change][D5]. XOR the disjoint tests. This explicitly permits nonlinear readout. [F5][F5] supplies the frame, [F9][F9] and [D7][D7] support the product, [F11][F11] supports reuse. The answer contract, binary width objective and subsequent hardware implementation remain [formulation choices][F12]. Only the partition and minimum width follow once specified. Code names and choice of tied pins are conventional.

| Retained state information | Live M | All M | Extra bits, live / all |
|---|---:|---:|---:|
| None | 230 | 231 | 8 / 8 |
| Earlier six high pins | 10 | 11 | 4 / 4 |
| Best six, e.g. mask 243 | 7 | 8 | 3 / 3 |
| Best seven | 4 | 5 | 2 / 3 |
| All ten | 1 | 1 | 0 / 0 |

Thus **47 to 4** on the identical live six-pin port. With all pins available the unrestricted question becomes vacuous. Width gives no bound on the decoder cost. The old parity proof remains valid in its linear model. A zero residual on inactive keys still copies the input back. No two distinct persistent keys have been declared interchangeable.

[Search](width.py) tested all 1024 masks on each of [231](evidence/live.json) and [1024](evidence/whole.json) keys. Each best row gives mask, M, width and multiplicity of minimum M. Native [All](evidence/All.obl), [Old](evidence/Old.obl) and [Best](evidence/Best.obl) check covers and refute every one-bit deletion. [Fibre](evidence/Fibre.obl) checks derive and force on the seven answers of a maximal live fibre, including explicit change expressions. Swift [repair](evidence/repair.json) minimizes the supplied code probes. The counting proof extends minimality to arbitrary binary probes.

Replay from here with the [archived environment](../discovery-free/README.md) and OBL and CORE set to its Rust CLI and finite Swift bridge. CPython 3.12, exit 0. The [charge](ledger/width.json) includes interpreter startup, all mask searches and native checks. Two failed fixture drafts are also logged.

```bash
d=$(mktemp -d)
PYTHONPATH=../discovery-marker:../force-discovery OUT="$d" python3 -B width.py ../discovery-marker/machine/raw.bin
diff -qr evidence "$d"
```

[D2]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md
[D4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md
[D5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md
[D7]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md
[F5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md
[F9]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md
[F11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md
[F12]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md
