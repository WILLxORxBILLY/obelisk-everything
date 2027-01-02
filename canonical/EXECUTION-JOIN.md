# From the compiled four-case write to delivery

The execution check reads the two native evaluator receipts and derives a map from the original four cases into the guarded receiver. Its output records the case map, the three continuation classes, delivered bits, paid comparisons and controls. [Four-case input](fixture/closure.obl) · [Guarded input](fixture/guarded.obl) · [Executable join](tools/execution_join.py)

## Force, repair and compilation

In the original four cases the first read gives the same value on cases 2 and 3. The target differs. On the zero fibre force returns zero. The two read columns separate the cases and the returned formula evaluates to the target with one `change`. With each read available, one additional binary distinction is necessary and sufficient in this bank.

The four-case turn sends the read pair `(a, b)` to `(a, a XOR b)`. For the guarded receiver the native columns give the hit, the second comparison before turning, and that comparison after turning. Match the four-case pair `(a, b)` with the receiver's hit and **post-turn** comparison on the face spanned by p0 and p1. This yields `[0, 1, 3, 2]`. Using the pre-turn second comparison would exchange the desired writes on the two hot cases.

Under that map the native target and guarded write agree, and turning before mapping gives the same state as turning after mapping. In each carrier a class is exactly the pair of present and next answers because the turn is involutive. Directly matching the compiled classes gives `0 → 0, 1 → 2, 2 → 1`. This intertwines the class transitions. Holding the current answer alone fails the continuation test in both carriers. [Continuation criterion](registry/THEOREMS.md#f22) · [Guarded write](DELIVERY.md#which-bit-must-survive)

## The receiver and the source event

The join passes the full eight-case native quotient to the software receiver and starts it in each mapped case. On three successive slots the two hot starts deliver `[0, 1, 0]` and `[1, 0, 1]`. They cost two comparisons per slot. The cold starts each cost one comparison per slot and deliver no write. The receiver retains the pending pre-turn evidence and checks it against the current grade.

On slot 2 the payload of slot 0 is numerically identical. The receiver rejects it using the held slot. It rejects altered outputs and repeated consumption as well. The tests corrupt individual native target, hit and post-turn columns and require the attempted join to fail.

A separate trace comparison starts with one grant and checks one or three actual turns. Both histories have the predicted endpoint. Their grant counter agrees. An event counter updated on each actual turn separates them at period three in this bounded set. Receiver acceptance is a logical software event. Applying the count result to a physical source requires the event counter and delivered return to follow that source's actual interaction path. [Guard and source assumptions](DELIVERY.md#where-the-guard-comes-from) · [Occurrence lane](registry/THEOREMS.md#u52)

## L2 and L3 on supplied interpretations

One delivered trace supplies the numerical sequence `[1, 0, 1]`. Interpreting these samples as departure gaps adds a choice of gap observable, an operative axiom, positive commitment and the identity normalization. The ordered windows give `[+1, -1, 0]`. The zero over the full window coexists with an interior excursion.

In the v3 model, use the last delivered bit to prepare its pure basis state and supply unit rating and unit connectivity. The commitment is then one. Pinching in the computational basis leaves the state pure and gives headline dynamism zero. Pinching in the unbiased basis gives `I/2` and headline dynamism `1/2`. The preparation, generator and connectivity are inputs to this interpretation. They require separate evidence in a physical run. [Departure law and v3 measurement canon](FOUNDATION-REVIEW.md#l2-and-l3-in-two-scopes)

## Resource and complexity scope

The extra read bit and single syntax change apply to the explicit four-row truth table. Comparison counts per slot omit the cost of storing pending evidence, binding a source, maintaining the counter and realizing physical readout. The quotient test compares a finite table and two times in this involutive system.

In the separate succinct input problem of Core LXXXIII, the dimension and query family grow with the formula. The reduction sends `n` variables and `c` clauses to `7 + 2n + 6c` queries and relates nonzero extensions to satisfying assignments. Its standard complexity implications apply to that representation. The receiver check measures only the explicitly supplied four-case table. [Positive-product force and complexity](ATLAS.md) · [Native clause instances](tools/clauses.py)
