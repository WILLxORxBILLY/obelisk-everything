# Independent interval algorithm

[Implementation](src/independent.rs) · [oracle tests](tests/offset.rs). Each step on [l,h) XORs one of the h−l+1 prefixes, including length zero. Fixed XORs can be interleaved. Lengths are positive and even as in T02. A suffix reduces to a prefix and a full interval flip. Choices renew independently.

Write P(t) for the prefix of length t. The local mask is P(l) XOR P(t). For sorted observed sites, g(t) counts sites strictly before t. Difference the reading y with zeros at both ends. For a global prefix this gives e₀ XOR e_g(t). Each local step therefore contributes e_g(l) XOR e_g(t). Remove the fixed translation, difference the target and toggle g(l) once per retained occurrence. This gives the required stop parity vector d, including both endpoint gaps. Conflicting readings have no witnesses.

### Existence

The L nonempty prefixes of an L-site interval are a triangular basis. L occurrences suffice to realize every XOR subset using empty stops as padding. Cap at L for support. Each retained stop can fall anywhere in [g(l),g(h)]. Add one fixed singleton at each odd demand. A realization pairs at common gaps by evenness. A pairing gives a realization by placing each pair at any common gap.

Take the earliest-ending A and earliest-ending eligible B. Every partner of A contains the end of A. In a solution pairing A–C and B–D, C begins no later than the end of A and D ends no earlier. D begins no later than the end of B, which is no later than the end of C. Thus C and D intersect, and A–B, C–D works. An isolated A proves infeasibility. A heap implements this exchange argument.

### Multiplicity mod two

Two identical independent steps cancel for parity. Different ordered choices pair by swapping, and the diagonal has odd size and zero XOR. Retain the original count modulo two. Row Vᵢ records the number modulo two of **actual stops** in each projected gap. Append singleton demand rows to get W. Off-diagonal entries of WWᵀ count paired placements modulo two. Every row has odd total, so I + WWᵀ has zero diagonal. In its determinant, cycles of length at least three cancel by reversing the first such cycle. A transposition contributes the squared entry, equal to the entry over the binary field. Each valid placement has an odd number of pairings at every gap, by the odd double factorial. Therefore the determinant counts its parity. Eliminating the identity blocks of the block matrix with off-diagonals W and Wᵀ in either order yields det(I + WᵀW) = det(I + VᵀV + diag(d)). This proof needs the odd row condition.

**Offset regression.** On three sites, choose [1,3) three times. In index order with site zero least significant, the exact counts are [7,0,7,0,6,0,7,0]. Support uses two start tokens, parity uses one. Applying the odd offset to the capped support calculation would make the total number of pairing tokens odd. The origin has seven witnesses. This is an independently constructed regression for the reported failure mechanism.

**Force** asks for a witness of the condition and the whole target, then for a witness of the condition and at least one disagreeing bit. Across n sites there are O(n²) distinct intervals with O(log(n+1)) bits each. There are O(n³) capped tokens, so existence uses O(n³ log(n+1)) index operations with temporary expansion. The determinant path takes O(n⁴) binary operations including assembly. A conditional equality needs at most k+1 existence calls. Bounds assume canonical length-O(n) queries, apart from input normalization. Exact multiplicities or historical conditioning cannot in general be recovered from these summaries alone.
