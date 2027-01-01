# An exact price for every partial bypass

[Search and verifier](guards.py) · [185 cases](guards/new.json) · [238 cases](guards/ref.json) · [Lean implications](Guard.lean) · [Native certificate](guards/Guardnew.obl)

**On the 185 / 998 program, bypass any k of the six shared products. The exact minimum repair is 2k new binary products with XORs free, given all surviving wire values.** Thus the revised cost in this model is 185 + k for every one of the 64 choices. The same full bypass helps the [packed processor](RELEASE.md). This difference is an experimentally testable consequence of the resource convention.

## Recovering the guard

Infer the unchanged state field from the repeated request slice. Remove the identity wire from the answer. Call the 64 resulting truth columns T. Scan every product input by truth value and require that wherever any column of T is one, the input is one. Among the 370 input occurrences (280 distinct columns) in the small program, exactly one **distinct** column qualifies. It is exactly the support of T, with 1848 ones. The comparator gives the same unique answer among 476 occurrences (268 distinct). Each uses that column w six times. A missed row is recorded for every rejected column in order of first occurrence. This finds the sites independently of their position, without a supplied marker label or a preferred ordering of the six.

For any subset substitute p for each chosen w p, then reevaluate all downstream gates. Let the resulting delta columns be S. On w=1 all substituted values agree and on w=0 the required delta vanishes. Consequently Tᵢ = w Sᵢ. The full unmasked substitution is wrong on 6296 of 8192 calls in both programs.

## Exact repair theorem

Let V be the binary linear span of every available wire including the constant, inputs and speculative wires. Check that w ∈ V. If recovery may add arbitrarily many XORs and reuse wires, the minimum number of additional binary products equals

    dim(span(V ∪ T)) − dim(V).

Each new product contributes one truth column and can increase dimension by at most one, even when earlier products feed it. This proves the lower bound for any acyclic XOR and product repair. Conversely extend a basis of V greedily with independent Tᵢ. Buy exactly one product w Sᵢ for each extension. All other target columns now have explicit free linear expressions. The checker reevaluates each witness over the entire cube. The [full witness](guards/new63.json) indexes the 15 initial wires, then the original nodes in order with the substitutions, then the selected repairs. The last 64 index sets give the XOR sums for T. Restore the identity to obtain the full reply.

| Bypassed | 185 additional | 185 total | 238 additional range | 238 total range after dependent-product removal |
|---:|---:|---:|---:|---:|
| 0 | 0 | 185 | 0 | 236 |
| 1 | 2 | 186 | 0–2 | 236–237 |
| 2 | 4 | 187 | 0–4 | 236–238 |
| 3 | 6 | 188 | 2–6 | 237–239 |
| 4 | 8 | 189 | 4–8 | 238–240 |
| 5 | 10 | 190 | 6–8 | 239–240 |
| 6 | 12 | 191 | 8 | 240 |

The table retains the entire speculative span. The number of independent products needed to reproduce that span is exact too, by the same dimension argument and sequential replacement by previous parity expressions. In particular two of the original comparator products are redundant in this model, with [explicit replacements](guards/ref0.json). Those XORs have a price in an actual circuit. The timing trials still use the original 238 / 877 comparator. None of this proves a global minimum when intermediate values may be redesigned or dropped.

[Lean](Guard.log) checks the guard identity and arithmetic implication of the one-dimensional increment bound. The span proof above is mathematical. Binary elimination and the 128 finite construction checks run in Python. The Rust engine checks supplied full-bypass truth columns for each source with 64 repaired force judgments, a refutation of unmasked correctness and a check that errors disappear on the live slice. It does not perform the rank minimization.

```bash
tmp=$(mktemp -d)
export PYTHONPATH=../discovery-speed:../discovery-compact
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
OUT="$tmp" python3 -B guards.py
diff -qr guards "$tmp"
lean Guard.lean | diff -u Guard.log -
```

CPython 3.12.14 and Lean 4.15.0, exit 0. The two Python runs took 2.817 and 2.160 s inside the driver, including witness generation and native checks. The second run reproduced every file. These runs start from the existing programs and the relation. The sufficient-operand language, choice to bypass, free-XOR convention and exhaustive subset scan are supplied.
