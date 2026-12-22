# Round 4 check: names for the convex hull of the cone and one point

## (i) Support-function formula (numeric)

`check_round_4.py`: for the repo's cone, h_K(u) = max(u_z, |u_xy|) (attained at the apex or on the base rim). Over 200 random (cell, direction) pairs, max(h_K(u), ⟨u, p⟩) agrees with a brute-force maximum over the hull's extreme points and never falls below sampled interior points; largest discrepancy 3.7e-7 (rim sampled at 0.1°). Output in `check_round_4-output.txt`. The formula is the standard "support function of a hull of a union is the max", correct.

## (ii) The cited sources, as read

**[4] Bezdek, Ivanov, Strachan, "Illuminating spiky balls and cap bodies", arXiv 2204.04561 (2022), fetched 2026-10-23, pages 1–2.** Abstract, first sentences: "The convex hull of a ball with an exterior point is called a spike (or cap). A union of finitely many spikes of a ball is called a spiky ball. If a spiky ball is convex, then we call it a cap body." Definition 1 (p. 2): Sp_B[x_1, …, x_n] := ⋃_{i=1}^n conv(B ∪ {x_i}) "is called a spiky (unit) ball"; x_i "is called a vertex" if it lies in no other spike; "Sp_B[x_1, …, x_n] is called a cap body if it is a convex body". Then: "We note that cap bodies were first studied by Minkowski [19]." Remark 4 (p. 3): a spiky ball is starshaped with respect to the centre and need not be convex.

**[206] ETH Research Collection record 20.500.11850/135293:** August Stoll, "Ueber den Kappenkörper eines konvexen Körpers", Diss. ETH Zürich Nr. 590, 1930, referee G. Pólya; offprint from Commentarii Mathematici Helvetici 2 (1930) 35–68. Title only; the text was not read. The title says "of a convex body", not of a ball.

**[1] Schneider 1993 §1.1:** not checked; the section title given in the paste ("Convex combinations and convex hulls") is unverified. The reference is appropriate for the definition of a convex hull in any case.

**[2] Bergman, "On lattices of convex sets in R^n", Algebra Universalis 2005:** not read. The claim it supports (conv(K ∪ P) is the join of K and the points in the lattice of convex sets under inclusion) is true by definition of join in that lattice.

## (iii) What this means for the record (owner's reading of the sources, not the paste's)

With the cone in place of the ball:

- the shadow rule's per-cell region conv(K ∪ {p}) is a **spike (or cap)** of K;
- the shadow rule's drawn set, the union of the per-cell hulls (evidence file §4.2; Lean `drawn_shadow_eq_unionRule`), is a **spiky body** in the sense of Definition 1 ("spiky ball" with K for B);
- the convex-hull rule conv(K ∪ P) (evidence §4.1) coincides with the shadow rule exactly when the spiky body is convex, that is, when it is a **cap body**; the difference between them is what TC-020 D16 calls the bridge. So Will's ruling "no i don't believe so" on counting the space between two cells is, in this vocabulary, the choice of the spiky body over its convex hull;
- the paper's "vertex" (a point whose spike is not covered by the others) is the notion the reviewer's two-cell example in #10 turns on (cell o's tent covering nearly all of q's).

The paste's caution is right that "cap body" is not the name for an unrestricted hull of K with several points, but it stops short: its own source [4] names the one-point hull (spike, cap) and, more usefully for the repo, the union construction (spiky ball), and its source [206] shows the general-body version goes back to 1930 at least. The paste's "ball-based definition" of cap body is the 2022 paper's convenience, not the extent of the term. Whether the classical definition is "every segment between two added points meets K" (as the paste says) was not verified here; Bezdek et al. define a cap body as a convex spiky ball and attribute the notion to Minkowski.

Nothing here is prior art for the *choice* of rule; it is the literature's name for two of the candidates and for the ruling that separates them.
