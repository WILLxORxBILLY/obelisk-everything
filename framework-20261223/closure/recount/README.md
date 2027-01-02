# My own recounts (framework session, Jan 2, 2027)

Agent-written. These are the scratch programs behind the audit's "recounted here" and "checked here by program" notes, kept so that they can be rerun.

- `two_places.mjs`, `two_places.log`: the Finster session's four-row table, two places of five things (each five mutually other) and one link. Every entry agreed with the Finster session's.
- `one_link.mjs`, `one_link.log`: the same for all links from (1, 1) to (5, 5), one run per link (`node one_link.mjs m1 m2`). 14 of the 15 links are in the log; (3, 3) did not finish within the 15-minute limit I set for its share search. All 14 agree with the Ellis session's `closure/onei/places.log`.
- `e6_keep_one.py`, `e6_keep_one.log`: E6 mod 2 has 36 charged meanings and none silent to all; keeping one leaves 15 charged silent to it and 20 other, and the place beside it is the complete two-cell place.
- `readings_check.py`, `readings_check.log`: the Finster session's count of readings against meetings for run 101 ("Force the near"), written from its description alone. One qubit per cell; each meeting is two cells drawn blindly and one of the 720 shuffles of Sp(4,2); r readings of a random way of a random cell per meeting; 12 N meetings. It reports the mean over cells of the size of its block in the finest split of the final state (median in brackets). Run with numpy: `python3 readings_check.py` (about 10 s on four cores). It agrees with the Finster session's table within the spread of 16 runs.
- `readings_big.py`, `readings_big.log`: the same model in larger worlds (N = 128 to 1024), reporting also the share of the world in the largest block, to place the edge. It imports `readings_check.py`; run it from this folder (about 45 s on four cores).

The two `.mjs` programs use `world`, `complete` and `share` from the Ellis session's `../judge/judge.mjs`. The logs are the outputs of the runs I made then, when the import pointed at a scratch copy of that file.
