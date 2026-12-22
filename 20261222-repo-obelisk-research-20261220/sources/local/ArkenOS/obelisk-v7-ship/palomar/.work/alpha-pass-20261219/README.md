# Where Obelisk earns its cost

December 19, 2026 · [Interactive whiteboard](Board.html) · [Proof of the feedback threshold](FEEDBACK.md) · [Reading ledger](reading.tsv) · [Checks](check.log)

**The strongest result is a way to price the observation that changes a future decision.** A coarse record can hide a consequential difference. A better detector can move the first possible decision earlier. Once the decision is possible, feedback may buy accuracy. If the decision identifies the whole future response and the updates preserve distinctions, its benefit can persist indefinitely. Each implication has a separate test.

## 1. From two fields to a controller

Take a preparation x, a record R, allowed actions a and readout O. Write F(x)(w) for the answer after action word w, including the empty word. Choose which words and outputs count before optimizing. This is where the task enters.

1. **Find a collision.** If the same R occurs with two different F values, no decoder using only R can work. In the unrestricted finite case the smallest auxiliary alphabet has size maxᵣ |{F(x) : R(x)=r}|. Count distinct futures inside a record and reuse the same labels across different records. This uses the [recovery criterion](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean). It gives a capacity bound. An allowed physical operation that obtains the label is a further requirement.
2. **Price the permitted observations.** With binary linear detectors and a uniform hidden vector, the shortest XOR expression for the desired sign has length L. Independent read flips at rate p give optimal success 1/2 below L and (1+(1−2p)ᴸ)/2 at L. Adaptive strategies obey the same limit. [Proof](FEEDBACK.md) · [Lean score bound](NoisyWidth.lean) · [eight-state semantics](Semantics.lean).
3. **Buy repeats only where they help.** For d independent persistent signs, d ≥ 2, product target and single-coordinate reads at 0 < p < 1/2, feedback first wins at d+3. With r=1−2p its gain over the best fixed schedule is rᵈ(1−r²)/4 in success probability. The all-d proof is written. Lean checks the [three-sign integer recurrence and a six-read strategy](SixReads.lean). The reduction of arbitrary policies to posterior margins is in the written proof.
4. **Use the decision for every future.** The finite [reversible controller theorem](../synthesis-of-uses/Synthesis.lean) requires that each action be injective on future profiles. The new [Transfer.transport](Transfer.lean) shows how a noisy decision passes through this condition. Assume both bit values occur and b(x)=b(y) exactly when F(x)=F(y). A reversible controller can start from either predicted bit. For every transcript, its output is correct for **all words simultaneously** iff that prediction is correct. Conversely any controller's successful transcripts determine the right bit. Assign a transcript the bit of any state on which the controller is fully correct, using a default if there is none. The equivalence of profiles makes this well-defined. Taking probabilities yields identical optimal success for the two tasks, under any common acquisition model and with no later observations. [Lean log](Transfer.log).

In the checked example, three Boolean registers carry parity, and an action optionally flips the first register. All subsequent answers are the initial parity toggled by the action history. At 10% independent read error, six reads buy **84.816% probability of getting every future answer right** versus **80.208%** for the best fixed six-read schedule. This is one joint event. There is no fresh error per action. The two-state machine can flip its stored prediction directly. The population model, the correspondence to the Bellman recurrence and the probability comparison are written deductions from the checked statements.

### Why this matters to the original two fields

The local [pair-motion study](/Users/will/Developer/obelisk-v7/research/v7/pair-motion/README.md) has the same two-state action. Parallel and crossed pairings have identical separate inventory records. Idle preserves the pairing and exchange toggles it. If coincidence is readable and these are the only moves, the pairing bit suffices for every future coincidence answer. If only inventories are read, every word gives the same record, so the pairing bit is unnecessary for that task and unavailable for the richer one. The [mutual inscription study](/Users/will/Developer/obelisk-v7/research/v7/mutual-inscription/README.md) forces change by requiring both pairings to stay strict. That condition excludes valid equal inputs at the output. Neither reversible motion nor the monitoring capability follows from symmetry alone. These two local studies are untracked in the frozen checkout.

