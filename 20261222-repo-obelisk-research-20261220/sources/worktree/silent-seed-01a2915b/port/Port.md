# A silent shared port can relay an existing charge

On the fixed star `X–Y–Z` with the spoke `Q–Y`, start at `(x,0,s,q)`, where `x` is `0` or `s` and `B(q,s)=1`. The same eight F19 crossings take either input to `(x,0,s+q,q)`. They return every carrier to its original site. The first crossing moves `q` into the silent junction and leaves zero at the donor site. The final `Z` value has acquired the independent `q` direction. This is transfer of a direction already present on the spoke. [Finite run](Port.obl) · [Per-cut data](trace.json)

## Geometry and execution

The depths of `X,Y,Z,Q` are `3/10,4/10,9/10,1`. The three ordered depth pairs `XY,YZ,YQ` satisfy `0 < u < v ≤ 1`, so each `withDepths(u,v)` is an exterior cell. Its reflection lies at `(r,h)=(u,1−v)` in the strict interior, with the two setpoint roles exchanged. This extends the previous two-field junction by one attached spoke. The incident lines and their reflected lines are checked by the native shared-port witness. The two-field geometry fixes incidence and its reflection. [Cell criterion](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/CellTouching.lean#L66) · [Field swap](/Users/will/Developer/obelisk-v7/core/Obelisk/Geometry.lean#L31) · [Previous junction](../../endogenous-01a2915b/Junction.obl)

A current charge is an occupant of a fixed site. Site identities come from the geometry. This attachment of charge values to sites is supplied and remains the same in both cases. In particular the site `Y` is a physical endpoint even when its charge equals zero. The execution menu admits both directions of F19 on each of the three arms at every current pair. An arrow `i→j` replaces the occupants `(a,b)` at the addressed sites with `(T_a b,a)`, where `T_a b=b+B(a,b)a`. The opposite arrow is its inverse. Even a charge-silent crossing physically transposes the two occupants under this action. The material labels in the data follow that transposition for auditing. They supply no read, guard or storage during execution. The ordered word is a supplied traversal. Static incidence, reversal of the description and the F19 identity leave admission and choice of traversal open. [F18](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) · [F19](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) · [F20](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md)

In both cases use the contacts

```text
Q→Y  X→Y  Y→Z  Y→Q  Y→Z  Y→X  Y→Q  Y→Z
```

`Y` is nonzero after steps 1, 3, 6 and 7 when `x=0` and 1, 2, 3, 5, 6 and 7 when `x=s`. It contains the `q` component after steps 1, 6 and 7 in both cases. The donor charge is restored at step 7 and stays restored. The observation `B(s,Z)` distinguishes the initial and final right payloads. In a rank-four control put `n ≠ 0` at `Y` with `B(n,s)=B(n,q)=0`, giving `n` its own external detector. The same word restores `n` and writes `s+q` at `Z`. Local comparison silence therefore also permits passage when the middle charge is nonzero. [Per-cut data](trace.json)

## Which supplies are essential?

**The extra arm for pure F19.** On the path `Q–Y–Z`, order the sites `Q,Y,Z`. Each forward crossing preserves the ordered product $T_Q T_Y T_Z$, with the letters denoting current charges. Each backward crossing preserves it as the inverse. With `Y=0` and `Q=q` at both endpoints, changing `Z=s` to `Z=s+q` changes the product. On the test vector `s` the respective results are `s+q` and `q`. Thus even adaptively selected words on the path cannot realize the target. The star has no linear order making all three arms adjacent. Each crossing preserves the ordered total on its own contact and there is no canonical total in a single such order on the star. In the full star menu, breadth-first traversal of the joint two-input state, with the single word shared across cases, visits 3,456 tagged states. The minimum is eight whether or not carrier restoration is demanded. [Native product test](Port.obl) · [Exact search](verify.py)

**Silent and equal-payload admission.** A positive-only rule admits no first contact at the initial star. The eight-step word also uses crossing at distinct sites that happen to carry equal charges. This occurs at step 5 on `x=0` and at step 3 on `x=s`. Removing equal-charge crossings leaves 1,728 jointly reachable tagged states and no uniform word to the target. Separate traversals can restore the required profiles in seven steps in each case. With `x=0`, no such traversal also restores all carrier placements. With `x=s`, eight steps achieve both. [Admission searches](trace.json)

**Stationary alternative and unmatched access.** With one admitted F18 write at `YZ`, `Q→Y`, stationary $T_q$ at `Z`, then `Y→Q` attains the same result in three contacts, one on each visit to the donor arm and one write at the receiving arm. Three is a lower bound for this visit, restore and write target since the two edges must be used respectively at least twice and once. A stationary turn of `q` directly at zero leaves zero. If the menu lets a nonlocal `Q,Z` pair act together then `T_q(s)+s=q` already computes the direction without a visit. That grant supplies joint operands and a usable output. A geometric witness, a comparison bit made from `Q,Z`, and the ability to place that output at `Y` are distinct resources. Without an admitted profile operation involving `q`, expressions in the live span generated by `s` under fusion and F18 remain in that span. [Native comparisons](Port.obl) · [Operand access](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F9/text.md)

## Matched traversal and trace recovery

The rival below uses the same geometry, both direction permissions, initial charge and carrier bank, first visit `Q→Y`, and the identical directed-contact multiset. It returns the entire initial charge and carrier state.

```text
Q→Y  X→Y  Y→X  Y→Z  Y→Q  Y→Z  Y→Q  Y→Z
```

Both traversals cost eight contacts and use zero paid Boolean `change` nodes. They disagree at `Z` while restoring the same `X,Y,Q`. Initial records and traversal budgets therefore do not determine the final response. At the other extreme, the immediate reciprocal visit `Q→Y→Q` and idle realize the same whole map. A reading of `B(s,Y)` at the first cut separates those traces on the seed inputs. Under fibre recovery one bit at that cut suffices on those two traces, and any terminal-only decoder fails. [Matched results](trace.json) · [Recovery theorem](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean#L7)

The pinned evaluator passed 80 judgments and produced receipt `7fe3290e19e24cb64577b5e2f98a0231d254f8722e8af1d8938ae865916140c5`. The dictionary types `read(panel,i)` as a reading, so the source splices exact F18 terms between contacts. The checker compares all 58 native F19 output coordinates with the proposed splice. It independently follows the carrier permutation and runs the finite search. The charge transfer and lower bound concern this exact star and execution menu. The model supplies the traversal and represents dynamics by contact events. [Receipt](Port.receipt.json) · [Reproduction script](verify.py)
