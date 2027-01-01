# Minimal nonfree signed lift on the actual 120-grade charged bank
A sharp follow-through on the [nonfree master orbit extension](NONFREE-SIGNED-ORBIT-20270102.md), using the same historical grade geometry. This is an exact finite algebraic realization and price in a declared signed extension class, not a native physical implementation or proof that a new internal degree of freedom can be created from bare primitives.

## Theorem

For the historical rank-eight q=1 grade bank of 120 cases, two commuting grade transvections a=1,c=7, and comparison read b=2, suppose a quantum representation must implement both involutions as unitaries transporting the grade fibres and satisfying U_a U_c=−U_c U_a. Each actual grade must be represented by a nonzero, mutually orthogonal source fibre (no zero-size case). Fibre dimensions are allowed to vary. On this contract:

1. The minimal uncompressed common carrier dimension is 152, not 240 from uniformly doubling all 120 grades.
2. When only the sharp future-colour observations and both sharp command spectral observations of Master Unification I are required (not every individual source grade measurement), the minimum exact reusable compressed dimension is 12. This optimum is attained by the same 152-dimensional source construction. Its observable algebra is six copies of M₂, dimension 24, and the generation ratio Q=1/3.
3. The unsigned one-dimensional-grade baseline is dimension 120 before compression and 10 after compression. The globally anticommuting projective version cannot exist on that baseline. The extra carrier that is mathematically necessary is localized to the 32 silent fixed cases.

## Construction and lower bounds

Recall that the eight record profiles indexed by (h_a,h_c,f) have counts 00, f0:20; 00, f1:12; 10 and 01, either f:16; 11, either f:12. Here h_a and h_c are the respective hit bits and f=B(b,x). Both hit bits are invariant under both commuting transvections. All four future answers are f+k_a h_a+k_c h_c.

The actual source group orbits split into:
- 32 singleton cases (h=00): both commands stay inside the grade fibre. Two anticommuting involutions on that fibre force dimension at least two. Give each singleton its own two-dimensional fibre, with Pauli X and Z as the two actions. No superposition between different grades is presumed in this construction.
- 16 pairs with h=10: the a command interchanges the grades, c is silent. On each pair order the two grade basis vectors by f, set U_a=X, U_c=Z. X interchanges f; Z fixes both grade rays with opposite signs.
- 16 pairs with h=01: same idea with U_a=Z, U_c=X. Again order by f.
- Six four-point orbits with h=11: choose a grade representative x0, write x=T_a^u T_c^v x0, and let U_a flip u, U_c flip v multiplied by (−1)^u. Both square to identity, and they anticommute as required. Each actual grade here has one dimension.

The direct sum realizes the prescribed grade permutations, both square laws, and anticommutation on the entire bank. It has 2·32+32+32+24=152 dimensions. No other grade-preserving representation can have fewer: the 32 jointly silent grades need their own even-dimensional anticommuting representation and each other grade needs at least one dimension. Nothing in the claim forces these Pauli matrices to be native acts or proves how to install the fibre.

Now apply the exact nonfree orbit law.

| profile type | orbit count | stabilizer | present irreps per orbit | block sizes × multiplicities |
|---|---:|---|---|---|
| 00, f0 | 1 | full twisted F₂² | unique dimension-2 irrep | 2×20 |
| 00, f1 | 1 | full twisted F₂² | unique dimension-2 irrep | 2×12 |
| 10 | 1 | silent c, order 2 | one | 2×16 |
| 01 | 1 | silent a, order 2 | one | 2×16 |
| 11 | 1 | diagonal command, order 2 | both signs | 2×6, 2×6 |

Hence D=12, dim_C A=24, max ratio Q=2/6=1/3.

The same lower bound holds for any allowed source fibre extension: each 00 fixed profile must support the two-dimensional twisted irrep, each 10/01 exchange orbit requires at least one size-two block, and the 11 profile stabilizer exchanges distinct orthogonal source fibres within the profile. Its normalized order-two unitary has both eigenspaces nonzero (indeed equally dimensional on each exchanged pair), hence requires two blocks of size two. These lower bounds are on separate central profile orbits and therefore sum. The construction attains all of them.

## Why this result connects the larger board

The original native charge geometry determines the two hit bits and precisely the 32 silent fixed cases. The original continuation algorithm defines the record profile. The master theorem's joint projective quantum memory distinguishes actual stabilizer representation support rather than just the number of classes. The present construction explicitly supplies the smallest missing internal representation, only where grade action is silent, and quantifies its physical-source versus reusable record costs separately. This is a concrete composition of charge/otherness, source continuity, signed logic, closure, and quantum memory. It also supplies a resource control for algorithm/compiler comparisons: uniformly giving every grade a qubit overpays source dimension by 88 in this exact model and yields a larger compressed carrier (16 instead of 12).

The physically meaningful question is now sharper: can the two-dimensional fixed-grade constituent be realized **with Obelisk's actual relational charge and reversible contact operations**, and can its sign be transported across actual source changes? The cost theorem does not answer this enactment question. The old critical binary exponential does not imply that extra constituent; here it is forced by the added anticommuting sharp-command contract. The contract may fail to be admissible on a physical bank. A proof or countermodel deriving that contract from the primitives is the next foundational step.

No priority claim. No new Lean or .obl execution is asserted. The construction is directly checkable by signed permutation matrices and exact native grade incidence.
