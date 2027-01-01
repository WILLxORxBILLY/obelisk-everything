# The ranking reverses after pricing every deletion

[All prices](audit/choices.json) · [Best net](audit/net.json) · [Generator](audit.py) · [Native checker](check.py) · [Lean](Check.lean) · [Axioms](Check.log)

Reprice the whole one-product neighborhood after the [deletion pass](PRUNE.md). Of 65 alternatives, the unique minimum at this stage is 59. It starts at 1246 XORs and ends at **1194**, beating the earlier 1241 → 1212 selection. The next result is 1195. All 65 programs retain the requested 185 products. Selection is exact over the emitted alternatives, subject to the supplied deletion order. This costs 43,334 deletion probes and one 60.370 second wall run including Python startup, reconstruction and all truth checks.

[Native price test](check/Price.obl) uses the initial price class as the record and the post-deletion price class as target. Neither the initial price nor the saving covers the final price. Their joint observation suffices. With binary probes of total savings above the minimum observed saving, [Swift repair](check/minimum.json) needs four probes. Two minimum subsets exist. Rust checks the sufficient subset and the failure of removing any individual member. It derives the winner flag from binary encodings of the record and selected repair. An initial attempt to pass a nonbinary class index to derive failed its Boolean input check. Probe values require the measured savings, so this test does not give a free shortcut to predict the winner.

[Full Rust force fixture](check/Whole.obl) evaluates all 64 outputs against all 8192 rows. [Transport receipts](check/transports.json) cover 128 presentations with the [same limitations](../discovery-compact/CPU.md). The old transport checker is run on the new net after rewiring the raw inputs. The name rebase.json in its temporary directory is only the required path. The generic Lean results cover the pointwise identities, closure soundness and monotonicity of obstruction. They do not verify generated machine code or prove global optimality.

Use the [pinned build](../discovery-compact/README.md#reproduce) with the exports below. CPython 3.12.14, Lean 4.15.0, all commands exited 0 in the verified run.

```bash
export PYTHONPATH=../discovery-compact CORE="$build/finite" OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
tmp=$(mktemp -d)
lean Check.lean | diff -u Check.log -
OUT="$tmp/audit" python3 -B audit.py ../discovery-marker/machine/raw.bin derive/min.json
OUT="$tmp/check" python3 -B check.py ../discovery-marker/machine/raw.bin "$tmp/audit"
diff -r audit "$tmp/audit"
diff -r check "$tmp/check"
```
