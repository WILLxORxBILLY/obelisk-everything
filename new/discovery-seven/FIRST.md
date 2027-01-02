# An attainable price for refusing the eighth movement

This first checkpoint gives a [paid seven-turn controller](first/plan.txt) and an upper bound of 2.8913265666447314 turns per warm object. It fits the [same resources](../discovery-exact/THEOREM.md) with a hard seven-turn maximum, including the original cold start. This is 4.164221077 additional turns per million objects, rounded.

[First exact row solve](first/final.cost) · [Signed audit](first/signed.log) · [Stationary checks](first/study.log)

The previous [three eight-turn paths](../discovery-tail/LAW.md) all hit for the first time at the third turn. Retain the optimistic unbounded free information comparison before that turn. Enforce the remaining four turns on the late branch, keeping a second independent counter for misses plus moves. During construction also enforce the actual residual turn limit after every earlier hit. This is a lower relaxation plus an attainment test. The reading heuristic from the parent supplies a provisional witness and has no power to rule out better competitors.

Reconstruct the geometry with prep.sh, run explore.sh and numerically sort i1.txt by the first column as plan.txt. Use i1.cost as final.cost. Run audit.sh in that output environment. The search used rounded candidate prices and solved the resulting controller equations rationally. Two representative rows required improvement in the initial pass. The exact global comparison is a separate checkpoint.
