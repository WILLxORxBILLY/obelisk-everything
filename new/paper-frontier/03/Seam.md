# S1 · Sharp cost of omitting one site

**Question.** [Schäfer-Nameki et al., VI.C.3, (VI.69)–(VI.78), footnote 25](https://arxiv.org/pdf/2507.05350v2#page=44) suggest that translation in the lattice duality obstructs nontrivial local Kraus operators that are individually strongly invariant. There is a sharp finite-size version. Here strong invariance of a Kraus operator means exact commutation with the specified defect. Take the normalized Hilbert–Schmidt norm $\|K\|_2^2=2^{-N}\operatorname{Tr}(K^\dagger K)$.

**Theorem derived here.** On a periodic chain of $N\ge2$ qubits, for every complex operator $K$ supported away from at least one site,

$$
\boxed{\ \|[D,K]\|_2\ \ge\ 2\sin\!\left(\frac{\pi}{4N-4}\right)
\min_{c\in\mathbb C}\|K-cI\|_2\ } .
$$

$D$ has the paper's normalization, singular values $0,\sqrt2$. The constant is optimal, even on Hermitian parity-preserving operators. No connectivity or bounded diameter of the support is needed. Consequently if **each** Kraus operator misses some site and commutes with $D$, a trace-preserving channel is the identity. The missed sites need not coincide. The constant vanishes with system size. This gives no constant lower bound for approximate invariance in the thermodynamic limit.

## Identify the operator first

[Obelisk v6 Fusion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Fusion/KramersWannier.lean#L4-L43) strips the scalar $2^{-N/2}$ from $D_0(t,s)=2^{-N/2}(-1)^{t\cdot B s}$ with $(Bs)_j=s_j+s_{j+1}$ over $\mathbb F_2$. [The seam bridge](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/KramersWannierSeamsN.lean#L4-L17) proves $X_j D_0=D_0 Z_j Z_{j+1}$ for all lengths. Input flips likewise give $D_0 X_j= Z_{j-1}Z_j D_0$. The orientation in (VI.70) is the **transpose**. Use $D=D_0^\dagger$ so $DX_j=Z_jZ_{j+1}D$, $D Z_j Z_{j+1}=X_{j+1}D$. Both $B$ and $B^T$ have kernel the constant strings, so summing characters gives

$$
D^\dagger D=DD^\dagger=I+U=2P_+,\quad U=\prod X_j .
$$

Likewise $D_0^2(t,s)$ is the indicator $Bs=B^Tt$, or $t_j=s_{j+1}$ up to global flip. Thus $D^2=2P_+ S$ for the opposite translation. The Pauli generators above span the even-sector algebra under products, as seen below. Therefore the paper's circuit with the same intertwinings and normalization agrees up to a phase by irreducibility there and vanishes on the odd sector. Phases do not affect the result. This also explains why using entrywise absolute squares loses the relevant data.

## Proof by Pauli orbits

Put $W=D/\sqrt2$ on the even sector. It is unitary there. Decompose $K$ orthogonally under conjugation by $U$. The odd component maps between the two sectors and its commutator norm is exactly $\sqrt2$ times its norm by the block form of $D$. Commutators of the two components remain orthogonal. Subtract the scalar trace part and work with the even component.

Label even Paulis up to phase by $(x,z)$ with even weight $z$, acting by $X^x Z^z$. Compression to the even sector identifies $x$ modulo the all-ones vector, leaving $z$ unchanged. These labels are an orthonormal operator basis in the normalized sector trace because the full trace with $I+U$ vanishes except on the identity class. There are $4^{N-1}$ classes. All even $z$ are sums of adjacent pairs. An operator missing site $j$ can use exactly the classes with $z_j=0$, choosing the unique representative with $x_j=0$. In particular compression is an isometry on this space and every such sector expansion lifts to an operator missing $j$. In the commutator the factor $\sqrt2$ cancels the half-dimension weight. We must bound $\|W K_+ W^\dagger-K_+\|_{2,+}$ where $K_+$ is the compression and the sector trace is normalized.

Conjugation permutes the labels up to phases. Its square translates them, so every orbit repeats over $2N$ steps. In the even steps the forbidden positions $z_j=1$ occur $\mathrm{wt}(z)$ times. In the odd steps they occur $\mathrm{wt}(\partial x)$ times, where $\partial x$ puts a pair at $i,i+1$ for each $x_i=1$ and adds modulo two. This follows from the two intertwining equations. Outside the identity class at least one of these two even weights is positive. Hence there are at least two forced zeros of the **same step parity** on the $2N$-cycle. Every consecutive allowed interval has length at most $2N-3$. Repeating a shorter orbit to length $2N$ multiplies both squared norms by the same factor.

On a run of $l$ allowed entries, absorb the phases along the run, possible since its ends are zero. The numerator squared is the sum of squared consecutive differences with Dirichlet endpoints. The tridiagonal matrix with diagonal 2 and neighbor entries $-1$ has sine eigenvectors $\sin(\pi m r/(l+1))$, $1\le m,r\le l$, so the smallest singular ratio is $2\sin(\pi/(2l+2))$. Use the longest allowed length, then the odd-component bound. For equality start with $X_j$. Its orbit alternates translated single flips and adjacent $ZZ$ pairs. For $N\ge3$ the labels have period $2N$ and exactly two forbidden pairs separated by two steps in one direction. Take the first sine mode of the long interval and lift as above, using $UX_j$ where needed. All signs on this orbit can be chosen positive. For $N=2$ the orbit has period two, a single allowed flip class attains $\sqrt2$. This proves sharpness.

**Operational scope.** The result constrains a microscopic implementation. Equations (VI.74)–(VI.77) instead average conjugations by $X_i$ and $Z_iZ_{i+1}$. Their Pauli twirls commute as superoperators. Only $I,U$ survive in the commutant since commuting with each $X_i$ removes all $z$, and the bonds then force constant $x$. Thus a state of even parity goes to $(I+U)/2^N$, weakly invariant with scale two, even though the individual generators fail the commutator test. An odd input gives the opposite sign and scale zero, which cannot be postselected as a successful operation. The output states have identical proper-subsystem reductions. A full parity measurement separates them. Local indistinguishability here specifies the tests, not a claim of equality under arbitrary future controls.

**Additional exact classification.** With (II.7) on this finite chain, $D\rho D^\dagger=\kappa\rho$ for a density matrix implies either support on the odd sector and $\kappa=0$, or support on the even sector, $\kappa=2$ and $[\rho_+,W]=0$. Use the trace and range of $D$. Strong duality in the latter case further requires support in a single eigenspace of $W$. Thus a mixture of distinct eigenvalues is weak only. These are algebraic sector statements. A gapped parent, finite depth preparation and admissible commands still need independent proofs.

## Channel consequence with an implementation promise

For a trace-preserving channel with a specified Kraus family $K_a$, each missing some site, write $F_e$ for its entanglement fidelity on the maximally mixed input. Then

$$
\sum_a\|[D,K_a]\|_2^2\ \ge\ 4\sin^2\!\left(\frac{\pi}{4N-4}\right)(1-F_e).
$$

Indeed $F_e=\sum_a|2^{-N}\operatorname{Tr}K_a|^2$ by testing one half of a normalized maximally entangled vector, while $\sum_a\|K_a\|_2^2=1$. Subtract the scalar parts and sum S1. Both quantities are invariant under isometric Kraus mixing by expanding the squares. It suffices that **one** such local decomposition exists. The constant is sharp as an infimum even for two Kraus operators on the same proper subset. Take a traceless Hermitian extremizer $A$ above and use $tA,(I-t^2 A^2)^{1/2}$ for small positive $t$. The second operator differs from identity by $O(t^2)$, contributing only $O(t^4)$ to both squared deviations. Divide by $t^2$ and pass to the limit. The left side measures failure of individual commutation in aggregate, a different test from covariance of the channel under conjugation.
