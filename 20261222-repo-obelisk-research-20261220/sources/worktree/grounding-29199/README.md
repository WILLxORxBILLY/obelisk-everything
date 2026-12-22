# What can a surviving distinction do?

[Session reader](index.html) · [32 entries and 20 complexity groups](definitions.md) · [Native checks](checks.md) · [Exact text](public.json)

## Start with the question

“1. positivity exists” is the starting sentence. A witness of existence supplies neither a second object nor the ability to test one. A singleton with a constant reading is the countermodel. The D and F decisions in [the specification](../../../ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv) and the 32 words of [the evaluator](dictionary.json) have different jobs. The former describe commitments. The latter let us express particular models of them. Neither list follows just from inhabitation.

Supply admissible cases X, a record W, and a binary question q. Take the image of each fibre under q. This is the step applied throughout this study.

| Answers present | Native judgment | Consequence |
|---|---|---|
| ∅ | force(W,w,q,"infeasible") | No admissible case realizes w |
| {0} | force(W,w,q,0) | Every realization says no, at least one exists |
| {1} | force(W,w,q,1) | Every realization says yes, at least one exists |
| {0,1} | force(W,w,q,"free") | Same input, opposed replies |

[All four in one program](Fibres.obl). Three-argument force asks for either singleton. A refutation alone conflates free and empty. covers(W,q) rules out every mixed fibre. Equivalently q factors through W on its image. Necessity follows by substitution, sufficiency by defining the decoder on each attained value. For Boolean reads, write the disjunction of the attained positive minterms. This constructs derive. On unobserved values any default is an extra choice. A question about what ought to happen also needs admissibility or preference. Force does not turn an available act into an obligation.

For a family S, perp records pairs invisible to all its members. A target in the double perpendicular is constant on those pairs. This finite determinacy condition differs from cancel, which tests even subsets with zero parity on every chosen column. Two points witness a collision. Four corners can cancel even when all rows differ. In [ContactPairs](ContactPairs.obl), x and y distinguish the four corners but their product has odd total. No affine read can produce it. One change suffices, and that same crossing supplies both retention and parity via x OR y = other(other(x,y),change(x,y)). Thus recovery and cost are different questions on identical inputs.

With several opposed pairs form one row per pair and one column per permitted supplementary test. Mark a cell when the test separates the pair. A panel suffices exactly when it hits every row. Forward, a missed row is a surviving counterexample. Reverse, a remaining collision would be a missed row. This is the finite procedure used below. If actions can be refused, add enabledness to the target before comparing successor records. Iterate refinement for the coarsest stable quotient. [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) gives the trace law Q_ha(t)=Q_h(at). It leaves the act of returning a query as a new input open.

## A smaller repair for the last experiment

The question is whether retaining this designated seed for one additional generation leads to all 203 partitions. A success includes families that would succeed anyway. It does not mean the delay was necessary.

[wave.py](wave.py) instantiates the previous [Boolean closure circuit](../generate-29199/Regrow.obl) on every ordered pair of distinct six-point partitions. The 15 bits per parent say which pairs of points agree. For J close the union transitively. For S retain only same-block pairs connected through the second partition and the other first blocks. Every one of the 41,006 pairs produced the same J and S as a second block-union implementation. [Batch hashes and outputs](wave.json) use lexicographic ordered pairs in the [original list](../generate-29199/rival.json). The host applies the replacement rule. The 81 native batches did not iterate the population unaided.

| Seed | Strict generation sizes through first fixed point | With storage |
|---|---|---|
| A | 4 9 23 52 111 181 203 | 4 13 41 82 139 186 203 |
| B | 4 9 17 24 27 28 | 4 13 31 43 55 108 183 203 |

Use the [18 archived representatives](../generate-29199/rivals.json) in file order. Recompute unmodified success and each of four designated delays. All 90 outcomes agree with the file. Enumeration of the original 18 orbits is inherited. No new families were held out.

Fix designated seed at position 0. Try all six orderings of the others. Shape means increasing block sizes. Compare lexicographically the four shapes, then shapes of J and both S for each of the six position pairs, then the 24 bits [J(S(i,j),k) has more than one block] for distinct ordered positions. Keep every minimizing order. Call this minimum record B. The 72 choices yield 48 records, 10 mixed and 38 forced. There are 14 opposed pairs. Encoding the 48 records by first appearance uses six bits. B is a record with many fields, not one binary question.

**The obstruction.** Zero-based rows 11 and 67 are the fourth choices of [58,66,30,40] and [58,111,141,40]. Both give B code 11. The first succeeds, the second fails. They agree on all the marginal count thresholds tested, including counts restricted by candidate position and by the matching-shaped seed. Counts discard which contact occupied which relational position.

**Three additional replies suffice.** Put H(i,j,k)=J(S(i,j),k).

1. Do at least six of the 24 H have shape (1,2,3)?
2. In some minimizing order does H(0,1,2) have shape (1,5)?
3. In some minimizing order does H(1,2,3) have shape (1,5)?

All are invariant under renaming. The first sums over every ordering of three distinct seeds. The other two quantify over tied orderings, so an arbitrary label never decides a tie.

**Minimality and price.** The menu in [repair.py](repair.py) includes count thresholds for each output slot J, S left and S right by shape, with no restriction, with a fixed designated position, or with both designated and matching positions fixed. It also includes existential and universal shape checks at each position of the 24 triples among tied orders. After dropping useless tests and merging identical effects on the 14 conflicts there are 29 columns. [Minimal.obl](Minimal.obl) refutes all 406 pairs and verifies the selected three. Any successful singleton could be extended to a successful pair. No arbitrary Boolean functions are admitted in this lower bound. A single unrestricted predicate could simply return the answer.

