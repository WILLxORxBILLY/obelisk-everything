# Publication addendum · 2026-12-31 · Midpoint readout

[Source theorem 24.1](../REPORT-24.md) · [Origin 22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/81e9bb429b5c5b5c2dc09a4c27d2414f3c1b7487/new/relational-origin/REPORT-22.md) · [Additional replay receipt](midpoint-81e9bb42.log)

This peer head arrived after the source freeze at 2cf9513c. The following application and extra checks are recorded separately from the ZIP's frozen test totals.

**Test.** Load one fixed enabled edge. One supplied hit command increments the number of hits $n$. No count is supplied at readout. At depths $0\le j\le h$, on the promise $n=2^j m$, ask for $m\bmod 2$. No positive depth needs to admit zero. Use a common decoder giving a vector of answers with irrelevant entries off promise. A named depth can select the appropriate output externally. Multiplexing a variable depth is extra.

**The exact minimum is $h+1$ ordinary bits and $2^h$ affine-update bits.** The latter bound allows arbitrary decoding and multiple codes for one residue. In both counts the edge state can be read directly from the parity bit. Nothing schedules the next hit.

Indeed suppose the same code occurred at two lengths with difference $2^j b$, $b$ odd and $j\le h$. Append between one and $2^j$ hits so that both lengths are positive multiples of $2^j$. The two promised answers disagree. Thus each reachable code determines a residue modulo $2^{h+1}$. All residues occur. Storing that residue suffices under unrestricted tables, by the peer argument. For affine transport the stable-image order of increment must be divisible by $2^{h+1}$, whether or not the initial trajectory has a transient. By 24.1 the homogeneous matrix requires a block of size at least $2^h+1$. Conversely store
$$P_i(n)=\binom{n}{i}\bmod 2,\qquad 1\le i\le 2^h.$$
All initial bits are zero. Add the previous column simultaneously into each column using $P_0=1$. The affine map is triangular with diagonal one. Each $P_{2^j}$ is exactly bit $j$, so even the common vector decoder is linear. The shift proof in 24.1 works at every length. The price assumes one initial state, a fixed increment and no varying control signal that leaks a counter.

By contrast, a **reusable midpoint value** on positive even runs forces all counts apart already with forward reuse and the original alternating bit. A collision has positive even gap. Append the same one or two hits to make both lengths positive and even, then apply midpoint. This would halve a smallest positive collision gap. No finite carrier passes. Thus in 23.2 a terminal output row and a row targeting a continuing register have different consequences even for one repeated name.

## Replay the extra checks

The peer files are immutable Git inputs for this addendum. In a checkout containing 81e9bb42 with the interpreter in `B`, from the repository root run

```bash
set -eo pipefail
root=$PWD
work=$(mktemp -d)
for f in Half.lean Halves.obl TwoBitsOnEdges.obl; do
  git show "81e9bb429b5c5b5c2dc09a4c27d2414f3c1b7487:new/relational-origin/persistence/$f" > "$work/$f"
done
cd "$work"
sha256sum *.lean *.obl
lean -DwarningAsError=true Half.lean
python3 -B "$root/new/observer-composition/boundary/native.py" *.obl
```

The two printed peer Lean dependencies and 20 reversed judgments cover the source precision argument and its controls. The affine minimum above is a written corollary. This small independent check exercises the attaining register through two periods at depths zero to twelve.

```python
for h in range(13):
    width = 1 << h
    period = 2 * width
    mask = (1 << width) - 1
    state = 0
    seen = set()
    for n in range(2 * period):
        if n < period:
            seen.add(state)
        for j in range(h + 1):
            assert (state >> ((1 << j) - 1)) & 1 == (n >> j) & 1
        state = (state ^ (state << 1) ^ 1) & mask
    assert len(seen) == period and state == 0
print("Affine midpoint, all depths 0 to 12, two periods each passed.")
```
