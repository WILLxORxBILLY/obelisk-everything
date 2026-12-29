# What does one shared end make necessary?

[Interactive experiment](index.html) · [Worked native examples](Crossings.obl) · [All 64 pairs](Pairs.obl) · [Arbitrary sequences](Remote.lean) · [Private memory](Receiver.lean) · [Verification](evidence/results.json)

The earlier [shared-boundary study](../shared-boundary/README.md) is preserved at [a633699](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a633699f71fa0ee615bd8b0d62ae6daad56552aa/new/shared-boundary). This supplement varies the set of available turn arguments and the record that has to hold the answer. Neither variation adds an operator to Obelisk.

## Before choosing a record

At a simultaneous [Expr meeting](../shared-boundary/PortSource.lean), a receiver in state b changes to take(b,put(v)). Equal emissions force equal updates for that receiver. Whether equal emissions now suffice for all future replies depends on whether every common reply preserves their equality. [Interface.lean](../shared-boundary/Interface.lean) proves both directions.

[OnePort.obl](../shared-boundary/OnePort.obl) illustrates the distinction with actual lines. AQ composed with QC or QD gives AC or AD. Local readings at A, Q and E agree. Testing C on the result separates them. Having the whole returned line, retaining only local incidences and being allowed to test C are different assumptions. Nothing about the shared direction alone chooses among them.

## Fix one observable distinction

The next calculation uses the binary incidence model of [Star.obl](../shared-boundary/Star.obl). The left and right ends are {A,Q} and {Q,X,Y,Z}. Write a = AQ, x = QX, y = QY, z = QZ. Each pair of distinct generators compares positively. Self-comparisons vanish. Use all 16 profiles, the existing turn Tᵢ(v) = v ⊕ B(i,v)i, the exposed bit u = B(a,v), and the original answer q = B(x ⊕ y,v). Only the auditor knows q. Success means that any two origins producing the same retained record have equal q.

For a named leaf i, write dᵢ = u ⊕ B(i,v). Its turn swaps u and dᵢ and leaves the other two d values unchanged. The quantity q is dₓ ⊕ dᵧ. With only x,y,z available, an entire sequence of readings suffices exactly when x and y both occur. Any order works. Missing y leaves a twin obtained by adding axz to the origin. Missing x leaves a twin obtained by adding ayz. An earlier choice of x entails y next only if successful recovery must fit one remaining turn.

| Origin | Start | After x | After x then y | Original q |
|---|---|---|---|---|
| a | a gives 0 | ax gives 1 | ax gives 1 | 0 |
| xz | xz gives 0 | z gives 1 | yz gives 0 | 1 |

A comparison can supply evidence even when the target stays put. In the first row y has zero comparison with ax. Only in the second row does y change its target. Calling a turn and changing a profile are distinct events.

## Allow every generated remote profile as a turn argument

This is a conditional test of the eight arguments o, x, y, xy, z, xz, yz, xyz. These are precisely the profiles with no a coefficient. Here o is the zero profile, xy means other(x,y), and h abbreviates xyz = other(xy,z). The profile h is a combination, so its availability as an actor must be checked separately in any particular formulation.

For each supplied turn s,

    u(Tₛ v) ⊕ u(v) = B(a,s) B(s,v).

An odd argument x, y, z or h therefore exposes its comparison by the difference of consecutive readings. An even argument o, xy, xz or yz leaves u unchanged. The identity B(t,Tₛ v) = B(Tₛ t,v) shows what an even argument does to subsequent tests. The argument xy interchanges x and y and fixes z and h. Likewise for xz and yz. The zero argument fixes all labels.

