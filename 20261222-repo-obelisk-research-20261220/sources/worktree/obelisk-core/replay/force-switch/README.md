# The original force switch

[Inevitable.inevitable](../../../inevitability/Inevitable.lean#L84) says the switch is false in every completion exactly when the encoded formula is unsatisfiable. [Inevitable.supplied](../../../inevitability/Inevitable.lean#L72) gives a valid completion with the switch false for every formula.

The native request checks two formulas. The first contains all four clauses $x\lor(\pm y)\lor(\pm z)$ and forces $x$ true. The second adds the four clauses with $\neg x$ in place of $x$ and is unsatisfiable. Each clause uses the original three signed exchange tests from [clauseGraph](../../../inevitability/Inevitable.lean#L39). The false reference is pinned. Each sign choice for the switch is checked by the native SAT kernel.

| Source formula | Switch false | Switch true |
| --- | --- | --- |
| Four clauses | 80 completions | 72 completions |
| Eight clauses | 288 completions | 0 completions |

The counts include the private exchange variables. The switch is forced false only in the eight-clause case. The native kernel checks a satisfying witness against the encoded clauses when one exists.

From the workspace root, run:

```sh
./obelisk-core/obelisk run < obelisk-core/replay/force-switch/request.json
```

The request pins the receipt. Repeated execution produced the same [result](result.json) byte for byte.
