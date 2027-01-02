# Core concordance XVIII — non-invertible boundary fusion, exact indivisibility, and the Markov repair price

2027-01-02. User explicitly restored non-invertible symmetry and indivisible stochastics to the same core as typed ports, quantum babbling and present-state Markovianity. This proof lifts the original finite KW stochastic-shadow bridge to any graph of declared native grade ports, calculates its exact recoverable information, and distinguishes composition of condensation maps from simultaneous observation. It uses finite signed combinatorics before introducing a probability reading.

## Source anchors

- [v6 KramersWannier.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v6/core/ObeliskV6/Fusion/KramersWannier.lean) defines the actual Ising defect D(y,x)=(-1)^{sum y_j(x_j xor x_{j+1})}; N=3,4 checked; D†D and D² give 1+eta and shifted 1+eta. [DefectShadow.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/DefectShadow.lean) proves uniform one-step reading versus recovered two-step differences. Non-invertible mirror with nonnegative averaging is divisible: non-invertibility alone is not sufficient.
- [ReadingShadow.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ReadingShadow.lean) gives cross-ratio sign for a two-dimensional flow to have a collapsing squared-entry shadow. Not a generic assertion that every coarse reading is indivisible.
- [Divisible.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v6/core/Obelisk/Readings/Dynamics/Divisible.lean) separates stochastic, divisible, semigroup, and shows the classical hidden four-cycle control. [Dec17 one-bit/Rule90](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/endogenous-285a9/Bridges.md) gives actual deterministic orbit with one-bit recovery witnesses and indivisible reading, without assuming quantum physics.
- [XVII wiring and Markov state](https://github.com/WILLxORxBILLY/obelisk-everything/blob/94ab4cd8c12a938deaa7b23efbec3575128fdc17/new/joint-acquisition-frontier/core-concordance-v1/PORT-WIRING-FUSION-MARKOV-EXPRESSION.md), [XV return defect](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ab01a22c79fb49c99284df1e47e96f5bea383e3a/new/joint-acquisition-frontier/core-concordance-v1/PARITY-GAUGE-DYNAMISM-AND-F09-RETURN.md), [TC-016](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-theory/theory/changes/TC-016-state-is-what-the-next-moment-depends-on.md).
- External prior art: Barandes, [Stochastic-Quantum Correspondence](https://arxiv.org/abs/2302.10778) and [Quantum Systems as Indivisible Stochastic Processes](https://arxiv.org/abs/2507.21192); Seiberg–Shao [lattice KW symmetry](https://arxiv.org/abs/2307.02534) and [non-invertible symmetries on a tensor product](https://arxiv.org/abs/2401.12281). Fourier character orthogonality and graph incidence rank are standard. Claim the specific native port/repair/condensation composition below, not priority for these underlying mathematics or a physical SymTFT derivation.

## 1. From otherness and comparison to a graph defect

Let V be a finite binary additive grade space with a nondegenerate comparison B (for the E/U native grade bank V=F2^8, |V|=256; use the original B, not an imposed geometric metric). For a declared graph G with n vertices, m edges, c components, put X=V^n, Y=V^m and

    (A_G x)_ij=x_i+x_j.

This is the same binary incidence relation dual to the edge-word span in XVII. Its kernel K consists exactly of assignments constant on each connected component, |K|=q^c where q=|V|. Its image has R=q^(n−c) distinct comparison patterns. The pairing on edge labels is the sum of the original B, and let

    D_G(y,x)=(-1)^{sum_e B(y_e,(A_G x)_e)}.

This is a graph character matrix: signs are computed from the existing comparison after the additive grade law is available. No distribution, angle or continuum motion is used. On the periodic scalar binary graph with comparison multiplication it is precisely the original v6 Ising D (with the displayed shift conventions). On the actual V-grade graph it is a generalized defect candidate, not by itself a conserved symmetry of a physical Hamiltonian or the full SymTFT. The grade-label vector spaces below have q^n and q^m coordinate basis labels; they are not the n-share d^n-dimensional irreducible physical operator carrier of XVII.

Character orthogonality gives, for arbitrary x,z,

    (D_G† D_G)_{z,x}=q^m if z+x in K, else 0
    D_G†D_G=q^m Σ_{k in K} T_k.

Thus F=D_G/q^(m/2) obeys F†F=ΣT_k, and the normalized contraction W=F/√|K| is a partial isometry with W†W=P_K=(1/|K|)ΣT_k. Its final projector W W† is onto the span of distinct character vectors indexed by A_G x. Both have rank R. These are exact fusion-like group-average and condensation identities. On the cycle the additional identity F²=(1+eta)T follows since A=I+S, A^T=S^-1 A for cyclic shift S: summing over the intermediate y gives 2^n exactly where A^T z=A x, i.e. z=Sx or Sx+1 in the scalar binary case. This reproduces the all-size signed Ising formula (no hardware, no Hamiltonian symmetry claim beyond the archived cases). For general graph go forward and adjoint-return, not literally square a rectangular matrix.

## 2. The probability reading, indivisibility, and exact one-time entropy

Introduce the squared-modulus observation only at this point. If W is enacted as an instrument success operator, each basis input x succeeds with probability 1/|K|. Conditioned on success it produces the unit character vector

    |chi_(Ax)> = q^(−m/2) Σ_y (-1)^{B(y,Ax)} |y>.

A basis measurement gives the uniform distribution on q^m possible edge labels, independent of x. However, applying W† to the still coherent state gives the normalized uniform vector on x+K with probability one for that second success. Its basis read is uniform on exactly x+K. The success event and coherent retention are paid and declared; no assertion of an unconditional nonunitary gate or arbitrary autonomous occurrence. A measurement of y in the middle is a different process.

Write Γ1(y|x)=q^(−m), Γ2(z|x)=1/|K| if z+x∈K, zero else. Both are stochastic. Rank Γ1=1 and rank Γ2=R. If any component includes an edge between distinct vertices and V nontrivial then R>1, and no linear table, let alone stochastic divider, satisfies Γ2=L Γ1. If R=1 the process is trivially divisible. This is precisely the original KW/Barandes collision obstruction with exact graph incidence rank. For a nonempty connected graph on n vertices, the final distinct columns number q^(n−1). Uniform vertex input X gives H(X)=n log2 q, H(Y|X)=m log2 q, I(X;Y)=0 at middle, H(Z|X)=c log2 q and I(X;Z)=(n−c)log2 q at return. These entropy values follow from the explicitly declared uniform input and squared observation, not from charge alone.

The basis-state preparation ensemble's present coherent vectors |chi_(Ax)> are mutually orthogonal for distinct A x. They are already sufficient present states for the specified return. No record of elapsed time or sequence of prior states is needed. The marginal y is not sufficient even though its entropy may be maximal. This gives a concrete reconciliation of pure Markov expression state and indivisible stochastic readings: one concerns the actual present continuation, the other a projected read. It does not require that all indivisible stochastic processes are quantum or that every quantum density is pure.

## 3. Exact least repair, with no free information premise

Apply the original recovery criterion: two starting labels may share an exact continuation record iff their complete target read laws agree. Here two labels are equivalent iff A x=A z, since distinct cosets of K are disjoint. Thus exactly R record states are necessary and sufficient. The explicit index is A x, and a spanning forest's n−c edge differences suffices (recover other edge differences by path sums). If the uniform middle y is retained and arbitrary auxiliary record R' is allowed to correlate with y, the same number of extra values is still necessary: for each y every input coset has positive probability, and distinct cosets must have disjoint sets of possible auxiliary values at that y for a later stochastic decoder to produce disjoint output supports perfectly. So #R'≥q^(n−c) (attained by the coset index), or exactly (n−c)log2 q fixed-length bits. The proof uses support disjointness, not an assumption that the record must be independent of y.

For actual E/U grade space r=4 this is 8(n−c) bits. This is the declared graph character/read task, not a universal native memory, physical qubit count, or complexity lower bound for every program. For an ordinary binary Ising cycle n≥2 connected, it is n−1 bits. The same count equals the exponent in the number of distinct grade words generated by edge wiring in XVII. This is an exact correspondence of incidence and dual character bookkeeping; equality of counts does not identify the two physical realizations.

Dropping a subset of edge characters and retaining only the remaining complete signed edge states restricts the observation to the subgraph. The distinguishable input classes then number q^(n−c_sub). Rejoining another edge merges two previous components iff it adds an independent grade difference. On a uniform input that is an exact log2 q information increment; an intracomponent edge is derivable and adds zero. This is the algebraic version of paid port connectivity, with actual admission separately checked.

## 4. Fusing noninvertible seals is not the same as wiring the ports together

Let G,H have common vertex set, K_G and K_H constant-per-component assignment subspaces and P_G,P_H the corresponding normalized translation averages. The average products satisfy

    P_G P_H = P_(K_G+K_H).

Proof: every element of K_G+K_H has exactly |K_G∩K_H| decompositions, so convolution of the uniform subgroup measures is uniform on the sum. Thus these non-invertible condensation maps commute and are idempotent. The intersection K_G∩K_H=K_(G∪H). Write c_G,c_H,c_union for component counts. Then

    rank(P_G P_H) = q^(n−c_G−c_H+c_union),
    # joint comparison classes (A_G x,A_H x) = q^(n−c_union).

The latter is the rank of P_(K_G∩K_H), not of the product of the two condensation maps. These two integers agree iff c_G=c_H=c_union (same component partition). For the path on three vertices, G contains only edge12, H only edge23. Each stores one V-difference class, but their product as seals has rank1, whereas their jointly wired comparison record has q² distinct classes. For V=F2^8 this is rank1 versus 65,536 classes / sixteen exact repair bits. This is a sharp separation: **two non-invertible seals composed as forgetting maps need not preserve the union of their port relations.** Actual common wiring plus continuation-sensitive retention is a different operation from applying the two forgetting maps sequentially. The underlying proof is subgroup algebra, not a categorical pentagon or proof that all physical defects are group averages. Nonabelian/charged C76/Fibonacci transfer needs its actual associators, compatible output sectors and physical enaction.

## 5. Clockless composition control and next native obligation

A minimal current-state carrier must preserve *the future distinctions on the admitted menu*, not force every displayed configuration to remember all history. Fusion/condensation may discard part of a state irreversibly. A signed coherent transition can retain a different part while its read appears uniform; its return reveals the unmeasured part. If the physical boundary instead applies positive stochastic averaging at every encounter, the standard mirror control remains divisible; absence of indivisibility there is expected. Neither noninvertibility nor backflow alone certifies a new symmetry or geometry.

Next exact native implementation test: use the declared ten-endpoint Haah E/U boundary of Correspondences22 and the path three-share fixture in XVII; generate actual available pair characters via other/compare/turn, perform collision/minimum repair over the admitted signed port menu, and distinguish K_G+K_H condensation from K_G∩K_H joint acquisition in .obl. Prove what actual coherent read, success flag and source continuity are supplied or forced; include the fixed-output Fibonacci and C76 triple compatibility controls. The graph algebra cannot replace categorical coherence. Bring the resulting actual state into L2/L3 only after supplying measured rated excitation, H and spatial p_X, preserving the earlier locality and F09 loss pricing. This is the requested unification program, not a claim that the physical wall has already been crossed.

Independent finite checks on scalar binary paths/cycles and disconnected graph, enumerating all signed character inner products (no native interpreter or Lean rerun):

```json
[
  {
    "n": 2,
    "m": 1,
    "classes": 2,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 3,
    "m": 2,
    "classes": 4,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 3,
    "m": 3,
    "classes": 4,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 4,
    "m": 3,
    "classes": 8,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 4,
    "m": 4,
    "classes": 8,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 5,
    "m": 4,
    "classes": 16,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 5,
    "m": 5,
    "classes": 16,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 6,
    "m": 5,
    "classes": 32,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 6,
    "m": 6,
    "classes": 32,
    "fibre": [
      2
    ],
    "failures": 0
  },
  {
    "n": 4,
    "m": 2,
    "classes": 4,
    "fibre": [
      4
    ],
    "failures": 0
  }
]
```

All zero failures. General proof uses only binary incidence, nondegenerate characters and finite sums before the squared probability reading.
