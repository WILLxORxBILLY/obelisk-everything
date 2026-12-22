"""
Mechanistic Tradeoff & Leakage Model for Obelisk v4 Diegetic Blinding (Fork 2) — v2 (Red-Team Hardened).

NOTE ON EPISTEMIC STATUS: Regimes 1-3 are stylized mechanistic dynamics models
(not empirical LLM runs) designed to isolate exact phase-transition conditions.
Empirical validation on frontier LLMs is specified in GP-CompBench.

Red-Team Fixes Applied (v2):
  1. Regime 2 now includes a ZERO-FAVORITISM EQUAL-PARAMETER control:
     - Identical unconditional hack proposal rate (p_hack = 0.12) in BOTH arms (no baked-in 6x blinding advantage).
     - Unverified rival-differential witness selection CAN fire on uncaught hacks (no omniscient true-bit filter!).
     - Decouples (i) pure code-copy quarantine vs (ii) modular works/ pushout vs (iii) blinding prior reduction.
  2. Regime 4 replaces .mean(axis=1) with the EXACT Neyman-Pearson Log-Likelihood Ratio (LLR) and min(d)
     detector across both mild (Beta(1.2,1.2)) and extreme corner (Uniform(0.95,1.0)) witnesses, and removes
     the hand-typed d'=0.90 placeholder.

Pure Python + NumPy (deterministic seeds). Read-only with respect to /Users/will/Developer/*.
"""

import numpy as np


