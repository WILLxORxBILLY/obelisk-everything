# D · The two sides of the wire

## D1 · A clean held scan

Install one bit $u$ initially zero in **both** scalar and joined sockets. Fix the forward or inverse mode externally. Use the gate prescription below, under the specified access to continuing ports.

1. Hold the eight actual route selectors. Launch the pulses and perform the writes in order. Keep the changed originals, the decoy and the pulses. Do not read out any resident identity.
2. Compute the eight tap bits and their conjunction. For each selected term XOR its known offset into $u$. For each role XOR the product of its three selected projections of the data change into $u$. Compute, use and uncompute the product controls locally. Do this even on failure. No intermediate answer crosses the port.
3. The conjunction controls whether to apply the receiver's $!$ permutation or its permutation for $u$. This is one delivery. The new receiver address knows the parent question. During reset the release and the restored parent know the query if one was needed.
4. Undo all term instructions in reverse order, including offsets. Clear the meter computation. Reverse the **actual** writes including collisions and diversions, in descending visit order. Undo the launch differences and launches. Now the routing operands can be handed back unchanged.

The update $t\gets t+AB$ uses the turn $T_{Ae}$ on $te+Bf$ for a hyperbolic pair $[e,f]=1$. This follows by substitution for bits $A,B$. Linear projection, sum, constants, the ability to use controls reversibly and access to the specified wires must be installed. This equality alone supplies no physical port. Fixed permutations on a finite register are circuit specifications. All controls may be compiled for fixed addresses. Nothing here produces fresh clean registers, routed inputs or legal inverse access from an observation.

<!-- page -->

## D2 · An explicit bill

Use classical basis registers, with coherent control for the reference experiment. Count address capacities by multiplication for separately installed registers. Count dimension for the retained payload. Here is one layout with the local command compiled into the wiring.

| Fixed part of the held apparatus | Bits |
|---|---:|
| Eight resident data words, tags fixed in wiring | 48 |
| Eight pulses, eight writable originals and one decoy | 170 |
| Eight four-bit route controls held through local inverse | 32 |
| Eight taps and seven conjunction nodes | 15 |
| Three scalar controls and one product temporary | 4 |
| **Common subtotal** | **269** |

For this bill omission is a routed loss after launch. To represent separate first omission as well, use another code of the same four bits. XORs and controlled updates act in place. Each step of the control decomposition can be wired as a fixed reversible gate. This counts data space, including the input ports. Gate area, a sequencer if required, inaccessible support of the environment and the program description have no universal price here. There is no branch tape or readable public clock. An external signal selects the service, export or reset mode. The same modes and gate library are required on both sides of a comparison.

A scan reserves 16 forward contact slots and 16 reverse slots. For six honest forward answers that is 192 contact turns including local inverses. A missed visit still occupies its attempt. Seven term evaluations and seven inverse evaluations fit these six scans by holding the changes. This uses more local computation than six terms. A socket that can issue only one term per passage pays again for contact. For a coherent matched test require branch-private timing or fixed, externally synchronized circuit stages with unused work padded and no stop-time record. Any exposed timing is an additional output.

<!-- page -->

## D3 · Total capacity

![Four source installations](atlas/04.png)

**Corollary 18.6a.** With fixed common factor $C=2^{269}$ and a required one-bit clean latch, the sharp installed product on this architecture is $2 C D Y$ with $D,Y$ from C3. One bit is necessary for a sharp binary **latch**. No lower bound on all possible arithmetic circuits is implicit. The component bounds multiply because the sockets are independent allocations and their optima concur. Reachable joint states and integrated encodings are different costs.

For zero new calls separate and joined need $13400 C b$ and $12610 C b$. With one guaranteed reread and separate forward and reverse caps the figures are $10000 C b$ and $9700 C b$. A source overhead ratio must be strictly below $100Y_{\rm sep}/(97Y_{\rm join})$ to save capacity. One extra private bit already loses. Even in the shared design rounding each socket to whole binary registers can remove the improvement. For $b=1$ both receivers need seven bits, and both zero-reread outputs also need seven. The old refusal-free receiver pair $67,65$ likewise rounds to seven each.

<!-- page -->

## D4 · When the source must issue its own steps

