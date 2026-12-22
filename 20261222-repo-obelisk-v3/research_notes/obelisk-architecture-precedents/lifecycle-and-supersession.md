# Lifecycle, maturity stages, immutability and supersession: how mature institutions do "never edit, only supersede"

Research date: 2026-11-25. Method note: primary pages were fetched and read through an extraction model, so short quotes below are as returned by that tool; anything load-bearing should be re-checked against the linked page before being quoted in a final report. Items I could not source are listed under Gaps, not asserted.

## 1. IETF RFCs: immutability, status categories, Obsoletes/Updates, errata, Internet-Drafts

### Takeaway
The RFC series is the canonical "frozen record + separate status layer" design: the numbered document's content is fixed, while status (maturity level, Historic), relations (Obsoletes/Updates and their inverses) and errata live in metadata outside the document. Two known weak points: the maturity ladder was largely unused (hence the 2011 cut from three levels to two), and the "Updates" relation is semantically overloaded and still under repair in 2026.

### Cited Findings

**States**
- RFC 2026 defined three standards-track maturity levels (Proposed Standard 4.1.1, Draft Standard 4.1.2, Internet Standard 4.1.3) and off-track categories Experimental (4.2.1), Informational (4.2.2) and Historic (4.2.4); BCP is a separate numbered sub-series (section 5). — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)
- RFC 6410 (2011) reduced the ladder to two levels; the second "is a merger of Draft Standard and Standard". — [RFC 6410](https://www.rfc-editor.org/rfc/rfc6410.html)
- Criteria for Proposed Standard to Internet Standard (RFC 6410 section 2.2): at least two independent interoperating implementations with widespread deployment; no errata that would break interoperability; no unused features that greatly increase complexity; if patented technology is needed, two independent successful uses of the licensing process. — [RFC 6410](https://www.rfc-editor.org/rfc/rfc6410.html)
- Existing Draft Standards kept that label "absent explicit actions"; they could be reclassified up, or the IESG could reclassify them down to Proposed Standard after two years. — [RFC 6410](https://www.rfc-editor.org/rfc/rfc6410.html)

**Who moves items**
- Standards actions are approved by the IESG (RFC 2026 section 6.1.2). A specification must stay at Proposed Standard for at least six months (section 6.2). — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)
- Retiring: the IESG "shall approve a change of status of the old specification(s) to Historic" (section 6.4); a specification superseded by a newer one is assigned to Historic (section 4.2.4). — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)

**Immutability**
- RFC 9280 section 7.6: "Once published, RFC Series documents are not changed." — [RFC 9280](https://www.rfc-editor.org/rfc/rfc9280.html)
- The RFC Editor errata page: "Because RFCs do not change after publication", errata are the channel for noting errors, and errata "are not incorporated into the TXT, PDF, or XML formats of RFCs." — [RFC Editor errata definitions](https://www.rfc-editor.org/errata-definitions/)
- Refinement, and partial conflict with the above: RFC 9720 replaces the older blanket rule with "RFCs may be reissued, but the semantic content of publication versions shall be preserved" (to the greatest extent possible). The definitive format is RFCXML; reissue reasons include schema updates, XML errors and tooling changes; the production centre "will keep a public record of when it reissues any RFC" and archives prior versions with dates. — [RFC 9720](https://www.rfc-editor.org/rfc/rfc9720.html)
- A new version of an Internet Standard "must progress through the full Internet standardization process as if it were a completely new specification"; once it reaches Standard it usually replaces the old one, which moves to Historic (section 6.3). — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)

**Replace/amend metadata**
- RFC 7322 section 4.1.4: when an RFC obsoletes or updates earlier RFCs, this goes in the document header as `Updates: nnnn` / `Obsoletes: nnnn`, numbers in ascending order. The style guide does not define the semantics of either word. — [RFC 7322](https://www.rfc-editor.org/rfc/rfc7322.txt)
- The inverse pair "Updated by" exists as a tag pair with "Updates" (the forward tag is in the new document; the inverse is attached to the old one as metadata). — [draft-kuehlewind-rswg-updates-tag-03](https://www.ietf.org/archive/id/draft-kuehlewind-rswg-updates-tag-03.html)

**Errata as a separate channel**
- Errata statuses: Reported ("has not been verified"), Verified, Held for Document Update ("should be considered in future revisions of the RFC"), Rejected. Types: Technical, Editorial. Verified errata are "verified by the appropriate parties". — [RFC Editor errata definitions](https://www.rfc-editor.org/errata-definitions/)

**Stable identifiers**
- An Internet Standard gets an additional `STDxxx` label "but it keeps its RFC number and its place in the RFC series"; BCPs likewise get a BCP number "while retaining its RFC number(s)". So there are two identifier layers: an immutable per-document number and a stable per-topic label whose target can change. — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)
- A corrected RFC can be republished "(with a new number)" without resetting the time-at-level clock (section 6.2). — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)

**Mutable pre-stage**
- Internet-Drafts unchanged for more than six months, or published as an RFC, are "simply removed from the Internet-Drafts directory". "Under no circumstances should an Internet-Draft be referenced" by papers or compliance claims (section 2.2). — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)

**Conflict resolution**
- Appeals chain (section 6.5): Working Group chair, then Area Director, then IESG as a whole, then IAB; claims that the procedures themselves are inadequate go to the Internet Society Board of Trustees. — [RFC 2026](https://www.rfc-editor.org/rfc/rfc2026.txt)

**Criticisms and failure modes**
- Ladder disuse: "the vast majority of Standards Track documents are published as Proposed Standards and never advance"; "Very few specifications have advanced on the maturity ladder in the last decade." — [RFC 6410](https://www.rfc-editor.org/rfc/rfc6410.html)
- Overloaded relation: the July 2026 draft says working groups "tend to apply different meanings" to Updates/Updated by, and proposes splitting it into "Amends", "Extends" and "See Also"; it concedes mapping existing "Updated by" entries is "not always straight forward". Still an individual draft; no adoption found. — [draft-kuehlewind-rswg-updates-tag-03](https://www.ietf.org/archive/id/draft-kuehlewind-rswg-updates-tag-03.html); [datatracker](https://datatracker.ietf.org/doc/draft-kuehlewind-rswg-updates-tag/)
- A 2020 list thread argued authors used "Updates" when they meant "See Also", wasting implementers' time. — [ietf mail archive](https://mailarchive.ietf.org/arch/msg/rfc-interest/dbKHGNmaH4kMZgIP_GaZNWtreWw/)
- A 2018 IESG wiki page on the tag describes itself as draft text that "does not provide normative guide". — [IESG wiki: use of Updates tag](https://wiki.ietf.org/group/iesg/useofupdatestag)

### Inferences
- The RFC model separates three things that are often conflated: (a) the content record (frozen), (b) the standing of that record (mutable status in an index), (c) the relations between records (forward link written into the new record, backward link maintained in the index). Only (a) is immutable.
- "Immutable" in practice means "semantics frozen", not "bytes frozen": RFC 9720 explicitly allows re-rendering with a public change log. A scheme that hashes bytes would need to distinguish presentation from content, or accept that re-rendering creates a new object.
- Errata are a third channel between "edit" and "supersede": a typed, status-carrying annotation against a frozen document, with "Held for Document Update" acting as a queue for the next superseding document.
- A maturity ladder that requires extra work to climb, with no penalty for staying at the bottom, will be left at the bottom. The IETF's own fix was fewer levels, not more.
- A single generic "Updates" edge is too coarse. The 2026 proposal's three kinds (amends = changes normative content; extends = adds optional content; see also = relevant, non-binding) is a ready-made edge taxonomy.

### Gaps
- I did not fetch a primary RFC Editor page that defines "Obsoleted by" as metadata on the RFC info page; the inverse tags are evidenced only through the 2026 draft's wording.
- RFC 8729 (RFC series and RFC Editor) was not read directly.
- No count obtained of how many RFCs are Internet Standard versus Proposed Standard today.

## 2. Language-design and standards processes: PEPs, Rust RFCs, Go proposals, TC39, W3C, Kubernetes KEPs

### Takeaway
All six freeze the decision document at acceptance and move "living truth" elsewhere (language reference, the spec, the code). They differ in how fine the pre-acceptance staging is: TC39 and Kubernetes gate on evidence (tests, implementations, production use), PEP/Rust/Go gate mostly on a consensus decision. The explicit supersession metadata is nearly identical across PEP and KEP.

### Cited Findings

**Python PEPs (PEP 1)**
- Types: Standards Track, Informational, Process. Status values: Draft, Active, Accepted, Provisional, Deferred, Rejected, Withdrawn, Final, Superseded. — [PEP 1](https://peps.python.org/pep-0001/)
- Meanings: Final is set when the reference implementation is complete and merged; Provisional is "short for 'Provisionally Accepted'" pending user feedback; Active is for Informational/Process PEPs "never meant to be completed"; Withdrawn is the author's own call; Deferred when "no progress is being made". — [PEP 1](https://peps.python.org/pep-0001/)
- Who decides: "The final authority for PEP approval is the Steering Council"; a named PEP-Delegate may be given authority to approve or reject; PEP editors handle numbers and status changes. — [PEP 1](https://peps.python.org/pep-0001/)
- Immutability: PEPs "are no longer substantially modified" after Accepted, Final, Rejected or Superseded; a resolved PEP is "a historical document rather than a living specification"; formal documentation "should be maintained elsewhere" (Language Reference, Library Reference, PyPA specs). — [PEP 1](https://peps.python.org/pep-0001/)
- Metadata header fields: `PEP`, `Title`, `Author`, `Sponsor`, `PEP-Delegate`, `Discussions-To`, `Status`, `Type`, `Topic`, `Requires`, `Created`, `Python-Version`, `Post-History`, `Replaces`, `Superseded-By`, `Resolution` (dated link to the acceptance/rejection post). — [PEP 1](https://peps.python.org/pep-0001/)
- Rejected PEPs are kept: "It is still important to have a record of this fact." — [PEP 1](https://peps.python.org/pep-0001/)
- Identifiers: next available number, assigned by editors or claimed by committers; numbers below 100 are meta-PEPs. — [PEP 1](https://peps.python.org/pep-0001/)

**Rust RFCs**
- Lifecycle: pull request, then a final comment period that "lasts ten calendar days" with disposition "merge, close, or postpone", then merged = "active". The relevant sub-team decides. — [rust-lang/rfcs README](https://github.com/rust-lang/rfcs/blob/master/README.md)
- "Being 'active' is not a rubber stamp"; each accepted RFC has a tracking issue for implementation. — [rust-lang/rfcs README](https://github.com/rust-lang/rfcs/blob/master/README.md)
- Amendment rule: "Only very minor changes should be submitted as amendments. More substantial changes should be new RFCs". — [rust-lang/rfcs README](https://github.com/rust-lang/rfcs/blob/master/README.md)
- Identifier: the RFC number is the pull-request number. — [rust-lang/rfcs README](https://github.com/rust-lang/rfcs/blob/master/README.md)
- Criticism, record vs living truth: RFC 1636 argued the canonical source for new features was the RFCs and that the Reference "is substantially out of date", and proposed requiring documentation before stabilization. — [Rust RFC 1636](https://rust-lang.github.io/rfcs/1636-document_all_features.html)
- Criticism: accepted RFCs "are also not normative, even once completed" because they are not kept up to date. — [internals thread, "Life after an RFC"](https://internals.rust-lang.org/t/life-after-an-rfc/4126)
- Criticism: users treat accepted RFCs as documentation or specification, and it is ambiguous whether an RFC describes the end state or the change. — ["We need to talk about RFCs"](https://www.ncameron.org/blog/the-problem-with-rfcs/) (the search tool attributed this post to a different author than the hosting site suggests; attribution unverified)

**Go proposals**
- States: Incoming, Active, Likely Accept / Likely Decline (starts a final comment period of about a week), Accepted, Declined, Declined as Duplicate / Infeasible / Retracted / Obsolete, Hold. — [golang/proposal README](https://github.com/golang/proposal/blob/master/README.md)
- Decider: a proposal review group meeting roughly weekly; if no consensus, the usual result is decline; if the group cannot find a next step, the Go architects decide and document the rationale; if they disagree, a single arbiter decides and documents it. — [golang/proposal README](https://github.com/golang/proposal/blob/master/README.md)
- Identifier: design docs are `design/NNNN-shortname.md` where NNNN is the GitHub issue number. — [golang/proposal README](https://github.com/golang/proposal/blob/master/README.md)
- Reconsideration is governed by reference to an external "Open Decision-Making" essay rather than by an in-document supersede field. — [golang/proposal README](https://github.com/golang/proposal/blob/master/README.md)

**TC39 (ECMAScript) stages**
- Stage 0: new proposal, not under consideration; no entrance criteria. — [TC39 process](https://tc39.es/process-document/)
- Stage 1: under consideration. Entrance: a champion; prose on problem and solution shape; discussion of key algorithms and cross-cutting concerns; a public repository. — [TC39 process](https://tc39.es/process-document/)
- Stage 2: preferred solution chosen but "the design is a draft and may still change significantly". Entrance: all high-level APIs and syntax described; initial spec text (placeholders acceptable). — [TC39 process](https://tc39.es/process-document/)
- Stage 2.7: "approved in principle and undergoing validation". Entrance: complete spec text; sign-off by assigned reviewers and editors. Only changes elicited by tests, implementation or usage will be requested. — [TC39 process](https://tc39.es/process-document/)
- Stage 3: "recommended for implementation". Entrance: sufficient testing and pre-implementation experience. — [TC39 process](https://tc39.es/process-document/)
- Stage 4: complete; "No further changes will be made to the proposal." Entrance: two compatible implementations passing Test262; significant in-the-field experience; integrated spec pull request signed off by editors. — [TC39 process](https://tc39.es/process-document/)
- Who moves: "The committee must approve proposals for progression to each stage", by consensus. — [TC39 process](https://tc39.es/process-document/)
- Regression is first-class: a champion "may request regressing a proposal to an earlier stage, or withdrawing it"; consensus and a written rationale are required. — [TC39 process](https://tc39.es/process-document/)
- Conditional advancement: time-limited, tied to an open issue; if resolved "the proposal automatically reaches the next stage"; if not, it does not advance. — [TC39 process](https://tc39.es/process-document/)

**W3C Process (18 August 2025 version)**
- Recommendation-track stages: Working Draft, Candidate Recommendation (Snapshot and Draft), W3C Recommendation; terminal/side states Superseded, Obsolete, Rescinded Recommendation and Discontinued Draft; off-track Group Note, W3C Statement, and a Registry track. — [W3C Process](https://www.w3.org/policies/process/)
- Three distinct "no longer current" states: Superseded = "replaced by a newer version that W3C recommends for new adoption"; Obsolete = lacks market relevance but has no fundamental problems; Rescinded = W3C "no longer endorses" it. — [W3C Process](https://www.w3.org/policies/process/)
- Changes to a Recommendation are classified (section 6.2.3) and carried as "candidate corrections" and "candidate additions", collectively "candidate amendments" (section 6.2.5). — [W3C Process](https://www.w3.org/policies/process/)
- Transitions need Team verification; Advisory Committee review applies to Recommendation-level steps; Formal Objections are resolved by a W3C Council (sections 5.5, 5.6). — [W3C Process](https://www.w3.org/policies/process/)
- Identifiers: a dated "this version" URL (e.g. `/policies/process/20250818/`) and an undated "latest published version" URL. — [W3C Process](https://www.w3.org/policies/process/)

**Kubernetes KEPs**
- KEP `status` values: provisional, implementable, implemented, deferred, rejected, withdrawn, replaced. — [KEP process](https://github.com/kubernetes/enhancements/blob/master/keps/sig-architecture/0000-kep-process/README.md)
- Relation fields: `replaces` ("A list of KEPs that this KEP replaces"), `superseded-by`, `see-also`; using `superseded-by` is paired with moving the old KEP to `replaced`. — [KEP process](https://github.com/kubernetes/enhancements/blob/master/keps/sig-architecture/0000-kep-process/README.md)
- Approvers "decide when to move this KEP to the `implementable` state". — [KEP process](https://github.com/kubernetes/enhancements/blob/master/keps/sig-architecture/0000-kep-process/README.md)
- A second, orthogonal axis in `kep.yaml`: `stage` (alpha, beta, stable; or deprecated/disabled/removed for deprecations), `latest-milestone`, and per-stage `milestone` releases, plus production-readiness answers required at alpha and more at beta. — [kep.yaml template](https://raw.githubusercontent.com/kubernetes/enhancements/master/keps/NNNN-kep-template/kep.yaml)
- The process "allow[s] for the enumeration of stability milestones and stability graduation criteria". — [KEP process](https://github.com/kubernetes/enhancements/blob/master/keps/sig-architecture/0000-kep-process/README.md)
- Self-declared drawbacks: process may "engender resentment"; review bandwidth may become "an unreasonable bottleneck on our development velocity"; Git/GitHub centrality raises the contributor barrier. — [KEP process](https://github.com/kubernetes/enhancements/blob/master/keps/sig-architecture/0000-kep-process/README.md)

### Inferences
- PEP and KEP independently converged on the same two-sided supersession record: the new item carries `Replaces`/`replaces`, the old item gets `Superseded-By`/`superseded-by` plus a status flip to Superseded/replaced. The old item's body is untouched; only its header changes. This is the minimum "edit" that a supersede-only system still needs on the old record.
- Kubernetes is the clearest case of two orthogonal labels on one item: document status (is the proposal agreed?) and feature stage (how mature is the thing it describes?). TC39 fuses both into one ladder; PEP approximates the second axis with Accepted vs Provisional vs Final.
- TC39's stage 2.7 ("approved in principle", complete text, only evidence-driven changes) is structurally the same move as a Registered Report's in-principle acceptance: commit to the design before the validating evidence exists, and restrict what may change afterwards.
- Every process here explicitly keeps rejected and withdrawn items in the numbered record. Rejection is a state, not a deletion.
- W3C's three-way split (superseded / obsolete / rescinded) distinguishes "replaced by something better", "no longer relevant" and "we no longer stand behind this". A single "deprecated" flag loses that distinction.
- The recurring failure is the gap between the frozen decision record and the living reference: readers treat the record as current truth because the reference lags (Rust), which PEP 1 addresses by stating outright that the PEP is historical once resolved.

### Gaps
- Kubernetes feature-stage definitions (alpha/beta/GA guarantees) could not be extracted from the feature-gates page (truncated); not cited.
- W3C: exact text of the change classes (section 6.2.3) and which body approves each transition after the Director role was retired was only partly extracted.
- I found no quantitative retrospective on PEP or Go proposal outcomes.
- Design-doc cultures (company-internal design docs) were not researched; no sourced findings.

## 3. Architecture Decision Records

### Takeaway
ADRs are the lightest supersede-only scheme: four statuses, monotonic numbers, old records kept and marked. The immutability rule is stated explicitly by later guidance (AWS) rather than by Nygard, and empirical studies suggest the weak point is not supersession mechanics but adoption and after-the-fact writing.

### Cited Findings
- Nygard's sections: Title, Context, Decision, Status, Consequences. Status values named: "proposed", "accepted", "deprecated", "superseded". — [Nygard 2011](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions)
- "If a decision is reversed, we will keep the old one around, but mark it as superseded." — [Nygard 2011](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions)
- "ADRs will be numbered sequentially and monotonically. Numbers will not be reused." Stored in the repository under `doc/arch/adr-NNN.md`. — [Nygard 2011](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions)
- MADR (4.0.0, released 2024-09-17): optional front matter `status` ("proposed | rejected | accepted | deprecated | … | superseded by ADR-0123"), `date`, `decision-makers`, `consulted`, `informed`; sections Context and Problem Statement, Decision Drivers, Considered Options, Decision Outcome (with Consequences and Confirmation), Pros and Cons, More Information. — [MADR](https://adr.github.io/madr/)
- MADR naming: `NNNN-title-with-dashes.md`, consecutive number; with category subdirectories, numbers are unique only within a category. — [MADR](https://adr.github.io/madr/)
- AWS guidance states the rule outright: "When the team accepts an ADR, it becomes immutable"; a new insight means a new ADR, and on its acceptance "it supersedes the previous ADR". — [AWS Prescriptive Guidance, ADR process](https://docs.aws.amazon.com/prescriptive-guidance/latest/architectural-decision-records/adr-process.html)
- AWS states: Proposed, Accepted, Rejected, Superseded; immutability applies after accept or reject; the owner changes the old ADR's state to Superseded; rejected ADRs record the reason "to prevent future discussions on the same topic". — [AWS Prescriptive Guidance, ADR process](https://docs.aws.amazon.com/prescriptive-guidance/latest/architectural-decision-records/adr-process.html)
- AWS: ADRs are used as a conformance reference in code review; a reviewer who finds a violating change links the ADR. — [AWS Prescriptive Guidance, ADR process](https://docs.aws.amazon.com/prescriptive-guidance/latest/architectural-decision-records/adr-process.html)
- Empirical: a mining study of open-source repositories found ADR adoption "is still low" though rising yearly. — [Buchgeher et al., IEEE Access 2023 (DOAJ record)](https://doaj.org/article/f838f2a538ea48e7a3b15ce99befe612)
- Empirical: an ICSA 2026 study reports that of about 5,800 ADRs, roughly 63% were opened directly with status "accepted" or equivalent. — [ICSA 2026 paper listing](https://conf.researchr.org/details/icsa-2026/icsa-2026-papers/34/Architecture-Decision-Records-Adoption-Impact-and-Developer-Engagement-in-Open-Sou)
- Empirical: an industrial action-research study found ADRs addressed several documentation challenges but those arising from distributed-system development "remain open"; where the documentation is stored strongly affected perceived usefulness. — [Ahmeti et al., ECSA 2024](https://conf.researchr.org/details/ecsa-2024/ecsa-2024-research-papers/9/Introducing-Architecture-Decision-Records-in-Practice-An-Action-Research-Study)

### Inferences
- Nygard's original has no immutability sentence; "ADRs are immutable" is community doctrine that later guides made explicit. The original rule is narrower: keep the old one and mark it.
- MADR's `date` field is "when the decision was last updated", which quietly admits edits; MADR is a template, not an immutability regime.
- MADR embeds the supersession pointer inside the status string ("superseded by ADR-0123") rather than as a separate field. PEP/KEP's separate typed field is easier to validate mechanically.
- "63% opened as accepted" means the "proposed" stage is mostly skipped in practice: the record is written after the decision. A lifecycle with a mandatory proposal stage should expect this bypass.
- ADRs have no conflict-resolution rule between two accepted records other than "newer supersedes older when it says so". Unmarked contradictions are possible and undetected.

### Gaps
- No study found that measures how often superseded ADRs are actually marked, or how stale ADR sets become.
- The "approximately 50% of repositories have fewer than five records" figure for the 2023 study came from a secondary summary and is not asserted here.
- MADR's ADR-0008 ("Add Status Field") rationale was not read.

## 4. Technology Readiness Levels and analogues

### Takeaway
TRLs are a single linear ladder where each level is defined by the kind of evidence in hand (analysis, lab test, relevant environment, flight). The main documented criticisms are that a single component-level scalar hides system integration, and that real development regresses; the ML adaptation answers the second by making regression ("switchbacks") an explicit, reviewed move.

### Cited Findings
- NASA TRL 1-9 in outline: 1 basic research; 2 principles studied, application speculative, "little to no experimental proof of concept"; 3 analytical and laboratory studies, proof-of-concept model; 4 components tested together; 5 breadboard tested in environments "as close to realistic as possible"; 6 "fully functional prototype or representational model"; 7 prototype demonstrated in a space environment; 8 "flight qualified"; 9 "flight proven" in a successful mission. — [NASA TRL page](https://www.nasa.gov/directorates/somd/space-communications-navigation-program/technology-readiness-levels/)
- Critique: an interview study across seven organizations reported 15 challenges in TRL practice in three categories: system complexity, planning and review, and validity of assessment. — [Olechowski, Eppinger, Joglekar, "Technology Readiness Levels at 40" (MIT DSpace)](https://dspace.mit.edu/handle/1721.1/96307)
- Follow-up survey (best-worst ranking by practitioners): system-complexity challenges were the most critical to TRL users. — [Olechowski et al., Systems Engineering 23(4), 2020](https://ideas.repec.org/a/wly/syseng/v23y2020i4p395-408.html)
- MLTRL levels: 0 First Principles; 1 Goal-Oriented Research; 2 Proof of Principle Development; 3 System Development; 4 Proof of Concept Development; 5 Machine Learning "Capability"; 6 Application Development; 7 Integrations; 8 Flight-ready; 9 Deployment. — [Lavin et al., arXiv 2101.03989 (ar5iv HTML)](https://ar5iv.labs.arxiv.org/html/2101.03989); published as [Nature Communications 2022](https://www.nature.com/articles/s41467-022-33128-9)
- MLTRL gates each level with a review whose panel widens with level: at level 0 the reviewer "is solely the lead of the research lab or team"; by level 8 the panel represents the full range of stakeholders; level 9 is re-reviewed at a regular cadence. — [Lavin et al.](https://ar5iv.labs.arxiv.org/html/2101.03989)
- "TRL Cards": a per-project living record started at level-0 graduation and updated at each level, documenting methods, data sources, versions and assumptions. — [Lavin et al.](https://ar5iv.labs.arxiv.org/html/2101.03989)
- Regression is designed in: a "non-monotonic discovery switchback mechanism" after level 2; embedded switchbacks such as level 4 back to 2 and 9 back to 4; a regressed technology must again pass each level's requirements and reviews. — [Lavin et al.](https://ar5iv.labs.arxiv.org/html/2101.03989)
- The authors call NASA's full spaceflight process "overkill" for most ML and aim for a "lean" framework. — [Lavin et al.](https://ar5iv.labs.arxiv.org/html/2101.03989)

### Inferences
- TRL levels are evidence types, not time spent or effort: the label says what kind of test has been passed. That makes them auditable, and it is the feature worth copying.
- The ladder assumes each rung implies all lower rungs. Where evidence types are genuinely independent (analytic proof vs empirical test vs deployment), a ladder forces a false ordering; see section 8.
- A scalar on a component says nothing about the assembled system; the practitioner ranking puts this above assessment-validity problems. Any maturity label attached to one item needs a stated scope.
- MLTRL's switchback is "demotion with re-qualification": the item keeps its identity, drops level, and must re-earn each gate. TC39 has the same primitive (stage regression with rationale).
- Reviewer independence scales with level in MLTRL (self, team, cross-functional, all stakeholders). Low levels are cheap to self-certify, high levels are not.

### Gaps
- NPR 7123.1 (the NASA procedural requirement with formal TRL definitions and exit criteria) was not read; the NASA summary page does not say who assesses.
- The 15 individual challenges were not extracted (PDF fetch failed, repository rate-limited); only the three categories are sourced.
- Manufacturing Readiness Levels and DOE's TRL guide were not researched; no sourced findings.

## 5. Common-law precedent, citators, codification, restatements

### Takeaway
Case law is the oldest supersede-not-edit system: opinions are never rewritten, and their current force is computed from later opinions and published by third-party citators as a status layer. The US Code shows the other half: a consolidated "current view" compiled from an append-only enactment log, with an explicit rule about which wins on conflict.

### Cited Findings
- Stare decisis: courts follow precedent; the phrase means "to stand by things decided". — [Cornell LII, stare decisis](https://www.law.cornell.edu/wex/stare_decisis)
- Binding vs persuasive: a prior decision binds only if the issuing court has binding authority over the later court; otherwise it is "persuasive authority". Horizontal = a court following its own precedent; vertical = following a higher court. — [Cornell LII, stare decisis](https://www.law.cornell.edu/wex/stare_decisis)
- Overruling is rare but allowed: stare decisis is not an "inexorable command"; precedent may be set aside when "unworkable or … badly reasoned". Stated values: predictable and consistent development of legal principles, reliance, integrity of the process. — [Cornell LII, stare decisis](https://www.law.cornell.edu/wex/stare_decisis)
- Citator status layer (KeyCite): red flag = no longer good law for at least one point (for statutes: amended, repealed, superseded or held unconstitutional in whole or part); yellow flag = some negative history but not reversed or overruled. — [Thomson Reuters help, KeyCite status flags](https://www.thomsonreuters.com/en-us/help/drafting-assistant/westcheck/keycite-status-flags)
- Transitive invalidity: KeyCite "Overruling Risk" warns when a point of law "relies on an overruled or otherwise invalid prior decision", even with no direct negative citation; at-risk paragraphs are bracketed. — [Thomson Reuters help, KeyCite Overruling Risk](https://www.thomsonreuters.com/en-us/help/westlaw-advantage/tools/keycite-overruling-risk)
- A law-school guide cautions the overruling-risk indicator is produced by AI rather than attorney editors and needs independent assessment. — [University of South Carolina law library guide](https://guides.law.sc.edu/LRAWSpring/LRAW/updatingfedcases)
- Citator disagreement: a 2018 study reviewed 357 citing relationships that at least one of three citators labelled negative; all three agreed on negative treatment only 53 times. — [Hellyer, Law Library Journal 110:4 (William & Mary repository)](https://scholarship.law.wm.edu/libpubs/131); summary at [LLRX](https://www.llrx.com/2019/04/is-it-a-good-case-can-you-rely-on-bcite-keycite-and-shepards-to-tell-you/)
- Same study as summarized: Shepard's and KeyCite missed or mislabelled about one-third of negative relationships; the errors lie mostly in the editorial judgment of what the citing relationship means. — [LLRX summary](https://www.llrx.com/2019/04/is-it-a-good-case-can-you-rely-on-bcite-keycite-and-shepards-to-tell-you/)
- US Code vs Statutes at Large: a non-positive-law title is "prima facie evidence" of the law and can be rebutted by showing the underlying statute reads differently; a positive-law title is "legal evidence of the law". For non-positive titles the Statutes at Large text prevails. — [Office of the Law Revision Counsel, positive law codification](https://uscode.house.gov/codification/legislation.html)
- Positive-law codification must restate without changing substance, conforming to the understood policy and intent of the original enactments. — [Office of the Law Revision Counsel](https://uscode.house.gov/codification/legislation.html)
- Restatements: "not binding" but highly persuasive; courts may adopt specific sections, which then bind in that jurisdiction. — [Cornell LII, Restatement of the Law](https://law.cornell.edu/wex/restatement_of_the_law)
- Scholarly view: Restatements do not fit the usual classes of authority and are relied on in every US jurisdiction. — [Balganesh, "Relying on Restatements", Columbia Law Review](https://columbialawreview.org/?p=4977)

### Inferences (data-model lessons)
- **Status is derived, not stored on the record.** An opinion's text never changes; "good law" is a query over later opinions. The citator is a materialized view of that query, and views can be wrong or disagree (Hellyer). A system should keep the edges as the source of truth and treat any status badge as a cache.
- **Granularity is the point of law, not the document.** A red flag means bad for "at least one point". Supersession edges should be able to target a part of an item (a clause, a claim), or items should be small enough that whole-item supersession is accurate.
- **Edge types carry different force.** Overruled (same question, later authority says no), distinguished (still good, but scope narrowed), superseded by statute (a different kind of authority displaced it), questioned (doubt, no change in force). These are different relations with different effects on status, the same lesson as the IETF's amends/extends/see-also split.
- **Authority is relative to the reader's position.** Binding vs persuasive depends on the court hierarchy, so "what governs" is a function of (item, edges, rank of issuer). Conflict resolution rules are rank first, then recency within rank.
- **Invalidity propagates.** Overruling-risk shows that an item depending on a superseded item is at risk even if nobody has touched it. A dependency edge (`Requires` in PEP terms) plus supersession gives automatic "stale dependant" detection.
- **Two-tier truth with an explicit tiebreak.** Statutes at Large = append-only log of enactments; US Code = compiled current state. For non-positive titles the log wins on conflict; positive-law enactment is the act of promoting the compiled view to be the authority itself. A compiled "current canon" needs a declared rule for which side wins when it disagrees with the log.
- **Restatements are a non-authoritative synthesis that gains force only by adoption**, item by item. A curated summary layer can exist without being authority, provided adoption is a separate recorded act.

### Gaps
- Shepard's signal definitions (LexisNexis) were not retrieved; only KeyCite is sourced.
- The exact "distinguished" / "superseded by statute" treatment vocabularies of the citators were not sourced; the edge-type list in Inferences is general legal usage, not quoted.
- Hellyer's full text was not read; figures come from the abstract and a review.
- The OLRC page was reached through search results; the direct `.shtml` URL returned 404, so the quotes are from the search extraction of that page.

## 6. Science: registered reports, versioned preprints, corrections/retractions, living reviews, content-addressed identifiers

### Takeaway
Science offers three distinct identifier patterns (per-version ID plus "latest" pointer; concept ID over version IDs; content hash), and one distinct lifecycle idea: accept the method before the result exists. Retraction is handled as a linked notice on a retained record, not removal.

### Cited Findings
- Registered Reports: peer review happens before data collection. Stage 1 manuscript = Introduction and Methods; if accepted, in-principle acceptance means the journal "virtually guarantees publication" if the authors follow the protocol. — [Center for Open Science, Registered Reports](https://www.cos.io/initiatives/registered-reports)
- Stage 2 adds Results and Discussion; unregistered analyses must sit under a separate "Exploratory Analyses" heading; decisions are "made independently of whether the results support the pre-registered hypotheses". — [COS, Registered Reports](https://www.cos.io/initiatives/registered-reports)
- In-principle acceptance is not revoked for outcomes but can be for quality-assurance failures or not following the registered protocol. "over 300" journals offer the format. — [COS, Registered Reports](https://www.cos.io/initiatives/registered-reports)
- arXiv: each replacement or withdrawal creates a new version and "increments the version portion of the arXiv identifier"; each version is "a permanent part of the scientific record and may not be removed". — [arXiv versions help](https://info.arxiv.org/help/versions.html)
- arXiv withdrawal "creates a new version … that contains no link to the full text", with the reason as a comment; earlier versions stay accessible. The unversioned identifier shows the most recent version. — [arXiv versions help](https://info.arxiv.org/help/versions.html)
- Zenodo: each version has its own DOI; a Concept DOI "represents all versions" and "resolves to the landing page of the latest version". Cite the version DOI for exact reproduction, the Concept DOI for the evolving work. — [Zenodo versioning help](https://zenodo.org/help/versioning)
- Zenodo: a new version is "a completely new record with separate metadata, files and persistent identifier" linked to all other versions; metadata-only edits do not create a version; someone citing a version "can be sure the files did not change". — [Zenodo docs, manage versions](https://help.zenodo.org/docs/deposit/manage-versions/)
- Zenodo also documents a "Modify files" path for minor file errors in a published record. — [Zenodo docs, manage versions](https://help.zenodo.org/docs/deposit/manage-versions/)
- SWHID: `swh:1:<type>:<hash>` with types `cnt` (content), `dir`, `rev`, `rel`, `snp`; the identifier is an intrinsic hash "computed from the content and relevant metadata of the object"; file names are not part of a content identifier. — [SWHID specification v1.2, core identifiers](https://www.swhid.org/swhid-specification/v1.2/5.Core_identifiers/)
- SWHID directories hash their sorted entries including child identifiers; revisions hash the root directory identifier plus parent revision identifiers, author, committer and message; snapshots hash sorted branch names and targets. Git compatibility "is not guaranteed to be maintained" in future versions. — [SWHID specification v1.2](https://www.swhid.org/swhid-specification/v1.2/5.Core_identifiers/)
- Retractions (COPE): notices should be linked to the retracted article and "clearly identified as a retraction", distinct from other corrections; retracted articles should be unmistakably marked in all online sources. — [COPE retraction guidelines (2019), DOI](https://doi.org/10.24318/cope.2019.1.4)
- The 2009 COPE text said retracted articles should not be removed from print or electronic archives, with status indicated as clearly as possible. — [COPE guidelines 2009 text via PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC2802086)
- Living systematic reviews (Cochrane): "a systematic review that is continually updated, incorporating relevant new evidence as it becomes available", with predefined rules for search frequency and incorporation. — [Cochrane LSR guidance, Dec 2019](https://community.cochrane.org/sites/default/files/uploads/inline-files/Transform/201912_LSR_Revised_Guidance.pdf)
- Each updated Cochrane review gets a new citation and DOI linking back to earlier versions; the guidance has "What's New" tables and a section on moving a review out of living mode. — [Cochrane, living evidence](https://www.cochrane.org/news/cochranes-pioneering-role-living-evidence); [Cochrane LSR guidance](https://community.cochrane.org/sites/default/files/uploads/inline-files/Transform/201912_LSR_Revised_Guidance.pdf)

### Inferences
- **Three identifier designs, three guarantees.** (1) arXiv: one ID, mutable "latest" plus immutable `vN`. (2) Zenodo: an explicit two-level scheme, concept ID over version IDs. (3) SWHID: the ID is the hash of the content, so identity and integrity are the same thing and no registry is needed to verify. Designs 1 and 2 need a trusted registry to promise immutability; design 3 does not, but cannot express "the latest version of this idea" without a separate mutable pointer.
- A Merkle-style identifier (SWHID `rev` includes parent IDs; `dir` includes child IDs) makes the history itself tamper-evident: changing any ancestor changes every descendant ID. An append-only decision log gets the same property by hashing each entry together with its predecessor.
- **Withdrawal as a new version** (arXiv) is supersede-not-delete applied to retraction: the tombstone is itself an appended record.
- Metadata vs content: Zenodo freezes files but lets metadata change without a new version. Every scheme surveyed draws some such line (RFC: semantics vs rendering; PEP: body vs header). The line needs to be drawn deliberately, since status fields must be writable.
- Zenodo's "Modify files" path and RFC 9720's reissue rule show that even institutions committed to immutability keep a narrow, logged escape hatch for trivial errors.
- Registered Reports split acceptance into two commitments: the question and method are judged before results; results are then judged only on adherence. Deviations are permitted but must be labelled as exploratory. That is a labelled-provenance rule rather than a prohibition.
- Living reviews keep one continuously current view but mint a new citable version each time; "living" and "immutable versions" coexist via the concept/version split.

### Gaps
- bioRxiv versioning and its link to the published version was not researched; no sourced findings.
- Whether the 2019 COPE text retains the "not removed" sentence was not confirmed; the 2019 PDF was not read in full.
- Software Heritage qualifiers (origin, anchor, path, lines) and the SWHID ISO standard status were not sourced.
- Evidence on failure modes of Registered Reports (e.g. undisclosed deviations at Stage 2) was not gathered.
- Crossmark / "version of record" status signalling was not researched.

## 7. Knowledge bases with status: nLab, Zettelkasten, Wikipedia assessment, Stacks Project, Gwern, Evergreen notes

### Takeaway
Knowledge bases mostly choose the opposite pole (edit in place, rely on revision history) and add status as lightweight labels. The exceptions worth copying are the Stacks Project's permanent tags decoupled from location and content, and Gwern's separation of three independent labels (status, confidence, importance).

### Cited Findings
- Stacks Project tags: "a four character string made up out of digits and capital letters"; a tag stays the same if the item moves chapters or files: "we will never change the tag". — [Stacks Project, tags](https://stacks.math.columbia.edu/tags)
- A tags file maps each tag to a current location (file plus label); if a label is renamed or moved only that mapping changes. A wrong result may be removed, but the tag is kept and the removal explained in the tags file. — [Stacks Project, tags](https://stacks.math.columbia.edu/tags)
- Format evolution without breaking old IDs: the letter O was dropped for tags after 04DP; earlier tags remain valid. — [Stacks Project, tags](https://stacks.math.columbia.edu/tags)
- Gwern: per-page status progression from notes to "draft", "in progress", "finished"; a separate confidence tag using Kesselman estimative words: "certain", "highly likely", "likely", "possible", "unlikely", "highly unlikely", "remote", "impossible"; and a separate importance rating 0-10. — [gwern.net/about](https://gwern.net/about)
- Gwern's stated aim is pages that persist and "gradually improve over time" (Long Content); confidence reflects how well supported the ideas are, independent of how finished the page is. — [gwern.net/about](https://gwern.net/about)
- Wikipedia quality scale: FA, A, GA, B, C, Start, Stub (plus FL/List). Any editor may set most grades; GA requires an independent reviewer after nomination, FA a multi-editor candidacy review, A generally "the agreement of at least two editors". — [Wikipedia: Content assessment](https://en.wikipedia.org/wiki/Wikipedia:Content_assessment)
- Importance (Top/High/Mid/Low) is rated separately from quality and is relative to each WikiProject. Stated limitations: grades "are somewhat subjective", are primarily for internal project use, and some projects omit A-class. — [Wikipedia: Content assessment](https://en.wikipedia.org/wiki/Wikipedia:Content_assessment)
- nLab calls itself a "collaborative wiki" and a public "group lab book"; it is "not meant to be complete", many entries are stubs, and few entries are meant "as representing a final truth". No formal status labels; revision history only. — [nLab: About](https://ncatlab.org/nlab/show/About)
- Zettelkasten: every note "needs to have a fixed and unique address"; this is "the alpha and omega" of the method; a fixed ID lets the title change "without breaking any links". Luhmann's IDs branch (`1`, `1a`, `1a1`) so a continuation or comment is inserted next to its parent. — [zettelkasten.de introduction](https://zettelkasten.de/introduction/)
- Evergreen notes are "written and organized to evolve, contribute, and accumulate over time, across projects"; principles: atomic, concept-oriented, densely linked; contrasted with the default that "Most people take only transient notes." — [Andy Matuschak, Evergreen notes](https://notes.andymatuschak.org/Evergreen_notes)

### Inferences
- The Stacks Project is the cleanest example of an identifier that is neither a location nor a content hash: a permanent opaque handle with an indirection table. It survives moves, renames and even deletion (tombstone with explanation). It deliberately does not promise the content is unchanged, which is the opposite trade to SWHID.
- A system that wants both "this handle always means this result" and "this exact text" needs two identifiers per item: an opaque permanent tag and a content hash per version. Zenodo's concept/version DOIs are the same pair.
- Gwern and Wikipedia both keep completeness, confidence and importance on separate axes. Collapsing them into one "maturity" value loses information: a finished page can be low-confidence, and a stub can be about a certain fact.
- Wikipedia shows a mixed-trust ladder: low grades are self-assigned by anyone, high grades need independent review. Same shape as MLTRL's widening review panels.
- Luhmann's branching IDs encode derivation in the identifier itself. That is readable but couples identity to position; Stacks avoids it on purpose.
- Edit-in-place wikis (nLab, evergreen notes) get history from the revision log but have no notion of an item being "accepted", so nothing downstream can depend on a fixed state. They suit exploration, not canon.

### Gaps
- The fleeting / literature / permanent three-way taxonomy (Ahrens) is not defined on the zettelkasten.de page fetched; no primary source was retrieved for it.
- Gwern's "abandoned" status and Muflax's original epistemic-status tags were not sourced.
- No criticism literature on Stacks tags or nLab was found or sought.

## 8. Evidence-grading and multi-badge schemes vs linear stages

### Takeaway
GRADE and OCEBM are adjustable ladders (start at a level set by study design, then move up or down by named factors); ACM and Open Science badges are sets of independent labels, each with its own criterion and its own awarding check. Badges fit when the properties are genuinely independent; ladders fit when each rung presupposes the previous.

### Cited Findings
- GRADE: four certainty levels for a body of evidence per outcome: high, moderate, low, very low. — [Cochrane Handbook ch. 14](https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/chapter-14)
- GRADE start point depends on design: randomized trials start high, observational studies start low. Five rating-down domains: risk of bias, inconsistency, indirectness, imprecision, publication bias; one level down for serious, two for very serious concerns. — [CDC ACIP GRADE handbook ch. 7](https://www.cdc.gov/acip-grade-handbook/hcp/chapter-7-grade-criteria-determining-certainty-of-evidence/index.html)
- Three rating-up factors: large magnitude of effect, dose-response gradient, opposing plausible residual confounding. Evidence already rated down would not then be rated up. — [CDC ACIP GRADE handbook ch. 7](https://www.cdc.gov/acip-grade-handbook/hcp/chapter-7-grade-criteria-determining-certainty-of-evidence/index.html)
- The original GRADE Handbook is being replaced by the "GRADE Book" (since 2024). — [GRADE Handbook](https://gdt.gradepro.org/app/handbook/handbook.html)
- OCEBM 2011: levels 1-5 arranged by question type (rows are clinical questions, columns are steps); level 5 is "mechanism-based reasoning"; levels may be graded down for quality, imprecision, indirectness or inconsistency. The table is "NOT intended to provide you with a definitive judgment" on evidence quality. — [CEBM introductory document](https://www.cebm.ox.ac.uk/resources/levels-of-evidence/levels-of-evidence-introductory-document); [OCEBM table 2.1 (PDF copy)](https://education.asht.org/sites/default/files/CEBM-Levels-of-Evidence-2.1.pdf)
- ACM Artifact Review and Badging v1.1 badges: Artifacts Available (placed in "a publicly accessible archival repository" with a persistent identifier); Artifacts Evaluated - Functional ("documented, consistent, complete, exercisable"); Results Reproduced (main results obtained "by a person or team other than the authors"). — [SOSP 2023 artifact evaluation, quoting ACM policy v1.1](https://sysartifacts.github.io/sosp2023/badges)
- ACM terminology: reproduced = different team, authors' artifacts; replicated = different team, independently built artifacts. The two definitions were swapped in 2020 to align with wider scientific usage; badges before 15 May 2020 fall under v1.0. — [ACM, changes to badging terminology](https://www.acm.org/publications/badging-terms)
- Timing asymmetry: Reproduced/Replicated require use after publication, so only Evaluated and Available can be claimed pre-publication. — [MODELS 2025 artifact evaluation call](https://conf.researchr.org/track/models-2025/models-2025-artifact-evaluation)
- Open Science badges: Open Data, Open Materials, Preregistered (with a stricter Preregistered+Analysis Plan variant and a Protected Access notation). Each has its own criterion; authors apply by self-disclosure. — [Cambridge, Open Practice Badges](https://www.cambridge.org/core/open-research/transparency-and-openness/open-practice-badges); [APA, open science badges](https://apa.org/pubs/journals/resources/open-science-badges)

### Inferences

**Ladder vs badges**
- A linear ladder asserts an implication chain (level n implies all below). It is compact and gives a total order, which is what funding and go/no-go gates want. It misleads when the criteria are not nested: IETF could not get documents up the ladder, TRL hides integration, and TC39 had to insert 2.7 because "spec complete" and "tests exist" were separable.
- A badge set asserts nothing about order: each badge = one criterion + one kind of evidence + one checker. An item can be Reproduced without being Available. The cost is no total order, and readers must interpret a vector.
- ACM actually mixes both: Functional to Reusable is a small ladder inside one badge family, while Available and Reproduced/Replicated are independent of it. Kubernetes likewise runs a ladder (alpha/beta/stable) beside a separate status field.
- GRADE is a third pattern: a ladder with a declared starting rung by evidence type and a fixed list of reasons to move, each move recorded. The output is one value, but the audit trail is the list of adjustments. This is how to get a single summary label without hiding why.
- Badges differ in who can award them: self-declared (Open Science), committee-checked (ACM Evaluated), or only by an independent third party after the fact (ACM Reproduced/Replicated). A badge's meaning is inseparable from its awarding rule; it should be recorded with the badge.
- The ACM terminology swap is a warning: a badge's definition can itself be superseded, so each awarded badge needs the version of the criteria it was awarded under (ACM handles this by a cut-off date).

**Cross-cutting comparison (derived from the sourced findings in sections 1-8)**

| Scheme | Accepted item frozen? | Replace/amend mechanism | Stable identifier | Main documented failure |
|---|---|---|---|---|
| IETF RFC | Yes (semantics; re-render allowed, logged) | `Obsoletes` / `Updates` in new doc, inverse in index; errata channel | RFC number (per doc) + STD/BCP number (per topic) | Ladder unused; "Updates" ambiguous |
| PEP | Yes after resolution | `Replaces` / `Superseded-By`, status Superseded | Sequential PEP number | Record mistaken for living spec (addressed by policy text) |
| Rust RFC | Mostly ("very minor" amendments only) | New RFC | PR number | RFC drifts from implementation; reference lags |
| TC39 | Stage 4 frozen; then merged into living spec | Stage regression with rationale | Proposal repository | n/a found |
| W3C | REC changed only via classified amendments | Superseded / Obsolete / Rescinded states | Dated URL + latest URL | n/a found |
| KEP | Not frozen (updated per stage) | `replaces` / `superseded-by`, status replaced | KEP number | Process overhead, review bottleneck (self-declared) |
| ADR | By convention yes | New ADR; old marked superseded | Monotonic number, never reused | Low adoption; written post hoc |
| TRL / MLTRL | n/a (level is a label) | Regression = switchback with re-review (MLTRL) | n/a | Component scalar hides system; linearity |
| Case law | Yes | Later opinions; citator flags | Reporter citation | Citators disagree on status |
| US Code | Log frozen; Code recompiled | Amending statutes | Statutes at Large cite + Code section | Compiled view can diverge from log |
| arXiv / Zenodo | Each version frozen | New version; withdrawal = new version | `vN` + unversioned; version DOI + concept DOI | n/a found |
| SWHID | By construction | New object, new hash | Content hash | No "latest" notion |
| Stacks tags | No (content evolves) | Edit in place; tag retained | Permanent opaque tag | Sources can be out of sync |

**Design points that recur across institutions**
- Freeze content; keep status and inverse links in a separate, writable layer. Nobody achieves supersede-only without a mutable index.
- Record supersession on both ends, with a typed edge. Untyped "updates" edges decay.
- Never reuse or delete identifiers; rejected, withdrawn and retracted items stay as records.
- Provide a small logged channel for non-semantic fixes (errata, reissue, metadata edits), or people will route around the immutability rule.
- Keep a compiled "current state" view distinct from the log, and state which wins on conflict.
- Make regression a first-class, reviewed transition.
- Where criteria are independent, use separate labels with their own awarding rule rather than forcing a ladder.

### Gaps
- The ACM policy page itself returned HTTP 403; badge definitions are quoted via a conference page that cites the policy, and the terminology-swap details come from a search extraction of the ACM page. Definitions of "Artifacts Evaluated - Reusable" and "Results Replicated" badge text were not retrieved verbatim, nor was an explicit ACM sentence that badges are independent of each other.
- The OCEBM table page returned HTTP 403; the grading-up/down footnote wording varies between copies and was not confirmed against the official 2011 text.
- No empirical study was found comparing multi-badge and linear-stage systems head to head; the comparison above is inference.
- Evidence on badge failure modes (e.g. audits of whether badged "Open Data" is actually usable) was not gathered.
- The GRADE Book (the post-2024 replacement for the Handbook) was not read directly.
