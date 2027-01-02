# Core XL — Eleven direct charged calls by the spanning obstruction

## Upgrade
Core XXXIX's universal twelve-call direct-menu upper improves to **eleven** with no new grade types or oracle assumptions. The crucial move is replacing an unnecessarily strong requirement ("every coset must affinely span itself") by the actual joint spanning condition. The latter links the same charge geometry to the information task via a sharp dimension contradiction.

Keep the same actual 12,160 eligible direct grades in D'=15^⊥, the rank-12 eligibility-difference radical H, annihilator N, and rank-4 radical R of q|H. The six allowed H-cosets span D'/H; q polar form on V is nondegenerate. See XXXIX for exact masks and counts.

## Constructive all-character proof
For arbitrary target alternating forms a,b on V*, start with the same z=15 and w₁ in their simultaneous orthogonality space, not annihilating R. Extend L=span(z,w₁) to dimension **five**, maintaining common isotropy and L∩N=span(z). At dimension k=2,3,4, the simultaneous orthogonal space has dimension≥16−2k (12,10,8); N+L has dimension 4+k−1 (5,6,7). The strict inequality at each step guarantees another choice. This is a constructive dimension argument, not a random-existence argument.

Set W=L^⊥, dim W=11. Then W+H=D', W₀=W∩H has dimension8, and dim(W₀∩R)≤3 because of w₁. In the symplectic 8-space H/R, the image of W₀ has dimension≥5, so the polar rank of q on W₀ is ≥2. Thus q is nonconstant on each affine W₀-coset.

Suppose the actual eligible grades in W do not span W. There is then a nonzero linear functional ℓ on W with every eligible grade in kerℓ.

* If ℓ vanishes on W₀, it descends to W/W₀. Allowed quotient cosets span this quotient, so some allowed coset has ℓ=1. On this entire coset f=g=0 and q takes both values, contradiction.
* Otherwise let K=W₀∩kerℓ, dim K=7. Every allowed quotient coset has a representative x_j with ℓ(x_j)=1. For every k∈K, x_j+k is in that coset and has ℓ=1. If q(x_j+k)=1 it would be eligible, contradiction. Thus q is identically zero on x_j+K. Polarizing within each affine coset gives B_q(K,K)=0. Subtracting q(x_j+k)+q(x_j) from the analogous relation at a chosen x₀ in the zero quotient coset gives B_q(x_j+x₀,K)=0. The differences x_j+x₀ project to the allowed masks, which span W/W₀. Together with K they therefore span kerℓ (dimension10). Hence K⊂(kerℓ)^⊥ for the nondegenerate E charge pairing on V. But dim(kerℓ)^⊥=16−10=6, impossible for a seven-dimensional K.

Both cases contradict the hypothetical missing direction. The eligible grades span W and Gaussian elimination extracts an actual 11-label basis. Since the target forms vanish on L×L they admit the shared-first-factor wedge representation on this W; the clean coherent character-oracle protocol of XXXI uses 11 direct inputs.

## Why this is a foundational reduction
A nondegenerate pairing forbids a missing span not because each local charge class is full, but because a common missing record would force a seven-dimensional relation into a six-dimensional orthogonal boundary. This is the same comparison/orthogonality principle in the historical F09 and whole-change work, now doing actual constructive query compilation. No probability, arbitrary real geometry, or new grade set is introduced.

The geometric distinction C≠H remains essential (identical physical placement versus signed eligibility radical). The license to coherently address actual catalogue labels is explicit. This is not equivalent to physically enacting quantum transport, and the phase reference obstruction XXXII still applies. The direct finite-menu optimum lies in [8,11]; a claim of 8 would require new work. The classical query optimum remains 14, and the original 16-axis coherent-menu optimum remains 14.

## Replay
`node core40-eleven.js`: exact catalogue, masks, three repairs and 2,048 alternating-form test pairs. Every chosen direct menu had rank 11, with minimum candidate count 672 and observed minimum restricted polar rank 4. The proof covers rank-two cases too, whether or not this seed samples them. No new Rust, Lean, source occurrence, or physical run claimed.

Pinned dependency: XXXIX `115edd97b9028101abfaf7798d2ae68387faba82`.
