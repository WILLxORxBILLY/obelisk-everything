**Superseded.** My claims before they were checked. The audit broke the claw as the decider and found E6; see README.

# Claims to break: round 58, links or places (Jan 2, 2027 UTC). Not published.
Question: Ellis run 89's open fork (framework-20261223/closure/four/README.md on origin/claude/obelisk-framework-walkthrough, last section "All now hangs on one fork"): is the start made of links or of places; does the core pick one?
Files: fork/pub/Fork.lean (core, 5 results), fork/pub/native/Fork.obl (4 judgments), fork/pub/README.md, fork/pub/replay.sh.
1. Nothing in the core picks the start: any pattern of other/silent among start things is a start (the form is the adjacency over GF(2)).
2. A start of links never has a claw (x other to three that are silent to each other) [links_have_no_claw]. Old: Beineke 1970.
3. A start of places on the square net has a claw at every place [grid_has_a_claw]; same from two directions on; none on a line.
4. Comparing adds up, so when x is other to y and w, [[x,y],w] can be made iff y, w silent [silence_shows]; a claw shows as six acts [claw_shows]; [[x,y],[x,z]] can be made iff y, z other [not_claw_shows].
5. Sorts (round 55): "places here" shown by six acts, found wrong by one; "links" found wrong by six acts at one spot, never shown right by a finite past. So the fork is testable where acts reach.
6. Whitney 1932: x, y, [x,y] pairwise other can be read as three links at a point or a triangle; the core's own first three things cannot tell a point from a triangle.
