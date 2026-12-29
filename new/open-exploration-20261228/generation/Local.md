# When continued change forces the missing effect

[Lean comparison](Local.lean) · [Checks](Local.py) · [Negative result](README.md) · [Profile synthesis](Profile.md)

A global command can be absent while its precise action becomes unavoidable on the part of the system that remains active. Here are both a structural characterization and two smallest examples.

## Can old words perform the operation anywhere?

Let χ be a required multiplicative bit on the finite actual word monoid S, with χ(1)=1. An active implementation at x means an actual transition x → z with χ(x)=1 and

    Q_z = Qₓ + χ.

This equality concerns every future answer, not just the display. Throughout this note compare future rows and assume reciprocity and self-silence as in the [setup](README.md).

**Local implementation theorem.** The following are equivalent.

1. Some two actual rows **compare positively and differ by χ**, even without a path assumed between them.
2. Some transition actively implements the operation.
3. There are actual words e,w with e²=e, ew=we=w, w²=e and Q_w=Qₑ+χ. From **every** starting row x, the same word e preserves χ(x) and prepares a state where w acts by the prescribed toggle. It undoes itself there.

**Proof.** If two rows differ by χ then χ belongs to the old span. Denote its representing vector by c. From [the turn theorem](Profile.md), xc=χ(x)c and c is central, since λ(cat)=χ(a)χ(t)=λ(act). Also c²=0.

Write the positive pair as a and z=a+c. Its pairing is B(a,z)=B(a,c)=χ(a)=1. Take a positive power e=a^k which is idempotent. Such a k exists by eventual periodicity, taking a large multiple of the period. Put

    w = a^(k−1) z = e+c.

This is an actual product. Since χ(e)=1 and ec=ce=c, we have ew=we=w and w²=e. For every actual x,

    χ(xe)=χ(x),     (xe)w=xe+χ(x)c,     (xe)ww=xe.

This proves 1 implies 3. Applying 3 at the identity proves 2. For 2 implies 1 evaluate the changed row at x and use self-silence and reciprocity. The positivity clause matters. The two rows 0 and c, if present, differ by c but compare silently.

Thus a positive pair yields a **uniform preparation and readout using only old words**, even on one unknown system. Apply e, read the display, apply w, read again and repeat w to restore the prepared state. The XOR of the two readings is χ(x). The word e can sacrifice other information. If the global probe is absent, e cannot be 1, and this preparation cannot be globally reversible. Contrast with exact restoration of x in [the seven-state example](Witness.md).

There is also a precise connection to [actor generation](Actors.md). A positive pair differing by χ gives c by one turn and gives the global profile transformation by three original turns, T_a T_z T_a. The actual product w works directly on Se, the left ideal of prepared states. The product 1+c may still be absent from S.

## When is use forced?

Consider infinite histories from the identity in which consecutive rows differ. A word leaving the row unchanged can be omitted without changing later answers. This is a conditional quantifier over histories, not an instruction to take a step. We require at least one infinite changing history. For this criterion allow **each finite word as one step**, and suppose the global probe is absent.

**Theorem.** The following are equivalent.

* Every such history actively implements χ at least once.
* Every such history eventually implements χ at every step.
* Every nonsingleton mutual-reachability class consists of exactly two rows that compare positively and differ by χ.

Indeed each row has at most one possible partner since rows are distinct. In a class that fails the third condition, choose two states that are not an active pair. Move directly from 1 to one of them, omitting this step if already there. The initial step cannot implement χ because the global probe is absent. Alternate between the two by words witnessing mutual reachability. This avoids the effect forever. Conversely a finite system can strictly descend between classes only finitely often. Its final class along an infinite changing path is nonsingleton. If this class is an active pair, every subsequent change implements the effect. This proves all implications.

