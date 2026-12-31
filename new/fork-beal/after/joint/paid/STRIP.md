# A rigid first stage for a quadratic and an odd answer

[Report 19](../REPORT.md) · [Main cost proof](README.md) · [Prefix enumeration](screens.cpp) · [Finishing test](check.py) · [Log](check.log)

**Theorem.** On all six input bits, let H be quadratic with nonsingular polar form and f have odd support. A circuit with five products produces both iff there is a basis of six linear forms $a_i$ such that

1. $H$ is the sum of $a_1a_2,a_3a_4,a_5a_6$ up to an affine correction, and
2. with W the span of those three products and all affine wires, there exist $a,u,v\in W$ with $f\in W+aW+auv$.

This is an exact small-dimensional theorem with a finite enumeration in the proof. It makes no general claim in larger dimension. The affine correction may include a constant. The upper implication prints the three parallel products and then $uv$ and $a(b+uv)$ for a suitable $b\in W$.

## 1. The maximum degree forces the quadratic to appear early

A k-product DAG has degree at most $k+1$ by reverse substitution. The sum of a Boolean truth table modulo two is the coefficient on the full monomial, by checking monomials. Therefore f must use gate five, and H cannot use that gate since all earlier wires have even weight. Let j be the first gate after which H is available. The six raw directions entering the first j gates must span the dual. Otherwise some nonzero translation leaves every product fixed and makes the derivative of H constant, impossible for a nonsingular polar form. In particular $j=3$ or $4$.

If $j=4$, every wire up to gate four has degree at most four. Indeed gate four is H plus a sum of earlier wires. Hence its product with any affine wire has even support. To make f at the last gate, at least two of the first four product wires must have an odd-weight pointwise product. Expanding the two last factors proves this necessary condition even with arbitrary linear offsets. This test is invariant under changes of generating wires modulo affine terms.

## 2. Check only normalized prefixes

Use the [normalizations of section 3](README.md#3-exhaustive-exclusions-and-the-price-of-the-split) of the main cost proof. No particular spelling of H is fixed at this stage. For $j=3$ test the full-raw-rank prefixes that reach six raw directions at the third gate. The four-gate recursion visits every such prefix. For $j=4$ consider every normalized four-gate prefix with six raw directions. In each case enumerate all output sums with the last gate present, ignoring affine offsets. The Möbius transform strips affine terms from truth tables. Keep an output if quadratic and all Walsh magnitudes are 8. Indeed the square of each character sum expands by displacements d. The inner sum over x vanishes unless the derivative in direction d is constant. For a nonsingular polar form only zero contributes, giving 64. Then apply the odd-product necessity above for $j=4$.

For every survivor, list every sum of the j gate wires whose nonlinear part is that of a single product of linear forms. This uses all 651 two-dimensional subspaces of the six-dimensional dual, since replacing a basis of a binary plane changes its product at most by an affine term. Test that **three** of these sums XOR to the candidate gate mask of H. The code `rank_test` asserts this for each survivor, including duplicate normalized representations.

| Last gate of H | Quadratic candidates | After necessary tests | Without three such products |
|---|---:|---:|---:|
| 3 | 1 | 1 | 0 |
| 4 | 16,545 | 2,560 | 0 |

The identified products lie within the original prefix span after adjoining affine wires. Their six directions must be independent by the derivative argument. Consequently these are three independent new wires modulo affine inputs. Compute them first. If j is four, at most one direction of the old span is still missing. Take the first original gate outside the new span. Both factors lie in it, so this gate recovers the entire old span at cost one. This justifies the reordering even for a nested circuit.

## 3. Finish exactly

Two parallel products of W cannot give degree six. In a nested pair write the new wire as $uv$. In the last product remove a second occurrence of $uv$ by XORing one factor into the other, adding back a term in $W+\langle uv\rangle$. Absorb any remaining output copy of $uv$ by complementing a. This proves the stated condition. For each a and u it is a linear span test modulo $W+aW$. The [C++ code](screens.cpp) includes both constants on a. Offsets of u and v contribute only to $aW$.

**Application to entry 1.** The first bit is precisely entry 17. The second bit has weight 17. Of the 651 possible homogeneous quadratic parts of single products, take each pair and look up the third completing H. Keep the increasing triples. [`three_parallel`](check.py) finds 1,120, all on the actual axes, without quotienting out possible symmetries of f. None has a two-gate finish. The [six-product program](circuits.json) therefore has minimum cost. This conclusion allows any injective spelling of the three labels because affine decoding is possible on three distinct binary words.
