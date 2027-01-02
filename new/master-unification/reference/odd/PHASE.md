# Exactly how much logical information a phase-blind helper can return

[Case-derived change of basis](README.md) · [Direct real twirl](phase.py) · [Control log](phase.log) · [Native failure](data/BellE.obl)

## Experiment

Give a designated receiver the last share of the [Core XI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) state Ω₂ₘ₊₁. The other 2m shares are helpers, m≥1. The helpers make one joint measurement subject to a stated symmetry or locality restriction and send one of M classical values. The receiver applies an arbitrary channel conditional on that value. No quantum communication, pre-shared entanglement or feedback across this cut. Price performance by entanglement fidelity on a maximally entangled input, so recovering the reference correlation matters. We deliberately grant an unrestricted final correction, even where implementing it requires additional phase control.

**Theorem.** The optimal fidelity is as follows. Truncate M at 256 and put

    L(M,c) = [min(M,128) + 2 c min(64,max(0,M−128))]/256.

| Helper observation menu | Optimum | Limit with unrestricted messages |
|---|---:|---:|
| Arbitrary collective | M/256 | 1 |
| Separable across given blocks, every block even | M/256 | 1 |
| Separable across given blocks, any odd block | min(M/256,1/16) | 1/16 |
| Independent continuous h phase on each share | min(M/256,1/2) | 1/2 |
| A common h phase within each designated pair, independently across pairs | L(M,2⁻ᵐ) | 1/2+2⁻ᵐ⁻¹ |
| One common h phase across all 2m helpers | L(M,binom(2m,m)/4ᵐ) | 1/2+binom(2m,m)/(2·4ᵐ) |

The phase menus require each effect to be invariant. They allow arbitrary joint measurements inside the invariant algebra. In particular an independent phase on *each* helper is a different contract from one unknown laboratory orientation. The extra fidelity beyond 1/2 decreases exponentially under independent pair phases but only as 1/(2√(πm)) under one common phase. Already for two helpers, even infinitely many classical bits cannot raise the last optimum above 3/4. No arbitrary unknown common phase is assumed in deriving the signed native algebra.

## From recovery to distinguishing the missing word

Write d=16, h=3. The paired Bell basis |b⟩ is normalized vectorization of J_b. Under Jₐ⊗Jₐ its eigenvalue is (−1)^B(a,b), directly from word conjugation. Resolve each adjacent helper pair this way. In a sector labelled by b₁,…,bₘ the receiver has J_s σ J_sᵀ for s=Σ bᵢ over the binary grade group. The labels are independent uniform. This follows by expanding Ω on the entire signed matrix basis, or by the [partition argument](README.md). It holds linearly for arbitrary input operators, including reference blocks. Thus s is uniform and the normalized helper state given s is

    τₛ = Πₛ / d^(2m−2),

where Πₛ is the sum of product Bell projectors with this sum. The joint channel is already diagonal on the helpers in the stated basis.

For a fixed message and output channel, sum its entanglement fidelities on J_s conjugations over s. The input maximally entangled projectors rotated on one side sum to identity because the J_s are trace orthogonal. Applying the output channel then testing against the fixed maximally entangled projector gives tr(channel(I))/d=1. Thus the conditional success is bounded by the largest posterior probability of s. Correcting the most probable word attains it. Equivalently optimize a measurement guessing s, with at most M distinct guesses. This proves the first row and the universal M/256 bound.

When all helper blocks are even the pairs can be chosen inside blocks. For an odd helper block its complement among the helpers is odd as well. Apply the odd binary permutation separately in those two groups. By the signed tensor-power intertwining, Πₛ becomes a rank-one d-level Bell projector on the two logical factors times identity on the other factors. A positive product effect, divided by its trace, therefore overlaps Πₛ by at most 1/d, by the maximally entangled Schmidt bound even after tracing out local junk. This applies to every separable effect by convexity. Since the mean helper state is maximally mixed, the overlap is precisely the posterior. The bound is attained by measuring every helper address in the real hyperbolic basis and summing the addresses. This obtains four of the eight label bits and leaves 16 equiprobable signs. Guess one label per observed address. Keeping fewer guesses and assigning other events arbitrarily attains M/256 up to M=16.

## Continuous phase calculation

Take Rθ=cos θ I+sin θ J_h. On a Bell pair the common phase acts by conjugation. A cool label b with B(h,b)=0 is fixed. A hot one rotates in the real plane spanned by b,b+h at angle 2θ, up to a basis sign. Independent phases on each share include the operation J_h on one member alone, which permutes b and b+h. Hence no invariant effect distinguishes s from s+h. The seven commuting paired readers of [the native derivation](README.md) distinguish every other possibility and are independently invariant, proving the fourth row.

For either remaining menu first resolve the individual pair cosets b modulo h. The coset projectors commute with the action. Pinching into these blocks preserves all candidate probabilities, since the inputs are diagonal there. Within a cool pair one can resolve the remaining bit too. If t of the m pairs are hot, their unresolved bits form t rotating two-dimensional factors. Up to a known flip from the cool factors, the target is their parity. For t>0 the normalized states for the two possible parity values are

    (I ± Z^⊗t) / 2ᵗ.

Under independent pair phases the parity operator averages to zero. With a common phase, orient each hot plane by a possible diagonal sign change preserving Z. In the complex eigenbasis of the rotation the two weights are ±1, using angle 2θ. Z interchanges them. Averaging retains exactly the part of Z^⊗t on zero total weight since it reverses every weight. Its singular values there are one, and all others vanish. This also describes real measurements because the averaged symmetric operator is real. Consequently the best decision probability is (1+cₜ)/2, where cₜ=binom(t,t/2)/2ᵗ for even t and zero for odd t. Indeed one projects onto the positive and negative subspaces of the averaged difference. At t=0 the answer is known and c₀=1 in both models.

The hot flags are independent fair bits before conditioning on the sum, since B(h,−) is nonzero. For the independent pair menu c=Av cₜ=2⁻ᵐ. For the common phase menu

    c = constant coefficient of ((2 + z + z⁻¹)/4)ᵐ
      = binom(2m,m)/4ᵐ.

For the message bound, first suppose one label is guessed in a given aggregate coset s modulo h. One can then attain 1/256 total success from this coset, with no distinction within it. The 128 cosets split evenly into hot and cool. In a hot coset the parity of t is odd, giving no benefit from the second guess. In a cool coset t has the binomial law conditioned on even parity. Indeed given each hot-flag pattern the sum is uniform on the corresponding half of the group. Its mean cₜ is 2c. Thus a second guess adds exactly 2c/256 on a cool coset. As 2c≤1, take first guesses before any second guesses, obtaining L. Coset observations and subsequent decisions can be grouped into the allowed M effects, also assigning unused cosets arbitrarily.

The direct [real integral check](phase.py) forms the twirled matrices through eight active pairs by monomial integration, verifies the cubic spectral identity and rank, and optimizes all message counts through m=9 by a second dynamic program. The all-size argument is analytic. These figures price an invariant read. A returned, coherent external phase standard is a stricter engineering task. The Bell decoder cannot be justified by claiming that its missing comparison was inferred from the surviving quotient.
