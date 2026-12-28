# Adaptive acquisition of predictive distinctions

Research synthesis, 2026-11-16. Conditional query models above canon. The useful
question is whether a sequence of available observations resolves a predictive
distinction more cheaply than a fixed measurement plan with the same access.

The archived rotating-polarity report supplies the main constructions, including
a real adaptive saving and counterexamples to greedy information selection.
Its source key is [A1](archive/README.md#source-keys); its §§1, 5–8 and 10
are the basis of the results below.

## 1. Declare what one observation does

| Access | What remains available after a reading |
|---|---|
| Persistent state | The same unknown state can be queried again, if the read is nondestructive. |
| Fresh population sample | The next reading belongs to a new draw; joint information about the previous draw is absent. |
| Retained sample | Multiple queries can be paired on one stored object or episode. |
| Conditional sample | A sample satisfying a selected context is obtained, with the context-access cost charged. |

A population count is also different from a single bit. An ideal real-valued
count carries a precision assumption. Preserve query identities, episode
identity, preparation and action history in the transcript; they determine
which experiment was actually performed.

## 2. Exact target identification is a decision-tree problem

Let `X` be a finite set of persistent states, `g:X→Y` a target, and `Q` a
family of deterministic binary queries. Queries are noiseless, unit-cost and
do not change the state. For a nonempty consistent-state set `S`, define

```text
D(S) = 0                                      if g is constant on S
D(S) = 1 + min_q max(D(S_0), D(S_1))           otherwise
S_b = {x in S : q(x)=b}.
```

Only queries with two nonempty children enter the minimum; if no finite tree
exists, set `D(S)=∞`. Induction on `|S|` proves this is the optimal worst-case
query depth: any first query incurs the larger remaining depth, and a minimizing
choice followed by optimal subtrees attains the recurrence.

A finite strategy exists exactly when every pair with different targets is
separated by some available query. Necessity follows because identical query
responses produce identical transcripts. For sufficiency, ask one separating
query for each target-discordant pair. This establishes identifiability, while
the decision tree determines how cheap it is.

For prediction, take `g` to be a required state class or a finite label for a
declared future law. A posterior forecast can be useful without exact class
identification; it requires a loss/error formulation in place of this zero-error
criterion. Changing cost, noise or disturbance changes the optimization problem.

## 3. A concrete angular saving

Suppose one persistent angle is among `N=2^k` known equally spaced candidates.
An observation reports membership in a chosen half-open semicircle. Orientations
can be controlled exactly and repeated readings do not change the angle.

An initial semicircle splits the candidates in half. Thereafter the survivors
occupy an arc shorter than `π`; place one endpoint at their median and the
opposite endpoint outside that arc. Repeating takes `k` queries. No binary
decision tree with smaller depth has enough leaves, so this is optimal.

By contrast, `m` fixed semicircles create at most `2m` signatures around the
circle, requiring `m≥N/2` for exact identification. This is an exponential
adaptive saving in query count for the specified persistent-state experiment.
It works on a circle without conical geometry.

For independent bit flips of probability `η<1/2`, odd-size majority batches of
`r` repeated readings give total error at most
`k exp(-2r(1/2-η)²)`. Choose an odd integer at least
`log(k/δ)/(2(1/2-η)²)` for error at most `δ`. Repetition costs `kr` readings;
candidate spacing also imposes an orientation-precision requirement.

## 4. Useful routing can have zero immediate target information

Let `J` be a uniform address among `m=2^ell` entries and let their stored bits
`V_0,…,V_(m-1)` be independent and fair. The target is `Y=V_J`; permitted
queries read an address bit or one named stored bit.

An adaptive strategy reads `ell` address bits and then the selected stored bit,
costing `ell+1`. Every address prefix has zero mutual information with `Y`,
yet routes the next query. A nonadaptive zero-error plan needs every stored bit
and every address bit, costing `m+ell`.

Conversely, for parity of `k` independent bits, every proper subset has zero
target information and both adaptive and fixed exact strategies need all `k`
bits. Synergy alone does not imply an adaptive saving. These examples explain
why greedy immediate information gain can overlook useful acquisition policies.

## 5. Sampling and context access can dominate query depth

Suppose stage `j` needs to determine a conditional Bernoulli mean's side of
`1/2`, with margin at least `Δ_j>0`. With fresh independent conditional samples,

```text
n_j = ceil(log(2k/δ)/(2Δ_j²))
```

accepted samples suffice per stage, with a union-bound failure probability at
most `δ`. If context `C_j` occurs with probability `p_j`, rejection sampling
needs `n_j/p_j` expected raw draws for that stage. A logarithmic-depth decision
tree can therefore be costly when contexts become rare or margins become small.
For adaptive paths, condition on preceding transcripts and average the path cost.
An expected draw count is not a deadline guarantee.

Record query settings, accepted and raw samples, noise repetitions, retained
objects, write/reset actions, elapsed time, precision and working memory as
separate costs. Discovering the candidate hypotheses and learning their response
labels are additional work beyond executing a tree that already knows them.

Adaptivity cannot overcome identical observation laws: if every permitted fresh
query has the same response law under two hypotheses, induction on the transcript
shows that every adaptive policy has the same transcript law under both. Retained
joint readings can change this experiment; rotating fresh marginal cuts cannot.
This connects directly to the [frontier's observation limits](../FRONTIER.md).

## 6. Use in the 2031 program

Begin with a target and allowed actions from [predictive state](predictive-state.md),
then ask which queries distinguish the necessary state classes. The
[memory models](memory-and-mediated-relations.md) suggest write-duration and
cross-response queries. The [scale/location model](scale-location-information.md)
suggests a synchronized signed witness. Each needs its actual observation law,
including disturbance and calibration, before a decision-tree advantage becomes
an experimental claim.

A useful next comparison holds access and total budget fixed across adaptive,
fixed, and generic policies. Score held-out future responses and include discovery
cost. A cone-specific claim must show how its geometry makes a query accessible,
cheaper or more reliable; equivalent transcript laws at equivalent costs can be
simulated by an equally equipped generic instrument.

## Verification

Run `python3 2031/check_adaptive_acquisition.py`. Exact finite enumeration checks
optimal angular depths and fixed-query counts for small candidate sets, an
unidentifiable target, address routing with zero target information, and parity
without an adaptivity gap. These are mathematical examples, not evidence that
the assumed sensing operations exist in a physical system.