The [33-pattern controller and reciprocal policies](../c76-coherence-bridge/README.md) can preserve distinctions the interface supplies. A sampled return with identical laws in the two worlds remains blind at every finite depth. A relative phase between two addressed arms or a signed product reader changes the experiment. In [Claude's calculations](claude.md) four crossings give opposite global signs in the short-word test. Absolute probabilities alone discard that sign. In the [central-link model](/Users/will/Developer/obelisk-v6-wt/c76-fusion-2cat/obelisk-gauging-reduction/README.md) the three available bits are u, v and u XOR v XOR s. Holding the same nuisance pair across calls makes their parity the twist s. Fresh uniform nuisance bits on every call erase the signal, including under feedback. The d=3 example applies to these signed readings under the stated noise model. No assertion that all boundary futures reduce to s, or that a sampled interface creates a coherent return, is needed or justified.

## 2. Three different ways to improve a measurement

| Intervention | Result and domain | Evidence |
|---|---|---|
| Change detector menu | For T59 frequency 4,020,127 on both representative panels, one quartet cuts first access from nine calls to seven. Any single missing triangle leaves nine. At seven reads and p=0.1 the quartet raises success from 50% to 60.48576%. Repaired global width is eight. The two depth-eight counts differ by 25. | [Recompiled T59](replay.log), [guard control](controls.log), [separate expansion](verify_width.log). Noisy transfer is analytic. |
| Change schedule | At p=0.1 for three signs, read all three and repeat the first. Break a tie on the first if needed. On agreement, instead make a majority of three on the second. This buys 4.608 percentage points over fixed scheduling. | [Exact posterior checks](validate.log) and [all-d derivation](FEEDBACK.md). A Bayesian decision tree achieves this too. |
| Change the question | For exact reconstruction of an even subgraph and twist, pay the unseen graph's cycle rank plus one when every unseen component has even outgoing cut parity. Minimize over admissible menus exposing an edge. Interleaved nonlinear graph-only bits and adaptive cuts cannot beat the bound. | [Written theorem](gemini.md), [54,252 fixed cases](gemini_cuts.log). Exact recovery has a worst-case fibre obstruction. The noisy product task rewards responding to posterior uncertainty. |

[Gemini's information-theory continuation](geminitail.md) gives a fourth distinction. Two laws with identical order-two marginal and conditional Sibson summaries disagree on whether the proposed joint bound holds. Raising both component orders to three suffices for the universal order-two upper bound in the given regime. Bounding a target and recovering its actual value have different information requirements.

## 3. The empirical margin after a simple control

The [latest Rulio session](codex://threads/01a285a9-3853-78b3-a2e0-3be0459098b5) reports that parent persistence beat quadratic prediction on 25 of 30 held-out lineages, tied on three and lost on two. A separate exploratory cohort had 3,146 pairs in 60 qualifying lineages with 264 consequential changes. The strategy continues a 24-update simulation when an early trace differs from the parent. The parent trace is free in that accounting. The session reports aggregate counts without durable trajectories. The following is a new calculation on those counts, conditional on their accuracy.

| Prefix | Count-only escalations / catches | Full-detail escalations / catches | Full-detail steps | Best simple mixture at same expected steps | Additional catches |
|---|---:|---:|---:|---:|---:|
| 8 | 648 / 211 | 690 / 221 | 36,208 | 213.092 | 7.908 |
| 12 | 806 / 248 | 843 / 252 | 47,868 | 248.253 | 3.747 |

A prefix t with m escalations costs 3,146t + (24−t)m updates. Mix among stopping immediately, count-only at 8 or 12, and full simulation. At fixed expected cost the best mixture needs at most two policies because probabilities sum to one and there is one budget constraint. [Exact arithmetic](budget.py) · [output](budget.log). These are the available aggregate controls. A better simple trigger, a lineage-specific rule or a different prefix might improve them.

At 12 the extra 37 escalations find four changes. Spending the same 37 slots uniformly among the 2,340 count negatives would find 37·16/2,340 extra in expectation. At eight the comparison against the simple mixture is stronger. Full detail at eight can spend only about **0.101 extra update-equivalents per monitored prefix step** before that mixture can match its 221 catches for the same total cost, treating coarse monitoring as free. At twelve the allowance is 0.174. This is a break-even calculation. It supplies no runtime measurement or significance test.

**The best next test is the eight-update decision.** Freeze the prefix, measure actual monitoring overhead, hold out whole lineages, and make the detailed and count-only policies compete with a learned simple trigger at equal elapsed cost. Include occupied positions, which reportedly caught 215 at eight, and measure their cost. Shuffle detailed histories within matched count histories. If performance survives that shuffle, the additional geometry has no demonstrated role. Separately disable the link from an acquired answer to the action that restores future sensing capacity, then restore the resource externally. Only a loss and rescue can support that proposed maintenance mechanism.

This test inherits two hard controls from the [earlier synthesis](../ecosystem-deep-20261219/SYNTHESIS.md). A frequency cache won full-run cost on all 40 paired trials in its workload. An interval reconciler with the same endpoints tied at 6,589 calls on the IANA task. The evidence supports investigating selective acquisition and cold transfer. It leaves general computational superiority and any geometry-specific effect open.

## 4. Which mathematical results survive the handoffs?

| Result | What can be carried forward |
|---|---|
| Dual polar space | The [current 7,702-line source](/Users/will/open-probs/conceptual-proof-dual-polar-space-structure/Probe.lean) supersedes the earlier partial account. [Fresh Lean replay](dual.log) includes classification from local doilies, the 240 solutions in one orbit, optimality iff the local condition and contextuality degree 315. The file hash agreed before and after. |
| Entropy | [P13](gemini.md) has a finite two-qubit argument at s=50 giving α₁/α₂ < 4/5 in the stated convention. The proof combines a projection estimate with [rational matrix tests](gemini_star.log). It needs independent review. Its KMS generator differs from the tracial even-Clifford problem. [Further checks](gemini-more.md). |
| PPT mixtures | [Hermes](hermes.md) gives a rank-dependent rectangle estimate. A [25-dimensional example](hermes_rectangle.log) has 16 > 9 and defeats the uniform factor-one extension. Additional shared support in the optimizer family could still matter. |
| HC₄ and HC₅ | The [14-product HC₄ parity witness](gemini_hc4.log) works on all 4,096 inputs. The nine-product lower bound leaves a gap. For HC₅, [the synthesis declaration](grok-research.md) proves a cardinality identity. The separate translation-rank argument gives ≥18 products for existence with unique internal assignment, versus the separate ≥16 parity bound. [Truth-table and derivative check](grok_hc5.log). The lower-bound derivation here is written mathematics. |
| Phantom codes | [Latest source](/Users/will/open-probs/existence-and-constraints-of-additional-phantom-codes/matching/POST.md) gives a restricted length floor 5N under the stated CSS, weight, distance, permutation and coprimality hypotheses. [Replay](phantom.log) checked 348 and 41,409 integer identities and four supporting Lean lemmas. The full reduction is written. |
| Memory | [Grok](grok-hadamard.md) separates the 11-state expectation construction for nine dualities from deterministic identification of 18 alternatives. [Cursor](cursortail.md) gives rank(I−Q²) as the auxiliary real dimension for involutive dilation. Orthogonality adds a constraint. Neither quantity replaces the future-profile count. |
| Negative evidence | [Letta parent](lettaparent.md) tracks the withdrawn numerical and grid claims. [Earlier protocol](lettatail.md) permits only visible inputs. Hidden producer data would change the experiment. [Claude](claude.md) distinguishes global closure from blockwise closure in sign calculations. |

The common rule is to write the admissible input, observation, target and cost next to each theorem. Equal records with different required answers refute recovery. An explicit detector repair changes the observation. A richer hypothesis changes the input. A projection bound changes the target. Changing any one of these can be valuable, but cannot settle the original claim without a reduction.

## 5. Coverage and replay

The coverage cutoff is this pass on December 19. Active sessions can change after capture. [reading.tsv](reading.tsv) marks **146 extracted rows**, seven partial rows and 2,917 unconfirmed rows across overlapping stores. Extracted means the available public dialogue or extracted text stream was read end to end for that entry. Some contain only a progress message. Unconfirmed includes spot checks, duplicates and incidental keyword hits. These counts do not measure independent discussions or theorems. Internal reasoning, account setup, credentials, raw tool traffic and attachments are excluded. No complete cross-machine reading is claimed.

| Source | Extracted | Partial | Unconfirmed |
|---|---:|---:|---:|
| [Gemini / Antigravity](gemini.tsv) | 53 | 0 | 307 |
| [Claude](claude_sessions.tsv) | 17 | 1 | 1,575 |
| [Cursor](claude_sessions.tsv) | 11 | 0 | 70 |
| [Hermes](hermes_read.tsv) | 24 | 5 | 237 |
| [Letta](hermes_sessions.tsv) | 33 | 0 | 631 |
| [Grok Bot](grok.tsv) | 4 | 1 | 0 |
| Grok project JSONL | 4 | 0 | 28 |
| Grok SQLite | 0 | 0 | 69 |

Twenty-seven Grok project IDs and 63 Grok SQLite IDs also occur in Cursor. Immutable snapshots can miss live WAL, binary payloads and fields skipped by extractors. The Hermes reader reconstructed committed WAL pages. One additional Hermes ID came from the manual ledger. See [counts](coverage.log), [Gemini tail](geminitail.tsv), [Cursor tail](cursortail.tsv), [Letta tail](lettatail.tsv) and the [earlier corpus report](../ecosystem-deep-20261219/SYNTHESIS.md). Codex thread refreshes are separate from the table.

At inspection the frozen v7 checkout had HEAD a8768943, a local OPEN.md change and untracked mutual-inscription and pair-motion folders. All were left untouched. Inputs outside this directory can change. No external priority review was attempted.

### Replay on this machine

Check the manifest before rebuilding. The scripts use the local Lean 4.36.0 cache and earlier compiled modules. No Lake build is needed.

```sh
shasum -a 256 -c SHA256SUMS
python3.12 -B check.py
bash replay.sh
bash width_controls.sh
bash run.sh
bash semantic.sh
bash six.sh
bash transfer.sh
bash dual.sh
bash phantom.sh
```

[check.py](check.py) compares eleven calculation outputs byte for byte and checks eight saved logs. The shell scripts perform the separate fresh Lean checks. The T59 [negative control](width_controls.sh) uses the checked positive equation and intentionally rejects its opposite with a true-equals-false diagnostic. [WidthAudit](WidthAudit.lean) proves the actual missing coverage. This avoids treating a free-variable error as disproof. The proof boundary for the noisy model is specified in [FEEDBACK.md](FEEDBACK.md).
