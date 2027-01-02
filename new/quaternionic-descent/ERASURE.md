# What survives erasing hidden equations?

Use the 100 hidden labels and 600 lines of [Integration 30.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e37c88049b6289e2d25350993ea6556d6049fd6f/new/integration/report-30/01-hidden.md). Erase **whole lines**, including all three incident questions. Bob continues to receive just one grade. Every surviving incidence must pass perfectly. The distinction between a prescribed label and the algebra carried by the remaining labels matters here.

* **17 arbitrary erasures are harmless for the complete labeled representation.** At 18 the only obstructions are the 18 lines through a single grade. An unqueried label can be chosen incorrectly.
* **33 arbitrary erasures are harmless if every grade remains queried.** At 34, with this same proviso, the obstructions are precisely the symmetric differences of the two stars at a pair of grades sharing a line. Both grades still occur on that one line.
* **Through 54 erasures there is an exact test for every pattern.** All labels obey the original equations iff the erasures contain no nonempty syndrome of a flip of at most three labels, where “obey” here means forced in every representation. Even when this test fails, the surviving operators generate an algebra **containing** the full real 16 by 16 matrix factor, or its complexification over ℂ. Thus the least local dimension for perfect play remains exactly 16 throughout. We do not assert that 54 is a sharp threshold for retaining that factor.

These are exact operator claims, separate from the 16 lost entries of a one-turn classical optimum in §30.1. Our finite checks use [the chart](bank.py) and verify the input against [the native bridge](bridge.json).

## 1. Signs and local deduction

Write H for the hidden masks. A line ℓ={x,y,x+y} in H carries the sign σ(ℓ)=(−1)^η(x,y). The constraint is that the three self-adjoint involutions commute and XₓXᵧ=σ(ℓ)X_(x+y). Equality alone implies commutation by taking adjoints. [Integration 30.2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e37c88049b6289e2d25350993ea6556d6049fd6f/new/integration/report-30/02-algebra.md) proves that consistent perfect answers give this presentation on the reduced supports, and that its complete algebra is M₁₆(ℝ) or M₁₆(ℂ). The consistency step uses only surviving questions. In particular it needs no prior assignment of a label on which the game never tests the player.

Consider four lines on six distinct grades

    {x,y,z},  {u,v,z},  {x,u,t},  {y,v,t}.

These are Pasch configurations. Here t=x+u=y+v. Their four signs multiply to +1, by cancellation in the chart representation. From the last three equations,

    XₓXᵧ = σ₃σ₄ (XᵤXₜ)(XₜXᵥ) = σ₃σ₄σ₂ X_z = σ₁ X_z.

This argument uses adjacent involution cancellation and never commutes unrelated operators. Relabeling proves any three imply the fourth. There are 1,200 such configurations and each line occurs in eight. The enumeration pairs lines sharing z, tries both matchings of their remaining grades, and keeps the two completing lines if they exist. It tests all four signs in every configuration.

Starting from erased lines, restore any sole unknown in such a check and repeat. If this process fails to finish, the residual set is a **stopping set**, meaning that no check contains exactly one of its members. Each nonempty stopping set certifies a limit of this deduction procedure. For the size range below it also contains a direct obstruction to the operator statement.

## 2. When the labels are forced

Let Sₓ denote the star of lines through x. For a set U of flipped labels, its syndrome is the symmetric difference of their stars. If all its members are erased and the syndrome is nonempty, use the chart operators with precisely these signs reversed. All surviving products and commutations still hold, and an erased product is wrong. This also gives a perfect surviving strategy on the standard entangled pair. More generally the syndrome of any flip has even intersection with every Pasch check.

The replay proves that **every nonempty stopping set of size ≤54 contains a nonempty syndrome of one, two or three labels**. Section 4 gives the exhaustive proof procedure. If the original erasure pattern contains no such syndrome, peeling must therefore finish. This proves both directions, even though the positive direction concerns arbitrary operator representations.

Each star has size 18. Distinct stars share at most one line. A two-label syndrome has size 34 or 36. A three-label syndrome has size at least 54−2·3=48, since each pair overlap can save at most two incidences. This proves the two sharp thresholds and classifies the first failures. In particular the second obstruction is genuine even with complete grade coverage. The 34-line example removes the 17 other lines through each of two grades on the chosen common line. Every other grade loses at most two lines.

## 3. A forced matrix factor even after labels fail

