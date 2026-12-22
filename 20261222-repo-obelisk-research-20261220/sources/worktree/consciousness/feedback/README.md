# Does accumulated difference enter the next evaluation?

[Lean proof](Feedback.lean) · [Finite checks](test.py) · [Run log](check.log) · [Obelisk trials](recovery.json)

Use the [recognition model](../recognition/README.md). Addition is XOR. The original relationship is s, the current one r. A probe q gives a bit i = B(r,q). The ordinary turn adds iq to r. We can accumulate every change by adding iq to a register m initially zero. Thus m = s+r by cancellation. This sum tracks how the evaluator changed. A log of changes in the verdict bits answers a different question.

## Hold the current evaluator fixed

Two registers with different values and the same r give the same first verdict. The next r is therefore the same, so induction gives identical verdicts forever on common probes (unused). A probe chooser driven solely by the common verdict history also preserves equality. A chooser that sees m introduces another causal path.

Take charges A and B that pair to one and Z = A+B in an alternating plane. Start at Z. Probes Z,Z,Z give 000. Probes Z,B,B give 011. One history has a verdict change and the other has none. Both end at Z with m zero. In the second history the two turns about B cancel. A stored switch count can be updated forever while ordinary evaluation proceeds identically.

To vary m itself at fixed r requires different origins or a register intervention. The two histories in the recognition proof end with the same constituent pair and verdicts 11. The first began at Z and has m zero. The second began at B and has m=A. Both give 101 on B,A,Z. Their registers accurately distinguish return from nonreturn even as ordinary judgments coincide.

## Hold the origin fixed and test the effect of change

Start two ordinary runs now, one at s and one at r. Their initial verdicts differ by B(s+r,q) = B(m,q). While their answers agree, both add the same increment, preserving their difference. Consequently the first disagreement is precisely the first probe pairing to one with the initial m. Apply firstTest to each prefix. After divergence the difference can evolve.

Thus a list with span W hides the change exactly when m is orthogonal to W. With a nondegenerate pairing any spanning list detects every nonzero change. Exactly half of all vectors detect a given nonzero m on the first probe in a finite space, since translation by one detecting vector pairs every miss with a hit.

## What would direct feedback do?

Assume one uniform Boolean verdict g(i,j) with j = B(m,q). Require g(i,0)=i and additivity under probe addition. Independent r,m occur in the second recognition history. Nondegeneracy makes their two probe bits jointly surjective, so additivity holds on the full bit plane.

Then g(i,j)=g(i,0)+g(0,j)=i+j g(0,1). The only possibilities are ordinary evaluation and B(r,q)+B(m,q)=B(s,q) (rigidity and origin). The second answers as the original evaluator on every probe. If both registers receive the same increment, their sum stays s (invariant). This is a classification of readouts. Using the modified verdict to drive motion would require a separate check of admissibility.

A rule deciding which probe comes next, a nonlinear response, or additional inputs could change the conclusion. Neither a preference for restoration nor felt valence follows here.

Run ./check.sh with a built Obelisk v6 checkout as its optional argument. The finite checks enumerate all Boolean tables, all length-five words on the four-vector plane for nonzero origin/current pairs, and single probes in dimensions two, four and six. The recovery trials concern only the two specified histories.
