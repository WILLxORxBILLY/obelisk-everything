# Why this system, for this programme, now

Decision memo for Will. 2026-11-06. Companion to [the recommendation](obelisk-research-system.md); the recommendation text is unchanged and still the revision independently reviewed in `runs/20261105-research-system-design/reviews/megatron/`.

This memo makes the positive case. It does not add evidence, relax a limit or re-open a settled finding.

## The claim

Of the systems we could plausibly run Obelisk on, this one is the best available bet **given three facts about this programme** — and the bet is deliberately built so that being wrong is cheap to detect and cheap to reverse.

Those three facts are not preferences. They are constraints that eliminate most of the design space, and they are why importing a generic "research OS" would fail here.

### Constraint 1: one person, intuitive mathematics, no proof practice

You reason in geometry and structure and are fluent in it. You are not a handwritten-proof practitioner and should not become one. That single fact rules out the tidy answer — *formalize first, then everything follows* — because a formal-first system has exactly one entry point, and it is the one step you have said you will not do. A pipeline whose first gate is unavailable to its only researcher is not a rigorous system; it is a stalled one.

It also rules out the opposite tidy answer — *just keep notes and be disciplined*. Not because discipline is bad, but because the work that has to happen between your intuition and a machine-checkable statement (faithful translation, correspondence to established theory, obligation-finding, tactic repair) is real labour that someone must own. If no agent owns it, it does not happen; it becomes the thing you do late, badly, under time pressure, or never.

The design answers this by making the formal track a **translation and correspondence service with an agent owner and a published mapping**, rather than a gate you must personally clear ([§1](obelisk-research-system.md), [§4](obelisk-research-system.md)). Lean is an optional island; the programme's root is meaning, not proofs.

### Constraint 2: the meaning is subtle enough that our own tooling got it wrong

This is the constraint people underrate. W-082/W-083 settle activation as A's *consequential, existential salience within a system's engagement* — including opposition, where an opposed A is maximally activated — with system-general scope. The natural, plausible, wrong reading is "compliance" or "performance". An agent with a well-designed ontology and no contextual prose will drift to the wrong reading, confidently, and then build on it.

We watched this happen in miniature: the programme's own earlier framing treated configuration-versus-dynamical-state as a discovery, and you had to correct it. That is not a failure of intelligence; it is what happens when a concept is represented as a row.

So the architecture puts **explanatory bodies in charge of context** and treats the typed index as a pointer system, not the meaning itself. Mappings carry what they preserve and what they lose. Warrants stay plural: authorial standing, interpretation, proof, execution, measurement and empirical support are separate, because a schema that merges them will eventually let a passing test impersonate a true statement.

We have direct evidence for that last point, not just a principle. In the adversarial harness, a **mathematically false body with coherent synthetic receipts passed every structural check**. Schema quality cannot buy semantic truth. Any design that promises "the record system will keep us honest" is making a promise it cannot keep; the honest version is "the record system will make dishonesty visible to a reviewer who looks."

### Constraint 3: this programme has already been eaten once by its own apparatus

The canonicle/oversight architecture is dead by your correction. Its folders are provenance, not requirements. That history is the strongest argument against the tempting over-correction: replacing a failed authority apparatus with a *better* authority apparatus, more schemas, more mandatory gates, more human sign-off.

So stewardship here is **thin and bounded by design**: one accountable owner of the frontier, one named owner per artifact, a different reviewer for evidence, a hard cap on work in progress, and a weekly pass over two questions — with the full deferred queue retained underneath even though the digest shows only two ([§6](obelisk-research-system.md), [operating playbook](../runs/20261105-research-system-design/operating-playbook.md)). That last clause matters: a digest that hides deferred decisions is how a system quietly accumulates the backlog it was meant to prevent.

## The decisive test: the leading alternative failed on its own promise

The genuine competitor was never "nothing". It was the **graph-owned system**: model the research as typed nodes and relations, let traversal own meaning, impact and change. It is more elegant, more queryable, and it is what a competent engineer would build first.

We built a reference implementation of the contract and attacked it. The result is the single most useful thing the study produced:

> Removing one dependency edge *and* its declared transitive/review entry left the prose use intact, and validation accepted the record with no errors. **The graph and its own impact report agreed on an incomplete account.** ([blind spot 1](../runs/20261105-research-system-design/verification/blackout/report.md))

