# The Obeliskal theory of otherness

## Scope and provenance

This is a synthesis of the available session archive, the recent conversation and selected linked studies. The archive has 32,062 JSONL entries, 79 user messages and 61 completed-turn records. The extracted prompts are in [transcript.txt](transcript.txt), and the completed answers are in [completed.txt](completed.txt). The archive also contains tool calls, outputs, agent communications and 21 compaction entries. It is not accurate to say that every word in all those records has been independently read or every proof rechecked for this synthesis. Results below describe what the session reports and cited artifacts establish, with the stated limits. Earlier whole-archive searches reported in the session are historical coverage claims, not fresh searches conducted here.

## The thesis

A distinction is special relative to a record and a question when erasing it can identify two cases with different answers. The record is a map R from admissible states X to observations Y. The question is a target T on X. Exact recovery on realized observations is equivalent to

    R(x) = R(y)  implies  T(x) = T(y).

This is the core theorem `Obelisk.recovery_iff_constant_on_fibres`. It is a theorem about functions and fibres, with no built-in physical ontology. It works for a single comparison, a completed operation, a family of paths, or a whole generating population, provided the admissible states, observation and target are specified. [Recovery theorem](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean)

The theory developed in this session asks how much of a mathematical world can be reconstructed as relationships among distinctions, then systematically removes assumptions about constituents, operations, observers, retained records and events. The major conclusion is a hierarchy. A relation can determine a mathematical distinction. A sufficiently rich set of relations can determine its action and protect it against specified transformations. An observation may or may not recover it. A symmetry may prevent selecting it even when the family of possibilities is determined. None of these conditions by itself entails a physical occurrence.

## The irreducible objects

1. A carrier of possible states or constituents. Whether the carrier contains a particular element is a substantive issue.
2. A relation of positive otherness. In the central binary model this is a nondegenerate alternating form B on a vector space V over F₂. The form, its field and nondegeneracy are assumptions of that model, not consequences established from the word otherness.
3. A record R, a target T, their fibres and the operations allowed before or after reading the record. Observable identity is relative to R. Two different constituents can be observationally identical.
4. A symmetry group. An intrinsically selected object must be fixed under all automorphisms preserving the data from which it is selected. A family or an orbit can be canonical even when none of its members is.
5. A binary quadratic refinement Q, when supplied, with Q(x+y)=Q(x)+Q(y)+B(x,y). Its norm-one population and positive triples are the main finite geometries studied later.
6. A radical, or space invisible to all permitted pairings. A nonzero radical element can create indistinguishable representatives. Nondegeneracy of an ambient completion supplies complementary witnesses, while a given population may lack them.
7. An event or occurrence predicate, if occurrence is to be asserted. A static algebra and an event-enriched model are different signatures.

## The first invariant and the limits of dynamics

For an output g on a binary vector space, define the universally invisible translations

    K_g = {v | for every x, g(x+v)=g(x)}.

This is a subspace. The quotient V/K_g is the exact translation-invariant residual and has size 2^(dim V−dim K_g). This is the critical binary exponential for the full-space translation model. It is not the universal minimum number of arbitrary record values for every question and observation regime. The general minimum supplementary alphabet is the maximum number of distinct target values within a record fibre, and the minimum fixed binary width is its base-two ceiling.

The session's eight-name illustration reports 163 reachable charges after one composite use, with all 255 nonzero differences already represented. Thus saturation of required differences can precede saturation of states. This is a conditional combinatorial model, not a derivation of which differences nature must preserve. [Invariant proof](/Users/will/Developer/obelisk-v6-wt/Otherness-Invariant/README.md)

One prior dynamical result introduces a transition T and observation sequence, with K_(n+1)=K_g ∩ T⁻¹K_n. Under the additional irreducibility and nonzero linear-observation hypotheses in that result, the record size grows as 2^min(n,d). Recurrences, finite memory and forced reuse are proved or calculated under further restrictions on transitions, reversibility, capacity or output retention. They do not imply an event from a static pairing. The early question about a frozen model and the final occurrence countermodel are therefore consistent once the additional premises are explicit.

