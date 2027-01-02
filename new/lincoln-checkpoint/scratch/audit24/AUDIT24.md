# Audit 24 of PROOF.md

Dec 30, 2026 (UTC). Agent-written. Every line was gone through by hand; the facts it rests on were counted (`numbers/`).

## Verdict
**The proof is right.** I found no error in the argument. Five places say too little; each has a short repair. The step you added in B6 closes a real gap in what I had written.

## Your six points
1. **Is the gap real? Yes.** AUDIT23.md says "V rises at most by the part of x_l that is new. Those parts add up to at most C log N". The weight is λ_l = u_l/X_l + θ x_l/X_l, and the second part is not new things. My text skips it. Your repair (at most θ, and Σθ ≤ log₂ N_T + R by B1) is right, and does not touch that C' is free of q.
2. **B4: holds for every power and every size, but the reason given misses a line** (repair 2). Counted for powers from −16 to 16, u from 0.0001 to 3,000, x from 1 to 30,000, also with nearly all or very few drawn: (E − 1)/a stays bounded for each power (95 at −4, 1.1 × 10⁷ at 16). The bound is reached at small u and x, not at large ones.
3. **B6, first part: holds.** For 0 ≤ D ≤ 1, e^(−D) ≤ 1 − (1 − 1/e)D. So exp((1 − 1/e) ΣE[D | F_t] − ΣD) never rises on the mean, and stays bounded in each run. That gives ΣE[D | F_t] ≤ 1.59 ΣD + R, for all T at once; 2 is safe. **C' does not depend on q:** the C of B3 is 3|K|, the C of B6 is at most 34|K|, and C_q meets only Σa_l, which goes into R.
4. **B2: holds** once all kinds of K are there, and it is used only from t₁ on. With a kind missing it can fail (it did in 123 of my drawn records), so t₁ is needed. Copies are kinds of their own and change nothing. In silent parts h, l, n all lie in one part. Items silent to all are not in K (repair 4). 18,660 pairs on random frames: no failure. B3 on the same records: no failure for q = 1, 3, 12.
5. **A2: all is measurable where it must be.** θ_t is known in F_t, so {t < τ} is; the choice of the r uses F_T only. Beats with m_t = 0 add 0 and do no harm. One event is missing in the bound (repair 1).
6. **B7 and B8: fine.** t₁ is a stopping beat, since the x_l and Q_l are known in F_t and never fall. The step of B7 holds in every run from t₁ on. Z is **not** conditioned on: it is used only to know that t₁ comes. The order of choice should be said (repair 3).

## Repairs
1. **A2.** The first term does not go to 0 in runs that stop. Put: "Let S be the runs in which the acts go on for ever and Σθ_t < ∞", and write P(S, k_T < r) for P(k_T < r).
2. **B4.** "For Z ≥ −½ use ..." leaves out what 1 + jZ does on the rest. Put: "For j > 0, (1 + Z)^j ≤ 1 + jZ + C_j(Z² + |Z|^(j+2)) for all Z ≥ −1. For j < 0 it holds for Z ≥ −½; on Z < −½ the number 1 + jZ is above 0, so without that part its mean is below 1." (X ≥ u is not needed for the moments: a ≤ 1 is.)
3. **B7.** Put: "C' is fixed first. Then take q with C'/q < δ/2. Then t₁ and R, which depend on q." And under Notation: "R may depend on q." In B5: "for each l, E[Σ a_l from t₁ on | F at t₁] ≤ 16."
4. **Notation, K.** Put: "K: the meanings of things that are other to something there. Each of them can be made: x = [[x, y], y] in meaning. Items silent to all are not in K. They are finitely many, so x_l ≥ N/(2|K|) for the commonest l once N is at least twice their number."
5. **"2 is sharp".** With m_t rounded down, a share 1/t can be 0 for ever. Put: "Take m_t = k_t/t, rounded up. The sum has no end, so nothing is left out (A1). And with p = 2 the condition says nothing, since N_{t+1} ≤ N_t + k_t ≤ N_t²."

## Checked and right as written
A1; B1 (early beats with an act are finitely many, and go into R); B3 (the mix, and (1 + 1/q)^q < 3); the step by Cauchy and Schwarz, which needs nothing about how B_h and B_l hang together; B5 (least ratio found 0.50, claimed 1/16); B6 (least ratio 0.69, claimed 1/16); the bound k ≥ 2x_h x_l − N; B8 (N^(p − 2 + δ) = N^(−(2 − p)/2)).

Not checked: the texts of Lévy, Hoeffding, Paley and Zygmund were not opened. The form used of each is the standard one.
