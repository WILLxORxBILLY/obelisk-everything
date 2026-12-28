# Does physical evolution have to commute with local reversal?

[Derivation](../../output/pdf/Obelisk-Local-Reversal.pdf) · [Lean](ReversalTest.lean) · [Symbolic check](verify.py) · [Previous family](../selection/README.md)

## Positive result

Take a neighborhood of a centre in the open positive real bag chart. Intersect it with its reflected image so that reversal acts bijectively. The Lean syntax permits arbitrary tests of the real score matrix on the assigned points, equality of points, negation, conjunction, and quantification over points of this domain. A named input has to be carried along with the others. The induction proves invariance of every such formula. If a formula uniquely defines a point from a tuple of inputs, transporting the tuple transports the answer. The theorem assumes no covariance of the output map. It also applies component by component to an indexed sequence of predictions with fixed scalar time labels. It does not assert that a physical law is definable in the syntax.

## A local obstruction

Use Q(p) = sum over all ordered pairs of unequal bins of p_i p_j, total t, rate m(p) = Q(p)/t². Equivalently compare all ordered token pairs with replacement. This is arithmetic on the underlying rule answers, independent of their names. The earlier normalized comparison K(p,q) = 1 + 2Q(p−q)/(3ts) forgets this within-bag rate on small reversal-closed domains.

For p = (12,4,1,1), reversal interchanges (30,4,1,1) and (6,4,1,1). Their rates straddle 1/2. The PDF shows the same happens arbitrarily close to p in the real extension. The proof of indistinguishability uses the isometry of the entire neighborhood with all query points transformed. Equality of three scores in isolation would not establish that. There is no claim that comparing both bags to the same additional untransformed reference returns identical answers. Global access to the full positive domain also changes the conclusion, as shown in the previous study.

If one can identify a common scaled copy c p of each input, the equation K(p,c p) − 1 = 2(c−1)²m(p)/(3c) recovers the rate. This works for c arbitrarily close to one and distinct from one. Hence copying as a specified operation carries information that local K alone lacks. If reversal commuted with copying locally, the displayed score would preserve m, contradicting the witness. This point concerns data operations, with no identification of copying as the physical law of motion.

## The actual failure of commutation

With the notation of the PDF, f = 4m/3 and W = −grad_g(log f)/2. In particular the rival force field can be computed from local count data and their derivatives. The derivative of f is evaluated on the positive real extension. This is a local field formula, not a claim that an observer can measure an exact derivative with a finite number of noisy trials.

For Aλ(P,V) = λ[B(V,V)W − B(V,W)V], a reversal at P sends V and every tangent vector to its negative. At the replication launch V, B(V,W) = 0 and B(V,V) = −f. Thus

    Aλ(P,−V) − dS Aλ(P,V) = −2λ f W.
    B(W,W) = (1−f)/f.

At the centre f = 2/3 the squared defect is 8λ²/9. This tests commutation of the second-order motion law with the induced action on positions and velocities. A single failed acceleration identity rules out commutation of the local trajectory maps. The rival still has even acceleration under velocity reversal, preserves squared speed and is covariant under the global K symmetries, as established in the previous family.

For a reversible position-velocity law the desired covariance would force zero tangent acceleration. The change from full comparison data to the local score language would therefore require independent physical justification. No identification of the two languages was used in the proof.

## Reproduction

From this directory, with a built Obelisk v6 checkout and its Lake dependencies, run

    bash check.sh /absolute/path/to/obelisk-v6
    python3 verify.py

The checkout and toolchains are external. The revision and versions are in check.log and verify.log. Lean checks seven modules including the formula induction, unique-output theorem, reciprocal-total identities, threshold inequalities and one scalar defect. SymPy independently checks the full lifted reflection, mismatch fractions, gradient formula, and vector defect. It uses unscaled contrast coordinates with middle pairing divided by 3. The accompanying geometric interpretation is a written argument.
