# The fold as an information map: is there a bridge from the fold to two-by-two tables?

**tracker #225 (continuation).** Checked numbers show the arithmetic is right; they do not show that any model here is your theory. Everything here is candidate mathematics. Nothing is adopted, no boundary law is chosen, and no text of the theory, no rule and no existing Lean module has changed.

Agent-written, 2026-11-14, by the worker session on branch `claude/stokes-hermitian-cone-c382c2`, on your second pasted mission of today (a paste; its wording is not yours). One investigator (this session) derived, checked and wrote everything here, the Lean included. One independent refuter reviewed it ([bridge-review.md](bridge-review.md): pass with changes, no blocking finding, 3 major, 8 minor; then, on recheck of the corrected version, pass, with one further minor point); what was done about each finding is in the review log at the end. This report stands alone; it uses [RESULTS.md](RESULTS.md) only where it says so.

Three words say how a statement is backed. **Lean**: compiled in [FoldBridge.lean](../../../theory/proofs/lean/Obelisk/FoldBridge.lean) (15 theorems, new) or in the two earlier modules, no `sorry`, standard axioms only. **Checked**: a numbered check in [verify_bridge.py](verify_bridge.py) (35 checks, all pass; 46 planted errors, all caught). **By hand**: a proof written here and not machine checked. A Lean proof of an algebraic statement is evidence for that statement and for nothing about what it means.

