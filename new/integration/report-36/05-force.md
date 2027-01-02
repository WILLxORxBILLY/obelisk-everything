# 36.5 · A sharp Obelisk repair on the actual coefficient register

## What is forced

**Theorem 3.** All four three-color readings leave exactly 24 pairs of unresolved addresses. Every pair changes the weighted row of the 25 by 20 proof. With the return comparisons below the shortest sufficient maximum word length is five. At that length at least four binary readings are necessary. At minimum reading count, on the declared 48-case selector coding, exactly three paid crossings are necessary and sufficient.

## What is supplied

Apply the [original algorithm §4.1](inputs/Algorithm4.1.md), using the [dictionary](inputs/Dictionary.md) and [register](inputs/spec). This is a sufficiency, representation and price experiment on the *proof*. It does not place a color sensor in the sender. The adjacent mathematics supplies the tensor addresses, weighted coefficients and finite word library. The executable layer uses existing words only.

**F12.** Cases are the 3,794 canonical matching addresses of §36.2. Each matching acts as an involution on eight ends. In order $A,B,E,Q$ keep the views obtained by deleting one color at a time. Each view has its own copy relabeling and adjoint, with the real inputs exchangeable. The two views with only one input color are an unordered pair. In the canonical code for a missing output, duplicate the other output. For a missing input, duplicate the straight message matching in its place and retain the unordered pair of these codes. This determines a triple exactly up to the stated operations since the filler is itself determined by the retained colors. The target is the signed integer coefficient $c_i$ in [the weighted row](data/proof-25-20.json). The required F14 substitution preserves this coefficient in every subsequent linear evaluation.

Admit one binary reading per fixed word of at most five colors. It asks whether *some* end returns to itself after those involutions, allowing the input colors to be exchanged. The word and the exchange convention are fixed before the case is chosen. The budget is lexicographic, first the maximum length, then the number of such readings, then the number of distinct Boolean products on the unresolved selector. On that last problem the five low-to-high bits of the pair ordinal, four probe bits and the constant one are the only inputs. They are charged separately from the logic. The pair ordinal is assigned in first-occurrence order by the original views. The target bit is one for the larger signed coefficient within a pair. We do not charge a full coefficient lookup as one Boolean operation. Its cost is outside this last problem.

## Minimum repair and proof

[Generation](force.py) gives 3,770 distinct shadow profiles. Of these 3,746 are singletons. On the remaining 24 profiles the least collision is 37 versus 41. Starting at end 3 and following $A,E,B,Q$, address 37 returns and 41 does not. Testing all starts and the exchange gives the two different Boolean readings. The [atlas](index.html#loops) allows both starting points and the word to vary.

**Strip and retest.** A word with a missing color is determined by a triple. Adjacent equal letters cancel, including at the cyclic join, since cyclic rotation conjugates the permutation. Reversal inverts it. Fixed-point existence survives all these operations. After also quotienting by input exchange there are two useful length-four representatives. Even together they separate only 17 pairs. Seven length-five representatives add six new distinct separation masks. Do not discard the duplicate word when pricing gates, as a separation mask records disagreement but omits polarity.

Exhaust all 93 subsets of up to three of the eight distinct masks. No union covers the 24 pairs. One solution in order is $ABEQ,AEBQ,ABAEQ,ABEQE$. The full register after this repair is injective, and therefore preserves every other coefficient lookup too. There are three four-word solutions before merging equal masks. The [native fixture](FourEnds.obl) restricts to the 48 necessary cases. It rejects coverage by every subset of at most three masks, checks coverage after the repair, rejects and accepts the respective derivations, and tests the compiled answers. The reversal harness negates the whole judgment list and then each entry in isolation. [Lean](Core.lean) also rejects every triple of masks by evaluating all ordered triples including repetitions, and checks the winning four.

### A sharp execution price on the residual selector

Index the four displayed readings by bits zero through three, the pair ordinal by bits four through eight, and the constant by bit nine. Write $L_a$ for parity selected by the binary mask $a$. For this winner the generated formula is
$$
 L_{230}\oplus L_5 L_2\oplus L_{228}L_{15}\oplus L_{362} L_{21}.
$$
This uses three instances of change and free other. The expression is checked against the actual signed coefficients by [native evaluation](FourEnds.obl), with the bit order above. As a separate check the inputs on restricted indices 37, 38, 45 and 47 sum to zero including the constant, but the answers sum to one over the binary field. The minimum polynomial degree is two.

**Why two products cannot do it.** For each of the three four-word solutions, work in the 48-dimensional truth space modulo the span $U$ of affine readings. The first gate may be taken to be the product $t$ of two independent homogeneous linear forms. Constants add affine terms that can be absorbed in the subsequent affine forms. Changing the basis of this two-plane changes its product only by a linear form since $u^2=u$. Thus there are at most $511\cdot510/6=43{,}435$ first products. [polynomial.py](polynomial.py) enumerates them by taking the smallest two nonzero masks in each plane.

The target is neither affine nor a first product modulo $U$. Two independent products would give two residues summing to its residue, which exact dictionary lookup excludes. For a dependent second gate, if both factors contain $t$, replace one by their sum and add the other to the output, using $ab=a(a+b)+a$. After absorbing any output occurrence of $t$ into a constant, the only remaining form modulo $U$ is
$$
                        (t+l)(m+f),\qquad l,m\in U,\quad f\in\{0,1\},
$$
where $m$ can be homogeneous. For each nonzero $m$ and each $f$, reduce the target plus $t(m+f)$ modulo $U+mU$. All 43,435 residues are nonzero for every such choice in every winning code. The zero form gives at most one product. This excludes arbitrary two-gate dependence. In particular a degree-two selector can require three crossings.

## Next irreducible reduction

An arbitrary new bit may separate every two-member fibre by definition. The lower bound above instead prices named comparisons in the admitted library. A change of record encoding or access to uncharged predicates requires a fresh gate calculation. With the installed repaired address, any deterministic continuation on the address factors through it. Quotienting again by a single coefficient can lose that property. A successful comparison on this register still leaves the question of representing the moments by a physical vector.
