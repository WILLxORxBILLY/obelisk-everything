# Blueprint 18 · Quadratic acquisition through a bound comparison

Start with [Report 18](REPORT-18.md), [the interactive atlas](visual/index.html), [concentrated errors](WALK.md), [stochastic noise](noise/README.md) and [replay](REPLAY.md).

This directory extends [Blueprint 17](../blueprint-resident/REPORT-17.md) on its isolated branch. The [pinned paper](packet/Quadratic-acquisition.md) is a byte copy from [6908bc54](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6908bc54a24dec79622bbb145a50c59b1550a039/new/joint-acquisition-frontier). Its original links resolve at that revision. [Node output](evidence/quadratic.json) matches the archived result.

The [controller](controller.py) receives a rank, a protocol and a stream of individual response bits. The [service](service.py) issues actual [native requests](native/U8First.obl) against one fixed roster per run. [Request receipts](evidence/requests.jsonl) record both sides of each noise injection. [Setup](native/U8setup.obl), [repeated comparison](native/U8reuse.obl) and [learned replica](native/U8predict.obl) have different contracts. Each run requires the installed association and external issue. The interpreter executes data transitions. Nothing here identifies hardware outside that association.

Technical components include the [quotient split](algebra.py), [triangular code](triangles.py), [walk](walk.py), [proof modules](lean/README.md), [local and stochastic coding](noise/README.md), [native results](evidence/live.log) and [fault tests](evidence/controls.log). No original language source is changed.