Words used. A **place** is a point of the cone. A **density** gives a non-negative amount to every region. The **fold** lays places on one another and adds up the amounts that land together. A **table** is a two-by-two matrix of the kind in RESULTS: it has a **total** S0 and an **arrow** (S1, S2, S3), and it has **no negative value** exactly when the arrow is no longer than the total. Tables with total 1 fill a ball of arrows of radius 1; those on its surface are **pure**. A **reading** is a rule that gives every density a table. The **two-copy test**: put a table beside a second two-by-two system so that the pair is one four-by-four table with no negative value, apply a map to the first half only, and ask whether the result can have a negative value. A map on tables that passes is called completely positive (for two-by-two tables the two-copy test is the whole of it, which is Choi's theorem, known and not proved here); it is the standard requirement on anything done to a quantum bit that may be correlated with something else.

---

## The answer, in plain words

**The fold does not, by itself, turn a density into a table, and nothing in the cone says how to.** The fold moves amounts. To read a density as a table, a table has to be attached to every place; the density's table is then the amount-weighted sum of those, and if mixtures of densities are to give mixtures of tables there is no other way (theorem 1). The cone and the fold do not supply the attachment. The cone's own symmetry leaves a whole number and two functions free. If no basis of the table space is preferred, the only reading left is "the amount, times the even table", which says nothing (theorem 3).

**Whatever is attached, what comes out is a set of ordinary averages.** The table of a density is its amount and three weighted averages of it. In the one basis the fold itself offers, "which of the places laid on this point", the amounts sit on the diagonal, and nothing that respects mixtures can put anything off it (theorem 4, in Lean). An off-diagonal part is either extra data that the density does not hold, or a rule that does not respect mixtures.

**There is one exact relationship, and it is narrower than "a quantum bit".** The closed surface of the cone, slanted side plus base, folds two places onto each point of the hemisphere. As a shape that is a sphere folded across a mirror. The pure tables form a sphere, and the mirrors of that sphere are exactly "swap a table with its transpose", in some basis. So wherever the surface fold can be written as a map on tables at all, the sheet swap is the transpose, the hemisphere is the mirror's disc, the lost yes-or-no is the side of the mirror, and the map is "average the table with its transpose", possibly followed by a redrawing of the disc (theorem 7). The transpose-average keeps tables valid and fails the two-copy test (theorem 6, in Lean). A map with the same fibres can pass the test only by shrinking the disc, and every one that passes is of the plainest kind there is: read the table once and write down a fresh one (theorem 6e). Among folds proper, maps that change nothing when applied a second time, the only one that passes, apart from doing nothing and replacing the table outright, keeps an axis and loses a disc, where the fold keeps a disc and loses a segment.

![Four folds: the closed surface, the solid cone, the table ball across a mirror, the table ball onto an axis](pic-folds.svg)

**The bit is in the two sheets, not in the hemisphere.** For the closed surface, what the fold loses at each point is which sheet the amount came from. That is at most one bit, and exactly one only where the two sheets hold equal amounts. A level 45° cone surface loses 0.979 bits, because its slanted side is larger than its base. For the solid cone there is no bit: a column is a whole stretch of depths, and what is lost has no fixed size. Sitting on one hemisphere carries no bit at all. In a measured quantum bit the roles are the other way round: the yes-or-no is what is read and an angle is what is lost (theorem 5).

**Predicting.** Two densities with the same fold can have different tables later; the smallest case has four cells (section 6). The table of the folded density has a law of its own only when its three averages happen to evolve among themselves. When they do, that law keeps tables valid but need not pass the two-copy test: ordinary spreading over a hemisphere is a worked case that fails it (theorem 10).

**The one setting in which everything fits needs the tables to be given.** If what is spread is itself a table at every place, the fold of tables is forced: add the tables along each column. That is four amounts folded alike, and the density is only its first one (theorem 9).

**In last week's encoding**, where a place of the cone is itself a table, the fold is not the map that rescales a table to total 1. The two have different fibres, vertical columns against rays from the top point. Folding onto the base is exact and simple (top the table up with the even table); folding onto the hemisphere of stage 3 puts the amount on tables that have a negative value (theorem 8).

So the result is **B, with its exact residue**: no canonical bridge from the fold of a density to two-by-two tables, under assumptions stated one by one; one relationship of shape that does not depend on any choice; and a list of the four things that would have to be put in by hand to get more.

---

## What is whose

| Kind | What |
|---|---|
| **Yours** | "are we considering that the cone enclosed in a cylinder perfectly folds down to a sphere with density perfectly distributed on one hemisphere. shannon entropy. a quantum bit essentially" (typed 2026-11-14; on the model page under "Research directions you have named. Not established identifications."). Nothing here says what you meant by it. Section 1 lists four exact things it could be made precise as, and the theorems say what is true of each. Also yours, and approved: "No cylinder. No need for it" (W-092). The cylinder is not part of the model. |
| **Proved** | Theorems 1 to 10, each for the objects and under the conditions it states. They are mathematics about densities, folds and two-by-two matrices. |
| **Would have to be put in** | A table at every place. A whole number and a profile, or a principle that picks them. A rule for off-diagonal parts. A law of motion that keeps the right things closed. Tables as the data. None is supplied by the cone or the fold, and none is proposed here. |
| **Mine** | The words "reading", "two-copy test", "top up", "laying". Taking the fold of the solid cone's columns as the construction to test first is the mission's choice, carried here. The examples of laws in theorem 10 are examples, not candidates. |

---

## 1. Four constructions, kept apart

The cone has base radius 1 and height 1. A place is (q, θ, w): q the distance from the centre line, θ the angle round it, w ∈ [0, 1] the height within the vertical column over (q, θ); the column has length 1 − q, w = 1 is the slanted side and w = 0 the base. The hemisphere of stage 3 stands on the base, has radius 1, and touches the cone at its top point and along its rim.

| | What is folded | Source | Target | What lands on one point | What is forgotten | Reference amount, as it lands |
|---|---|---|---|---|---|---|
| **1. Closed surface** | amounts on the slanted side and the base | a closed surface (two dimensions; a sphere as a shape) | the hemisphere (two dimensions) | two places, the top and the bottom of one column; one place on the rim | which sheet: one yes-or-no for each folded point | by area, the slanted side brings √2 for every 1 the base brings, at every point |
| **2. Solid cone** | amounts in the solid | three dimensions | the hemisphere (two dimensions) | a whole column, a segment of length 1 − q | the depth: a whole distribution for each folded point | by volume, q(1 − q) per dq dθ |
| **3. Tables** | nothing is spread; a single table is mapped | the tables with no negative value (four numbers; three if S2 = 0) | the tables of total 1 (the ball of arrows; a disc if S2 = 0) | a ray: all multiples of one table | the overall size | not a fold of amounts: it does not add, it rescales |
| **4. Cylinder minus cone** (classical geometry only; see the note) | amounts outside the cone, inside the enclosing cylinder | three dimensions | the solid half ball (three dimensions) | one place | nothing | equal volumes go to equal volumes |

Construction 1 is the boundary of construction 2: the closed surface is exactly the set of column ends. Construction 3 is of a different kind from 1 and 2. In 1 and 2 the thing folded is a density over many places, and every density is a mixture of single places in exactly one way. A table of total 1 is one point of a ball, and a mixed table is a mixture of pure ones in many ways. So no rule that respects mixtures matches the densities one-to-one with the tables; a reading always loses all but four numbers (theorem 1).

**Construction 4 is Archimedes', and it is geometry only (Checked: BR-01, BR-04; by hand).** Your ruling "No cylinder. No need for it" (W-092) stands: the cylinder is not part of the model, and the approved text leaves open how the region that encloses the cone is drawn. Your sentence of 14 November names a cone enclosed in a cylinder, and the fold of stage 3 uses no cylinder, so the classical exact statement about that shape is recorded here. It is not a construction of the state space or of the space outside the cone, and nothing else in this report uses it. The cone, the half ball and the cylinder of the same radius and height have volumes in the ratio 1 : 2 : 3, so the cylinder with the cone removed has the volume of the half ball. More is true: the map that sends the outside place at depth D below the top point and distance r from the centre line (D < r ≤ 1) to the point at the same depth and at distance √(r² − D²) from the centre line is one-to-one, keeps volume exactly, and fills the half ball of radius 1 whose flat face is level with the top point (its dome hangs down; this is not the hemisphere of stage 3, which stands on the base). It sends the cone's slanted side to the half ball's centre line and the cylinder's wall to the sphere. A level density outside the cone becomes a level density in the half ball. In last week's encoding the new distance is 2√(−det) of the place's table. This map is not a fold: nothing lands on anything else and no information is lost. I do not know whether it is what you had in mind. *Added afterwards:* whether this map and the fold can be parts of one construction is taken up in [CYLINDER-AND-FOLD.md](CYLINDER-AND-FOLD.md).

---

## 2. The theorems

P denotes the fold of densities. For finite sets of places everything is exact as stated; the continuous versions are by hand where given.

### Theorem 1. A reading is a table at every place

Let E be a reading such that (a) E(aρ + bρ′) = aE(ρ) + bE(ρ′) for densities ρ, ρ′ and a, b ≥ 0; (b) E(ρ) has no negative value; (c) the total of E(ρ) is the amount of ρ. Then there is a table K(x) with no negative value and total 1 at every place x, and

    E(ρ) = Σ over places x of ρ(x) K(x)        (an integral for a continuous density).

Conversely every such field K gives such a reading. So E(ρ) consists of the amount and three weighted averages of ρ; the three weight functions are the arrow components of K, and their squares add to at most 1 at every place. Every such reading passes the two-copy test.

*Proof.* K(x) is E of a unit amount at x; (b) and (c) make it a valid table of total 1; (a) gives the sum. For densities against a reference volume, a map that keeps positivity and is additive is bounded, so it is integration against a bounded field, and (b) for every density forces K(x) valid almost everywhere. For the two-copy test: a density carried alongside a second system is a table B(x) with no negative value at each place, and the reading sends it to Σ K(x) ⊗ B(x), which has none. ∎ By hand. Checked: BR-10 (30 cases in which the average table is valid and one place's table is not; the reading is then not positive).

*What it rules out.* A reading built from second moments, gradients, overlaps of square roots or anything else either has this form, or fails (a) or (b), or has a total that is not the amount.

### Theorem 2. The reading is a function of the folded density exactly when the table ignores what the fold forgets

E(ρ) depends only on Pρ if and only if K(x) = K(x′) whenever x and x′ are laid on the same point. Then E(ρ) = Σ over folded points y of (Pρ)(y) K̃(y): fold the amounts, then read. Lean: `reading_factors_iff`. Checked: BR-11.

So either the table field is already a field on the hemisphere, and the fold does nothing to the table except what it does to the amounts; or the table field varies along a column, and then the table of a density is not determined by its fold.

### Theorem 3. Symmetry does not choose the table field, and naming-freedom leaves only the trivial one

**(a) Under the cone's own symmetry.** The cone is unchanged by turns about its centre line and by mirrors through it. Ask that both act on the table by symmetries of the table space: a turn of the density by a turn of the ball of arrows, and a mirror of the density by a turn or a mirror of the ball. Then, in a suitable basis, the arrow of K at (q, θ, w) is

    ( g cos kθ,  g sin kθ,  f )

with k a whole number 1, 2, 3, …, and g, f functions of (q, w) (of q alone under theorem 2) with g² + f² ≤ 1 and g = 0 on the centre line; or else (k = 0) the arrow does not depend on θ at all, and up to three functions of (q, w) are free. Every such field gives a reading with that symmetry, and for k ≥ 1 a mirror of the density through the centre line acts on its tables as the transpose. If only the turns are asked to act by symmetries, a third function is free: a twist φ0(q, w) added to kθ. With a twist that varies from place to place the mirror of the density is no longer any map on tables, because there are densities with one table whose mirror images have different tables. So symmetry leaves one whole number and two or three functions free. *Proof.* A continuous way for the circle of turns to act on the ball is a turn about a fixed axis through k times the angle, so the arrow at angle θ is the arrow at angle 0 turned through kθ. A mirror through the centre line leaves the places at angle 0 where they are and must reverse the turn, so it acts on the ball as a mirror in a plane containing the axis, or as a half turn about a line across it. In the first case the arrow at angle 0 lies in that plane, which is the form above with no twist; in the second it lies along that line, which is the form above with f = 0. In both, the action on these tables is the transpose. ∎ By hand. Checked: BR-12 (k = 1, 2, 3; the mirror), BR-16 (the twist 2q: turning still acts by a turn, the mirror is no map on tables).

**(b) Without a preferred basis.** If the reading is unchanged by every change of basis of the two-dimensional space (nothing in the cone says which basis is which), then K(x) is half the identity at every place and E(ρ) = (amount/2) × identity. If one axis of the table space is preferred but no direction round it, every K(x) has its arrow along that axis: the reading is the amount and one weighted average, a soft sorting of places into two classes, and all its tables commute. So a reading with any off-diagonal part has tied a direction of the table space to something in the cone; under (a) that something is the angle round the centre line, times k. By hand (a table unchanged by every change of basis is a multiple of the identity). Checked: BR-14 (averaging a table over the four basis flips already leaves the even table).

**(b′) Under naming-freedom.** Suppose the reading uses only the folded density and is unchanged when the points of the hemisphere are renamed by any map that keeps the reference amount of every region. Such maps carry any point to any other, so K̃ is one table at every point and E(ρ) is the amount times that table. By hand. Checked in finite form: BR-14 (averaging any table field over every renaming that sends columns to columns leaves one table for each kind of column).

**(c) Natural-looking choices disagree.** One folded place at half the radius reads as an arrow of length 0.5 (flat disc), 0.707 (hemisphere, the mission's laying) or 0.866 (hemisphere, the level-to-level laying of RESULTS C2). Three ways of laying the hemisphere on the sphere of pure tables, each with a principle behind it, send the point 60° from the pole to 60°, 120° and 90° from the pole of the table sphere, and read a level hemisphere as arrow length 0.5, 0.333 and 0: the hemisphere as half the sphere; the angle doubled, which is what "the two coordinates of the point are two amplitudes" gives; and the equal-area laying, which is what "a level hemisphere should read as the even table" gives. Checked: BR-13, BR-15.

### Theorem 4. The amounts cannot supply an off-diagonal part

The fold offers one basis of its own: the places that land on one point. For the closed surface that is {slanted side, base}, and a table in that basis at a folded point has the two sheets' amounts (a, b) on its diagonal and a complex number c off it, with no negative value exactly when |c|² ≤ ab.

**(a)** Let M be any rule from densities on a finite set of places to square tables indexed by those places which respects sums and scalings, gives a table with no negative value to every density, and has the density on its diagonal. Then M(ρ) is diagonal for every ρ. Lean: `no_coherence` (with `row_zero_of_diag_zero`). Checked: BR-20. *Proof.* A unit amount at one place gives a table whose only non-zero diagonal entry is at that place; a table with no negative value and a zero on the diagonal has zeros along that row and column; add up. ∎ The continuous version is the same argument with a density on one sheet only (by hand). The condition that the diagonal is exactly the density is needed. If each sheet's amount may leak a share ε into the other sheet's diagonal entry, an off-diagonal part γ × (a + b) is allowed exactly up to γ² = ε(1 − ε), with everything else as stated; the theorem is the case ε = 0. Checked: BR-20.

**(b)** So c is either data the density does not hold, or a rule that does not respect mixtures. The square-root rule c = √(ab) is one of the second kind. Summed over the hemisphere it gives the table with the two sheets' amounts on the diagonal and, off it, the overlap B = Σ √(a b) of the two sheets' folded densities; that table is valid, it is pure exactly when the two sheets carry proportional densities, no other choice of phases gives a larger off-diagonal part, and under mixing along the hemisphere B never falls and generally rises, so mixing can only make this table purer. Checked: BR-22.

**(c)** The fold itself extends from amounts to sheet-indexed tables as M ↦ tr(MΛ), Λ having ones on the diagonal and l off it. It keeps "no negative value" exactly for |l| ≤ 1, and keeps the total for every M exactly for l = 0. So if the amount is to be conserved for every input, the sheets add without interference: the fold is the plain sum of the diagonal. By hand. Checked: BR-21.

### Theorem 5. Where the bit is

**(a) Two sheets.** For the closed surface the fold loses, per unit amount, the average over folded points of h2(share of one sheet), where h2 is the entropy of a yes-or-no in bits. That is at most one bit, and exactly one bit if and only if the two sheets hold equal amounts at every folded point. Half the amount on each sheet overall is not enough: if the sheets never share a point the loss is zero. By hand (the chain rule for entropy); the scalar fact is Lean, `shadowH_eq_one_iff` in the earlier module. Checked: BR-31.

**(b) A level cone surface.** With equal amounts on equal areas, the slanted side of a cone of half angle φ holds the share 1/(1 + sin φ) at every folded point, so the loss is h2 of that: 0.918 bits at 30°, **0.979 at 45°**, 0.996 at 60°. It is below one bit for every cone, because a slanted side is always larger than its base. Checked: BR-30.

**(c) The solid cone has no bit.** A column is a segment. Cut into N equal cells, a level column loses log2 N bits, which grows without bound as the cells shrink. Measured against a level column the loss is finite and negative or zero: for the column law of RESULTS C4 at rest it is minus the stored work, −Φ(P)/ln 2 bits. A yes-or-no appears only if one is imposed, for example "upper or lower half of the column", whose loss for that law is h2(1/(1 + e^(−P/2))): 1 bit for a level column, 0.840 at push 2, 0.275 at push 6, tending to 0 as the column folds. Checked: BR-32.

**(d) The hemisphere carries none.** A bit is lost where two places are laid on one. Amounts that sit on a hemisphere, with nothing laid on anything, carry no yes-or-no by sitting there.

**(e) The roles are reversed in a measured quantum bit.** Reading a pure table along an axis keeps one number, the odds of the yes-or-no, and loses the arrow's direction round the axis, a full angle (for a mixed table it also loses the length of the part across the axis). The two-sheet fold keeps a point of a disc and loses a yes-or-no. On the sphere of pure tables: reading along an axis lays whole circles on one point of a segment; the mirror fold lays two points on one point of a disc. The entropy theorem of RESULTS section 4 is about the first. The fold has the shape of the second.

**(f) What a table could keep.** If each sheet carried a table of its own (theorem 9), the folded table would keep at most h2(p) ≤ 1 bit about the sheet, where p is one sheet's share; all of it exactly when the two sheets' tables are opposite pure ones, none when they are equal. This is Holevo's bound (known). Checked: BR-23.

### Theorem 6. The folds of the table space, and which pass the two-copy test

**(a) Classification.** Let Ψ be a map on tables that respects mixtures, keeps totals, keeps "no negative value", and is a fold in the sense that applying it twice is the same as applying it once. Acting on arrows of tables of total 1, Ψ is one of four things: nothing at all; the perpendicular projection of the ball onto a flat disc through its centre; the perpendicular projection onto a diameter; or the collapse of the whole ball to one point.

*Proof.* Ψ acts as s ↦ Πs + t with Π² = Π and Πt = 0. If Π ≠ 0 take a unit v with Πv = v; both v + t and −v + t lie in the ball, and their squared lengths add to 2 + 2|t|², so t = 0. Then Π sends the ball into itself, and for v kept and n lost, |v| ≤ |v + εn| for every ε forces v ⊥ n: the projection is perpendicular. If Π = 0 the map is the collapse to t. ∎ By hand. Checked: BR-41 (of 120 folds tried, exactly the perpendicular unshifted ones stay in the ball).

**(b) Shapes.** The disc kind lays parallel chords on points of the disc: two points of the sphere on one. The axis kind lays parallel discs on points of the axis: whole circles of the sphere on one. Only the disc kind has the shape of constructions 1 and 2.

**(c) The disc kind is "average with the transpose", and it fails the two-copy test.** In the basis where the dropped component is S2, the disc kind is J ↦ (J + Jᵀ)/2. It keeps the total, keeps "no negative value", is the same applied twice, and sends the table with arrow (S1, S2, S3) to the one with arrow (S1, 0, S3). It is not two-positive: applied to each block of a four-by-four table with no negative value it gives one with least value −1/2. Lean: `transposeAvg_trace`, `transposeAvg_posSemidef`, `transposeAvg_idem`, `transposeAvg_stokesJ`, `transposeAvg_not_twoPositive`. Checked: BR-40. The other three kinds pass: the first changes nothing, the axis kind is the reading along an axis of RESULTS, the last replaces the table.

**(d) How much must be given up.** A map that keeps totals and scales the three arrow components by l1, l2, l3, and passes the two-copy test, has |l1 + l2| ≤ 1 + l3 and |l1 − l2| ≤ 1 − l3. If it drops one component (l2 = 0), then |l1| + |l3| ≤ 1: the other two cannot both be kept whole. The best even-handed case is (1/2, 0, 1/2), which is reached; its tables all have arrows no longer than 1/2. Lean: `blochDiag_bounds`, `blur_bound`. Checked: BR-42 (in exact arithmetic: 9,261 grid points and 1,200 points on and just beyond the faces of the allowed region; the two inequalities are also sufficient at every one). The same bounds are necessary for a map with a shift and for every map of Kraus form, with l1, l2, l3 the signed stretches of its arrow part: by hand (turn the ball before and after so that the arrow part is diagonal; average the map over the four basis flips, which removes the shift and keeps the diagonal; apply the bounds), and checked on 385 shifted maps and 600 Kraus maps: BR-43.

**(e) Every map that loses an arrow direction and passes the two-copy test is measure-and-prepare.** Let Φ be a map on tables that respects mixtures, keeps totals and passes the two-copy test, and suppose it loses an arrow direction e: two tables that differ only along e are sent to the same table. Then Φ can be carried out by reading the incoming table once, with finitely many possible results, and writing down a fresh table chosen by the result. Applied to one half of any correlated pair, it leaves a pair that could have been made by sending the result as an ordinary message. This holds with or without a shift. The maps of (d) with l2 = 0 are instances: (1/2, 0, 1/2) is "toss a coin, read along one of two perpendicular axes of the disc, write down the pure table found".

*Proof.* Mirroring the ball across e before applying Φ changes nothing, because Φ ignores the part along e. A mirror is the transpose in some basis. So the four-by-four table that the two-copy test builds for Φ is carried to itself by a partial transpose and a change of basis on one side, and its partial transpose therefore has no negative value. For a pair of two-by-two systems that is the same as being a mixture of product tables, and a map whose four-by-four table is such a mixture is of measure-and-prepare form (both known; section 9). ∎ By hand, on two known theorems. Checked: BR-44 (400 maps that lose a direction, with shifts: the table and its partial transpose have the same values; 0.9 × identity, which loses nothing, passes the test and its partial transpose has −0.85; the coin-and-two-axes form of (1/2, 0, 1/2)).

### Theorem 7. The one relationship of shape, what it forces and what it leaves open

**(a) The shape.** The closed surface with its sheet swap (top of a column ↔ bottom of the same column) is a sphere with a mirror: the two sheets are the two halves, the rim is the mirror's circle, and the hemisphere is what is left when the halves are laid on one another. The solid cone with its columns is a ball with parallel chords, and its boundary is the first.

**(b) What is forced.** Among the symmetries of the ball that undo themselves, only a mirror fixes a circle of pure tables (the others fix nothing, two points, or everything), and a mirror is J ↦ U Jᵀ U* for a change of basis U: the transpose, up to a basis. Checked: BR-46. Now let K lay the closed surface continuously and one-to-one on the pure tables, let Ψ be a map on tables that respects mixtures and keeps totals, and suppose Ψ(K) is the same at the two places of every fibre and tells different folded points apart. Then Ψ loses exactly one arrow direction e; the two places of a fibre go to mirror images in the plane across e; so the sheet swap is the transpose in some basis, and Ψ is "average with the transpose" followed by a one-to-one redrawing of the disc. If Ψ is also a fold that keeps tables valid, it is exactly the disc kind of theorem 6. *Proof.* Ψ(K(x)) = Ψ(K(τx)) with K(x) ≠ K(τx) puts their difference in the directions Ψ loses, so Ψ loses at least one; it cannot lose two, since a hemisphere cannot be laid one-to-one on a line; two unit arrows that differ along e are mirror images across e. ∎ By hand.

**(c) What commutes.** For every such laying, with any profile r(q) for how far from the centre a place at q sits: the transpose-average of the unfolded reading equals a reading of the folded density, whose tables are the midpoints of the mirror pairs (arrow length r(q) in the mirror's disc; pure only on the rim). The number lost is the second arrow component of the unfolded table, which is the sum over folded points of √(1 − r²) times (slanted-side amount − base amount). Checked: BR-45 (three profiles).

**(d) What is left open.** The profile r(q); how the angle round the centre line is matched to the angle round the mirror's normal; the basis. Also the measure does not match: on the sphere of pure tables the two halves across a mirror are equal, while the cone's slanted side and base are √2 to 1, which is why a level surface loses 0.979 bits and not 1.

**(e) What it costs.** By (b) and theorem 6, a map on tables that represents the fold is the transpose-average followed by a redrawing of the disc. If it is a fold proper (applying it again changes nothing) it is the transpose-average itself and fails the two-copy test. If it passes the test, it has shrunk the disc until its two half-widths add to at most 1, and it is measure-and-prepare (theorem 6e): the table has been read and rewritten, and the geometry does not choose among such maps. If only the *table of the folded density* is wanted, there is no cost and no content: fold the amounts and read them (theorem 2). The cost appears exactly when the fold is asked to act on tables themselves.

### Theorem 8. Last week's encoding: a place of the cone is a table

In `ConeStateSpace` and RESULTS section A (a candidate encoding, adopting nothing), the place at depth D below the top point and distance r from the centre line, at angle θ, is the real table with total D and arrow r(cos θ, sin θ). The cone is then the set of valid real tables of total at most 1, its base the valid tables of total exactly 1, its slanted side the tables with one value zero. In that encoding:

**(a) A column is "add a multiple of the even table".** The column through a table J runs from J minus its least value (on the slanted side) to J topped up with the even table to total 1 (on the base). The straight-down arm of an outside place in RESULTS is the same line. Checked: BR-02.

**(b) The fold is not the rescaling to total 1.** Rescaling lays rays from the top point on points of the base; the fold lays vertical columns. They agree only on the base and on the centre line. A level cone lands differently: within half the radius, 0.500 of it by columns and 0.250 by rays (rays send a level cone to a level disc; columns do not). Checked: BR-03.

**(c) Folding onto the base commutes with taking the average table.** The average table of the folded density is the average table of the unfolded one, topped up with the even table until its total equals the amount: (amount, J) ↦ J + ½(amount − total of J) × identity. This is exact for every density, and what it forgets is the average depth. Checked: BR-50. Here the total of the unfolded average table is the amount times the mean depth, not the amount: in this encoding the conserved amount is not the table's total until after the fold.

**(d) Folding onto the slanted side does not.** On tables it is "subtract the least value", which does not respect mixtures. Folding the density and then averaging gives a larger total than averaging and then folding, by (mean distance from the centre line) − (length of the mean arrow), which is positive unless all the amount lies in one direction. Two equal amounts at opposite rim points: 1 against 0. Checked: BR-51.

**(e) Folding onto the hemisphere of stage 3 leaves the valid tables.** That hemisphere encloses the cone, so its points, read as tables, have least value ½(1 − cos α − sin α) at angle α from the pole: negative everywhere except the top point and the rim, and −0.207 at 45°. A density folded onto it can have an average table with a negative value. Checked: BR-52. So the encoding of stage 1 and the fold of stage 3 cannot both be read as tables at once; RESULTS kept them in separate pictures, and this is the reason they have to stay there.

### Theorem 9. If what is spread is a table at every place

Suppose the data are a table with no negative value at every place (four amounts: a total and an arrow, the arrow no longer than the total). Then the only fold that is additive, uses at each folded point only what lands on it, and conserves all four totals is the sum of the tables along each fibre: four amounts folded alike, the density being the first. It keeps "no negative value"; the folded table's arrow, against its total, is never longer than the amount-weighted mean along the fibre, and equal to it only when the arrows point the same way; the folded view closes under a law exactly when the law keeps the kernel, as in RESULTS D1, applied to all four amounts. If only the first total is asked to be conserved the fold is not unique: any total-keeping change of the tables before summing is allowed.

*Proof of uniqueness.* An additive fold that uses only what lands on each point is a sum over the fibre of maps T_x applied to the table at x. A table at a single place must keep its four totals, so each T_x changes nothing. ∎ By hand. Checked: BR-24.

This is the setting of the wave picture of RESULTS section 5. It is the one place where reduction, conservation, validity and closure fit together, and what makes them fit is that the tables are given. The fold adds no structure to them.

### Theorem 10. Dynamics

Let the densities move by a law L that keeps amounts non-negative and conserves the total (finite sets of places; a matrix of rates).

**(a) When a reading has a law of its own.** For a reading with table field K, a map Φ_t on tables with E(ρ at time t) = Φ_t(E(ρ at time 0)) for every ρ exists if and only if L sends densities the reading cannot see to densities it cannot see; equivalently, the four functions on places (the constant 1 and the three arrow components of K) are carried into combinations of themselves by L run backwards. Then Φ_t is linear and keeps totals, and it keeps "no negative value" on every table that is the reading of a density. Lean for the general statement: `closure_iff` of the earlier module. Checked: BR-60 (exact; every case built to close does, and generic ones do not).

**(b) Nothing makes that law pass the two-copy test.** Two examples, not candidates. (i) A density on eight points of the sphere of pure tables, each jumping to its mirror image at rate 1: the average table has its own law, which keeps tables valid and fails the two-copy test at every positive time, by −(1 − e^(−2t))/2. Checked: BR-64. (ii) A continuous example, by hand and checked on the functions themselves: plain spreading over the hemisphere with nothing crossing the rim, read through its two slowest patterns and one of the three next slowest, the one that does not depend on the angle (arrow components (√3/2) sin α cos θ, (√3/2) sin α sin θ and (3cos²α − 1)/2, a valid reading, pure exactly at the pole and on the rim): the arrow components fade at rates 2D, 2D and 6D; the table's law keeps tables valid; it fails the two-copy test for as long as e^(−2Dt) > 0.618, that is until Dt = 0.241. A law of this fading kind passes at all times only if each rate is at most the sum of the other two, and 6 > 2 + 2. Checked: BR-63.

**(c) Same fold now, different table later.** Two columns, two depths; the top layer carries from column A to column B at rate 1 and the bottom layer does not move. A unit amount at the top of A and a unit amount at the bottom of A have the same fold. Read the columns with opposite pure tables: at time t the two tables are apart by 1 − e^(−t) in the usual distance between tables (1 means they can be told apart with certainty), 0.5 at t = ln 2. Lean, for the fold itself: `shear_breaks_closure`, `shear_no_closure` of the earlier module. Checked: BR-61.

**(d) Three levels.** Densities fold to folded densities, which are read as tables. The fold closes when L keeps what the fold cannot see; the reading of the fold closes when the folded law keeps what the reading cannot see; the outer path closes when L keeps what the composite cannot see. The first two together give the third. The third can hold without the first: three columns, the top layer carrying B to C, and a reading that gives B and C the same table. Checked: BR-62. The coarser the reading, the easier the closure; the trivial reading always closes.

**(e) The mirror fold on tables.** Under a turn of the ball, the mirror fold of theorem 7 has a law of its own exactly when the turn sends the mirror's normal to itself or its opposite; otherwise the side of the mirror leaks into the folded view. This is the reading-axis result of RESULTS D2 with a mirror in place of an axis. Checked: BR-65.

---

## 3. Derived, and assumed

| Statement | Status |
|---|---|
| The fold conserves the amount; it forgets exactly the densities with zero total on every fibre | Derived (RESULTS C1 to C3) |
| The two-sheet fold loses at most one bit, exactly one for equal loading at every point | Derived (theorem 5) |
| A density has a table | **Assumed**: a table at every place, that is three bounded functions (theorem 1) |
| That table is a function of the fold | **Assumed**: the table field does not vary along a fibre (theorem 2) |
| Which table field | **Assumed**: a whole number and a profile, or a principle that picks them; three natural ones pick three different answers (theorem 3) |
| The table has off-diagonal parts in the fold's own basis | **Assumed**: phase data, or a rule that does not respect mixtures (theorem 4) |
| The fold acts on tables | **Assumed**: fibres laid on parallel chords. Then derived: the sheet swap is the transpose; the map is the transpose-average, possibly followed by a redrawing of the disc; as a fold proper it fails the two-copy test; any version that passes is measure-and-prepare (theorems 6, 7) |
| The table has a law of its own | **Assumed**: the law keeps what the reading cannot see (theorem 10a) |
| That law passes the two-copy test | **Assumed**: inequalities on its rates; not implied by anything above (theorem 10b) |
| The fold of tables is the sum along fibres | Derived, once tables are **assumed** to be the data (theorem 9) |

## 4. What is lost and what is kept

| Map | Kept | Lost | Size of the loss |
|---|---|---|---|
| Fold of the closed surface | the amount at each point of the hemisphere | which sheet | at most 1 bit per unit amount; 0.979 for a level 45° surface |
| Fold of the solid cone | the amount at each point of the hemisphere | the distribution over depth | no fixed size; log2 N for N cells; minus the stored work against a level column |
| A reading (theorem 1) | the amount and three weighted averages | everything else about the density | all but four numbers |
| A reading of the fold | the amount and three averages of the folded density | the depth, and everything else | as above |
| Transpose-average on tables | total and two arrow components | the third, whose sign is the side of the mirror | 1 bit on pure tables with equal odds |
| Reading a table along an axis | total and one arrow component | the other two (an angle and a length) | the gap of RESULTS section 4 |
| Fold of tables (theorem 9) | the four amounts at each point | their distribution along the fibre | at most h2(p) of the sheet bit is kept in the folded table |
| Archimedes' map (geometry only; W-092: no cylinder in the model) | everything | nothing | 0 |

## 5. Consequences for predictive sufficiency

RESULTS D1 said: a view predicts itself exactly when the law never turns something the view cannot see into something it can. That statement does not care what the view is, so it applies to each arrow of the chain density → folded density → table, with its own kernel. What this investigation adds:

1. A table is a much coarser view than the folded density (four numbers), so it is easier for it to close and it says less when it does. The trivial reading always closes and predicts only the amount.
2. The table of the folded density is not sufficient for its own future unless the three weight functions and the constant span a family the law carries into itself. For a reading chosen for any reason other than the law, it generically will not be.
3. Even when the fold itself is not closed, a reading of it can be (theorem 10d), and then the table is self-predicting while the folded density is not. This is not a gain: the reading closes because it cannot see the leak.
4. When a table has its own law, that law is positive on the tables that occur and not, in general, completely positive. So "the table evolves like the state of a quantum bit" is a further condition on the law, checkable through its rates.
5. If off-diagonal parts are carried as data and the law mixes them into the diagonal (interference between sheets), then two states with the same density have different future densities. The density would then fail to predict itself before any fold. By hand; the smallest case sends the two sheets' amplitudes (u, v) to (u + v, u − v)/√2, after which the amounts are (a + b)/2 ± the real part of the off-diagonal entry.

## 6. Minimal counterexamples

1. **Same fold, different future table** (four cells): theorem 10c.
2. **One bit is not automatic** (a level 45° cone surface): 0.979 bits. And half the amount on each sheet with no point shared: 0 bits. Theorem 5.
3. **No off-diagonal part from amounts** (two places): any linear rule with off-diagonal c1·a + c2·b has a negative value at (a, b) = (1, 0) unless c1 = 0, and at (0, 1) unless c2 = 0. Theorem 4.
4. **Fold then table ≠ table then fold** (two equal amounts at opposite rim points, folded onto the slanted side in last week's encoding): totals 1 and 0. Theorem 8d.
5. **The fold-shaped map on tables fails the two-copy test** (one four-by-four table): J ↦ (J + Jᵀ)/2 applied to each block of the table built from the four single-entry matrices gives least value −1/2. Theorem 6c.
6. **A valid law for the table that is not of quantum-bit kind**: mirror jumps on eight points, or spreading on a hemisphere before Dt = 0.241. Theorem 10b.
7. **Natural-looking choices disagree**: one point, 60° from the pole, laid at 60°, 120° or 90° on the table sphere. Theorem 3c.
8. **Turns alone do not make the mirror a map on tables**: the arrow field (0.8q cos(θ + 2q), 0.8q sin(θ + 2q), 0.3q) turns with the density, yet two densities with one table have mirror images with different tables. Theorem 3a.
9. **A completely positive map with the fold's fibres exists and settles nothing**: (1/2, 0, 1/2) is a coin, two readings and four fresh tables. Theorem 6d, 6e.

## 7. The strongest statement to carry to the other investigations

A fold of amounts carries no table. A table has to be attached place by place; the cone does not fix the attachment; and what the amounts determine is always diagonal in the fold's own basis. The only relationship that needs no choice is one of shape: the closed surface over the hemisphere is a sphere over a mirror's disc, the mirror on tables is the transpose, and the bit is the side of the mirror, at most one and exactly one only for equal loading. On tables, the fold proper with that shape keeps tables valid and is not completely positive; every completely positive map with the same fibres is measure-and-prepare; and, apart from doing nothing and replacing the table outright, the completely positive fold proper keeps an axis, not a disc, which is the shape a measured quantum bit has. Anything stronger needs one of four things put in by hand: a table at every place, a rule for phases, a law that keeps the kernels, or tables as the data.

Three shorter forms, each usable alone:

- "One bit" belongs to the two sheets of the closed surface and to nothing else here. The solid cone has none; the hemisphere has none; a level 45° surface has 0.979.
- The fold and the rescaling of a table to total 1 are different maps with different fibres (columns against rays). Results about one do not transfer to the other.
- Before using any table built from a density, ask which table was attached to each place and why. Every such table is the amount and three averages.
- Any completely positive way of writing the fold as a map on tables is measure-and-prepare. Building one establishes nothing, and choosing among them takes a principle the geometry does not give.

## 8. What this does not establish

- Anything about what your sentence means, or which of the four constructions it refers to.
- That no bridge exists under assumptions other than those stated. Each theorem lists its own. In particular, theorem 4 excludes off-diagonal parts only for rules that respect mixtures and put exactly the density on the diagonal (with a leak ε there, an off-diagonal part up to √(ε(1 − ε)) of the amount is allowed); theorem 6 concerns maps on tables that keep totals; theorem 3(b′) needs the reading to use only the folded density; theorem 7 needs the closed surface laid on pure tables.
- Any law of motion. The laws in theorem 10 are examples.
- Anything about tables larger than two by two, or about whether a different noncommutative object fits the fold better. One remark only: the fold's own algebra (tables indexed by the places of a fibre) is two by two for the closed surface and infinite for the solid cone.
- The continuous versions beyond what is said by hand. Lean covers finite sets and two-by-two matrices.
- Anything empirical.

## 9. Known mathematics used, not opened (for skyfire)

Cited from memory; no source was opened and no novelty is claimed. A positive map with a commutative domain or range is completely positive (Stinespring; Arveson). Choi's theorem (complete positivity of a map on n-by-n matrices is n-positivity). The symmetries of the two-by-two state space are turns and mirrors of the ball, mirrors being transposes up to a basis (Wigner; Kadison). The conditions |l1 ± l2| ≤ |1 ± l3| for maps that scale the arrow (Fujiwara and Algoet; King and Ruskai; Ruskai, Szarek and Werner for the general case). The transpose as the standard positive map that is not completely positive. Holevo's bound. The overlap of square roots (Bhattacharyya) and its behaviour under mixing. Lumpability of Markov chains. Archimedes' cone, sphere and cylinder; Cavalieri's principle; the equal-area projection of the cylinder on the sphere. The algebra of an equivalence relation (Connes), for the remark in section 8. A pair of two-by-two systems whose partial transpose has no negative value is a mixture of products (Peres; the Horodeckis). The maps whose four-by-four table is such a mixture are exactly the measure-and-prepare maps (M. Horodecki, Shor and Ruskai); that maps with a flat image are of this kind is Ruskai's.

## 10. How this was made and checked

1. **Read**: RESULTS sections 7 to 9 and C, D; `FoldClosure.lean`; the relevant parts of `StokesCone.lean`; item 12 of the model page and the line of the transcript it quotes.
2. **Derive**: theorems 1 to 10, in this session.
3. **Lean**: [FoldBridge.lean](../../../theory/proofs/lean/Obelisk/FoldBridge.lean), written and compiled in this session: 15 theorems and 7 definitions, exit 0, no errors, no warnings, every axiom report within `propext`, `Classical.choice`, `Quot.sound`. Build record: [LEAN-NOTES.md](LEAN-NOTES.md). Not run: `lake build` and `reproduce.sh`, which need a checkout with the Lean build; until then the module counts as compiled standalone only.
4. **Check**: [verify_bridge.py](verify_bridge.py) with [vb_bridge.py](vb_bridge.py), on the same harness as the earlier checks. Exact claims are in rational arithmetic; each check computes its quantity by a route that does not use the claimed formula.
5. **Break**: 46 planted errors, one wrong formula each; each must make a named check fail, and all do. Three are of the kind the refuter's own planted errors showed the first version let through (bounds loosened slightly, strict in place of non-strict).
6. **Review**: one independent refuter (starscream, on Opus), who wrote its own checks before reading these, reran the suite and the Lean, and planted 23 errors of its own; see [bridge-review.md](bridge-review.md) and the log below.

To run:

    /Users/will/Developer/obelisk/package/.venv/bin/python -B records/runs/20261114-stokes-fold-breakthrough/verify_bridge.py
    sh records/runs/20261114-stokes-fold-breakthrough/leanc.sh <a scratch folder> StokesCone FoldClosure FoldBridge

The first takes a few seconds and exits non-zero on any failure. The second compiles the three modules with plain `lean` against the main checkout's prebuilt libraries and writes only into the scratch folder (about five minutes; `FoldBridge` needs the other two compiled first, in the same folder).

## Review log

The refuter (starscream, on Opus) reviewed commit `87ba7941`: **pass with changes**, no blocking finding, 3 major, 8 minor. Its report is [bridge-review.md](bridge-review.md). It wrote its own checks before reading these, confirmed every number in theorems 3c, 5, 6, 8 and 10 and in construction 4, re-derived the proofs of theorems 4b, 4c, 6a, 7b, 9, 10a, 10c and 10e, recompiled the Lean (exit 0, standard axioms only, statements as described, none vacuous), and planted 23 errors, of which 3 survived. Each finding was tested here before it was accepted. What was done:

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | major | Theorem 3(a) was false as worded: under turns alone a twist is free, and the mirror is then no map on tables | Correct. The theorem now asks that turns and mirrors both act by symmetries, states the twist, and proves the two-function form from the mirror. New check BR-16 exhibits the failure by a route of its own (densities with one table whose mirror images differ) |
| 2 | major | The plain words, section 3 and section 7 said no completely positive map has the fold's shape; theorem 6(d) gives one. Missed: such maps are measure-and-prepare | Correct. The three summaries and theorem 7(e) now say "fold proper". New theorem 6(e): every map that loses an arrow direction and passes the two-copy test is measure-and-prepare. The refuter found this by sampling maps without a shift; it is proved here for all such maps, shift included, in three lines on two known theorems. New check BR-44 |
| 3 | major | Construction 4 brought back a cylinder without citing your ruling W-092 | Correct. W-092 is now quoted under "Yours", in construction 4 and in section 4, with the statement that the construction is classical geometry and not a construction of the state space or of the space outside the cone |
| 4 | minor | Theorem 4 is sharp in the condition "the diagonal is the density", and section 8 named a different condition | Added to theorem 4(a) and section 8, with the exact bound for a leak that keeps the total, γ² ≤ ε(1 − ε). (The refuter's example used a leak that does not keep the total and gave γ² ≤ ε; both are right.) BR-20 extended |
| 5 | minor | Theorem 10(b)(ii): the third pattern is one of three with the same rate; the example is continuous | Reworded; marked as a continuous example |
| 6 | minor | Theorem 1's "what it rules out" left out condition (b) | Fixed |
| 7 | minor | Theorem 9 said "parallel" for "pointing the same way" | Fixed; BR-24 now also tests opposite arrows |
| 8 | minor | Section 8 cited 3b for 3b′ | Fixed |
| 9 | minor | Theorem 5(e) and panel 4 of the picture needed "pure tables" | Fixed in both |
| 10 | minor | Some checks were weaker than "independent route": BR-13 recomputed its own expressions; BR-12 tested only the claimed form; BR-42 used quarter steps in floating point and let two of the refuter's planted errors through | BR-13 now finds the level-to-level laying from its defining property. BR-16 covers what BR-12 could not. BR-42 is now exact (principal minors in rational arithmetic) on 9,261 grid points and 1,200 points on and just beyond the faces. Three planted errors of the surviving kind were added and are caught |
| 11 | minor | The header read as already reviewed | Fixed |

The refuter also rechecked the five wording edits made to RESULTS.md in commit `bbdb60c6`, which had not been rechecked: all five are accurate.

**Recheck.** The same refuter rechecked the corrected version at commit `da3ef2eb`: **pass**, all eleven findings closed. It re-derived the proof of the reworded theorem 3(a) and each step of the new theorem 6(e), and looked for a counterexample to 6(e) among 200,000 random maps with a lost direction and a shift: of the 2,469 that pass the two-copy test, none has a negative partial transpose. Its three planted errors that had survived are now caught. Two finer ones of its own survive because they sit below the checks' stated step (a loosening of 1/2000 against a probe step of 1/1000; a leak bound scaled by 1.01 against test factors 49/50, 1 and 51/50); it does not count them as findings, and the bounds themselves are proved exactly, in Lean for the two-copy bounds and by hand for the leak. One new minor finding:

| # | Severity | Finding | What was done |
|---|---|---|---|
| N1 | minor | The plain words and section 7 said the folds proper that pass the two-copy test "keep an axis"; doing nothing and replacing the table outright also pass | Both sentences now say so. Applied after the recheck and not itself rechecked |

Not covered by the review, as it says: the continuous versions of theorems 1, 3(b′) and 4; theorem 10(d) beyond reading the check; the list of known mathematics in section 9; `lake build` and `reproduce.sh`.
