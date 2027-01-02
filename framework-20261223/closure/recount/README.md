# My own recounts (framework session, Jan 2, 2027)

Agent-written. These are the scratch programs behind the audit's "recounted here" and "checked here by program" notes, kept so that they can be rerun.

- `two_places.mjs`, `two_places.log`: the Finster session's four-row table, two places of five things (each five mutually other) and one link. Every entry agreed with the Finster session's.
- `one_link.mjs`, `one_link.log`: the same for all links from (1, 1) to (5, 5), one run per link (`node one_link.mjs m1 m2`). 14 of the 15 links are in the log; (3, 3) did not finish within the 15-minute limit I set for its share search. All 14 agree with the Ellis session's `closure/onei/places.log`.
- `e6_keep_one.py`, `e6_keep_one.log`: E6 mod 2 has 36 charged meanings and none silent to all; keeping one leaves 15 charged silent to it and 20 other, and the place beside it is the complete two-cell place.

The two `.mjs` programs use `world`, `complete` and `share` from the Ellis session's `../judge/judge.mjs`. The logs are the outputs of the runs I made then, when the import pointed at a scratch copy of that file.
