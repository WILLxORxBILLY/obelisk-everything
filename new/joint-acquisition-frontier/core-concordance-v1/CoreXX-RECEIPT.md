# Core XX replay receipt — 2027-01-02

Independent cloud replay of [the mathematical proof](MINIMUM-SHARED-CHARGED-EXECUTION.md) with the exact signed reference [core20-replay.py](core20-replay.py). See [visual plate](CoreXX-plate.svg), [E fixture](CoreXX-E.obl), [U fixture](CoreXX-U.obl).

```
E 16 (120, 8)
E 17 (65535, 19)
E all 65536 reports, all signed commands, all 16 deletion controls PASS
U 16 (32640, 15)
U 17 (65535, 17)
U all 65536 reports, all signed commands, all 16 deletion controls PASS
signed pulse receipt 361
```

Ran the actual archived Python **statement-level implementation of the Obelisk dictionary** (not the Rust executable), originally from Claude algorithm walkthrough, unchanged source from Git object 4e23f6579402c7368e8073eb501372cfebafe8ed path algorithm-20261223/checks/obl_eval2.py, SHA-256 4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0. The first fixture emission used a compact integer mask syntax that that historical Python parser does not implement; explicit native comparison matrices fixed the representation with no change to the mathematics. Both corrected files ran as written.

```
unique .obl files: 2
  covers      {'as stated': 64}
  force       {'as stated': 60}
other counts: {}
main reasons for skipping: []
TOTAL evaluated 124, hold 124, do not hold 0, skipped 0
judgments not as stated: 0
```

Every prove/refute judgment flipped, without changing cases or program:

```
unique .obl files: 2
  covers      {'NOT as stated': 64}
  force       {'NOT as stated': 60}
other counts: {}
main reasons for skipping: []
TOTAL evaluated 124, hold 0, do not hold 124, skipped 0
```

Local exact hashes:
- core20-replay.py feced7e4fb9609b74e405fb46fcd5a35bfe667724949b6da365e2eedd7b9d23a
- CoreXX-E.obl e4dbb8015e6db5e86bc4c4b1b942f3d0bd402ea04e7188089f4256ad17b8aff4
- CoreXX-U.obl e05031f09e9dfa0e2b6cfae9eb469fb1b7f8ff316cb1a42e264436ca519c2d9e

The Rust/Swift/Lean toolchain is absent on the selected independent cloud machine; no native Rust executable or full Lean run claimed. Python dictionary checks are real expression/force/coverage checks but independently limited to their stated rules. Signed phase verification is from the separate signed reference script, not the unsigned dictionary. Hardware operations, physical source identity, and phase availability remain implementation proof obligations.