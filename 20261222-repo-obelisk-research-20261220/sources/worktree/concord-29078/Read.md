# Obelisk · Concordance of comparison, force and continuation

[Searchable concordance](Index.html) · [15 thread translations](Threads.md) · [Earlier session chronology](../ground-29078/Map.txt) · [Dictionary](../ground-29078/Dictionary.md)

## 1. State the formulation before making the inference

[D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) supplies input, recursive other and paid change. On a common case they evaluate as a supplied bit, XOR and product. recover is an external judgment. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) specifies cases X, supplied queries S, targets T, permitted constructions and interactions A, and cost C. [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md) also requires stating the equality used in a replacement. Keep the syntax, outcome, mechanical behavior, required ports, resource use and full authorized context distinct. This report records that choice alongside F12. It does not add a keyword.

**Inference rule.** To deduce q from R on X, try two cases with equal R and different q. If there are none, define the decoder on each attained record by any representative's answer. This is well-defined precisely by [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md). With binary finite reads and constants, an explicit formula ORs the matching record indicators for the true fibres. Each indicator multiplies the literals matching that record. NOT p = other(one,p) and OR(p,q) = other(other(p,q),change(p,q)). The construction proves existence. It need not be cheap. When the constant or a required probe is absent the construction must be reconsidered.

For [F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md), take the set of q answers among cases with R=r. The empty set is infeasible. A singleton forces its value. Both values mean free. An unfinished search gives unknown. covers holds iff no attained fibre is free. [F17](../../../ArkenOS/qntm-oblsk/obelisk/spec/F17/text.md) describes the same test by the case pairs the supplied queries fail to separate. This use of perp needs no metric.

The four profiles of [F5](../../../ArkenOS/qntm-oblsk/obelisk/spec/F5/text.md) retain positions. On the entire two-point frame, 01 and 10 both have free force status, 00 forces zero and 11 forces one. No total query on a nonempty frame gives infeasible. The four names cannot be substituted one-for-one.

## 2. A precise answer to what must survive composition

Let X_r be a fibre, and let S be the set of jointly attained k-bit tuples on it. For a query f of that tuple, its possible answers are exactly f(S). This is an image of a set under a function. It discards multiplicities, probabilities and amplitudes.

**Claim.** When every Boolean query of the tuple is permitted, two fibres agree on every force answer exactly when their joint supports coincide.

Equal supports suffice by the image formula. For necessity choose a tuple present on one side alone. Its equality indicator can attain one on exactly that side. Thus even the yes/no question “is one possible?” recovers every membership bit. With restricted continuations use agreement on those continuations alone. With one less admitted query the full support might be excessive.

**Why the joint record matters.** On {00,11} and {01,10} each coordinate is free. other is forced zero on the first fibre and one on the second. Even knowing the force of every affine test can be insufficient. On {00,01,10} and {00,01,10,11} every nonconstant affine test is free, since each of its two values has two preimages on the full square. Yet change is forced zero on the smaller set and free on the larger one.

**Exact number of fixed binary force tests.** Put N=2^k with k≥2. Distinguish the full set from each of its N single deletions. A test sees the deletion of z only when one answer has unique preimage z. Since N>2 a binary test has at most one such answer. At least N tests are necessary. The N equality indicators suffice. This also lower-bounds the number asked on the full-support branch for exact adaptive tests of this kind. The arbitrary-support record itself needs N bits when all 2^N supports are admitted. These counts concern questions about possible answers, not the complexity of finding a compatible case.

**Different cost on the very same square.** On each individual input the four indicator queries share just one product m=change(x,y). In order 00,01,10,11 their expressions are

    other(one,other(other(x,y),m))
    other(y,m)
    other(x,m)
    m

Zero products are impossible because the XOR of the four truth-table entries of every affine query is zero and each indicator has odd parity. This supplies a matching upper and lower bound. Four force tests, four support bits and one shared product count three different resources. The product evaluates a predicate on one case. It does not enumerate a fibre.

[Complete table](Supports.tsv) · [105 nonempty-fibre judgments](Supports.obl) · [results](Supports.json) · [finite Lean checks](Exact.lean) · [axioms](Exact.log). The empty row uses F16 directly. The program supplies the finite case list and computes the predicates.

## 3. Interaction, admission and selection

[F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) supplies the comparison pairing B on generated profiles. With F18, the effect of replacing v by Tᵤv on an unchanged probe z is

    B(Tᵤv,z) = other(B(v,z),change(B(u,v),B(u,z))).

