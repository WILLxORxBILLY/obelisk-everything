# Multiplicity audit

Run from the reduction directory with `source env.sh`, then `python3 -B MuNative.py --saved` to validate requests and recompute the combinatorics against saved responses. Omit the flag for a fresh double run of each engine request. Core's second request includes the expected digest. The [receipt table](native.tsv) distinguishes native Core digests from whole-file SHA-256. The first nine entries replay prior comparison, exact operator, charge, recovery, finite model and composition controls. They use an external complementary probe only as a control. [Combinatorial results](results.json) are Python checks independent of the engines.

Let V be binary symplectic of dimension six, ordered X₁,Z₁,X₂,Z₂,X₃,Z₃ from the low bit. Set U = V × F₂ᵏ with Ω pulled back. Every positive pair has a unique exact third given by XOR. The projected positive triangles and triangles restricted to the named lifts are the same in all models. The complete unlabelled structures on U have different sizes and are distinguishable if the carrier is exposed. A row equivalence class has 2ᵏ points. At the fixed visible mask 1, the target is the actual full point. Core finite and local recovery check the minimum k binary auxiliary outputs, attained by reading the k hidden coordinates. These coordinates are supplied candidate probes.

| k | points | unordered positive triangles | mates | rank of named span |
|---|---:|---:|---:|---:|
| 0 | 64 | 336 | 0 | 6 |
| 1 | 128 | 1344 | 1 | 7 |
| 2 | 256 | 5376 | 3 | 7 |
| 3 | 512 | 21504 | 7 | 7 |

For k > 0 the named lift is x ↦ (x,1+Σ XᵢZᵢ,0,…). Hence only the first two carriers are spanned by their named generators. Binary elimination on one variable per nonzero charge and one equation per positive triangle gives presentation dimensions 2,5,7,9,11,13 in ranks 2 through 12 by twos. The d = 12 run processes all 1,397,760 equations with rank 4,082. A spanning realization in that regime can have at most one hidden dimension. The finite check is corroboration, not a proof for untested ranks.

At k = 2, the six permutations of nonzero hidden vectors extend to linear incidence symmetries fixing (1,0), transitive on its three mates. No mate is singled out in the unmarked structure. The named lifts are **not** required to be preserved by this stabilizer. Naming which of the three mates was intended costs two supplied bits. Identifying the model among four displayed possibilities costs two bits. Identifying just the singleton versus doubled spanning alternatives costs one bit. The composition controls use XOR on the hidden two-dimensional space with a constant versus a faithful readout. They do not assume that the constant readout exposes any particular hidden coordinate.

Finally, outside the binary additive regime, replace each visible point by n labels in ℤ/n and each positive triangle by all triples of labels summing to zero. Every positive pair still determines a unique third in the enlarged relation, and all-zero lifts carry exactly the original incidence. The checks include n=3,5. The odd examples assert no global XOR law.
