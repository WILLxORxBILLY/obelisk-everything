# Where the seventh turns enter

Keep [the signed contract](../discovery-seven/README.md), including a single 25-operation cold trial and the hard 24-operation warm budget. Eliminate every path reaching movement seven at either start. Use the previous optimum with at most seven movements as the incremental baseline.

[Direct traversal](locate.py) of the previous controller finds [59 affected support leaves](evidence/trace) in 18 of 89 warm templates. Each has first hit at movement three. None occurs at cold start. These counts are per template. The [stationary stream](../discovery-seven/evidence/study.log) instead has 342.211112617 affected trials per million. Nothing in this traversal proves that any particular leaf is compulsory.

The first candidate calculation [retains all 4,104 chart candidates](prep.sh). It tightens the [third-movement comparison](cut.h) by requiring the remaining support branch to finish with three movements. Keep free earlier observations as a relaxation, then [demand an actual paid tree](policy.cpp) at all earlier branches too. The old constructive [six-turn screen](../discovery-budget/SCREEN.md) retained just 76 types using a prescribed reading rule. Its exclusions cannot be used in this lower comparison.

Run python3 -B locate.py to reproduce the trace. The preparation charge includes reconstruction from the historical models. The first search launched before preparation had produced the chart file and stopped at the input assertion. Its cost is retained in ledger/explore.json.
