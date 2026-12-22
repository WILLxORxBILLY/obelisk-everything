# The research programme: scope, shape and nature

Specification for the owner's review, 2026-11-06. **Scoping only.** Nothing here is authorized, no experiment has been begun, no code has been run and no vocabulary has been adopted. This document specifies *what kind of programme* the compiler work is, what it contains, what forces its order and where its boundaries sit. It does not schedule it and does not decide its theory.

It sits above two existing proposals and does not replace either:

- [research/programme.md](../../research/programme.md) — the ninety-day schedule (M1–M4), still awaiting the owner's decision.
- [research/architecture.md](../../research/architecture.md) — repository layout, claim ledger and gates, still awaiting the owner's decision.

The present document answers a prior question those two assume: given that the surface language is being made systematically parsable and the task is a compiling task, what is the shape and nature of the research programme that does it?

## 1. The object of the programme

The object is **Obelisk's surface language** — the words in which the theory is stated to a reader: *cone*, *surface*, *interior*, *height*, *departure*, *azimuth*, *reference point A*, *opposition*, *cell*, *cellspace*, *compatible*. These are not notation for something else. They are how the theory is actually said, and today their meaning is carried by prose, diagrams and the reader's judgement.

The programme's aim is a **total, deterministic denotation** from a delimited fragment of that language into the reference geometry, plus a checker, such that a claim's wording, its structure and its check are one chain rather than three representations held together by trust.

That last clause is the whole point. We have direct evidence of what the alternative costs: a record whose prose and whose graph could each look complete while disagreeing about what a change touched, and a mathematically false body with coherent receipts that passed every structural check. Both failures are failures of *correspondence*, and both are unrepresentable if denotation is deterministic — they become parse errors instead of quiet agreements.

So the programme is not "document the theory better". It is: **make the theory's own language answerable to a machine, without changing what it means.**

## 2. What kind of programme this is

It is a **formal-semantics and compilation programme for a specification language**. It borrows its standards from formal semantics and compiler construction, and it inherits their characteristic failure modes.

| | Programming-language compiler | This programme |
| --- | --- | --- |
| Source | program text | the theory's surface language |
| Target | executable behaviour | structure, proof obligations, views |
| Correctness | runtime semantics preserved | denotation preserved; meaning unchanged |
| Tests | program behaviour | adequacy probes, boundary cases, refutation cases |
| Failure mode | miscompilation | silent expressiveness loss or spurious precision |

Three consequences follow, and they shape everything below.

**2.1 A compiler's real product is its diagnostics.** Output is the cheap part. The value of a compiler is that when something does not fit, it says precisely *where* and *why*. Applied here, that inverts the usual reading of a failed parse: it is not a formatting complaint, it is **a finding about the theory's vocabulary** — evidence that the language lacks a distinction, conflates two, or has no denotation for a case the theory cares about. The programme is therefore a **gap detector for conceptual structure**, not a recording system. This is why it is research and not tooling: the diagnostics are the results.

**2.2 Meaning stays authorial; checking does not.** The compiler does not create meaning, cannot adjudicate what A *is*, and cannot decide that an opposed actor is "low activation" because the arithmetic says so. Primitive meaning and the in/out-of-fragment boundary are the owner's calls. The checker's verdicts — does this sentence denote, does this denotation satisfy the anchor — are not. Mixing those two authorities is how a semantics programme starts manufacturing theory.

