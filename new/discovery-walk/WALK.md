# Moving the original chart takes exactly twelve turns at width 38

[Original dual case action](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dc788b239bac6f6f3372d34304ddbbcf7ce954a7/new/joint-acquisition-frontier/core-concordance-v1/dynamic_atlas.py) · [Permanent panel theorem](../discovery-turns/FACTORS.md) · [Earlier independent resets](../discovery-turns/REPEAT.md)

Use one continuous walk of the ten readers on the same stable unknown state. A turn by a fixed historical actor a changes every current grade v to v+B(a,v)a, with a known signed reference. Start at the original ten readers. At every stop, including the start, pay one scalar read per desired reader. Locations, moves and stops are chosen before seeing the answers. The last chart can be left in place. There is no reset, chart jump, free generated actuator, return requirement or per-reader turn horizon. Only the original eight actors are allowed. This is motion of the observation chart. Moving an unknown state forward while holding the readers fixed generally reverses the order of pullback composition.

**Theorem.** Twelve turns are necessary and sufficient to acquire 38 exact readings forcing the 4,320 identities. Nine turns suffice with 40 readings. No walk of at most eleven turns succeeds with 39 or fewer. Eight turns fail even with all readings free.

## Complete enumeration

[Generator](generate.py) derives from the ten cases and the signed bank the 135 grades, ten starting readers, original actor permutations, character difference sets and the two component families of the earlier classification. [Graph](graph.h) closes the starting chart under those permutations and obtains 12,096 unordered charts. Reader order and reference signs do not affect equality on histories. They are recoverable from the route. A step preserving the unordered chart can be removed. The next actor acts in fixed grade coordinates, and the same future sets remain attainable. Immediate reversals must be allowed because they may visit a useful chart. The preliminary [probe](prospect.cpp) omitted them and gives only witnesses. Its exploratory bounds are superseded.

On one support of 16 signed states, the record must separate a reference from each of the other fifteen. The differences exhaust all nontrivial binary characters on that support. Thus these 270 × 15 sets of eight possible distinguishing axes must all be hit. This is also sufficient because the hits then span each support, distinguishing the supports themselves. This is the equal-record force test on the actual answer fibres. No arbitrary decoder can repair a missed distinction.

[Complete search](complete.cpp) tracks the unhit differences along a prefix. For the final two turns it precomputes a 64-bit set for each chart and difference. Bit 8a+b is present exactly when those two non-stationary moves in order hit a difference still open at that chart. Intersect all required sets. Every surviving bit yields a force-capable walk. This compresses the calculation without identifying distinct histories. Since each chart has a non-stationary move, any shorter walk can be extended to the tested bound, ignoring the extra observations.

| Turns | Prefixes before last two | Successful with all available readings | Walk and 38-panel pairs |
|---:|---:|---:|---:|
| 8 | 38,080 | 0 | 0 |
| 9 | 259,216 | 164 | 0 |
| 10 | 1,777,208 | 3,610 | 0 |
| 11 | 12,218,796 | 79,576 | 0 |
| 12 | 84,255,188 | 1,657,640 | 50 |

[Counts](evidence/counts) · [All 50 pairs](evidence/paths12). The first field encodes the actors as bit indices 0 through 7, the second is the common center, and the rest are the panel grades. For each successful union, a 38-panel is contained exactly when both a 30-grade lift set and an eight-grade exterior set fit for a common center. Enumerating by the earlier theorem gives 22 distinct panels among the 50 pairs. This condition is needed only for listing all optimal pairs. The independent minimum-repair check below suffices to exclude shorter paths.

## Exact intermediate repair costs

[Repair](repair.cpp) restricts all 4,050 character differences to the actual union for every successful walk of lengths nine, ten and eleven. Take all forced singleton readings. A disjoint subfamily of remaining difference sets bounds extra readings from below. Prune only when unable to improve an already achieved bound. Otherwise pick a smallest unmet difference, branch over its possible first selected grade and exclude earlier alternatives. Every solution belongs to one branch. A branch with all differences covered supplies a real upper bound. The results at [nine](evidence/repair9.log), [ten](evidence/repair10.log) and [eleven](evidence/repair11.log) turns are all 40. The earlier [38-reading lower bound](../discovery-37/EXCLUSION.md) supplies the final horizontal part. Consequently the entire nondominated frontier consists of (9,40) and (12,38) in turns and readings.

For a positive price t per turn and r per reading, the optimum is min(9t+40r, 12t+38r). The 38-reading plan wins exactly when 3t < 2r. These prices and the observation contract are supplied. Acquisition time on a physical system is unmeasured.
