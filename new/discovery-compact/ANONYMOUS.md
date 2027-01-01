# Recover the interface from one unlabelled Boolean function

[Compiler](anonymous.py) · [Recovered structure](anonymous/reading.json) · [Emitted circuit](anonymous/net.json) · [Only data input](../discovery-marker/machine/raw.bin)

Remove the named decomposition of the controller. The data input is just the packed response function in increasing binary input order. There are no field labels, case labels, live masks, word list, role identities, atlas, action table, old circuit or matchings supplied to this pass. The width of each answer is 64 bits, little endian. The width of the input follows from file length. The emitted program accepts the **file's own input order**, request in the least significant three bits. The other net files in this study instead take the state in the least significant ten bits.

## Force a partition by equality

For a function F on binary input vectors, take the span D of x+y whenever F(x)=F(y). Comparing each member of a fibre with just one representative suffices by transitivity. A linear reading l of the input is recoverable from the answers exactly when it vanishes on D. Necessity follows by cancellation. Sufficiency follows because the reading is constant on each fibre. This is D4 sufficiency applied to the reverse question. The result commutes with any invertible affine recoding of the input and with bijections of the response alphabet.

In the actual function the observed differences already fill a three-dimensional coordinate subspace. Exactly ten independent input readings survive. This identifies the three request axes and ten state axes by behaviour. It does not prove that the physical controller must store ten bits. The result concerns input information determined by this response. The compiler verifies the coordinate case. A general mixed linear recoding would require selecting a complement for execution.

## Recover the demands

Compare the eight functions on the resulting cosets. Only one slice occurs twice. Use this repeated function as the reference. Exactly 47 outputs are constant along every request fibre, with 231 nonzero static keys. The other 17 are affine at the reference. Their deviations from it have rank 12. Each deviation has a support size measured by the number of request slices on which it is ever nonzero. Elimination in increasing size yields a basis. Splitting at its largest support gap separates six sparse pulses from six more widely varying columns. The sparse predicates and their overlaps generate the additional static constraints.

The same [pair compiler](PAIRS.md), [joint selection](FUSION.md) and [two-sided repair](REBASE.md) now yield 185 products. The [linear pass](LINEAR.md) leaves 2,235 XORs. Every bit of the packed input relation is checked. This independently reconstructs the *synthesis inputs* from the prior controller's truth table. It is not an independent derivation of the answer table itself.

## What the test strips

The compiler was designed with knowledge of this function. It checks the expected dimensions, and parts of the implementation specialize to those widths. The split rule, affine language, sparse support heuristic, two static representations, mask family and descent rule remain supplied. Ties use bit indices. The input table is the complete external task description. It occupies 65,536 bytes during discovery and is absent at execution. It can alternatively be used directly in a memory model, which has different pricing.

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B anonymous.py ../discovery-marker/machine/raw.bin
diff -r anonymous "$tmp"
```

CPython 3.12.14, exit 0. No native executable is required for this generation. The separate full compiler and verifier use the pinned Rust and Swift builds.
