# Exactly which first products preserve optimality?

[Question at 9dff1df1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dff1df1ab758f7c2b6c8bfb2c9f16c28e07a55c/new/joint-acquisition-frontier/PRESENTATION-INVARIANT-DISCOVERY-20270101.md) · [Build](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L8250-L8261) · [Lean lemma](Restriction.lean) · [axioms](Restriction.log)

## The single-grant formula

On a full binary cube let all raw affine functions be free. For a quadratic answer q with alternating polar B and a single previously acquired quadratic p with polar P, the exact number of **further** products is

    min(rank B, rank(B + P)) / 2.

For the upper bound compute whichever of q and q+p has smaller polar rank. A change of basis splits an alternating form of rank 2r into r hyperbolic pairs and a radical. XOR the r products, correct the affine discrepancy and, if needed, add p.

For the lower bound fix any base point. After k subsequent products there is a fibre through that point cut by at most k raw affine equations on which every available wire is affine plus a constant coefficient times p. Indeed, suppose the next factors agree with u and v of this kind on the current fibre. If either has no p term, fix that affine factor. If both contain p, fix their affine difference u+v. When the difference is zero, the product is u. When it is one, the product is zero. Each cut keeps the base point. Free XOR preserves the invariant.

Thus on one common subspace of codimension at most k either q or q+p is affine. For a form of rank 2r on n dimensions, a totally isotropic space has dimension at most n−r, by passing to the quotient by the radical. This proves the lower bound even for arbitrary cascades and arbitrary uses of the grant.

Lean 4.15.0 checks the common-fibre statement for arbitrary case types, grants, target lists and the original Build recursion. The rank corollary uses ordinary alternating-form linear algebra, given here as a mathematical proof. The lemma does not assume several nonlinear grants behave like one.

## Exact orbit policy

Take n=2m and B nonsingular. A productive first product has independent linear parts a,b, with P=abᵀ+baᵀ in column convention. Modulo free affine corrections the product is exactly the dual plane U=span(a,b). Define the dual pairing by aᵀB⁻¹b.

Every vector in the kernel of B+P belongs to span(B⁻¹a,B⁻¹b). On these two independent vectors B+P takes the values (1+aᵀB⁻¹b)a and (1+aᵀB⁻¹b)b. Consequently the kernel has dimension two when the pairing is one, zero when it is zero. Including the first purchase the prices are exactly m and m+1, respectively. This excludes **all** isotropic first planes from optimal programs.

Return the whole set of nondegenerate dual planes, equivalently the implicit predicate that their pairing equals one. This is exactly the optimal first-choice set. It transports under every change of coordinates with the form, and is a single orbit of the symplectic group by basis extension. After picking a plane, recurse on its orthogonal complement. This constructs an optimal continuation without claiming all optimal circuit syntaxes have that shape.

## Sharp information statements

For an instance I with symmetry group G, a concrete choice c and an anchor s, an equivariant selector on the orbit of s taking s to c exists exactly when Stab(s) is contained in Stab(c). Necessity follows by applying the selector to each fixed point. Sufficiency follows because g·s ↦ g·c is then well defined. The minimum size of a transitive anchor alphabet is therefore the index of Stab(c), attained by the choice orbit itself. For a union of eligible orbits use the smallest eligible index. Fixed external bits on which G acts trivially cannot break any nontrivial orbit.

With M=2^(2m) the optimal orbit has N=(M−1)M/12 members. There are M−1 nonzero first vectors, M/2 partners and six ordered bases per plane. For m≥2 no deterministic equivariant point exists. The minimum fixed-width, transported label costs ceil(log₂ N) bits, attained by indexing the planes in a supplied frame and transporting the codebook. At m=2,3,4 this is 5,9,13 bits for 20,336,5440 choices. For m=1 the unique plane costs zero. An invariant law on this single orbit must be uniform, hence has entropy log₂ N. These bounds concern affine-equivalence classes. An arbitrary deterministic pivot in fixed coordinates needs no message but consumes the frame. They are not wall-time bounds.

For a complete ordered orthogonal decomposition the corresponding index is the product of N(j) over j=1 through m. The unordered index divides this by m! because exchanging the mutually orthogonal planes preserves the task. A literal ordered pair of linear factors has six representations per plane. Additional syntax or sign conventions change the task.

## Replay

With the compiled Chain dependency from the [verified build](../discovery-archive/README.md), from this directory run

```bash
tmp=$(mktemp -d)
export LEAN_PATH="$tmp:$build"
lean --root=../force-discovery -o "$tmp/Exchange.olean" ../force-discovery/Exchange.lean
lean Restriction.lean | diff -u Restriction.log -
```

Checked against the existing compiled dependency. Exit 0, no sorry. The proof uses the archived single-grant split and the standard propext, Classical.choice and Quot.sound axioms.
