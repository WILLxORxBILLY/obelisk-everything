# Which claims belong to .obl?

[Session reader](index.html) · [31 answer notes](map.tsv) · [Source ledger](ledger.json) · [32 evaluator words, signatures and complexity register](../grounding-29199/definitions.md) · [17 interpreter receipts](runs.json) · [Four Lean results](Probe.lean)

The [starting records](../axiom-backend/EVIDENCE.md) preserve “1. positivity exists” and the instruction that the dualities emerge. [F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md) assumes a symmetric self-silent binary comparison with a positive witness. Those commitments must be kept distinct. An interpretation of existence alone as nonemptiness admits a singleton.

## The sentence that controls this audit

[D6, author amendment](../../../ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md#L27) explicitly requires a law for what can happen, and a selection mechanism for autonomous execution. Static comparison alone supplies neither. This was already written. My account made it sound as if the later investigations discovered the distinction.

[D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) gives input, other and paid change, with recover as an external judgment. [D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) requires equal R to imply equal q. The target q and admitted domain matter. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) places the problem, allowed actions and costs in a formulation. [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md) requires specifying which equality justifies replacement. In particular, the author's vocabulary maps history to trace and operational to mechanical. F14 refers to required ports for trace equality. [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) speaks of equality of sequences. These tests coincide only with a sufficient encoding of order and multiplicity.

## Corrected vocabulary

| Earlier phrase | Exact claim available |
|---|---|
| Prior and present | Neither is a D7 primitive. F20 supplies ordered concatenation. A prefix relation is expressible on traces. It does not designate a present or assign duration. |
| Historical uncertainty | For the previous partition example the variable was the component label C. C composed with the supplied map equals C. Its entropy needs a measure. A trace can distinguish more than C. |
| Hidden memory | A collision witnesses failure of recovery from one record. It does not show there is another available record that repairs it. D4 defines memory relative to required continuation queries. |
| An action happened | A term was evaluated, a transformation is permitted, a transformation was selected and an occurrence was enacted are separate claims. |
| Fusion of alternatives | F7 fusion is XOR. Existential union is OR, which requires a change on independent Boolean inputs in the stated basis. The three-update study pooled by OR. Its depth result concerns that operation. |
| Four readings imply a quarter turn | The F18 transvection is self-inverse. A signed quarter turn squares to minus identity on the supplied plane. A representation and orientation have to be justified. |
| Admissibility determines what must be preserved | D4 checks a specified target. The recoverable union result requires existential possibilities to remain composable. A legal interaction alone does not impose that contract. |
| An interaction generates its own probabilities | F16 gives attainable outcomes. A measure requires further structure. Equal weighting of a paired orbit follows from imposed invariance on that orbit. Stationarity leaves relative weights of distinct orbits free. |
| Intrinsic entropy, light or energy | Geometry, projection, density operators, optical transport, thermal units, sampling and causal mechanisms are model choices or constructed results requiring their own hypotheses. |
| Polynomial cost | Cost of a Boolean circuit, cost of constructing its input table, unrestricted machine time and the size of a retained record answer different questions. |

## A direct reduction with no temporal terms

Put two Boolean readings a,b on a common domain. The record K=(other(a,b),change(a,b)) has values 00 for 00, 10 for 01 or 10, and 01 for 11. This is the two-bit half-adder in the [F11 construction](../../../ArkenOS/qntm-oblsk/obelisk/spec/F11/text.md). The unordered pair is the entire information content of K. Its three values distinguish exactly the possible sums 0,1,2. A record R determines K iff it determines the integer sum. There is no decoder of the first input on the full domain. [Lean](Probe.lean) proves these statements using the frozen recovery theorem. [Axiom log](lean.log).

[Pair.obl](Pair.obl) binds the two actual type-5 columns from [Orbit.obl](../law-29199/Orbit.obl). The shared reading determines K and K determines the shared reading on those cases. Neither identifies the orientation of the mixed pair. Calling the columns earlier and later would add nothing to this calculation.

There is a precise conditional extension. Supply an involution T on a finite nonempty domain and set b(x)=a(Tx). For an invariant probability μ, the mean of a equals the mean of (a+b)/2. All invariant probabilities agree on the mean exactly when K is constant. Sufficiency follows by substitution. For necessity choose a uniform measure on each orbit separately, which is invariant and yields its own sum divided by two, including a singleton counted twice. Restrict to any nonempty T-stable R-fibre for the conditional version. The criterion across such fibres is therefore exactly D4 recovery of K. The stationarity premise is external. This is an alternative to introducing time or a random phase.

For the actual paired type-5 readings, K is 10 when the shared signal is zero and 01 when it is one. The set of invariant means across the combined domain is the entire interval [1/2,1]. It is a singleton conditional on the shared signal. This pinpoints what the shared distinction determines. Full force outcomes alone do not count cases. [Multiplicity.obl](Multiplicity.obl) exposes the same free answer set with two versus three rows. [Scope.obl](Scope.obl) gives two distinct supplied responses on identical comparison columns. [Boundary.obl](Boundary.obl) separates F7 from pooling and witnesses the missing marking.

## Scope of review

The reader contains all 222 user and assistant message records extracted from the single local rollout identified in [read.py](read.py) through the clarification at line 9686. It includes environment and annotation text when recorded as user content. Source text was processed programmatically, compared character for character after HTML serialization, and indexed by topic. Every final answer has a separate assessment. This is not a claim of manually reading every word. The other sessions quoted inside answers, images, raw tool outputs and private model data are outside this reader. The selected 17 programs were rerun twice with equal values and receipts. A passing refutation is a successful negative test. Earlier native receipts test their stated cases only. I did not reverify all external sources, formal libraries, or host-side computations.

To reproduce in this folder run python3 read.py, python3 reader.py, python3 test.py and bash ../force-return-29199/lean.sh with tmp present.
