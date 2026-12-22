# What coincides on the same histories?

[Core inputs and results](run.log) · [Acquisition check](acquisition.log) · [Carry comparison](carry.log) · [Previous handoff](../whole-map-1220/Bridge.md) · [Directed word table](../composition-01a2915b/Join.md) · [Older acquisition transcript](01a285a9.txt#L7037)

## The 8 versus 32 result predates this branch

The Rulio exchange (01a285a9, source lines 9460–9761 and following) already found eight retained states for independent quaternion acquisition and 32 for each dihedral choice. The [Antigravity compilation](../codex-grand-synthesis/compositions/01-Otherness-To-Q8-And-Rulio.md) records it. Its [Lean theorem](../codex-grand-synthesis/lean/Comp1_OthernessBraidRulio.lean#L173) checks the quaternion multiplication identity and a dihedral failure. In the [Python summary](../codex-grand-synthesis/verification/verify_compositions.py#L98), the proposed state-count function ends in pass. Those lines alone cannot substantiate the 32. It matters which file one calls a replay.

The handoff and acquisition questions use different operations. To check if the counts hide the same distinctions, use a **positive word on two named letters p,q**, identified here with the directed study’s F,C. This identifies a common syntax. A physical rewiring is an extra operation.

A signed letter is a visible binary pair v=(a,b) and a sign. Products add visible pairs and signs and add one cross term

    β(v,w) = aB + i aA + j bB + g(aB+bA)     over F₂,   w=(A,B).

Run all eight choices i,j,g. The square exponents on the three live directions are i,j,1+i+j. The alternating comparison χ is aB+bA. The earlier experiment applies Aᵤ(x)=xu when χ(x,u)=1 and leaves x alone otherwise. The observer must be prepared to give the product of all independently acquired letters for any later choice of u.

The other experiment reads the original signed product under the three generator frames obtained by cycling p, q, (pq)⁻¹. These frames act before evaluating the word. The measured signed group element by itself need not admit that operation.

## Why the equality holds

For a word with m letters active against the control, moving their inserted copies of u to the right crosses one active letter per active pair. Thus the discrepancy from acquiring just the final product is the central factor

    (−u²)^choose(m,2).

To see this, moving the copies contributes one minus per pair. Replacing m copies of u by the parity of m contributes (u²)^floor(m/2). The two exponents agree modulo two. This is the earlier acquisition defect, accumulated over the word.

For Q all active squares are negative. The endpoint suffices. For D exactly two live directions have positive square. For those directions the missing bits are the second binary digits of two of the counts

    #p, #q, #p+#q.

Their parities are already visible. Any two therefore recover both counts modulo four. Together with the endpoint sign they recover the shear coordinates (a,b,c) modulo (4,4,2). Indeed the endpoint sign is c+i⌊a/2⌋+j⌊b/2⌋+g ab modulo two. Here c counts p-before-q pairs modulo two. Conversely those coordinates suffice. The two high bits are independent even inside a fixed signed endpoint because swapping adjacent different letters reverses sign without changing the counts, and adding four copies can supply missing letters without altering their residues.

The [three-step handoff proof](../whole-map-1220/Bridge.md) recovers exactly these same two missing high bits for D and none for Q. Changing g adds a known function of the parities to the sign. Consequently the profile partitions agree for each lift.

    Q   independent acquisition = three frames = original signed endpoint
    D   independent acquisition = three frames = marked shear record

The [new comparison](acquisition.py) also checks both outgoing letters from every one of the 128 representatives. Thus no long word escapes because a particular representative happened to agree. Each acquisition profile is closed even under appending any of the eight signed inputs. The equality with frame profiles is asserted on the common two-letter domain. It does not equate a composite pq with a primitive third letter under independent acquisition.

**Negative control already available.** Letting the controller compare the running history with the incoming control instead of the next letter allows a coordinated dihedral policy at eight states. This changes what each update sees. The literal native real X,Z still have positive squares. [Policies and controls](01a285a9.txt#L8008) · [Chronology](evolution.md)

## Two different sixteen-state records

The Palomar addition argument asks for program effects recoverable from a blank bank under cyclic covariance. Its commuting two-digit count, restricted to these two generators and a choice of basis, is A=(a,b) modulo four. This is the abelian count projection of the marked word record. The other published projection called E in the [marked comparison](../composition-01a2915b/Join.md) is

    E = (a+2(c+ab mod 2), b) mod 4.

They have 16 outputs apiece. Neither determines the other. The empty word and FFFCFCCC agree under A and separate under E. The empty word and FCFCCC agree under E and separate under A. Together A and E recover Whole, with 32 outputs. A stays at 16 under the turn. E needs all 32 future profiles. The commutator has disappeared in the additive bank and survives in Whole.

There is no contradiction between the two studies. The original blank-bank argument uses a unique rotation-fixed visible blank plus recovery of the action at every preparation. A rotation-fixed invisible central effect violates this contract if it acts differently somewhere. The handoff on the shear group fixes its nontrivial centre. Forgetting that centre is exactly what makes the count record possible. This statement compares the stated visible models. Dirty hidden registers can remember more. [Palomar proof](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/addition-law/proof.md) · [Eight finite comparisons](carry.py)

## Six and six

Restrict to the 96 of 128 actions with nonzero count parity. There are 24 distinct marked triples H. Keep either the direction D identifying (a,b) with (−a,−b) modulo four, or the signed quaternion endpoint Q. Each has six values. Together they have twelve. FC and CF show the missing order sign in D. C and FCF show the missing direction in Q.

This agrees with the [parallel alignment study](../live-29078/native/compare.py#L64). Fix its relative offset, the XOR between the direction’s equality flag and quaternion sign. D and Q now determine each other. Mixing offsets restores the collision. Independently the [six-class participation theorem](../atlas-3e80-cross/Join.md) uses 48 prepared triples and a three-class and four-class record over one common flag. Its six directions can be compared using the stated difference chart. The original 48 preparations and 96 word actions are different domains.

## What it costs to repair them with the same apparatus

The eight probes are the terminal rail bits on 010, 230, 032, 212 in the original and turned frames. Each is binary. All tests are fixed in advance on matched repeats. The unrestricted column gives the ceiling of log₂ of the largest number of target answers inside a present fibre. The next column minimizes the actual available subset by exhaustive search and Core.

| Retained → required on the mixed 96 | Free binary encoding | Fixed seam probes | One minimum set, numbered 0–7 |
|---|---:|---:|---|
| Direction → quaternion | 1 | 4 | 0,1,4,7 |
| Quaternion → direction | 1 | 3 | 0,1,2 |
| Both → Whole | 1 | 3 | 0,1,2 |
| Direction → Directed | 4 | 5 | 0,1,2,4,6 |
| Quaternion → Directed | 4 | 4 | 0,1,2,4 |
| Both → Directed | 3 | 4 | 0,1,2,4 |
| Whole → Directed | 2 | 2 | 0,4 |
| Sector → Directed | 2 | 2 | 4,6 |
| Rail → Directed | 1 | 1 | 4 |
| No prior record → Directed | 7 | 7 | 0,1,2,3,4,5,6 |

Restore the 32 actions with zero parity. D now has ten answers, Q eight, and their join twenty. The fixed cost without a prior record rises to eight. The earlier seven adaptive calls answer another question. A minimum over this menu does not count the cost of preparing the same unknown history twice.

[All 24 tests](compose.py) · [All pair comparisons and counterexamples](matrix.json) · [Probe minima](repairs.json). Combined with 16 acquisition and eight bank tests, this is 48 Core finite cases in six batches. Python builds the exact tables, computes independent minima and checks identities. Core receives the resulting partitions and probes. The common directed source is [compare.json](../composition-01a2915b/native/compare.json). No new Lean compilation or physical experiment is claimed.
