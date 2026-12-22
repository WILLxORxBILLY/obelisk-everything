# What must memory retain?

Consider a device whose first three states all display “off” and whose fourth displays “on”. One action advances the state until it reaches the fourth. A second action does nothing. The display alone loses a distinction. Starting in state 1, two advances turn it on. Starting in state 0, two advances still leave it off.

## `memory` finds the smallest deterministic machine

[Run this example](../examples/memory.json) with the following tool arguments.

```json
{
  "observations": ["off", "off", "off", "on"],
  "actions": [[1,2,3,3], [0,1,2,3]],
  "pair": [0,1]
}
```

The result has `minimum_states = 4`, `class_counts_by_depth = [2,3,4]`, and witness word `[0,0]`. The empty word distinguishes states whose observations already differ. A null word with `equivalent = true` means no finite word distinguishes the requested pair. Omit `pair` to get a one-step failure of sufficiency when one exists.

* States and actions are numbered from zero. Every supplied state is a possible initial state. Allow 1–256 states and 0–16 total deterministic actions. `actions[k][i]` gives the next state from state i under action k.
* Each observation is a string of at most 64 characters, a Boolean or an integer of absolute value at most 2⁵³ − 1. The labels `true`, `1` and `"1"` are distinct. For compound observations assign equal values the same integer ID before calling.
* `classes[i]` gives the minimal record for state i. `representatives[c]` selects a state for class c. To read c, look up `observations[representatives[c]]`. To update it under action k, use `quotient_actions[k][c]`. Both `classes` and `readout_ids` number blocks by first appearance.
* `minimum_bits` is the fixed-width capacity needed to encode a class. If the current observation is already available, `extra_bits_given_observation` is the fixed-width capacity for the largest number of distinct classes sharing one observation. These numbers count exact codes, without a probability distribution.
* `class_counts_by_depth` starts with present observations. Each step splits a class by its successors' previous classes. After k steps, two states agree precisely when every word of length at most k yields identical observations, by induction on word length. A fixed partition therefore handles every finite continuation. Any exact reusable machine must separate each distinguished pair. The quotient attains this lower bound. This assumes all actions remain available at every step.

The v6 example in `engine/dynamics/consolidation.py` reappears in `tests/test_memory.py`. On sixteen states, the two rail counts take nine values. A braid requires thirteen records. A full twist or the identity requires nine.

## `memory_cut` tests a pair before choosing the readout

Supply `states` (2–256), `actions` in the same format and a distinct `pair`. [The five-cycle](../examples/memory_cut.json) requires depth three in the worst case over nonconstant binary questions. The context can depend on the question.

For each finite word, including the empty word, connect the two states it reaches from the pair. A Boolean readout hides the pair forever exactly when constant on each connected component. With c components the output counts 2ᶜ − 2 nonconstant hiding questions as a decimal string. In the disconnected case it returns one such question. A round without mergers is conclusive because each generator then maps connected vertices to connected vertices. This implements the criterion from `memory-without-readout/Cuts.lean`.

## `memory_copies` handles a single observed difference

[Two copies and four copies](../examples/memory_copies.json) give different answers. How many states does that force? Three. More generally supply positive integer `p` and `d`, each at most 2⁵³ − 1, asserting only that Q(p) differs from Q(p+d) for nonempty blocks of identical copies. The same extension must preserve equality of records. No additional counter is available.

The exact minimum is the smaller of p+1 and the least positive integer that fails to divide d. A repeated earlier pair would force a period dividing the gap and hence equal answers. The result supplies a capped or cyclic sum table attaining the bound. Use `one_copy` as the generator and ask whether the result equals `accepting_state`. See `memory-from-composition/Copies.lean` for the counting argument.

## `memory_gates` constructs a classical simulator for two damped reflections

[The two-gate example](../examples/memory_gates.json) uses a = b = 3/4 and contrast 1/2. Four states are necessary. Setting a = 5/6 and b = 5/8 puts the model exactly on the three-state boundary.

Use positive rational strings like `"5/6"` with at most 12 digits per part. Integer 1 is also accepted for the gate strengths. Require 0 < a,b ≤ 1 and 0 < contrast ≤ 1/2. The optional `word` consists of at most sixteen letters U or V, applied left to right.

The mean coordinates transform as U(x,z) = a(x,−z) and V(x,z) = b(z,x). Each gate uses its own fixed column-stochastic table for every invocation. The four preparations are the axis points +X, +Z, −X, −Z multiplied by the contrast, in that order. In this model, three states suffice exactly when a⁻² + b⁻² ≥ 4. Otherwise four are required. This uses the positive-contrast range of v6 `ObeliskV6/Analysis/Memory/CommonMemoryFour.lean`, theorem `least_common_memory`.

The threshold, margin and final means use exact fractions. `model` contains vertex coordinates, U, V and preparation columns. The four-state diamond uses rational strings for its weights. The three-state triangle uses floating-point illustrations, including possible roundoff near zero. To reconstruct it exactly, take u = √`u_squared`, start at (√((1−u)/2), −√((1+u)/2)) and rotate twice by 120 degrees. For each target point p, its weight at vertex v is (1 + 2 v·p)/3. Apply that formula to each preparation and each transformed vertex. The construction follows `CommonMemorySuff.lean`. The Python code evaluates these results and is tested separately from the Lean proofs.
