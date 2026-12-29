# How many readings can the two comparisons distinguish?

Write $P(s,t)$ for $s*t=s*(s*(t*s))$. The conjunction $P(x,y)\land P(y,x)$ is exactly [SeedSteps.Two](../bare/SeedClose.lean). All minima below count reached readings of legal trees from the two seeds. Carrying by $c$ means that its right turn preserves every active product, as in [SeedActors.By](../bare/Local.lean). The tests themselves require no carrying assumption.

| Required failure | Carrying assumed | Minimum |
|---|---|---:|
| $P(x,y)$ alone | None, or just $x$ | 5 |
| $P(x,y)$ alone | $y$, or both seeds | 6 |
| Both comparisons | None, one seed, or both | 6 |

The same bounds hold after exchanging $x,y$. In particular a failure of the conjunction needs five readings without further premises and six with both seeds carrying.

## Lower bounds

If $P(s,t)$ fails, $t$ differs from $s*(t*s)$, since equal inputs give equal outputs. These two readings have the same meaning. The tested answers are two distinct readings of the third meaning. Along with $s$, this gives five. Failure in the reverse order supplies a second reading of the meaning of $s$, giving six.

The only way to stay at five is for the fibre of $s$ to be a singleton. Suppose any carrying actor $c$ has another meaning. Write $T$ for its turn. If $t,u$ have the same meaning and are active against $s$, then $s*t=s*u$.

- When $t,u$ have the meaning of $c$, both are fixed. Put $b=s*c$. The readings $T(b), b*t, b*u$ all equal $s$ by the singleton hypothesis. Applying $T$ to $b*t=b*u$ proves the claim.
- Otherwise $T(t)=T(u)=s$, and $T$ fixes both answers. Carrying gives the equality again.

This forces $P(s,t)$ by setting $u=s*(t*s)$. More generally, if **any** fibre is a singleton and an actor outside it carries, then all rows are constant on each active input meaning. The two remaining cases have either a singleton second input or a singleton answer. This verifies the portion of the [local lower bound](../bare/LOCAL.md) needed for both comparisons.

## Sharp witnesses

At five use a single pivot $x$, states $y_0,y_1$ and $z_0,z_1$, and seed $y=y_0$. The pivot on the left exchanges $Y,Z$ preserving the bit. On the right it exchanges them complementing the bit. Products between $Y,Z$ always give $x$. Thus the right turn by $x$ carries. The two sides of $P(x,y)$ are $z_0,z_1$, while $P(y,x)$ holds. The seeds, their two ordered products and $x*(y*x)$ reach all five.

At six use the [local marker](../bare/LOCAL.md) with an independent choice for each seed order. Mark the leaves. A product is marked exactly when both inputs are marked and their meanings form a selected order of $X,Y$. For every nonempty selection all six states occur, both right seed turns carry, and precisely the selected comparisons fail. This gives either single failure or both.

## Verification

[Minimum.lean](Minimum.lean) imports `SeedClose` and uses Lean 4.15.0 core. Its lower bounds are injections from the very carriers of the examples, `Five` and `M × Bool`. They hold on the full carrier without finiteness or generation. Generation makes the counts apply to reached states. The witness theorems prove generation separately.

- `five`, `either_five` and `both_six` prove the unrestricted bounds.
- `rows`, `singleton`, `outside_six` and `seeds_six` prove the carrying bounds.
- `Five.generated`, `Five.carries`, `Five.forward` and `Five.reverse` verify the two five-state examples.
- `Marks.generated`, `Marks.seeds` and `Marks.tests` cover the six-state examples.

See [the axiom log](logs/Minimum.log). With the compiled bare modules on `LEAN_PATH`, run `lean -j2 -DwarningAsError=true Minimum.lean` from this directory.
