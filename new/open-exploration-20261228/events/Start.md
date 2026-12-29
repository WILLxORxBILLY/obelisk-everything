# Can a query make an event actual?

[Lean](Start.lean) · [Native comparison](Untouched.obl) · [Output](replay.log)

An event here means a **performed interaction in the expression under study**, even if its effect is later undone. A syntactic occurrence, a true comparison, a potential interaction, and an interaction carried out while checking a model each answer a different question. We ask for the existential claim first. Even if the performer need never select one named event in advance, must *anything* happen?

## Source and verdict

**No under the register alone.** [D1](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D1/text.md) gives a capacity. [F2](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md) requires a pair with comparison value one. [D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27) explicitly leaves execution and selection open. [F13](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md) preserves derivation traces, [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) includes the empty trace, and [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) gives a conditional update and poses O22.1. A function returning a trace on evaluation can be fixed even when no invocation has occurred.

There is an important change in the record. The [Dec 24 note](../../../deep-pass-20261222/open-questions/WHY-A-STEP.md#L54) treats witnessed positivity as a performed comparison. The [later premise ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12d4219bfc239ed085a4c3f38200dcbac9b9b1e6/deep-pass-20261222/PREMISE-LEDGER.md#L29) withdraws the claim that this follows. Under the stronger reading one past act is given. The [witnessed triangle](../origin/Next.md) still permits that act to be the last. An expression actually launched with an obligatory input likewise has whatever interaction the launch entails. Inferring that there was a launch from a conditional description of it would reverse the implication.

The frozen countermodel already appears in [Distinguishing](../../../3-studies/otherness/Otherness-Actuality/Distinguishing.md) and [the Dec 28 audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12d4219bfc239ed085a4c3f38200dcbac9b9b1e6/deep-pass-20261222/open-questions/NO-ADOPTED-LAW.md#L26). The issue below is whether recursion, a unique prescription, or even information about the actual endpoint defeats it. The conclusion concerns the question of *some* event. Other questions about events can have definite answers, such as whether a forbidden act occurred.

## Two executions of the same description

Fix a positive pair a,b. Keep the table, all constructed queries, derivations, costs, force judgments, answers to hypothetical experiments, and the entire tree of possible ordered traces identical. One may even supply a function returning one prescribed first turn whenever it is called, with its unique result. Mark a trace as the actual history. In one case mark ε. In another mark the single positive turn of b by a. Both are allowed by every stated comparison and update law. The latter changes b by the nonzero a. Neither case postulates a ticking clock or a wait action.

Any record computed solely from the common data has the same value in both cases. A decoder of occurrence from it would have to give opposite answers on one value. This is the [D4](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) obstruction in Start.invisible. It holds even for an internal evaluator containing an exact model of all possible evaluations. Computing an event-shaped value from these data is possible. Identifying that value with an actual performance requires a further condition.

There is a stronger pair if one also supplies the **actual present**. In a model with persistent slots, apply the same positive turn twice. The second comparison is still positive by self-silence and restores the initial profiles by [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). Thus the empty and two-act histories agree even on the actual profiles, present table and the response to every future experiment on those slots. Their derivation and enactment histories differ. No claim is made about a separately retained history register. One can make both graph changes visible, as below.

## Exact test for proposed equations of occurrence

Fix all supplied data. Use event tokens that may include their whole preceding history, so order and repeated calls need never be identified. Write E for the set that occurred. Let C(E) mean that an account with that event set satisfies every proposed constraint. Other unknowns can be existentially quantified in C. By [F16](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md),

    some event is forced  iff  (some E satisfies C) and C(∅) is false.

This is just the definition, checked by Start.erase. Its value is in locating the precise extra premise. For a simultaneous recursive proposal E = Φ(E), the two tests are **existence of a fixed point** and **Φ(∅) ≠ ∅**. Start.fixed requires no monotonicity. For example, on one event the equation “occurs iff it occurs” permits both answers. “Occurs iff it does not occur” has no answer at all. A unique nonempty solution requires the proposed equation to make a positive demand already on empty performance. For a monotone Φ the least fixed point exists by intersecting all sets closed under Φ. The intersection L is closed by monotonicity, and Φ(L) is itself closed, giving the reverse inclusion.

For an exact account of which demands can do this, consider any collection of positive implications of the form

    static guard holds and every event in P occurred  ⇒  event i occurred.

The rules may be cyclic, infinite in number, or use infinite prerequisite sets. For this result impose only these implications.

* **Some event is forced iff a true guard has a rule with no event prerequisites.** If none does, the empty assignment satisfies all the rules. Otherwise that rule forces its conclusion and the full assignment shows feasibility.
* **A particular event is forced iff it has a well-founded proof from these rules.** The events with such proofs form a closed set, since proofs of all prerequisites can be assembled under a new root. Induction on a proof places its conclusion in every closed set. Thus they are exactly the intersection of all closed sets.

Start.launch and Start.certain check these statements. A cycle can carry a supplied occurrence arbitrarily far. No cycle of prerequisites alone originates one. In a disjunctive system some event can be necessary without any particular event being necessary. Use the general test there. In particular a static guard such as B(a,b)=1 may be true. The implication from that guard to **performing** the comparison is the missing premise.

## The four-port claim with the missing cases restored

The [archived experiment](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/obl-direction-29580/Direction.obl) and [discussion](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L2985) take the path A–B–C–D. The experiment asks what follows across two directions of a middle-edge turn. [Untouched.obl](Untouched.obl) computes the changed slots using native turns and also admits the untouched case and an undo.

| Actual history | AC | BD | AC XOR BD | Did anything happen? |
|---|---:|---:|---:|---:|
| Empty | 0 | 0 | 0 | 0 |
| B acts on C | 1 | 0 | 1 | 1 |
| C acts on B | 0 | 1 | 1 | 1 |
| B acts on C twice | 0 | 0 | 0 | 1 |

The archived XOR verdict survives exactly on its two cases. With the untouched case it becomes free at the same start. Seeing XOR one now certifies a past act in this experiment. Seeing zero leaves occurrence free, even given every final pair reading. The checker returns collision [0,3]. The history labels are supplied. The tester computes the profile changes and checks the implications. Running the tester itself is an event in the research process.
