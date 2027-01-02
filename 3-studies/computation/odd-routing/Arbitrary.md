# What transport forces before choosing a memory

[Lean theorem](Arbitrary.lean) · [Reuse](Reuse.lean) · [Four closed records](Four.lean) · [Verification](arbitrary.log)

**Any executable permutation that respects fresh writes is cyclic or identity.** This holds before counting states. A nonidentity transport is an extra existence condition. In a minimum memory that supports such a transport and composes independent histories, the history group is forced to be Q₈ × C₂.

## Why reflection fails for arbitrary hidden states

Use the four visible labels and strict mixed writes of [the circuit study](Permissions.md). Each operation reads one source on each side, computes F from visible labels, and applies the resulting letter to a third register. The two left registers are target x and scratch r. Right contains scratch d and an externally prescribed read-only control which can vary at each instruction. No supplied active left reference. Scratch may start anywhere. No instruction sees a hidden coordinate. At a destination a letter acts on its full state, with arbitrary hidden dynamics.

A zero letter acts identically. Letter a covers visible XOR by a, is injective, and distinct active letters in opposite orders disagree at every start. A transport T must be realized by a program on every input with scratch restored. It covers a permutation f and respects the elementary mixed write

    T(write(p,F(a,b))) = write(T(p),F(f(a),f(b))).

This is the interaction requirement from [Composition](Composition.md). Ordinary endpoint routing still permits a reflection. Taking a=b gives T(p · a) = T(p) · f(a).

**The crucial preparation.** Start x,r,d anywhere over visible zero. Every instruction has a zero left source. Consequently every instruction is idle. Since the transport must work for these scratch values too, T fixes every point over zero. This proof needs neither commutative hidden updates nor a finite memory. It extends to more scratch of arbitrary initial contents if the left sources can all start idle. It does not cover an additional active left input supplied as a resource.

Hence every word with zero total from a visible-zero start has exactly the same endpoint as its relabelling. This is the general theorem closed. If f exchanged a,b and fixed c, it would equate abc and bac. Cancelling the last c contradicts order persistence. This uses no assumption that triangles are nontrivial, that a repeat persists, or that any rotation exists. Conversely the identity program always exists. Any nonidentity permutation remaining is a three-cycle, and repeating its program supplies the inverse.

## Why existence is independent

The [previous semidirect product example](../../obelisk-v7/research/v7/return-action/WithoutRenaming.md) has 16 states and passes repeats, order, triangles and alternating four-step returns. AA and BB differ at blank. A nontrivial cycle would identify AA, BB and CC there. Thus only identity is possible. See rivalRigid. This example even has a history product. So persistence plus composability cannot supply motion by itself.

## A rotation need not imply quaternion history

In a rotating model, identify every fibre with the zero fibre by its one-letter move from zero. For finite registers these are bijections since each letter is an injective self-map. The transport fixes the zero fibre pointwise and carries these identifications to one another by the fresh-write law. Thus apart from idle, the table on fibre slots has just three unknown permutations.

| Visible edge | Slot action |
|---|---|
| zero to active | identity |
| active to zero | s |
| A→B, B→C, C→A | u |
| reverse active edges | v |

The direction used to print the table is arbitrary. Every move between two visible labels is specified by their XOR. The [enumerator](edges.py) tests every triple of permutations at one to four slots and all repeat, triangle, order and alternating-return conditions. The two origins zero and A suffice by cyclic rotation. [Simultaneous slot renaming](classify.py) yields these exact finite results.

| Slots | Tables | Classes with labels fixed |
|---|---:|---:|
| 1, 2, 3 | 0 | 0 |
| 4 | 18 | 3 |

Each class contains six tables. One class uses the three nonidentity Klein translations. The remaining two are mirror images with slots modulo four and increments (s,u,v) = (1,1,2) or (1,2,1). Their generated action groups have 64 elements and each letter has order eight. These counts are computational, separate from the Lean results.

The second type really supports rotation. [Witness](Witness.lean) and [Finish](Finish.lean) check 6,574 positive writes implementing the cycle in the (1,1,2) model, restoring both scratch registers and preserving all three initial slots. The proof checks all 64 visible triples, then commutes arbitrary slot increments through the program. Relabelling controls by a transposition gives the mirror implementation with inverse cycle, since F is equivariant. [Positive](Positive.lean) checks the Klein model using two previous 1,610-write exchanges.

## The question that distinguishes the rivals

Can two histories recorded independently be concatenated using only their records? For a reachable machine, product_iff in [Reuse](Reuse.lean) proves this is equivalent to recovering the action of the second history on every preparation from its blank record. The proof uses Obelisk.recovery_iff_constant_on_fibres directly.

In the modulo-four model AA and BB both finish at visible zero, slot 1. Yet AAA ends at A, slot 1, while ABB ends at A, slot 3. By Obelisk.recovery_iff_constant_on_fibres even the single question asking for the record after prefix A is impossible. The mirror gives the same discrepancy. Thus this one prefix test suffices within the enumerated minimum classes. It does not establish general composability of arbitrary larger machines.

## An independent proof without the table search

Assume reachable finite memory, persistence of repeats and triangles, the order condition, an executable nonidentity transport respecting fresh writes, and a product for independent records. Chronological concatenation makes reachable records a monoid. Right multiplication by each letter is a permutation, so every letter has a positive inverse via a finite power. Thus the monoid is a group. There is no assumed group-size bound or assumed symmetry of named generators.

The general closed-word theorem, applied also to the inverse cycle, gives

    S = AA = BB = CC
    U = ABC = BCA = CAB
    V = BAC = ACB = CBA.

All three are central. S is a power of each generator and each triangle can be cycled through any one generator. Repeats and triangles persist, and order with cancellation gives U ≠ V. The [Lean calculation](Four.lean) derives U² = V² and UV = S³ by these equalities alone. If S = U then V = S² and S² = S⁴, making V trivial. The other case is symmetric. Thus 1,S,U,V are four distinct records over zero. Multiplication by a letter carries them bijectively to each other visible fibre. At least sixteen records are necessary and the positive construction attains sixteen.

At equality, these four exhaust the zero fibre. Four.minimum proves S² = U² = V² = 1 and UV = S. Thus V = SU, so cancelling C in BAC = SABC gives BA = SAB. Together with A² = B² = S this gives the quaternion relations. The eight forms S^e A^i B^j for binary exponents are distinct by visible projection and S ≠ 1. They are closed under multiplication by the relations. U is an independent central involution since only 1,S in that subgroup lie over zero. Finally C = (AB)⁻¹U. The resulting group is Q₈ × C₂. This identification and the passage from finite reachable records to the group are written deductions. The intermediate algebra, transport obstruction, rival and positive circuits, and recovery tests are kernel checked.

The original starting data still need a reason for at least one label to move under a transport compatible with fresh inputs. Neither direction needs to be chosen. One concrete remaining question is whether an independently specified boundary operation must transport a fresh label to a different one while preserving subsequent interactions.

## Replay

Run `sh verify-arbitrary.sh`. It uses Lean 4.36.0 with one job, warnings as errors, and the existing read-only Recovery object in v7. It checks the embedded instruction list against [rotation.word](rotation.word) and runs [an independent replay](scan.py). The optional [synthesis](ring.py) starts from two visible transpositions, computes their slot errors and prepends visible identity loops selected by elimination modulo four. The explicit word and kernel checks do not trust that synthesis. Lengths are upper bounds.