To analyze a word from right to left, start with an empty list. Prepend an odd label. For an even argument apply its permutation to the labels already collected. These are the effective comparisons of the original profile. This calculation analyzes a supplied word without choosing one. [Cross.same](Remote.lean#L55) proves its exact meaning by induction. Two origins give identical full readings if and only if their initial readings and all effective comparisons agree. On an odd step, equal current and next readings force the two origins to have equal comparison against the actor. Both then add the same term to any later comparison, so equality is preserved.

**Exact condition.** The effective list must contain x and y, or z and h. Each pair has sum xy, proving sufficiency. If neither pair is complete, choose one missing label from each pair. Adding the indicated profile keeps u and all other comparisons fixed and reverses q.

| Missing | x | y |
|---|---|---|
| z | xz | yz |
| h | ayz | axz |

This gives an indistinguishable twin of *every* origin on a deficient path. The [adaptive theorem](Remote.lean#L138) applies when equal readings along the chosen path imply the same route and stopping choice. It grants the auditor both route and readings. A choice based on unobserved private facts would fall outside this locality assumption.

| Shortest orders | Necessary readings for these orders | Decoding |
|---|---|---|
| x,y or y,x | after turn 1 and after turn 2 | u₁ ⊕ u₂ |
| z,h or h,z | initial and after turn 2 | u₀ ⊕ u₂ |

These are the only four out of 64. Once a shortest route begins, the second argument is fixed by the first. With extra room there is another possibility. The sequence x,xy,x has effective labels x,y even though its middle turn cannot alter the public bit. See [the native tests](Crossings.obl#L108).

The [final-bit impossibility](../shared-boundary/SingleStar.lean#L148) survives all remote combinations. The origins o and h are fixed by every remote turn. They require q = 0 but occupy opposite final bits. A last-bit decoder would have to say 0 on both. In a separate test that admits the local a as well as the three named leaves, [x,a,y and y,a,x](../shared-boundary/Bank.lean#L59) are the shortest fixed words that leave the answer on the final bit.

## Where can the result live?

The [earlier selector obstruction](../shared-boundary/Recall.lean) already excludes a fixed function of the current public bit alone. The private-state question is sharper. Use the simultaneous deterministic Expr interface, two fixed remote offers for a two-state peer, one fixed starting state across the bank, and the peer's own state after a common number of meetings as the entire record. Every state may have its own arbitrary response to each input bit. There is no external transcript, variable stopping time or independently supplied phase.

**Exactly three private states suffice and are necessary under these conditions.** Here is a witness in the existing Expr type. Its rows are one example of attainability. No priority or clock is added to the language.

| Peer state | Offers | Takes 0 | Takes 1 |
|---|---|---|---|
| Start | x | E | E |
| E | y | E | O |
| O | y | O | E |

The first meeting receives u₀. At the second meeting the peer receives u₁ and holds its parity. The third receives u₂ and leaves the peer in E or O according to q = u₁ ⊕ u₂. The third offer cannot affect the bit already being received. There is no claim that the answer stays there forever or that the peer elects to stop.

Here is the [two-state lower bound](Receiver.lean#L94). Name the initial state S and the other T, with offers s,t. Let b denote a bit.

1. If S loops on b, two origins with opposite q can both emit b forever under repeated s. The first 24 judgments in [Pairs.obl](Pairs.obl) check one turn and both constant fibres for each of the eight actors. Involutivity makes the two-reading observation repeat. Thus S must go to T on both inputs.
2. If T also ignores the input, the peer follows the same states on every origin. Otherwise exactly one bit b holds it at T. The other bit returns it to S.
3. The zero or xyz origin emitting b stays at T after meeting one and has q = 0. Except for the ordered offers x,y and y,x, an origin with q = 1 can emit b after s and again after s,t. The peer then stays at T forever on that origin too. The 64 native pair tests check both constant fibres. The label 0 of a joint reading is (0,0) since o comes first. The test change(u₁,u₂) = 1 selects (1,1).
4. For x,y and b = 0, use origins xz and axz. Their states after meeting one repeat in triples T,S,T and T,T,S. At every positive count one coincides with the answer-zero peer. Exchange x and y for the reverse order. For b = 1 add xyz to both origins. [The complete configurations repeat](Receiver.lean#L73), so this excludes every common count. At zero meetings every peer is still in S.

This bound counts states of a self-contained receiver. An observer with a separate tape can alternate two offers and let the tape carry the answer. The algebra forces distinctions relative to a chosen recovery test. F20 allows the empty trace, F21 supplies a view as part of the formulation and F22 leaves self-enactment open.

## Reproduction

The archive places shared-boundary and shared-boundary-walkthrough beside each other. From the supplement, use the [earlier pinned environment](../shared-boundary/REPLAY.md) and fresh output directories. The exact successful commands used these paths.

```sh
(cd ../shared-boundary && python verify.py /workspace/scratch/obelisk/boundary/replay)
python -B check.py /workspace/scratch/obelisk/boundary/replay /workspace/scratch/obelisk/boundary/walkthrough/verified
python test_page.py
```

The last optional test needs Python Playwright and Chromium. It tests the page in memory. [pairs.py](pairs.py) reproduces Pairs.obl. [check.py](check.py) compares the generated source, checks the five old receipts, runs the two new sources, reverses every new judgment individually, checks certificates, and follows all 8 × 8 × 16 two-state peers to a repeated joint configuration for the 16 origins. The largest orbit had 31 distinct configurations before a repeat. No peer succeeded. [Orbits](evidence/orbits.json) use four transition bits indexed by 2 × state + input with initial state 0.

The 100 prior judgments matched. All 242 new judgments passed and all 242 flipped controls failed at the expected index. Lean 4.36.0 checked 268 printed certificate declarations and 23 additional proof reports. The dependencies were subsets of propext, Classical.choice and Quot.sound, with no sorryAx. The isolated compiler's direct certify returned 2 for the missing StandardComplexity import. As in the earlier replay, only that unused import was removed for the kernel checks. Both raw and checked sources are retained. The native programs test finite words. Lean handles arbitrary lengths and the Expr interface. The JavaScript demonstration is illustrative.

[Command log](evidence/commands.log) · [Verification](evidence/verification.log) · [Browser tests](evidence/page.log) · [Crossings](evidence/Crossings.json) · [Pairs](evidence/Pairs.json) · [Remote](evidence/Remote.log) · [Receiver](evidence/Receiver.log)
