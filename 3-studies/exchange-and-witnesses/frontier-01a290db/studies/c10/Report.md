# A local scheduler for occupied block handoffs

Assume an oriented path tiled by ordered two-carrier banks, one active, with independent classical roles on carriers. The two active roles carry a common direction. In that direction's local order write the active pair $A_l A_r$ and each passive pair $B_l B_r$. Reversing the view interchanges the subscripts. Legal contacts are exactly these directed adjacent rewrites, with primes denoting temporary roles:

```
A_r  B_l   → B_l' A_r'
A_l  B_l'  → B_l  A_l'
A_r' B_r   → B_r' A_r''
A_l' B_r'  → B_r  A_l''
A_l'' A_r'' → A_l A_r
```

The first four apply the [coherent exchange](../c08/Report.md) forward and its inverse in the reflected view. The last only rearms the roles. Even when the right active carrier reaches the next bank early, its double prime prevents a new start. At a path end one may stop, or add a pair contact that flips the direction of an unprimed active pair when its forward outward port is absent and its rear outward port exists. Port presence is endpoint wiring. There is no clock or site counter.

**Confluence and progress.** From an intact tiling there is one start, except at the end. The middle two contacts then act on disjoint pairs and leave each other enabled. They commute on roles and coherent inputs, including entangled inputs. Neither order enables the fourth contact until both have fired. The fourth enables only rearming. Thus every reachable fork joins, and after each rearm the same next block configuration and coherent map are reached. The four exchanges are the two [native words](../../native/paths.py). Any maximal sequence of actual legal contacts completes every started handoff in five contacts. If idle or ineligible attempts are allowed, weak fairness suffices: each continuously enabled pair rule eventually fires. With stopping, only a forward-end intact state is deadlocked. With reflection and at least one passive bank, there is no reachable deadlock. A lone bank has neither a handoff nor a reflection.

**Observation-controlled admission.** At an interior checkpoint replace rearming by a $D=Z_lZ_r$ readout that keeps direction for +1 and flips it for −1. The resulting roles admit the next handoff on the selected side. This requires a supplied local two-outcome instrument and a contact guard keyed to its outcome. [c09](../c09/Report.md) gives exact transport of $D$ regardless of passive state. The role projection collides on opposite $D$ eigenstates. The two Bell states $(|00\rangle+|11\rangle)/\sqrt2$ and $(|01\rangle+|10\rangle)/\sqrt2$ even agree on every single-carrier marginal. Joint pair access suffices and is necessary for this readout on arbitrary states. One binary distinction at the guard suffices and is necessary for distinct deterministic admissions. The schedule proof applies between such readouts, conditional on their outcomes. A coherent payload alone supplies no classical outcome.
