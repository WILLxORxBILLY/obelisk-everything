# 21P · One paid product for the exact signed future

[Main theorem](REPORT.md) · [Blueprint 25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/REPORT-25.md) · [Synthesis](prefix.py) · [All rows, rounds and judgments](prefix.json) · [Native source](Prefix.obl) · [Log](prefix.log)

## 1. What is forced

Fix the 44 signed words of the [transfer experiment](transfer/README.md). Each proper or complete prefix in first-appearance order is one case, including the root. Current grade G starts at 128, XORs the committed actor grades 36,96,67,99 on A,B,C,D, and stays on the committed E. For each offer append it if the resulting prefix is viable, otherwise report refusal. The present observation is incomplete, positive terminal or negative terminal. The joint question requires that observation after **every** offered suffix with observable refusal. Treating refusal as stopping at the first denial gives the same partition as emitting a denial and staying, since any further offer resumes on unchanged cases.

[Blueprint 25, sections 1.3–1.5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/REPORT-25.md) supplies the derivative and the cancellation proof for this fixed quota language. [Our replay](prefix.py) recomputes the two partitions by closure on the ordered cases. Starting from blank gives 1,16,51,55,57,59,60 classes for legality. Starting at the terminal observation gives 3,21,58,68,75,82,85 for the signed demand F. Both recover G. All 231 prefixes occur. Grade alone fails at 0,2. On grade 128, permission for A is Both, true at the root and false at AA.

**New problem.** Retain grade. Before discard supply the 45 binary indicators for slot 0 through 8, then A through E in each. All five zeros encode an absent slot. Use only those bits in the encoder. Require the pair of grade and supplement to have **exactly the same fibres as F**. This keeps every required distinction and forgets all history invisible to the signed future. The equality condition includes the reverse `covers`. The minimum is **four more bits and one paid product**, simultaneously. Even with unlimited width, XOR alone fails.

## 2. What is supplied

Without the reverse coverage obligation a free overdisclosing record is easy. Of all 512 subsets of multivalued historical positions together with grade, 17 determine the signed future, eight of minimum size seven. In fact **each of the 17 identifies all 231 prefixes**. Each passes reuse by injectivity. This directly checks the difference between keeping a sufficient menu and expressing the least partition.

The linear bank has rank 29 without a declared unit. Intersect it with functions constant on each F-class. This leaves rank 15. Appending that entire subspace to grade gives exactly the 60-class legality partition. The first disagreement for F is 4,38. Both are grade 163. The prefixes `AACB` and `ABCA` both admit `EBDDC`. Terminal answers are respectively positive and negative. Hence even the largest affine bank compatible with forgetting has Both on this joint question. A unit changes only offsets. The native program checks this suffix and class-membership question before and after repair. The linear basis used to supply the diagnostic `linear` column is retained in the data. That column is absent from the encoder.

Slots must be available at the cut. Grade alone cannot supply them. The assembled bit formulas price a fresh encoding from protected indicators. They do not implement a selector, a physical commitment or a controller running on only the previous four bits. This differs from Blueprint's compiled 47-output transition, its 103-way late-fault experiment and its 453 signed fragment transformations. The peer result that any restartable signed completion already needs 85 states uses nonempty, equal-or-disjoint residual completion sets. It is consistent with the distinction between equality and shared acceptable answers in the main report.

## 3. Exact minimum repair

### A general one-product test

Suppose a fixed exact future partition F determines the visible base S. Let V be the space of free raw signals and $U=V\cap\operatorname{Const}(F)$ the signals constant on F. Let B be S together with a basis of U, and r the maximum number of F-classes in any B-cell. These objects are obtained by linear elimination from the case and future tables.

Any exact encoding using k shared products has $k\ge\lceil\log_2 r\rceil$. Indeed the output span is contained in V plus k product columns and in $\operatorname{Const}(F)$. Modulo U its dimension is at most k, by the map to the quotient by V. On a B-cell only these k directions can vary. This bound survives arbitrary feedback from earlier products.

When $r=1$ the free bank is exact. When $r=2$ the exact criterion for **one** product at unrestricted width is the existence of $a,b,c\in V$ such that $f=ab+c$ satisfies

$$f_i+f_j=[F_i\ne F_j]\qquad (B_i=B_j).$$

Indeed one product requires every nonfree coordinate to be that product plus a linear column. XORing any two such coordinates gives an element of U. Thus any one of them must distinguish every remaining pair. Conversely append a successful f to B. For fixed a these equations are linear in the coefficients of b,c. This is polynomial time on an explicit table for a polynomial-size prescribed first-factor list, and a complete finite test by enumerating the whole free span when necessary. If $r>2$ no single product suffices. A width cap requires a subsequent compression test.

### The actual synthesis

On the 231 rows r is two. Testing all 45 single indicators as a gives exactly indices 6,8,16,18 with solutions. Take 6, the second position's B indicator. With [m] the XOR chosen by little-endian mask m, use

$$ g=[64][167943392]. $$

Append g as coordinate 45, then emit the four linear masks in this order

    35325250844965   35225275306373   277294259264   1246748774593

The [search](prefix.py) first finds the successful column f, then combines the 15 free directions and f. Over same-grade, different-F pairs there are 159 forbidden differences spanning dimension twelve. Choose a basis among them, trying four-bit images and rejecting each assignment when a forbidden sum first vanishes. Extend a solution linearly to the remaining coordinates and expand back to the slot masks. The resulting grade and four bits coincide with F up to numbering on all cases. Since 15 distinct F-classes occur at grade 128, no three bits suffice even with an arbitrary encoder. The explicit product meets the product lower bound too.

**Recomposition.** Every offer's verification column uses zero for denial and successor class plus one for acceptance. Native `covers` checks the current class, sign event and all five next answers at once. Every live cell forces its full membership test. Removing any output bit fails. [The replay](prefix.log) executes 99 judgments and their polarity controls. The transition columns are verification targets. They are generated from actual prefix membership and the computed code. They never provide inputs to the four-bit expression.

### Independent repetitions

For m independently variable copies with separate offers, demand exactly the joint signed derivative and retain the grade tuple. The semantic minimum is $\lceil m\log_2 15\rceil$ bits, since the largest grade fibre is the Cartesian power of a 15-class fibre. The unrestricted-width product price is **exactly m**. To see the lower bound take independent copies of the unresolved 4,38 pair. A free signal constant on the joint derivative, with the other blocks held fixed, restricts to a free affine signal constant on the single-block derivative. It cannot distinguish that pair. Changing coordinates in sequence shows all $2^m$ choices have the same B-name in the preceding general test. Thus at least m products are necessary even with cross-copy mixing. The local construction gives m products and $4m$ bits. For $1\le m\le10$ the latter also equals the semantic minimum since $15^{10}>2^{39}$. No claim of simultaneous minimum width and product cost is made beyond this range.

![Select any prefix and inspect the possible derivative classes](figures/prefix.png)

## 4. Next irreducible reduction

For a self-contained receiver ask for the least transition cost on the exact 85 classes, with the current grade, four private bits and an offered action as the only inputs. Charge denial and the changed grade explicitly. The current result proves that the required transition is single-valued, supplies its attained table and prices loading from slots. It leaves the minimum price of that transition open. Removing the offer entirely requires a separate progress and selection premise, as witnessed by stopped and alternative root extensions in Blueprint 25.
