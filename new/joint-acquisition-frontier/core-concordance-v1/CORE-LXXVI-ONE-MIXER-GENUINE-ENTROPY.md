# Core LXXVI — one coherent mixer creates genuine multi-party entropy, with an exact non-balanced maximum

LXXIV identified the original F09 cross-return defect with the new Gaussian manuscript's tripartite operator invariant. Here is a fully explicit pure Gaussian fixture in which one inter-party coherent mixer changes a pair-only network into a genuinely three-party carrier. We derive its exact entropy curve, maximizing point, and sharp F09 price. This is a mathematically specified physical-model family, not a claim that the mixer has already been produced by the native .obl actuator.

## 1. From pair-only to three-party

Use a real four-coordinate carrier ordered (a,b₁,b₂,c), with parties A={a}, B={b₁,b₂}, C={c}. Initially swap a↔b₁ and b₂↔c. Conjugate this reversible action by a real Givens rotation in the plane (a,b₂), which crosses A and B. Let u=cosθ, v=sinθ. The action is

T = [[0,u,0,−v],[u,0,v,0],[0,v,0,u],[−v,0,u,0]].

Direct multiplication gives T*=T and T²=I. At v=0 the two pairs are A–B and B–C; at u=0 they are A–C and a local B pair. For 0<|u|,|v|<1, F09 cross-return blocks through A and C have nonzero norm |uv|; the one through B is zero. This cannot be achieved by local conjugations alone, as they preserve the pair-only decomposition. One nonlocal mixer is sufficient and is the minimum number in this declared Givens-conjugation model. This is independent of any claimed native compiled turn cost.

To give a pure fermionic Gaussian example, double coordinates and let Γ₀=[[0,T],[−T,0]], reorder into four modes whose two Majorana coordinates belong to the same original party. Γ is real, skew and orthogonal, hence is an admissible pure Gaussian covariance under the manuscript's conventions. The real mixer is applied to both quadratures. This is a four-mode model: one mode A, two B, one C. No extra dynamical phase or random source is required in its mathematical definition.

Put x=v²∈[0,1]. The squared cross-defect sum of the real T is 2x(1−x); doubling gives the precise manuscript invariant
Σ = 4x(1−x).
Thus the F09 coupling measure peaks at x=1/2.

## 2. Exact Gaussian genuine multi-entropy

Use the manuscript's definition (GAUSSIAN.md at 2dab8d6e0cba34e5a345bbfcb07e30819332f842) for ρ_AB and its realignment R. Let E_i=Tr ρ_i² and Z=Tr[(R*R)²]. The genuine Rényi-2 multi-entropy is −(1/2)log(Z/(E_AE_BE_C)).

The covariance gives E_A=E_C=1/2, E_B=(1+x)²/4 and E_AB=1/2. For transparency, direct Majorana expansion of ρ_AB is
ρ_AB = (1/8) Σ_{S even⊂{1,…,6}} (−i)^{|S|/2} Pf(Γ_S) c_S,
where c_j are the Jordan–Wigner Majorana matrices and the empty term is identity. In the basis of A-operator matrix indices (00,01,10,11), realignment yields
RR* = (1/8) [[1+x²,0,0,2x],[0,1−x²,0,0],[0,0,1−x²,0],[2x,0,0,1+x²]].
The four eigenvalues are (1+x)²/8, (1−x)²/8, and twice (1−x²)/8. Therefore Z=(1+x²)²/16, E_AE_BE_C=(1+x)²/16. The exact entropy is

**GM₂(x)=log((1+x)/(1+x²)).**

It is positive exactly for 0<x<1. Its derivative is (1−2x−x²)/((1+x)(1+x²)), so the unique maximizing mixing fraction is x*=√2−1, not 1/2. The maximum is log((1+√2)/2), approximately 0.18823 nats. At x=1/2 the value is log(6/5), approximately 0.18232. The same Σ at x and 1−x does not in general give the same GM₂. Thus maximum cross-return norm, maximum genuine entropy, and equal mixing are genuinely different even though the quantities obey sharp comparison bounds.

## 3. Sharp comparison within this family

For t=x(1−x)/(1+x²), the exact entropy is log(1+t). Bounds t/(1+t)≤log(1+t)≤t give
(1/2)x(1−x) ≤ GM₂(x) ≤ x(1−x).
Equivalently
**Σ/8 ≤ GM₂ ≤ Σ/4.**
The constants are optimal in this family: GM₂/Σ→1/4 as x↓0 and →1/8 as x↑1. The latter saturates the stronger lower-bound constant for a maximally mixed party reported in the Gaussian manuscript. Here A and C are maximally mixed throughout. The general bounds remain the manuscript's, not consequences of this one fixture.

## 4. Why this matters for the native problem

This relates actual three-party information to a specified elementary change of relationships, not merely a post-hoc entropy score. It identifies a concrete crossing of the signed-permutation obstruction of LXXIV by one cross-party coherent mixer; the exact entropy-maximizing point differs from the geometric F09-energy maximum. The central/charge return from LXXI–LXXV provides a distinct required resource and cannot simply be counted as this mixer. The next native test is to realize this exact continuous or discretely approximated mixer in the original port/quaternionic contract, measuring charge, actual occurrence, protected reference, and F09 separately. The historical Obelisk maximum-entropy loci refer to different state spaces and are not replaced by this value. L2/L3 motion and purity require the historically defined measurement protocol, not this scalar substituted wholesale.

Replay core76-gaussian-mixer.py symbolically constructs the Majorana expansion, all purities, realignment Gram matrix and exact trace formula. Checks use c²+s²=1 and exact rational/symbolic arithmetic. This is derived inside the Gaussian covariance model, not a bare-otherness derivation of Hilbert space, not new native Lean or .obl execution, and not a hardware trial. No claim of novelty absent prior-art review. Dependencies: LXXIV 9ecb622d39c07fa87676744b59cd835257408298; Gaussian manuscript 2dab8d6e0cba34e5a345bbfcb07e30819332f842.
