# When a record move can act on its raw completions

The [earlier permutation argument](../../intrinsic/Transport.lean) treated a total deterministic map preserving one raw law. This extension allows actions with restricted domains and arbitrary scheduling, subject only to stationary traffic and the size constraints below. Each action is available on a **whole** record fibre or none of it. For each source record in its domain the action has one destination record. These two requirements give reusable availability and successor information. [D7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) and [F20](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) distinguish which actions are permitted, which are selected and what the record supplies. No stationarity premise follows from those rules.

## Two obstructions with the same proof

For finitely many attained records let $X_i$ be the finite nonempty set of raw completions and $n_i=\#X_i$. Let $w_{ij}\ge 0$ be traffic satisfying $\sum_j w_{ij}=\sum_j w_{ji}$ at each record. This includes stationary one-step marginals with memory. Detailed balance, equal record mass and a fixed schedule are unnecessary.

**Theorem.** Every positive-flow edge has $n_i=n_j$ under either of the following separate regimes.

1. Every used action $f:X_i\to X_j$ is injective. This includes restrictions of reversible raw moves.
2. Every used action $f:X_i\to X_j$ is surjective. In particular this holds if each deterministic action sends the uniform conditional law on its whole source fibre to the uniform law on its destination. Clearing denominators gives $\# f^{-1}(y)\,n_j=n_i$ for each destination atom $y$.

In the first regime all supported changes of size are nonnegative. Balance gives
$$
\sum_{ij}w_{ij}(n_j-n_i)=0.
$$
Every term vanishes. In the second regime reverse the flow and apply the same argument. One regime must apply consistently across the supported edges. Combining increases and decreases from different regimes defeats the argument.

In either case, $w'_{ij}=a(n_i)w_{ij}$ is balanced for any nonnegative function $a$. With positive factors and normalization this preserves conditional routing from every visited record. Thus the traffic equations leave the relative masses of two different size classes free. This rescaling concerns traffic and routing only. Extra constraints on a scheduler or on an initial law would need their own check.

## What nine bits buy

In the [packet record](../../intrinsic/packet/README.md#what-the-sign-readings-preserve) the two fibre sizes are 1 and 512. Neither regime permits any stationary exchange. For a lift of a fixed flat-to-profile move, a seed with at most $2^b$ values supplies at most $2^b$ distinct outputs. Full support needs $b\ge9$. This bound counts all input variability conditional on the chosen edge, including any scheduler choices or carried memory. If the source includes hidden memory, its fibre size must be increased accordingly.

Nine independent fair bits suffice for this single transfer. Index the 512 curved completions by the six free signs of the three observed triples and the three unobserved signs. Solve the remaining signs from the parities. The reverse action can erase the index. This construction uses an added seed and erasure. The [archived law](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L30) supplies conditional signs given history and allocation, without specifying such a transition.

As a control, give the forward transfer probability $p>0$ and the reverse transfer probability $s>0$, with both at most one and unused probability assigned to holding. Balance gives flat-to-individual-curved mass ratio $512s/p$. Even with the full seed, exactly 512 requires $p=s$. Mixing 512 deterministic constant preparations can implement the random forward action. No individual preparation is onto the curved fibre. A raw swap between one flat atom and just one curved completion fails the whole-fibre successor condition.

[Lean](Fibres.lean) proves the potential argument, both cardinality tests, traffic rescaling, uniform pushforward criterion for surjectivity, seed bound, projection and erasure examples. The scheduler interpretation and two-record control are written deductions. [Replay log](lean.log) gives the exact source hash, ten dependency reports and successful exit. Run `bash replay.sh` with `MATHLIB` set to the [prepared pinned checkout](../../Verification.md#reproduce).
