# The price of erasing order

[Open the offline reader](Index.html) · [27 theorem headlines](Theorems.md) · [Proof and verification guide](checks.md)

On sixteen addresses, the best four-cell implementation gives 512 distinct register maps for 256 address actions. There are two maps for every visible action. Five cells reduce how many pairs reveal the hidden bit. Six suffice to erase it everywhere.

- [Follow the loop](trace.html) and compare all 16 address paths with an extra probe. [8K](Order.png) · [SVG](Order.svg)
- [Stack the order tables](stack.html) across every available memory budget. [8K](Squares.png) · [SVG](Squares.svg)
- [Build a basis from one probe](sight.html) and examine the corner cycle.
- [Step through a private swap](privacy.html) for arbitrary initial borrower values.
- [Compute the three-flip selector](selector.html) on every triple in a binary plane.

For the central proofs read [the register bounds](space.md), [the rank and support curves](trade.md) and [the joint action](joint.md). The [overview](guide.md) states the assumptions. The [observation](sight.md), [reversible compilation](borrow.md) and [expression](gram.md) chapters use separate operational contracts.

Run from this folder with Python 3.9 or newer and the pinned Lean toolchain.

~~~sh
bash replay.sh
bash prove.sh
shasum -a 256 -c SHA256SUMS
~~~

The offline reader is prebuilt. To rebuild it from the chapter sources, run Node 22 with marked 15.0.12 and katex 0.16.22 available to require, then run **node reader.cjs**. The three upstream Lean sources are included unchanged in base. Rendering or replaying the files needs no service credentials.

