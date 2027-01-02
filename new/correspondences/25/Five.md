# Why five cannot suffice, even with adaptive pairing

## 1. Forced lower bound

Use the discrete physical model in [Six](Six.md). A successful universal branch must be exact whenever it occurs, and nonzero for some choice of device and private state. It may have probability zero on many devices. A branch with n raw calls that starts from paired inputs cannot produce the positive four-mode cat for every instance on which it succeeds if $n\le5$. This rules out a universal exact retained comparison as well. Feed one half of each of two Bell pairs, and correct the relative bit using the reported answer. A successful comparison on either parity would give that cat. The same reduction applies to an exact heralded data instrument accepting only one answer with a common nonzero scale within that block.

**Fix a classical transcript.** Fix external coins, feedforward, raw reports $r_j$, all selected measurement outcomes and enough final pair occupations to purify ancillary discards. Every refinement with a pure desired output has that same output ray. Exactness with shared randomness follows simultaneously on a countable dense set of devices by positivity and then everywhere by continuity. Start with an arbitrary private input, independent of the paired states. A coarse success with nonzero probability contains such a refined branch. Include all occurrences, including calls whose results were ignored.

**Unfold, without measuring the history.** Insert occupation resolutions just before each raw call. Once the common answer at slot j is fixed only the first occupation $h_j$ is free. The other is $h_j\oplus r_j$. The unnormalized operator-valued ket is
$$\sum_{h\in\{0,1\}^n} v_h\otimes U_{h_n,h_n\oplus r_n}\cdots U_{h_1,h_1\oplus r_1}.$$
Each nonzero $v_h$ is proportional to a paired pure state. Indeed for fixed h we have replaced the raw call by two definite pair projectors. Signed exchanges permute the matching, and a projected pair either was paired already or pairs its two former partners. Discards were refined. The desired cat is never paired, since every two-endpoint expectation vanishes on it. Diagonal occupations are balanced and a bilinear cannot flip four occupations.

**Extract a forbidden scalar amplitude.** Take a stabilizer basis containing the target, for example the complementary occupation pairs with their two relative signs. Each vector is stabilizer by a Hadamard and controlled copies on ordinary occupation qubits. Some basis vector orthogonal to the target has nonzero overlap with at least one $v_h$. Fix it as a bra. The resulting coefficients $b_h$ are either zero or have a common magnitude and relative phases in $\{1,i,-1,-i\}$. Their support has size a power of two.

To see this last assertion, temporarily add a history qubit at each slot. Copy the first sign coherently into it and project onto the required XOR report. In a Jordan–Wigner frame all these are ordinary Clifford operations and Pauli projections, including the copy of a Pauli sign (diagonalize the Pauli by a Clifford first). Leave the private maps out of this auxiliary calculation. End with the chosen stabilizer bra. The remaining vector with coefficients $b_h$ is an unnormalized pure stabilizer state. Diagonal stabilizers impose affine binary conditions. Translation parts of the stabilizers relate coefficients by fourth roots. With d independent diagonal constraints on n bits the translations have rank n−d, by taking the kernel of the translation map. They act transitively on the allowed affine support. This proves the assertion. The extra coherent copying is only a proof device. No physical power is granted to the factory.

**Force the identity.** The forbidden amplitude vanishes on every private input, including devices where the entire branch is zero. Specialize both reports to the same two unknown matrices A and B by choosing $U_{ab}=M_a$. Even if the desired branch vanishes on this subfamily, the nonzero coefficients just found are unchanged. Then
$$\sum_h b_h M_{h_n}\cdots M_{h_1}=0$$
for all two-by-two unitaries. This polynomial identity holds for arbitrary complex matrices. In a Hermitian basis parametrize a unitary by exponentiating i times a real linear combination near zero. Analytic continuation in each coordinate allows complex parameters, which cover a complex open set near identity. Apply this to both variables.

Divide out one nonzero coefficient. Reduce the Gaussian integers modulo $1+i$, sending every fourth root to 1. A nonempty set of words with power-of-two size must therefore sum to zero as **formal generic matrix polynomials** over the field of two elements. Evaluating only the 16 binary matrices would lose coefficient information.

