# S4. Social ontology, legal theory and deontic logic: does the cone model's social and normative reading stand?

Agent-written, 2026-11-08 (Opus 5.5 subagent, survey strand S4). Findings, not decisions: Billy decides.

How sources were read is in the table in section 6. Most were checked as records (OpenAlex) or abstracts. Two Stanford Encyclopedia entries were read in part. The classics (Kelsen, Hart, Searle, Lewis, Hansson, Brandom) are summarised **from memory** where marked, because their texts could not be opened today. No PDF could be read in this session (no PDF text tool was available), so no full text of a journal article was read. Emergent Mind: 5 calls, all in one batch; none of the hits bore on this strand.

---

## 1. Verdict

The overall picture is recognised in legal theory, but not in the form the model uses. Kelsen and Merkl's *Stufenbau* gives an apex, a downward widening, and levels of concretisation. Kelsen, though, says explicitly that positive law is a **dynamic** system: lower norms are valid because a higher norm *authorised* their creation, not because their content *follows* from the apex. Content that follows from an apex is what he calls a **static** system, and he gives morality as the example, not law. So "the cone surface is what follows from A" is a static-system idea, and the model cites Kelsen for a dynamic one.

"Fact inside, its normative standing outside, measured as distance from an ideal" is a recognisable structure. Its closest precedent is preference-based deontic semantics (Hansson 1969; Lewis 1974; Jones & Pörn 1985 on ideality and sub-ideality). These rank *worlds* by how good they are, and what ought to be is what holds in the best ones. The graded version that fits the model's numbers best is possibility and ranking theory read deontically. On that reading, compatibility c is a possibility degree, and the model's default departure Δ = −ln c is exactly the standard map from possibility degrees to Spohn ranks. Graded compliance is well supported in law (Alexy's principles as optimisation requirements), in process compliance (Lu, Sadiq & Governatori 2008, "compliance distance") and in fuzzy deontic logic (Dellunde & Godo 2008). Precise distance from a specification is well supported in verification (Fainekos & Pappas 2009). Where the model is confused:

- it folds two different relations, grounding and validity, into one vertical axis;
- it puts the basic norm among the facts, which Kelsen's separation of is and ought forbids;
- it grades facts where the deontic literature grades worlds;
- its geometry adds nothing to c, which is supplied from outside.

## 2. What the literature supports

**2.1 An apex, a downward widening, levels of concretisation.**
- Kelsen's *Stufenbau* runs constitution, then statute and custom, then ordinance, then judicial decision as an individual norm, then the act of execution. Each step both applies the higher norm and creates a new one. The higher norm sets a **frame** (*Rahmen*) that the lower act fills with some discretion. Sources: *Pure Theory of Law*, 2nd ed., ch. V, §§34-35 (from memory, and in the earlier report `research-reports/A-legal-hierarchy.md`). The ladder is Merkl's (Merkl 1931, record verified).
- Kelsen's frame is the best legal precedent for the model's level-by-level widening. At each level there is a set of admissible concretisations, and that set grows as the norms become more individual.
- Hart's rule of recognition is the "ultimate rule" of a system. Its existence is a matter of fact: the practice of officials (*The Concept of Law*, ch. VI, verified live in report A).
- So both canonical theories have a single top and a descent.

**2.2 The y axis (material to constitutive) against social ontology.**
- The playground's measure is the share of a fact's truth conditions that fail when no bearer treats the fact as holding (`ontology-cube/FORMAL-FOUNDATIONS-PASS-2.md` §3). It matches four accounts:
  - Searle's collective acceptance (Searle 1995, 2010);
  - Thomasson's failure of the Error Principle (Thomasson 2003);
  - Tuomela and Balzer's collective acceptance biconditional (1998);
  - Hindriks and Guala's split of an institution into a base rule and a status rule (Hindriks 2009; Hindriks & Guala 2015, abstract read). Their split is exactly the "mixture" of pass 2, Lemma 4.
- On the facts it was built for, the axis is well grounded.

**2.3 The z axis (one to many).**
- Pass 2 already replaced head counts with a two-part coordinate (z_G, z_S). That is consistent with Tuomela's we-mode versus I-mode distinction (Tuomela 2013; SEP *Social Ontology* §5.2, read in part) and with Gilbert's joint commitment (Gilbert 1989). Neither is a count of bearers.
- It is also consistent with Epstein's attack on the view that social facts are exhaustively grounded in individuals (Epstein 2015).

**2.4 The precedents for "fact inside, normative standing outside".**
- **Kelsen's separation of *Sein* and *Sollen*, and the norm as a scheme of interpretation** (*Pure Theory of Law* §4, from memory). An act is an event in the world. Its legal meaning is conferred by reading it against a valid norm. That is the model's "a fact read against A", almost word for word. SEP *Philosophy of Law* (read in part) confirms the Humean premise: an ought cannot come from an is alone, so an ought premise must be presupposed.
- **Standard deontic logic.** O p holds iff p holds in every acceptable world, with seriality (SEP *Deontic Logic* §2.3, read in part).
- **The Anderson-Kanger reduction.** Kanger: O p := □(d → p), with d read as "all normative demands are met". Anderson: O p := □(¬p → s), with s read as "some demand is violated" (SEP §3, read in part). This is the cleanest one-line formal version of "normative standing = relation to an ideal".
- **Hansson's dyadic logic** (1969): O(q | p) iff the best p-worlds are q-worlds. **Lewis** (1974) gives the same with nested spheres, which removes the need for best worlds to exist. **Jones and Pörn** (1985) name the three regions the model draws: ideal, sub-ideal, and the ordering between them.
- **Contrary-to-duty obligations** (Chisholm; Prakken & Sergot 1996; Carmo & Jones 2002; van der Torre & Tan 1999) are the literature's proof that the ordering below the ideal does work. They are what you ought to do *once you have already fallen short*. The model's outside, which grades shortfall, is the region where these obligations live.
- **Brandom's deontic scorekeeping** (*Making It Explicit*, 1994, from memory) attributes normative statuses (commitment, entitlement) to performances, from outside them. Sellars's "space of reasons" is the general idea. It supports the inside/outside split, but it is set-valued, not a distance.

**2.5 Graded standing (question 3).** The support is real and comes from four separate literatures.
- **Law.** Alexy: principles are "optimisation requirements", to be realised "to the greatest extent possible given the legal and factual possibilities". They are satisfied to degrees, and the weight formula compares those degrees (Alexy 2003, abstract read; the definition confirmed in several secondary sources). This is the best legal precedent for Obelisk's "the surface is optimal" and the model's "never reached".
- **Compliance measurement.** Lu, Sadiq and Governatori (2008, abstract read) measure the "compliance distance" between a business process and a set of control objectives.
- **Fuzzy and graded deontic logic.** Dellunde and Godo (DEON 2008) put fuzzy modalities on top of standard deontic logic, so a norm can hold to a preference or probability degree of at least r. Also Nickles (2007), Ausín and Peña (2011). All three found by search, records verified; abstracts and snippets only.
- **Degree semantics for "ought".** Lassiter (2011, 2017) treats deontic modals as scalar (records verified; content from memory). Cariani (2016) and Portner and Rubinstein (2016) are the ongoing debate.
- **Verification.** Fainekos and Pappas (2009) define the signed distance from a system's trajectory to the set of trajectories that satisfy a specification. It is system-neutral, comes with soundness theorems, and is already cited in pass 2.

**2.6 The model's Δ = −ln c has an exact precedent.**
- Possibility degrees and Spohn ranks convert by π = e^{−κ}, that is κ = −ln π (Dubois & Prade 1990; Spohn 2012; already in pass 2 §1.2).
- Read the possibility distribution deontically, with π_A(w) the degree of ideality of world w relative to A. Then:
  - c_f = Π_A(f) = sup{π_A(w) : f holds in w}, which is a graded permission;
  - Δ(c_f) = κ_A(f), the number of grades of ideality you must give up to reach a world in which f holds.
- Benferhat, Dubois and Prade (2001) use possibilistic logic for preferences. Van Benthem, Grossi and Liu (2013) build Hansson-style conditionals from priority structures over norms. Both are the machinery for this reading.
- So the model's default Δ is not arbitrary. It is the ranking-theory transform, applied to a deontic ordering.

## 3. Where the model is contradicted or ungrounded

**3.1 Static versus dynamic (Kelsen).**
- S4 defines the surface as "what would follow from A if carried perfectly down". That is the derivation of content. Kelsen says this is how a static system works (his example is morality) and not how positive law works. In law, norms are valid by authorisation, and the content of the basic norm is "thoroughly formal" (*Pure Theory of Law* §34, from memory, confirmed by a search snippet).
- In the late *General Theory of Norms* (1979, English 1991, record verified; content from memory), Kelsen goes further. He denies that logical inference holds between norms at all: the judge's individual norm needs an act of will, not a syllogism.
- Consequences:
  - Report A and the version 2 theorems cite "Kelsen's descent" as branching by consequence. Kelsen's descent is branching by delegation.
  - The model must say which of the two its cone is. If it is consequence, Kelsen is not its precedent (natural-law or moral systems are). If it is authorisation, then "compatibility with A" is not the right quantity, because in Kelsen's legal system validity does not depend on how well content conforms.

**3.2 Validity is binary, not graded (Kelsen and Merkl).**
- Merkl's *Fehlerkalkül* (error calculus) and Kelsen's "alternative clause": a norm whose content departs from the frame is still valid until a competent organ annuls it (from memory).
- So, on the Kelsenian reading, a fact's legal standing is not its distance from the ideal. Distance from the ideal belongs to Alexy's principles, or to moral and political evaluation, not to legal validity.
- The model's graded outside therefore has its legal precedent in principles theory, not in the *Stufenbau*.

**3.3 The axiom is not a fact.**
- Under Kelsen's separation, the basic norm belongs wholly to the ought. It is presupposed, not posited (SEP *Philosophy of Law*, read in part). It is not a fact at all, so it cannot sit at the apex of a cone of facts.
- Under Hart, the rule of recognition is a fact (a practice). That fits the model's A better. But Hart's rule can have several criteria ranked against each other, so the top is not always a single axiom.
- The playground's Lemma 1 says "A′ is a positing". That fits neither Kelsen's presupposed norm nor Hart's practised rule. It fits a constituent act, such as the first constitution.
- Raz (1970/1980, record verified; argument in SEP *Philosophy of Law*) shows that Kelsen's chain of validity cannot individuate a legal system. Norms can trace to one apex yet belong to different systems, and a system can hold norms not derived from its apex, such as custom or received foreign law.
- So the single-apex assumption is contested exactly where the model leans on it.

**3.4 Two vertical relations folded into one.**
- Searle builds institutional reality **upward**. Brute X counts as Y in C, and Y can be the X of the next rule (*Construction of Social Reality*, ch. 4, from memory). The model's y axis, from material floor to constitutive ceiling, is this upward relation: grounding.
- The cone runs **downward** from A: "the ontology is determined downstream of the axiom". That is a relation of validity or authorisation.
- Epstein separates exactly these two (Epstein 2015 and the 2015 framework paper, abstract read; SEP *Social Ontology* §2.2.2, read in part):
  - **grounding**: what makes a social fact hold;
  - **anchoring**: what puts the frame principles in place. "Anchors are heterogeneous" (SEP §4.5).
- Read this way, A is an **anchor** and the cone is the reach of the frame it anchors. y, as measured, is a **grounding** question.
- The model treats the two as one axis with one direction. A fact can be high on y (heavily acceptance-grounded) while sitting nowhere in A's frame (a different anchor). A fact can also follow from A while being low on y.

**3.5 The y measure misreads historically anchored facts.**
- y's test removes *present* treating. Epstein (2015), and the diachronic-determination debate summarised in SEP *Social Ontology* §2.3, allow frame principles to be anchored by past events. A fact anchored that way survives the removal of present acceptance, so y scores it near 0 although it is wholly social. One example: who counts as a citizen, fixed by a founding act.
- This is a known limit of acceptance-based accounts. Pass 2's Objection 4 touches it but does not solve it.

**3.6 Searle puts the deontic inside the fact.**
- For Searle, an institutional fact *is* a distribution of deontic powers: rights, duties, authorisations (Searle 2010). His 1964 derivation of "ought" from "is" works because the institutional fact of a promise already contains an obligation.
- So in Searle's terms the model's high-y facts are already deontic inside the cone. Projecting them to a deontic outside counts their normativity twice.
- The model has to choose. Either:
  - the outside is **evaluative** (how good the fact is relative to A: Alexy, Hansson, Lewis), not deontic in Searle's sense; or
  - the inside holds only Kelsen's *Sein* (bare acts and events), and every status fact moves out.

**3.7 Facts are graded where the literature grades worlds.**
- In every deontic semantics cited, the ordering is over *worlds*: complete alternatives. What ought to be is a property of propositions, evaluated at a world.
- The model gives each *fact* its own grade c_f, with nothing that combines grades across facts. Alexy and the compliance-distance literature do grade single norms or processes, so this is not unprecedented. But it means the model is not a deontic logic. It has no operator O, no detachment and no account of conflict.
- If grades are to combine, the possibilistic reading of section 2.6 supplies the rule: Π(f ∨ g) = max, and for independent norms the ranks add, κ(f ∧ g) = κ(f) + κ(g). The model should state which rule it uses.

**3.8 The geometry adds nothing to c.**
- Theorem 11.5(c) of the model proves that no projection computed from position can separate a fact that follows from A from one that does not, so c_f must be supplied from outside.
- Departure is then a fixed monotone relabelling of c. The hyperbolic metric outside, and the room count of Theorem 11.5(d), do not measure normative standing. They measure how many expressions *could* sit at a given compatibility.
- In the deontic literature the distance is the semantics itself: Lewis's spheres, Spohn's ranks, robustness degrees. In the model the distance carries the semantics but does not produce it.
- The honest statement: the outside is a display of an ordering supplied from outside, not a derivation of it.

**3.9 Kelsen's direction and Obelisk's direction (already flagged in the model, §11.5).**
- Obelisk's origin record runs "is" at the floor to "ought" at the apex. Version 4 runs is to ought outward.
- Kelsen supports neither as a geometric direction. Is and ought are two different orders, not two ends of one scale. Only the outward reading keeps them apart, so if the deontic reading is kept, the vertical axis must carry no is/ought content.

**3.10 Social words and S28.**
- Obelisk's rule S28 (Billy, 2026-10-11): theory language "must extend to any system". The general theory has a system-neutral reading in which the outside is the error of a goal-directed system against its reference, e = d(r, σ). This is pass 2's Definition 1, with A as the reference r.
- The robustness degree (Fainekos & Pappas) and possibility rankings over states make "distance from the ideal" precise without any social vocabulary.
- These words in the general theory are application words:
  - "deontic", "normative", "law", "Kelsen's descent";
  - the society vocabulary (Oikos, Polis, Hieron, Scholē);
  - the Black Lives Matter case.
- Under S28 they belong in an application layer, as Canonicle is for Obelisk. Version 4's §11.5 calls itself an Interpretation [I], which is right. But §5's branching (Premise 5.1), the title ("a localized social system") and S2's "axiom of the localized social system" put social words in the stipulations.

## 4. Precedents the model should cite or borrow

1. **Jones and Pörn (1985), Hansson (1969), Lewis (1974).** The three-region structure (ideal, sub-ideal, the ordering) and the sphere semantics. Lewis's spheres need no best world, which matches "the surface is never reached" exactly.
2. **The possibility and ranking reading** (Dubois & Prade; Spohn 2012; Benferhat, Dubois & Prade 2001). It justifies Δ = −ln c as κ = −ln π and gives rules for combining grades.
3. **Alexy (2002, 2003).** The legal precedent for a graded ideal that is optimised and never fully reached.
4. **Anderson and Kanger.** A one-line definition of the outside: departure as the degree of the violation constant, written O f := □(¬f → V) in the binary case.
5. **Prakken and Sergot (1996); Carmo and Jones (2002).** Contrary-to-duty obligations: what the sub-ideal region is for, if the model ever adds dynamics outside the cone.
6. **Epstein: grounding versus anchoring.** It gives A its correct role (anchor) and separates y (grounding) from the cone (frame reach).
7. **Kelsen: the frame and the scheme of interpretation; static versus dynamic.** To be cited for what they actually say, with the dynamic caveat.
8. **Fainekos and Pappas (2009); van Benthem, Grossi and Liu (2013).** System-neutral distance to a specification, and priority structures that yield world orderings from ranked norms. Both meet S28.
9. **Raz (1970/1980).** Momentary versus non-momentary legal systems is a precedent for Billy's ruling that moments are an index, not calendar time (from memory).

## 5. Concrete corrections, ranked

1. **Declare which descent the cone is: consequence (static) or authorisation (dynamic).** Then fix the Kelsen citations. Premise 5.1 and version 2's branching theorems cite a dynamic Kelsen for a static construction.
2. **Separate the two vertical relations.**
   - y measures grounding (acceptance-dependence, upward, Searle).
   - The cone measures reach from A as an anchor (downward, Epstein and Kelsen).
   - State whether they are meant to coincide, and why. If not, "downstream of the axiom" is not a claim about y.
3. **Define the outside as a ranking of worlds relative to A**, π_A or κ_A, not a free grade per fact. Then:
   - define c_f := Π_A(f) and Δ(c_f) = κ_A(f), and cite the ranking-theory transform;
   - state how grades combine across facts (max for disjunction; ranks add for independent norms).
4. **Say "evaluative" or "ideality", not "deontic", for the outside**, unless status facts are moved out of the inside. Otherwise Searle's deontic powers are counted twice.
5. **Restate A's standing.**
   - Under Kelsen, A is not a fact and cannot be in the cone of facts.
   - Under Hart, A is a practice and may have several ranked criteria.
   - Lemma 1's "A′ is a positing" should say which of these it means.
6. **Record that the geometry displays c and does not derive it** (Theorem 11.5(c)). Drop any reading of hyperbolic distance outside as a measure of normative standing beyond the relabelling of c.
7. **Move the social vocabulary out of the stipulations into an application layer, per S28.** Give the general theory's outside in reference/error terms: pass 2's Definition 1, the robustness degree.
8. **Note y's blind spot**: facts anchored historically, whose truth conditions survive the removal of present acceptance (Epstein).

## 6. Sources

| Citation | Id | How read |
|---|---|---|
| Kelsen, *Pure Theory of Law*, 2nd ed., trans. Knight, 1967 | doi:10.1525/9780520312296 | record verified; content from memory (§§4, 34-35), static/dynamic confirmed by search snippets |
| Kelsen, *General Theory of Norms*, 1991 (German 1979) | doi:10.1093/acprof:oso/9780198252177.001.0001 | record verified; content from memory |
| Merkl, "Prolegomena einer Theorie des rechtlichen Stufenbaues", 1931 | doi:10.1007/978-3-7091-5991-0_9 | record verified; content via report A (Paulson, *Revus* 2013, verified live there) |
| Paulson, "Four phases in Hans Kelsen's legal theory?", OJLS 18, 1998 | doi:10.1093/ojls/18.1.153 | record verified only |
| Hart, *The Concept of Law*, 1961 | OpenAlex W2035902442 | ch. VI via report A (verified live there) |
| Raz, *The Concept of a Legal System*, 2nd ed., 1980 | doi:10.1093/acprof:oso/9780198253631.001.0001 | record verified; Raz's objection via SEP *Philosophy of Law* (read in part) |
| Marmor, "The Pure Theory of Law", SEP | plato.stanford.edu/entries/lawphil-theory | read in part (summarised by fetch tool) |
| Searle, *The Construction of Social Reality*, 1995 | OpenAlex W4210822710 (a review record) | content from memory |
| Searle, *Making the Social World*, 2010 | doi:10.1093/acprof:osobl/9780195396171.001.0001 | record verified; content from memory and pass 2 |
| Searle, "How to derive 'ought' from 'is'", Phil. Review 73, 1964 | doi:10.2307/2183201 | record verified; content from memory |
| Hindriks & Guala, "Institutions, rules, and equilibria", J. Inst. Econ., 2015 (online 2014) | doi:10.1017/s1744137414000496 | abstract read; PDF fetched but not readable |
| Hindriks, "Constitutive rules, language, and ontology", Erkenntnis, 2009 | doi:10.1007/s10670-009-9178-6 | record verified; content via pass 2 |
| Guala, *Understanding Institutions*, 2016 | doi:10.2307/j.ctv7h0sjc | record verified only |
| Epstein, *The Ant Trap*, 2015 | doi:10.1093/acprof:oso/9780199381104.001.0001 | record verified; content from memory and SEP |
| Epstein, "A framework for social ontology", Phil. Soc. Sci., 2015 | doi:10.1177/0048393115613494 | abstract read |
| Epstein, "How many kinds of glue hold the social world together?", 2014 | doi:10.1007/978-94-017-9147-2_4 | record verified; PDF blocked (403) |
| Epstein, "Social Ontology", SEP | plato.stanford.edu/entries/social-ontology | read in part (§§2.2.2, 2.3, 4.5, 5.2) |
| Thomasson, "Foundations for a social ontology", ProtoSociology, 2003 | doi:10.5840/protosociology200318/199 | record verified; content via pass 2 |
| Tuomela, *Social Ontology*, 2013 | doi:10.1093/acprof:oso/9780199978267.001.0001 | record matched (uncertain); content via SEP §5.2 |
| Tuomela & Balzer, "Collective acceptance and collective social notions", Synthese, 1998 | doi:10.1023/a:1005000928559 | record verified only |
| Gilbert, *On Social Facts*, 1989 | OpenAlex W2039189952 | record matched (likely); content via SEP |
| Hansson, "An analysis of some deontic logics", Noûs 3, 1969 | doi:10.2307/2214372 | record verified; content via SEP *Deontic Logic* §4.2 |
| Lewis, "Semantic analyses for dyadic deontic logic", 1974 | doi:10.1007/978-94-010-2191-3_1 | record verified; content from memory |
| Anderson, "A reduction of deontic logic to alethic modal logic", Mind, 1958 | doi:10.1093/mind/lxvii.265.100 | record verified; formula via SEP §3 |
| Kanger, "New foundations for ethical theory", 1970/71 | doi:10.1007/978-94-010-3146-2_2 | record verified; formula via SEP §3 |
| McNamara & Van De Putte, "Deontic Logic", SEP | plato.stanford.edu/entries/logic-deontic | read in part (§§2.3, 3, 4.1-4.2) |
| Jones & Pörn, "Ideality, sub-ideality and deontic logic", Synthese, 1985 | doi:10.1007/bf00869304 | record verified; title-level claim only |
| Prakken & Sergot, "Contrary-to-duty obligations", Studia Logica, 1996 | doi:10.1007/bf00370671 | record verified only |
| Carmo & Jones, "Deontic logic and contrary-to-duties", 2002 | doi:10.1007/978-94-010-0387-2_4 | record verified only |
| van der Torre & Tan, "Contrary-to-duty reasoning with preference-based dyadic obligations", AMAI, 1999 | doi:10.1023/a:1018975332469 | record verified only |
| van Benthem, Grossi & Liu, "Priority structures in deontic logic", Theoria, 2013 | doi:10.1111/theo.12028 | abstract read |
| Goble, "Multiplex semantics for deontic logic", 2000 | doi:10.1080/08066200050505788 | abstract read |
| Hansson, S. O., "Preference-based deontic logic (PDL)", JPL, 1990 | doi:10.1007/bf00211186 | record only |
| Dellunde & Godo, "Introducing grades in deontic logics", DEON 2008 | doi:10.1007/978-3-540-70525-3_19 | record verified; content from a search snippet |
| Nickles, "Towards a logic of graded normativity and norm adherence", 2007 | doi:10.4230/dagsemproc.07122.30 | record verified only |
| Ausín & Peña, "Soft deontic logic", 2011 | doi:10.1007/978-3-642-24672-2_8 | record verified; search snippet |
| Lu, Sadiq & Governatori, "Measurement of compliance distance in business processes", ISM, 2008 | doi:10.1080/10580530802384613 | abstract read |
| Alexy, "On balancing and subsumption", Ratio Juris, 2003 | doi:10.1046/j.0952-1917.2003.00244.x | abstract read; "optimisation requirements" definition confirmed in secondary sources |
| Alexy, *A Theory of Constitutional Rights*, trans. Rivers, 2002 | OpenAlex W1540945470 (uncertain) | from memory and secondary sources |
| Lassiter, *Graded Modality*, 2017 | doi:10.1093/oso/9780198701347.001.0001 | record verified; content from memory |
| Lassiter, *Measurement and Modality*, 2011 | doi:10.5281/zenodo.8100710 | record verified only |
| Cariani, "Deontic modals and probabilities", 2016 | doi:10.1093/acprof:oso/9780198717928.003.0002 | record only |
| Portner & Rubinstein, "Extreme and non-extreme deontic modals", 2016 | doi:10.1093/acprof:oso/9780198717928.003.0010 | record only |
| Benferhat, Dubois & Prade, "Towards a possibilistic logic handling of preferences", Appl. Intell., 2001 | doi:10.1023/a:1011298804831 | record only |
| Spohn, *The Laws of Belief*, 2012 | doi:10.1093/acprof:oso/9780199697502.001.0001 | record verified; transform via pass 2 §1.2 |
| Dubois & Prade, *Possibility Theory*, 1988 | doi:10.1007/978-1-4684-5287-7 | record matched (likely); via pass 2 |
| Fainekos & Pappas, "Robustness of temporal logic specifications for continuous-time signals", TCS, 2009 | doi:10.1016/j.tcs.2009.06.021 | record verified; content via pass 2 |
| Brandom, *Making It Explicit*, 1994 | OpenAlex W3161555770 (likely) | from memory |
| Sellars, "Empiricism and the philosophy of mind", 1956 | OpenAlex W583209683 (1997 reprint) | from memory |
| Boella, van der Torre & Verhagen, "Introduction to normative multiagent systems", CMOT, 2006 | doi:10.1007/s10588-006-9537-7 | record only |
| Grossi, Meyer & Dignum, "Classificatory aspects of counts-as", JLC, 2006 | doi:10.1093/logcom/exl027 | record only (counts-as formalised as context-relative classification) |
| Jones & Sergot, "A formal characterisation of institutionalised power", IGPL, 1996 | doi:10.1093/jigpal/4.3.427 | record only |

**Not found or not verified:**
- Kratzer, "The notional category of modality" (1981) and *Modals and Conditionals* (2012): no OpenAlex match. Not cited above as verified.
- Goble's 1990 and 2003 preference-semantics papers: no OpenAlex match (SEP cites Goble 2003).
- Danielsson 1968; Åqvist's handbook: no match.
- Fermüller 2024 (fuzzy deontic judgment aggregation): seen only in a search result, with no OpenAlex record.
- No published work was found that uses the specific structure "fact in a flat cone, normative expression in a hyperbolic outside". The closest is the possibility and ranking reading in section 2.6, which has no geometry.
