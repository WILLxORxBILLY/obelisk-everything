# Memory from composition

[Open the offline reader](Index.html) · [17 named results](Theorems.md) · [Checks and sources](checks.md)

**The smallest identical-copy witness** is one difference between the readings of two and four copies. If equal records can be substituted under the same one-copy extension, the first three records must all differ. A binary reading therefore hides at least one distinction. See [the proof and general formula](copies.md).

* [Explore the question cube](copies.html) · [SVG](copies.svg) · [8K PNG](copies.png)
* [Compare the minimum record spaces](atlas.html) · [SVG](atlas.svg) · [8K PNG](atlas.png)
* [Test a proposed merger](flow.html) · [SVG](flow.svg) · [8K PNG](flow.png)

For mark-valued combination see [the local obstruction](minimum.md), [the symmetry bound](symmetry.md), [the Obelisk action](fold.md) and [the sharp maximum](ceiling.md).

Open the HTML files directly. To verify the computations and formal proofs, run the following from this folder with Python 3.9 or newer and the pinned Lean toolchain.

~~~sh
bash replay.sh
shasum -a 256 -c SHA256SUMS
~~~

The reader is prebuilt. The [build script](reader.cjs) uses Node 22 with marked 15.0.12 and KaTeX 0.16.22. The Lean sources Copies.lean and Boundary.lean use only Std. The companion Terms, Identity and Origin sources document the comparison algebra from shared-probe/input in the workspace.

