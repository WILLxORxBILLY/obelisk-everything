# Does self-simulation entail remembering that it happened?

[Replay the two histories](index.html) · [Lean proof](Simulation.lean) · [Exhaustive test](test.py) · [Verification](check.log) · [Obelisk trials](recovery.json)

**No for exact, causally used predictions of the system’s own next state.** One forecast can change what happens, and the resulting state can still be identical to one reached without any simulation. Both histories can keep their full ability to distinguish. The [earlier theorem](../privilege/README.md) concerned the availability of comparison one step ago. Having used that ability for a simulation is a different fact.

## A fixed rule with two histories

Take the earlier binary charges and write the pairing as $b$. I add a third stored charge $r$ as an internal reference. Its value persists in both histories. There is no external trigger, hidden clock, or saved decision. The state at each step boundary is $(x,y,r)$. The system can use temporary computations within a step. This is a deterministic state machine, with no assumption that the entire physical universe evolves by a many-to-one law.

The default move turns the left charge about the right. A second possible move continues by turning the right about the new left. When $b(x,y)=1$ and $b(y,r)=0$, the device first computes both full candidate states on temporary wires. With $z=x+y$ they are

$$L=(z,y,r),\qquad F=(z,x,r).$$

These predictions use XOR on the snapshot. The actual update uses [turns](../../Otherness-Foundations-2036/input/Plane/Transvection.lean). The device compares the predicted right charges against $r$. If their answers differ it executes $F$, otherwise it executes $L$. When the simulation gate is closed it directly executes $L$. The [implementation](test.py) evaluates predictions before committing and checks them against actual turns. Lean verifies the induced transition law. Equivalent behavior could be implemented by a simpler circuit. The internal computation is specified here, and cannot be inferred from the output alone.

Choose $b(A,B)=1$, $Z=A+B$, and $r=B$.

| Initial state | Forecasts | Selected state | State one step later |
|---|---|---|---|
| $(A,B,B)$ | $(Z,B,B)$ and $(Z,A,B)$ | $(Z,A,B)$ | $(B,A,B)$ |
| $(B,A,B)$ | None | $(Z,A,B)$ | $(B,A,B)$ |

The first run compares 0 and 1. Disabling simulation at that same input changes the outcome to $(Z,B,B)$. Inverting the decision also changes it. The second run skips simulation because its right charge already pairs to one with the reference.

The two histories now alternate between $(Z,A,B)$ and $(B,A,B)$ forever. Neither runs another simulation. Even a complete forecast of all future states and future simulation events from the merged state is identical for both pasts. No decoder of the state can recover which history contained a simulation. The previously chosen forecast happens to equal the current state. Its origin is what is missing.

## Why every changed decision has this ambiguity

For a live pair the outcome differs from bypass exactly when $b(x,r)=1$ and $b(y,r)=0$. Swapping $x,y$ closes the gate and the default move yields exactly $(x+y,x,r)$. The shared next state goes back to $(y,x,r)$ by a default move. The right charge remains $x$ in that cycle. Both moves preserve $b(x,y)$ for every input. The number of response profiles on the live pair remains four throughout.

This example keeps capacity intact to isolate memory loss. In a separate two-slot test, the system forecasts both simultaneous and sequential updating on live inputs and chooses simultaneous when their predicted capacities differ. It reaches $(z,z)$, just as an initially silent $(z,z)$ that never simulated would. This variant shows that using forecasts also permits complete internal loss under the earlier two-slot rules.

## The exact additional requirement

For histories $h$, let $R(h)$ be the surviving record and $E(h)$ the proposition that a simulation occurred before the present. A decoder exists exactly when

$$R(h)=R(k)\ \Longrightarrow\ E(h)=E(k).$$

Necessity follows by applying the decoder. For sufficiency label a record positive if any history producing it has a past simulation. Agreement makes this well-defined. This tests information availability. An actual internal mechanism must also be able to read it. The example fails even with unrestricted read access. A persistent bit updated by OR with each simulation event is sufficient and minimal as extra information for the colliding pair, holding the original dynamics fixed.

One way to infer the past without a separate event log is to require **exactly one simulation over each complete history**. If the present exactly determines whether it will simulate again, counting the current step as future, then an outstanding simulation means none has occurred yet. No outstanding simulation means it already happened. More generally a fixed finite total minus the number remaining gives the number already performed. An upper bound of one is insufficient, as the two histories show. The fixed total is an extra premise. It can exclude never-simulating histories from the comparison.

For the connection to persistence, suppose **every silent endpoint is also possible at the same observation time with no earlier simulation**. This holds if all silent starts are admitted, remain fixed and never simulate. If the record is the state and the past event is recoverable, every history with a past simulation must still have capacity. Otherwise its silent alternative would contradict recovery. This is a conditional constraint on those histories. A promise of exactly one simulation can remove the silent alternatives and cannot supply the constraint by itself. No preference or felt valence has been derived.

## Verification

Run ./check.sh with the built v6 checkout as optional argument. Lean checks the general capacity, collision, repeated bypass, record, protection and count arguments. The six-bit enumeration covers 262,144 triples. Of 64,512 simulations, 32,256 change the result relative to bypass. All 32,256 have the stated swapped alternative. The native Obelisk trials cover the 64 triples on the smallest plane and a separate 16-pair collapse test. The browser replay is restricted to the displayed example and its interventions. [Browser results](browser.log)