**2.3 The three working modes keep different standing, and the compiler gates none of them.** Conceptual work (the owner's native mode) supplies primitives and judges adequacy. Mathematical translation supplies denotation. Formal verification checks the compiled fragment. Lab and measurement supply the external anchor. The formal mode stops being an optional island — but only for the fragment that compiles. **No claim must wait for compilation in order to be thought**; the ledger records the gap and carries on. This preserves the reason the earlier recommendation rejected formal-first: a programme whose first gate is unavailable to its only researcher is a stalled programme, whatever its rigour.

## 3. Shape: five layers and one ledger

The anatomy is a compiler front end, a middle end, a back end, an anchor, and a boundary register.

| Layer | Artifact | Question it answers | Failure looks like |
| --- | --- | --- | --- |
| **L0 Lexicon** | sorts, denotations, admissible operations, degeneracy rules | what does each primitive *pick out*? | a term with two denotations, chosen silently by context |
| **L1 Fragment** | grammar of the parsable surface language | which sentences are in scope? | grammar grows by convenience, not by need |
| **L2 Denotation** | syntax → structure; total or explicitly partial | what structure does this sentence assert? | a well-formed sentence denotes nothing, and nobody notices |
| **L3 Checker** | round-trip, conformance, boundary and refutation probes | does the denotation hold against the anchor? | green checks over an empty fragment |
| **L4 Targets** | Lean statements for the compilable sub-fragment; rendered views; dependency queries | what is this claim *for*? | Lean accepts a statement that is not the claim |
| **L5 Anchors** | exact geometry fixtures; primary-source locators; measurement | what is this checked *against*? | the anchor is itself only more language |
| **X Ledger** | register of out-of-fragment claims, with reasons | what does the language currently refuse to say? | the refusals are invisible, so the loss is invisible |

Two design rules govern the shape.

**The boundary is declared, not implied.** Every claim is either in-fragment — and then it *must* denote — or in the ledger with a stated reason. Silent drift out of the fragment is the one failure that makes the whole apparatus worthless, because it produces a green checker that certifies nothing. The ledger is therefore a first-class artifact, not an apologetic appendix.

**The anchor sits outside the language, by construction.** A deterministic semantics with no external anchor certifies coherence, not truth. The false-mathematics-with-coherent-receipts case is exactly that failure at small scale; at programme scale it would be the same error with better presentation. Anchors are: the exact computed geometry (strict, null, apex and rescaled fixtures), the primary-source locators that fix authorial meaning, and — later and separately — measurement.

## 4. The programme's measure: carried claims

The unit of work is a **claim**, not a file, a sentence or a line. A claim is **carried** when its full statement is in-fragment, its denotation is checked, and its anchor is satisfied. Anything less is partial, and partiality is recorded rather than rounded up.

This prevents the two ways a semantics programme flatters itself: counting compiled lines, and counting checks that pass. Neither is progress.

The claims presently worth carrying, with my spec-time assessment of their status. These are **candidates for the owner's adequacy decision**, not settled classifications:

| Claim | Candidate status | Why |
| --- | --- | --- |
| A constitutive of the represented local space, not a benchmark | in-fragment candidate | axiomatic; needs no derivation, only a sort and a denial rule |
| Cone and interior as reference geometry; interior's accounted part fixed through self-duality of the reference cone | in-fragment candidate | already has exact structure ([later position](../../sources/primary/later-current-position.md), C05) |
| Height a true scale from material end (0) to A (1), equal steps equal amounts | in-fragment candidate | one-dimensional, total, no boundary trouble |
| Departure `d = r − (1 − h)`, measured from the surface in A's frame | in-fragment candidate | stated in the primary record; degeneracy at the apex to settle |
| Compatibility: zero departure full, greater lower, placeable in A's space | in-fragment candidate | needs a precise "placeable" before it compiles |
| Activation = consequential salience in within-system engagement; opposition maximally activated; low pole apathy | **hard** in-fragment candidate | non-monotone in departure (P1); a naive encoding inverts the settled meaning |
| System-general scope, no human requirement | **meta-level** — ledger by design | constrains the theory's domain; not a claim about a cell's geometry |
| Configuration says little about dynamical state | **meta-level** — ledger by design | true, elementary, and not a denotable statement about the space |
| E/β sign correspondence and the readout transport | in-fragment, mathematically open | ([geometry thread](../../research/threads/geometry.md)) — the proof is the research, not the compile |
| Component–project composition | **blocked** on P2 | no join law yet to denote |
| Measurement priority with externally supplied L2 | **policy** — outside the fragment entirely | research policy, not theory of the space |

That the last four rows fall outside is a **scoping decision, and a load-bearing one**: the fragment covers object-level claims about the represented space and its cells. Research policy, adoption decisions and measurement strategy are not compressible into geometry, and trying to do so is how a formal system starts pretending to legislate method. Their exclusion is not expressiveness loss; it is scope.

## 5. The hard problems

These are the open questions; they are what make the programme research rather than engineering. Ranked by what they can stop.

**P1 — Non-monotonicity.** Activation rises with A's consequential salience and is maximal under opposition, while compatibility falls with departure. Any encoding that computes activation from departure gets the opposite answer in the most important case, and will do so consistently, elegantly and without complaint. The resolution needs a second axis — stance or opposition — and the theory must supply its meaning, not the compiler. **An answer has the shape:** two independent sorts, with a stated relation and a demonstration that the opposed-maximum case is carried.

**P2 — Composition has no law.** There is no established join for component–project relations; the open content is the converse of the known acyclic-database theorem ([composition thread](../../research/threads/composition.md)). This blocks the cellspace's language, because you cannot denote a whole you cannot specify. **Consequence: do the semantics first, the language second.** Attempting to compile composition is a category error until P2 yields either a theorem or a named obstruction.

**P3 — Degeneracies must be total or explicitly partial.** The apex has E=0 and no projective image; a surface cell has no strict opposed interior; a null normal cannot be de Sitter-normalised; positive rescaling preserves cuts but loses radial scale and cone depth. A fragment that panics on these is not total, and one that silently excludes them has quietly shrunk the theory. Every one of these must be either carried or named in the ledger with the reason.

**P4 — Adequacy against decidability.** The fragment small enough to decide may not be large enough to say the theory. The ledger measures the loss; the danger is optimising the ratio in the wrong direction — growing the grammar where parsing is easy and shrinking it where the theory is hard.

**P5 — Anchoring without circularity.** The denotation must be checked against something that is not the language: computed geometry, fixed source locators, later measurement. Where no such anchor exists, the honest state is *unverified denotation*, not "checked".

**P6 — Revision semantics.** Changing the lexicon invalidates compiled artifacts. What remains valid under the old assumptions, and what must be re-carried, is a typed question — the same question the earlier design answered with pinned bridges, now applied to vocabulary rather than to prose.

**P7 — Boundary drift.** The ledger only works if falling out of the fragment is *noticed*. A claim that quietly stops being parsable, and stays green because nothing checks it, is the programme's signature failure. This needs a mechanism — a coverage count over named claims is sufficient — and it is the one piece of bookkeeping that cannot be dropped.

## 6. Order forced by the object

This is a dependency claim, not a calendar. Each step is required by the previous one, and the order is not a preference.

1. **L0 primitives for the geometry core** — because the core already has exact rational fixtures and no external dependency, so denotation can be checked immediately rather than eventually.
2. **Degeneracy totality on that core** — apex, surface, null, rescaled. Carried or named.
3. **L2/L3 for core claims only** — the E/β correspondence, height, departure, compatibility.
4. **Compile to Lean for the sub-fragment that earned it** — the one place Lean pays for itself, because the statement is generated from a denotation rather than retyped from prose.
5. **Expansion by named claim, never by convenient syntax** — P4 governs.
6. **Composition, semantics before language** — P2 governs; this can stall the cellspace indefinitely and that is a legitimate state.
7. **Measurement anchoring last** — slow, external, separate. It does not gate the language; it is the only thing that stops the language closing on itself.

One scheduling consequence worth stating plainly: **the compiler consumes the ninety-day programme's output; it never gates it.** M1's geometry note proceeds in prose on its own terms, and its statements become the first fragment afterwards. Inserting a compile step into M1 would rebuild the formal-first stall in a new place, with new vocabulary.

## 7. Boundaries

What this programme is not:

- **Not theory adoption.** It does not decide whether Obelisk is true. It decides whether its language can be checked.
- **Not measurement.** W-077's priority and the qualification work stay separate; the anchor is external by design.
- **Not a product.** Rendered views and atlases are outputs of the back end, not the goal.
- **Not a replacement for thinking.** Conceptual work runs ahead of the fragment by design; the ledger carries the distance.
- **Not a repository migration.** Layout decisions remain with [architecture.md](../../research/architecture.md).
- **Not authorized.** No installs, migrations, Git changes, publication or adopted vocabulary follow from this specification.

## 8. Ownership and review

Thin, and split by kind of authority rather than by seniority.

| Role | Owns | Does not own |
| --- | --- | --- |
| Owner (Will) | primitive meaning, adequacy, the in/out-of-fragment call | parser mechanics, checker verdicts |
| Translation owner | lexicon, denotation, checker, diagnostics | what the primitives *mean* |
| Independent checker | re-derives denotations for a sample without seeing the fragment's construction | authorship of the fragment |
| Anchor owner | exact geometry fixtures, source locators | the vocabulary |
| Measurement | external anchor, separately governed | the language |

Review triggers on **lexicon revision**, not on a calendar. A revision that changes a primitive's denotation is the event that invalidates compiled artifacts, so it is the event that requires an independent check.

## 9. What would show the premise false

The programme is falsifiable, and these are the observations that would count against it:

1. **Carried-claim share stays low and does not grow with effort** — the language resists, rather than the effort being early.
2. **Every new claim needs new primitives** — no compositionality. That is a glossary, not a language, and the compiling premise fails.
3. **The checker passes sentences the owner judges wrong** — denotation has drifted from meaning, and the apparatus is manufacturing confidence.
4. **Lean accepts compiled statements that are disputed as the claim** — translation loss at the back end, invisible precisely because the proof succeeds.
5. **The anchor cannot be stated without the language** — circularity, and the determinism is decorative.
6. **The ledger empties by reclassification rather than by progress** — claims moved to "policy" or "meta" to keep the checker green. This is P7 arriving through the front door.

## 10. What exists at the end, if it works

Artifacts, distinguished from results:

| Artifact | Kind |
| --- | --- |
| Lexicon specification with denotations and degeneracy rules | spec |
| Fragment grammar with a declared boundary | spec |
| Denotation function, total on the fragment | spec |
| Checker with boundary and refutation cases | instrument |
| Compiled corpus of carried claims | corpus |
| Boundary ledger with reasons | record |
| Adequacy report: what the language can no longer say | **finding** |

Only the last is a result in the sense the ninety-day programme uses. The rest are the conditions under which it can be stated.

## 11. Decisions this needs from the owner

1. Is "agentic cellspace" a coordinate space (cells indexed by height and azimuth about A) or a topology on agents? Denotation differs, and P2 depends on the answer.
2. Does the fragment cover definitions and constructions, or only assertoric claims? Constructive language compiles differently from declarative.
3. How strict is totality at degeneracies — reject, or admit declared-unknown with an explicit unknown value?
4. Does the first fragment target Lean at all, or stop at denotation-plus-anchor until the vocabulary settles?
5. Who co-owns the boundary ledger with you — a deputy for the mechanical calls, or is every in/out judgement yours until the ledger stabilises?
6. Is the geometry core the agreed first beachhead, accepting that composition then waits on P2?

Nothing in this specification should be acted on until those are answered; several of them change the shape rather than the schedule.
