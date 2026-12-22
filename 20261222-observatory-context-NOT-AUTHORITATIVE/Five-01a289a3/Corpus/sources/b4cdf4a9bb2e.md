# Must exchange remember its routing?

[Rotate the two histories](relay.html) · [Lean](Relay.lean) · [Kernel report](relay.log) · [Independent check](audit.cjs) · [Results](audit-relay.log)

## The Reconstructed Past Theorem

Fix the meaning of “preserve”. A permutation carries each input to exactly one output. That mathematical fact does not require storing a log. If a known update has an inverse expressed by exchange words $b_i$ on the output slots $d$, then the old value $c_i$ equals $\operatorname{eval}_d(b_i)$. Thus asking whether $c_i=d_j$ is a current word equality. By [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7) this target is recovered from the output diagram alone, given that inverse. See `mixed`. Known reversible gates in a known order can be undone in reverse order. This statement concerns value matching. Identical tokens would need an independent notion of identity.

## The Invisible Relay Theorem

Take the [closed quartet](Closure.md) $c=(u,b,y,x)$ with $S_{ub}$ exchanging $y,x$ and $S_{yx}$ exchanging $u,b$. The exchange axiom with Room and three distinct seeds supplies it by Closure.feedback. In the real harmonic example the values are $(\infty,0,-1,1)$. The two actions are reciprocal and negation.

Apply a single exchange to **all** slots, using their present occupants. A uses slots 2,3 as anchors. B uses 0,1. The anchors stay and the other pair swaps. All four equations persist. Hardwire B followed by A as a repeating round. Every slot changes each round, two rounds restore the tuple, and no stored history is consulted. Repetition is an allowed choice of wiring. The axiom itself does not prescribe a clock or a next operation.

The diagram contains every equality between arbitrary finite exchange words on the four indexed slots. A common exchange transports every word by the same bijection. Hence the entire diagram is unchanged at every substep, even with slot indices. Substituting any four new words preserves equality of diagrams. By iteration, any common continuation based only on these tests remains blind. Tests against a saved initial port or a readable instruction signal are outside this observation.

| History in execution order | Start | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| BABA | 0123 | 0132 | 1032 | 1023 | 0123 |
| BBBA | 0123 | 0132 | 0123 | 0132 | 1032 |

Digits track the initial occupants for the analyst. Both histories have the same first and last instruction. They are two legal schedules, not two different futures of one deterministic complete initial state with fixed instructions. If the full instruction record is available, net routing follows. If the raw tuple and its initial values are jointly available, the two endpoints differ. Reversibility is intact.

## The One Comparison Theorem

**Collision and minimum repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** Read the length and the entire sequence of prefix diagrams. Target the permutation giving the initial occupant of each final slot. The table gives equal readings with different targets. Every sufficient repair separates these two histories. Let $a$ be the parity of the A count and $n$ the length. The two swap flags are

$$ (a,\ a\oplus(n\bmod 2)). $$

The single question “does slot 0 differ from its starting value?” returns $a$. Thus two auxiliary answers are necessary and sufficient over arbitrary finite words. This counts information for net routing only. A saved comparison is an extra capability. Lean proves the formula and both bounds in packed, hidden, lower, upper and cross.

## The Control Without Deformation Theorem

Supply the retained bit as the instruction A or B at the same healthy quartet. Slot 0 receives different values under the two choices. The full data diagrams after either choice agree. Thus a genuine control effect can leave every tested data relation invariant. This result excludes the controller from the four-slot diagram. A joint observation including the controller can distinguish the branches. The autonomous BA round needs no such extra controller bit.

The [shared-center construction](Compass.md) used a mixed comparison of old and new values. A known inverse can supply that comparison. No result forces its execution or forces the outputs into the support governing later interactions. One may keep the support and the earlier [symmetric metric reading](Spacing.md) fixed. No gravitational field equation follows.

## The Held Reference Theorem

Lean proves in reference that every jointly exchange-invariant predicate on four ports and a held copy of one port stays constant under the data exchange exactly when the exchange fixes the saved value. This applies to arbitrary jointly invariant predicates, including exchange-word equalities. It assumes a copy remains available.

The sharp next problem is to characterize how much of a shared reference must be held fixed for a data action to cease being a common symmetry **of the joint network**. For the quartet, an old value fixed by a gate cannot expose that gate by word equalities because the whole enlarged state still transforms together. An old value moved by the gate reveals it by equality with its former slot. A change in this joint comparison still needs a separate link to closed transport.

Run bash relay.sh using Lean 4.36.0 and the existing local dependencies. Run node audit.cjs for the finite harmonic and SVG logic checks.
