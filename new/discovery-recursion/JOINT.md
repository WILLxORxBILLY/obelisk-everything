# Fifteen products by reusing the comparison

[Previous sixteen-product architecture](GUARD.md) · [Exact generator](joint.sh) · [New circuit](joint/guard.json) · [Native checks](joint/Guard.receipt.json)

**Allow the live chart to use the intermediate comparisons without requiring seven affine observations. The exact cost drops from sixteen to fifteen** in the stated height-bank, six-borrow and masked-output architecture. The unconditional interval is now **6 to 15**. The output covers the entire 1024-key domain. At most four independent affine pins survive and all four are attained. The 15 changes cost 62 XORs and have product depth ten. Accept a message exactly when its upper nibble is nonzero. No further raw state or disposal label is needed for activation.

## A general reduction of discovery to simultaneous balance

Given a retained prefix and a set of available binary readings, a masked k-bit suffix must assign distinct **nonzero** labels to the n live keys in each prefix cell. Include a fictitious zero vector as the inactive reference in each cell. Let f be any nonempty XOR of proposed suffix bits. Of the n keys at most half the full k-cube can have f=1, and at most half minus one can have f=0. Thus the signed sum W(f) of the live readings (+1 on zero) satisfies

    |W(f)+1| ≤ 2^k−1−n.

The +1 charges exactly the silent reference. **For cells missing at most one nonzero label, this condition on every nonzero XOR is also sufficient.** In the complete case all nontrivial signed sums with the reference vanish. If one label is missing, each is ±1 by parity. Orthogonality gives the sum of squares of label multiplicities as ((2^k−1)^2 + (2^k−1))/2^k = 2^k−1, equal to the total multiplicity, forcing every count to be zero or one. For larger deficits we explicitly retest the target. The spectral filter alone can fail. With k=3, labels 1,1,2 satisfy the displayed bound in every direction but collide.

The [first pass](retained.cpp) enumerates the 53,743,987 raw rank-four panels modulo invertible relabelling. A 16-cell Walsh transform calculates fibre sizes. Exactly 4,349,952 have at most fifteen live keys per cell. The [second pass](attempt.cpp) uses the ten readings, one constant, five height-bank products in generator order and the first five borrow comparisons. Compute all signed sums on these 21 features by a single length-2²¹ integer Walsh transform. For each suffix candidate and retained panel the 16 shifts by prefix readings give all cell sums by a length-16 transform. Across the 16 cells there are nine spare labels. Thus the overall sum must be between −25 and −7. A nontrivial prefix shift has absolute sum at most nine. Intersect surviving sets under XOR while extending the proposed basis to four dimensions.

The [first deterministic witness](joint/panel.txt) is retained panel 89 with raw masks 17,34,244,632. Suffix masks are 3716,4426,32843,1049666 in the 21-feature convention above. The search stops at a candidate passing the necessary filter. The subsequent [checker](guard.py) evaluates actual gates and exact covers. It would abort on a false positive. No universal first-candidate guarantee is claimed. The [initial shuffled list](pilot-panels.txt) had a different successful first panel. The deterministic pass needs no shuffled seed.

## Lower bound and charge

The [five-product height lower bound](GUARD.md) is independent of the chart. The architecture includes six explicit borrow products. Five retained affine pins are impossible by the 224-answer bound, so at least four separately masked bits are necessary. Thus 5+6+4 is exact in this architecture. The preceding sixteen-product theorem imposed the additional seven-affine live chart. The verified improvement shows that condition had a real cost. No gate lower bound is inferred for an encoder that bypasses the comparator or integrates the masks into it.

[Discovery replay](ledger/joint.json) includes both C++ builds, a 4,349,952-line scratch list, feature extraction, search, emitting the logic, native checking and Swift repair. CPython 3.12.14, GCC 14.2, exit zero. The two large integer arrays in the search account for 16 MiB together. The synthesis enumerates explicit linear spaces and is exponential in feature count. Validation retests every class including the deleted-bit counterexamples. The signed sums are a standard Walsh calculation. The reduction uses them to test a shared repair under the silent-cell constraint.
