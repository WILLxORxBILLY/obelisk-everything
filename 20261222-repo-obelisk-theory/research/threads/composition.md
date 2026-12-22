# Composition: relating fundamental projects across system boundaries

Investigate how a whole-system project relates to constituent projects, while separating that fundamental relation from contingent ways of realizing it. Status: **conditional mathematical probe; semantic correspondence requires review, no ontology adopted**. Review requested from Optimus.

## Source commitment, unresolved question and selection rationale

The governing OB-2 instruction is that shared project and goal-directedness are fundamental across **all systems**, not properties awarded after successful maintenance. The archival social example does not itself establish that universal scope: founder row 23405, September 19 (`.arkenos/runs/20261104-fundamentals-deep-pass/primary/shared-project-work.md#L30-L32`) distinguishes the agreed imperative from work sustaining organization; row 23407 (`.arkenos/runs/20261104-fundamentals-deep-pass/primary/shared-project-work.md#L61-L63`) identifies completion as an inflection of purpose even while activity continues. Founder row 24355 (`.arkenos/runs/20261104-fundamentals-deep-pass/primary/shared-project-open-mechanism.md#L25-L27`) explicitly leaves the mechanism behind cohesion and unfinished progress uncertain. These support separating project, activity and realization, not a universal social mechanism.

Historically `.arkenos/runs/obelisk-foundations-alpha-20261104/sources/formalization/lean/Obelisk/Core.lean#L40-L52` names goal-directed clusters and nesting but gives no composition law; its attractor wording is historical, not a replacement definition here. Current THEORY §2 (`.arkenos/runs/obelisk-foundations-alpha-20261104/sources/public/theory/THEORY.md#L15-L25`) changes the primitive units to cells and leaves agent definition open. GAPS (`.arkenos/runs/obelisk-foundations-alpha-20261104/sources/formalization/GAPS.md#L219-L228`) defers cross-A comparison. The formal-foundations reconstruction §4 (`.arkenos/research/obelisk-formal-foundations-deep.md#L93-L100`) distinguishes nesting, local/global coordinates and A-indexed spaces; none supplies the others.

**Question selected from that gap:** what additional relation lets constituent projects jointly realize a whole-system project, and when can agreement between each pair conceal an obstruction involving the whole? This matters because universal project-directedness alone supplies neither a conjunction rule for constituent projects nor a cross-scale dynamics. The unresolved composition law, not enthusiasm for a mathematical toolkit, selects the question. The fundamentals reconstruction (`.arkenos/research/obelisk-fundamentals-deep-pass.md#L25-L43`) and campaign (`.arkenos/runs/20261104-fundamentals-deep-pass/primary/02-collective-campaign.txt#L48-L62`) motivate overlap without double counting and mechanisms with explicit excluded outcomes. Configuration/state distinction is background, not a novelty claim or this investigation’s result.

## Explicit candidate and restricted scope

Test a **conjunctive realization rule**, not the existence or definition of a project. For a finite declared system boundary choose interface variables U with independently justified meanings. Each constituent i has scope U_i⊆U and a nonempty finite relation R_i of admissible interface assignments for realizing its project. Interfaces are descriptions of possible coordinated realization, not arbitrary control objectives, measured success, geometric compatibility scores or a definition of goal-directedness. Their interpretation is a prerequisite, not something the mathematics establishes.

Candidate C: if constituents agree on all shared interfaces, each locally admissible realization extends to a joint one, and that joint relation supplies the interface realization of the whole project. Formally, overlap agreement means

    π_(U_i∩U_j)(R_i) = π_(U_i∩U_j)(R_j).
    R = {r on ⋃U_i : r|U_i ∈ R_i for every i}.
    Strong extension claim: π_U_i(R) = R_i for every i.

C contains **two distinct hypotheses**: a mathematical local-to-global implication, and the substantive identification of the whole-project realization relation with R. The first is false on general overlap patterns. The second remains unlicensed by the sources even where the implication holds. A whole may transform or prioritize constituent projects rather than jointly satisfy every local condition; do not call that absence of a fundamental project.

## Decisive test, competing outcomes and repair

First artifact: three binary interface relations on scopes {x,y}, {y,z}, {x,z}:

    R_xy={(0,0),(1,1)}, R_yz={(0,0),(1,1)},
    R_xz={(0,1),(1,0)}.

Every overlap projection is {0,1}; every tuple extends across each other relation separately. Yet R is empty: x=y=z contradicts x≠z. This refutes pairwise sufficiency **for this candidate composition rule**, not universal project-directedness. Removing the third relation yields global assignments 000 and 111. Cycles can also be consistent; a cycle is a possible obstruction, not a diagnosis by itself.

A scoped repair is a **join tree**: a tree on constituent scopes such that the scopes containing any variable form a connected subtree (running intersection). With nonempty relations and equal overlap projections on every tree edge, every local tuple extends globally. Proof obligation: root at its scope, match each child on its parent separator, and proceed outward; running intersection ensures agreement with all previously assigned variables. This proves the extension property, not that the biological, physical or institutional system selects it, maintains it, or identifies it with the whole project.

The substantive discriminator is then one source-justified interface example: write the whole-project relation independently, before computing the join of local relations. A global tuple allowed by the join but excluded by that independent relation defeats the “no extra whole-level condition” hypothesis; an allowed whole tuple excluded locally defeats conjunction. A mismatch may instead expose a bad boundary/map and must be investigated, not counted automatically as theoretical refutation. Agreement in one example warrants only that example.

## Fundamental relation versus contingent realization

Keep project relations and interface maps fixed while varying a separately declared realization mode: delayed coordination, different allocation, coercion, learning or a changed material pathway. These may alter reachability, persistence and outcomes without altering the project relation; failure to realize a project is not failure to be goal-directed. Conversely changing the project/interface relation is not merely a change of mode. This separation is a testable modelling hypothesis **only after** a case justifies both levels; no universal independence axiom is asserted. Distinct A-spaces need explicit translation maps, never identification from their common cone shape.

## Method, literature and readiness

Use exact relational joins and exhaustive binary enumeration for the first artifact, followed by the short tree-extension proof. They apply to the explicitly finite relational candidate and expose collective constraints without inventing a motion law. No installation, differential equation, attractor fitting or scalar activation aggregation is required. Initial expectations are in `.arkenos/runs/20261104-workspace-structure/math/config.json`; reproducible `.arkenos/runs/20261104-workspace-structure/math/checks.py` and `.arkenos/runs/20261104-workspace-structure/math/verification.json` record the diagnostic, not validation of its Obelisk mapping.

Opened nearest standard treatment: David Maier, [*The Theory of Relational Databases*, chapter 13, §§13.1–13.3, especially pp. 453–455](https://web.cecs.pdx.edu/~maier/TheoryBook/MAIER/C13.pdf), on consistency, join trees and running intersection. This is established local-to-global mathematics, not new Obelisk theory. Remaining review: inspect the original acyclic-database consistency theorem and compositional/open-system treatments of interface constraints, particularly heterogeneous domains and changing boundaries. No novelty claim is made.

Ready now: exact cycle/chain fixtures and conditional proof review. Before a substantive Obelisk test, Optimus/author review must select one source-supported whole/constituent project relation, specify interfaces and fixed-reference scope, and decide whether conjunction is even a plausible candidate. Stop rather than fabricate these mappings. Extension to continuous, stochastic or changing systems, empirical instruments and realization mechanisms is outside this brief.
