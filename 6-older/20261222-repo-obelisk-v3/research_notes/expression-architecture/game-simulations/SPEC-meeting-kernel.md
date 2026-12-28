# SPEC (draft): the meeting kernel

> **Read `RS-what-the-research-suggests.md` first.** It sorts each step below by what sources
> actually suggest. Only steps 3 (each against x, not the other), 7 (the agent confined away
> from scoring) and 9 (logged output for replay) rest on sources. Two citations here are wrong:
> the gain in step 3 has Gneiting–Raftery's skill-score form, which they call "generally
> improper", so P1's propriety does not cover it; and the "no absorption" row cites a
> counting-protocol observation (Doty–Eftekhari Obs. 3.3) that says nothing about absorption.

Head agent, 2026-11-30. A suggestion, not a settled design. Built on the lane notes of the fourth
pass (`C1`–`C5`) and the third (`P1`–`P4`); every borrowed piece names its note and the source's
hypotheses. Where a borrowed result's hypotheses do not hold here, it says so.

Settled inputs (his words, obelisk-v4 `README.md`, `TAGS.md`): expressions are the units; tags
gate meetings (share at least one); two that meet stay two and may each change; what crosses
carries no mark of origin; the process is Markov with one meeting as one step, depending only on
the two juxtaposed contents; no expression adjudicates another; one rule: nothing moves without a
tag change. His leans: both predict something unknown to either, on their own terms, which makes
the meeting gradable; the standard comes from a source of determinism "in via the new LLM
sessions which introduce new expressions", "out in the sense that the system itself evolves
naturally", "in via a targeted type of product … that the owner of the repo wants".

## 1. Objects

- Tag alphabet Θ, |Θ| = 12. A tag set is a 12-bit mask; τ ∈ {0,1}^12.
- Repository state T: a git tree hash (C4 F1). Expressions E(T): the expression folders. Content
  of e: c_e = T[p_e], a tree hash (content-addressed: no author, time or parent; C4 F3). Tags
  τ_e = τ(c_e), read from the expression's own files.
- Meeting graph G(T): e ~ f iff e ≠ f and τ_e AND τ_f ≠ 0 (C3; C4 F4).
- Language model with pinned weights ℳ, used only for scoring: for text y and context c,
  L(y | c) = −log₂ P_ℳ(y | c) bits (conditional code length; P4 §1, Delétang et al.). L(y) is the
  same with an empty context.
- Agent: a language-model session (the dyad's machine half), used only for integration (§3 step
  5). Its output is a random draw (vendor pages, fetched 2026-11-30: not deterministic; C4 §4).

## 2. The unknown thing: the next arriving expression

His three sources of determinism become one exogenous stream `[mine]`:

- New sessions arrive as new expressions x₁, x₂, … ("in via the new LLM sessions").
- Those sessions are started by the owner toward the product, so the stream carries the owner's
  direction ("in via a targeted … product").
- What the population does between arrivals is the system's own evolution ("out").

**The target of a meeting is the next arrival x.** At the moment two expressions are scored, x has
just arrived and neither content contains it: it is unknown to both by construction, and it is
used once, so the leakage of reused hidden targets (P2 §1: Blum–Hardt, Dwork et al.) does not
arise. This is the prequential protocol: predict the next item of the stream, then see it (P1 §2,
Dawid; Vovk).

## 3. One step (the kernel)

Triggered by an arrival x with tags τ_x.

1. **Pair.** Draw an edge (e, f) of G(T) whose shared tags meet τ_x:
   (τ_e AND τ_f AND τ_x) ≠ 0. The draw rule is a parameter σ (§6, fork F2). Several disjoint pairs
   may be drawn as a matching and run in parallel; disjoint steps commute (C4 F9, F10).
2. **Predict, each on its own terms.** Split x into chunks x₁…x_m (sections of its files). Each
   expression's prediction of chunk j is the model conditioned on that expression's content alone:
   ℓ_{e,j} = L(x_j | c_e), ℓ_{f,j} = L(x_j | c_f). Neither sees the other; neither sees anything but
   its own folder and x_j. Deterministic given ℳ (no sampling in scoring; P4 §2; bit-identity on
   Apple-silicon Metal untested).
3. **Grade, each against x, never against the other.** Normalised gain per chunk:
   g_{e,j} = clip((L(x_j) − ℓ_{e,j}) / L(x_j), −1, 1), the share of x_j's code length that e's
   content saves. This is the log score made comparable across chunks; e's grade depends only on
   (c_e, x) (P1: a proper score takes only the quoted distribution and the outcome).
4. **Compare chunk by chunk; do not aggregate.** For each j, the gap Δ_j = g_{f,j} − g_{e,j}.
   No total score is formed (lexicase principle, C5 F5: selection on separate cases preserves
   specialists; for two units the share of cases won is the quantity that matters).
5. **Transfer, both ways, upward only, in proportion to the gap.** For each chunk j:
   - if Δ_j > 0, e takes from f with probability Δ_j / 2;
   - if Δ_j < 0, f takes from e with probability −Δ_j / 2.
   Proportional imitation (Schlag 1998, P3): never imitate downward; switch probability
   proportional to the payoff gap; the only rule proved optimal under his two criteria. His
   hypotheses (bandit arms, i.i.d. payoffs, one sample per comparison) do not hold here; the rule
   is imported, not proved for this system. Both directions run in one step, so the expression
   that wins on most chunks still takes on the chunks it lost.
