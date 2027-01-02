# Charging the covariance tests reverses the preference

The [incoming relation frontier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/382bcc30d4cfe39bc5a1f37ce9d47613b0e2170b/new/joint-acquisition-frontier/COVARIANT-RELATION-PARETO-20270102.md) deliberately prices only sharp **translation** tests. Its covariance operations permute the allowed support pairs. What if the same carrier must also supply the sharp spectra of the eight implementing permutations?

**Contract.** Keep the rank-eight form and all nonzero differences. A relation E is a set of unordered pairs of distinct binary vectors, covering every nonzero difference, closed under all eight historical transvections. Supply one basis ket |v,w⟩ for every ordered incidence of a retained pair {v,w}, giving 2|E| dimensions. The first endpoint labels the translation character. The translation by t multiplies it by (−1)^B(v,t). Each basis transvection sends both endpoints through that transvection without added phases. Externally chosen words, arbitrary density matrices, one terminal sharp generator observation after any word, all flag dimensions charged. No individual incidence read is required.

**Theorem.** On the three previous frontier choices the exact charged dimensions are as follows.

| Retained pairs | Sharp translations | Including sharp covariance |
|---:|---:|---:|
| 255 | 256 | **425** |
| 3,900 | 121 | **7,680** |
| 7,140 | 120 | **10,920** |

The aligned star {0,v} for all v≠0 uniquely minimizes the enlarged cost over **every** admissible E. For each of these three relations a permanent discarded tag depending only on the unordered pair can distinguish at most **two** classes without spoiling this service. The difference charge attains two.

**Proof.** The [sharp compression lemma](../../../THEOREM.md#12-the-extra-quantum-demand) reduces exact dimension to the sum of sizes of the distinct simple blocks of the generated algebra. Translation spectra generate the projections onto the first endpoint v, by nondegeneracy. The transvections permute these projections. Each orbit of first endpoints contributes its size times the sum of degrees of the distinct irreducibles on the partner space at one representative v. Indeed the corner there consists exactly of the span of the permutations by elements fixing v. Transport to the other endpoints gives matrix amplification by the orbit size. This is the [nonfree corner proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2e13bbae8a4dca61071bed2c8a272fa14531ba5/new/joint-acquisition-frontier/NONFREE-SIGNED-ORBIT-20270102.md) with translations diagonalized.

[Exact enumeration](spectrum.py) generates each endpoint orbit with a transporter W_x taking v to x. The permutations W_{g x}^{−1} g W_x generate the full stabilizer by telescoping along any closed word. They split each partner space into one or two transitive sets. On a transitive set S the commutant dimension equals the orbit count on S×S, since commuting matrices are constant on simultaneous orbits. It is also the sum of squares of irreducible multiplicities. In every displayed case this count is at most four. Since the trivial multiplicity is one, no constituent can be repeated on a single transitive set.

For two sets S,T the number of orbits on S×T is likewise the intertwiner dimension and hence the number of shared constituents. It is either one or two here. In the former case only one trivial dimension is duplicated. In the latter, the invariant matrix B(x,y) on S×T has nonzero row sums and is nonconstant, so it acts nontrivially on both shared constituents. Its exact rational rank gives their total dimension, by irreducibility over the complex numbers. Subtract this rank once.

The [complete corner counts](sharp.log) give 170+120+135 for the star, 120+120·(64−1) for the intermediate relation and 120·(119−28) for the full charge-one relation. The rank subtracted at the star centre is 85.

For global minimality, an admissible relation other than the star includes a non-star pair orbit. Every such orbit has at least 3,360 members by [the finite partition](check.py). Choose a transitive orbit of *ordered* incidences above it. Its size p is at least 3,360 by projection. The orbit of its first endpoint has size n at least 120 because no endpoint is zero. There are p/n partners at each endpoint, transitive under the stabilizer. A transitive permutation module is cyclic, hence a quotient of the regular representation. Each multiplicity is at most the degree. Thus p/n is at most the sum of squared distinct degrees, bounded by the square of their sum. This one incidence orbit alone costs at least √(np) ≥ √(120·3360) > 425. Additional incidences cannot delete a constituent.

Finally a tag that differs on one transvection edge destroys the corresponding spectral interference, by the [two-input test](../SILENCE.md). A tag constant on every edge preserves the whole algebra, whose entries never join distinct orbits. On unordered pairs each of the three relations consists of exactly two orbits, one per difference charge. A tag that names the selected candidate within a direction would therefore fail whenever it varies there. The result charges a specified representation and readout. It gives no F18 implementation of those spectra, automatic occurrence, or physical time bound. ∎
