# How many quantum dimensions does the law actually require?

Use the **minimum** signed group obtained in [Completion](Completion.md). Denote its binary quotient modulo sign by E. In the removable case E=V. Otherwise E=W. Write 2s for the rank of the reconstructed commutator K, l=dim(E)−2s for the dimension of its radical R, and ε=1 if the square function Q is nonzero on R, zero otherwise. On R it is linear.

For a **faithful complex unitary representation taking the common sign to −I**, the exact minimum dimension is

    2^s · (1+l−ε).

This prices multiplication as distinct linear operators, including phase. It does not price a perfect classical memory for reading the identity of an unknown operator, or a detector that only observes conjugation.

## Proof

Choose paired coordinates for K and a basis of R. All radical lifts commute with one another and with every operator. Split into joint eigenspaces for those lifts. In each occupied block, simultaneously diagonalize the s first members of the paired generators. The s partners toggle the corresponding individual signs by anticommutation and preserve the others. Starting from any joint eigenvector produces 2^s distinct joint eigenvalues with nonzero eigenspaces. Each block therefore costs at least 2^s dimensions.

For the l−ε independent radical directions where the square is positive, each block supplies a vector of ±1 signs. Relative to the first block, b occupied blocks give at most b−1 linear bits. If b−1<l−ε, some nonempty product of these directions is scalar ±I on every block with the same sign. It collides with the identity or the common sign. This is precisely the [central history problem](S03.md), now with the number of required sectors made explicit.

Conversely use one block of s binary cells per required character. Use X and Z on each cell multiplied by i when a negative square is required. Give the positive-square radical generators the all-positive character in one block and flip one independent coordinate in each additional block. If ε=1 choose one remaining radical direction with square negative and represent it by iI throughout. The prescribed squares and commutators suffice because every group word reduces to an ordered binary word with a sign, and those words are distinct by the definition of E. Noncentral words cannot act trivially because they anticommute with some generator. A central word with an odd power of the negative-square generator has imaginary eigenvalues. The remaining central words are separated by the chosen characters and the common sign. This attains the lower bound.

## Three different meanings of a bit

For four-dimensional V, use the same 15 actors and the same unsigned active triples in every row. Write w=(a,t) in W and let x₁ be the first binary coordinate of a. A quadratic Q below gives the active rule by the upper triangular construction in Completion.

| Q(w) | Group order | Rank K | l | ε | Minimum complex dimension |
|---|---:|---:|---:|---:|---:|
| q₀(a) | 32 | 4 | 0 | 0 | 4 |
| q₀(a)+t | 64 | 4 | 1 | 1 | 4 |
| t x₁ | 64 | 2 | 3 | 0 | 8 |
| 0 | 32 | 0 | 4 | 0 | 5 |

The first two cases have identical order responses on every active pair. In the second case every actor squares negatively. The extra phase doubles the group size at **zero** additional complex dimension. The third case has the same group size as the second and needs twice as many dimensions. Its extra bit acts. The last is a commuting control with the active domain still specified by B. It would be ruled out by requiring eligibility to equal order sensitivity. This is a change of premise worth making explicit.

## A physically different test

Putting U and −U through the same ordinary density-matrix experiment gives identical states. For any input ρ, even with a spectator, their signs cancel in conjugation. If the *two ordered histories* can instead be coherently routed into two paths, and their payloads differ by a sign, the path state is proportional to |0⟩+|1⟩ or |0⟩−|1⟩. A plus projection distinguishes them exactly. An environment keeping orthogonal records of the path makes the plus probability one half in both cases. More generally, for equal amplitudes and environmental overlap c, the two probabilities are (1±Re c)/2. This is the calibrated return issue in [S07](S07.md). A comparison of two available histories is a different resource from applying a black-box quantum channel. The [halfway transport study](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/halfway-transport/README.md) supplies a precise boundary example of that distinction.

The native check exercises the two coherent signs and the dephased control. This uses the supplied measurement calculus. Neither the appearance of i in a group representation nor the associativity of the signs proves that calculus is the law of physical outcomes.
