# Weight outside any two chosen families

Take any set F of at most two nine-bit prefixes **before** sector normalization. In the fully dephased experiment replace every raw contact by two sharp reads, keep the fine occupations in the analysis and give the controller their XOR. Let $L_{F^c}$ count the dephased forbidden weight outside F on scalar coordinates which are formal identities and cannot be expressed as sums of the permitted small identities. This is the [parent weight](../sparse-deletion/MASS.md) restricted to the stated records. Use a complete orthonormal stabilizer basis containing the target. Write $\epsilon$ for physical mean infidelity on the same input with the four independent Haar U(2) matrices fixed throughout a run and the initial hidden qubit maximally mixed.

Then
$$L_{F^c}+2^{11}\cdot7200\,\epsilon\ \ge\ 2^{-25}.$$
This includes controller coins independent of the device. Under exactness it lower-bounds the dephased weight after dropping even the two heaviest prefix families.

## Proof

Charge all forbidden coordinates with nonzero formal polynomial anywhere and all the coordinates in $L_{F^c}$. A failed sparse test on a subtree outside F or a failed unrestricted tail test anywhere forces charge. Specifically at a failed density test with a sampled points, the integer count covered is strictly below $a/2$. Every forbidden miss from an uncovered point is charged. Even granting miss one on the covered points, the paired bound forces mean charged miss at least $1/(2a)$.

Weight future misses by a factor of two per future open raw contact, including raw splits. At a rejected state with k slots remaining the conditional expected weighted charge is at least
$$1/(2a\,2^k).$$
This follows at density failure and propagates through the full sparse graph, the unrestricted recursion and the one-prefix recursion. At a rejected state each actual move has a rejected required child. In particular if the departing table lacks the actual half, the departing sparse test fails with the actual earlier equations. A missing equation system has empty coverage. A forced step spends one slot with unchanged size. A pointwise fair raw step incurs probability one half, doubles a and the weight, and spends one slot. A raw split has the same probability and weight with unchanged size. A free split has probability one half and halves a. A free nonsplitting step preserves the bound on all positive children. These give the claimed inequality by induction on the actual finite subtree. Missing graph nodes use the density argument directly.

Follow the initial simulation from the singleton zero. If no opening occurs in the first seven calls the late test fails there with $a=1,k=5$, so its bound is at least $2^{-6}$. Otherwise let j be the first opening. If one arm cannot contain any member of F, it fails the sparse test. If both contain a member, each contains just one and the sibling exclusion forces at least one failed one-prefix test. In either case at least one arm fails with $a=2,k=12-j$. Its probability one half and weight factor two cancel. Thus the weighted charge is at least $2^{j-14}\ge 2^{-13}$. All earlier forced reports keep size one and all free branching can be averaged. This bound holds from the root.

The weights cancel the sampled phase probabilities. Enlarging to the sum over every phase only increases the unnormalized charge. Walsh Parseval makes this last sum $2^{12}$ times the fully dephased charged weight. For the nonzero-polynomial part use the [Haar denominator argument](../haar-gap/README.md#2-denominator-of-an-integral-qubit-word) with $D_{12}=7200$. Dividing by $2^{12}$ proves the result. No lower bound on coherent physical probability of those same exceptional records follows.
