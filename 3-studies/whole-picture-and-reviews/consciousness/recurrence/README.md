# Does an unresolved self-comparison force a return?

[Replay the four histories](index.html) · [Lean](Recurrence.lean) · [Enumeration](test.py) · [Checks](check.log) · [Obelisk trials](recovery.json)

**No in general.** In the [earlier simulator](../simulation/README.md) a dropped turn forces another attempt on every input where simulation changed the choice. A reversal of the two turns can leave the predicted and actual charges positively related forever without another attempt. Both outcomes use the same initial state, predicted move and subsequent controller. The reversal expands the set of allowed execution faults.

## Definitions

A *return* means the system runs the simulator again, including at the very next step. *Closure* means no later activation. Agreeing with the initial forecast means actually reaching the predicted charge in the specified right slot. A single comparison against a reference is a weaker test. We will see precisely where these differ. All claims concern a deterministic discrete model.

For an arbitrary activation set $G$, let $D$ be the default evolution and $H$ the actual evolution. Require $H=D$ outside $G$. From the state $w$ immediately after an attempt,

$$
\exists n\ge0:\ H^n(w)\in G
\quad\Longleftrightarrow\quad
\exists n\ge0:\ D^n(w)\in G.
$$

Until the first hit, both evolutions take identical steps. Thus if a failed attempt at $s\in G$ does exactly $D(s)$, and $D$ has period $p$ at $s$, another activation is forced in at most $p$ steps from $s$. The successful outcome closes precisely when its default trajectory avoids $G$ forever. This proves the exact condition without putting an error test into $H$. A finite permutation as default guarantees periodicity. If the **entire** autonomous evolution is a finite permutation, every activation recurs along its unperturbed orbit, including after success. Permanent closure in that situation needs a change of assumptions.

## Why the previous device retries

Write $b$ for the alternating form. The reference $r$ stays fixed. The stored pair is live when $b(x,y)=1$. On a live pair write $z=x+y$. The default $L$ turns only the left charge, giving $(z,y)$. The forecast $F$ on the inputs of interest turns the left and then the right, giving $(z,x)$. The original simulator runs when the pair is live and $b(y,r)=0$. It selects $F$ if the two predicted right charges have different answers against $r$, and selects $L$ otherwise.

The cases where the forecast changes the decision are **exactly** $b(x,r)=1$, $b(y,r)=0$. Consequently $b(z,r)=1$. On these inputs the two answers read 10 before execution. An attempted step has three relevant outcomes.

| Execution | New pair | Reference answers | Later activation |
|---|---|---|---|
| Both turns as predicted | $(z,x)$ | 11 | Never |
| Second turn dropped | $(z,y)$ | 10 | Immediate |
| Both turns in reverse order | $(y,z)$ | 01 | Never |

For 11 and 01 the default acts forever. The right charge remains fixed. In the reversed case $b(x,z)=1$ at every later time when comparing the original prediction $x$ with the actual right charge $z$. The execution fault is a one-time intervention, with no additional blocking of later attempts. Even if a fourth slot keeps $x$ for an internal comparison, its mere availability cannot force the controller to use it. The table uses the original reference rule throughout.

The dropped turn has a stronger explanation. The complete triple after that fault is exactly the original triple transformed by a common turn about $y$,

$$
(T_yx,T_yy,T_yr)=(z,y,r).
$$

Thus *any* activation rule invariant under common turns and based only on these three charges must repeat its previous verdict. The [internal observer result](../../charge-observer/README.md) covers adaptive tests using XOR, turns and pairings. This works without assuming that the system detects a past error. Two consecutive drops return the exact original triple because $T_y$ is an involution. On these inputs, a right charge with positive reference answer can never be reached by this common turn.

## What the retry actually achieves

After one drop, the repeated computation forecasts $(x,z)$. It executes that pair and exits. The predicted right charge has changed from $x$ to $z$. The actual answer against $r$ is now 1 as originally expected, yet $b(x,z)=1$ and the right charge remains $z$ forever. Completing just the omitted turn about $z$ would have restored $x$. Restarting the whole computation changes the axis used for the right update.

The immediate exit $(z,x,r)$ and the exit after one retry $(x,z,r)$ are interchanged by the same common turn $T_y$. At their respective exit times no invariant test of the triples can tell which history occurred. This statement excludes elapsed time, saved transcripts and independently retained forecasts. A held copy of the original $x$ distinguishes the two exits by one pairing. This establishes a missing comparison for this task and makes no claim about a universal storage cost.

Agreement also permits recurrence. If both reference answers are zero on a live input, the simulation forecasts $L$ and executes it exactly. Both answers remain zero and the process repeats. This is the class where prediction leaves the default action unchanged. It exists with a nonzero reference orthogonal to the live plane in dimension at least four.

## Verification and scope

Run ./check.sh with the built Obelisk v6 checkout as its optional argument. Lean verifies the general return criterion, the periodic default implication and the displayed charge identities, including the two persistent discrepancies and exit symmetry. The [finite check](test.py) imports the original simulator. It tests all 129,024 live ordered triples on the 64-charge space, 32,256 in each reference class. It verifies each exit cycle in two steps. Obelisk Local tests recovery on the four-charge plane. Activation detects a blocked forecast perfectly in the original two-outcome experiment and fails when reversal is admitted. At exit the pairings lose the distinction between immediate completion and one retry. Adding the predicted-charge comparison restores it. [Replay checks](browser.log) cover all four histories.

This identifies a mechanism for selective return and a precise limit on interpreting it as self-evaluation. Neither a preference for agreement nor felt valence follows.
