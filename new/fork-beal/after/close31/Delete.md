# Report 31.2 · Removing a singleton without silently losing a direction

[Foundation](../rigid30/Profiles.md) · [Rank-one loss with a coupled line](two/Drop.md) · [Transvections](one/Transvection.md)

## 1. Either a full child or two specified kernels

Consider m products in 2m independent raw coordinates with arbitrary shared earlier-product masks. In source coordinates split off one two-bit singleton S and call everything else y. Require all pairs (S,y) with S nonzero and y attained in the smaller problem. The target, up to an affine correction, is a function of S plus the smaller target. Suppose the y support affinely spans its 2m−2 coordinates. These hypotheses follow for the singleton deletion used here because nonzero S has one actual label contributing zero residual and the retained blocks still span both redundant directions. Other S labels may exist. Nothing requires the S=0 section.

Let i be the first gate using S. Take an operand U with S part a nonzero, and call the partner V. With R the invertible raw matrix, let

    p = R⁻¹ e_V,       d = R⁻¹ M_i,

where M_i is the earlier-product column for gate i in later operands, zero through i. In particular p and p+d are nonzero. Write U=a·S+L(y,G), with G earlier products independent of S. For either b=0 or 1 and either v with a·v=1 take the affine line S=S₀+v u avoiding zero. Set

    u = b + a·S₀ + L(y,G).

Then U=b. Substitute S everywhere, replacing gate i by bV. This costs no new product. Every later operand and the output still use only affine combinations of y and earlier products plus the remaining paid gates. The removed target term is affine on the two-point line, so this holds for the corrected answer too. The assignment is a section through actual records for every y. It is used only as a consequence of correctness on those records.

For the raw rank calculation keep earlier products as formal symbols. A lost nonzero y direction lifts to a shift w in the original coordinates with S component parallel to v. Its U row vanishes. The retained rows require

    Rw = (Rw)_V (e_V + b M_i).

The coefficient is one since R is invertible. Conversely a vector p+b d with S component in the chosen line direction and nonzero y component gives a lost direction. Indeed the equation at U then fixes its S component to exactly the one given by the raw part of the substitution. Thus the child's raw rank is at least 2m−3. If **no choice** gives full rank then **both** p and p+d have zero S component, since the two transverse directions intersect at zero. They are the unique possible losses for the respective values of b. This includes d=0. It imposes a constraint on the original circuit before any selection among possible optimal coarsenings.

If d=0, gate i is selected at the output, and such a loss occurs for every choice, a contradiction follows whenever some pair of attained y values differs by the projection of p. Hold S fixed at a nonzero value. On this pair only V toggles among the raw readings and the answer changes by U up to a fixed affine difference. Vary S over its three nonzero values. U takes both values while the required difference is fixed. The actual-difference property supplies the pair in our applications, because all local free four-bit differences occur on Γ and the blocks span. Selection must be established in each use, for example by liveness or by excluding an optimal shorter computation.

## 2. Boundary

A rank loss of one is a possibility in the algebra. The proof uses both transverse directions and the actual mask column to constrain it. The death of a written product after specialization is allowed. The conclusion concerns the raw matrix before removing any additional redundant products. It applies afresh at each full child. A nonzero residue not spanned by the retained sources would invalidate the rank inference about attainable readings. The corresponding step must instead be performed in the true image.

Each substitution and rank test on an explicit list costs O(m³) binary operations and O(m²) working bits by ordinary elimination. Trying all four choices down one rank-preserving chain with local rank tests costs O(m⁴) operations. The proof does not need to find an unknown optimal program. It transforms a putative one.
