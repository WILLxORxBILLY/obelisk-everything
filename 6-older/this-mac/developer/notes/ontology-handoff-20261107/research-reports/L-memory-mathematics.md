# L. Memory across moments: the mathematics

Agent-written, 2026-11-08. Nothing else in the repo was edited.

Billy's ruling, 2026-11-08, verbatim: "it fucking obviously needs to carry memory across moments. that's how agientic cellspace works in all systems, from cellulalar biology to institutions to the ocean to atmospheric systems." Earlier, 2026-11-01: "the space is quasi markovian I think". The ruling is given; this is the mathematics.

**[live]**: checked 2026-11-08 against Crossref or the arXiv API. **[memory]**: not checked today.

## Findings first

1. **Memory follows from coarse-graining.** Octant masses are a projection of a finer state (where a density sits inside its octant). The exact equation for any projection has a memory term (Mori-Zwanzig). It vanishes only if the fine dynamics is *lumpable* (Kemeny and Snell, Theorem 6.3.2), which mass near an octant face generically breaks. Theorem 6D.2.
2. **The record is 40 transitions from 7 facts, not 56** (56 is the pooled operator's parameter count). 33 have a predecessor, which memory needs: 20 train, 6 validation, 7 holdout under the time split of RESULTS-20261107.md.
3. **The record already rules out one shared memoryless map.** No stochastic map can increase the total-variation distance between two mass vectors. Of 91 fact pairs observed over the same interval, 43 moved apart. This does not separate memory from facts having different dynamics. [E, computed by this agent from `transitions_raw.csv`; no file written.]
4. **Order tests, block entropies and transfer entropy need thousands of symbol transitions**; none is usable here. A second-order chain on 8 cells (448 parameters) is not even defined from mass vectors: it needs the joint law of consecutive cells.
5. **For the wave facet, amplitude-compatible memory can cost zero parameters:** carry each cell's phase across slices instead of zeroing it. That undoes Theorem 6C.6's example. It changes Stipulation 6C.2, which is Billy's call. Larger memory needs a register, C⁸ ⊗ Cᵐ.

## 1. Mori-Zwanzig

Zwanzig, Phys. Rev. 124, 983 (1961), DOI 10.1103/PhysRev.124.983 [live]. Mori, Prog. Theor. Phys. 33, 423 (1965), DOI 10.1143/PTP.33.423 [live]. Chorin, Hald, Kupferman, PNAS 97, 2968 (2000), DOI 10.1073/pnas.97.7.2968 [live].

For dφ/dt = Lφ, projection P onto resolved variables, Q = I − P, the exact generalized Langevin equation (Chorin, Hald, Kupferman form) [memory]:

  d/dt e^{tL}φ = e^{tL}PLφ + ∫₀ᵗ e^{(t−s)L} PL e^{sQL} QLφ ds + e^{tQL}QLφ.

Terms: Markovian drift (their "optimal prediction"); memory, kernel K(s) = PL e^{sQL}QL; orthogonal noise F(t) = e^{tQL}QLφ, which stays in the range of Q. In Mori's linear form the kernel is the noise autocorrelation, ⟨F(s),F(0)⟩⟨A,A⟩⁻¹ [memory]: how long the unresolved part remembers the resolved part.

## 2. Master equations and the memoryless limit

Nakajima, Prog. Theor. Phys. 20, 948 (1958), DOI 10.1143/PTP.20.948 [live]; Zwanzig, J. Chem. Phys. 33, 1338 (1960), DOI 10.1063/1.1731409 [live]. For a density ρ with dρ/dt = Lρ:

  d/dt Pρ(t) = PLPρ(t) + ∫₀ᵗ PL e^{(t−s)QL} QL Pρ(s) ds + PL e^{tQL} Qρ(0).

Time-convolutionless: Shibata, Takahashi, Hashitsume, J. Stat. Phys. 17, 171 (1977), DOI 10.1007/BF01040100 [live]: d/dt Pρ = 𝒦(t)Pρ(t) + I(t)Qρ(0), memory carried by a time-dependent local generator.

Memoryless limit: Lindblad, Commun. Math. Phys. 48, 119 (1976), DOI 10.1007/BF01608499 [live]; Gorini, Kossakowski, Sudarshan, J. Math. Phys. 17, 821 (1976), DOI 10.1063/1.522979 [live]. Every completely positive semigroup generator is

  dρ/dt = −i[H,ρ] + Σₖ γₖ (Lₖ ρ Lₖ† − ½{Lₖ†Lₖ, ρ}), γₖ ≥ 0.

Some γₖ(t) < 0 for a while signals quantum memory [memory].

## 3. Markov embedding, semi-Markov, hidden Markov, lumpability

*Embedding.* If Xₜ has order k, Yₜ = (Xₜ, ..., X_{t−k+1}) is first-order Markov on S^k (by definition). Order 2 on 8 cells: 64 × 7 = 448 parameters.

*Semi-Markov.* Smith, Proc. R. Soc. A 232, 6 (1955), DOI 10.1098/rspa.1955.0198 [live]; Lévy 1954 [memory]. Kernel Q_ij(t) = Pr(next j, dwell ≤ t | i); Markov on (cell, age). *CTRW:* Montroll and Weiss, J. Math. Phys. 6, 167 (1965), DOI 10.1063/1.1704269 [live]: steps separated by waiting times of density ψ(t).

*Hidden Markov.* Baum and Petrie, Ann. Math. Stat. 37, 1554 (1966), DOI 10.1214/aoms/1177699147 [live]: a function of a Markov chain is generally of no finite order.

*Lumpability.* Kemeny and Snell, *Finite Markov Chains* (Van Nostrand 1960), Theorem 6.3.2 [book live, theorem number memory]: the lumped process is Markov for every initial law iff, for all blocks A_i, A_j, Σ_{k∈A_j} p_hk is the same for every h ∈ A_i. Here: octant masses are Markov for every starting density only if leaving an octant toward each neighbour is equally likely from every point in it. Mass near a face crossing more easily breaks this.

## 4. Three kinds of memory

*Hysteresis (rate-independent).* Mayergoyz, *Mathematical Models of Hysteresis*, Springer 1991; Krasnosel'skii and Pokrovskii, *Systems with Hysteresis*, Springer 1989 [both memory]. Preisach: a weighted superposition of two-threshold relays. Simplest: the play operator, w(t) = max(u(t) − r, min(u(t) + r, w(t⁻))), one parameter r. Rate independence: W[u∘φ] = W[u]∘φ for increasing time changes φ. It needs an input u; the model names none.

*Delay (rate-dependent).* dq/dt = F(q(t), q(t − τ)): memory is a fixed span of clock time.

*Fractional (power-law).* Caputo, Geophys. J. R. Astr. Soc. 13, 529 (1967), DOI 10.1111/j.1365-246X.1967.tb02303.x [live]: D^α f(t) = (1/Γ(1−α)) ∫₀ᵗ f′(s)(t−s)^{−α} ds, 0 < α < 1. Metzler and Klafter, Phys. Rep. 339, 1 (2000), DOI 10.1016/S0370-1573(00)00070-3 [live]: CTRW with ψ(t) ~ t^{−1−α} gives it. One parameter.

The wave facet did worse on the calendar clock (gaps 0.25 to 2 years) than on slice count, as rate independence would predict; everything lost to stay-put, so this is not evidence.

## 5. Measuring memory from data

- Billingsley, Ann. Math. Stat. 32, 12 (1961), DOI 10.1214/aoms/1177705136 [live]: chi-square, order 1 against 2, 448 − 56 = 392 degrees of freedom, expected count near 5 per cell: thousands of observed moves.
- Tong, J. Appl. Prob. 12, 488 (1975), DOI 10.2307/3212863 [live]: AIC order choice. Csiszár and Shields, Ann. Stat. 28, 1601 (2000), DOI 10.1214/aos/1015957472 [live]: BIC is consistent. Both asymptotic, same data needs.
- Crutchfield and Feldman, Chaos 13, 25 (2003), arXiv cond-mat/0102181 [live]: block entropy H(L), excess entropy E = Σ_L [h(L) − h_μ]. Needs 8^L far below the sample size.
- Schreiber, PRL 85, 461 (2000), arXiv nlin/0001042 [live]: transfer entropy, a conditional mutual information I(x_{t+1}; y_t | x_t); plug-in bias of order (bins)/(2N) [memory].
- Quantum: Breuer, Laine, Piilo, PRL 103, 210401 (2009), arXiv 0908.0238 [live]: 𝒩 = max ∫_{σ>0} σ dt, σ = d/dt of the trace distance between two evolving states. Rivas, Huelga, Plenio, PRL 105, 050403 (2010), arXiv 0911.4270 [live]: failure of CP-divisibility. Breuer, Laine, Piilo, Vacchini, Rev. Mod. Phys. 88, 021002 (2016), arXiv 1505.01385 [live], a Colloquium. Operational: Pollock et al., PRL 120, 040405 (2018), arXiv 1801.09811 [live]. All need state tomography; the record has Born masses only. Their classical analogue (distance cannot grow under a shared stochastic map) is usable: Finding 3.

## 6. Identifiability

Procedure, as in RESULTS-20261107.md: fit on the 20 lagged train pairs, report the ratio to stay-put on the 6 validation pairs. The holdout was touched once; a second touch needs a strategy Billy agrees to. Counts: final table.

## 7. Memory with amplitudes

McGettrick, Quantum Inf. Comput. 10, 509 (2010), arXiv 0911.1653 [live]: positions ⊗ last-move register. Rohde, Brennen, Gilchrist, PRA 87, 052302 (2013), arXiv 1212.4540 [live]: positions ⊗ (coin)^{⊗n}, coins used in turn. On Q₃ a coin picks one of 3 axes: n recycled coins give C⁸ ⊗ (C³)^{⊗n}, dimension 8·3ⁿ; remembering the last axis flipped (or none) gives C⁸ ⊗ C⁴. The continuous-time walk of 6C needs an ancilla: H = Σₐ(Jₐσ_x^{(a)} + hₐσ_z^{(a)}) ⊗ I + ω I ⊗ τ_z + Σₐ gₐ σ_x^{(a)} ⊗ τ_x on C⁸ ⊗ C², 6 + 4 = 10 parameters. The cells alone then evolve non-Markovianly, memory living in the ancilla if it is not reset at slices.

---

## Candidate definitions and theorems for FORMAL-MODEL.md §6D

**Definition 6D.1 (fine state, lumping).** The fine state is a mass vector x over N ≥ 8 sub-cells within octants, x_{n+1} = Tx_n, T column-stochastic. L: R^N → R⁸ sums each octant; π: R⁸ → R^N spreads octant mass by a fixed profile, Lπ = I. q = Lx, P = πL, Q = I − P.

**Theorem 6D.2 [M] (discrete Nakajima-Zwanzig identity).** For all n ≥ 0,
  q_{n+1} = LTπ q_n + Σ_{k=0}^{n−1} M_k q_{n−1−k} + LT(QT)ⁿ Qx₀, with M_k = LT(QT)^k QTπ.
*Proof.* q_{n+1} = LTπq_n + LTQx_n. With y_n = Qx_n, y_n = QTπq_{n−1} + QTy_{n−1}; unroll and substitute. ∎ (Agent-derived; the continuous form is §2.)

**Corollary 6D.3 [M] (when memory vanishes).** If LTQ = 0, every M_k and the noise term vanish and q is first-order Markov with operator LTπ. LTQ = 0 says each octant's outflow does not depend on how mass is arranged inside it: the condition of Kemeny and Snell, Theorem 6.3.2. If T is not lumpable, some initial fine state gives a non-Markov octant process (same theorem).

**Remark 6D.4 [M].** If QTQ has a dominant eigenvalue λ, M_k ≈ λ^k C: leading memory decays exponentially in slices. This motivates forms (d) and (d′).

**Definition 6D.5 (memory forms on the record).** With Δ_n = q_n − q_{n−1} and χ_a the ±1 character of bit a on Q₃:
- (a) momentum: q_{n+1} = q_n + βΔ_n.
- (b) per-axis momentum: q_{n+1} = q_n + Σₐ βₐ (⟨Δ_n, χₐ⟩/8) χₐ.
- (d′) decaying momentum: q_{n+1} = q_n + β Σ_{k≥0} λ^k Δ_{n−k}.
- (d) exponential kernel on the 6-parameter chain: q_{n+1} = P q̄_n, q̄_n = (1−λ)Σ_{k≥0} λ^k q_{n−k}, renormalised over the available history.
All keep total mass 1; (a), (b), (d′) need bounded β for non-negativity. β = 0 or λ = 0 recovers stay-put or the first-order chain.

**Theorem 6D.6 [M] (diverging facts exclude a shared memoryless map).** If one stochastic T evolves facts f, g over an interval, ½‖Tq_f − Tq_g‖₁ ≤ ½‖q_f − q_g‖₁. *Proof.* Column-stochastic matrices contract ℓ¹ on sum-zero vectors. ∎ **[E]** On the record, 43 of 91 same-interval pairs violate it.

**Definition 6D.7 (phase-carrying re-reading).** Alternative to Stipulation 6C.2: at each recorded slice set ψᵢ ← √qᵢ · e^{i arg ψᵢ}, keeping the phase the walk produced (phase 0 where ψᵢ = 0). More generally, on C⁸ ⊗ Cᵐ set Ψᵢ ← √qᵢ · Ψᵢ/‖Ψᵢ‖, keeping each cell's memory vector. With m = 1 and phases reset, this is 6C.2.

**Theorem 6D.8 [M].** Under 6D.7, the example of Theorem 6C.6 transfers all mass in two half-steps. *Proof.* After one half-step ψ = (1, −i)/√2, masses (½, ½); phase-kept re-reading leaves ψ unchanged; the second half-step gives (0, −i). ∎ Choosing 6D.7 over 6C.2 is Billy's decision.

## What can be fitted on 56 transitions

Record: 40 transitions, 33 lagged (20/6/7). "Estimable": nested with stay-put and well under a tenth of the 140 free training numbers.

| Form | Parameters | Estimable |
|---|---|---|
| Stay-put | 0 | baseline |
| (a) momentum, shared β | 1 | yes |
| (d′) decaying momentum (β, λ) | 2 | yes |
| (b) per-axis momentum | 3 | yes, barely |
| Fractional (α) on stay-put | 1 | yes, but the history is at most 7 slices |
| Play-operator hysteresis | 1 + an input | no input defined |
| 6-parameter chain (6C.8), first order | 6 | fitted; lost to stay-put |
| (d) exponential kernel on 6-parameter chain | 7 | count yes, power no |
| Wave facet with phase carried (6D.7) | 6 | as 6C |
| Wave facet + qubit ancilla | 10 | no |
| Hidden 2-regime, regime scales J only | 6 + 1 + 2 = 9 | no |
| Hidden 2-regime, full per-axis chain per regime | 12 + 2 + 1 = 15 | no |
| Pooled 8×8 operator, first order | 56 | fitted; lost to stay-put |
| Second-order chain on 8 cells | 8·8·7 = 448 | no, and undefined on mass vectors |
