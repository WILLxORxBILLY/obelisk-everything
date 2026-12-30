# 06 · Which distinction can the receiver actually use?

[Observed heads](../pins/38.tsv) · [inventory](../pins/inventory-38.txt). The relevant control is the legal continuation, including what is available to its controller. These comparisons use the same observations on both sides of each claim.

## Replay and record memory

[Hidden return](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d75782c440fa0a946f8f545b700b55d2266d6fb7/new/hidden-return/REPORT-01.md) takes a weighted stop $K=0,1$ with weights $2,1$. Two uses of the same prefix toggle restore the display. Reusing that **same** stop gives one with probability $1/3$, or with probability one conditioned on the first write being one. A fresh draw gives $1/3$ in the latter test. The [failed congruence square](../../../3-studies/memory-and-records/Obelisk-Memory-from-Composition-v3/core.md) and [observable checkpoint receiver](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0684b044db2d5810d23b7acfbcd871ebbc23e065/new/blueprint-memory/README.md) distinguish merging whole records from deleting hidden components. Their deterministic test requires agreement of current answers and all common enabled suffixes. A legal reuse that separates histories prevents a merger.

Here a common **next** letter overwrites the terminal experiment using the present destination as the next predecessor. It cannot call an earlier sign or toggle a remembered stop. For example, fixing $i=0,j,a$ and changing $c$ preserves the entire target at the present stop and every common future answer. Conversely the two sources at a fixed letter have different terminal states but cannot be perfectly identified from those states. Reversibility with that fixed letter preserves their old readable-vertex distinction internally. That is why the sign relation in [02](02-dual.md) holds on the corresponding two populations, with no requirement that the same test work across letters. Adding a gate driven by a previous reading would defeat the overwrite argument. Prediction under a supplied mixture cannot justify such a gate.

## One exact projection calculation

Let the balanced input have fair origin sign $s=(-1)^i$ and fix $z$ **inside the proof**. Use the same dilated state $M_z$ and sign $H_z$ as in 02. The real inner product on Hermitian operators modulo null vectors is $\Re\mathrm{Tr}(M_z UV)$. For output-only estimators $A\otimes I$,
$$
 \|H_z-A\otimes I\|_{M_z}^2
 =1-2\mathrm{Tr}(d_z A)+\mathrm{Tr}(m_z A^2),
 \qquad d_z=(\sigma_{0z}-\sigma_{1z})/2.
$$
This identity uses both the sign equation and the prescribed partial traces. The optimizer satisfies $m_z A+A m_z=2d_z$ and is unique by faithfulness. At $++$ it is
$$
 A=\tfrac1{125}\begin{pmatrix}
 0&-3&3&0\\-3&100&0&7\\3&0&-100&-7\\0&7&-7&0
 \end{pmatrix}.
$$
The defect is $2117/3125$. For diagonal estimators of the **same** sign it is $17/25$, so the off-diagonal entries reduce the residual by $8/3125$. The commutator has squared Frobenius norm $115408/9765625$. If the command is hidden and fair, the two origin-averaged output states are both $B$. A single output estimator then has minimum squared error **one**. Thus the conditional calculation is not permission to supply the letter to a terminal measurement.

There is a direct link to the converse. At the product equality case of [Rigidity](../capacity/Rigidity.md), the contraction of $H_z$ against the common environment state must multiply $m_z$ on either side to give $d_z$. It must therefore be the Sylvester estimator above and commute with $m_z$. The nonzero commutator rules this out by that rank test. The polynomial proof retains a matrix of second moments before compressing to output-only estimators. The scalar defect alone has no units of information cost.

## Matching the entropy comparison

For a separate check of the [entropy return](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2fcae083999bebdb43c15e7b3137de775f6842e1/new/entropy-geometric-frontier-20261228/fork/README.md#the-return-contains-its-own-defect-test), take as response the first output qubit's $Z$ sign at a fixed plus letter. Now **the response itself changes** from the origin sign to this classical measurement. The two plus probabilities are $9/10,1/2$. Conditional variance after retaining the command is $21/25$. Keeping the origin too reduces it to $17/25$. The difference $4/25$ is precisely the variance of the finer conditional means. On independent preparations with two independent conditional pairs, the double-split statistic of the entropy lane is $(21/25)^2/4=441/2500$. The fixture neither repeats a read on a single system nor imports a packet law. The [run test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2fcae083999bebdb43c15e7b3137de775f6842e1/new/entropy-geometric-frontier-20261228/reciprocal/Runs.md) observes successive service flags. Those flags would be additional outputs here.

If this classical measurement alone is requested with the vertex, [Transport](../capacity/Transport.md) applies. At the uniform flow the exact penalty $I(I;A\mid J,Y)$ is $h_2(7/10)-(1+h_2(9/10))/2$. This follows by subtracting $I(A;Y\mid J)$ from $I(A;Y\mid I,J)$ since the source and command are independent at that flow. The full classical theorem maximizes its penalized expression over balanced flows. Nothing here replaces that maximization or changes the theorem.

[Exact checks](defect.py) · [four conditional estimators](data/projection.json). [Frame.obl](Frame.obl) uses the 16 joint assignments of sign bits and a two-bit environment index $(r,s)$. The shared product $s(a\oplus c)$ selects $c$ or $a$ and the other selection reuses it by XOR with $a\oplus c$. Gating both by $r$ recovers the two swapped phase bits. This is a verifier for the signed action, not a classical replacement for the coherent update. [Frame.lean](Frame.lean) checks the action, the signed square, the destination collision, integer fixture constants and the parallel arithmetic. [Receipt](certificates/finite.log).