6. **What crosses: the part that did the predicting.** For the giver g and chunk j, the section s
   of c_g whose removal costs most: s* = argmax_s [L(x_j | c_g ∖ s) − L(x_j | c_g)]. This is
   computable and deterministic (leave-one-section-out ablation). It answers the problem no source
   solved, which part to copy (P3: no credit-assignment rule found; Rendell: demonstrators
   showing their own best "inadvertently filtering information for copiers"). The giver keeps
   its copy (conjugation, P3).
7. **Integrate, without origin.** The receiver's own agent, in a sub-session confined to the
   receiver's folder plus s* (stripped of any identifiers), rewrites the receiver's content to
   hold what s* holds in the receiver's own terms. Output c'_e. This is the within-unit
   simulation. It is the one random draw in the step; its output is logged (C4 F7).
8. **Retag.** τ'_e = τ(c'_e), τ'_f = τ(c'_f).
9. **Commit.** T' = T[p_e := c'_e][p_f := c'_f] (C4 F5), one commit, log entry
   (k, T, e, f, x, hash of inputs, model ids, c'_e, c'_f) (C4 F7). Whether a step that changed
   content but no tag is committed is the open question of §7.
10. **Admit x.** x joins E as a new expression.

Markov statement: X_{k+1} ~ P(· | X_k, x_{k+1}), and the part of the law that touches e and f
depends on (c_e, c_f, x) only. Given the arrival sequence this is a time-inhomogeneous Markov
chain driven by an exogenous input; the arrivals themselves are not modelled.

## 4. What holds, and on what

| Property | Holds because | Source and hypotheses |
|---|---|---|
| Neither adjudicates the other | each grade is a function of (own content, x) | P1, proper scoring rules |
| Target unknown to both | x did not exist in either content when scored | prequential protocol, P1 §2 |
| No leakage from reuse | each x grades once, then becomes public | P2 §1 (attack needs repeated feedback on one hidden set) |
| Stay two | step writes two folders, creates none, deletes none | C4 F5 |
| No mark of origin | content-addressed trees; s* stripped; receiver rewrites | C4 F3, F12 (history layer still records it unless squashed) |
| Replay | step deterministic given the logged agent output | C4 F7 (Schneider; Fowler) |
| Parallel rounds safe | disjoint pairs commute | C4 F9 |
| No absorption | arrivals only add (no removals) | C2 T16 (Doty–Eftekhari Obs. 3.3) |
| Variety not aggregated away | chunk-wise comparison, no total | C5 F5 (lexicase Thm 3.4) |
| Direction of transfer | upward only, proportional to gap | Schlag, P3 (hypotheses not met here) |

## 5. Cost

Per step: scoring = 2(m + 1) forward passes for gains, plus 2·S·m' passes for ablation over S
sections on the m' chunks with a transfer; integration = up to 2 agent sessions. Hosted sessions:
published anchors $1.59–$6 per agentic repository task (C4 F13). Local scoring on the owner's M4
with 24 GB: feasible for small open-weight models; not timed (P4). Unmeasured until run.

## 6. Parameters and forks (the sources do not decide these)

- **F1. Chunking of x and sectioning of c.** Files, headings, or fixed token windows.
- **F2. Pair draw σ.** Uniform over eligible edges; uniform expression then neighbour; tag-first;
  overlap-weighted. Changes outcomes (C3: 67% vs 48% overlap-1 draws); update order flips
  amplification (Hindersin–Traulsen).
- **F3. Tag-set size.** With k tags each, two share one with probability 0.08, 0.32, 0.62, 0.86,
  0.97 for k = 1…5 and always for k ≥ 7 (C3). Above five tags the gate is almost no gate.
- **F4. Pairs per arrival.** One pair, or a maximal matching of eligible pairs.
- **F5. Scoring model ℳ.** Must stay pinned; changing it changes every grade.

## 7. Known failures, from the sources

- **Style, length and overlap win, not correctness.** Code length rewards shared vocabulary and
  verbatim overlap (P4: compression distance clusters translations by translator; memorisation
  moves the number). Normalising by L(x_j) removes length, not style.
- **Self-fulfilment.** If arriving sessions read existing expressions, expressions that get read
  predict arrivals best because they shaped them: performative prediction, which converges only
  under smoothness and small sensitivity (P1 §6, Perdomo et al.).
- **Homogenisation.** Copying from the better predictor drives a population to one lineage when
  copying is whole (PBT, P3); here only sections cross and arrivals add variety, but no result
  bounds the effect.
- **Model-driven cycling.** Language-model rewrites of one unit conditioned only on itself fall
  into short cycles (C1 F13: 87% of chains, >93% revisits). Step 7 conditions on the unit plus a
  foreign section, which is the one input that is new each time.
- **The one rule as a filter.** If only tag-changing steps commit, and twelve coarse tags rarely
  flip, most steps are discarded. A threshold that is too strict stalls open-ended search (C5 F2,
  Soros et al.: dc 1.34 → 51/216 bins).
- **Untagged meaning of "unknown".** Whether x is truly unknown to an expression whose content
  was written by the same model family that wrote x is not addressed by any source read.
