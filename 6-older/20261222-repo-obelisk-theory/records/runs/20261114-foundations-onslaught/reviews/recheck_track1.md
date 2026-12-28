# Recheck of track 1 (final: FIN/01_DEC_HODGE_SHADOW_KERNEL.md, FIN/track1_verify.py, FIN/ShadowKernel.lean)

Rechecker-written, 2026-11-14. I wrote none of the reviewed work and edited none of it. Files of this recheck, all in `/tmp/obelisk-foundations-onslaught-20261114/checks/`: `recheck_track1_run.out` (final script run), `recheck_track1_lean.out` (Lean compile), `recheck_track1_independent.py` / `.out` (my own rebuild), `recheck_track1_make_mutants.py`, `recheck_track1_mutant_1.py` to `_6.py` with `.out`, `recheck_track1_pasted.txt`, `recheck_track1_row435.json`.

## Verdict: residual fixes needed

The revision is sound in substance. Every major finding of both reviews is acted on, and the old wrong wording is gone from the body, the claims table and the pasted output, with the leftovers listed below. The new S8i linear algebra is right, and its numbers reproduce from my own construction. What remains is one misstatement in the plain-words section ("every landing" where the cited result covers only landings that conserve the amount), and several smaller points. Some plain-words wording says more than the evidence ("only when" where only sufficiency is shown). The lead still uses labels Will did not coin, although the review log records this finding as fixed. Some new quoted numbers are not pinned by any check.

## Runs

- `cd OUT/checks && PY FIN/track1_verify.py`: exit 0, 5.3 s wall, `SUMMARY T1: 44/44 checks passed`. The output is identical, line for line, to the output pasted in the document, except the runtime line (5.2 s here, 3.9 s pasted).
- `sh FIN/leanc.sh FIN/ShadowKernel.lean` from OUT/checks: exit 0, 34.8 s. There is no `sorry`. Both `T1Scratch.shadow_running` and `T1Scratch.div_total` depend only on `[propext, Classical.choice, Quot.sound]`. The file is byte-identical to `OUT/lean_scratch/ShadowKernel.lean`. The document's paragraph "What the Lean file proves, exactly" matches the two theorem statements. One small looseness: the theorem allows k = N−1, which is not a band, and `div_total` needs no hypothesis on e. Neither makes the paragraph wrong.
- Will's question: the 686-character quote in S8 is a verbatim substring of `quotes[0]` of `decisions.jsonl` line 435 (id `dec-20261112-84cd99e6-msg-547`).

## What changed since review, and what I found

| change | my check | result |
|---|---|---|
| S8i.1: onset = γρ(T W^s) > 1, independent of the start | read; linear algebra | confirmed (standard; needs W ≥ 0 and a dominant top value, both stated or implied) |
| S8i.2: K W Kᵀ = K P_V W P_V Kᵀ; nonzero spectrum of T W = that of D^{1/2} K W Kᵀ D^{1/2} | proof read (Kᵀ maps into V, K kills H; AB/BA); random W in my script | confirmed |
| S8i.3: two-tick decomposition | random W in my script | identity confirmed. "and not otherwise" is narrower than worded: W = I + 0.1 u hᵀ (u visible, h hidden) leaves H non-invariant, yet the route is exactly zero. Invariance is sufficient, not necessary. The "otherwise" is shown only for medium (ii-a) |
| S8i.4: equal band weights, Two points, ρ = (n+1)/2 | proof read (Kᵀ1 = 1, K1 = (n+1)/2·1, 1ᵀW = 1ᵀ, Perron); 20 random column-stochastic W, n = 5, s = 1..3 | confirmed. It needs W ≥ 0, which S8i assumes (a conserving W with negative entries gives 7.92 against 3) |
| S8i.5: worked instance 0.370305 / 0.369749 / +5.6e−4; (i) 0.367659 | own rebuild of K, medium, projections | numbers confirmed exactly. "Here the route lowers the top value slightly" is right for this instance. My sweep, outside the document, finds both signs: over 300 random media and band weights (n = 4, s = 2), the relative shift runs from −2.5% to +1.1%, negative in 189 cases and positive in 111. At the largest τ with W ≥ 0 the instance's shift is +1.0%, and at s = 8 it is +1.5%. The 0.15% of the worked instance reflects τ = 1/16 (the route is second order in τ). The document says sign and size are not tested; the plain-words "the shift was small" does not say that |
| S8i.4 check (growth rate independent of start, first states differ by 0.066) | number confirmed; mutant 4 | the check cannot tell a hidden difference from a visible one (see mutants) |
| two-reading answer to Will's question | read against S8b, S8c, S8i and F0 R18 | sound. The count reading is a plain "does not govern". The hidden-share reading is correctly limited to the linear loop, and the store-law case is marked not tested. Nothing is softened |
| switch restricted to the linear loop; store law a fold; largest value one | F0 R18 / E8 read: E8 is checked on "four conserving landings", and the proof uses column sums one | S8(b) says "every conserving landing", which is right. The plain-words line says "every landing", which is wrong for the flat Shadow, a landing that does not conserve the amount (residual 1) |
| corrected statements on where mixing starts | read S8f, S8g, S8-g2-NEG output | correct in S8f/S8g. The plain words and the S8 summary paragraph say "only when/only under" the cut-point condition, but only sufficiency is shown (hand sketch), plus failure in two media that break the condition (residual 2) |
| S8c gains relabelled and pinned; n = 3 column; top values 0.8198 / 0.7853 | own eigenvalues | all twelve gains and both top values confirmed to four decimals |
| S5-e one-sided data | own rank test, n = 2..7 | confirmed: a bijection onto the split fields; the surface channel is the across reading alone |
| S6-d-NEG, S6-c asserted, S8-e2/e3, S8-h2 asserted | read the checks and the output | as described (the S8-e table matches the pasted output entry for entry) |
| H_K standing: plain quantity outside the model, circular test dropped, "H_K under Shadow" | searched the document | done in the text. Leftover in the script's section header, which is pasted in the output: "== S7: a hidden-information number for any landing" (residual 5) |
| d'Alembert standing | read S5 | retitled; dual called the dual; "unique within this representation"; off-by-one kept; flat slice and conditional. Confirmed |
| Lean statement | compiled, read | confirmed (above) |