### The finite certificate

Index columns by n-bit words and rows by output entry and commutative monomial in the eight entries of A and B. Column h adds one to the row
$$\left(i_n,i_0,\ \prod_{j=1}^n M_{h_j}[i_j,i_{j-1}]\right)$$
for each binary path $i_0,\ldots,i_n$, reducing modulo two. [rank.py](rank.py) implements this construction with generic polynomial multiplication and bit-vector elimination. Integers holding exponents use four bits per variable, with maximum qubit exponent six. No symbolic package is required.

| n | Columns | Rank | Nonzero kernel weights through five |
|---:|---:|---:|---|
| 0 | 1 | 1 | none |
| 1 | 2 | 2 | none |
| 2 | 4 | 4 | none |
| 3 | 8 | 8 | none |
| 4 | 16 | 16 | none |
| 5 | 32 | 30 | 6, 6, 12 |
| 6 | 64 | 53 | outside this exclusion |

At five the two disjoint kernel generators, in binary word indices read in product order, are

~~~text
00101 00110 01001 01100 10010 10100
01011 01101 10011 10110 11001 11010
~~~

No allowed size occurs. The rank computation is reproducible finite evidence used in the proof. The script separately tests all 2,451 nonempty affine subsets at five and all 26,387 at six. Only three at six pass the reduction. Their sizes are 4, 8 and 16. The middle one in [the transcript](rank.txt) gives the six-slot schedule when written chronologically (the set is invariant under reversal). Its alternating lift over the integers is verified independently by enumerating all matrix paths. The proof in [Six](Six.md) explains the cancellation algebraically.

## 2. Assumptions and failure modes

A fixed signed-pair gate set is crucial. Continuous arbitrary Gaussian mixing need not give flat stabilizer amplitudes. A supplied coherent non-Gaussian auxiliary, device-specific classical advice that chooses different programs for different matrices, a hidden inverse, or an operation conditioning on an unreported fine history would change the question. This is a uniform exact lower bound. It does not exclude shorter circuits tailored to one known matrix pair.

## 3. Minimum repair

Any universally sound exact protocol must spend at least six contacts on every successful finite path from scratch, with probability one. Six suffice on a heralded branch. Minimizing expectation, guaranteeing a fixed deadline, and bounding physical distance between calls are distinct optimizations.

## 4. Beyond the qubit promise

There is no single exact heralded finite-stopping compiler uniform over **all finite dimensions with no bound** in the same model. For any successful finite transcript of length n, a larger stationary reversible device can record each first bit in a fresh cell of an n-bit ring by controlled XOR and rotation. Starting blank, the $2^n$ fine histories are orthogonal. In the unfolded sum each surviving term then has to give the cat separately, which is impossible for paired states. At least one term survives because the original branch was nonzero. This also excludes an almost-sure finite exact algorithm valid at every finite dimension, regardless of its mean runtime. A common fixed resource bound changes the quantifiers. The qubit construction demonstrates the difference.

**One more hidden level costs at least four more contacts.** At dimension three even a nine-call universally sound nonzero successful branch is impossible under these same signed-pair rules. At lengths eight and nine specialize A to a diagonal generic matrix and B to a full generic matrix. This can only enlarge the coefficient kernel. The four-bit exponent encoding still suffices through nine. The ranks in rank.txt are 256 and 506. All 63 nonzero vectors of the second kernel have non-power-of-two weight. Shorter identities would lift to length eight by a common prefix, preserving the number of terms. Thus the threshold is at least ten for a qutrit and for larger dimensions by block restriction of the polynomial identity. No matching qutrit construction is claimed. For a specific failure of Six, use A the permutation (1,0,2) with column zero negated and B the permutation (1,2,0), written as lists of zero-based images. On private input zero the forbidden amplitude is one quarter of that vector. A qutrit with a common one-plus-two invariant decomposition for each parity pair still lies in the positive class.