**Theorem 18.7.** Give the source a universal $k$-term serial socket with arbitrary independent binary operands, $k\ge1$. It owes parity on success and a distinct sharp fault on the first $!$, possible at every position. One gate per input letter. First stop, parity and next site are autonomous. The controller must name and undo the actual operands on return, including $!$. Apply the inverse-driver and classical information contract of [17.6](../17/MEMORY.md). Allow $r_s$ additional binary answers on return, with at most $2^s$ stable answer tables. The exposed coordinates may be designed. For independent protected dimension $b_0$ put
$$
 m=\min(r_s,s,k-1),\quad g_0=1,\quad
 g_t=2^{\max(1,t-m)}\quad(1\le t\le k).
$$
The exact internal sizes without and with possible first refusal are respectively
$$
 b_0G,\qquad b_0(2G-g_k),\qquad
 G=\sum_{t=0}^k g_t=2^{k-m+1}+2m-1 .
$$

**Lower bound.** Restrict to successful prefixes. Distinct ages are orthogonal by attaching a common suffix until the older first stops. Opposite parities at one positive age separate by continuing to verdict. Each carries the payload, so this costs at least $2b_0$. With a fixed remaining suffix the return experiment distinguishes all $2^t b_0$ prefix and payload basis choices. Guessing the answers or the table succeeds with probability at least $2^{-\min(r_s,s)}$. On dimension $d$, the average success of any test on $N$ equiprobable states is at most $d/N$ by summing the traces of its effects. This gives the $b_0g_t$ bounds including the parity floor. The common fault permutation takes **all** nonfinal live supports to equally large, mutually orthogonal spaces disjoint from the live and successful spaces. Add their dimensions.

<!-- page -->

## D5 · Which inverse was purchased?

For equality keep running parity through position $m+1$ and then append the tail. At each age these are exactly the $g_t$ codes. Add a disjoint fault copy of every nonfinal code. Every letter is a partial injection, hence extends to a permutation. Carry the payload by identity. Pop the fault first when present, then the explicit tail. Reacquire successful sites $\min(t,m+1)$ through 2 in decreasing order. Invert the corresponding gates. Recover site 1 locally if reached. This proves the bound including arbitrary interruptions. The [serial controls](prices.py) construct the permutations.

The driver must actually support those inverses. A correct local guess for the last bit alone cannot erase two possible last-bit states into one blank by a closed permutation. For a concrete implementation supply a sealed original operand tape of $k$ trits, charged $3^k$, read forward in order. Expose only the stated stable coordinates to the decoder. Define inactive side positions as zero and read only prior successes. After the decoder names each operand the inverse actuator uses its **original** trit as control, which stays outside intact. Count one such inverse use per attempted term. A mismatch is outside the promise. One may instead have held authenticated signals and reproduce those same controls. Any information made available to the decoder counts toward its side budget. The isolated source price excludes that driver and its operands.

With $b_0=1$, one serial site costs four points and two cost ten or eight with zero or one available side bit respectively. Thus even before any additional tape, an installation requiring this general-purpose source socket loses the receiver saving. Single-term calls on a two-site socket can pad with a locally guaranteed zero. The parity theorem prices the socket's full specification. The particular mask pair on a reached subset need not realize all four words. Applying the serial lower bound to the held design would impose a new autonomous stop, an enlarged input set and a second delivery contract.

<!-- page -->

## D6 · What came back?

![An indistinguishable history](atlas/05.png)

The article restores local scratch and original writable positions, returns the payload with arbitrary reference and leaves the agreed durable output. Externally held route operands are returned unchanged per scan. If the offering apparatus keeps all routes, add that storage. If it changes them, its transition and possible damage to its own reference need separate accounting. No later read can reconstruct discarded route choices that produced the same refusal.

For example, omission and diversion of the first role can both produce $!$ at the root with clean final targets and identical later responses. Recovering which happened requires at least two additional alternatives for this pair or appropriate retained exterior controls. A one-bit occurrence record suffices for exactly these two known cases if captured where the choice is made. The changed original alone does not supply that bit. Without a durable release or any distinguishing exterior input the reset of two different leaves to one blank is forbidden by injectivity.

This is the distinction between charging for the **actual reply history**, authenticating the contacts that generated an accepted answer, and recovering every microscopic interaction. The first two are proved under the installation assumptions. The third is a different demand, and the switched example fails even for the identity of the initial frame.
