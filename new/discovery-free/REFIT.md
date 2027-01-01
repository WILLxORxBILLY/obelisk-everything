# Rewire products through their truth conditions

[181 / 989 circuit](re/net.json) · [Search](refit.py) · [All substitutions](re/results.json)

Let t be the truth column of a product. An operand x must be one wherever t is one. On x=1 its partner must agree with t, and on x=0 that partner is free. For every retained candidate x, index each available column y by x AND y. If the index is t, use x AND y. If two indices differ by t, use x AND (y XOR z). This tests pairs using one dictionary scan. Exclude descendants, including the product itself, and forbid sufficient operands covering the entire live set. The latter restriction is specific to this experiment.

Count the wires that would really become dead by tracing all roots with the gate cut, then add the cones needed by the replacement and pay for a new parity if necessary. Accept a strict improvement in the product-first lexicographic price. The rule permits a later, independent wire to become an earlier input. This search keeps the value of each replaced product but changes its operands. It goes beyond compiling fixed formal product signatures. It is heuristic, with no optimality claim.

On [the changed 181 / 1004 circuit](guard/g7/net.json), eleven replacements reach **181 / 989**. Two passes visit 190 product sites and check 2,714,345 candidate pairs. Every accepted product equality is checked across the entire cube. Each pass checks the emitted circuit against the raw response. No new product operand covers all active rows. Wall time 3.239 s including both passes. CPython 3.12.14, exit 0.

```bash
d=$(mktemp -d)
PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact OUT="$d" python3 -B refit.py guard/g7/net.json
diff -qr re "$d"
```