That is the graph-first architecture's core promise — *the graph tells you what a change affects* — failing in the direction that matters. Not crashing: agreeing with itself while missing a dependency. You cannot fix that with a better graph, because the missing edge is not in the graph by construction. You fix it by asking a human-or-agent reader to declare the uses they actually found, independently of traversal, and by suspending affected current-use claims when that sweep is incomplete.

The repair is now in the contract: a **bounded independent use-site coverage receipt**, with unknown coverage suspending the affected claims rather than silently passing them ([record contract v0.2](../runs/20261105-research-system-design/record-contract.md)). The graph still exists — it is genuinely useful for finding things — but it no longer gets to be the sole authority on what a change touched.

That is the design's whole argument in one sentence: **the graph is a finding aid, the prose body owns meaning, and a declared sweep owns coverage.**

## Why the other candidates lose, specifically

| Candidate | Where it breaks for *this* programme |
| --- | --- |
| Formal-first / Lean-rooted programme | First gate unavailable to the only researcher; stalls before the science starts. Kernel validity also would not certify the mapping — `checkdecls` verifies declaration existence, `\leanok` is an author *claim*, and Verso Blueprint's `isProved` is a transitive-hole analysis, not an axiom or semantic audit ([branch verification](../runs/20261105-research-system-design/branches/formal/verification.md), [primary-document review](../runs/20261105-research-system-design/reviews/formal-review.md)) |
| Dossier / claim-ledger-first | Reduces contextual meaning to rows; exactly the failure mode Constraint 2 describes. It would have encoded "compliance" and been internally consistent about it |
| Graph-owned interpretation and change | Tested and failed on its own central promise (above). Remains valuable as a *comparator*, and Stage 4 lets it win if it earns its keep |
| Wiki / notes-only, no typed index | Nothing distinguishes authorial meaning from agent inference from proof from measurement; drift is silent and unbounded |
| Heavy governance / mandatory approvals | Re-runs the dead canonicle pattern; makes you the metadata clerk and default adjudicator, which is the burden we are trying to remove |
| Buy a platform (Notion/Obsidian-native/LabArchives/etc.) | Couples the scientific record to a vendor's data model and exit costs; our own portability probe already showed the disease — a copy that carries 42 passing tests but fails the full check with 37 dangling evidence links is a system whose value lives only inside its house |

## The asymmetry argument

Suppose the recommendation is wrong.

- **Too light:** you add a relation type, a review step, or a renderer later. Those are additive, local and cheap. The content — the explanations, mappings, evidence — is still there in plain text, still readable in ten years, still diffable.
- **Too heavy:** you have rebuilt an authority apparatus, you are its administrator, and the research has slowed. That cost is recurrent and hard to unwind, and this programme has already paid it once.

The design is chosen so the reversible choice is the one we made. Markdown in replaceable Git, an optional index, an optional formal island, a provisional public adapter, and a steward that can be switched off in favour of a passive manual baseline. Nothing here is load-bearing on a vendor, a database engine, or a running service.

## What would change my mind

A persuasive case has to be falsifiable, so:

1. **If the graph comparator passes the same adversarial suite** — including declared-use coverage — then the typed-graph system dominates on queryability and should win. Stage 4 is built to let it.
2. **If you tell me the real bottleneck is retrieval, not integration** — that insight is being lost in your external notes rather than in the record — then the priority ordering inverts and the bridge work should go first.
3. **If, in the pilot, you are still the person repairing meaning and chasing status**, the stewardship model has failed regardless of how clean the records look. That is the measured outcome that matters, and no fixture in this study can substitute for it.
4. **If the portability probe cannot be made to pass** with the real archive, the "replaceable Git + plain text" claim is weaker than stated and the platform section needs revision before any migration.

## What I am asking for

Not adoption. Authorization for a **small, additive, no-install pilot** on this design with a pre-frozen baseline, so we learn whether it reduces *your* burden — the only claim that would justify continuing. If it does not, the passive manual baseline is a legitimate outcome and is already specified as such.

Confidence: high that the separations (meaning / mapping / warrant / coverage) are necessary; moderate that this exact stack and cadence is the best instantiation; unknown, and only you can settle, whether it reduces your organizing burden in practice.