For a fixed generating alphabet the second and third conditions are still equivalent. Every changing edge internal to a class lies on a repeatable cycle, so every such edge must be an active pair. A connected class with each vertex having at most one partner then has size two. The first condition alone on that alphabet means that deleting the active edges leaves no changing cycle accessible from 1 via the remaining edges. Counting words as steps avoids attributing inevitability to one particular subdivision of a word.

**What bit could possibly be forced this way?** It must be exactly the indicator of the states admitting indefinite change. A χ-negative state cannot change indefinitely, since jumping there from 1 would give a history avoiding the effect by multiplicativity. In the other direction one active pair yields e,w above. Every χ-positive x can reach xe and then alternate it with xw forever. In particular **at most one distinct bit** can be inevitable in this sense. If the source y itself remains live and χ(y)=0, the effect cannot be inevitable. Protection of y as a suffix is a different condition from its own liveness as a prefix.

## Two systems with the very same comparison table

Take S={1,t,e,u,y,0}. The multiplication is commutative, with identity 1 and absorbing zero. Use

    e²=e,  eu=u,  u²=e,  te=e,  tu=u,
    1y=ty=ey=uy=y,  y²=0.

In system F set t²=e. In system A set t²=1. Use the same display in both, one exactly at t,u,y. The table gives all products unambiguously. Associativity on the upper four elements follows by regarding {e,u} as a two-element group on which both 1 and t act identically. For triples involving y the number of y factors decides y or zero, unless zero already occurs. On the remaining triples involving only 1,t the sole nontrivial check is ttt. The resulting common comparison table, in the displayed order, is

| Row | Answers |
|---|---|
| 1 | 010110 |
| t | 100110 |
| e | 000110 |
| u | 111010 |
| y | 111100 |
| 0 | 000000 |

The rows are distinct, reciprocal and self-silent. Both systems have exactly the live states 1,t,e,u. The source y is protected since every live prefix fixes y. It reaches {y,0}. The indicator χ of the four live states is the unique required bit. Indeed any separating multiplicative witness at e is one at t and u by te=e and u²=e, and zero on y and 0. The axis χ equals Qᵧ. The proposed global action has row 101010, absent from both systems. The old command u implements it exactly on every member of eS={e,u,y,0}, swapping e and u and fixing y and zero.

**System F forces local use.** Every infinite changing history from 1 enters {e,u} within two steps. From there it alternates between them forever. The effect is nontrivial and mandatory on every subsequent transition.

**System A permits permanent avoidance.** Repeating t alternates 1,t forever. The display changes at every step, but neither state has an actual row partner differing by χ. The same prepared implementation at e remains possible.

Thus even the entire comparison table on the named representatives, the live set, the protected source and the required profile are insufficient to determine this form of inevitability. Composition settles it. For example ttt displays zero in F and one in A. Agreement on the named comparison table does not mean agreement on all word comparisons.

### Sharpness

Under the word-step convention, require a protected nonzero source y, silent zero, nonvacuous forced active use of a multiplicative bit vanishing at y, and a missing global probe. The identity cannot belong to a nonsingleton class, as it has no active partner. A final pair, 1, y and 0 therefore require at least five distinct states. At size five the only positive states for χ are 1 and the pair. An idempotent power p of a member of the pair remains in the pair. A power equal to 1 would make that member a unit. The ideal pS contains both members of the pair and zero. Also py is nonzero by protection, and χ(py)=0, so py=y. Consequently p fixes every element other than possibly 1 on the left. But λ(p)=λ(1)=0 as both are idempotent. The rows p and 1 coincide, a contradiction. Six states are therefore necessary and sufficient. Four is also the minimum binary rank, by distinctness and even rank of a perfect alternating pairing.

[Local.lean](Local.lean) verifies table agreement, global absence, local correctness, inevitable use by the second transition's endpoint in F, and the avoiding run in A. [Independent checks](Local.py) verify the multiplication and the general tests on finite tables. The structural and minimum-size arguments are written proofs.
