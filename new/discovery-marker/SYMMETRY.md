# Remove the transversal and the undo correction

[Generator](symmetric.py) · [All six roots](symmetric.json) · [Integration and lower bound](invariant.py) · [Native judgment](invariant/Symmetric.obl) · [Net](invariant/active.json)

The [first solution](HISTORY.md) used an asymmetry in history coding to choose a transversal. The following solution needs no transversal at all. Even if one erases every code and treats the two root roles and the two outside roles as indistinguishable within pairs, the policy is defined. The actual word family is reconstructed by [ordered-point transport](../discovery-self/TRANSPORT.md), before reading the archived atlas. The controller premises of that construction still apply.

## Exact invariant one-product rule

Consider a bit initially zero, updated by one product of a Boolean history predicate Q and membership of the committed letter in a set L. Pop commits the same letter as the forward edge. Denial commits none. Demand that the marker hold, that a successful pop reverse the update with no direction input, and that Q vanish on terminal histories to preclude reading the answer from those rows. Complementing either factor is not required. All histories and wires refer to the full controller, including its pop record.

* Invariance forces L to be a union of the two moving-role orbits of the root stabilizer. There are four choices.
* On every edge carrying a letter of L, the two endpoint values of Q must agree. Otherwise pop would fail to restore the old bit. Equality also holds on root-preserving renamings. Collapse those equalities. The resulting components are the orbits of prefixes after stripping their final run of L letters. Prohibit components meeting terminals.
* Each available component contributes a binary column, the parity of its selected departures on each of the eleven orbits of returns. The target comes from transporting the two occupied points. XOR the columns chosen for Q. Dynamic programming keeps the least number of positive history rows and counts the ties for each achievable answer vector. Each component is either included once or omitted. This is an exhaustive recurrence for this factored interface.

| L | Components | Allowed | Achievable answers | Matches transport |
|---|---:|---:|---:|---|
| Initial pair | 32 | 21 | 16 | No |
| Outside pair | 35 | 24 | 1,024 | Yes |
| All moving roles | 7 | 1 | 1 | No |
| None | 60 | 49 | 1 | No |

Thus the **outside pair is forced** within these assumptions, with a unique minimum-support Q of 40 histories. In archive notation its generators are ABBDECA, ABCAE, ABCDEBC and ABCDEDA. Close them under root-preserving swaps and legal trailing outside letters. Lexicographic order is used only to print orbit representatives. The answer transports under all 24 relabellings from every one of the six roots.

## Actual circuit and a sharp lower bound

The [257-product dispatcher](ROUTE.md) already exposes enough linear information internally. On the 231 valid rows, Q is an XOR of 31 existing signals and the accumulated bit is an XOR of 39. The [wire lists](invariant/test.json) were found by elimination. No extra register, role comparison, table, pop correction or update multiplexer is needed. Append the following to the original 64 outputs.

    Q, current, current XOR change(Q, committed_outside)

This costs one new product for 258 total. The three extra outputs are specified on valid states. The original 64 keep their all-input contract. The executable checks every one of the 1,848 valid state/request combinations, including all 48 silent edges. The accumulator is a history function. It is not required to give a reference order at every grade or to form the signed record together with the 60 legality classes alone.

**Even an arbitrary XOR of all existing routed wires cannot implement any invariant additive increment** on this net, regardless of intermediate meaning. Each candidate is a column on the 1,848 cases. Impose zero on every rejection and silent step, equality under reversal and the two generators of the root stabilizer, and the correct XOR along each terminal path. The 1,913 conditions on the rank-243 signal space have rank 241 with a nonzero residual. The saved witness XORs constraints to obtain zero on every available signal and one on the required values. This obstruction applies to this fixed wiring and linear readout, without the factored-interface assumption. Dropping stepwise symmetry changes the answer. The proof does not lower bound arbitrary recompilation.

At the opposite information boundary, even unbounded memory of just the per-step orbits of (grade, command) is insufficient. ABBDECADC and ABBDECCDA have the same such orbit at each step and opposite signs. They differ in how identities persist between steps. A history predicate can be invariant under simultaneous relabelling of the whole path while still observing those identities.

## Reproduce

Use the pinned runtime and a [fresh routed net](ROUTE.md). CPython 3.12.14, exit 0.

```bash
tmp=$(mktemp -d)
python3 -B symmetric.py > "$tmp/symmetric.json"
cmp symmetric.json "$tmp/symmetric.json"
OUT="$tmp/data" python3 -B invariant.py "$tmp/symmetric.json" route
diff -r invariant "$tmp/data"
```
