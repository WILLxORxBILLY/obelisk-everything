# All six values obey their defining equations after every move

[Question](README.md) · [Native turns](Frames.obl) · [Independent check](Frames.py)

## Dependencies used

Take the three nonzero meanings a,b,c of a single binary comparison plane with c=a+b. Any two different meanings compare positively. The row of the third is their disagreement at every probe and neither parent alone determines it. For instance the answers of a on b and c coincide, whereas those of c differ. The same argument applies in every order. This is the reciprocal joint dependence of the archived [Dependence](../../../3-studies/memory-and-records/continuation-readout/dependence/README.md) study, with all consequences realized internally.

Use two ordered triples A,B, each containing these three meanings once. In each triple every slot is defined to equal the disagreement of the other two. These are the mutual equations in the [Rotated Return Theorem](../../../3-studies/memory-and-records/Obelisk-Self-Reference/forcing/self-reference/README.md). All six equations hold simultaneously. Every slot can be an actor and every slot can change.

Use the following explicit interaction law. Tᵢ acts by Aᵢ on the whole of B. Uᵢ acts by Bᵢ on the whole of A. To act by a is to fix a and swap b,c, precisely [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) applied at each target slot. This update is also forced once the matching slot is kept fixed, one other slot is positively turned and the third is required to satisfy its defining equation. The unchanged triple provides each actor. The permission to perform these interactions as single commands is supplied.

All six commands are always available. Each is an involution, involves two positive turns and changes the internal matching between the triples. All three pairwise dependencies in both triples survive, and every slot still has two active contacts across the two triples. The entire six-slot configuration determines every next configuration. Even the smaller table of comparisons between the triples updates autonomously, since it tells which two slots to swap for any command.

## An equal-length collision at every step

In the following table abc denotes an ordered triple. Start at (abc,abc). The step T₁ gives (abc,acb). Read words from left to right.

| Experiments | From the original start | After T₁ |
|---|---|---|
| U₁ then T₂ | (acb,bac) | (acb,bca) |
| T₃ then U₃ | (bac,bac) | (acb,bca) |

Originally the first slots of the two triples disagree in the first result and agree in the second. This difference is used by the system itself. It decides whether a later T₁ turns B₁ or leaves it fixed. After T₁, **every slot of the two results is identical**. No further common experiment on the configuration can distinguish them. A separate execution log would still tell which words had been performed.

The same example applies at every state, to every command. Exchange the triples if needed so that the acting triple is A. Name its chosen actor a and rename its other slots b,c. Reindex the two triples separately so that at this start both read abc. These renamings carry the full command menu onto itself. Transport the table back. The inverse step has its own losing pair, so every step also gains a pair in the forward direction.

This proof covers literal slot identity, the internal cross-comparisons, and any observation that distinguishes the old endpoints by a future experiment. All equations, permissions and opportunities for later interaction survive. No old case labels, desired outputs or fixed external actors are needed.

## What reciprocity changes

Index the matching by f such that Bⱼ=A_{f(j)}. If τᵢ fixes i and exchanges the other two indices, then Tᵢ sends f to τᵢ f, and Uⱼ sends f to f τⱼ. Thus f is a sufficient six-state description for the internal comparisons. Actions on only one side preserve every distinction between words, by cancellation. With both directions available the same statement fails for every genuine change.

More generally suppose independent left and right multiplications generate all maps f ↦ l f r on a group G. Preservation of all word distinctions from f to g holds exactly when f⁻¹g belongs to the center of G. Indeed two actions agree at g iff

    (l′)⁻¹ l = g r′ r⁻¹ g⁻¹.

Every right difference is possible, and one may choose the left difference to equal its conjugate by g. Agreement at g therefore implies agreement at f precisely when the two conjugations are identical. The center of the permutations on three slots is trivial. Thus on the internal comparisons only a return to the original matching preserves all distinctions, even for a composite block.

## Replay

From here, using Python 3.12.14 and B exported as in [REPLAY](../REPLAY.md), both commands exited 0.

```sh
python3 -B Frames.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
```

All 216 state and command combinations have a literal collision of the stated type with two-letter words. Equal-length one-letter words never suffice for a literal collision, since the six commands send a configuration to six different configurations. The native evaluator, with the consolidated v8 stand-in, accepted five judgments about the explicit turns and rejected each reversal. The refuted recovery has rows 0 and 1 as witnesses.
