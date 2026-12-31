# What the dependency theorem checks

[Flow.lean](Flow.lean) · [kernel dependencies](Flow.log) · [Report 17, F2](../reuse/FOUR.md)

## Exact statement

Consider all finite compositions, with any number of applications of the listed gates. A vertex is either a whole varying orthogonal summand or a single fixed atom line. Draw an edge from input vertex $i$ to output vertex $j$ when two complete inputs to a fixed gate agree away from $i$ in every port and disagree in their outputs at $j$. Count a varying vertex's own switch as reaching it. Propagate labels along edges, keeping equal labels identified.

For finitely many vertices, the following are equivalent in the component language below.

1. All scalar readings of all generated terms on the parameter group are affine.
2. No vertex is reached by two distinct labels.
3. No local product of two generated unary terms has a scalar reading equal to $c \oplus (\ell \land m)$ for distinct switch labels $\ell,m$ and a constant bit $c$.

`SwitchFlow.System.universal` proves 1 iff 2. `obstruction` proves failure of 2 iff an AND witness exists, even with the *second* operand restricted to a local zero/unit mask and with $c$ equal to the reading of zero. An unrestricted witness in 3 would also contradict 1 by the same four-point evaluation. This counts one final multiplication **after** synthesizing the two unary terms, without a bound of one on total cost.

For a clean graph, `normal` proves a component-valued section is generated iff it depends only on the labels reaching its component. No label gives constants. One label gives **every pair** of component values. For any output set, `record` identifies equality under every permitted component reading with equality of the labels reaching those outputs. For any feasible-set predicate, `force` proves that forcing all these readings is equivalent to forcing all these labels, including a nonemptiness requirement on both sides. One individual reading can be constant on a larger set.

## Formal interface and its interpretation

- `Labels` requires distinct nonzero additive maps into XOR bits on a commutative group. It allows relations involving three or more labels. `independent` derives a point giving $10$ for any distinct pair. Swapping the pair and adding points gives $01$ and $11$. Zero gives $00$. Constant offsets in the switches are absorbed by naming the two choices in the right order.
- `System` requires distinct local zero and unit values. Every unseeded component has just those two values. The local product has right zero and unit and depends on the parameter only through the vertex's seed, if present. Local addition is fixed. Allowed local readers must separate distinct values. In the frame application, fixed linear dual readings suffice. An ambient linear final reading is an XOR of local ones, so it also preserves affinity. An arbitrary nonlinear postprocessor combining vertices needs separate analysis.
- `Term` includes constants and allows any pair of values controlled by a vertex's own switch. It also allows independently assembled arguments to the fixed gates. These are **semantic hypotheses** of the Lean result. In the orthogonal application they follow from the ordinary terms. In atom coordinates, a product of basis test literals selects the atom with the specified signature, with a complemented literal formed by XOR with the unit. XOR the selectors for the desired atoms in the two disjoint lists to realize either output pair. To assemble arguments, multiply each candidate by the unit of its entire summand, a fixed vector common to both choices, then XOR. Arbitrary constants and the ability to reuse terms matter here. The Lean file does not check the translation from raw frame tables or a parser.
- Fixed gates have no independent parameter input. `gate_support` proves agreement on essential inputs suffices by changing one vertex at a time. `transport` implements both orientations of any essential pair by fixing the other components. When the destination is a fixed atom line, `plain_pairs` gives every unary map there. At a differently seeded destination, `mixed` orients the transported pair using a separating reader and multiplies by the destination mask. The same argument works when two paths meet on a fixed line. Thus a graph collision forces an AND **somewhere**, without assuming that every signal survives every later gate.
- The theorem concerns unrestricted composition, including reusable fixed branching functions, with arbitrary legal component inputs. It does not infer failure of a particular circuit from failure of its gate library. Finiteness of gate arity and of the alphabets is appropriate for executable circuits. The proof only needs finiteness of the vertex set. Determining essentiality from succinct code, finding the frame decomposition and authenticating an execution are separate tasks.

## Replay

With Lean 4.36.0 and the matching Mathlib build on the search path, run `lean -j2 -DwarningAsError=true Flow.lean` in this directory. The 18 dependency reports in [Flow.log](Flow.log) use only Lean's standard `propext`, `Classical.choice` and `Quot.sound` dependencies. Logical existence in these proofs supplies no interactive witness oracle or execution evidence.