## Binary relational composition

If B(x,y)=1 in the established nondegenerate binary geometry, the third z=x+y has positive relations to both endpoints and is uniquely characterized by the specified comparison conditions. Its row obeys B(z,q)=B(x,q)+B(y,q). In the full separated comparison geometry this permits addition to be reconstructed relationally from comparison rows. It does not, by itself, force a physical interaction or force an unspecified binary operation to output z.

The survival study isolates the extra assumptions. With associativity, commutativity and covariance under the stated elementary symmetries, the reported classification leaves annihilation, a meet-like operation, or XOR. One nonzero composite of unequal inputs rules out the first two. These hypotheses matter. A closed positive-third population S need only satisfy that each positive triangle meets S in 0, 1 or 3 sites. Such closure does not automatically supply missing sites or all general sums. [Survival study](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Survival/) · [Completeness atlas](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Completeness/atlas.html)

The same warning applies to identity and multiplicity. Duplicating indistinguishable elements can preserve comparison formulas when equality and counting are excluded. That is a statement about a specified observation language. It is not a theorem that all mathematical multiplicity is meaningless. A later associative generated algebra permits either zero or one radical mate uniformly under its stated hypotheses. Incidence alone does not force a mate.

## Incompleteness, radicals and the seven-turn obstruction

For an active charge a, the session studied the remainder G_a(S)={x in S | a+x is not in S}. These remainders retain positive-third closure in the specified construction and can be iterated. Finite descent terminates without requiring the original population to become complete. Infinite examples can continue. The early proposed count 2^(d/2)−1 was explicitly falsified at rank ten. The five-family finite classification and its generating function were reported as written arguments using an external classification theorem, with a formalization boundary. [Recursive classification](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Recursion/) · [Five-family derivation](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Zoom/Classification.md)

A reported recursive information theorem states that a combination silent on a specified remainder is either genuinely zero or carries the masking profile. This gives at most one newly hidden bit for one restriction under the theorem's hypotheses. A retained expression can sometimes decode that hidden bit. Identical final comparison tables can nevertheless arise with different radical data, so no universal decoder exists from that restricted record alone.

The population completion work links this radical to coherent lifts. In the construction studied for symplectic dimension at least six, the reported Lean results include the product of seven lifts over a three-dimensional isotropic subspace, yielding a nontrivial radical shift, and a unique twisted lift under the stated population action. At dimension four the study reports two coherent lifts, distinguishable with a complementary probe. The displacement parity result and edge radical collapse have their own hypotheses and should be read from the source, not generalized to arbitrary relational structures. [Symplectic proof guide](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Population/sp-cocycle-lean/README.md) · [Low-rank reduction](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Population/obelisk-sp-reduction/REPORT.md)

A crucial correction in the signed study is that the radical shift itself is not the scalar phase −I. In the specified Pauli model, the scalar −I appears as the commutator P_e P_r P_e P_r when the two representatives pair nontrivially. The arbitrary Pauli-correction study reports a four-relation contradiction in its twisted model at dimensions at least six. A global residual space of dimension 2m+1 follows only with the stated closure and recognition assumptions. These are structural statements about particular signed representations, not a derivation of quantum mechanics or physical memory from bare otherness. [Pauli reduction](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Population/obelisk-sp-reduction/PauliReduction.md) · [Memory reduction](/Users/will/Developer/obelisk-v6-wt/Otherness-Actuality/Population/obelisk-sp-reduction/Memory.md)

## A phase transition makes asymmetry intrinsic

The session then moved to a defined finite quadratic extremal problem. For q=2^m, within the stated population size and distance constraints, it reports the threshold

    T_k = k q(q+2)/8 − k(k−1),    1 ≤ k ≤ q/2.

At q=16 and k=5, the exact radius-nine minimum is 160. At k=q/2+1 the old progression fails, with correction q/8 and critical minimum q³/16−q/8. Thus q=16 gives 254 rather than 252. The cited combined Lean work reports the exact correction and extremal equality conditions. The finer classification of symplectic orbits is a written and computer-supported result, not entirely Lean formalized.