[Delay.obl](Delay.obl) checks all 48 force values and every subpanel of the selected repair. [Decision.obl](Decision.obl) uses the six record bits and three new replies to compute success with 47 change calls. Each selector is v XOR (x AND (v XOR u)). The prediction does not read target. The target column checks the result. This is a fitted decoder on 72 cases. Neither the price of acquiring B nor the cost of computing the three tests is included. Minimal panel width here does not establish minimum circuit size or prediction on unseen families.

## Which complexity statement is actually available?

The exact [20 grouped definitions](definitions.md) include machine time and space, nondeterminism, reductions, randomized and quantum computation, circuits, communication, formation and reversible state. Distinguish three levels.

* Fixed table. build charges AND gates with free affine operations, sharing intermediate values. encode asks for a width-bounded record that determines the target, with final decoding free. A width count for selected probes is a third cost model. The example switch enables 0 always and 1 exactly with a satisfying witness. Force to 0 expresses unsatisfiability in that construction. Enumerating a finite instance supplies no uniform time bound.
* Uniform family. In [StandardComplexity.lean](../fundamental-9d56c052/lean/StandardComplexity.lean) P requires one deterministic machine and a polynomial bound for all strings. NP requires one verifier halting on all bounded witnesses and acceptance for some such witness exactly on positive inputs. coNP complements the language. P/poly admits a length-dependent advice string. An arbitrary length-only answer needs no input gates at that length, even when no uniform decider is provided. The file has ClassL, ClassP, ClassNP, ClassCoNP, ClassPSPACE, ClassEXP, ClassBPP, SharpP and ClassPpoly. Grouped terms such as NL, PH and BQP in the dictionary have no corresponding class declaration in that file.
* Reductions. Standard FP requires a polynomial-time output algorithm. Local InFP at line 1278 requires polynomial output length and that the inverse image of every P language lies in P. A standard transducer satisfies both by composition. The definition supplies no one transducer for producing f(x). Local KarpReduces, NPHard and NPComplete inherit this obligation. Use an actual algorithm or an equivalence proof before exporting a reduction under the standard name.

For asymptotic perp, each observer q may have its own threshold N_q beyond which it agrees on every pair. An exhausting panel eventually contains each q permanently. The [panel score](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean) is the 0 or 1 indicator of failure of determination. It is not a measured thermodynamic entropy. With the local completeness hypothesis and an exhausting P panel, the Lean equivalence uses existence of a stage determining the target on **all** strings. A finite sample of strings in decide or perp_inf cannot discharge that quantifier. The local theorem does not give the stage or an infinite separator.

## Evidence and reproduction

The reader preserves the public text through record 7168 of this thread, including corrections and commentary. Evidence labels apply to the named operations. Historical statements, formula displays, real or complex analysis, universal proofs, source attributions and proposals remain in the transcript and linked sources. A nearby circuit is not a proof of every sentence. No Lean rebuild, no replay of external conversations, no claim that the entire mathematical language is implemented by the 32 words.

From this folder run python3 source.py, python3 run.py, python3 native.py, python3 wave.py, python3 repair.py, then python3 publish.py. The original local session file and sibling studies are dependencies. The reader is local and uses no network calls.

## Success and rescue have different prices

[Gain.obl](Gain.obl) changes only the requested answer. Hold the original 72 cases, record and permitted shape questions fixed. Let y mean success after delaying this seed. Let b mean success without delay. Then g = change(y,other(unit,b)) asks whether the delay rescues an otherwise failing population. The host computes both outcomes from the same initial family. The extra bit b is used to specify the target. It is withheld from the tested two-question panel.

| Target | Positive choices | Opposed pairs remaining under B | Minimum extra binary replies |
|---|---:|---:|---:|
| y | 26 | 14 | 3 |
| g | 10 | 6 | 2 |
| (y,g,b) | — | 18 | 3 |

For g the complete same menu reduces to nine distinct nonempty separation patterns. None covers all six conflicts. Questions 1 and 2 together do. For the joint target the lower bound follows by projecting onto y and the upper bound is the final native covers check. The 16 successful choices in already successful families explain the difference. On this census all such delays preserved success. This does not establish that delays never hurt.

## Scope of the general arguments

The [formal index](formal.md) links the source declarations with line numbers. For regeneration, the old all-size sufficient construction starts from isolated pairs on a graph of minimum degree two. At n≥6, joins of incident pairs regenerate singleton isolations, splits of singletons give pairs, then pair interactions give triples and four-element isolation sets. Intersecting isolation sets via joins regenerates the first three layers together. At five the two 27-member populations alternate. The six-point sweep tests one size. These arguments require permission to return reduced sides. Permanent storage, a one-generation delay and simultaneous strict replacement allow different futures even with identical elementary relations.

For thermal interpretation there is a conditional identity. Inside a fixed visible fibre with fixed energy values and canonical weights proportional to exp(−βE), differentiating log Z gives −mean energy and differentiating twice gives energy variance. In natural units H = log Z + β mean energy, so dH/dβ = −β Var(E). A change of the energy zero leaves H fixed. The variance controls the response of uncertainty to inverse temperature under this law. No such law follows from seeing a table.
