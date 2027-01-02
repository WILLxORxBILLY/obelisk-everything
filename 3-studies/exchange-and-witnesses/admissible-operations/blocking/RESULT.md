# Can an actor's interference be a charge?

[Interactive experiment](blocking.html) · [Lean proofs](Probe.lean) · [Proof log](check.log) · [Native replays](verify.log)

**For the original XOR exchange the actor itself carries the blocking pattern.** Charge and otherness alone admit copying on exactly the same inputs. In the 15-charge model copying has a blocking pattern that no charge can realize. A charge can describe the change in one encounter without describing the actor's capacity over all its encounters.

## Three questions with different answers

Fix a symmetric yes/no comparison B with false diagonal. An actor a can act on x when B(a,x) is true. A directed rule F writes the new target. Rivals p are distinct from a. Define

    D(a,p)  iff  there is an x with B(a,x) = B(x,p) = 1 and B(F(a,x),p) = 0.

Only x ranges over possible targets. All trials start afresh. A charge z represents the capacity when D(a,p) agrees with B(z,p) for **every distinct rival**. There is no condition at the excluded diagonal. A covering charge can also see extra rivals. A charge is identified by its entire comparison profile when profiles separate the underlying elements.

1. **One encounter.** If comparison rows are closed under pointwise XOR, every change of a row equals a charge profile. For copying the change on a positive target is the sum of actor and target. It varies with the target. See event and uniform.
2. **All encounters.** Copying blocks every silent rival sharing a target, and no positive rival. With all 15 active charges available, every distinct pair shares a target. For actor 1 the blocked set is {4,5,8,9,12,13}. No charge sees even the three members 5,8,13 together.
3. **The actor itself.** For XOR, every common target gives the same answer. Its contact with p flips exactly when a sees p. If change is equivalent to positive comparison, the physical trial is

       F(p,F(a,x)) = F(a,x)   iff   F(a,p) ≠ p

   whenever a and p could both change x. The second attempted exchange tests the first without a separate decoder. See mechanism. A shared target still has to exist. The formula does not initiate a trial.

Even before assuming completion or motion, if the actor represents its own capacity then every positive rival has a common target on which the actor produces a new profile. Otherwise the contact with that rival would remain positive. Thus any positive edge plus this identity rules out universal copying. See necessary and copyCannot.

## The reverse implication

Lean proves the following for one fixed actor in a completed binary comparison space.

* Require every positive write to change the target profile.
* For each positive target x, require three probes distinct from the actor, silent to it, positive to x, whose three comparison rows XOR to the actor row. This static condition is Room. It holds for all 120 positive directed pairs in the four-bit model, with 0 included as a formal sum. It allows recovery of an omitted diagonal and uses no assumption that the actor remains positive to the result.

Then the following conditions are equivalent.

| Condition | Meaning |
|---|---|
| The actor covers its losses | No silent rival is blocked on any target. |
| The actor represents its losses | The set of blocked rivals is exactly its direct neighborhood. |
| Every positive write is XOR in profile | The answer at every probe equals the XOR of the two input answers. |

