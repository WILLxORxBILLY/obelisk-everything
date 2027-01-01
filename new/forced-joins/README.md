# Can the relation compel its own continuation?

**No across separately bound calls. Yes inside one well-formed composition.** The distinction survives genuine positive turns, retention of an actual output and complete agreement of the reported bits.

[Proof](Proof.md) · [Typeset paper](plates/Proof.pdf) · [Interactive laboratory](index.html) · [Six figures](plates/Reuse.pdf) · [CAD model](plates/Tests.step) · [Joint ledger](LEDGER.md) · [Replay](Replay.md)

The [previous result](../cold-start/Proof.md) recovered every observable future from one silent pair given faithful transitions. Remove that premise. Keep only the actual binary algebra, the stated local calls and the explicitly shared arguments.

## A three-role experiment

Ask for the path with edges 01 and 12. On a single bank with roles x,y,z, this entire verification is native.

~~~text
u = produce(y,x)
v = produce(z,u)
read verdict = [compare(v,x)]
~~~

The output is 1 exactly on that path. Now evaluate the first two requests on the other path, edges 01 and 02. Before the final comparison let y turn x. Use the updated role as the final argument. **All three calls succeed, though the desired table never occurs.** The original three-role graph even stays unchanged during the intervening turn. The missing relation is between the changing role and a still-live intermediate operand.

[Splice.obl](native/Splice.obl) compares both explicit argument lists. [Gap.obl](native/Gap.obl) exhibits a genuine change inside the original table despite an unchanged tap, an identical returned profile and two positive scheduled turns. [Two.obl](native/Two.obl) is the smallest distinct-role case with unconstrained next binding. These are separate local programs. A fixed F11 expression has stable named inputs.

## What forces the relation

On a connected bank take only equations between turn recipes whose every step originally hit. If equal recipes remain equal on the offered roles, either **the entire table survives or every role has collapsed to one profile**. For three or more roles the exact maximum width needed is the larger of three and diameter plus one. Under this one-way requirement at each boundary, including equal leaves, a single positive comparison at the end forces the entire intervening turn history at the table level.

This is an operational testable requirement. The primitives cannot compel its enactment. On separate components the corresponding positive-only questions do not even see new links between them.

## One terminal bit for an arbitrary proposal

For a given connected table on n roles, put m = n(n−1)/2. A deterministic compiler emits exactly **m−1 productions and one final comparison**. The resulting bit accepts precisely that table. This pairing count is optimal, even granting an adaptive competitor all internal pairing outcomes. A nonempty disconnected proposal needs only c−1 initial XORs for c components, optimal in the linear-preparation model.

| Reference | Productions | Terminal comparisons | Preparations |
|---|---:|---:|---:|
| E6 and U6 | 14 | 1 | 0 |
| E8 and U8 | 27 | 1 | 0 |
| Two four-role islands | 27 | 1 | 1 |
| One three-role path | 2 | 1 | 0 |

The verification bit presupposes a proposed table encoded in the program. Learning an arbitrary eight-role table still needs 28 bits. Even retaining one specific nonzero input at rank eight leaves **all 268,435,456** tables possible when the other seven roles may be supplied afresh. [Section 3](Proof.md) gives the exact count with arbitrary held profiles.

## Inspect and reproduce

Open the offline experiment and toggle **Intervene** on the interrupted test. In the positive-recipe panel, the path endpoint change exposes the sharp requirement for eight roles in one equation. The 3D matrix and STEP model encode the actual 28 independent equations behind the E8 program. Their dimensions carry no physical geometry claim.

The release includes 38 native programs, six Lean results, independent extraction of the equations directly from the emitted native text, and exact finite checks. [Run record](evidence/replay.txt) identifies the scope. The software does not certify hardware execution or resolve whether a particular implementation supplies the required boundary discipline.
