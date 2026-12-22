# Can a distinction exist without an act of distinguishing?

**Yes in the current algebra.** An act means a test was performed. A distinct pair, a test that could separate it, a selected test and a performed test are separate claims. No time index is needed to state any of them.

[Explore the probes](Probes.html) · [Lean](Distinguish.lean) · [Recovery checks](distinguish-finite.log)

## Start before the binary specialization

Take any table of possible answers A(x,q). A performed set S can be empty. Every sentence solely about the table keeps its truth value when S is replaced by the empty set. This includes universal laws involving nested evaluations, even with an internal evaluator included among the static functions. The interpretation of a function term supplies a value in the model. An assertion about which tests were carried out is extra information. This applies to the [exchange sentence](../forcing/axiom/README.md) as well as the binary model. No claim that the two models coincide is needed. See also [expression and execution](../forcing/execution/README.md).

A minimal example has two states, one possible question, and answers 0 and 1 respectively. The question separates the states as a function. Assign S empty. There is no logical inconsistency. If distinction means a difference in the restricted answers indexed by S, this example has one observable class and two possible states. Conflating those counts would assume that all possible distinctions were already observed.

## A sharper result for the V6 algebra

Let B be the alternating binary pairing, and T_q(p) = p + B(p,q)q. Treat T as a relabeling. The following uses no dynamical interpretation. Nondegeneracy gives

    x ≠ y  iff  some probe p has B(x,p) ≠ B(y,p).

Fix q=x+y. T_q fixes x and y separately when B(x,y)=0 and swaps them when B(x,y)=1. In either case it preserves {x,y}. For every separating probe, symmetry and bilinearity give

    B(p,q) = B(x,p) + B(y,p) = 1
    T_q(p) = p + q ≠ p.

Thus there is no single separating vector chosen solely from the unordered pair by a rule equivariant under all transvections. Such a rule would have to return a fixed vector under this particular relabeling. This obstruction requires only alternation. If the input is ordered, a covariant choice at that pair exists exactly when B(x,y)=1. Then use the second argument. When B(x,y)=0 the same obstruction fixes even the ordered input. These results concern one deterministic vector probe. Joint tests, a set of probes, outside references and randomized selection have different hypotheses. The inability to select a vector does not by itself prove inactivity.

On the smallest plane choose x=01 and y=10. Exactly x and y separate them. T_11 exchanges both. The unordered set of separators exists canonically. Executing both probes, or neither, respects the symmetry.

## Where a record acquires evidential force

Fix a common test set S and a record R(x). Lean proves the equivalence

    agreement on all S answers implies equal records
        iff
    differing records imply a differing answer to some test in S.

This is the condition that R depends only on the restricted answers. For S empty it requires R to be constant. It does not authenticate S. A prefilled table can have exactly the same entries as a returned table. An observation that a record differs plus a justified account of its exclusive source can certify a performed discrimination without a clock. Possible answers alone supply neither the account nor the observation. If test choice itself carries information it must also be represented in the record model.

## Checks

Run bash verify-distinguish.sh and python3 distinguish.py from this directory with the environment described in README.md. The clean Lean run includes the 24 earlier theorems and seven new ones. The finite script enumerates all unordered distinct pairs in binary dimensions 2, 4 and 6, using the alternating pairing on adjacent bits. It checks the pairing of separating probes and submits 12 finite recovery problems to the sibling Obelisk Core. The positive provenance control explicitly supplies the execution bit. The negative control permits the same table to be prefilled. These are model comparisons. They cannot establish the origin of any physical record. Probes.html draws the 16 probes in two layers by the first bit, with three binary coordinates per layer.
