# Research pass 2 brief: what decides a fact's standing? (agent-written, 2026-11-08)

Billy's order, verbatim: "i think this calls for another research pass". The question he was asked, in plain English:

> Every fact sits somewhere inside the cone: how firm it is, who holds it, how material or constitutive it is. Each fact also gets an expression outside the cone, where it is measured against the axiom: nearer the cone or further away. Take two facts that sit in exactly the same spot (equally firm rules, held by the same kind of group, at the same level), but one follows from the axiom and the other quietly contradicts it. If position decides, both get the same standing. If agreement with the axiom decides, the one that follows lands near the cone and the one that contradicts it lands far out. Should two facts in the same place, differing only in whether they agree with the axiom, end up with the same standing or different standings?

## The model (read for detail)

- Three axes: x contingent to necessary (how firmly a fact holds), y material to constitutive (what makes it correct), z one to many (who bears it). Each axis is ordinal on its own.
- An axiom A at the apex. The cone below it is A's light cone (version 6, ruled 2026-11-08). Facts sit inside, on levels of equal light-time from A. Their expressions sit outside, on expanding (de Sitter) levels. The cone's surface is the ideal. Both sides approach it and never touch it.
- Lemma 2 (proved): no set of positions is the set of A's consequences. Two facts can share a position while one follows from A and the other does not. Theorem 11.5(c): so a projection from fact to expression computed from position alone cannot separate them; an input beyond geometry (a "compatibility" c with A) is needed.
- The page currently draws a geometric mirror across the cone (Krioukov et al. 2012, "Network cosmology"), which sets the expression's place from the fact's place alone. The candidate repair keeps the mirror's direction and sets the distance from the supplied compatibility, departure = -ln c.
- Obelisk, Billy's earlier model: "compatibility is not entailment"; "assigning observations to coordinates requires a declared application mapping; geometry alone does not supply it"; compatibility is full at departure 0 and strictly decreasing, with no formula chosen.
- The first survey (`../SYNTHESIS.md`, and `../S4-social-ontology-deontic.md`) found: Kelsen's positive law is a dynamic system, where validity comes by authorisation, not content; preference-based deontic semantics (Hansson 1969; Jones & Pörn 1985) grade worlds by ideality; -ln c is the standard map from possibility degree to Spohn rank. Do not repeat it; build on it.

Files: `/Users/wrm/Developer/billy/notes/cone-model/FORMAL-MODEL.md` (§2, §10.5, §11.3, §13), `/Users/wrm/Developer/billy/notes/reconciliation-20261107/DECISIONS.md`, `../SYNTHESIS.md`, `../S4-social-ontology-deontic.md`, `../S2-ml-cones-hyperbolic.md`.

## Tools and rules

Same as `../BRIEF.md`: Lune, alphaXiv, OpenAlex (resolve_references to verify), Consensus, SciSpace, Undermind, WebSearch/WebFetch, the arXiv abs pages, and Emergent Mind (POST https://api.emergentmind.com/v1/papers/search with {"query", "num_results"}, header "x-api-key: $(cat ~/.keys/emergentmind)"; GET https://api.emergentmind.com/v1/papers/<arxiv-id>; read the key only inside curl; NEVER print it; at most 30 calls). Firecrawl may be out of credits; do not rely on it. Write only your own report file in this folder. Edit nothing else, install nothing, commit nothing. Mark every source as full text, section, abstract, or memory. Never invent a citation.

Report shape: (1) the answer your strand's literature gives to Billy's question, in 3-6 plain sentences, including which way it leans and why; (2) the main positions, each with sources; (3) what this means for the model (the mirror, the compatibility input, Lemma 2, the axes); (4) concrete options for the model, each with what it commits Billy to; (5) sources table. Agent-written label and date at the top. Findings, not decisions.
