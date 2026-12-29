# Can a child retain its F22 identity while losing its parents?

[Parent Bit snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/tree/eaa84345cda53d71ba8e89f6c3f16c330749d528/new/parent-bit) · [Two histories](Paired.obl) · [One history](ThinView.obl) · [Checks](#verification)

**Yes with a restricted view. There is also an exact case in which loss is impossible.** F22 means equality of every observable future for a fixed interface. Two histories can have identical observable futures and opposite parent bits. A stronger question asks whether one history can actually move between those two states and return to the same F22 class.

## 1. What is supplied

Use [F12](../witness/sources/F12.md), [F15](../witness/sources/F15.md), [F18](../witness/sources/F18.md) and [F22](../witness/sources/F22.md). Work on comparison profiles modulo equal rows. In a formulation retaining two parents x and q, consider a fixed menu A of turn actors and G of production actors. Test identical words separately on both profiles. Each step is two calls already in the dictionary, followed by an observation of their child. For example,

```obl
leftNext = produce(a,x)
rightNext = produce(a,q)
child = other(leftNext,rightNext)
```

For the main theorem the view contains every comparison of the child. A word may be empty. The record used for the inverse also includes the word actually applied. This is a test of an explicit interface. No rule says a bracket must store these arguments, admit these calls or run them. An interface operating only on z=x+q with no parent access is simpler. Equal z gives equal futures for every deterministic child-only continuation. No information about the original decomposition follows.

## 2. What is forced

### One production suffices whenever any future distinguishes the pairs

Take two distinct unordered decompositions {x,q} and {u,v} of the same nonzero z. They are disjoint. Form P from the production actors by closing under the offered turns. These are the possible production probes transported back through preceding turn words.

**The two F22 states agree exactly when each p in P gives the same bit on all four parents.** [PairFutures.lean](PairFutures.lean) proves this for arbitrary menus and arbitrary finite words. The Lean model uses equality of profile coordinates. These are faithful in the four-port examples. For redundant coordinates the statement about full views applies after passing to the comparison quotient.

If B(p,z)=1, exactly one parent hits. Production on both gives a child equal to p plus that hitting parent. Hence the result recovers the hitting parent by XOR with p and the other by XOR with z. If B(p,z)=0, either both hit and the child stays z, or neither hits and the child becomes zero. Equal outputs for the two decompositions require all four readings to agree. Any preceding turns are invertible and preserve comparisons, so these tests also work for every transported probe.

Conversely, if all these readings agree, a common turn preserves the condition by closure of P. A production either sends all four entries to zero or adds its actor to all four, preserving the condition and equal child sums. Induction handles any continuation. This proves completeness of tests consisting of turns followed by at most one production.

Writing K for the span of P and n for the binary dimension gives an exact count on all ordered pairs, including zero parents. A zero child has one class. For nonzero z outside K⊥ every unordered decomposition is identifiable, giving 2^(n−1) classes per sum. For nonzero z in K⊥ the restriction of the first parent's comparison row to K determines the class, giving 2^dim(K) classes per sum. In this latter case B(x,q)=B(x,z) is determined for all decompositions precisely when z belongs to K. If z is outside K there is a shift in K⊥ hitting z, which flips the bit without altering the tests. These dimension statements use finite nondegenerate profile geometry.

### A return to the same class is stronger than sharing a class

Suppose the parents start distinct and nonzero. Apply one common word and suppose the result has the original F22 state under the full child view. **Both original parents can be recovered in order from the two resulting profiles and that word. Their comparison is unchanged.** [Pairs.preservation](Remembers.lean) proves the claim.

The final sum equals the original nonzero sum. If the unordered pairs coincide, neither resulting parent is zero. Otherwise the classification above implies that, along the computation, every production either hits both original tracks or extinguishes both. Zero is absorbing. Extinguishing both contradicts the final sum. Thus neither track ever reached zero. Every production on these tracks acted exactly as a turn. Apply the corresponding turns in reverse order to recover the two original profiles. This is an algebraic inverse and need not be an offered execution.

In [Paired.obl](Paired.obl), the two positive birth histories from Parent Bit give child c with opposite bits. Offering only production by a+b keeps both pairs observationally identical forever. Offering production by c exposes the bit. Production by d recovers the unordered pair. [NativePairs.lean](NativePairs.lean) checks the unbounded first case and concrete decoders.

## 3. Minimum observation that repairs the counterexample

Let B(u,v)=1 and z=u+v. Repeat production by u on both entries.

    (u,v) → (0,z) → (0,v) → (0,z) → …

The child starts at z and stays z for one step, while the parent bit falls from 1 to 0. With the single probe w satisfying B(w,u)=0 and B(w,v)=1, every future child reading is 1. Thus the original and next histories are F22 equivalent in this interface, despite actual erasure. [Narrow.lean](Narrow.lean) proves the indefinite claim. [ThinView.obl](ThinView.obl) uses u=b+c+d, v=b+d and w=c+d.

For this example zero additional observations leave the histories equivalent. One additional probe z suffices. After one further call it reads 0 on z and 1 on v. Full child observation therefore distinguishes the histories. No extra test is performed automatically.

## 4. Execution and selection

State preservation in the full paired interface guarantees reversible recovery along a recorded return. It does not require a return, an offered parent operation, an observation, a selection or even a next interaction. The restricted-view witness shows why the result cannot be made unconditional. The choice of retained operations and view remains part of the formulation.

## Verification

Applied the [Obelisk algorithm](../encounter/sources/algorithm-20261223/ALGORITHM.md#L1147) to two explicit domains. Paired orders silent then positive. ThinView orders the initial state and its next two states, then the two tail states. The target is the parent bit or the indicated later reading. Both least collisions are (0,1). With the distinguishing observation, covers and derive succeed. No free input one was needed. Boolean other costs zero and change one per distinct node. No global cost optimum is claimed.

The [repository evaluator](evidence/algorithm.log) and native runner passed 31 judgments with no skips. All 31 isolated reversals failed at their intended index. [First](evidence/verification.log) and [second](evidence/second-replay.log) runs agreed. Lean 4.36.0 with warnings as errors checked 57 generated and 27 supplemental dependency reports, using subsets of propext, Classical.choice and Quot.sound. As in Parent Bit, the isolated runner uses the collection's core stand-in. Stock certify exited 2 at the unavailable StandardComplexity module. The checked files omit only that unused import. Both unmodified emissions and error logs are retained. An earlier slower draft of ThinView used the full production chain. Its pilot check was stopped after the equivalent explicit profiles were substituted in the final program. The chain remains checked in Paired.

[Independent enumeration](audit.py) minimized all 256 ordered states under each of 261 tested menus. It agreed with the transported-probe classification, the count and the single-production test. Across 14,200 reachable equal-class transitions between different ordered states starting from nonzero distinct parents, the bit never changed. [Results](evidence/audit.json) · [commands](evidence/commands.log) · [second commands](evidence/second-commands.log) · [hashes](evidence/results.json).

Replay from this folder with the [Parent Bit builds](../parent-bit/Run.md#replay) and a fresh output directory.

```sh
set -eo pipefail
sha256sum --quiet -c MANIFEST.sha256
python3 -I -B ../encounter/sources/algorithm-20261223/checks/obl_eval2.py . | diff - evidence/algorithm.log
python3 -B audit.py | diff - evidence/audit.json
base=/workspace/scratch/obelisk
python3 -B verify.py "$base/boundary/replay" "$base/parent-futures/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final" "$base/accessibility/checked" "$base/visibility/verified" "$base/self-identification/final" "$base/encounter/first" "$base/witness/finalA" "$base/enactment/finalA" "$base/derivation/finalA" "$base/parent-bit/finalA"
diff evidence/results.json "$base/parent-futures/fresh/evidence/results.json"
```
