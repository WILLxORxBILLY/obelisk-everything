https://people.csail.mit.edu/lpk/papers/aij98-pomdp.pdf

The relevant input is usually an interaction history, not a single observation. Earlier actions affect how current evidence should be interpreted. Timestamps, execution identifiers, and sensor history can separate states that would otherwise look alike.

A partially observable model represents uncertainty about the current state with a belief:

bt(s)=P(st=s∣ht)bt​(s)=P(st​=s∣ht​)

Here _hₜ_ contains the observations and actions available through time _t_. The [POMDP framework](https://people.csail.mit.edu/lpk/papers/aij98-pomdp.pdf) describes decisions under this uncertainty, including actions that change both the world and what the agent knows about it.

We use observability in a task-relative sense: can the available history distinguish states that require different decisions? Recovering every physical or computational detail is unnecessary if the omitted distinctions never affect the appropriate action.

Memory helps when an earlier observation contains the missing information. Better inference helps when the history contains evidence the model has not extracted. Neither resolves an ambiguity between states that induce exactly the same available evidence and prior information.