# Can a distinction bear itself?

[Rotate the three examples](index.html) · [Lean](Self.lean) · [Nine points](Grid.lean) · [Verification](check.log)

## The Endpoint Theorem

Start only with symmetric Boolean B, negative on the diagonal. If B(x,y) holds, x and y already witness unequal answers at each end. Neither endpoint can reproduce the disagreement everywhere since each is silent at itself. A relation is never an argument to B. Thus a literal question B(the distinction,t) has no meaning in this language. The [previous countermodels](../bearer/README.md) rule out a necessary third position.

Here is a question that does have meaning. Hold B fixed and consider an unspecified positive pair x,y. At each original position t, mark it gold exactly if B(x,t) and B(y,t) differ. Which gold sets are determined by the following facts alone?

For every original positive u,v, mark its line mint if exactly one entry among B(x,u), B(y,u), B(x,v), B(y,v) differs from the other three. This is a four-variable formula in B. Even when endpoints coincide, count entries with their multiplicities. [four](Self.lean#L11) proves it marks precisely lines with one gold end. This uses the [four corners observation](../../difference-of-differences/README.md) without constructing a second domain. The input pair is a variable assignment, never a new participant. All colors denote facts about B. No physical readout is asserted.

The choice of which facts to retain is a mathematical test. Symmetry and a silent diagonal cannot select this formula. For instance requiring exactly three positive entries instead also respects both endpoint reversals, swapping positive pairs and silence on identical pairs. The two tests differ on the end edges of a four-position path. There is no obligation to perform either test.

## The Overlap Theorem

Two positive pairs with identical mint lines have **equal or disjoint** gold sets. Each gold set is connected along original positive lines. It contains the two ends of the given pair, and every gold position touches one of them. If two colorings agree anywhere, equality propagates across every original positive line because the two colorings specify exactly the same changes. One shared gold point therefore gives equality on both gold sets. This proof uses paths of length at most three from a common gold point within each set. It imposes no global connectedness, finiteness or execution.

By [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7), with B fixed, input a positive pair, reading the indexed mint lines and target the gold set, recovery holds iff any two pairs with the same reading share a gold point. See [criterion](Self.lean#L83). This decoder may depend on B. The target excludes the names of the producing pair. Unknown-law recovery is a separate problem.

## The Bearer-Free Recovery Theorem

If one gold set is an existing row at z, then z is outside it. Every positive pair giving the same mint pattern has an unmarked line between its own ends. Thus the two ends answer identically against z by symmetry. Both colorings leave z uncolored. Since z touches the original ends, agreement propagates to a shared gold point. Hence a bearer suffices [even if no other pair has one](Self.lean#L57).

The converse fails. In the three-by-three grid two different cells compare positively if they share a row or column. A horizontal pair colors its two columns gold. A vertical pair colors its two rows. Six out of nine points are gold, so any two gold sets intersect. Every participant sees only four points. [Grid.lean](Grid.lean) proves recovery and absence of bearers together. Eighteen pairs yield six patterns, each shared by three pairs.

## The One Bit Theorem

For any specified mint line, each possible gold set contains exactly one of its ends. By overlap there are at most two possibilities. By [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7), recording which end is gold suffices on that domain. On four mutually positive points, AB and CD give disjoint gold sets AB and CD and the same mint lines AC, AD, BC, BD. By the same theorem one bit is necessary there. [oneBit and collision](Self.lean#L103) prove both bounds. No orientation or additional bit is supplied by bare otherness.

## The Silent Matching Theorem

With m disjoint positive pairs and no other edges each pair colors its two ends and marks no line. By [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7) the extra reading works iff it is injective on these m choices. Thus exactly m labels are needed, with no absolute bound. [exactRepair](Self.lean#L157) allows arbitrary index types.

## Reproduction

Run `sh replay.sh` for Lean 4.36.0, one job and warnings as errors, then `node test.cjs` for all 27 selectable cases using a simulated document. The latter checks computed colors, counts and coordinate sanity, not browser rendering. Sources copied from the sibling bearer study are compared before checking. All new work is local to this folder.
