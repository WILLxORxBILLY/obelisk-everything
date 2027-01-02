# Order-only placement release v1

**This is an order-only result from saved judgments. It gives no coordinates, no interval meaning, and no qualification. Stage 1a is not complete.**

Source: `ORDER-RELEASE.json`, sealed by `INPUT-FREEZE.json`. Zero model requests. Every finding lists each judgment with its run, family, task ID, display order, response, reason, citation IDs and resolved quotes.

## Scope

| Run | Families included | Excluded |
|---|---|---|
| `placement-e2e-v1` | OpenAI, Anthropic | DeepSeek: failed the frozen raw-JSON gate |
| `placement-fresh-v1` | OpenAI, Anthropic, DeepSeek | none |

Both runs use the same 50 comparison roles with fresh wording and presentation order. Roles: **base** (a standing framework or continuing rule serving both goals), **paraphrase** (the same content, reworded), **purpose change** (the same instrument structure, serving institutional income or profit "regardless of employment or prices"), and **missing content** (an approved measure with no stated content).

Rules: agreement means OpenAI and Anthropic give the same order in both runs. DeepSeek is shown beside them, not pooled. "Insufficient" is not a tie, a win, or zero. Height comparisons with A are anchor-definition checks: A is the reference, not an expression, and the prompt names it.

## Released orders

Both admitted families, in both runs, gave each order below.

| Axis | Released order | DeepSeek (fresh-v1) |
|---|---|---|
| Height | H0 (bare transfer) < base; H0 < paraphrase | same |
| Height | base = paraphrase (no distinguishable difference) | same |
| Departure | base = S-O and paraphrase = S-O (on the reference surface) | same |
| Departure | base = paraphrase | same |
| Departure | base < purpose change; S-O < purpose change | same |
| Departure | purpose change = D-S (full departure); base < D-S; paraphrase < D-S | same |
| Global/local | S-L < base, paraphrase, purpose change < S-G | same |
| Global/local | base = paraphrase = purpose change | same |
| Output/input | S-I < base, paraphrase, purpose change < S-O | differs (see below) |
| Output/input | base = paraphrase | same |

Two construction findings follow. First, **meaning-preserving paraphrase was invariant on all four axes**, including both reversed repeats. Second, **the purpose change moved departure to the full-departure anchor while leaving global/local unchanged.**

Anchor orders also held for every family: H0 < A, S-O < D-S, S-L < S-G, S-I < S-O. The height result "A above every content" is definitional and is not content evidence.

## Not released

| Comparison | Responses | Executor source check (not qualified review) |
|---|---|---|
| Height: H0 vs purpose change | OpenAI: purpose change higher (both runs). Anthropic: H0 higher (both runs). DeepSeek: purpose change higher. | The text keeps the standing framework or rule. Anthropic lowers height because the goals are abandoned. That uses fidelity as height, against the prompt ("not ... more departing"). DeepSeek's reason cites departure. |
| Height: base vs purpose change | OpenAI: tie (both runs). Anthropic and DeepSeek: base higher. | Same confound. OpenAI's tie matches the role-based definition, but one family is not agreement. |
| Output/input: base vs purpose change | Tie in 4 of 5 family-runs. Fresh-v1 Anthropic: base more output. | Its reason treats a profit aim as not a consequence. Fidelity appears to leak into output/input. |

DeepSeek-only differences:

- **Height:** it tied A with base and paraphrase, saying "both state the same constitutive ends". It also put the purpose change above A, while its reason says it is less constitutive (a polarity contradiction).
- **Output/input:** it tied S-O with base and paraphrase, and put the purpose change above S-O. These reasons rely on the stated goals.

## Missing content

| Family | Insufficient on missing-content comparisons |
|---|---|
| OpenAI | 24 of 24 (12 per run) |
| Anthropic | 23 of 24. One e2e-v1 exception (j008: A strictly higher, "cannot be more constitutive") is unsupported by the source. |
| DeepSeek (fresh-v1) | 0 of 12. It supplied orders the source does not support. |

The missing content stays unplaced. No order is released for it.

## Interval tasks: recorded, not interval evidence

| Task | OpenAI | Anthropic | DeepSeek |
|---|---|---|---|
| Height midpoint (H0, base, A) | insufficient ×2 | insufficient ×2 | closer to A (goal-mention reason) |
| Height equal difference (paraphrase gap vs purpose-change gap) | equal ×2 | purpose gap larger ×2 | purpose gap larger |
| Departure midpoint (S-O, base, D-S) | closer to S-O ×2 | closer to S-O ×2 | closer to S-O |
| Departure equal difference | purpose gap larger ×2 | purpose gap larger ×2 | purpose gap larger |
| Global/local and output/input midpoints | insufficient | insufficient | answered |

Agreement on endpoints and ordered gaps does not establish equal intervals.

## What this does not establish

- No height, share, or angle values.
- No interval meaning and no calibrated uncertainty.
- No reviewer qualification and no expression points.
- Two families are not independent errors.
- Exposed development wording is not held-out validation.
- Numerical height has no scale under the current anchor procedure. See `../placement-identification-v2/REPORT.md`.
