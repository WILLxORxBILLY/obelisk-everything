# Spectral predictive state

Research note, 2026-11-17. This is a candidate estimator for the
[predictive-state](predictive-state.md) program. It makes no canonical
amendment and claims no novelty. Check: [`check_spectral_predictive_state.py`](check_spectral_predictive_state.py).

## Why

[Predictive state](predictive-state.md) builds the coarsest closed,
target-preserving partition by refinement. That construction is model-based:
it needs the complete-state set `X` and the kernels `P_u`. This note gives the
matching **data-side** object, which is the rank of a Hankel matrix of observable
probabilities, together with an estimator that needs only action–observation
sequences.

## Object

Use a finite action set `U` and a finite reading set `O`. Write `Σ = U×O`. For a word
`w = (u_1,o_1)…(u_t,o_t)`, define

`f(w) = Pr(o_1…o_t | do u_1…u_t)`

under a declared preparation. Here `do` means the actions are set from outside
and are not chosen from hidden state. This is the same policy restriction as in
Proposition 1. For finite prefix and suffix sets `P, S ⊂ Σ*`, the Hankel block is
`H[p,s] = f(ps)`.

**Factorization and rank bound.** Suppose a realization has `n` complete states,
so that `f(ps) = α_p · β_s` with `α_p ∈ R^n` the unnormalized joint law of
the state after `p`. Then every Hankel block has rank at most `n`. Over all
`P, S`, the supremum of the rank is the **linear dimension** `d` of the process. By Fliess's
theorem for weighted automata [recalled], `d` is the minimal dimension of any
linear realization `f(w) = α₀ᵀ A_{x_1}⋯A_{x_t} α_∞`.

**Ordering of state sizes.** Take any closed, target-preserving partition with
`k` blocks, where the target is the observation law. Its macro chain is a
realization with `k` states, so `d ≤ k`. The inequality can be strict:

| Notion | Object | Size in the example of §B |
|---|---|---|
| Closed partition (this lane) | function of complete state | 4 |
| Linear predictive state | span of future-law vectors | 3 |

The extra compression is real, but it changes what a summary is. A
linear predictive state is a *vector of future probabilities*, possibly a mixture
of complete states. It is not a label `q(x)` computed from one complete state.
Proposition 1 asks for the latter. The two programs answer different questions:

- "Which states may be merged?"
- "How many numbers must a forecaster carry?"

## Estimator: basis form

Choose `P, S` with `rank H_{P,S} = d`. Select `d` rows `P'` and `d` columns `S'`
that give an invertible minor `H = H_{P',S'}`. Then

```
alpha0    = [f(s)]_{s∈S'}            (row: empty prefix)
A_x       = H^{-1} · H_{P'x, S'}     (one operator per symbol x)
alpha_inf = H^{-1} · [f(p)]_{p∈P'}   (column: empty suffix)
```

reproduces `f` on every word.

- **Source.** This is the basis form of spectral learning for weighted automata (Balle et al.; recalled).
- **SVD form.** The singular-value version replaces the minor by a truncated SVD of an estimated `H_{P,S}`. This is the Hsu–Kakade–Zhang HMM estimator (recalled), and Boots–Siddiqi–Gordon give the controlled version (recalled).
- **No iteration.** Neither form uses EM, so there are no local optima.

**Rank selection is the data-side refinement.** With samples, `d` is chosen at a
singular-value gap. The gap must be judged against sampling noise of order
`N^{-1/2}`, with a perturbation bound (Wedin, recalled). The conditioning that
controls estimation error is `σ_d(H)`. A small `σ_d` plays the same role as a
small covariance eigenvalue in the
[binding sensitivity bound](meridian-shannon-binding-2026-11-17/RESULTS.md).

## Checks

**A. Hold/release, exact.** The model is the four-state `(c,m)` system of predictive state. Each action is followed by a
reading of `c` with flip probability `1/20`. Prefixes and suffixes are all words of length `≤ 2`, and arithmetic uses exact rationals.

- Hankel rank is **2** with `{hold}` and **4** with `{hold, release}`. These equal the coarsest closed partition sizes found there.
- The trace bit becomes visible in `H` only when `release` occurs among the tests.
- The basis realization recovered from Hankel blocks alone reproduces `f` exactly on every word up to length 5 (1,428 words across both alphabets).

**B. Rank below every lumping.** There are five states:

- `A, B, C` read 0 and then jump: `A→E0`, `B→E1`, and `C→E0 or E1` with probability ½ each.
- `E0` reads 0 forever, and `E1` reads 1 forever.

Partition refinement ends with 4 blocks: `{A,E0}`, `{B}`, `{C}`, `{E1}`. The future law of `C` is the average of those of `A` and `B`, so the Hankel rank is **3**. The rank-3 realization is exact on all words up to length 7.

**C. Samples.** The policy is open-loop, choosing `release` with probability ½. There are 1,500 trajectories of length 30, each read with flip noise `1/20`. The empirical Hankel uses action–observation windows of length 2, giving a 16×16 matrix. Its normalized singular values are approximately `1, 0.75, 0.43, 0.25, 0.025, 0.017`: a clear gap after the fourth value, matching the exact rank.

- Across 20 seeds, `σ₄/σ₁ ≥ 0.239` and `σ₅/σ₁ ≤ 0.033`.
- The check asserts the looser bounds `> 0.15` and `< 0.08`.

## Scope and limits

- **Policy.** Estimating `f` needs open-loop or known-probability actions, with importance weighting for the latter. Closed-loop data selected on hidden state biases `H`. This is the data form of the restriction in Proposition 1.
- **Acquisition is the choice of tests.** Only the rank of `H` restricted to tests you can actually run is recoverable. Adding `release` as a test is what lifts the rank from 2 to 4, which is the spectral version of the [acquisition requirement](predictive-state.md#acquisition-is-an-additional-requirement).
- **Validity.** A learned linear model can assign negative values to long words. No general efficient test for validity is assumed here.
- **Efficiency.** Spectral estimates are consistent but statistically weaker than maximum likelihood. A standard practice is spectral initialization followed by likelihood refinement.
- **Horizon.** Operator errors compound with word length, in the same way as the `Tε` path bound in predictive state.
- **Noise.** Readout noise independent across time does not raise the rank. Two-stage (instrumental-variable) regression of future features on history features is the recalled route to continuous or noisy readings (Hefny–Downey–Gordon). Kernel embeddings are another (Song et al.).

## Next useful steps

1. Replace the minor with a truncated SVD and give a finite-sample rank-selection rule with an explicit threshold.
2. Run the estimator on the [field-derived readout](field-derived-predictive-state.md) and compare its rank with the certified closed state there.
3. Decide which object the 2031 target needs: mergeable complete-state labels (partition) or forecast vectors (linear state). Where they differ, record the cost of each.

## Provenance

- Lineage, all recalled and not re-verified in this session: Ho–Kalman realization (1966); ERA (1985); N4SID (1994); observable operator models (Jaeger 2000); PSRs (Littman–Sutton–Singh 2001); Hsu–Kakade–Zhang (2009/2012); Boots–Siddiqi–Gordon (2011); Balle et al. (2014); Anandkumar et al. (2014); Hefny–Downey–Gordon (2015).
- Background survey: `research/maxent-lineage.md`. The `research/` directory is outside the checked link set.
