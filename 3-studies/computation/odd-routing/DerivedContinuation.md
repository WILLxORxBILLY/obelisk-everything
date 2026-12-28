# Can the interaction law force history-based continuation?

[Proof](DerivedContinuation.lean) · [Kernel output](derived-continuation.log) · [Witness and binary repair](Availability.lean)

The strict overlapping handoff provides a candidate rule. From a pair of distinct active labels, retain either side and replace the other by their mixed result. LegalParity.choices proves that its possible next results are exactly the two active labels other than the current result. Granting that either handoff is permitted is additional access structure. The interaction table specifies each result and does not itself establish the scheduling permission.

The asymmetric reusable persistent model admits the legal chronological histories AC and ABA from one preparation. Both finish at the same persistent endpoint. AC permits A or B next. ABA permits B or C next. Thus the same history does not determine the available next results. DerivedContinuation.twoLive proves that both histories extend to arbitrarily long legal continuations, with a specific alternating sequence of later results. This is an existence proof. It does not say either particular schedule is forced or that the pair is reconstructed from the persistent endpoint.

The endpoint and possible-next-result calculation is checked in Availability.witness. DerivedContinuation.noFactor applies Obelisk.recovery_iff_constant_on_fibres to the complete availability function. For the single query asking whether C is available, Availability.repair proves that every repair distinguishes the two witness histories and that one bit suffices for this binary question. It does not assert one bit repairs every possible availability collision.

For any proposed experiment family, DerivedContinuation.criterion states the exact test. A continuation function factors through the persistent endpoint if and only if it is constant on every fibre of that endpoint. Thus one can force history-based continuation by requiring this condition, or by specifying a larger state from which availability is recoverable. Neither condition is established by the mixed table alone. The condition is weaker than the existence of a group structure but is exactly the operational claim being sought.

Under the separate reusable sixteen-state assumptions and the no-repeated-result overlap rule, Continuation.sufficient proves that endpoint recovery of the current result for every legal word through length four forces regular quaternion history. The current result and complete set of two available next results determine each other on nonempty histories. This conditional theorem does not establish that a regular history itself admits the availability decoder, or that the continuation rule is compulsory.

Replay with Lean 4.36.0, one job and warnings as errors. From this directory set LEAN_PATH to this directory and the read-only v7 build library. Compile Continuation, Availability and DerivedContinuation in that order. No Lake build is needed.
