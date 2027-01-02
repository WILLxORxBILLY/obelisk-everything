# 39.3B · A sharp obstruction to composing the pencils

## What is forced

**Theorem 3.** Two simultaneous one-slot isometries and the entire real-product retained test can hold at $(q,r)=(32,8)$ while the full writer Gram fails. In the four-block family below the minimum squared Frobenius defect of the full Gram from identity is **192**, or **3/4 per input column**. This optimizes over arbitrary complex unitary joins. Even if a block is redesigned from scratch, **no** real $8\times8$ input slice can live in eight message dimensions.

## What is supplied

Use the real octonion left multiplication matrices $L_0,\ldots,L_7$ in an orthonormal basis beginning with the unit. Put $L(x)=\sum x_i L_i$. Norm composition gives $L(x)^t L(x)=|x|^2 I$. This is a mathematical construction on the two real slots. It does not supply a physical sender unless the full joint isometry holds. The [earlier octonion control](../report-38/03-obstruction.md) had one retained level and tested a different score.

## Minimum repair and proof

Split the two 16-vectors into octets $x_a,y_b$ with $a,b\in\{0,1\}$. Stack four $8\times8$ amplitude matrices on the message, keeping the same eight columns throughout:
$$
        W_{ab}=L(x_a) U_{ab} L(y_b)/\sqrt8 .
$$
The four $U_{ab}$ are independent unitaries of order eight. Extend bilinearly. On real unit products the column Gram is $I/8$. With either real unit slot fixed, variation in the other is a complex-linear isometry by the trace inner products of the $L_i$. Thus the separate tests even hold on complex superpositions in the varying slot. The entire candidate has just 32 message rows. Its four row groups count in that dimension.

In one block let $G$ be the Gram of the 64 flattened matrices $L_i U L_j/\sqrt8$. Terms with either index fixed agree with identity. Each entry off both diagonals is a normalized trace pairing between $L_i^tL_k$ and $U L_l L_j^t U^*$. For unordered pairs, either matrix list is an orthonormal basis of the real skew matrices for inner product $\operatorname{Tr}(X^t Y)/8$. This follows from the Clifford relations or the [integer product check](split.py). Ordered pairs give four copies in squared norm.

Write $U=O D R$ with $O,R$ real orthogonal and $D$ diagonal of phases $e^{i\theta_j}$. Indeed the commuting real and imaginary symmetric parts of $U^t U$ diagonalize together, and after removing the diagonal square root the remaining unitary is orthogonal. The two orthogonals preserve the skew space. On an elementary skew pair the skew projection of diagonal conjugation multiplies by $\cos(\theta_i-\theta_j)$. Consequently
$$
 \|G-I\|_F^2=4\sum_{i<j}\cos^2(\theta_i-\theta_j)
           =48+\left|\sum_i e^{2i\theta_i}\right|^2 .
$$
Four phases $1$ and four $i$ attain 48. Different input blocks are orthogonal, giving 192 exactly. With the first four entries $i$ and the rest one, the two block inputs $(0,0)$ and $(1,1)$ have inner product $-1$. The [replay](data/split.json) checks both fixed-slot polarizations, both local bases and all nine phase multiplicities. The defect is a violation of isometry. It is not a probability of path error.

**Dropping the product ansatz.** If even one real $8\times8$ slice lived on eight message levels, real product marginal equality would give $r\le8$. The last three-copy check in [39.2](02-certificate.md) excludes that whole ambient box using 34 positive terms, independently of the join and of the rest of the sender. Thus every real octet pair needs at least nine message levels. This statement concerns two restricted slots simultaneously. The 18-level bound uses one full slot.

## Next irreducible reduction

The four subspaces in a general sender may overlap. Four times nine is not a valid lower bound. Conversely, the explicit countermodel means that isolated pencil tests, even at the correct rank and with both one-slot Grams imposed, cannot alone settle the five-qubit decision. A successful converse at rank eight must see correlations between different values of both inputs.
