# What survives with no interval?

Remove the initial and final profiles, evidence of displacement, a complete record of changes, a time window, source minimization and a demand for a nonidentity update. We do not infer an executed turn from the existence of a positive comparison.

**Answer in the bare primitives.** The F20 empty trace retains the same positive comparison table, charge function, available operators, derived expressions and force judgements. It has no first token. On the same full menu the hot turn 255 on 1 and the hot turn 3 on 1 are possible single letters. The historical masks distinguish predictions about these alternatives. No primitive selects an actual extension. The 120-actor positive-only formulation does not even contain 255. The study below permits all profiles built by unrestricted other.

## Results and replay

| Question | Result |
|---|---|
| What can move if the response passes three tests? | [Only 255](#a-positive-theorem-without-any-recorded-motion), or nothing. |
| How much symmetry is required? | [Port transitivity](CLASSIFICATION.md) is necessary and sufficient in the finite separated basis model. |
| What if some positive contacts can disappear? | [Any 487 omitted tests](MARGIN.md) are safe. At 488 losses another actor is possible. |
| Can one profile ever certify a first 255? | [At exactly that threshold](TRANSIENT.md) eight states can lack any predecessor. A visit remains an extra fact. |
| What if there are hidden steps? | [One transported colour bit](MEMORY.md) suffices to reproduce all odd returns without using 255. |
| Can a beginning be read from local statistics? | [Even all blocks fail on a cycle](ORIGIN.md). A transient context changes the answer. |

[Interactive replay](Lab.html) · [Lean](Origin.lean) · [Run log](Replay.txt) · [Source and handoff](HANDOFF.md) · [Reproducible bundle](Obelisk-Unpointed-History.zip) · [SHA-256](SHA256SUMS)

Download Lab.html and open it locally. Select the transient law to inspect 254. On the right compare the three cuts of the same cycle, then change the controller to the colour bit. These are separate experiments.

![Grid of responses and an unpointed three-cycle](Preview.png)

## A positive theorem without any recorded motion

The [previous study](../last-global-bit/README.md) required specified endpoint evidence and uninterrupted observation to recognize 255. A different question makes sense before observing a single case. What **possible response laws** can survive the following three tests?

* **Local step.** On each nonzero profile x the response F(x) may stay at x or take any single effective native turn. The actor may depend arbitrarily on x. No common actor, linearity, reversibility or occurrence is presumed.
* **Positive comparisons.** If B(x,y)=1 then B(F(x),F(y))=1. No condition on silent pairs. This is a requirement on responses across possible inputs. F2 states a property of the primitive comparison itself and does not require this condition on arbitrary physical processes.
* **No privileged corner.** Translating all binary port addresses translates the response. No rotations or reflections are needed. This retains the unnumbered generating geometry. A supplied address, history or state of a controller is extra data.

**Theorem.** On the historical cube the only two maps are identity and T_c with c=255. In every compatible law, every effective move has actor 255. One moving case forces exactly 128 moving cases, all odd masks. With no moving case, identity is still admissible. Invisibility to all elementary edge readings is now a consequence. Neither it nor the [earlier minimum-change criterion](../no-selector/TURN.md) is a premise.

### Proof for every odd-dimensional cube

Use n=2^d independent port labels indexed by binary d-tuples, d odd, and the adjacency comparison. Its matrix squares to identity, since each vertex has odd degree and distinct vertices have zero or two common neighbours. Write c for the sum of all port labels. It compares positively to every port, so B(c,x) is the parity of x. Work on the full nonzero profile space.

1. If a nontrivial translation t fixes x it fixes F(x). Every pair of t-fixed profiles is silent. Indeed the translation is a fixed-point-free involution on the ports, so each invariant mask is a sum of disjoint translated pairs. For any t-fixed y the two comparisons within each pair against y coincide and cancel. Thus x cannot move. In particular every two-port sum is stationary, since some translation exchanges its two endpoints. This includes nonedges.
2. Consider the binary row of x on the ports. If a pair of entries differs then x is hot against that two-port sum. Its stationary status and the positive comparison condition require the same entries of the new row to differ. Any nonconstant binary row is determined up to complement by those inequalities. Every bit on one side must disagree with every bit on the other. The only nonzero constant-row case is c, already stationary. By separation, F(x) is x or x+c. The second option is an effective step only for odd x, and its actor must be c because an effective turn adds its actor.
3. Write F(x)=x+b(x)c on odd profiles. Along every positive pair of odd inputs positivity forces equal bits. These inputs are connected. Every odd x meets x+c. For distinct silent odd x,y the three vectors x,y,c are independent, since y=x+c would be hot. Separation gives an odd z meeting both. Thus the bit is global. Both maps satisfy all three tests by the native turn identity.

There is no update schedule in this argument. If one uses this class at every step, any first effective action, **if one exists**, has actor c. On an even input no step in the class can move. On an odd input iterating the nonidentity option gives a doubly infinite alternating solution of the local equations with no first move. This is a consistency example for local laws, not a finite F20 word. The implication does not assert that an action occurs or has a first index.

## From original operations to the two survivors

[discover.py](discover.py) first uses the [archived adapter](../intrinsic-order/swap.py) and the historical masks. Rust force recovers 64 port contacts and 2,048 movement bits. It checks all response rows. The search takes only [these rows](data/rows.json) and the translation action. For each of 45 translation orbits, enumerate every allowed destination of a representative. Extend by translation, discarding inconsistent or internally incompatible assignments. One simultaneous pairwise support pass reduces 22 singleton, 16 size-65 and 7 size-129 domains to 29 singletons and 16 binary choices. Exact backtracking visits 62 nodes and returns two maps. Only then extract the common nonzero displacement. [Search ledger](data/search.json). A general finite-domain search can be exponential in the number of orbits. This proof avoids enumerating assignments. Constructing the complete comparison table on n-bit masks already requires quadratic space in the number of masks.

[native.py](native.py) takes a separate route. The interpreter verifies silence on each translation-fixed space, giving 71 distinct stationary masks. For each of the 23 remaining orbit representatives the cases are all possible shifts. Native change and other build the predicate that a shift is hot and destroys no positive contact with a stationary witness. Force asks both values for each of the eight bits. Sixteen representatives have the sole shift 255. Seven have no moving shift. Independent enumeration distinguishes a mixed fibre from an empty one. The [two surviving laws](data/Positive.obl) pass the contact tests. [LastBit.obl](data/LastBit.obl) refuses both blanket decisions on a port. Reversed suites must fail.

[Fixed spaces](data/Fixed.obl) · [Candidate queries](data/AskGate.obl) · [Positive and negative controls](data/Fibre.obl) · [Ledger](data/native.json)


The main replay runs in a fresh directory. The actor passed to the later experiments comes from the native force fibres. Only **after** completing all experiments does the [earlier calibration](../last-global-bit/acquire.py) rerun acquisition, derive charge and ask for a covers collision on the known static port-edge bank. [Find.obl](data/Find.obl) independently yields 0 and 255. Removing this final calibration and its byte comparison leaves every main calculation intact. No result uses a performed edge trace.