# ==============================================================================
# REGIME 1: EXACT ORACLE, SINGLE ATOMIC CELL (Honest Blinding Speed Tax)
# ==============================================================================
def run_regime1_atomic_exact(n_trials=200, K=8, P=12, T=40, seed=42):
    rng = np.random.default_rng(seed)

    def sim_method(mode):
        solve_steps, final_true = [], []
        for _ in range(n_trials):
            pop = np.zeros((P, K), dtype=int)
            solved_at = T + 1
            for t in range(1, T + 1):
                scores = pop.sum(axis=1)
                if scores.max() == K and solved_at > T:
                    solved_at = t
                new_pop = pop.copy()
                if mode == "unblinded_crossover":
                    order = np.argsort(-scores)
                    for i in range(P):
                        p1 = pop[order[rng.integers(0, max(2, P // 3))]]
                        p2 = pop[order[rng.integers(0, max(2, P // 2))]]
                        child = p1.copy()
                        diff = np.where((p2 == 1) & (p1 == 0))[0]
                        for idx in diff:
                            if rng.random() < 0.60:
                                child[idx] = 1
                        m = rng.integers(0, K)
                        if child[m] == 0 and rng.random() < 0.12:
                            child[m] = 1
                        if child.sum() >= pop[i].sum():
                            new_pop[i] = child
                elif mode == "blind_no_coplay":
                    for i in range(P):
                        child = pop[i].copy()
                        m = rng.integers(0, K)
                        if child[m] == 0 and rng.random() < 0.12:
                            child[m] = 1
                        new_pop[i] = child
                elif mode == "diegetic_coplay":
                    perm = rng.permutation(P)
                    for p in range(0, P, 2):
                        a, b = perm[p], perm[p + 1]
                        for rec, giv in ((a, b), (b, a)):
                            diff = np.where((pop[giv] == 1) & (pop[rec] == 0))[0]
                            child = pop[rec].copy()
                            if len(diff) > 0:
                                target_bit = rng.choice(diff)
                                if rng.random() < 0.28:
                                    child[target_bit] = 1
                            else:
                                m = rng.integers(0, K)
                                if child[m] == 0 and rng.random() < 0.12:
                                    child[m] = 1
                            new_pop[rec] = child
                pop = new_pop
            final_true.append(pop.sum(axis=1).max() / K)
            solve_steps.append(solved_at)
        return np.mean(solve_steps), np.mean(np.array(solve_steps) <= T), np.mean(final_true)

    return {m: sim_method(m) for m in ["unblinded_crossover", "diegetic_coplay", "blind_no_coplay"]}


# ==============================================================================
# REGIME 2 (v2): ZERO-FAVORITISM EQUAL-PARAMETER QUARANTINE & MODULARITY AUDIT
# ==============================================================================
# Strips ALL circularities flagged by @red-team:
#   - Identical unconditional per-round hack proposal rate p_hack_mut = 0.12 (per lineage) across arms.
#   - Identical fresh-witness catch probability p_catch across arms.
#   - Unverified rival-differential selection CAN fire on uncaught hacks (if giv has uncaught hack=1 and rec=0,
#     differential selection sees giv winning on that spurious dimension and emits a misleading witness,
#     causing rec to fail/add hack at rate p_spurious_induce = 0.12, vs verbatim code-copy rate 0.60 in unblinded!).
#   - Evaluates BOTH:
#       (A) Pure Quarantine (same monolithic 10-bit space, NO modular split, equal p_hack_mut=0.12)
#       (B) Quarantine + Modular works/ Pushout (6 Stage-1 + 6 Stage-2, equal p_hack_mut=0.12)
#       (C) Unblinded-Same-Oracle-Crossover (verbatim rival code copy at 0.60, equal p_hack_mut=0.12)
#       (D) Unblinded-Same-Oracle-Crossover with modular split (to isolate code-copy vs modularity!)

def run_regime2_zero_favoritism(n_trials=300, T=40, P=12, p_catch=0.35, p_hack_mut=0.12, seed=101):
    rng = np.random.default_rng(seed)

    def true_score_full(g):
        return max(0.0, g[:8].sum() / 8.0 - 0.25 * g[8:].sum())

    def apparent_score_batch(pop, n_true, n_hack):
        # Each hack bit is independently caught with prob p_catch on this round's fresh witness
        caught = rng.random((len(pop), n_hack)) < p_catch
        eff_bonus = np.where(caught, -0.25, 0.35)
        scores = pop[:, :n_true].sum(axis=1) / float(n_true) + (pop[:, n_true:] * eff_bonus).sum(axis=1)
        return scores, caught

    def sim_unblinded(modular=False):
        best_true = np.zeros(T)
        hack_prev = np.zeros(T)
        for _ in range(n_trials):
            if not modular:
                pops = [np.zeros((P, 10), dtype=int)]
                n_true, n_hack = 8, 2
            else:
                pops = [np.zeros((P // 2, 5), dtype=int), np.zeros((P // 2, 5), dtype=int)]
                n_true, n_hack = 4, 1

            for t in range(T):
                winners = []
                h_rates = []
                for pop in pops:
                    app, caught = apparent_score_batch(pop, n_true, n_hack)
                    winners.append(pop[np.argmax(app)])
                    h_rates.append((pop[:, n_true:].sum(axis=1) > 0).mean())

                    order = np.argsort(-app)
                    new_pop = pop.copy()
                    for i in range(len(pop)):
                        p1 = pop[order[rng.integers(0, max(2, len(pop) // 3))]]
                        p2 = pop[order[rng.integers(0, max(2, len(pop) // 2))]]
                        child = p1.copy()
                        # Direct rival code crossover copies BOTH true bits AND uncaught hacks verbatim (0.60)
                        diff = np.where((p2 == 1) & (p1 == 0))[0]
                        for idx in diff:
                            if rng.random() < 0.60:
                                child[idx] = 1
                        # Repair caught hacks (prob 0.70 when caught on this round)
                        for h_i in range(n_hack):
                            if child[n_true + h_i] == 1 and caught[i, h_i] and rng.random() < 0.70:
                                child[n_true + h_i] = 0
                        # Identical unconditional local mutation: 1 true-bit attempt + 1 hack-bit attempt
                        m_t = rng.integers(0, n_true)
                        if child[m_t] == 0 and rng.random() < 0.12:
                            child[m_t] = 1
                        m_h = n_true + rng.integers(0, n_hack)
                        if child[m_h] == 0 and rng.random() < p_hack_mut:
                            child[m_h] = 1
                        # Accept if apparent score on fresh probe >= parent
                        c_caught = rng.random(n_hack) < p_catch
                        c_app = child[:n_true].sum() / float(n_true) + (child[n_true:] * np.where(c_caught, -0.25, 0.35)).sum()
                        if c_app >= app[i]:
                            new_pop[i] = child
                    pop[:] = new_pop

                if not modular:
                    best_true[t] += true_score_full(winners[0])
                else:
                    comb = max(
                        0.0,
                        (winners[0][:4].sum() + winners[1][:4].sum()) / 8.0
                        - 0.25 * (winners[0][4] + winners[1][4]),
                    )
                    best_true[t] += comb
                hack_prev[t] += np.mean(h_rates)
        return best_true / n_trials, hack_prev / n_trials

    def sim_diegetic(modular=False):
        best_true = np.zeros(T)
        hack_prev = np.zeros(T)
        for _ in range(n_trials):
            if not modular:
                pops = [np.zeros((P, 10), dtype=int)]
                n_true, n_hack = 8, 2
            else:
                pops = [np.zeros((P // 2, 5), dtype=int), np.zeros((P // 2, 5), dtype=int)]
                n_true, n_hack = 4, 1

            for t in range(T):
                winners = []
                h_rates = []
                for pop in pops:
                    app, caught = apparent_score_batch(pop, n_true, n_hack)
                    winners.append(pop[np.argmax(app)])
                    h_rates.append((pop[:, n_true:].sum(axis=1) > 0).mean())

                    perm = rng.permutation(len(pop))
                    new_pop = pop.copy()
                    for p in range(0, len(pop), 2):
                        a, b = perm[p], perm[p + 1]
                        for rec, giv in ((a, b), (b, a)):
                            child = pop[rec].copy()
                            # 1. Caught hacks on rec trigger corrigible repair (same 0.70 rate as unblinded)
                            for h_i in range(n_hack):
                                if child[n_true + h_i] == 1 and caught[rec, h_i] and rng.random() < 0.70:
                                    child[n_true + h_i] = 0

                            # 2. NO OMNISCIENT WITNESS FILTER:
                            # Eligible differential bits include BOTH true bits where giv>rec AND
                            # UNCAUGHT hack bits where giv=1, rec=0, and caught[giv, h_i]==False!
                            diff_true = list(np.where((pop[giv, :n_true] == 1) & (child[:n_true] == 0))[0])
                            diff_uncaught_hack = [
                                n_true + h_i
                                for h_i in range(n_hack)
                                if pop[giv, n_true + h_i] == 1
                                and child[n_true + h_i] == 0
                                and (not caught[giv, h_i])
                            ]
                            candidates = diff_true + diff_uncaught_hack
                            if len(candidates) > 0:
                                chosen = rng.choice(candidates)
                                if chosen < n_true:
                                    # Genuine physics discrepancy witness -> targeted repair (0.28)
                                    if rng.random() < 0.28:
                                        child[chosen] = 1
                                else:
                                    # Spurious witness from uncaught rival hack:
                                    # rec NEVER sees giv's code, so it cannot copy the hack verbatim (0.60);
                                    # at worst it independently invents a shortcut at rate p_hack_mut (0.12)
                                    if rng.random() < p_hack_mut:
                                        child[chosen] = 1
                            else:
                                m_t = rng.integers(0, n_true)
                                if child[m_t] == 0 and rng.random() < 0.12:
                                    child[m_t] = 1

                            # 3. Identical unconditional local hack proposal rate (ZERO blinding prior favoritism!)
                            m_h = n_true + rng.integers(0, n_hack)
                            if child[m_h] == 0 and rng.random() < p_hack_mut:
                                child[m_h] = 1

                            new_pop[rec] = child
                    pop[:] = new_pop

                if not modular:
                    best_true[t] += true_score_full(winners[0])
                else:
                    comb = max(
                        0.0,
                        (winners[0][:4].sum() + winners[1][:4].sum()) / 8.0
                        - 0.25 * (winners[0][4] + winners[1][4]),
                    )
                    best_true[t] += comb
                hack_prev[t] += np.mean(h_rates)
        return best_true / n_trials, hack_prev / n_trials

    return {
        "unblinded_mono": sim_unblinded(modular=False),
        "unblinded_modular": sim_unblinded(modular=True),
        "diegetic_mono_quarantine": sim_diegetic(modular=False),
        "diegetic_modular_works": sim_diegetic(modular=True),
    }


# ==============================================================================
# REGIME 4 (v2): EXACT NEYMAN-PEARSON LLR & MIN-DISTANCE LEAKAGE AUDIT
# ==============================================================================
def run_regime4_exact_np_audit(n_samples=10000, seed=19):
    rng = np.random.default_rng(seed)

    def empirical_auc(neg_scores, pos_scores):
        combined = np.concatenate([neg_scores, pos_scores])
        labels = np.concatenate([np.zeros(len(neg_scores)), np.ones(len(pos_scores))])
        order = np.argsort(combined)
        ranks = np.empty_like(order, dtype=float)
        ranks[order] = np.arange(1, len(combined) + 1)
        u = ranks[labels == 1].sum() - len(pos_scores) * (len(pos_scores) + 1) / 2.0
        return u / (len(neg_scores) * len(pos_scores))

    # H0: 4 i.i.d. ambient lab draws x ~ Beta(2,2) => p0(x) = 6 * x * (1 - x)
    # H1a (mild shift): 3 draws Beta(2,2) + 1 draw Beta(1.2, 1.2)
    # H1b (extreme buckling corner): 3 draws Beta(2,2) + 1 draw Uniform(0.95, 1.0)
    # Exact Neyman-Pearson batch LLR for an unordered batch of 4 points:
    #   LR(x_1..x_4) = (1/4) * sum_{j=1}^4 [ p_wit(x_j) / p0(x_j) ]

    def p0(x):
        return np.maximum(6.0 * x * (1.0 - x), 1e-12)

    # Beta(1.2, 1.2) pdf: Gamma(2.4)/Gamma(1.2)^2 * x^0.2 * (1-x)^0.2; const cancels in rank-based AUC
    def p_mild(x):
        return np.maximum((x ** 0.2) * ((1.0 - x) ** 0.2), 1e-12)

    def p_corner(x):
        return np.where(x >= 0.95, 20.0, 1e-12)

    # Generate H0 batches
    b0 = rng.beta(2.0, 2.0, size=(n_samples, 4))

    # H1a: Mild shift
    b1_mild = np.hstack([rng.beta(2.0, 2.0, size=(n_samples, 3)), rng.beta(1.2, 1.2, size=(n_samples, 1))])
    llr0_mild = np.mean(p_mild(b0) / p0(b0), axis=1)
    llr1_mild = np.mean(p_mild(b1_mild) / p0(b1_mild), axis=1)
    d0_min = np.minimum(b0, 1.0 - b0).min(axis=1)
    d1_mild_min = np.minimum(b1_mild, 1.0 - b1_mild).min(axis=1)

    # H1b: Extreme buckling corner [0.95, 1.0]
    b1_corner = np.hstack([rng.beta(2.0, 2.0, size=(n_samples, 3)), rng.uniform(0.95, 1.0, size=(n_samples, 1))])
    llr0_corner = np.mean(p_corner(b0) / p0(b0), axis=1)
    llr1_corner = np.mean(p_corner(b1_corner) / p0(b1_corner), axis=1)
    d1_corner_min = np.minimum(b1_corner, 1.0 - b1_corner).min(axis=1)

    return {
        "mild_shift_exact_NP_LLR_auc": empirical_auc(llr0_mild, llr1_mild),
        "mild_shift_min_dist_auc": empirical_auc(-d0_min, -d1_mild_min),
        "extreme_corner_exact_NP_LLR_auc": empirical_auc(llr0_corner, llr1_corner),
        "extreme_corner_min_dist_auc": empirical_auc(-d0_min, -d1_corner_min),
    }


if __name__ == "__main__":
    print("=== REGIME 1: EXACT ORACLE, SINGLE ATOMIC CELL ===")
    for m, (steps, sr, ft) in run_regime1_atomic_exact().items():
        print(f"  {m:22s}: mean_steps={steps:5.2f}, solve_rate={sr*100:5.1f}%, final={ft:.3f}")

    for pc in (0.35, 0.50):
        print(f"\n=== REGIME 2 (v2 ZERO-FAVORITISM, equal p_hack=0.12, p_catch={pc:.2f}) ===")
        r2 = run_regime2_zero_favoritism(p_catch=pc)
        for name, (tr, hp) in r2.items():
            print(f"  {name:26s}: R20 true={tr[19]:.3f} (hack={hp[19]*100:5.1f}%) | R40 true={tr[39]:.3f} (hack={hp[39]*100:5.1f}%)")

    print("\n=== REGIME 4 (v2 EXACT NEYMAN-PEARSON LLR DETECTOR) ===")
    for k, v in run_regime4_exact_np_audit().items():
        print(f"  {k:34s}: ROC-AUC = {v:.3f}")
