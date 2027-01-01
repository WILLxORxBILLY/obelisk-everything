# Native verification on the entire unlabelled relation

[Driver](certify.py) · [Reverse covers](certify/Fibre.obl) · [Complete emitted circuit](certify/Whole.obl) · [Discovery choices](certify/Choice.obl) · [Swift repair](certify/minimum.json) · [Lean](Reverse.lean)

The native engine starts from the equality classes of the 64-bit answers, retaining precisely the information that covers can use. The 8,192 cases give 1,484 distinct replies. Ten single-input recovery judgments hold. The other three fail. The tuple of ten is recoverable. One eight-case fibre varies on precisely the three failed axes. Every supplementary record separating the inputs on that fibre must be injective there. Thus eight symbols are necessary, and three binary readings suffice globally. The two generic implications are in Lean. The actual counts are finite checks. This recovers the information partition of the response, not a lower bound of ten bits on alternative internal machines.

The Swift bounded probe interface rejected a first request with 13 probes. The check now removes the ten constant columns on that fibre before calling the core. No constant can separate two cases. The remaining three are all needed and form the unique minimum subset. The [log](Reverse.log) lists axiom use. There are no sorries.

The complete generated circuit is independently evaluated by native Rust on the packed relation. It verifies 64 force judgments over the entire cube. The extra discovery test presents 90 candidate pair choices in the initial compact matching. Each carries a flag for nonempty overlap, a flag for a nonempty overlap already available by XOR and a sharing decision computed by elimination. Native force finds ambiguity when there is overlap, and a positive decision on disjoint pairs. Neither flag alone covers the answer. Both suffice and derive recovers a decision rule. Negative cases are also checked with cancelling parity witnesses. The flags are supplied by the explicit rank computation.

```bash
lean Reverse.lean | diff -u Reverse.log -
tmp=$(mktemp -d)
OUT="$tmp" python3 -B certify.py ../discovery-marker/machine/raw.bin anonymous
diff -r certify "$tmp"
```

Use the [pinned runtime](COMPACT.md#reproduce). Lean 4.15.0 and CPython 3.12.14, exit 0. The pinned runtime uses the repository's v8 stand-in for Space and receipts.
