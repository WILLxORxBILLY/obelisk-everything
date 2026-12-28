# A unique next question, and the exact limit on forcing it

[Six-state precursor](Action.md) · [Independent integer calculation](Unique.py) · [Signed check](Selection.py) · [Native verdicts](Necessary.obl) · [General Lean lemmas](ActionLaw.lean) · [Replay](REPLAY.md)

**Conditional result.** Take the five-wire signed question law and the seven possible states below. If a nonzero question is to be asked and every currently recoverable distinction must remain recoverable for either reply, its identity is forced. It is XₐXᵦ. Either reply can occur in every state. The reply still determines the next useful question up to a known change of coding.

There is no designated output, probability, reward, time limit, cost preference or tie-break in this test. The possible states, question law, access to the retained reply and the requirement to preserve recoverability are explicit hypotheses. A question that changes coordinates and a question that changes the actual state are different operations. Here the menu contains only the signed questions of [Futures.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8e969c9557e1bc8e88e1162436ba6d407d86ddd/obl-20261223/checks/Futures.lean). Arbitrary reversible gates are not extra permitted actions.

## The distinction to preserve is computed

A report is any function of the original candidate that one finite adaptive tree can return correctly on every permitted path. Given the first reply, each report may use its own continuation. Keep the entire set of reports available. This concerns guaranteed answers on one evolving state. It does not include an oracle revealing whether a particular reply was forced.

Start with the six candidates of [Action.md](Action.md), and add G. On the first three wires G is +01, just like C. On a,b it forces ZₐXᵦ with sign bit 0 and XₐZᵦ with sign bit 1. These charges are mutually silent. Equivalently its four real amplitudes are proportional to (−1)^(a+ab). In the integer convention of that page its five generators and signs are

    (1,0), (64,0), (128,1), (272,0), (520,1).

Two facts compute the whole set of reports.

1. G and C agree on their shared forced charges. Their overlap is nonzero. By the [pair theorem](Recovery.md) every guaranteed report has equal values on G and C.
2. Replay the [six-state tree](action.log) without changing any decision. It outputs A,B,C,D,E,F,C respectively on the seven inputs, including **every** legal path from G. [Selection.py](Selection.py) checks this by signed fusion. Hence every function equal on G and C is recoverable by postprocessing.

Thus there is a finest guaranteed report m with exactly six values. Its preservation is necessary and sufficient for preservation of every guaranteed report, by factorization ([ActionLaw.maximal](ActionLaw.lean)). A finest jointly attainable report need not be assumed to exist for other banks.

## Why the first question is unique

Any strategy recovering m restricts to an identifying strategy on A through F. The [six-state calculation](Action.md) leaves only 24 and 56. The same explicit tree witnesses 24. On D and G, asking 56 with either reply leaves exactly {0,56} in the intersection, with identical signs. Indeed their original only common nonzero charge is X₁ with opposite signs. It is other to 56, so it is erased. Since 56 lies outside the sum of the old supports (that sum is silent to X₁), adding it creates no other common direction. By the pair theorem no continuation can guarantee distinct outputs D and C. This eliminates 56.

Adding a state that cannot itself be told apart from C has broken a symmetry of the successful actions. The guaranteed report still needs just six distinct outputs. The way it can be acquired has changed.

### Independent check in the table-of-amounts representation

[Unique.py](Unique.py) uses no signed state search code. It constructs seven integer vectors of length 32 and applies f ↦ f + (−1)^r W(q)f, omitting normalization. A zero vector drops that source. A common answer that leaves nonorthogonal vectors with different required outputs is fatal. For orthogonal inputs u,v, the two unnormalized successor inner products are ±2⟨u,W(q)v⟩. One scalar therefore tests the pair at both replies. The [projector calculation](Recovery.md) justifies this test on these states. The language head's [Law.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/762ea5d7028fc27bcff43f1c880caac456e218ba/obl-20261223/checks/Law.lean) studies this table update.

Of 527 nonzero singular charges, 517 fail a cross-class pair. For the remaining ten the exact joint tests are

| Charge ID | Can still report m after 0 | Can still report m after 1 |
|---|---|---|
| 8, 12, 16 | No | No |
| **24** | **Yes** | **Yes** |
| 72, 76, 144 | No | No |
| 256, 512, 768 | No | Yes |

