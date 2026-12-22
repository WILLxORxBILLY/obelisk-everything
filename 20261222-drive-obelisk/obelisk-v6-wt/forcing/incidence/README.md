# What the exchanges recover

**On the real projective line, the same exchange used at different pairs of ports recovers every ray of the open positive cone of binary forms. The ports themselves give all its boundary rays.** Two constructions give the same interior ray exactly when they act identically on every port. The observation rule has no need for a distance, angle or orientation.

The distinction that matters is between knowing the two named exchanges in a fixed frame and having their common rule available at every pair. A counterexample separates these claims.

## The operation

Let \(S_{ab}(p)\) be the harmonic partner of port \(p\) with anchors \(a,b\). The two anchors are fixed, and applying the exchange again recovers the original port. In Obelisk’s frame, fixing **is** and **isn't** exchanges **both** and **neither**. Fixing **both** and **neither** exchanges **is** and **isn't**. [Cone.lean, named](Cone.lean#L22) verifies these identities on the actual v6 ports, including the lifted signs.

Choose a further port \(p\) other than the anchors. Obtain its partner from the same exchange. Then compose the two exchanges.

\[
q=S_{ab}(p),\qquad J(t)=S_{ab}\big(S_{pq}(t)\big).
\]

**An interior point is recoverable as a rule pairing each boundary port with another port.** The rule \(J\) exchanges \(a,b\) and \(p,q\), and has no fixed direction. Applying it twice returns every direction to itself. Its linear representative squares to a negative multiple of the identity. For the original four names it gives the repository's quarter operation up to scale and reproduces its invariant reference form.

For disjoint port pairs \(a,b\) and \(c,d\), the entire crossing test is

\[
\exists p\notin\{a,b\}\quad S_{ab}\big(S_{p,S_{ab}(p)}(c)\big)=d.
\]

Equality here means the same port. The existence of this witness is equivalent to the repository’s `Linked` and to the interior condition on the cross of the two excitations. Every successful witness gives the same answers on all other tests. [Interior.lean](Interior.lean#L102) and [Unique.lean](Unique.lean#L47) prove these statements for arbitrary real port representatives. The test uses neither a preferred ordering of the boundary nor a numerical evaluation of the commutator. It expresses an existence question, with no claim that a finite list of guessed witnesses will decide a negative instance.

In the [Klein model](https://rimanyi.web.unc.edu/wp-content/uploads/sites/9870/2021/12/RR_Geometry.pdf#page=70), lines are open chords. The pairs that pass this test have alternating endpoints, so the corresponding lines meet inside. Incidence with the recovered point is the question whether \(J\) exchanges the two ends of the proposed line. A common endpoint is visible directly. The remaining disjoint pairs do not meet inside.

## Why this gives exactly the cone

Here are coordinates for verifying a claim about the real realization. They are unnecessary for asking the exchange question. Write \([a,t]\) for the alternating bracket. The proof expands the composition and finds

\[
 -\tfrac12[J(t),t]
 = [b,p]^2 [a,t]^2+[a,p]^2[b,t]^2 = Q(t).
\]

With distinct \(a,b,p\), both coefficients are positive and the two bracket factors cannot both vanish at a genuine port. Thus \(Q\) is positive definite. The observable map determines a projective class. The displayed convention chooses its positive representative. It does not choose an absolute size or physical time orientation.

For the converse take any \(A u^2+2Buv+C v^2\) with \(A>0\) and \(D=AC-B^2>0\). The three ports

\[
 a=(-B,A),\quad b=(1,0),\quad p=(-B+\sqrt D,A)
\]

produce \(A^3\) times that form. The construction reaches **every** positive definite ray. Each nonzero positive semidefinite form with zero determinant is, up to positive scale, a single squared bracket \([a,t]^2\). Its sole zero direction is the port \(a\). The zero form disappears on projectivizing. See [Cone.lean](Cone.lean#L65).

Equivalently \(A=t+z,\ B=x,\ C=t-z\) gives \(D=t^2-x^2-z^2\), the real slice of the Obelisk determinant. [Rays.lean](Rays.lean#L51) proves that for any two admissible constructions, equality of all output directions is equivalent to proportional forms with a positive proportionality factor. It follows that quotienting the constructions by all their answers gives exactly the interior rays.

## What fails with only the named exchanges

There is a permutation of the entire real projective line fixing each of the four named directions and commuting with both of their exchanges. In a frame where those maps are negation and reciprocal, reverse the sign only on the ports labelled \(\pm2,\pm\tfrac12\). This leaves the four names and both maps untouched. It changes whether the pair \(1,2\) separates \(0,\infty\). No continuity or order was imposed. The permutation is allowed by the fixed exchanges and excluded by the full harmonic rule.

[Counter.lean](Counter.lean) checks the permutation. [ForcingTest.lean](ForcingTest.lean) pulls both descriptions back to the same names. The identical data admit opposite answers. By the [paired forcing test](../Cohen.lean#L174), independent copies admit a Cohen projection. This amplification assumes independent copies. With the full exchange questions supplied, the disagreement is impossible within the real model.

## Why the field matters

Normalize the first pair to \(0,\infty\) for the verification. Our exchange product then acts as \(t\mapsto -p^2/t\). On the real line, the existence of \(p\) exactly detects separation. On the rational line a crossing can lack a rational square root. [Rational.lean](Rational.lean) proves a replacement using repeated harmonic responses in a normalized frame. A step contributes twice a rational square to the product with the starting probe. Four such steps suffice by the four-square theorem. The file proves sharpness for that particular construction. The rational test recovers separation, without asserting that every rational interior ray has a single rational witness.

## What remains a premise

This is a representation and recovery theorem for the full **harmonic** response on the real projective line. Merely asking that each pair give an involution is weaker. The repository's [response uniqueness theorem](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Forms/HarmonicResponse.lean#L16) identifies harmonic conjugation over the rationals from projective covariance, symmetry of the anchors and a nontrivial response. The remaining foundational question is whether the original charge and otherness data force such a coherent family of exchanges across all ports. The fixed pair of named involutions alone fails this test.

The result concerns real binary forms and projective incidence. It fixes no metric scale or spacetime curvature and does not establish all the additional branches of v6.

## Verification

Run `./check.sh /path/to/obelisk-v6` in this folder against a built checkout of `ceac0e4a57cbd69af78431688a9c2bbad9e34909`. The script compiles the seven study modules and their sibling dependency `../Cohen.lean` in a temporary directory. [Clean replay log](check.txt).

