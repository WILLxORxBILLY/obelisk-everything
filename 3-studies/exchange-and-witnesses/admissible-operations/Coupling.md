# Can the first coupling be derived?

**Bare charge and otherness permit permanent separation.** In the completed model, allowing all local turns leaves exactly one choice about which turns can be performed by sequences. Either only local turns are possible, or every mixed turn is possible. The dividing assumption is whether the boundary is respected by the operations.

## Separation survives all local operations

Start with two independent nondegenerate binary alternating spaces V and H. Their joint comparison on pairs is

    Ω((x,y),(u,v)) = B_V(x,u) + B_H(y,v).

The sum is modulo two. This direct sum is an additional model. On bare symmetric, irreflexive comparison tables one can simply take the disjoint union with zero cross entries. No cross edge is forced. For the independent-renaming issue see the [unmarked encounter study](../witness-encounter/README.md).

Write T_q(z)=z+Ω(z,q)q. A visible turn acts on (x,y) as (T_u x,y). A hidden turn acts as (x,T_v y). Every fixed word of these turns acts separately, so (x,0) can never acquire a hidden reading. Even with local adaptation two trials with identical hidden inputs and identical local randomness have identical hidden transcripts by induction unless the hidden side receives something from the visible side. A common scheduler that reads one side to control the other already provides a channel.

There are two models on the very same joint space. Permit only the local turns, or permit all turns. They have the same charges, comparisons and local experiments. They differ on whether the blank register can be prepared. A mixed profile (u,v) exists as a mathematical pair in both. Permission to use it as a control is extra. Global XOR of the two pure labels followed by automatic admission as a control would supply precisely that permission.

## A conditional derivation without postulating a mixed axis

Choose one local question p=(u,0) and one h=(0,v), both nonzero. A target z gives local bits Ω(z,p), Ω(z,h). Suppose a joint response J preserves all comparisons, changes some target and fixes every target on which **both local answers are positive**. No mixed control, linearity or update formula is specified.

**Then J must be T_(p+h).**

For any x the displacement Jx+x is silent to every fixed target by comparison preservation. The doubly positive targets span the hyperplane where the two readings agree. Indeed take one doubly positive z. Every doubly silent t is the sum of z and z+t, both doubly positive. Thus Jx+x lies in the perpendicular line through p+h. If one target moves, every fixed target must be silent to p+h by comparing it with that moving target. So every target with differing readings moves. A target with equal readings cannot move, since comparing it with a moving target having differing readings would flip their comparison. This proves the formula. [Lean theorem](Coupling.lean).

| Visible answer | Hidden answer | Joint response |
|---|---|---|
| 0 | 0 | Neither changes |
| 1 | 0 | Both change |
| 0 | 1 | Both change |
| 1 | 1 | Neither changes |

On (x,0) the hidden output is B_V(x,u)v. This transfers exactly one binary reading. With no preferred labels beyond the two questions, a single unchanged doubly positive example suffices for the fixed-class premise. Local comparison symmetries fixing each question act transitively on its positive partners by the [paired alignment argument](Persistence.md).

The double-positive condition has real content. Independent simultaneous turns T_p T_h move every doubly positive target. The identity fixes them all and fails activity. The theorem forces the form of an admitted joint response. Its hypotheses do not follow from the two local tables. It is a version of the [silent witness argument](../forced-third/README.md) with the fixed hyperplane derived from one class of local readings.

## One mixed axis is enough

Now allow every pure turn in each sector and finite sequences. If even one mixed turn T_(u,v) is executable, then every mixed turn is. Local turns carry any active u to any other active u′. For a positive pair use the turn about u+u′. For distinct silent elements first pass through a common positive neighbor. Do the same independently for v. Conjugating the original mixed turn by the resulting local word g gives T_(gu,gv), with g acting by its two local components. This proves the dichotomy. It does not require treating every formal sum as an installed control.

For the [blank two-bit preparation](Preparation.md), use adjacent paired binary basis labels 1,2,4,8 in V and 16,32 in H. Its two mixed axes were 49 and 36. Only 49 need be supplied. The local sequence 11,14,16 sends 49 to 36. In execution order the entire preparation is

    49, 16, 14, 11, 49, 11, 14, 16.

Two uses of the same mixed turn are necessary and sufficient here. One use produces at most two hidden values from blank, and fixed local words cannot increase that count. This is an optimum for mixed uses, not a claim of shortest total word.

## What if no boundary is marked?

A split into four visible and two hidden dimensions is specified by a nondegenerate hidden plane. In dimension six there are 63 choices of a first active vector, 32 positive partners and six ordered positive bases per plane. Hence there are **336 splits**. Each admits 15 visible and three hidden local turns.

The local axes determine their split. Positive comparison connects the active labels of each sector and never connects across it. The components of sizes 15 and 3 therefore recover the two subspaces. Compare the more general [control graph result](../Otherness-Propagation/Controls.md). Every different split supplies some axis mixed relative to the first. If the same machine can use all local turns of any two different splits, it can therefore realize all 63 turns. Merely being uncertain which split a machine uses does not give it those permissions.

The joint comparison symmetries carry any split of these dimensions to any other by mapping paired bases. Thus, if the menu depends only on the **unmarked completed space**, respects every comparison symmetry, and admits any one active turn, it admits every active turn by transitivity. If the split itself is supplied, only independent local relabelings are required and permanent separation is again possible. Neither choice forces an actual event.

## Verification

Run `bash verify-coupling.sh`. [Lean log](coupling-lean.log) verifies the conditional joint-response theorem using the existing alternating-space library. [Finite checker](coupling.py) and [log](coupling.log) enumerate all splits, distinguish their menus, check each mixed axis orbit relative to the reference split, check the fixed hyperplane and verify the compiled sequence on all 64 inputs. The general orbit, factorization and counting proofs are written.
