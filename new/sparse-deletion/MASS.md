# A quantitative constraint on every twelve-call tree

Define the fully dephased experiment by replacing **every** raw contact by free sharp reads of both occupations and feeding the XOR to the old controller. Keep the fine outcomes in the analysis. For a record and orthonormal forbidden stabilizer bra b its weight is $\sum_h |b_h|^2$ in this experiment. Summing these weights is a probability. Complete physically impossible branches within the deadline and refine all final spectators.

Let L be the total such weight on coordinates with **zero formal polynomial** that cannot be written as sums of affine Gaussian-unit identities with at most eight histories each and with each summand's Walsh transform zero on the record's dead phases. Allow arbitrary scalar multiples. Here dead means the whole fixed-phase visible ket on that record is zero, including the final free flags. Put $\epsilon$ equal to physical mean cat infidelity for the four independent Haar U(2) matrices drawn once, maximally mixed initial memory and any independent controller coins.

The [search](README.md) implies
$$\boxed{L+2^{11}\cdot7200\,\epsilon\ \ge\ 2^{-24}.}$$
Thus an exact controller would have $L\ge 2^{-24}$. If L is zero the physical Haar floor is $1/247390116249600$. These statements are about the specified Bell-input test for comparison, or cat preparation directly.

## Proof

Call a coordinate charged when it contributes to L or its polynomial is nonzero. On a failed density screen at a node with a sampled points, all future misses on each uncovered point are charged. Even granting miss one on every covered point, the paired half bound gives average charged miss at least $1/(2a)$, since the covered count is an integer strictly below $a/2$.

Weight future simulated misses by two per future open contact, including a raw split. The conditional expected weighted charged miss at a rejected state with k slots remaining is at least $1/(2a2^k)$. At a density failure this is immediate. Otherwise follow a rejected positive child for the actual move. A free split halves the size and costs probability one half. A forced raw report spends one slot. A fair open report has probability one half, doubles the size and multiplies the weight by two. A raw split has probability one half, preserves size and multiplies the weight by two. A nonsplitting fair free read permits averaging both branches. These inductive steps use the full search. A missing state fails the density test.

At the first raw node both report names lose by sector symmetry. A forced report keeps size one and uses one slot. A fair opening has both children available and doubles size and weight together. Thus the unconditional weighted charge is at least $2^{-12}$, even with free processing before the first call. These weights cancel the sampled phase probabilities. The sum over all phases is at least as large, so unnormalized Walsh Parseval gives
$$2^{-12}\le\sum_{b\ \mathrm{charged}}\sum_t|L_t(b)|^2=2^{12}\sum_{b\ \mathrm{charged}}\sum_h|b_h|^2.$$
The [Haar denominator theorem](../haar-gap/README.md#2-denominator-of-an-integral-qubit-word) bounds the active-polynomial part of the last dephased weight by $2^{11}D_{12}\epsilon$, with $D_{12}=7200$. This proves the claim after averaging coins.

On any record with every visible ray multiplicity at most four, the pair tests in section 4 of the main proof span all forbidden bras. For exact controllers all these tests are identities, and their Walsh transforms vanish on the dead phases by linearity. Hence that record contributes nothing to L. In fact if there are fewer than sixteen histories in all, the pair tests likewise have size at most eight by affinity. Consequently the dephased probability of records meeting **both** large-history requirements is at least $2^{-24}$ under exactness. This need not lower-bound the probability of the same records with coherent physical memory.
