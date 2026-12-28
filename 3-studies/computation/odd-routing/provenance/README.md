# Can a contribution identify its own effect?

[Compare the two production orders](Vacancy.html) · [Formal result](Feedback.lean) · [Vacancy test](Echo.lean) · [Past events](Past.lean)

**The same three contacts suffice if the two participants on a field can exchange roles.** If each contact is restricted to its original write direction, an observer who lacks the relative order of multiplication cannot always recover the answer. This holds even with the exact production schedule, every visible label, every permission answer and all future experiments using those directions.

## What counts as a change?

Use the [previous four sites](../extension/README.md). U and A are on one field, V and B on the other. U and V start at histories u and v with different nonzero visible labels. A and B start vacant. Use the previous full-history model in Q₈ × C₂, with only clean vacancies allowed. Formation and the action on the receiving register each have one of the two uniform multiplication orders. We test all four combinations. An observer can see labels, vacancies and permissions. It has no black box for equality of hidden histories.

When A and U have the same visible label, substitute A for U in the contact (B,V,U), keeping B and V fixed. We call it redistribution if a sequence of the prior division moves can reach (B,V,A). The [cut theorem](Contacts.lean) proves that this is equivalent to equality of A and U. Every move preserves the product. Left cancellation then gives equality, and the empty sequence witnesses the converse. An extension here means a change of the combined history under this substitution. It need not increase the number of possible states. The test does not classify arbitrary changes of all three factors at once.

The production directions are given below. Lower case exchanges the two participants on the destination field. The other field's participant stays in place.

| Contact | Production | Same three participants with the other receiver |
|---|---|---|
| D | A receives from U,V | d writes U from A,V |
| F | B receives from V,U | f writes V from B,U |
| C | A receives from U,B | c writes U from A,B |

Each update forms a command from the two sources, then applies it to the current recipient. A disabled request leaves the state unchanged. There is no new contact B receiving from V,A in these tests.

## What the producing directions hide

[Producer.lean](Producer.lean) derives a transition table on nine indices. Two apply before B forms and seven afterward. Every finite word in D,F,C starts at index zero and follows the same table of permissions, visible frames and successor indices for all four laws. [Here is an instance](forward.json) for 9 and 10, with each row listing four labels followed by permission and successor for D,F,C in that order. The native enumeration checks all nine states are reachable. A comparable A is always u or −u, and B is the original formation from V,U. The classification thus covers every comparable arrival obtainable by those requests, including repeats, intervening refusals and arbitrarily long words.

For a concrete collision keep the ordinary stationary action fixed. With u = 9 and v = 10 the requests D,F,C lead to (9,13,10,3) or (9,9,10,7) depending on formation order. The visible board is (1,1,2,3) in both. Only the first has changed the product. The forward experiment cannot identify the multiplication convention. If the relative order is known, the forward experiment does suffice.

## Two ways to recover the answer

**One additional direction suffices for a permission test.** Apply D once and read whether C is permitted. Apply D three more times to restore the board. Then apply c once and read whether D is permitted. Apply c three more times. Every executed write is legal. The first answer identifies the position of A in the nine-state table. The second identifies agreement of the multiplication orders. Their exclusive OR gives the net change. No other direction is needed. The first answer is already among forward experiments, so only one additional binary answer is required. The [minimum theorem](Feedback.lean) proves the collision, necessity for every adequate refinement and sufficiency directly with Obelisk.recovery_iff_constant_on_fibres. [Past.lean](Past.lean) separately proves that neither of these two particular probes works alone without calibration.

**A vacancy displays the answer without combining two observations.** [Echo.lean](Echo.lean) verifies the following schedule on every comparable arrival. It can exchange receiver roles on all three contacts.

1. Execute d, f, F, c. All four writes are legal and A remains untouched.
2. On the existing F contact execute whichever of F and f is permitted. Exactly one is. If V empties, A changes the history. If B empties, substitution preserves the history.
3. Repeat the local choice seven more times. This restores the state just before the first vacancy appeared.
4. Execute c, F, f, d. The full board is now exactly as it was before step 1.

This is a nondestructive comparison, with the answer visible during the interaction. The schedule and available directions are supplied. Only the selection between F and f in the middle cycle follows directly from unique eligibility. This result does not derive scheduling, role exchange, the two initial vacant sites or the group from the bare two fields.

## Cleanup, reconstruction and the past

[The cleanup](ReleaseGate.lean), [reconstruction](RebuildGate.lean) and [minimum repair](ReturnHome.lean) handle a separate operation after comparison. To release A and B, perform c,F,F,c,D and test C. If permitted finish with C,F. Otherwise finish with D,D,C,F. All performed writes are legal. The result is (u,0,v,0). Keeping the one-bit answer permits reconstruction of the entire comparable board under the same device laws. The inverse starts with D,F,C and uses the four c writes to calibrate itself, checking D after the first c. If that reading differs from the saved answer it performs D twice. The lower bound concerns erasing both sites and recovering their former contents. The nondestructive comparison needs no such saved output if only the immediate answer is needed.

A different question is whether any comparable intermediate state ever changed the product. In the ordinary agreeing law at 9,10 the legal words below have the same counts and the same final full state. The entries show A after each request.

| Word | A through production | Ever changed at a comparable step? |
|---|---|---|
| F C D D D C C | 0, 10, 9, 14, 13, 3, 9 | Yes |
| F C D D C C D | 0, 10, 9, 14, 0, 10, 9 | No |

Both finish at (9,9,10,3). Even all future experiments cannot tell these pasts apart from that state. The [historical theorem](Past.lean) gives the exact one-bit refinement for the Boolean question. This cost is informational. It does not implement reversible accumulation of an ever-seen flag or reconstruct the whole path.

## Verification

- [Main run](native.log) and [cleanup run](reset.log) cover 96 ordered source pairs, two resident conventions, two formation conventions and two comparable outcomes. [The driver](test.py) enumerates 384 graphs and verifies 768 comparisons. [Reset checks](reset.py) independently replay all 768 releases and reconstructions.
- The Obelisk [native](decoders.json) and [local](local-decoders.json) finite checks use the two short production orders at 9,10. Their minima are 1 for the extra permission given the production trace, 0 with the vacancy already observed, 2 using only the two separate offered probes and no trace, 1 using the vacancy alone, 0 for a trace with aligned laws, and 1 for historical occurrence. The [release receipt](release-check.json) and [local replay](release-local.json) verify the additional reconstruction bit. Each native request is repeated with its expected SHA-256. The universal bounds are in Lean.
- Run `sh replay.sh` here using the existing prior studies and shared read-only caches. Add `--controls` for [earlier fixtures](baseline2.log). The viewer is built from [the exact traces](runs.json) and checked with a DOM stub. No browser rendering test is assumed.
- [Lean audit](proof.log) checks 31 new theorems, the recovery theorem and three prior results. Each file was checked with Lean 4.36.0 using `lean -j1 -DwarningAsError=true`. The [audit script](audit.sh) checks the three-standard-axiom limit and rejects proof placeholders. The cleanup calculation is divided into [finite transitions](Parts.lean), [branch and path validity](FinishGate.lean), [release](ReleaseGate.lean), [composition](JoinGate.lean), [reconstruction](RebuildGate.lean) and [the minimum output](ReturnHome.lean). All new collision and minimum-repair results use `Obelisk.recovery_iff_constant_on_fibres` directly. This is a separate study with no changes to the v7 registry.
