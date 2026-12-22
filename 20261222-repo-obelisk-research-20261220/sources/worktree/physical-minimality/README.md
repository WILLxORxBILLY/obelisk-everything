# How far away is the difference?

[Rotate the three experiments](index.html) · [Verification](check.log) · [Prints](prints/)

**Otherness alone does not force physical minimality.** Two instruments can agree on every answer in the three-question experiment, yet differ on whether the order XZ versus ZX survives internally. The larger instrument can even use that order in a comparison between two preparations. The result depends on what one can compare.

Here “physical” refers to the distinct internal states reached in a deterministic model. No material device was measured. No result here selects an ontology, proves a quantum law or uses a complexity conjecture.

## What the observer can do

Start each trial at the same specified state. Each question returns a bit, then changes the state. A history is a finite word in X, Z, Y, indexed 0, 1, 2 in Lean. The ordinary record keeps only the XOR of consecutive answers. Both 0100 and 1011 give 110. The nine supplied trials give 0 on each ii and 110 on each ijki with i,j,k distinct. These trials and the temporal protocol are additional inputs to bare otherness, a symmetric relation with a zero diagonal.

The [native rule](input/Sharp.lean#L18) uses positions 0, X, Z, Y. Here 0 denotes the origin. Asking i exchanges 0 with i and swaps the remaining two positions. Write this permutation as Tᵢ. The native comparison B(p,q) equals 1 just when both positions are active and different. Asking i at p gives B(p,i). These rules generate the [nine trials](input/Fifth.lean#L76). Matching **all** native words is a stronger requirement used explicitly below.

| Information available | What can be concluded |
|---|---|
| Original nine trials | Four reachable states are necessary and attainable. |
| Entire native change law | Every realization maps onto the same four futures. |
| Even every raw answer on X, Z, Y | Sixteen reachable states remain possible. |
| Otherness R between any two prepared states | Matching the entire native table permits extra states with identical rows. |
| Same table plus separation by reachable comparisons | The whole table forces four. No finite subset certifies four uniformly. |
| A separate oracle for literal equality of two prepared internal states | Nine yes/no checks suffice and are optimal. Three suffice and are optimal if every step undoes itself. |

The eight vertices in the preceding Boolean Cube Theorem classify unavoidable differences across explanations of partial evidence. Here the count concerns states inside a single realization. The two counts answer different questions.

## The Four Futures Theorem

[Four-state lower bound](CoreFour.lean#L118) · [Projection](CoreFour.lean#L59) · [Dynamics](CoreFour.lean#L68) · [Exact equivalence](CoreFour.lean#L76)

The nine trials force distinct states after ε, X, Z and Y. Call an instrument minimal when these four exhaust its reachable states. This definition is a property to test. It places no bound on candidates.

For the **complete native law**, prepare a history twice. Measure the change on XZ on one copy and ZY on the other. The two bits label the four native positions uniquely. This decodes a position from every reachable state. All positions occur and applying any question before decoding gives the corresponding native update. Two histories decode to the same position exactly when every continuation gives identical changes wholly within that continuation. This derives the projection. Injectivity would be a further claim.

## The Inseparability Theorem

[Construction](Twist.lean#L15) · [Every state reached](Twist.lean#L45) · [No independent factor](Twist.lean#L93) · [7,920 px](prints/orders.png) · [Vector](prints/orders.svg)

Use two positions (p,x), initially (0,0). Ask i. Output b = B(p,i), move p to Tᵢ(p), and apply Tᵢ to x exactly when b = 1. The raw answers match the four-state rule at every depth. Each step undoes itself. Renaming any questions throughout both coordinates preserves the rule. All 16 states are reachable.

| History | Raw answers | Native end | Larger end |
|---|---|---|---|
| XZ | 01 | Y | (Y,Z) |
| ZX | 01 | Y | (Y,X) |

The extra information cannot be recoded as an independent machine running beside the native one. Precisely, suppose a label h updates from its own value and the incoming question alone, with every label available at the origin position. Then h agrees after XZ and ZX. Consequently (p,h) cannot determine the full state. This excludes any direct product keeping p as the first factor. A register updated using p is still possible and appears explicitly above.

**Proof.** Each hidden value x at the origin can be reached by a loop Lₓ whose action commutes with every question. For example XZXZ reaches (0,Y). The empty loop and the three cyclic variants suffice. For each i choose a loop that gives the same h as i. Replace i in ij by its loop, commute the loop past j, and replace j by its loop. These replacements preserve h by autonomy. The loops commute, so reversing i,j cannot change the resulting label.

## The Prepared Pair Theorem

[Two relations](Relation.lean#L43) · [Full table](Relation.lean#L59)

Keep the very same sixteen-state dynamics. Give it either of two notions of otherness.

* R₀((p,x),(q,y)) = B(p,q).
* R₁((p,x),(q,y)) = B(p,q) XOR B(x,y).

Both are symmetric and irreflexive. Every primitive answer is exactly the comparison with the state reached by the one-letter preparation i, namely (i,0). Even comparing arbitrary preparations with R₀ leaves the native table unchanged. Under R₁ every pair of distinct internal states has different rows. Comparing XZ directly with ZX now gives 1, while Y compared with itself gives 0. The new operation uses an entire prepared state as a probe. It cannot be implemented by any continuation of the original three-question protocol.

A zero comparison by itself does not generally imply equality. For example R₁ vanishes between the origin and any state. If all rows separate reachable states, equality of entire rows does license equality. This extra condition is independently falsified by R₀. With full reachability, separation and the whole native pair table, the Lean proof recovers exactly the native equality relation.

## The Short Arm Theorem

[Nine row criterion](Witness.lean#L21) · [Witness](Witness.lean#L31) · [Boundary without separation](Witness.lean#L42)

Return to just the nine supplied trials. Write r(ij) = ε for i=j, or the remaining name otherwise. If any two distinct reachable states can be distinguished by comparison with some reachable state, a larger instrument always has a witness

> R(ij,w) ≠ R(r(ij),w)

for some i, j, w. Here words stand for their reached states. The two short preparations have lengths two and at most one. Searching by increasing length of w eventually exposes any excess under this condition. A complete list of matching rows for those nine pairs then suffices for minimality.

Without separation there are two ways minimality can fail. Some row differs, or two compared states are distinct despite identical rows. Equating those twins by definition would assume the point at issue.

## The Distant Probe Theorem

[All horizons](Far.lean#L127) · [Fixed witness](Partner.lean#L10) · [Length bound](Partner.lean#L25) · [7,920 px](prints/distance.png) · [Vector](prints/distance.svg)

Choose **any** horizon H ≥ 0. Use 4(2H+3) states (p,x) with levels x from 0 through 2H+2. Compare two states by XORing B(p,q) with the bit for x+y = 2H+3. This matches each positive level with exactly one partner. Level 0 has no partner. Every row is distinct.

Apply the native step to p. Only on answer 1, X swaps adjacent level pairs starting at even indices and Z swaps those starting at odd indices. Y leaves the level fixed. Unpaired endpoints stay put. Each question undoes itself. Every state is reachable. A ZXY block from the origin advances an even level one place, and XZY advances an odd level one place, provided the next level exists. Both blocks return the native position to 0. A final single question selects any active position.

Ordinary answers agree forever. A word reaches at most its own length in levels. Two words of length at most H therefore cannot trigger the extra comparison bit. Yet ZX reaches (Y,1) and Y reaches (Y,0). A probe separates them **exactly** at level 2H+2. Every such probe needs at least 2H+2 questions. One explicit preparation repeats ZXYXZY a total of H+1 times. This example makes no claim that this displayed path is shortest.

A finite adaptive procedure that certifies four on the native rule has a longest preparation on its accepting run. Take H that large. The larger instrument reproduces every reply on that run. This argument applies even with every ordinary answer freely available. It assumes no prior size bound, and measures comparisons between histories prepared from the specified start.

## The Nine Comparisons Theorem

[Upper bound](CoreFour.lean#L98) · [Double covers](Double.lean#L22) · [Counting](Count.lean#L46) · [Lower bound](Cost.lean#L43) · [Adaptive replay](Cost.lean#L108) · [7,920 px](prints/tests.png) · [Vector](prints/tests.svg)

Now explicitly grant literal equality of internal states as an additional binary operation. Compare every ij with r(ij). Passing all nine checks closes the four starting states under every question. Conversely, if those states exhaust the reachable set, the original trial data force precisely these destinations by the [first layer proof](input/Layer.lean#L142).

For sharpness, add a bit to the native position. Keep it unchanged on steps from the origin. For the other nine directed steps choose a mask of nine bits specifying when to flip it. All 512 masks preserve every native answer. Each nonzero mask gives eight reachable states and reversible steps. Along any history the bit is the XOR of the traversed marks.

Run any proposed deterministic equality test procedure on the native instrument. Fewer than nine queries record fewer than nine parity bits along this branch. Two masks have the same parity list. XORing them gives a nonzero mask whose hidden bits agree across every tested pair. When native positions differ, the pair is already unequal. Otherwise the extra bit preserves equality. The procedure follows the same branch and produces the same verdict. The cost counts exact equality calls. It places no limit on word lengths.

## The Three Comparisons Theorem

[Restricted masks](Cost.lean#L12) · [Lower bound](Cost.lean#L47) · [Upper bound](Cost.lean#L61) · [Replay](Cost.lean#L92)

If every question is independently known to undo itself, the three diagonal checks follow and each off-diagonal check supplies its reverse. It suffices to compare ZX with Y, YZ with X and XY with Z. Three independent marks remain possible, one on each undirected edge between active positions. The same parity argument rules out two tests, including adaptive tests. Repeating an answer alone does not imply this stronger update law.

## Replay

Run `./check.sh` with the pinned Lean 4.36.0 toolchain and Python 3. The script rebuilds nine modules and twelve unchanged local inputs, rejects proof placeholders, checks all reported axiom dependencies, and runs [independent finite checks](verify.py). In the workspace, add `--workspace` to compare the inputs against the preceding package. The [proof log](check.log) and [viewer log](reader.log) are included.

Open [index.html](index.html) offline. The spatial layout encodes discrete positions and internal values. It asserts no physical metric. To retest with Playwright and Chromium run `node viewer.cjs`. Set `PW_PATH` and `CHROMIUM` if needed. Set `ART=1` to regenerate the vector and 7,920 × 6,336 pixel figures.
