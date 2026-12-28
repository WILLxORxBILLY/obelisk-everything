# Can recoverability dictate the next question?

[Definition and depth bound](Families.md) · [Exact search](Action.py) · [Winning tree and exclusions](action.log) · [First move](Roots.obl) · [Feedback](Steering.obl)

**Yes, up to symmetry in this example, conditional on continuing without losing any recoverable distinction.** For six signed states, both successful first questions leave all six possible after either reply. The reply is nevertheless indispensable for choosing the next useful question. No finite list of questions chosen in advance can succeed. Waiting remains consistent with preservation alone.

## What is being preserved?

Use precisely the signed question and reply law of [Recovery.md](Recovery.md), with all nonzero questions, one evolving state and access to past replies. A bank lists possible current states with their original labels. A distinction is a function of the original label that a finite adaptive tree can report correctly on every legal reply path. The profile of the bank consists of **all** such functions. Asking c preserves this profile if each function is still recoverable after the reply, allowing a separate continuation for each function and reply. The first question is fixed across them. This asks to retain existing capabilities without stipulating a preferred output, cost, probability or deadline.

Every function recoverable after both branches was already recoverable before, by prefixing c. Thus preservation is equality of profiles. This is stronger than keeping each pair distinguishable when told in advance that the source is in that pair. A pair-specific strategy need not work on the entire bank.

**Reduction.** When the starting bank admits identification, preserving its whole profile is exactly preserving identification after every reply. Necessity follows by taking the identity function. Sufficiency follows by postprocessing. We verify identification separately with the explicit tree below. This condition is imposed for the investigation. The register does not demand that all acquired capabilities must be kept.

## A finite instance

Use the [five-wire quartet](Extra.md) and two more candidates. Read the coordinates as 1,2,3,a,b. Symbols 0,1 fix Z with their indicated sign bits. Symbols +,− fix X with bits 0,1.

    A   01++0
    B   1+00+
    C   +0100
    D   ---00
    E   0+0−1
    F   11+1−

Write a charge as the integer (z << 5) | x with the first wire low in each mask. Products below add charges. The full nonzero menu contains 527 singular charges. The [search](Action.py) directly computes the two successor banks, including the actual sign update, for every first question. It obtains

| Effect on some possible branch | Number of first questions |
|---|---:|
| A previously distinguishable pair becomes inseparable | 506 |
| All pairs still pass but joint recovery fails | 19 |
| All distinctions survive | 2 |

The successful charges are **24 = XₐXᵦ** and **56 = Z₁XₐXᵦ**. Both are free on all six candidates. The search uses no entropy, randomness or preference for fast strategies. For either initial reply, the first charge and its known sign belong to the new common space K. Thus if any finite continuation works, the [depth proof](Families.md) bounds its minimum depth by four. The solver exhausts that bound, dropping only provably removable steps. A separate replay follows the returned tree from each branch without applying any pruning. The minimum worst-case depth from the start is five.

A revealing failure is charge 48 with reply 0. The surviving bank has no bad pair or obstructed quartet, but still fails the joint search. A certificate at the level of individual comparisons misses this loss.

## Why two representatives survive

Conjugate signed charges by the real controlled sign on wires 1 and a. In binary coordinates send (x,z) to T(x,z)=(x,z+Mx), with M interchanging the two selected coordinates and zero elsewhere. Change the sign bit by ρ(x,z)=x₁xₐ. This preserves q, and

    ρ(v+w)+ρ(v)+ρ(w) = β(Tv,Tw)+β(v,w).

It follows directly from fusion that this relabeling carries the full question law to itself with the indicated reply relabeling. Every candidate here forces Z₁ or Zₐ with sign 0, so the controlled sign fixes each state individually. It exchanges 24 and 56. [Action.py](Action.py) also checks the polarization identity on all charge pairs and the six signed supports.

Thus the set of successful first questions is a single orbit under symmetries of this problem. A deterministic choice respecting all these symmetries would have to be fixed by this exchange, which neither successful charge is. This concerns symmetries preserving the signed operations and menu. Supplying an ordered grammar or a cost for the number of factors can distinguish representatives.

## The first reply is needed for control

Write the first question as c = XₐXᵦ + t Z₁, where t is a bit. Write r for its reply. Afterward K = {0,c}. A productive question here means one in K-perp outside K, i.e. one that grows the common signed space. Repeats and reversible changes of coordinates are excluded from this particular table. Testing every such question gives the complete list.

| First | Reply | Successful productive second questions |
|---|---:|---|
| 24 | 0 | 40, 48 |
| 24 | 1 | 8, 16 |
| 56 | 0 | 8, 48 |
| 56 | 1 | 16, 40 |

The two entries in each cell differ by c. Adding c changes the reply by a known bit via fusion and gives the same updated signed support with the same signs after that recoding. Thus the whole productive choice modulo this redundancy is

    Xₐ + (1 ⊕ t ⊕ r) Z₁   modulo the known charge c.

Given t, this class recovers r and r recovers the class. In the sense of F15 these are equivalent records. A controller deciding this next productive question from a record must distinguish the two possible replies. One bit suffices. This is a statement about the record at this decision point. Repeating c can read the bit back from the evolving state, so it need not be a separately stored external bit. The native table [Steering.obl](Steering.obl) checks both implications and the failure to force the literal representative.

**Why extra blind steps cannot help.** Suppose a fixed list works, with an arbitrary decoder using the entire reply string. Its first charge c is one of the two winners. After r the possible banks have the same common unsigned space {0,c}. A repeated c can be deleted since the decoder already has r. If a next question d is other to c, it is free in both banks. Restrict to its reply zero. By the [transport proof](Families.md), this step is an invertible relabeling of each bank. The underlying charge transformation v ↦ v+B(v,c+d)(c+d) is independent of r. Pull the remaining fixed list back by that same transformation on both branches. Sign corrections can be handled by the decoder using r. Thus the question d can also be deleted, with the remaining list relabeled uniformly. Repeat until the first productive charge. The table gives no charge working for both r values. If the list runs out first, six labels still remain. This rules out every fixed finite list.

## What remains free

This does not derive an obligation to start, an elapsed time, a unique literal selection or which free answer occurs. Stopping with this bank untouched preserves exactly the same capabilities. If the formulation requires successful identification, a tree must proceed because six different labels cannot all be correct at a single leaf. This is a consequence of that reporting task. If it requires only that recoverability survive and it permits stopping, the zero-length history remains a countermodel to compulsory motion.