**Search for leftovers of the old wording** (whole document, including the table and the pasted output): "governs nothing", "exactly such circulations", "same in every direction" (only in the review log, quoted), "W-097 records", "turning dial" (only inside Will's verbatim question), "K D Kᵀ" for C-052, "forced" (only as "not forced"), "two halves" (only as "does not make ... two halves"): all gone. Leftovers: "every landing" for the largest value one (line 26); the labels in the plain-words section; "Hodge split" in the title (B17 flagged the title); the S7 header in the script output.

**Numbers in "In plain words".** The only numbers are "seven bands" (S8-f, n = 4..7, in the output) and the unquantified "small" (S8-i3b, in the output). Both are derivable from the pasted output. The header's "44 of 44" and "about 4 seconds" match.

## Planted errors

Six mutants of the final script (FIN put at the front of `sys.path` in each copy), run from OUT/checks:

| id | change | result |
|---|---|---|
| 1 | band weights (2k+1)/n² → (2k+2)/n² in S8c (first reviewer's M6, NOT CAUGHT before) | caught: S8-c1 fails, exit 1 |
| 2 | `hidden_profile` maxt 60 → 2 (first reviewer's M8, NOT CAUGHT before) | caught: S8-e2, S8-e3 fail, exit 1 |
| 3 | S8-i τ = 1/16 → 1/8 | **not caught**: 44/44, exit 0. The quoted 0.370305 / 0.369749 / +5.6e−4 become 0.381023 / 0.378805 / +2.2e−3 |
| 4 | S8-i4: the two starts differ by a visible pattern instead of a hidden one | **not caught**: 44/44, exit 0 |
| 5 | S8-i band weights 3/2 → 2 | **not caught**: 44/44, exit 0. The quoted numbers become 0.296521 / 0.296079 |
| 6 | S8-i3a: exact left-eigenvector test only for s = 1 (claimed s = 1, 2, 3) | **not caught**: 44/44, exit 0. The s = 2 eigenvalue test remains; s = 3 is then unchecked |

## Residual findings, ranked

### 1. Major. In plain words: the largest value one is claimed for every landing; the cited result covers only landings that conserve the amount
- Evidence: F0 R18 proof "Σ_l Σ_x a K_xl K_xk / feed_k = Σ_x a K_xk/feed_k = 1" uses column sums one; E8 is checked on "four conserving landings". FIN's own S8(b) says "every conserving landing". The flat Shadow of this document does not conserve the amount (names table).
- Passage: `In the store-law models the onset is a fold, and the shared-out round trip's largest value is one for every landing.`
- Replacement: `In the models with a store, where a store at zero sends nothing back, the switch comes at a finite size and no top value fixes it, and the round trip those models use has largest value one for every landing that conserves the amount.`

### 2. Minor. "Only when / only under" for the flat Shadow's first-tick leak: only sufficiency is shown
- Evidence: S8g proves (hand sketch) that the cut-point condition suffices. S8-g2-NEG shows a leak in two media that break it. Necessity is not shown.
- Passage (plain words): `that holds for the told-apart readings (half of it proved, half checked up to seven bands), but for the flat Shadow only when moving a cut point costs the same whichever end of a stretch moves.`
- Replacement: `that holds when the surface records the down and across arrivals separately (half of it proved, half checked up to seven bands); for the flat Shadow it holds when moving a cut point costs the same whichever end of a stretch moves, and it failed in the two media tested that break that condition.`
- Passage (S8): `For the flat Shadow: the first-tick leak is confined to patterns touching the surface only under the cut-point rate condition of S8g; in general it is not.`
- Replacement: `For the flat Shadow: the first-tick leak is confined to patterns touching the surface under the cut-point rate condition of S8g (sufficient, hand sketch); in the two media tested that break it, it is not.`

### 3. Minor. S8i.3: "and not otherwise" is a universal claim shown for one medium
- Evidence: in my script, W = I + 0.1 u hᵀ (u visible, h hidden) leaves the hidden space non-invariant (|P_V W P_H| = 0.021), yet the route is zero (7e−16).
- Passage: `It vanishes when H is invariant under the medium (Two points under the symmetric medium, S8d) and not otherwise (S8-i2).`
- Replacement: `It vanishes when H is invariant under the medium (Two points under the symmetric medium, S8d); under medium (ii-a) it does not (S8-i2). Invariance is sufficient for it to vanish, not necessary.`

### 4. Minor. In plain words: "the shift was small" hides that the size comes from the chosen step
- Evidence: the route is second order in τ. The worked instance uses τ = 1/16 (0.15%). At the largest τ with W ≥ 0 the same instance gives +1.0%. Random media give −2.5% to +1.1%, with both signs. S8i.5 already says sign and size are not tested; the lead does not.
- Passage: `but only when the medium acts more than once between trips, and in a worked example the shift was small.`
- Replacement: `but only when the medium acts more than once between trips; in one worked example, with a small step of the medium, the shift was small, and its size and sign in general are not tested.`

### 5. Minor. Labels Will did not coin remain in the lead and title, though B17 is logged as fixed
- Evidence: the plain-words section uses "told-apart readings", "item 6's own condition", "store-law models", "the records' linear loop", "a fold" and "shared-out round trip". The title keeps "the Hodge split", which B17 named. The review log row says "fixed: the plain-words section uses no symbols or labels".
- Passage: `The candidate number under Shadow can rise under item 6's own condition on the medium.`
- Replacement: `The candidate number under Shadow can rise under the very kind of spreading for which the approved text proves that the records' hidden information never rises.`
- Passage (title): `# What the Shadow landing cannot see, the Hodge split, the round trip, and whether hidden patterns come back`
- Replacement: `# What the Shadow landing cannot see, the round trip, and whether hidden patterns come back`
- Passage (review log): `| B17: lead uses symbols and labels Will did not coin | minor | fixed: the plain-words section uses no symbols or labels | "In plain words" |`
- Replacement: `| B17: lead uses symbols and labels Will did not coin | minor | fixed: symbols removed from the plain-words section and records' labels replaced by descriptions; the title no longer names the Hodge split | "In plain words", title |`
- Residuals 1 and 2 already replace "store-law models", "fold", "shared-out round trip" and "told-apart readings". Still to replace: `the statement that the switch is the gain times the round trip's top value above one belongs only to the records' linear loop.` should become `the statement that the switch is the gain times the round trip's top value above one belongs only to the records' loop in which each place's reply grows in proportion to what it receives.`

### 6. Minor. Script: the S7 section header still uses the old name for H_K, and it is pasted in the output
- Check id / place: `track1_verify.py` line 561, `print("== S7: a hidden-information number for any landing", flush=True)`; pasted-output line `== S7: a hidden-information number for any landing`.
- Change: print `== S7: a candidate number H_K for any landing (a plain quantity outside the model)`, and re-paste the output.

### 7. Minor. Script: the new S8-i numbers are not pinned, and S8-i4 does not test that the difference is hidden
- Evidence: mutants 3, 5 (quoted numbers move, 44/44 pass), 4 (visible difference, 44/44 pass) and 6 (s = 3 unchecked, 44/44 pass).
- Change in S8-i3b: add `abs(g_full - 0.370305) < 5e-7 and abs(g_nohid - 0.369749) < 5e-7 and abs(1 / rho[MI][0] - 0.367659) < 5e-7` to the asserted condition.
- Change in S8-i4: add `np.abs(fl(K) @ (e_b - e_a)).max() < 1e-12 and abs(differ - 0.06592) < 5e-5` to the asserted condition.
- Change in S8-i3a: compute the top eigenvalue of `Ms` numerically for each s in (1, 2, 3), and assert it equals (n+1)/2 to 1e−12.
