# What can witnesses force?

[Lean](Witness.lean) · [Checks](check.log) · [Rotate the four-name example](index.html) · [Vector](braid.svg) · [8100 px](braid.png)

## The Hidden Witness Theorem

For any binary table B, write D(p,h) for the probes t with B(t,p) different from B(t,h). All claims about exchanges are mathematical. No execution or physical preference is assumed.

Suppose f sends p to h and preserves comparisons. If f fixes t then B(t,p)=B(f(t),f(p))=B(t,h). Thus every witness must move. There is no implication that anyone else stays fixed.

Ask whether this lower bound can be attained. Call a map exact if it sends p to h, preserves comparisons and fixes everyone outside D. This is an existence question. It does not assert that nature minimizes anything. Hide the probes in D. Each witness x must now have a different position indistinguishable from it by all remaining probes. Its image under any exact map would be such a position. See forced, hidden and necessary.

## The Reconstruction Theorem

For this part B is symmetric, has zero diagonal, and separates positions. Separation means distinct positions have distinct profiles. One can work on distinct profiles if names repeat, in which case the conclusion concerns profiles only. Let B(p,h)=1.

Check the table for any nonempty D(u,v) strictly contained in D(p,h), including for pairs with B(u,v)=0. If there is none, the hidden witness test is necessary and sufficient for an exact map. When it passes that map is unique and undoes itself.

Indeed, any hidden alternative y for x has D(x,y) contained in D(p,h). Separation makes it nonempty. Either it gives a strictly smaller distinction, or D(x,y)=D(p,h). In the second case each bit of y is determined. Keep the bit of x outside D and take the only other value inside. This proves uniqueness without assuming an addition operation. See descent, recover and only.

The condition excluding smaller sets is a checkable sufficient hypothesis for the converse. It is not universal. For an obstruction, take edges 01,04,12,13,23 on five positions. For pair 0,4 the witnesses are 0,1,4. No smaller nonempty distinction lies inside. Probes 2 and 3 still identify 1 uniquely, so exact exchange fails. For a different failure take the path 0–1–2–3. The middle pair has every position as witness. Reflection is exact, but D(0,3) consists only of 1 and 2. Thus an exact map need not reproduce the full witness set for each moved position.

## The Reversal Theorem

On any such separated table, even with smaller distinctions, the following defines a partial matching. Fix each nonwitness. Match a witness x only to a y satisfying D(x,y)=D(p,h). This is the candidate derived above. It need not describe every exact map in the presence of smaller distinctions.

Both p and h belong to D. A matched witness changes its answers at both, so remains a witness. The same equality of sets works backwards. Matching therefore undoes itself wherever defined. Two matched witnesses change their mutual comparison twice, restoring it. A matched witness and an outside position leave their comparison intact. See graph, unique, reverse and preserve. Lean uses classical choice in derive to collect the uniquely specified matches into a function, with no selection between competing outputs.

## The Braid Theorem

Let F and G be these matchings for pairs (p,h) and (r,s). Take the bit k asking whether exactly one of r,s lies in D(p,h). Symmetry gives the same answer on exchanging the pairs. It is the parity of the four cross comparisons. Wherever both paths exist,

    k = 0     FG = GF
    k = 1     FGF = GFG

The notation compares paths through the derived relations. No operation combining two positions, no available physical sequence and no closure of paths is assumed. In Lean, f and g are placeholders for intermediate outputs. Only graph membership along the listed paths is required.

To verify, write d(t) for membership in D(p,h) and e(t) for membership in D(r,s). The matching changes B(t,x) exactly when d(t) and d(x) both hold. Consequently e(Fx) differs from e(x) exactly when d(x) and k both hold. Substitution yields the two identities by binary truth tables and separation. See read, reciprocal, update, commute and braid. XOR first appears as notation for comparing bits after reconstruction.

## The Missing Position Theorem

Ordinary inequality on four names has exact unique exchanges for every distinct pair. They are transpositions. Every D has two members. Every position compares positively with three. No position represents the witness set of a distinct pair. See Inequality.all_pairs and Inequality.no_sum. Thus the exchange equations do not imply a binary addition realizing all witness profiles. Representability of every D by a position is precisely the missing closure property. This concerns the original domain. One may study enlarged domains separately.

## Replay

Run ./check.sh with Lean 4.36.0 and Python 3. Only Std is imported. Axiom reports and finite counts are in check.log. Python enumerates every labeled simple graph on two through six positions, retaining separated tables for the pair checks. The optional viewer uses Node and Playwright with PW_PATH and CHROMIUM if needed. ART=1 node viewer.cjs regenerates the figures. The tetrahedron is a layout of the six comparisons.
