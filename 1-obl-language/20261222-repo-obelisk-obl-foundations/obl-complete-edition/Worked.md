## One calculation, all the way through

A researcher asks whether a three-input adder can be made cheaper while keeping everything a successor needs. We can answer the arithmetic, the cost question and the preservation question on the same eight rows. They have different answers.

### Write the contract first

**X** contains the eight possible assignments to the incoming bits a, b and c. **S** supplies the three readings together in the same order. The proof harness also uses a constant column to check all rows. Neither arithmetic circuit needs that column. **T** asks for the sum bit and the carry bit. Together they encode the integer number of ones. **A** allows XOR, Boolean products and shared wires. **C** minimizes products in the circuit delivering those two outputs. **E** requires the two output values on every row. Input provenance, the exact circuit trace and physical latency are separate requirements.

| Input abc | Number of ones | Sum bit | Carry bit |
|---|---:|---:|---:|
| 000 | 0 | 0 | 0 |
| 001 | 1 | 1 | 0 |
| 010 | 1 | 1 | 0 |
| 011 | 2 | 0 | 1 |
| 100 | 1 | 1 | 0 |
| 101 | 2 | 0 | 1 |
| 110 | 2 | 0 | 1 |
| 111 | 3 | 1 | 1 |

### Find the cheaper construction

The direct carry formula first tests whether a and b are both positive. It also tests whether exactly one of a and b is positive while c is positive. These alternatives are disjoint. Their XOR gives the carry. That takes two products.

Think of carry as a majority vote. Begin by guessing that the majority agrees with a. When is that guess wrong? Exactly when b and c **both disagree with a**. Test that joint disagreement once and use the answer to flip the guess.

~~~obl
read u = other(a,b)
read v = other(a,c)
read sum = other(u,c)
read carry = other(a,change(u,v))
~~~

For 011, a is zero. Both others disagree, so the guess flips to one. For 101, only b disagrees, so the guess stays one. The XOR sum still uses the same u. The new carry has just one product.

### Prove that one is optimal

Fix c at zero. Across 000, 010, 100 and 110, each supplied bit has an even number of ones. Constant zero and constant one also pass that test. XOR of two columns that pass still passes, since pairs of ones cancel. Every expression built from those leaves by XOR alone therefore passes.

The required carry on those four rows is 0, 0, 0, 1. It fails the test. **Zero products are impossible under this input contract. One is sufficient.** A supplier that already provides the carry has changed the problem. Hardware energy, search effort and the price of getting the three readings remain outside this gate count.

### Ask what survives

**Keep only the sum bit.** Rows 000 and 011 agree on zero and need different carries. Recovery fails. Even unlimited downstream computation on that bit cannot repair the loss.

**Keep sum and carry.** The pair determines the exact count from zero through three. Four distinct counts require at least four labels and therefore two fixed bits. This pair attains the bound.

**Now ask which input was positive.** Rows 001 and 100 both store sum one and carry zero. The first has a equal to zero. The second has a equal to one. The same two-bit record that was optimal a moment ago is insufficient for this new obligation. If a must also be retained, the possible pairs (count,a) number six. Counts zero and three each fix a. Counts one and two each allow both values. Three fixed bits suffice and two cannot. Full restoration of all three original inputs instead needs eight labels.

**Now limit disclosure.** A recipient authorized to learn only parity may receive the sum bit. Sending carry too exposes a distinction between 000 and 011 that parity does not authorize. The custodian can hold the richer record under its own grant. Receiving permission to compute is different from receiving permission to publish.

### Follow the result into the graph

The question has an origin. Its interpretation fixes the cost model. Two different programs realize the same target. The source contains two uses of u in the optimized circuit. The product depends on both disagreement columns. The new equivalence proof supports replacement only for output equality. A demand to recover a creates a new question linked to the first. It does not invalidate the earlier arithmetic.

~~~text
source occurrence
  → formulation with declared equality
  → two candidate constructions
  → arithmetic check and cost proof
  → proposed output record
  → tests of old and new obligations
  → scoped release or obstruction
  → new question with its own evidence
~~~

The [new graph fragment](adder-graph.json) records these relations with operand roles. It sits beside the historical snapshot. The original decision and proof records retain their identifiers.

### Inspect the executable evidence

The complete source below puts both candidate circuits and the reference columns in one test file. Count only the ancestors of the chosen outputs when comparing the two implementations. Counting the entire test harness would charge the discarded candidate too.

{{SOURCE}}

The pinned Rust evaluator accepted all eight judgments. The first three check output columns. The next three test recovery, including both collisions. The final two reject budget zero and accept budget one. The [native receipt](Adder.json) records the actual witness indices. They are zero-based.

The [Lean proof](Adder.lean) checks the arithmetic identity for every triple of bits. It also proves by induction that every XOR-only expression on these inputs and constants passes the four-row test. The direct calculation needs no axioms in the report. The lower bound reports propositional extensionality. These statements were checked separately from the parser. The correspondence of the Lean definitions to the source is inspected and tested on all eight assignments. General compiler correctness remains open.

### Connect it to continued operation

The adder is a static calculation. To turn it into a service, an owner would have to accept the request, obtain aligned readings, declare who can see which output, commit a revision and leave a decoder and enough information for the agreed next use. This example does not claim a live transaction.

Task 85 in technical chapters 8–10 adds the feature missing here. A request can change the very state a successor will inherit. This is why the system needs to price the acquisition of a sufficient record as well as its size. [The new bound](#s10) · [Proof admission](#s15)