In this extremal regime the exceptional insertion is intrinsically recognizable from positive-third incidence by its unique maximum participation degree. The degree gap to ordinary additions is q/8, the same numerical correction appearing in the global bound. This is an equality under the extremal hypotheses, rather than a general theorem that any relational population selects an exceptional point. Subsequent studies report positive-third orbit rigidity and pairwise reconstruction for the corrected extremal family, with their hypotheses. [Correction and recognition](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/Correction.md) · [Incidence orbit study](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/rigidity/Report.md)

## The cost of access is not one number

At q=32 the reported five extremizers have exact unrestricted information minima 225, 200, 213, 213 and 190 bits for their respective named composition fibres. Fixed ternary probes have different costs. A square factor has 82,944 states and a 17-bit unrestricted information minimum. The later forced reduction leaves its unrestricted fixed-probe minimum between 27 and 29, and the associated E problem between 229 and 231. The claim that 29 or 231 is unconditionally necessary was not settled in the session record.

Within a specified family of 2,880 panels, every individual collision can need just one extra bit while a single shared code requires two bits, because four states form a K₄ collision graph. A shared literal probe list needs four questions. Another result finds that the order of supplied messages and probes changes optimal cost. These are different admissible recovery problems, and the fibre theorem applies to each once the record and target are fixed. [Full-cycle proof and bounds](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/Report.md)

This distinction recurs in the final seven-site study. Ten minimum repairs have 4-bit unrestricted identification cost, 5 adaptive membership probes and 6 fixed membership probes. Those are model-specific exact costs, not competing values of one universal memory constant.

## Origin, collective ambiguity and relative consistency

A full generating basis need not contain an individually recoverable omission. The session reports infinite families of counterexamples, alongside a conditional theorem that at most two allowed positive-third exchanges reach a basis with a recoverable omission in the specified dimensions. This existence theorem does not supply a canonical exchange. A symmetry-invariant collection of probes can cost much more than a freely chosen panel. For paired cycles the reported panel-size law is 2^ν₂(m), under that family's assumptions.

For k omitted generators with the specified retained comparison table, the joint reconstruction count was reported to lie between 2^binom(k,2) and 3·2^binom(k,2). The leading binomial counts independent pairwise displacement parameters in the singular case. This is a second critical exponential with a different definition and hypothesis from V/K_g. They share a structural theme, but equality between the two exponents has not been established generally. [Joint reconstruction](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access/unmarked/directions/joint/Report.md)

For reciprocal bijections between a complete family of two-element sets, absence of a global section is equivalent to a reversing triangle through every starting pair. The disagreement exists relationally without a preferred initial side. A reduction that identifies both endpoints can erase it. Positive links and composition, when preserved under the specified hypotheses, can prevent that identification. In the full binary norm-one populations of dimension at least six, the later report connects the reversing-triangle count to positive-self-map rigidity, with the six-dimensional plus type as the exception. The component lemmas were Lean checked. The all-rank geometric assembly is a written proof with numerical checks, not an end-to-end Lean proof. [Inconsistency and persistence](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access/unmarked/directions/joint/persistence/Report.md) · [Pairwise rigidity report](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access/unmarked/directions/joint/persistence/pair-only/Report.md)

The six-dimensional plus exception is concrete. The 28 sites can be represented by edges of an eight-vertex graph. The map ab ↦ {0,a XOR b} preserves all 168 positive links while destroying all 56 positive triples. Within the specified four-added-site design, 45 of 64 old-to-new links are necessary and sufficient to preclude such collapses when the new-to-new links are removed. A separate completion calculation gives 36 candidate original 28-site populations on the same 63-site completed carrier. Six bits identify the original among these given an appropriate record. The symmetric difference of two originals determines a relative nonzero direction, with ten unordered origin pairs per direction. The completed graph alone does not select a particular generating history.

## Actualization and the turn