The search keeps all independent questions silent to the previous ones, recursively checking both replies until a single report value remains or no such successful question exists. The [depth lemma](Families.md) applies unchanged to prescribed reports. Its removals preserve the original labels and the attainable outputs, regardless of whether they must all be different. The vector search uses only the span of previously asked charges as its known space, a subset of the actual common signed space. It therefore includes every branch needed by the lemma, and each step increases that span. This proves exhaustion without prescribing a deadline. [Necessary.obl](Necessary.obl) checks the two-way force verdict on the resulting ten rows, and shows how looking at only the favorable branch misses necessity.

Both replies to 24 have all seven sources. After 0 the next independent silent question must be 40 or 48. After 1 it must be 8 or 16. In either pair adding the known 24 changes only the coding. Equivalently the next useful question is Xₐ + (1 ⊕ r) Z₁ modulo 24. The controller needs one bit for that choice even though the bit rules out no source. A prewritten list of questions cannot succeed, by restriction to the six-state bank. An immediate repeat of 24 remains possible, and is not counted as new progress.

## Force applies to the controller as well

Keep the question names fixed. There are 527 different preparations of this bank, one for each possible uniquely required question, with **the same set of reportable functions on the same seven labels**.

For any nonzero singular target q, carry 24 to q by isometries. If B(24,q)=1, the transvection T(v)=v+B(v,u)u with u=24+q exchanges them and preserves own change since u is nonsingular. For distinct silent vectors use an intermediate singular vector other to both. [Selection.py](Selection.py) checks existence for all targets, with 1 identity, 256 one-step and 270 two-step cases. For each linear isometry choose a sign correction with polar form β(Tv,Tw)+β(v,w), alternating by preservation of own change. Construct it by pairwise summation on a basis, as in [Families.md](Families.md). This bijection conjugates the question law including the replies. It transports every strategy in both directions. Thus the reportable functions stay equal and the unique question moves to q. These are alternative supplied preparations, with no assumption that the system can execute the conjugations.

A controller given a record of the preparation can always choose correctly iff equal records force equal required questions. This is D4 again, applied to action, proved in [ActionLaw.controller](ActionLaw.lean). A list of recoverable answers by itself is constant across these 527 preparations. With only that list supplied, an additional unrestricted fixed-length record needs exactly **10 bits** to select the first question, since 512 < 527 ≤ 1024. This is a worst-case alphabet calculation, not a per-move energy or entropy claim. The full bank already suffices.

## What happens if even the bank is left open?

Two natural readings give opposite extremes under this signed law for n ≥ 1.

* **One unrestricted bank of all good states.** Only constants are guaranteed. To see this, take arbitrary signed supports L and M. On M choose signs agreeing with L on their intersection by extending a basis. These states must receive the same report. Now compare the chosen signs on M with any other signing of M. If different, their difference is linear with a hyperplane kernel H. The [alternative support construction](Signed.md) gives a neighbor meeting M exactly in H. Give it the common signs on H. It is inseparable from both signings, so their report values agree. Hence every source gets the same report. Preserving all these reports permits every question.
* **One question required to preserve every possible restricted bank.** None works. Given c, take a singular charge v other to c (a single complementary coordinate suffices). Extend v to a maximal singular support and take two signings differing by the linear functional B(c,·). They are separable by v. Both admit either reply to c, and afterward their retained signs agree everywhere. No continuation separates them. Each proposed universal first question therefore fails on a two-state bank.

The distinction between these quantifiers matters. A specific set of possibilities can force an act even when unrestricted knowledge of the grammar cannot.

## Necessity is not occurrence

For the seven candidates, if stopping unchanged is permitted, the preservation-compatible alternatives are exactly **stop or ask 24**. More generally, a nonempty prefix-closed specification of safe finite histories always contains the empty history. Requiring preservation at every prefix is such a specification. If complete runs are instead required to be infinite and unchanged steps are allowed, endless unchanged steps also preserve the profile. An obligation to return a nonconstant answer, a rule excluding idle runs, maximality of runs or a deadline changes the admissible histories. None is inferred here. See [ActionLaw.alternative and can_stop](ActionLaw.lean).

This separates three statements. The first question of every successful protocol is forced. A run need not start merely because that question exists. Even if the question occurs, neither reply is selected by the preservation requirement.