This is an equation of answers from bilinearity. A simultaneous turn of every profile preserves the entire comparison table. The graph experiment updates one label representative and mirrors the changed incidence. The extra eligibility conditions are given in [the previous reconstruction](../ground-29078/Read.md).

**What the other live thread adds.** [Admission](../repair-lattice/primitive-lift/Admission.lean) assumes naturality of the permission and deterministic output under all transvections of the generated nondegenerate space. On a positive ordered pair the only possible outputs are 0, actor, target or their sum. The common stabilizer forces the output into the pair's plane. Transitivity transports one policy across the whole positive orbit. A permitted output which changes the target and stays positive relative to the actor forces the sum. This says nothing about a graph rule with extra incidence data unless it satisfies those hypotheses.

**The same symmetry obstructs a distinguished partner.** Suppose a rule with only nonzero actor a as input chooses x with B(a,x)=1, equivariantly. The change of frame Tₐ fixes a. Equivariance requires it to fix the selected x. But Tₐx=x+a differs from x. Contradiction. More generally, a choice on a transitive orbit of records exists exactly when the stabilizer of one representative fixes an allowed choice. Necessity follows as above. For sufficiency transport a fixed choice by any frame change taking the representative to the new record. Two such transports differ by a stabilizer element so the result agrees. For multiple orbits make the test separately. This is a mathematical criterion, with no assertion that a choice algorithm is available at a specified cost.

[Orbit.obl](Orbit.obl) enumerates six ordered positive pairs and four candidate outputs apiece on the two-dimensional plane. Changed and still positive together recover the sum. On the passing cases with actor A, both target B and output B remain free. [Results](Orbit.json). This finite check illustrates the general argument. Its cases already exclude denial.

## 4. From one observation to a reusable record

For each admitted continuation t define Q_h(t)=view(ht). [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) identify histories by equality of these functions. To compare varying permissions use a common request alphabet and a visible refusal if that is part of the interface. Equality then survives appending a common request a because Q_ha(t)=Q_h(at). For a deterministic machine the finite check asks if equal records give equal views and equal successor records for each request. Induction on word length gives sufficiency. A counterexample word gives necessity for a proposed exact future quotient.

On the [four-profile example](../ground-29078/Frame.obl) the current joint bit merges 00 and B. The suffix turn(A) separates them. Under that one admitted transformation the classes are {00,A}, {B}, {11}. Add turn(B) and A reaches 11 while 00 stays zero. The class splits. In this example a single addition to the action set changes the exact memory requirement from three labels to four. Both still fit in two fixed-length bits.

For nondeterministic branches, a set of possible readings per time can lose correlations across time. Histories producing 00 or 11 over two steps and histories producing 01 or 10 agree at each time in isolation. A permitted parity test of the complete trace separates them. This is exactly the support example from section 2. Preserving all trace outcomes does not automatically give an interactive strategy or a coherent amplitude model.

## 5. Complexity and the certificate defect

For a fixed finite table, covers asks determination. derive requests a construction. build counts shared nonlinear gates in the stated affine model. encode permits an output panel of specified width with a free final decoder. With x,y supplied, a two-bit panel can pass both unchanged for zero paid products. A single bit determining the nonconstant product must be the product or its complement. Neither is affine. Thus J₂=0 and J₁=1 here. The free decoder, access to x,y, and domain of four cases are essential.

