# Comparing the two shared program definitions

[Algorithm.lean](Algorithm.lean) proves that `Build n V T` from the Obelisk algorithm and `Can (bank V) n T.get` from [Protected.lean](Protected.lean) are equivalent at **every** gate count. The input and output lists may be empty and may repeat wires. The underlying input type can be infinite.

## Which lines came from the source?

The [algorithm file](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02fdb3f4ddc2cf0e479339bf4376e797d3f98c77/algorithm-20261223/checks/lean/Chain.lean#L1-L6) identifies itself as a December 25 independent proof. It is a later witness to the definitions in [dictionary §3.4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md#L90-L94). The December 21 screen records and the missing proof text have a separate [source audit](PROVENANCE.md).

[The marked extract](Algorithm.lean#L5-L38) contains the source namespace and section boundaries, [the XOR fold](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02fdb3f4ddc2cf0e479339bf4376e797d3f98c77/algorithm-20261223/checks/lean/Chain.lean#L1295-L1297), [the affine, program and coverage definitions and the fold append proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02fdb3f4ddc2cf0e479339bf4376e797d3f98c77/algorithm-20261223/checks/lean/Chain.lean#L8250-L8271), and [the minimum panel cost predicate](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02fdb3f4ddc2cf0e479339bf4376e797d3f98c77/algorithm-20261223/checks/lean/Chain.lean#L8741-L8745). The wrapper imports `Protected` and nests the extract under `ForkBeal.Algorithm`, keeping the source's own `ObeliskChain.Build` distinct from the auxiliary construction in [Blocks.lean](Blocks.lean). Everything following the end marker is new work.

[algorithm.py](algorithm.py) reads the pinned Git object, concatenates the inclusive line ranges with their original endings, then compares the entire prefix through the end marker. The hash of the extract covers only the concatenated source bytes.

```text
source 02fdb3f4ddc2cf0e479339bf4376e797d3f98c77:algorithm-20261223/checks/lean/Chain.lean
git blob 3d259c49fcdc3b26b7f96730de3fd7c4fe892601
source SHA256 9d97d7f5bc3cebfdcd591bef758ae0a5da6fc37213881da1dc4e4b32121a468a
lines 6, 1295-1297, 1406, 8250-8263, 8267-8271, 8369, 8741-8745, 8911, 10815
extract SHA256 5e048a6019f0836e553276427794014e713144e0e85266fadb5fc6c0e475e9f5
Algorithm.lean prefix verified byte for byte
```

## What transfers

* [`aff_iff`](Algorithm.lean#L50-L75) evaluates an affine list by repeated free XOR. Conversely, every free expression flattens to a constant and a list of wires. Repetition is legal in that list.
* [`build_iff_of_range` and `build_iff`](Algorithm.lean#L81-L111) match the two inductions one paid product at a time. Appending the product to a list has exactly the membership predicate of adjoining it to a bank. Every subsequent operand may reuse any earlier product. An indexed output family works whenever its range is exactly the requested list's membership predicate.
* [`covers_iff`, `panel_iff` and `jw_iff`](Algorithm.lean#L112-L142) preserve the full list of panel readings, the bound on its length, the equal-readings test and the quantifier over every smaller cost. These equivalences do not assume that a covering panel exists.
* [`protected_build`](Algorithm.lean#L145-L166) transfers the [protected bound](PROTECTED.md) into the list recursion. For protected input list $V$ and protected targets $F$, assume every build of $F$ costs at least $r$. Each initial joint wire must lie in $\mathrm{Mix}(\mathrm{bank}(V),P)$ for the same private pool $P$. At one fixed protected input $x$, assume $2^p\,\mathrm{bias}_P(G(x,\cdot))=P.\mathrm{size}\,(2u+1)$ with integer $u$. A joint build of $G$ and every lifted target in $F$ then costs at least $r+p$. This is a bound on producing the requested bits.

## Why coverage matters

[`and_gap`](Algorithm.lean#L170-L211) checks the distinction directly with the extracted `JwIs`. On two raw bits, conjunction costs one paid change at width one and zero at width two. A single reading covering conjunction must distinguish the true corner from all three false corners. Such a bit violates four-corner affine parity. With two readings the raw pair already covers the answer, and the decoder is free. Thus an output lower bound alone cannot give the same lower bound for a wider panel.

The bridge concerns the Boolean program semantics. It supplies neither a complexity separation nor a proof about the implementation of the CLI. See [native controls](native/README.md) for separate interpreter and certificate checks.

## Reproduce

Run from this directory in a repository containing the pinned algorithm commit. The byte check needs Python 3 and Git. The Lean check uses 4.36.0 with Std and can run independently of the source repository. The optional `python3 -IB algorithm.py --emit` writes just the extracted file prefix to stdout.

```bash
set -eo pipefail
python3 -IB algorithm.py
d=$(mktemp -d)
export LEAN_PATH="$d"
for m in Protected Algorithm
do
  lean -j2 -DwarningAsError=true -o "$d/$m.olean" "$m.lean" | diff -u "logs/$m.log" -
done
```

Both modules passed. [Eight dependency reports](logs/Algorithm.log) record `propext` and `Quot.sound`, with `Classical.choice` additionally used by the protected bound.
