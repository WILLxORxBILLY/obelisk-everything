# Actual prefix at the next block

The unrestricted 1/e limit remains open. At the actual input K^(Mr), the normalized M-step gain already determines the norm on the scale needed for the leading constant.

Put M=2^(r-1), D=2^M, N=Mr, λ=||K||, k=Mr and
  R_k = Tr K^(2(k+M)) / (N^(2M) Tr K^(2k)).
Then
  2^(-1/r) (λ/N)^2 ≤ R_k^(1/M) ≤ (λ/N)^2.

To prove this, let m_j=Tr K^(2j) and let x_i=λ_i². Cauchy–Schwarz shows m_j²≤m_(j-1)m_(j+1). Thus consecutive moment ratios increase and m_(k+M)/m_k ≥ (m_k/D)^(M/k). Since m_k≥λ^(2k), the lower bound follows by taking the M-th root. The upper bound follows from each x_i≤λ². The lower factor is 2^(-M/k)=2^(-1/r), not 2^(-1/r) for R_k itself. In particular r R_(Mr)^(1/M) and r(λ/N)² have the same asymptotic limit whenever either is bounded and convergent. The prior universal norm estimate supplies boundedness. The target is to upper bound r R_(Mr)^(1/M) by 1/e+o(1).

## Concrete test

All 32 r=3 signings were evaluated using exact integer matrix powers through 32. At M=4, the actual input is K^12 and the next block produces K^16. Representatives 1 and 10 have the same Tr K^4=5760 but distinct actual block gains 0.00537290577999 and 0.00714888010138. These gains use exact rational traces. The displayed limiting values use floating eigenvalues and are numerical checks, not interval certificates. The flat actual gain is 0.0120865567365 and the limiting gain is 1/81.

![Actual and limiting gains](overview.png)

Obelisk-local and core verify that the fourth-moment record collides for this actual-prefix target, and that one supplied probe of the target class resolves the full 32-case menu. Its target-class probe is a mathematical record, with no claim about physical measurement cost. See native.txt and native/.

## Lean and verification

Lean 4.36.0, one thread, warnings as errors, zero native_decide. The four declarations prove finite Cauchy–Schwarz, adjacent ratio monotonicity, the arithmetic consequence of a two-sided bound and recovery collision. The reduction from the actual Pauli transfer to moments and the general power-mean interpolation remain written proofs. verify.py checks all 32 signings and all moment log-convexity inequalities exactly. It uses numerical eigenvalues solely for the plotted limiting gain. No lake build was run.

## What the record forced

The M-th root of the actual block gain has a multiplicative factor between 2^(-1/r) and 1 relative to the squared norm. Bounding the former at the 1/r scale is equivalent to bounding the latter.

## What it did not force

A fourth-moment record cannot recover the actual block gain, as representatives 1 and 10 show. The initial record and arbitrary target-class auxiliary probe are supplied choices.

## Exact minimum repair

One supplied target-class probe is necessary and sufficient for recovery on this finite menu. No cost-optimal physical Pauli measurement repair is established.

## Next foundational reduction

Find a bound directly on the signed transfer of K^(Mr) whose M-th root is at most 1/(er)+o(1/r). An estimate losing only o(1/r) after rescaling by r would close the unrestricted ceiling. Constructing a fixed excess instead would give a nonvanishing advantage.