Proof in [restore, rigidity and equivalence](Probe.lean#L45). If silent rivals cannot be blocked, the three probes in Room remain positive to the result. Their sum gives the missing value at the actor. Adding any jointly silent probe to the actor now shows that it remains silent to the result. The preceding study's Capacity.confinement leaves the old target or XOR. Movement excludes the former. Conversely, closure produces a common target for every positive pair, so XOR realizes exactly the actor's row.

**Why any representing charge suffices under relabeling symmetry.** Further assume separated profiles and that F respects every comparison-preserving involution fixing the actor. These are mathematical relabelings. The shear adding p to charges that see p is constructed directly from the comparison table in makeShears. Suppose z represents the capacity and p is a blocked rival silent to a. Then z sees p. The shear at p fixes a and takes z to a charge seen by z. Representation makes that image a blocked rival. The shear carries it back to z, forcing B(z,z) = 1, impossible. Thus a already covers the losses. [fromTable](Probe.lean#L316) proves that existence of any representing charge is equivalent to XOR under these premises. The proof needs no independently chosen physical shear.

The relabeling assumption matters. In the four-bit paired space interchange the two coordinate pairs by a map S and write x XOR S(a) on positives. The active outputs change, the blocking relation is symmetric, and S(a) represents it. Actor 1 blocks the eight rivals seen by 4. Its ordinary neighborhood differs. This law imports a preferred permutation. Copying respects relabeling and fails representability. Both rivals keep the same direct comparison table and the same movement flags as XOR. The zero-motion rule also explains why change is explicit.

## The exact Obelisk test

Pair bits 0 and 1 and bits 2 and 3, in both directions, modulo two. On finite words of rivals 2 through 15 read every original charge's XOR answer. Ask for the parity of a proposed blocking profile on that word. Words can be empty, reordered or repeated. For **any** profile f, [representation](Probe.lean#L374) proves directly by Obelisk.recovery_iff_constant_on_fibres that recovery is possible exactly when a charge represents f. Four independent rivals 3,2,4,8 construct that charge explicitly. For copying the collision is

| Rival word | Combined mask | Every original charge's answer | Blocking parity |
|---|---:|---:|---:|
| Empty | 0 | 0 | 0 |
| 5,8,13 | 0 | 0 | 1 |

By [chargeFailure, decode and minimum](Probe.lean#L403), any successful supplement must separate odd from even word lengths inside each direct fibre. One bit attains the lower bound. XOR the word-length parity with actor 1's original response. The result covers all finite words. This parity is a mathematical test of representation. No physical counter is assumed. The two-word native finite decoder checks the collision and repair. The independent enumeration checks every subset of the fourteen rivals.

## Can the missing charge be built?

Allow a larger alternating binary space preserving the old **pairwise** comparisons. A single extra pair of coordinates suffices. Put every original active p at (p,1,0), and the desired representative of a at (a,0,1). Add the alternating cross term u v′ XOR v u′ to the old pairing. Original comparisons stay fixed. The new representative sees precisely the complement of the actor's row on its distinct rivals. This extension changes the old linear dependencies. It is not an embedding preserving the old sum operation.

Six binary dimensions are minimal in this regime. The five original labels 2,3,4,8,6 together with any representative for actor 1 force a comparison matrix with rows 2,17,40,52,10,12 in low-bit-first notation. All 64 subset answers differ. Lean supplies an explicit inverse in [gramSource through sixRequired](Probe.lean#L496), directly using Obelisk.recovery_iff_constant_on_fibres. An alternating realization with fewer than six dimensions cannot hold those answers. The one extra bit for a record and the two additional dimensions for a charge realization answer different questions.

**No such representative is generated by the old inputs alone.** Every original charge answers the triple 5,8,13 with even parity. This property survives arbitrary sums and hence arbitrary positive XOR exchanges. A copying representative answers all three positively. The [spanInvariant and cannotGenerate proofs](Probe.lean#L469) apply to any extension preserving those original comparisons. In the explicit lift even the unrestricted span contains only 32 elements, none of the representatives. The closure under positive XOR with all earlier operands available contains 30.

## What the exhaustive calculations establish

[Audit](audit.log) uses a dynamic program on the union of losses over successive target choices. Its state stores the multiplicity and a witness assignment for each pattern. Each of the eight targets has 14 changed active outputs. This accounts exactly for 14⁸ = 1,475,789,056 assignments **per actor** without iterating the full product. Unspecified silent writes are fixed. Only the actor's own responses vary.

| Outcome per actor | Count |
|---|---:|
| Distinct blocking patterns on 14 rivals | 2,151 |
| Patterns agreeing with a charge | 15 |
| Assignments producing those patterns | 119 |
| Assignments producing the actor's own pattern | 1 |

The previous study only required a cover. Direct enumeration here checks equality. A charge that sees the actor remains eligible because the actor is excluded as its own rival.

All minimum repairs use Obelisk.recovery_iff_constant_on_fibres. The generic kernel results are price, panelExact and chartCost. The finite instantiations are exact replays. No knowledge of a completed observation is counted as a free sensor.

* For XOR versus copying the complete direct table plus movement flags on reset trials collide. One test of whether 1 blocks 4 separates them. XOR versus the preferred permutation similarly separates on rival 2. Further passive reads and reset movement flags do not help.
* Given an unknown changed active response assignment, each available sensor is the yes/no answer to whether one specific rival is ever blocked. Testing equality with the actor needs the six silent rivals. Sufficiency follows from rigidity. All 64 supersets of the actor's neighborhood occur, including each single extra rival. This also defeats adaptive tests using fewer than six answers on the matching branch.
* Testing whether **some** charge represents the pattern needs all 14 coordinates for a fixed panel. For every coordinate a [pair of actual assignments](one-flip.json) differs only there and crosses the representation boundary. Reading all coordinates and comparing to each charge attains it. This fixed-panel lower bound does not claim adaptive optimality.
* A different convention asks for the entire copying matrix with self entries set to zero, evaluated on a shared parity word that may include any actor itself. Its rank is 14, versus 4 for direct comparison. Each direct fibre contains 1,024 target values. At fixed direct read every supplement must distinguish all 1,024 by chartCost. Retain target coordinates 5,6,7,9,10,11,12,13,14,15. The script checks all 32,768 subsets and constructs the unique target lookup on these ten bits and the direct read. The native tags case checks the zero and ten singleton residual readings as a restricted panel. This more demanding convention is separate from the one-bit distinct-rival repair.

## The original eight positions

Here numbers denote positions. A = (1,2,4,10,16,32,68,128), with the same ambient comparison as the previous study. Restrict both rivals and candidate targets to the eight positions. No rule can realize direct contact as blocking on edges 0–2, 2–6 or 2–7. Each lacks a shared target. For XOR this is the entire obstruction by [triangle](Probe.lean#L198).

Zero extra positions fail. One additional target of mask 21 suffices, even checking its own new contacts. Eight of the 56 absent active profiles work. With no additional position, 12 of 34 possible first XOR writes leave a preparation with no missing shared targets. The write 6→2 works, while 1→6 leaves 2–7 uncovered. These are comparisons between preparations. A demand for equality at every instant would already reject A. No execution order follows. See [the full list](repairs.json) and [checks](eight.log).

## Reproduction and scope

Run from this directory on the supplied machine.

```sh
bash controls.sh >controls.log 2>&1
python3 -B audit.py >audit.log
python3 -B extension.py >extension.log
python3 -B eight.py >eight.log
bash check.sh >check.log 2>&1
python3 -B verify.py >verify.log
bash test-local.sh >browser.log
```

The [controls](controls.log) replay the preceding study and its adversarial fixtures. The native engine verifies received comparison rows, Boolean gates and selected finite decoders. Eleven checked requests and four local compiler replays appear in [verify.log](verify.log). Several small binary tasks compile to identical decoder receipts. Python performs the enumeration and reduction to those records. Lean 4.36.0 checks 38 new theorems one file at a time with warnings fatal, using local copies of the two earlier proofs. The browser test covers all four rules, custom edits and the parity controls.

What remains independent is the assertion that the union of losses across alternative encounters must itself be representable by one old charge. Each individual effect has a charge in the completed model. The union operation need not respect its linear dependencies. This is the precise point where copying survives.
