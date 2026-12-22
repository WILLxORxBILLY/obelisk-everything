# C-090 Two numbers per band are enough at equal paces: the closure on arrivals and stores, and how it fails at unequal paces

```text
id: C-090
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemExistence.lean, Obelisk/Trunk.lean]
assumptions: [the records' trunk in continuous time (WholeSystemFlow.field, as encoded in the source's trunk_model.run), the storing-surface instrument of C-080 and C-089, under either landing with rows of K summing to one: u = a∘e, A = Kᵀu, b = max(K(clamp(σ)∘A/feed) + f, 0), φ(b) = b/(1+b), places de/dt = τ∘(γ(t)φ(b) − e), stores dσ/dt = κ(1 − clamp σ)∘A/area − λσ; the gain path γ(t) and the drive f(t) given; the store law, answer law and shared-out reply are the records' encodings, not Will's choices; for item 3, additive noise whose coefficients are functions of Z = (A, σ) alone; whether places settle at one pace is not assumed for the theory]
```

Agent-written 2026-11-14 UTC by alpha-trion for the head session `b7231f99` (**tracker #221**), on Will's typed direction to make the breakthroughs the baseline (ledger `dec-20261114-b7231f99-msg-8360`), under his rule entered by W-105 (TC-044). **A result about the instrument** (the storing-surface trunk), not about two fields meeting at a boundary. Source: `records/runs/20261114-foundations-onslaught/05_PREDICTIVE_SUFFICIENCY_DT.md`, sections P1 and P4 (session `22fdf85b`, filed under tracker #217), script `track5_verify.py` (57 of 57 pass in `RUN-LOG.md`; checks P1-CLOSE, P1-EXACT, P1-PAIR, P1-DECAY, P0-SPEC, P1-NOISE, P1-NOISE-Z, P1-NOISE-NEG, P1-RATE, P1-UNEQ, P1-SADDLE, P1-MULTI). `proved` means proved by hand in the source (existence and uniqueness from C-063 and C-080 T4; the stochastic case by a named standard theorem, not rederived) and checked by its script. **No law is chosen; nothing is adopted; what a state is in the theory is Will's.** Reviewed under the tracker by starscream (pass with changes, `records/runs/20261114-baseline-records/review.md`); the findings that touch this record are applied as dated corrections that keep the first wording visible.

## Where it comes from, and what it settles

**A picture first.** Split each place's sending into the part the surface feels (it changes what arrives at the bands) and the part it cannot feel (it moves sending between places without changing any band's arrivals, like water swirling in a basin without changing what spills over the rim). *If every place settles at the same pace*, what arrives at each band and what each band's store holds carry on by themselves, and the swirl fades on its own without ever pushing back. *If places settle at different paces*, the swirl leaks into the arrivals, and at the unstable middle state it alone can decide whether the cone lights.

## Statement

1. **Closure at equal paces.** If τ_x = τ for every place, then for any gain path and drive path dA/dt = τ(γ(t) Kᵀ(a∘φ(b(A, σ))) − A) and dσ/dt = κ(1 − clamp σ)∘A/area − λσ, a closed law on 2n numbers. So Z(t) = (A(t), σ(t)) is a function of Z(0) and the paths alone, and so is every quantity built from future arrivals and stores (the total sending Y = Σ_k A_k included). The unfelt part h = Πu (Π the projector on ker Kᵀ) obeys dh/dt = τ(γΠ(a∘φ(b(Z))) − h): two states with one Z path have unfelt parts differing by e^{−τt}Δh(0), and h never enters Z's law. At a rest, with K of rank n (as in the source's landing, whose surface rows are unit vectors), the full spectrum is Z's 2n values together with −τ repeated P − n times = dim ker Kᵀ; C-087 item 5 names landings of rank 3 at n = 4, for which this count is not claimed (*Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 8):* this first gave the count without the rank condition). (T5-1, T5-1b; P1-CLOSE to 1.2e−15, P1-EXACT in exact rationals, P1-PAIR, P1-DECAY, P0-SPEC)
2. **Groups of paces.** With m pace groups, (A^(1), …, A^(m), σ) closes on mn + n numbers. (T5-1e; P1-MULTI)
3. **With noise.** For additive noise whose coefficient matrix is a function of Z alone (the records' noise, constant on every coordinate, included), at equal paces Z is a Markov diffusion and E[F(future Z) | full state and history] = E[F | Z_t] for every bounded F. A coefficient that depends on the sendings themselves breaks it (separation 3.8e−5 with coefficient 1 + e). (T5-1c; localised strong existence and uniqueness named, not rederived)
4. **The failure at unequal paces, and its first separation.** dA/dt = γKᵀ(a∘τ∘φ(b)) − Kᵀ(τ∘u). For two states with equal Z the initial difference of dA/dt is exactly −Kᵀ[(τ − c)∘(u₁ − u₂)] for any constant c (since KᵀΔu = 0), nonzero in general, so closure fails; the separation is linear in the spread of paces to first order (ratio 1.989 per doubling at small spread; linearity beyond first order not proved); at the middle resting state (length-even, gain 3.2) three states with one Z stay put for 80 time units at equal paces, while at unequal paces (log-normal 0.5) the unfelt part alone sends one dark (0.0000) and another lit (0.5069). (T5-1d; P1-RATE to 1e−18, exact at c = −1/30, P1-UNEQ, P1-SADDLE)

In plain words: at equal paces two lists of numbers per band, arrivals and stores, say everything the surface will see next; at unequal paces they do not, by a stated amount.

## Why it matters for tests

- Against the approved sentence on state ("what the next moment depends on ... predictive sufficiency, not a minimal causal-state representation"): on the instrument at equal paces Z is predictively sufficient for every quantity built from arrivals and stores, not for individual sendings, and is not claimed minimal. Whether places settle at one pace, and what a state is in the theory, are Will's.
- It is C-088 item 1 one level up: whatever depends on the sending only through what lands cannot be moved by what the landing cannot see.

## What failed (from the source)

- The fast-places result as first worded ("the stores alone are sufficient up to O(1/τ) for every state") is false at zero sending; it holds only with positive sendings or drive and a constant that grows as the smallest arrival shrinks (T5-1f, conditional).
- "Totals alone are never enough" rests on one knife-edge example: (total sending, total store) is not sufficient in general (T5-1g).
- The expectation that a fitted full-state forecaster beats one given Z at unequal paces did not hold at the sample size used (T5-2b); the information the unfelt part adds at unequal paces is bounded above only (0.24% and 0.71% of Var Y).
- The brief's "D(t) spikes as an invariant early-warning signal at the threshold": false with the one forecaster family and three descriptions tried, on invariance and warning power (T5-3); not part of this record's statements.

## Proof status and limits

- Items 1 to 4 are proved by hand in the source and checked; the Lean underneath is the records' `WholeSystemFlow` (the law) and `WholeSystemExistence` (one run from every start, C-063); the closure itself is not in Lean. No smaller summary than the full state was found at distinct paces; checked, not proved.
- **About the instrument only**, with its store law, answer law and shared-out reply. It chooses no law and gives no meaning to any item Will holds.
