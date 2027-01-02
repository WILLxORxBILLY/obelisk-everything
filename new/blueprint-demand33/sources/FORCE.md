# Which distinctions survive an unknown demand?

[Lean proof](Demand.lean) · [Axioms](Demand.log) · [Original force][F16] · [Trace query][F21] · [State][F22] · [Original Lean future and continuation][future]

## Authority of the premises

[F2] requires some positive comparison. It supplies no order to keep a particular output. [F5] constructs the four ordered profiles on a frame. [F16] asks which outcomes are compatible with a record. These are different constructions. [D4] and [F15] compare a record with a required observation. [F17] licenses all Boolean functions on distinguished finite records given joint readings, a unit and controlled products. [F20] leaves execution and selection open. [F21] explicitly names the view and admitted continuations as inputs. [F22] does not assert that every query enacts itself. [F9] and [F11] count shared products in one model. [F12] lists outcomes, allowed interactions and accounting separately.

## Remove the observation

On two states take D to be inequality, actions identity and swap. The positive comparison, all four profiles, evaluations and transitions can be identical in two formulations. A constant view allows one reusable state. An endpoint distinguishing view requires two. Even requiring a nonconstant view need not settle it. On three states with D inequality and only identity actions the three singleton indicators induce three distinct two-block demands. On four such states, choosing two or three distinct outcome labels also changes the minimum alphabet. The unit and joint comparison readings suffice to build each view. This argument varies T while holding the rest fixed. If the contract itself requires every comparison to remain recoverable, that already supplies a demand.

If **every** admissible view must be protected simultaneously, include all individually separating tests. On a finite separating bank the identity record is then necessary even with no actions. If instead we ask which distinctions are necessary for **each unknown nonconstant view separately**, the following criterion is exact. Confusing these quantifiers would give the first conclusion for free.

## Pair criterion for a deterministic transition law

For states x,y draw an undirected edge between δ(x,w) and δ(y,w) for **every common action word** w including the empty word. The vertices are all states. Then

1. The F21 rows of x and y coincide for view v iff v is constant on each connected component. Every edge is a same-word constraint, and equality propagates along paths.
2. Every nonconstant Boolean view separates x and y eventually iff the graph is connected. In the disconnected case membership in one component is an explicit counterview. With c components there are exactly 2^c − 2 nonconstant Boolean counterviews.
3. If every distinct pair has a connected graph, every reusable record supporting even one nonconstant observation is injective. This applies to arbitrary output types. Conversely if one graph is disconnected the future record of its counterview is a noninjective reusable record.

The [original record theorem][record] supplies the forward implication from usability to identical futures. [Demand.lean](Demand.lean) formalizes the graph equivalence, the Boolean converse and the arbitrary-output lower bound. The counting step is elementary finite enumeration of component labels. Restrict words to length at most h for the identical criterion at bounded horizon. Distinct views can require different witness words. A single word separating a pair for every possible view is a stronger claim.

## Remove the action law

The two-state constant counterexample already survives every action. Requiring nonconstancy is an added commitment. On three states, identity alone allows a two-state record for one singleton view. With a three-cycle every pair generates a triangle, hence requires all three states for that same view. The full comparison algebra can remain unchanged.

The earlier [transport dichotomy][transport] is a related result for all turns on nonzero separating comparison states. Here the criterion works for an arbitrary directed deterministic action system, including irreversible actions, and gives explicit failures. This is a congruence test. No historical priority claim is intended.

## Replay

Linux, Lean 4.15.0, compiled Chain from the [pinned build](../force-discovery/build.sh). From this directory run

```bash
LEAN_PATH="$build" lean Demand.lean | diff -u Demand.log -
```

Exit 0, no sorry. Printed dependencies are Quot.sound for collapse and propext, Classical.choice and Quot.sound for the remaining two theorems.
[F2]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md
[F5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md
[F9]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md
[F11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md
[F12]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md
[F15]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md
[F16]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md
[F17]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md
[F20]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md
[F21]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md
[F22]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md
[D4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md
[future]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L65
[record]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L821
[transport]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L547
