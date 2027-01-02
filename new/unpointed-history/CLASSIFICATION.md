# The sharp symmetry condition and the two exceptional dynamics

The translation proof uses many symmetric pairs. In fact, for a finite independent port basis the exact threshold is **transitivity**. This proof also rules out nonlinear exceptions.

Let V be a finite nondegenerate alternating binary space with a distinguished basis of n ports. Let G be any group of permutations of that basis preserving comparison. Consider total responses on all nonzero profiles satisfying the local one-turn and positive-contact tests of [the study](README.md), now equivariant under G. Extend each response by F(0)=0. No time data occur.

**The following are equivalent.**

1. G is transitive on the ports.
2. Every compatible response is identity or the single turn at the sum c of all ports.

Transitivity in particular makes the row sums of the port matrix identical, hence one by nonsingularity. In the absence of transitivity, summing the ports of one proper orbit gives another fixed nonzero vector a. The turn at a passes every test and differs from both listed maps. The main work is sufficiency.

## Why even one-sided preservation gives a linear isometry

Call a maximal totally silent linear subspace a Lagrangian. Its dimension is n/2, by extending an isotropic basis to a symplectic basis. Any set of pairwise silent labels spans a silent space. Under a positive-preserving map, the preimage of each punctured Lagrangian is pairwise silent. Hence its size is at most 2^(n/2)−1. The average size is exactly that bound. Indeed each nonzero image is in the same number of Lagrangians, by transitivity of all linear isometries on nonzero vectors. This incidence count in the target uses no assumption about the symmetry group of the response. Every preimage is therefore a full punctured Lagrangian.

The intersection of all Lagrangians containing y≠0 is its line. A vector meeting y is excluded already. For any other vector z independent of y and silent to it, take w silent to y and meeting z by separation, then extend y,w to a Lagrangian. Consequently the fibre at y, together with zero, is a linear subspace by intersection of preimages.

If distinct x,z had the same image y, then x,z,x+z all have image y. Each must equal y or meet y by the one-step test. None can equal y, since these three are pairwise silent. But three such comparisons cannot all be one by bilinearity. Thus F is injective, hence bijective. Permuting a finite edge set into itself preserves every edge and nonedge in both directions. Testing F(x+z) and F(x)+F(z) against every image gives equality by separation.

This argument also eliminates independently varying local menus: if every combination of choices preserves positive comparisons, every choice is a bijection. Two bijections on a finite set cannot differ at just one input. Thus the menus must be singletons. Correlated choices across inputs are a different model.

## Complete classification before imposing symmetry

Set D=I+F, K=ker D and U=im D. Then U=K-perpendicular by isometry and dimension. Every vector outside K satisfies B(x,Fx)=1 by the local test. The function q(x)=B(x,Fx) is quadratic and constant on cosets of K (the cross terms with a fixed vector cancel). On the quotient it is one at every nonzero vector. This forces dimension at most two. Otherwise three independent vectors and their seven nonzero combinations have odd sum of q-values, whereas any polynomial of degree at most two has even sum over a binary three-space.

* Rank zero gives identity.
* Rank one gives T_a, since Dx is either zero or a and it is nonzero just when B(a,x)=1.
* Rank two gives a rotation of order three on a hot plane U and identity on its perpendicular. Indeed the polarization of q is B(Dx,Dy). On a binary two-space with q one off zero, this form is nondegenerate. Thus U is a hot plane, V=U ⊕ K, and F cycles its three nonzero vectors. Both rotations pass the local test. The actor varies by input.

In particular the rank-two exception is real. A proof assuming one common actor at the start would miss it.

## Transitivity excludes the plane

For an equivariant rotation, G acts on U through the centralizer of a three-cycle, a subgroup of the cyclic group of order three. Its kernel H is normal of index one or three. Transitivity makes the H-orbits on the ports equal-sized and permuted transitively by G/H. There are one or three such orbits. Their sizes are even because n is even. Every H-fixed mask is a sum of H-orbit indicators, and all these indicators are mutually silent. For two orbits the row sum against the second is constant on the first, hence sums to zero over its even cardinality. This contradicts the hot plane U being fixed pointwise by H. A rank-one actor must be G-fixed, so it can only be c. This proves the equivalence.

## Boundary-free consequence

For any number of compatible responses, even if the selection between identity and T_c varies arbitrarily, only the parity of effective updates survives on a given odd input. Each effective update is forced to use the same actor. Requiring a fresh actor for every effective move permits at most one such move. That restriction does not require any move. Permitting repetitions gives a two-sided model with no first step. The primitive semantics do not stipulate that physical transitions must define total contact-preserving counterfactual maps on this whole bank.

[Independent rank-four search](classification.py) exhausts local domains with positive-only pair pruning before comparing against the three classes. The [ledger](data/rank4.json) gives one identity, 15 turns and 40 rotations. In rank n with N=2^n profiles, there are N−1 turns and (N−1)N/6 rotations: each of (N−1)N/2 ordered hot pairs specifies a hot plane six times and each plane has two orientations. The search bound before pruning is (1+N/2)^(N−1). This count does not suggest that a physical mechanism samples a map uniformly.

[Rotations.obl](data/Rotations.obl) checks the two-turn description of each rank-four rotation on every probe and tests its locally varying actor. The positive-only enumeration is separate from the interpreter's role in certifying the examples.