Unrestricted internal realization of definable predicates is impossible in any loopless nonempty relation with an edge. Define H(x) by the positive formula ∃y R(x,y). If a site z represented H by R(z,x) iff H(x), any existing edge would force R(z,a), then H(z), then R(z,z). This uses a universal formula for representation and a positive existential definition of H.

The stronger seven-site witness has two hubs joined to each other and to a pentagon. A positive relational formula recognizes the unordered hub pair. Its missing third T has the comparison signature of that pair. The seven-site graph is a core, but no constituent represents the signature. Admitting T alone permits a positive fold onto a rim site. The latest reduction identifies an internal permutation F swapping the hubs and fixing the rim. It is definable from positive relations and equality, commutes with all positive self-maps, and agrees on all original sites with the binary transvection of the missing T. Thus the action and its algebraic consequences can be determined without T being a carrier element.

The 63-site study exhaustively classified 8,685 labelled extensions, in 501 symmetry classes, that are rigid and make T represent the recomputed predicate. Five extra companions beyond T are necessary and sufficient. Nine are necessary if the T transvection must also preserve the enlarged population. Exactly 165 extensions have this stronger property. None of the stable rigid extensions is fixed by every original symmetry. A representative 13-site core and the original distributed action are Lean verified. The census and its independent verification are computations with a shared model, not fully formalized in Lean. [Actuality study](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access/unmarked/directions/joint/persistence/pair-only/actuality/Report.md) · [Complete residual analysis](/Users/will/Developer/obelisk-v6-wt/location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access/unmarked/directions/joint/persistence/pair-only/actuality/residual/Report.md)

The final question was whether the turn happens. The nonidentity fact ∃x F(x)≠x is proved in the static structure. To mean an occurrence distinct from the relation, introduce an event predicate O. The two expansions O=∅ and O={(x,F(x))} have the same original relational structure and disagree about occurrence. The occurrence flag therefore cannot be recovered from that original record. A separating bit repairs the two-case information problem. The bit does not enact the operation. [Occurrence Lean proof](/Users/will/Developer/obelisk-v6-wt/occurrence-independence-20261218/Occurrence.lean)

## Logic, mathematics, physics and biology

In logic, the central questions are definability, existential witnesses, invariance under automorphisms, and what follows in a chosen language. In mathematics, the session supplies finite and general constructions involving binary forms, radicals, symplectic transformations, graph endomorphisms, group actions, closure, extremal incidence and information fibres. In physics, symplectic and Pauli models offer precise formal analogies to commutation, phase and inaccessible degrees of freedom. In biology, observation maps and constrained probes offer a language for sensor limits and preservation of distinctions.

These bridges are mathematical interpretations until a physical or biological model specifies its states, mechanisms, observables and empirical tests. The session does not establish a universal physical law, a biological memory mechanism or the physical occurrence of a turn from otherness alone. The theory's cross-domain value is the transportable method for locating exact observational collisions and stating what additional structure would resolve them.

## Open problems and next proof obligations

* Settle the unrestricted q=32 square fixed-probe minimum 27–29 and the corresponding E minimum 229–231, or locate a later certificate. Do not treat the restricted 29-probe result as unrestricted.
* Formalize the complete all-rank rigidity assembly and the 8,685-extension classification in Lean if kernel-level completeness is required. The separate Lean lemmas and computational checks already recorded do not accomplish that end-to-end.
* Investigate general conditions under which an absent constituent induces an internally definable action, and whether the positive formula and uniqueness persist outside the seven-site witness.
* Determine which physical or operational axiom connects a defined transition to an event. Such an axiom must constrain occurrence, rather than merely give the transition another name.
* Test physics or biology interpretations against explicit systems and data. In particular, predictive memory requires an observation, admissible continuation and a retained distinguishable state. A mathematical residual alone is insufficient evidence for a biological mechanism.

The unity of the session lies in the repeated passage from a proposed primitive to an exact question: what is represented, which transformations are admissible, which observations are available, and which distinctions survive their fibres? The same method finds positive structure, exposes failures of recovery and identifies where additional assumptions enter.
