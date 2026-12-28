# When does an expression imply an event?

**[When can the expression count?](Memory.md)** Full future behavior remembers every product count. Preserving every option while recovering those counts has an exact exception. [Checks](verify.py)

**[Endless changes without a decision](Progress.md)** Even if the seven-candidate experiment must keep acting and changing, its first forced question need never lead to an answer. [Closed transition check](loop.py)

**[The majority theorem](Majority.md)** Every query can be realized separately. Two different singleton queries cannot appear on one continuing history. [Lean](Majority.lean)

**No general implication to a next event.** Fix the expression, all its legal actions, even every result of every hypothetical continuation. Pick a possible first act. Designate the empty prefix as actual in one model, the one-act prefix in another. All the fixed data agree. This needs no idle action. It works again at any reachable node, counting events from there. A terminal node gives no possible next act at all. This is a countermodel to deriving occurrence from static and possibility data alone. If the semantics also restrict which runs count as complete, one must check those restrictions separately.

**Exactly what can force a positive answer?** Fix an attained observation r across the admitted histories. It forces occurrence iff every admitted zero-event history is excluded by r. For a fixed start admitting the empty prefix this reduces to one test, r differs from the starting observation. Apply this to the specified evidence, including an instantiated construction if one is supplied. Evidence of a birth can settle a past event without settling a next event. An eventuality on *all complete runs* instead needs the zero-event completion to be excluded. Requiring maximal paths from a nonterminal node does this by definition. Prefix legality alone says nothing about which prefixes are complete.

[Boundary.lean](Boundary.lean) proves the fixed-start iff, the two designations and the exact obstruction for the entire response function on suffixes. With partial actions include an illegal result in the response. A positive path back to the original response function destroys even that test. Compare [ActionLaw.can_stop](../ActionLaw.lean), which concerns prefixes.

## Checking the tempting escape through activity

Under the consolidated language root `1-obl-language/20261222-repo-obelisk-obl-foundations`, see fundamental-9d56c052/DICTIONARY.md (Active 2-End State), lean/UnifiedDots.lean:344–356 and sources/spec/D6/text.md (execution amendment). The theorem on independent eigenlines of a traceless operator relates two different eigenvalues, nonzero eigenvalues and positive square. It quantifies over no time or successor. Both eigenlines can even be fixed as projective points. Removing idle state syntax does not select a history.

- [Lines.obl](Lines.obl) uses actual line composition. AC goes to BC and back to AC. Both changes are real. Even all three port readings confuse stages 0 and 2. The stage flag is supplied as a target. This example concerns the line, with no claim that its construction history was erased everywhere.
- [Stops.obl](Stops.obl) encodes an F18 turn under replacement, x to x+a and back, B(a,x)=1. Alternation proves identical future answers for stages 0 and 2 for all lengths. This is a table, with a separate argument for its continuation column. Keeping the products as extra things would change the example.

Precedents at d92abba426b55635cc47e15e88d22c280556e9bf include obl-settlement-20261220/Settlement.md:111–119 under that language root, 3-studies/otherness/Otherness-Actuality and 3-studies/memory-and-records/earlier/minimum-recovery/occurrence. The basic insufficiency of a menu was already recognized. The issue here is how far the obstruction survives stronger readings.

## Replay

Run here. Use the exported B built as in [REPLAY](../REPLAY.md) with the consolidated stand-in for the unavailable v8 dependency. Python 3.12.14, Lean 4.36.0. All commands exited 0. No proof holes or added axioms in Boundary. Imported theorem reports propext, Classical.choice, Quot.sound. The isolated builder lists the exact archived v7 and fallback v6 imports. The evaluator accepted five judgments each in Lines and Stops, plus eight in Cases, and rejected each when reversed alone.

```sh
work=$(mktemp -d)
lean Boundary.lean
python3 -B build_active.py "$work/active"
python3 -B cases.py "$work"
```
