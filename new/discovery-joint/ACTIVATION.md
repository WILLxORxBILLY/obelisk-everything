# Exactly how much extra actuation buys 24

[Joint-cap policies](evidence/limited.json) · [Five-turn policies](evidence/five.json) · [Per-menu audits](evidence/count.log) · [Prefix and suffix bounds](evidence/tight.log)

**One use suffices on every upgraded menu.** Across all charged extensions, any deterministic policy guaranteed to finish within 24 operations must use a nonoriginal actor on at least 576 of the 4,320 states. A single additional actor of grade 14, 39 or 49 attains that minimum, used exactly once on each of those states. This is 2/15 of the uniform bank. No assumption about mean reading optimality enters this lower bound.

| Added grade | Fewest states needing it at joint cap 24 | Fewest with cap 24, at most five turns and one use |
|---|---:|---:|
| 14, 39, 49 | 576 | 576 |
| 22, 41, 46, 53 | 768 | 768 |
| 73, 103, 146, 167, 207, 243 | 1,152 | 1,152 |
| 71, 77, 163, 178, 203, 211 | 1,152 | 1,920 |

## Necessary use before any hit

Run the [absence-priority adversary](ADVERSARY.md). It forces at least 19 readings on that very path. To finish by 24 the first three moves must therefore cover all supports, since the first forced hit must leave at least two more turns. By [delay plus two](TWO.md) even the full charged menu has no such pair. Before the third turn there have been no hits. The first use of an extra actor must be among these three moves. Every state invisible along the original prefix preceding that use follows the same all-absent record and pays for it. Even after two original moves at least 36 supports are invisible. With 16 sign assignments each this forces 576 uses across the bank. For a particular ninth actor minimize this count over its [qualifying triples](evidence/single.json). [The first two numerical columns of each three-field row](evidence/tight.log) give the actor and its lower bound in supports.

## Why six menus pay for the separate turn cap

For a fixed qualifying triple, keep the supports invisible through the second turn. All 16 sign assignments on each are still alive at entry to the third stop. If the new actor may be used only once, only original actuators remain for the final two steps. Give away every slot at every remaining stop. Test whether the whole surviving family is identifiable with those two turns. This [decision](../discovery-feedback/turn.py) splits the actual survivor set and includes arbitrary steering after every response. Failure excludes the prefix even without charging for future readings. [tight.py](tight.py) minimizes the initial incidence over the triples that pass. For the final row above, second-position use fails this test. First-position use costs at least 120 supports or 1,920 signed states. The other menus retain their original bounds.

## Construction and controls

[sparse.py](sparse.py) first attempts to limit calls to the all-miss prefix at the minimum incidence. Its fallback permits one call anywhere. [flex.py](flex.py) tests one extra turn for an early first hit. Neither reaches the minimum activation count for the six difficult menus under those restrictions. [budget.py](budget.py) reserves four operations for independent signs, charges every miss or turn against the remaining 20, and permits a sixth turn if the branch can afford it. It realizes all six missing bounds. For these six joint-cap programs there are 64 states at 24 operations. The other joint-cap programs have 16. Requiring the separate five-turn cap as well leads to [the second set](tight.py). The strings in the search logs are deterministic exploration counts, not exclusions by themselves.

[count.py](count.py) routes all signed states through each of the 38 programs. Every program identifies the full bank with maximum 19 and mean 11.5 readings. [Joint-cap costs](evidence/limited-costs.json) and [five-turn costs](evidence/five-costs.json) list readings, turns, extra uses and multiplicity. [Partial coverage](partial.py), [individual reachability](last.py) and [suffix feasibility](stem.py) are exploratory controls. Individual support reachability does not imply a single policy for a still ambiguous fibre.

## Exact price curve

Let the nonnegative reading cost be r, ordinary turn cost t, and price of the optional actor u ≥ t. The minimax bill for **each** of the 19 qualifying additions is

    19r + min(6t, 4t + u).

On the adverse path, avoiding the new actor costs at least 19 readings and six ordinary turns. Using it requires at least 19 readings, at least five turns and at least one surcharge u−t. The original policy and the five-turn single-use policy supply the two matching upper bounds. For an ineffective addition and u ≥ t, the old price 19r + 6t remains exact. Thus a two-turn price erases the gain. A charged profile described by two applications of other need not be a one-turn hardware action. If those two fusions are paid per invocation at one operation each, the original policy wins. Offline installation and discovery are additional and are accounted separately.