First restore lines by Pasch cancellation. If a residual set remains, remove a grade lying on at least 16 of those lines and discard **all** its incidences, keeping its old operator outside the argument. Such a grade exists by §2, since each flipped label can lose at most two of its 18 occurrences in a syndrome of at most three flips. In the restricted alphabet retain only lines avoiding the removed grade and only checks whose four lines are retained. Repeat the same procedure. The finite assertions needed for these steps are

| Removed labels | Maximum residual size | Every nonempty stop contains |
|---:|---:|---|
| 0 | 54 | a syndrome as above |
| 1 | 38 | a grade on at least 16 residual lines |
| 2 | 22 | a grade on at least 16 residual lines |
| 3 | 6 | no nonempty stop exists |

Each grade removal decreases the residual count by at least 16. Thus we obtain **all** equations on at least 97 grades. The retained operators were genuinely queried, since a globally unqueried grade has at least 15 incident lines after three other removals and no equation involving it could be the first to be restored. Equivalently, every restoring Pasch uses each of its six grades twice.

Now insert the removed grades in reverse order, constructing virtual operators entirely from the retained ones. To insert z, at most two other grades are still absent. For each ordered pair (x,x+z) of retained grades form

    Yₓ = σ({x,x+z,z}) Xₓ X_(x+z).

Connect x and u if t=x+u is a retained hidden grade. The known equations on {x,u,t} and {x+z,u+z,t} imply Yₓ=Yᵤ by the same cancellation as in §1, without invoking either equation involving z. The graph of ordered pairs is connected even with any two other absent labels. The replay checks this for 1+99+4,851 choices at a fixed z by transitivity. The maximum distance from the first ordered pair in these searches is four. In particular equality with the reversed pair gives Yₓ=Yₓ*, and this unitary is an involution. Assign it to z. All newly required lines hold, by definition and self-adjointness.

At the end the virtual family satisfies the full presentation in the algebra generated by the surviving measured operators. A unital representation of the simple full matrix algebra is injective on any nonzero support. This yields the stated factor and dimension bound. The original model attains it. On each support the virtual family is an amplification of the usual representation. No claim is made that a discarded operator necessarily equals its reconstruction. This distinction is essential in the 34-line counterexample.

## 4. Exhaustive finite proof

[erasure.py](erasure.py) constructs the two cells from the eight original profiles, forms H by adding one charged grade from each cell, compares all lines with the native certificate and emits the signs. [erasure.cpp](erasure.cpp) builds the checks. To normalize the root, view each charged cell label as an edge of the five singular points in that cell. A line matches the three edges of one triangle with the three edges of another. Independent permutations of the two five-sets are transitive on lines and on grades. The root normalization only concerns incidences and flip syndromes. It needs no invariance of the chosen sign section.

Given any nonempty target stop of size at most the cap, map one of its lines to the first line. For restricted alphabets enumerate all subsets of the remaining 97 grades of the required size as the absent labels. Disable every check touching an absent grade. Start with the root selected. Whenever a check contains one selected line, any target continuation must contain at least one of the still available lines of that check. Branch on the first such line in the target, excluding earlier candidates for the later branches. If none remains, prune. Greedily pack pending checks whose available candidate sets are pairwise disjoint. Each needs a distinct additional selection, so prune when the required total exceeds the cap.

When there are no pending checks, test the desired property of the selected subset and stop that branch. **It is unnecessary to enumerate larger supersets** because containing a specified syndrome or containing 16 lines at a grade is inherited by every superset. For the initial alphabet test the star XORs of all subsets of up to three grades among those with at least 16 selected incidences. The overlap bound in §2 proves this filter loses no witness. In the restricted cases check just the degree condition. This proves coverage of every possible target stop, including ones not visited as terminal selections.

The [exact log](erasure.log) records 5,968,016 search nodes for the unrestricted alphabet and 5,934,524, 2,130,012 and 151,976 for one, two and three absent labels. The smaller cap 17 alone takes 112 nodes with no terminal stop. These are fixed-bank counts, not a polynomial-time claim for variable hypergraphs. For a given pattern the deduction uses a queue of checks with counters, linear in the size of the line-check incidence list for one peeling pass.

Run from this directory with assertions enabled and a C++17 compiler. The optional cap 17 tests just the arbitrary-label guarantee. Omit the argument for the entire result.

```sh
work=$(mktemp -d)
c++ -std=c++17 -O3 erasure.cpp -o "$work/erasure"
python3 -B erasure.py | "$work/erasure" 17
python3 -B erasure.py | "$work/erasure"
```

The setting is perfect play on surviving incidences. Erasing a question is different from allowing a wrong answer, assigning a small average error, or changing which occurrence label is supplied. None of those alternatives is covered by the thresholds.
