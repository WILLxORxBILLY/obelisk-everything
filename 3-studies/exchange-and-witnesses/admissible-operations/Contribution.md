# What does a change contribute?

Assume the binary alternating comparison and positive exchange from [Support](Support.md). At a→b the target y becomes y+x, with x the actor charge. For any unchanged probe z,

    B(y+x,z) + B(y,z) = B(x,z).

The old target y distinguishes the two values since B(y+x,y)=1 and B(y,y)=0. It need not remain available. Directly by Obelisk.recovery_iff_constant_on_fibres, the comparison row on a specified probe set recovers the choice between the two values exactly when at least one probe compares positively to x. This is a binary decision on a fixed pair of alternatives.

## Silent changes

Let the comparison graph be a path 0–1–2–3–4–5–6–7. Act 0→1. The only participant positive to 0 was 1 itself. All comparisons stay identical. Every proposed word of native exchanges therefore has the same legality and graph transcript from either configuration. The same holds inductively for choices based on the common transcript. Access to the old target, a fresh external probe, a record of the action or raw vector coordinates changes the observation model.

More generally this silent action on the population coincides with applying T_x(z)=z+B(x,z)x to everyone. Every other charge is fixed. T_x is linear, is its own inverse since B(x,x)=0, and preserves B because the two cross terms cancel. It preserves equality and commutes with addition as well. In a description identifying configurations related by this symmetry there is no new relational state. There is still a different target vector in fixed coordinates. A silent action cannot be in the triangle rings because it lacks a third positive neighbor of x.

## A visible change can be indispensable at a distance

In the earlier 12-edge alternative, 1→2, 2→4, 6→2 share 2 on both sides of the middle action. Yet 2→4 flips the comparisons of 4 with 1,3,6,7. It contributes to the triangles at both joints. Neither adjacent exchange uses 4.

The stronger witness is the 40-edge word mixed in [Contribution.lean](Contribution.lean). It passes the unordered triangle test from the same seed, has 40 distinct graph configurations, uses every position as both actor and target, and returns all formal charge expressions after 12 laps. The first two contacts are 0→1 and 1→2. It takes the formerly rejected 2→4.

For each occurrence omit that action and hold the other 39 fixed. From one endpoint follow the remaining word, and from the other follow its reverse. Record the first illegal contact using positivity alone. No failure is inferred merely from losing closure or triangle compatibility. All 40 omissions cause failure in both directions. Here are all occurrences whose target is absent from both immediate neighbors. Distances count the first tested neighbor as one.

| Occurrence, starting at 1 | Exchange | Listed direction | Reverse |
|---:|---|---:|---:|
| 4 | 4→6 | 6 | 11 |
| 7 | 3→0 | 8 | 6 |
| 10 | 2→6 | 4 | 6 |
| 14 | 1→6 | 4 | 4 |
| 17 | 0→4 | 14 | 5 |
| 22 | 2→4 | 11 | 11 |

This tests necessity for the specified word. It does not rule out a different completion after deletion.

## Where the assumption enters

At a positive triangle joint with central a→b and third position k, undoing the central edge silences b→k and leaves k→a enabled. Those are the two possible ways of attaching the neighbor. Thus demanding that each exchange be indispensable to the bare legality of at least one immediate neighbor is exactly target coverage. It restates the extra law. Requiring an observable change, or even an indispensable effect somewhere else around the ring, is strictly weaker.

The next test is to keep only exchanges that depend on one another and ask whether the resulting dependency relation has an intrinsic adjacency independent of the chosen listing. For example, omission of the 22nd exchange first blocks a contact 11 places away on either side. That dependence supplies a candidate relation without requiring neighboring slots in the original ring.

[Search](contribution_probe.py) · [Verification](verify-contribution.sh). Run bash verify-contribution.sh. The finite certificates use native_decide. The visibility, probe recovery and joint arguments are general Lean proofs.
