# Pass 2 synthesis: what decides a fact's standing?

Agent-written 2026-11-08 by the coordinating session, from P1 (law and social theory), P2 (supervenience and grounding) and P3 (formal and computational models) in this folder. Billy's order: "i think this calls for another research pass". Findings, not decisions.

## The question, as put to Billy

Two facts sit in the same place: equally firm, held by the same kind of group, at the same level. One agrees with the axiom; the other contradicts it. Should they end up with the same standing or different standings?

## The answer from all three strands: different standings

None of the three fields surveyed lets a fact's position decide its standing against a higher norm.

- **Law (P1).** No school makes it depend on position. Positivists use pedigree: who made the rule, under what authorisation. Natural lawyers and Dworkin use content. Both are relations to the higher norm, and neither is a coordinate.
- **Philosophy (P2).** The principle that the normative follows the descriptive ("no difference in ought without a difference in is") counts the full description. That includes whether a fact's content agrees with the axiom. So the principle does not imply "same position, same standing". It would only do so if the three axes recorded everything relevant, and the model's Lemma 2 proves they do not.
- **Formal systems (P3).** Every working system computes standing from content checked against the norm, or takes it as supplied from outside:
  - deontic logic, input/output logic, compliance checking (Hashmi, Governatori & Wynn 2015/16, read in full);
  - signal temporal logic;
  - penalty logic.

  Machine learning gets standing from geometry only by fitting the positions to the relation, which content-blind axes rule out.

## Three refinements the model needs

1. **Two standings, not one** (P1). Law separates them, and they come apart: a rule can be valid but a poor fit, or a good fit but not valid. Validity can also change at annulment with no change to the rule.
   - **Validity, or membership.** Is the fact in force at all? It is yes or no, and decided by pedigree. Kelsen and Merkl: a norm that contradicts the higher norm stays valid until annulled.
   - **Fit, or conformity.** How well does the fact agree with the axiom? It is graded, and decided by content (Alexy, Dworkin).
2. **The current compatibility measures consistency, not entailment** (P3).
   - Penalty logic gives the model's departure exactly: departure = −ln(plausibility), and penalties add across norms. Source: Dupin de Saint-Cyr, Lang & Schiex 1994, arXiv 1302.6804, read in full by P3 and verified by the coordinator.
   - Penalty logic also shows that a fact merely neutral to A gets the same full compatibility as one that follows from A. Obelisk's "compatibility is not entailment" says this too.
   - Telling "follows" from "is merely consistent with" needs a second grade.
3. **The mirror means something else** (P1, P3). As drawn, the mirror reads the fact's place alone (Krioukov 2012, App. B.4, read in full by P3). What it can honestly show is social existence: how much the fact is in force by collective acceptance (Searle; Hindriks & Guala 2015, read in full by P1). It cannot show standing against A.

## Formulas available (P3)

Version 6 notation: the fact has light-time τ, rapidity η and direction θ; the outside level has separation σ.

| Option | Formula | What it commits Billy to |
|---|---|---|
| Mirror | σ = τ | The two facts get the same standing |
| Mirror plus fit | σ = τ + (−ln c), direction and rapidity kept | Equals the mirror at full fit. No expression touches the cone, so "never touch" is kept |
| Fit only | σ = −ln c | Full fit lands on the cone, against "never touch" |
| Two inputs | validity flag plus fit c | Two separate standings drawn |
| Fit from a declared rule base | c = exp(−penalty) | A written formalisation of A |
| Fit estimated from data | expert pairwise coding (Bradley–Terry), or an entailment model calibrated on labelled cases | A labelled calibration set and a reported error |

The datasets named for the data option are ContractNLI, SNLI and LegalBench. A free check on any record is to regress c on the three axes, which shows how much Lemma 2 bites in practice.

## Verification by the coordinator

Resolved against OpenAlex:
- Hashmi, Governatori & Wynn (Information Systems Frontiers, 2015 online);
- Hindriks & Guala (Journal of Institutional Economics, 2014/15);
- Väyrynen 2017 (Routledge chapter);
- Bdeir et al. (arXiv 2303.15919).

Penalty logic was confirmed on Emergent Mind as arXiv 1302.6804. Alexy's book is not in OpenAlex; it is a famous monograph and is cited from memory by P1. Each strand's sources table marks what was read in full, read in part, read as abstract only, or taken from memory. Most of the classics (Kelsen, Hart, Raz, Dworkin, Searle) are from memory, and that is how they are marked.

## Decision for Billy

Should the outside show one standing (how well the fact fits the axiom), or two (whether the fact is in force at all, and how well it fits)?
