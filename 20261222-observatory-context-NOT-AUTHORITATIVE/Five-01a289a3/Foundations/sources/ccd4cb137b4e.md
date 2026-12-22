# Proof audit of the proposed converse

**Refuted.** Fix a state space and two actions A and B. The proposed implication is that a candidate agreeing with some internal word in every comparison of arbitrary words is itself internal. This is a test of the converse of the [earlier forward theorem](../transport/README.md), which remains valid. The failure persists if one also requires every unary map commuting with A and B to commute with the candidate.

## Claim and scope

For a fixed alphabet of known actions, let $L(F)(u,v)$ be equality, as functions on every input, of the two orders of words $u,v$ with the same unknown $F$ substituted throughout. The comparison alphabet includes identity, composition and repeatable use. Quantify over all finite words. A true value means quiet. Test whether $L(F)=L(C)$ for a word $C\in\langle A,B\rangle$ implies $F\in\langle A,B\rangle$. The countermodel uses reversible permutations on eight states. Its exact fibre theorem allows every endomorphism as candidate. No completion, grading, probabilities or free tags enter this claim.

A separate identification claim asks whether the entire set of transformations executable with A and B present determines whether access to a particular extra operation survives their separate removal. The countermodels use precisely the two policies in [Can](Probe.lean#L887). They keep the state space fixed under removal.

## Dependencies

- **Conventions.** [Actions and words](Probe.lean#L9) plus the prior inductive program definition in [Transport](../transport/Probe.lean#L65). The earlier symmetric relation alone has no evaluator.
- **Internal proofs.** Word factorization and cancellation imply the residual criterion. The eight-state orbit calculation fixes the two unary possibilities. The triple test rules out implementation. Together these give the exact comparison fibre. A reversible two-slot witness attains its repair.
- **Imported results.** [Obelisk recovery](../../../obelisk-v7/core/Obelisk/Recovery.lean) converts equality on record fibres into decoders on the range. The port result uses the guarded [closure and context quotient](../../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean). These imported results supply no availability law.
- **Separate constructive converse.** A forward orbit of panels defines a conditional switch. Internal inverses ensure the orbit and its complement are preserved. The identity list and two unequal output values detect any nonconstant outsider. The orbit is determined before choosing the candidate. The assumption that an apparatus may realize the switch remains external.
- **Computation.** Paired evaluations of the same program on two unknowns are saturated under multiplication in [audit.py](audit.py). Comparing each pair of attained evaluations suffices since both sides of a query can be chosen independently. The kernel proofs avoid reliance on enumeration beyond their checked finite cases.

## Obligations

| Question | Evidence | Verdict |
|---|---|---|
| Do the original constituents genuinely interact? | A and B fail to commute. Both also fail to commute with R. [data](Probe.lean#L659) | Pass |
| Does R pass every program comparison with C? | $RC=Z$ commutes with every generator and is invertible. [sameContext](Probe.lean#L690) | Pass |
| Could a different program for each input serve as one program? | Every pair is matched, yet the ordered-triple test is violated. [pointwise](Probe.lean#L644) | Refuted |
| Could an arbitrary quiet unary probe repair the implication? | Every such probe is identity or Z. [unary](Probe.lean#L684) | Refuted |
| Is one additional bit necessary and sufficient on the exact fibre? | The record has two possible targets. The two-slot commutation answer separates them. [priceOnFibre](Probe.lean#L857) | Pass |
| Can one infer independent control from the intact menu? | The same transformation set has two different removal responses. [removal](Probe.lean#L955) | Refuted |
| Does the broader converse secretly require every candidate to be invertible? | The switch needs only two distinct output values. [nonconstant](Probe.lean#L1071) | Pass under internal reversibility |
| What if candidates can reset? | A three-state reset passes every unmarked power test. One protected toggle separates it. [resetLimit](Probe.lean#L1126) | Exact exception |
| Do the witnesses follow physically from the primitive? | The primitive admits the original limited menu. Conditional swaps, state access and removal are distinct permissions. | Unestablished |

## Decisive negative cases and checks

The negative examples are explicit. The two worlds for the first question differ by multiplication by the nontrivial central flip. For the second question they have the same executable transformations before intervention. Their difference is where control is granted. These are distinct unknowns with separate one-bit repairs. The mechanism of a physical controller is outside the model.

The current proof uses all-input commutation and comparison of words. The older static alternatives passing 1,800 positive tests while failing silent calibrations are retained in [calibration.log](prior/static/calibration.log). The [alternative witness](prior/static/witness.log) still passes its own positive tests. The strengthened experiments use a larger operation domain. No previous failed positive-only argument is reused as a premise. The six prior adversarial suites and the 64 cross-table checks are replayed from [the pinned archive](prior/Transport.zip). See [input hashes](prior/frozen.sha256), [prior checks](prior/check.log), [static checks](replay-static.log) and [guarded control](prior/control.log). The older rational action calculation is a separate negative control. Its geometric hypotheses play no part in the converse.

Run **sh verify.sh** from this folder. The proof command is **lean -j1 -DwarningAsError=true Probe.lean** under Lean 4.36.0 after sourcing the supplied environment via the wrapper. The checker requires a printed axiom report for every new theorem and permits only propext, Classical.choice and Quot.sound. The suites run sequentially with no Lake build. [Verification log](verify.log)

The native computation uses the checked launcher, an expected SHA-256 replay and the local core compiler. Cases 0 and 1 are the three-column choice and the entire enlarged three-column group. Cases 2 and 3 are the fixed port menu and the row-selected bit. The last case counts one supplied query function. The Lean selector proof ensures that the choice uses the observed row alone. [Native receipt](native/checked-result.json) · [Four-column controls](native/control.json)

The all-$n$ width proof is written in [the derivation](README.md). The computation checks representative supports, orbit witnesses and group enumeration for $n=3,\ldots,7$. It does not exhaustively enumerate every possible map on large powers. The visualization uses the finite formulas, and screen positions are illustrative.

## Remaining physical question

A quiet relationship becomes internally implementable for nonconstant candidates with reversible constituents if an accessible probe can conditionally exchange two slots on the internal orbit and the candidate gives that probe no new contact. The least demanding next physical test for the eight-state case is whether the [specific two-slot involution](Probe.lean#L724) can be realized under the proposed encounter rules. For independent control the test is instead [single-control removal](Probe.lean#L918). Neither permission is forced by the bare comparison table.

**Provenance.** Self-review using the Mathbox proof-audit checklist. The reviewed [Probe.lean](Probe.lean) has SHA-256 924a505f957cc5c7e0e54d9533585a6e3a7d2fa7c71afaf5d96d823f73752f94. The prior Transport archive digest is 58ca1415fc971b693ed4d5a349b7a6c396eab5040db074af4c0238780fac7333. This review makes no priority claim.