Standard uniform complexity fixes a finite encoding and input length. P consists of decision languages decided by one deterministic polynomial-time algorithm. NP uses a polynomial-length witness and a deterministic polynomial-time verifier, with existence of an accepting witness precisely on yes inputs. coNP consists of complements of NP languages. See [Cook, pages 1–2](https://www.claymath.org/wp-content/uploads/2022/06/pvsnp.pdf). A separately supplied circuit per input length has a different uniformity requirement. Neither one finite table nor its gate count establishes an asymptotic class separation. A constant force answer on one fibre need not be inexpensive to discover.

[Proof.obl](Proof.obl) passes 15 interpreter judgments. The [result at index 13](Proof.json) records width 1 and budget 0. The [engine](../fundamental-9d56c052/rust/src/engine.rs#L2774) emitted a refutation payload dropping both parameters. The [certificate writer](../fundamental-9d56c052/rust/src/lean_cert.rs#L812) generated a one-gate obstruction. [Proof.lean, rejected line 132](Proof.lean#L132) asserts a false proposition. Lean caught it. The product is realizable with one gate.

[Checked.obl](Checked.obl) omits that one row and has a [successful compiler certificate](Checked.cert.json). [Exact.lean](Exact.lean) independently checks the eight affine panels at budget zero and a one-product witness. [Corrected.lean](Corrected.lean) replaces the faulty generated obligation in this study only. [Local patch script](correct.py) · [Lean output](Corrected.log). The upstream generator is unchanged. Do not treat the earlier blanket evaluator success as certification.

## 6. What was read

The snapshot includes every nonarchived interactive root in the local thread database updated since 19 December 2026 UTC at collection. There were 15, then a gap to 18 December. This is a reproducible activity proxy. Background agent jobs, tool payloads, image bytes and private reasoning are outside the text corpus. Files are cut by byte length before scanning. The physical text includes injected user-role environment material and repeated context. No claim of 5,868 independent turns.

[Counts](counts.tsv) lists root, segments, user records, commentary, finals, other assistant records, distinct message hashes within root, words, passages, lexically matched passages. [Files](files.tsv) gives root, segment, last complete line, prefix hash, path. [Messages](messages.tsv) gives location, time, role or phase, words, hash. [Passages](passages.tsv) gives location, start and end character offsets in the joined text, hash, [lexical codes](tags.py). [Answer index](answers.tsv) stores previews and headings. Run python3 -B show.py 01a28369.2.7209 here for a source answer. [Scanner](scan.py) · [independent extraction and digest comparison](extract.py) · [finite generator](joint.py).

All 5,868 message texts were processed twice and their hashes compared. The passage index has 73,959 entries, 41,186 with at least one lexical match. These labels do not establish translations. The 15 readings in Threads.md and the proofs here are selective intellectual synthesis. A full inference-by-inference formalization of all 595 answers remains incomplete.

## 7. Minimal record for a declared family of questions

For each case h and each allowed test t, let A(h,t) be the answer with its original type. For ordinary deterministic observation this can be a bit. For F16 use the set of attainable bits. For a refusal-aware machine include refusal explicitly. For a probabilistic claim use the requested probability or distribution, for a coherent model use the declared measurable response. Each conversion requires a specified model.

Form the row W(h)=(A(h,t)) over all admitted tests. A record R is sufficient for all these tests iff equal R implies equal W, by componentwise application of F15. Thus any sufficient R decodes W and W suffices itself. For a finite number m of distinct rows the minimum unconstrained fixed-width representation has ⌈log₂ m⌉ bits for m≥1, by counting and indexing. A query-restricted representation may cost more. Under a distribution the entropy of the row is at most log₂ m, with equality for a uniform distribution on the m rows. This last claim concerns average uncertainty, separate from worst-case width.

For execution add the following test. If two cases share W and both can perform a given act, require their successor W to coincide. For a partial deterministic action also require equal permission. These are exactly the conditions for a well-defined action on the quotient. To reverse the step also require equal successor W to imply equal prior W on the permitted domain. To substitute a local part include every permitted surrounding context in the tests. To choose an actor add a selector and check the stabilizer obstruction of section 3. These requirements concern different maps.

[Memory.obl](Memory.obl) · [three versus four classes](Memory.json) · [Orbit.obl](Orbit.obl) · [integrity checks](check.py). The first two programs, Supports and Proof together contain 129 interpreter judgments. Checked repeats 14 of Proof's judgments for certification.

The local [StandardComplexity.lean](../fundamental-9d56c052/lean/StandardComplexity.lean#L346) quantifies a single machine and polynomial parameters before the inputs. Its ClassNP halting clause explicitly ranges over witnesses within the length bound. The adjacent comment says all pairs. An external verifier can reject overlong witnesses first. The source's [decidesInTime](../fundamental-9d56c052/lean/StandardComplexity.lean#L228) requires halting and correctness on every input. The [dictionary example](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl) supplies a finite test list. The quantifiers differ.

**Certification scope.** [Budget.lean](Budget.lean) is the exact replacement theorem extracted from Corrected.lean. [Budget.log](Budget.log) records the standalone Lean pass. [check.py](check.py) compares the rest of Corrected.lean token for token with the certified Checked.lean after renumbering the final judgment, and checks the compiler's certificate hash. This split check is recorded in [check.log](check.log).
The combined Corrected.lean check also finished successfully. Its 21 theorem reports are in [Corrected.log](Corrected.log).
