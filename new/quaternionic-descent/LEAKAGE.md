# One bit of advance information can replace the entanglement

[Protocol and assumptions](BUTTONS.md) · [Elimination and simulation](leakage.py) · [Actual signed table](buttons.json)

**Exact cost in one causal model.** Keep the fourteen settings uniform. Allow classical stations to share any prior randomness independent of the fresh choices. Give Bob one advance message from Alice depending on her setting and randomness alone. Bob otherwise receives only his ordinary stream. In this model the minimum message alphabet for perfect simulation is two. The minimum entropy of that message before Bob's script is

    h₂(1/7) = log₂ 7 − (6/7) log₂ 6 = 0.5916727785823275 bits.

This holds even conditional on the prior shared randomness. It prices the message itself, without conditioning on Bob's correlated input. It is neither a lower bound for interactive messages nor a claim about information recoverable by an observer of the wire. A fixed binary wire uses one bit per trial. Silence, timing or a refusal used as a second value also counts as a message.

## Necessity

Fix all seeds, including private ones. Perfection holds for almost every such choice simultaneously on every trial type, since the tested words form a countable set of positive masses. Each message value partitions off a set J of possible Alice settings. Use just the empty prefix. In that class the canonical terminal script for the positive question (s,x) is fixed independently of the setting. Thus Bob's answer f(s,x) is common across all occurrences of that question. Alice's byte aⱼ must obey all thirty entries (s,x,m,b) at j. In binary arithmetic,

    parity(m AND aⱼ) + f(s,x) = b,        j in J.

The coefficient m is an eight-bit selector. The sign b comes from the native ordered product. These are *necessary* equations even for an arbitrarily complex streaming controller.

[Elimination](leakage.py) puts the Alice bytes in columns 0 through 111 and the Bob bits at 112+256s+x, then pivots by highest set bit. For **each** of the fourteen possible omitted settings the other thirteen give a zero left side with right side one. In particular no class has size greater than twelve. For every seed the largest allowed mass is 6/7. Merging classes as far as that constraint allows minimizes entropy at masses 6/7 and 1/7, by concavity. Averaging over seeds, then forgetting any of them, cannot lower this bound. In particular a binary message used on only one exceptional setting cannot suffice.

## Sufficiency for the full output distribution

Send whether the setting is 0 or 1. The two classes {0,1} and {2,…,13} both solve the equations. Example Alice bytes in order are

    0, 0  |  0, 2, 178, 42, 129, 172, 154, 238, 8, 150, 85, 20.

For every entry define the Bob bit by the equation in its class. Unused questions may be filled arbitrarily. During commands Bob stores the signed pullback permutation as in [Program price](PROGRAM-PRICE.md). At stop he looks up the resulting initial question and XORs its sign into the answer. For the controller's script w followed by s(Y), the pullback of the detector is exactly the input X with the prescribed transport sign. This proves success on **all** prefixes with no indication of the cut.

Now share two independent uniform native grades t₀,t₁. In slot s add the polar comparison b(tₛ,g) to each Alice basis bit for grade g, and b(tₛ,x) to the corresponding Bob lookup at x. Linearity preserves each equation. Nondegeneracy of the actual comparison and independence of the four basis labels make the map to each nibble onto, with exactly sixteen preimages per nibble. The bytes are uniform. This is exactly the ideal Alice law because the eight commuting independent generators on a tracial pair of banks have one-dimensional joint eigenspaces. The Bob bit on each tested pair of inputs is fixed by that byte and the prescribed parity. Therefore the whole ideal joint law matches, including conditioning on each referee choice. The shared seed can be freshly supplied in advance for a finite sequence of trials.

Run `python3 -B leakage.py`. It checks all fourteen exclusions, solves both classes, reconstructs the 420 predictions on six sample prefixes and checks all 28 nibble distributions and linear identities on all 256 grades. The proof for arbitrary words uses the signed action above. This is a concrete reason to protect the causal cut even if all observed answer frequencies look perfect. It says nothing about the actual existence of such a signal in an installation.
