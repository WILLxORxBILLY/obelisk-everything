# Seven charged turns certify the unrestricted optimum

[Six-turn free-read search](free.cpp) · [Long-horizon relaxation](horizon.cpp) · [Computed bounds](evidence/horizon.log) · [Replayed free-read witness](evidence/check.log)

**Theorem.** For exact identification of one stable member of the historical uniform bank, open moving frame, the expected number of original turns is at least **398/135**. There is no limit on readings or on the length of the adaptive path. The [previous upper witness](../discovery-feedback/MEAN.md) attains this minimum while attaining 11.5 mean and 19 worst readings, with at most six turns.

## Strip the reading price, then strip the deadline

First supply the player with all ten reader answers at every stop, including the initial stop, for free. This simulates an arbitrary sequence of individual readings by looking up only the requested slots. Known signs and slot permutations are invertible. The chart can be sorted for this search. More information never prevents simulation. The [finite search](free.cpp) imposes successful termination by turn six. It needs just 288,017 memo entries and returns 796 turns summed over the 270 supports. [Its policy](evidence/free.json) uses 55,536 actual readings summed over 4,320 signed states. This alone does not exclude allowing longer paths.

Next, after d turns reveal the full hidden identity for free even if its record remains ambiguous. Let T be the original turn count. The minimum cost in this relaxed game bounds the expectation of min(T,d) from below. This is the opposite of requiring success by a deadline.

Use the [rebuilt sign law](../discovery-feedback/JOINT.md). A history leaves the same number of sign extensions on every surviving support. A new grade outside the known span either misses, removing all incident supports, or hits and doubles the span. The two signs after a hit lead to identical future costs because each extension has the same remaining membership problem and known sign corrections. Inside the span the answer is determined. Full rank forces the answer. No partial rank can suffice since distinct sign extensions remain. All of these properties apply after steering by any sequence of past signs.

Price a subproblem by its conditional mean times the number of possible supports. Stop at full rank or zero remaining horizon. For an informative current reading, add the two subproblem prices for absence and presence, omitting impossible branches. Once nothing remains to read, pay the number of surviving supports for one turn and take the least successor value over all eight actors at horizon one lower. The recursion decreases remaining horizon or available distinctions. The code tests all moves, including stationary ones. No old tree, chargeability filter, reading bound or physical deadline enters the recurrence. The known upper cost supplies only a stopping test for increasing horizons.

| d | Lower bound on sum of min(T,d) over the signed bank | Earlier joint policy |
|---:|---:|---:|
| 1 | 4,320 | 4,320 |
| 2 | 8,640 | 8,640 |
| 3 | 10,720 | 10,720 |
| 4 | 11,872 | 11,872 |
| 5 | 12,448 | 12,512 |
| 6 | 12,704 | 12,736 |
| 7 | **12,736** | **12,736** |

The table is in signed-state units. Costs at d=5,6 are strictly smaller for the relaxed game. Seven is the first horizon at which this relaxation alone certifies the unrestricted mean. Thus for every policy the excess above 398/135 is at least E[(T−7)₊]. The inequalities extend to mixtures of always-correct policies by conditioning on the random seed.

The [reading lower bounds](../discovery-recursion/STATE.md) and [five-turn obstruction](../discovery-feedback/GAME.md) are independent of these prices. Together with the attaining policy this settles every nonnegative linear price and every componentwise monotone objective on the two means and two worst cases. A path-dependent nonlinear loss, a different prior, mandatory restoration or motion of the hidden object is a different objective.
