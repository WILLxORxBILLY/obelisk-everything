# How many later acts can a finite boundary explain?

Take a finite consecutive block of L distinct nonzero acts. For each choose an explanation as a positive product of two earlier acts. Let k count distinct parents from before the block used in those explanations. No restriction is imposed on parent reuse. Then k≥2 and the following bound is sharp in the ambient-profile convention.

    L ≤ 3 · 2^(k−2) − k.

The first act of the block needs two outside parents. All block acts belong to the positive closure of the k parents by induction. If those parents are dependent their span has at most 2^(k−1) elements. Otherwise give them the unique quadratic refinement with value one on each as in [Sources](SOURCES.md). Every product stays at value one. There is a positive plane since the first pair is hot. On each four-element coset of this plane the XOR of the four Q values is one, by polarization. At most three are one. Remove the k distinct boundary acts to obtain the claim.

To attain equality let e,f be hot. Add k−2 independent axes uᵢ orthogonal to everything in this subspace. Use external dual probes to distinguish their profiles. The k parents are e, f and the e+uᵢ. If e+w has already been produced, combining it with f gives e+f+w. Combining this with e+uᵢ gives f+w+uᵢ, from which two more positive products with e then f give e+w+uᵢ. Therefore all three nonzero plane components can occur with every radical offset. List each fresh output once, with the parents preceding the block. Every boundary parent is necessary by span of the generated family or the strict increase of the bound. The proof uses no summed update.

[local.py](local.py) searches the native cube for five such independent profiles. The first k generate the following exact fresh block lengths.

| Parents | Later acts | Native parents and exchanges |
|---:|---:|---|
| 2 | 1 | [Cut2](data/Cut2.obl) |
| 3 | 3 | [Cut3](data/Cut3.obl) |
| 4 | 8 | [Cut4](data/Cut4.obl) |
| 5 | 19 | [Cut5](data/Cut5.obl) |

In a source-free discrete past, arbitrarily long finite blocks ending now force unboundedly many distinct crossing parents even with unlimited reuse. A cap on this number cannot support an endless source-free past. This forces the existence of some source under that cap. It does not force a globally earliest act when arbitrarily many sources could occur toward the past.
