# Turning a question into a finite model

Three labels A, B and C each take values 0, 1 or 2. Suppose you know whether A and B are equal and whether B and C are equal. Does that establish whether A and C are equal?

The [finite model example](../examples/finite_model.json) enumerates all 27 assignments. Assignments (0,1,0) and (0,1,2) both produce two false readings. The outer labels agree in the first assignment and differ in the second. One unrestricted bit can resolve this collision. From the two offered probes, A XOR B and B XOR C, the tool finds that both are needed.

Replace the two equality readings with those XOR probes and ask for the outer XOR. The two differences cancel the middle label, so every attained pair of readings now gives a unique answer. Here are the `finite_model` arguments for that second experiment.

```json
{
  "domains": [[0,1,2],[0,1,2],[0,1,2]],
  "records": [
    {"op":"xor","args":[{"var":0},{"var":1}]},
    {"op":"xor","args":[{"var":1},{"var":2}]}
  ],
  "target": {"op":"xor","args":[{"var":0},{"var":2}]}
}
```

## How to specify a problem

1. Give every variable a nonempty list of distinct possible values. Within a domain use one type. Labels may be integers of magnitude at most 2,147,483,647, booleans or strings of at most 64 characters.
2. Add optional `constraints` to specify legal assignments. Every expression in this list must return true. For example, `{"op":"ne","args":[{"var":0},{"var":2}]}` requires the first and third variables to differ. Check that your constraints do not assume the answer you intend to investigate.
3. Give the information available to an observer as the `records` list. An empty list gives the same reading everywhere. Put the question to be recovered in `target`, a single expression. List any extra candidate measurements under `probes` to find a smallest sufficient subset by count.
4. Read `verdict`. The tool applies exact recovery to all assignments satisfying the declared constraints. A model can leave out real alternatives. A result for this model alone cannot establish that its assumptions fit the world.

## Expression rules

Use a scalar literal, a variable such as `{"var":0}`, or an object containing exactly `op` and `args`. Indices start at zero. The following operations exhaust the available language.

| Operation | Arguments | Output |
|---|---|---|
| `eq`, `ne` | Any two scalars | Typed equality or inequality. Boolean true differs from integer 1. |
| `lt`, `le` | Two integers | Less than, or less than or equal |
| `and`, `or`, `not` | Two booleans, or one for `not` | Boolean logic |
| `xor` | Two booleans or two integers | Exclusive or, bitwise for signed integers |
| `add`, `sub`, `mul`, `mod` | Two integers | Sum, difference, product, or remainder with strictly positive divisor |
| `if` | A boolean and two alternatives of the same type | Second argument when true, third when false |

Every branch is checked for syntax and types. Only the selected branch of `if` is computed. All other operations evaluate each argument. Each arithmetic result must stay within the integer bound. All constraints run on every assignment. The other expressions run only on admitted assignments. Strings remain data throughout.

## Reading a result

`case_indices[i][j]` is the index in domain j for the value assigned to variable j in admitted row i. Variables iterate in declaration order with the last varying fastest. The tool returns indices to keep label text out of results.

* `collision` identifies two admitted rows with equal records and different targets. `collision_indices` gives their two assignment tuples directly.
* On success, `decoder_rows[classes[i]]` selects a representative row for record i's class. Evaluate the target there to recover the answer. The numeric `target_ids` identify equal answers by first appearance.
* `probe_search.one_optimum` gives indices into the optional list of extra probes. The separate `minimum_auxiliary_bits` counts the unrestricted capacity required within the most ambiguous record.

## Limits

Up to 12 variables, 64 values each, 4,096 assignments before constraints and 512 admitted assignments. Empty admitted sets and overflows are rejected. The tool never returns a truncated enumeration. Allow up to 16 constraints, 16 record expressions and 12 probes. The total is at most 128 expression nodes, including literals and variable references, with seven levels per tree counting its root. The package's overall JSON limits also apply.
