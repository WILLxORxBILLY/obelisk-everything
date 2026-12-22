# Why 4, 15, 45 and 12 belong to one calculation

Use the symbols of [the preceding derivation](Duality.md). Tests remain individually named. A test records its binary deviation from the nominal sign. The target is the relative calibration modulo A.

| Retained tests | Number | Independent bits | Minimum report distance | Any known erasures | Any unknown errors |
|---|---:|---:|---:|---:|---:|
| T, elementary | 28 | 21 | 4 | 3 | 1 |
| C, commuting | 105 | 21 | 15 | 14 | 7 |
| Q, every zero-sum quartet | 315 | 21 | 45 | 44 | 22 |

The same 21 bits are determined by each intact record. A system retaining a basis of only 21 independent tests still determines them all, but any single erased basis test destroys completeness. Independence is a property of equations. Resistance to erasure depends on *which dependent equations are kept*.

## Derive the distances by averaging

Fix a non-affine parent flip f. At a fixed origin enumerate the totally singular three-spaces by spanning triples. Thirty survive, forming 120 unordered complementary pairs. For each pair the elementary tests are the stars in its own splitting. Each of the 105 commuting quartets occurs in 32 such families, verified by [finite incidence counting](average.py). The elementary proof applies in each split. Its output counts deviations from the nominal sign of that split. A quartet's deviation is still the same four-bit sum of f.

$$32 w_C(f)=\sum_{\text{splits}}w_T(f)\ge120\cdot4,\qquad w_C(f)\ge15.$$

Now change the origin to each of the 36 unmarked points o. The map $x\mapsto x+(1+B(x,o))o$ preserves N and affine dependencies. In fact its square is the identity, its linear part preserves B, and it sends o to zero. Thus affineness of f is unaffected. The 105 commuting quartets at each origin are the inverse image of C. Each member of Q occurs 12 times, giving

$$12 w_Q(f)=\sum_o w_{C_o}(f)\ge36\cdot15,\qquad w_Q(f)\ge45.$$

Flipping just one parent achieves all three lower bounds, by the counts through that point. In general the minimum distance d protects any d−1 known erasures by ruling out two completions, and corrects up to $\lfloor(d-1)/2\rfloor$ unknown errors by disjointness of the corresponding balls. Erase the support of a minimum difference or split its support between rival answers to prove sharpness. The [independent census](damage.log) checks all $2^{21}-1$ nonzero differences per family. There are only 28 minimum differences in each larger family.

These are bounds on *reports*. Removing one physical participant can simultaneously erase every report containing it. With that loss its own free sign is invisible. A self-repair process restricted to a specified subsystem of admissible signs or further physical comparisons faces another problem.

## A second duality with the eleven-factor return

Forget the split, allow arbitrary signed ordered products, and forbid use of the target d. For a candidate word mark the odd-occurrence support S **including d once**. Every constant and linear sign convention must cancel, so S has even size and XOR zero. At a known origin the change of multiplication between splits is an alternating form $D=\beta'+\beta$. Construct $h(x)=\sum_{i<j}D(e_i,e_j)x_i x_j$. By expanding h on the XOR of the word, the variation of the crossing exponent equals the sum of h on S. Thus S must annihilate the constant, linear and split-change rows.

Binary elimination on these rows gives exactly A as the space of admissible parity supports. The equality is tested as equality of sets in [average.py](average.py), not just matching dimensions. Each nonconstant linear character on the 28 parents has weight 12 or 16. To see this, write the indicator of N as $(1-(-1)^{u\cdot v})/2$. The nonconstant character sums to zero over all 64 points. Its product with the quadratic character sums to $\pm8$ by summing over v first, selecting a single u. Thus its sum on N is $\pm4$. The other possibilities are the zero and constant-one words.

**The sign patterns invisible to every elementary check are exactly the parity supports that cancel the uncertainty in the split.** This is a statement about cancellation. A successful word must also have the correct nominal sign. Since d is present, at least 12 support positions are needed, hence at least 11 inputs. In the same model, 12 is the minimum number of parent signs that can be changed without changing a single check.

The witness

    L11 L15 L18 L19 L13 L22 L23 L26 L25 L29 L30 = L9

has correct XOR and positive relative sign for every one of the 36 origins times 120 splits. I checked all 4,320 cases afresh. The two ways of ordering a split differ by B. At every tested origin, $\sum_{i<j} B(x_i,x_j)=q(d)+\sum_i q(x_i)=1+11=0$ in the binary field. Reversing all conventions of this kind preserves the result. The existence of this word does not license retaining a signed intermediate in a system that offers only a three-parent return.

## An executable calculation of the difference

The three supplied parents 9, 11, 13 alone determine 15 as an affine value since their XOR is 15. No T block contains these three. In this presentation all share the same second component. Every star has four different second components. Consequently there is no first elementary move. For the actual signed products, every crossing among them contributes one, so $L_9L_{11}L_{13}=-L_{15}$. Append two copies of 9, whose square is $-I$. Now the five-factor product returns the right sign. The proof of determination, the failure of direct production, and the successful word are three different calculations on one input.

[Finite verification](certify.log) · [Incidence and hidden splits](average.log) · [Native recovery cases](receipts/joins.json) · [Higher-dimensional extension](../Grand-Return-01a28995/Universal.md)
