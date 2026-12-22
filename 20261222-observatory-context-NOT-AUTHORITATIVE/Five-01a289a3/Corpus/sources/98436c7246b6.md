# Can one pair alone retain the difference?

**The visible table cannot select one pair on its own. A reusable extension can, but every such extension already encodes an ordering of all three names.** Starting at a different record of the same reversible reusable machine cannot create that ordering. A separately retained ordered encounter is sufficient to specify it without hard-coding any label.

[General Lean proof](Privilege.lean) · [Existence of a passing pair](ForcedTest.lean) · [Ordered encounter](Frame.lean) · [Verification](privilege.log)

## What survives

Keep the [previous visible and persistence assumptions](Arbitrary.md). Use chronological products in the reachable history group. The visible result of distinct active labels a,b is c. Read the resulting record with a common known preparation. Ask whether it came directly from c or from either ab or ba. By Obelisk.recovery_iff_constant_on_fibres, [LocalTest.criterion](Local.lean) says this is possible exactly when ab and ba both differ from c. Order detection ensures that at most one order equals c. Equality throughout means equality of full records.

## A forced order, with no size assumption

Suppose BC alone passes. Then one of AB,BA equals C, and one of AC,CA equals B. They cannot both start with A. AB=C and AC=B would give A²B=B. Nor can they both end with A, which would give BA²=B. Cancellation and repeat persistence exclude both. The only possibilities are

    BA=C and AC=B        or        CA=B and AB=C.

The failed comparisons therefore specify B→A→C or C→A→B. The two ends identify the passing pair and the arrows distinguish the ends. Any permutation respecting these full-record equalities fixes all three labels. This is Privilege.path. The independent check of the 60 singly passing coordinate tables gives ten for each of the six directed paths. It supplies no probability distribution.

At least one pair must pass. Otherwise the same argument gives a directed cycle of equalities. Name its letters so AB=C, BC=A, CA=B. Then BACA=BAB=BC=A, forcing BAC to be idle in violation of triangle persistence. Privilege.atLeastOne checks both directions without invoking any relabelling axiom. A passing pair already supplies four records at the same visible value, namely C, AB, BA and C⁻¹. Repeat persistence separates C from C⁻¹ and triangle persistence separates the two orders from C⁻¹. Thus at least sixteen records are needed, by translation of the four fibres.

## What the visible law can decide

Privilege.samePairs checks a precise class of rules. A uniform formula may use the two inputs and result, idle, XOR, the mixed table F, equality, Boolean operations and quantification over labels. The usual distinct-active comparison is expressible here. There is no named active constant, coordinate projection, transcript, ordering relation or independent hidden table. Checking F and XOR on the four labels and inducting through the formula proves that its truth agrees on all three pairs. No symmetry is postulated on the history action. The property follows from the available operations. Even the unordered pair together with its third label cannot distinguish the two directions using these data alone.

If the **success verdict** for the direct-versus-composed test is determined by a single such formula, Privilege.allIfVisible gives all three tests, since at least one succeeds. This condition concerns which distinctions exist, not a claim that the visible endpoint can itself decode how it was produced. Its applicability to an arbitrary hidden update is an extra hypothesis. The [earlier exact census](Local.md) then selects the quaternion model at minimum size.

There is also a written argument for that last step. At size sixteen the projection kernel K has order four, so is abelian. Conjugation on K factors through the visible Klein group. The automorphisms of a cyclic group of order four consist of identity and inversion. Those of the Klein group permute the three nonidentity elements. In either case the image is trivial or has order two, since distinct transpositions do not commute. In the latter case two letters act by the same involution and their nonidentity squares both equal its unique nonidentity fixed element. Name them A,B. Then ABC and BAC are distinct, nonidle, and avoid C² by the AB test. They also avoid A²=B² by the BC and AC tests respectively, cancelling the first letter. Only four slots exist, so C²=A²=B². If K is central, cyclic reorderings of either triangle have identical products, and each triangle avoids every square by the three tests. Again all squares coincide. The [four-slot classification](../../obelisk-v7/research/v7/return-action/WithoutRenaming.md) now applies. This paragraph is a written deduction, separate from the Lean statements.

## What an encounter adds

By Obelisk.recovery_iff_constant_on_fibres, a reusable record determines how a word acts from every preparation. Privilege.preparation shows the converse direction of equality as well. If two histories agree after prefix w, reuse makes those prefixed histories agree from every start. Reversibility supplies a start that w takes back to blank. The original two histories therefore agreed at blank. No first encounter in a fixed machine of this kind can switch its passing pair.

For contrast, let an ordered pair x,y configure the reader. Encode x as 2, y as 3, and F(x,y) as 1. Use [the semidirect-product rival](Roles.lean) in these coordinates. This uniform recipe commutes with renaming the input labels. With the configuration fixed the history is reusable. Only x,y passes, and x followed by the third has the effect of y, while the third followed by y has the effect of x. This works on every starting record.

By Obelisk.recovery_iff_constant_on_fibres, Frame.oriented shows that the table of ordered equalities recovers the whole ordered seed. Frame.unordered shows that the mixed result alone cannot do this. An unordered pair does identify its third label. It loses the order needed for this particular history law. The code selects a member of a family of machines. It does not implement a change of law by a prefix inside one machine. If the configuration is retained, it must be counted as available information.

Run sh privilege.sh here after the earlier local prerequisites, with v7 read-only. The results concern the four-label model and reusable records. They do not rule out a physical source of roles such as distinguishable ports, a stored order of arrival or an external asymmetry.
