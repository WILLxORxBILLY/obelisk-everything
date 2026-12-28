# Can a distinction act without becoming a stored charge?

The [shared reading](Shared.md) of a positive pair a,b is the profile recording which probes distinguish them. The [actuality result](../Otherness-Actuality/README.md) leaves both frozen and active worlds possible. The [reuse study](../Otherness-Reuse/README.md) permits archiving the report and stopping. Here we ask what can be learned if the original two charges can be reused on an independently prepared target. No experiment is assumed to have occurred.

## A test that never installs the third control

Use the completed nondegenerate binary alternating model with active charges V minus zero. F(q,x) is the new target when q acts. Its inputs are only q and x. Controllers are reusable and remain unchanged. There is no additional memory. The local restriction is

    F(q,x) belongs to {q,x,q+x} and is active.

This follows from the [no new witness condition](README.md) or from full comparison symmetry. We need only the displayed restriction, so each ordered distinct pair may make its own choice. In particular F(q,q)=q. We do not assume that positive comparisons cause motion, that silent ones leave targets alone, or that the two orders of an interaction agree.

On a fresh target t apply a, then b, then a. Write

    W(a,b,t) = F(a,F(b,F(a,t))).

**Theorem.** The following conditions are equivalent.

1. Every ordered positive pair a,b passes these tests.
   * W(a,b,a) differs from a.
   * W(a,b,a+b) equals a+b.
   * For each distinct silent a,x, check W(a,b,x)=x for just one b positive to a and silent to x. Such a b exists by independence of the two comparison rows.
2. F(q,t) = t + B(t,q)q for all active inputs.
3. On every ordered positive pair and active target, W(a,b,t) changes t exactly when B(t,a) differs from B(t,b).

In the third test of item 1 the choice of b is per silent pair. The first two tests use every ordered positive pair. A target carrying the label a+b can be used to verify the return. The implementation uses only a and b as controls.

## Proof

**Positive inputs.** If F(b,a)=a then neither a nor b can move a. The first test rules this out for all ordered positive pairs. Put c=a+b. The three labels a,b,c are pairwise positive and all intermediate states starting there stay among them. The second test ends at c after an a step. That step cannot start at a, which stays a. It cannot start at c, which a must move. It must start at b. Hence F(a,b)=c. Reversing the roles proves F(b,a)=c without assuming a common output. The same argument works for any successful return sequence on this triple ending in a, once positive movement is established.

**Silent inputs.** Choose b as in the third test. If F(a,x)=a, the last two steps give a+b and then b, which differs from x. If F(a,x)=x+a, the next two steps are positive and give x+a+b and then x+b, again different from x. Only x remains. This proves 1 implies 2.

**Action on an arbitrary target.** Under 2 write T_q(t)=t+B(t,q)q. Expansion shows each T_q is linear, preserves comparisons and squares to the identity. Thus T_a T_b T_a is T indexed by T_a(b), which is a+b on positive inputs. In particular

    W(a,b,t) = t + (B(t,a) XOR B(t,b)) (a+b).

Since a+b is active this proves 3. The three tests follow by substituting their targets into 3. This completes the equivalence.

Three elementary uses are minimal for the entire change profile among fixed sequences using just a and b. In the positive triangle, one use leaves its own endpoint fixed. Zero or two identical uses do nothing. Two different uses move all three vertices, including c, which must stay fixed. Three uses suffice in either order ABA or BAB. This claim concerns the specified target protocol and does not assign an intrinsic time or physical cost.

## A concrete separation

On codes a=1, b=2, c=3 in the binary plane, with both controllers held intact, the target traces are

| Start | After a | After b | After a |
|---|---|---|---|
| 1 | 1 | 3 | 2 |
| 2 | 3 | 1 | 1 |
| 3 | 2 | 1 | 3 |

The net operation swaps 1 and 2 and fixes 3. The number 3 need never be supplied as a controller. It may occur as an intermediate target. This derives an operational meaning for the shared distinction even when the original charges do not merge. Nothing here compels the sequence to run. For example the identity rule fails the departure test, and the [overwrite rule](Absorption.md) fails the return test. Both obey the local restriction. The protocol also leaves the unordered pair of controls intact, so its observable effect on a target does not settle which simultaneous update occurs on the pair itself.

## Verification

[Lean](Action.lean) checks the fixed-target obstruction, final-step inference, silent-case exclusions, and general forward identity and change criterion. The assembly of those lemmas, existence of b and minimal length are written arguments. [Script](verify-action.sh) and [Lean log](action.log). The [finite checker](action.py) tries all 729 confined tables on the three active labels. Three pass every first test and only exchange also passes every second test. It checks the formula and shorter sequences across dimensions 2, 4 and 6 and the silent exclusions on every distinct ordered silent pair there. [Results](action-finite.log). These are mathematical checks with no observed physical outcomes.
