# Correctness and running time of the shipped exchange decider

The original six-test compiler turns each clause into exchange constraints. For the shipped replay, each exchange constraint T(a,b,c) is solved as the conjunction of the clauses (a ∨ b ∨ c) and (¬a ∨ ¬b ∨ ¬c). This equivalence still holds if a name occurs twice in a triple.

The native residual solver is exact whenever it returns a decision. An empty residual clause excludes every extension. An empty collection of residual clauses accepts every extension. Otherwise assignments partition into those setting the next bit to zero and to one. Restricting the clauses leaves exactly the conditions on each set of extensions. Memoization reuses only identical residual formulas at the same depth in the fixed order. Thus induction on the remaining variables proves the recurrence. The original reduction composes that decision with the exchange test in both directions. The implementation also checks every returned satisfying witness. A resource exhaustion returns an error.

## An input family that measures this solver's decision work

Write T for the ternary exchange test. For n pairs of variables add T(xᵢ,xᵢ,yᵢ) and T(xᵢ,yᵢ,r). The first implies yᵢ is opposite to xᵢ. The second connects each pair to the common name r and holds whenever the first does. Finish with T(r,r,s), T(s,s,t), and T(t,t,r). These last triples demand oppositeness around a three-cycle and make every instance unsatisfiable.

The default order tries all x bits first, then all y bits, then r, s and t. After setting the x bits the native residual operation has seen no empty clause. Each x assignment forces a different vector of unit constraints on the y bits. The 2ⁿ prefixes therefore reach 2ⁿ distinct nonterminal residual keys before any y bit is set. The native solver visits both branches on an unsatisfiable input. This lower bound holds for the recurrence with its resource caps removed. It is specific to this algorithm and ordering. Putting r, s and t first exposes the contradiction immediately.

| Pairs | Shipped default order | Three-cycle first |
|---:|---:|---:|
| 1 | 7 | 4 |
| 2 | 13 | 4 |
| 4 | 49 | 4 |
| 8 | 769 | 4 |
| 10 | 3,073 | 4 |
| 12 | 12,289 | 4 |

Numbers are stored residual keys, with terminal cases excluded. Every result was UNSAT. Reproduce the byte-for-byte response from the Obelisk Core directory.

```sh
./obelisk run < replay/decision-audit/exchange-order.request.json | cmp - replay/decision-audit/exchange-order.result.json
```

The original three-phase folding algorithm is a different exact solver. Its documented bound is polynomial in input size multiplied by an exponential in supplied cut rank. Its own counterfamily has exponentially many extendible signatures for every binary fold. See the original solver notes for the derivation. This direct exchange replay measures the shipped native residual algorithm only.

## Critical binomial exponent

See the [continuation replay](../critical-binomial/README.md) for the exact minimum semantic record width. The residual-state count above measures one implementation. With the odd cycle mandatory the fixed UNSAT instance has one semantic class. With all independent pinning continuations admissible, n prefix bits yield 2ⁿ exact continuation classes.
