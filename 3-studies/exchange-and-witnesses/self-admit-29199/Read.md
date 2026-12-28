# What the interaction needs to remember

[Inspect both phases](index.html) · [Six proofs](Probe.lean) · [Axioms](lean.log) · [All 32 definitions and 20 complexity groups](../grounding-29199/definitions.md) · [Sources and bridges](Bridges.md)

## The exact fork

Let A be a nonempty finite set of alternative histories still compatible with the record. Let pₓ(a) mean that x is present on a given step of a. Let E f mean that some compatible history answers yes. This is precisely the presence of 1 among the [F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md) outcomes. E is a projection of force. It forgets whether 0 was possible too. Choosing an actual action can legitimately remove alternatives. Erasing the name of an action while claiming to answer the same question is different.

In [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md), change is conjunction. Each input to one change must be evaluated on the **same case**. Consider the claim that the possible readings can themselves function as inputs to further changes. This requires

    E(change(f,g)) = change(E f,E g).

The left always implies the right. For the reverse, take f to be any finite conjunction of presence questions and g one further question. On a finite population this law holds exactly when some actual history contains the union of all the populations. Proof. List the individually possible inputs. The empty list has a witness by nonemptiness. The displayed equation extends a joint witness by one input at a time, possibly changing its identity. The final witness contains the entire union. Conversely any two attainable conjunctions hold together on that witness. See Erase.collapse. The same witness realizes every attainable monotone question by inclusion. Restricting x to the four eventual-return flags gives exactly the [previous requirement](../force-return-29199/Read.md). The flags can refer to different moments. They cannot establish simultaneous availability.

**Sharp boundary.** Admitting other(unit,f) requires E(¬f) = ¬E(f). By Erase.complement this holds iff f is constant across histories. Thus exact single-bit substitution in the full Boolean language forces identical readings, even if a greatest history exists. Keeping both F16 outcomes separately for each atom also loses joint incidence. The families {00,11} and {01,10} give identical marginal force and disagree about whether change can succeed. Retain the compatible cases or an equivalent joint representation when these answers matter.

## Derive the target from the actual transition

Use the previously specified strict pair table r(x,y,z) on 203 partitions. A pair of distinct co-present inputs is productive when it can emit some z after parent exclusion. L(P) is the set of these pairs. D(P) is all outputs from L(P). This is simultaneous generation. Relabeling the input types changes no inclusion. No given score or preferred seed enters.

On recurrent phases of this monotone dynamics,

    L(P) ⊆ L(Q)   iff   D(P) ⊆ D(Q)   iff   P ⊆ Q.

The forward steps use union over actual outputs, then monotonicity through another m−1 steps for any common multiple m of the periods. The reverse follows directly from presence. Lean checks the version m=2 used here. This also proves by inclusion both ways that one phase of productive permissions identifies the entire recurrent population and hence every later phase. Off the cycle, distinct singletons both die immediately.

Consequently a single offered action a answers the existential productive permission query exactly for all x,y at one common recurrent time iff its population is the union. Indeed its permissions are already attainable. Matching all attainable permissions requires each rival's permissions to be included in its own, so apply the equivalence. Conversely the union contains every rival. See Admit.realization. This yields the same positive law by using only the interaction's own enabled questions. For each rival the inclusion propagates forever. No external list of required identities enters. No requirement to answer existentially across unrealized actions follows from a single legal step.

**What can be forgotten about time?** If every distinct pair of a source phase P of size at least two occurs in either Q or T, then P lies in Q or T. Otherwise pick x missing in Q and y missing in T. If equal, pair x with any other member. Either way one necessary pair is missing. See Admit.two_phases. Empty phases pose no problem and recurrent singletons are impossible here. Hence unrestricted recurring pair inclusion implies containment with a phase shift for cycles of length at most two. The whole trajectory then follows by monotonicity. Three phases {x,y}, {y,z}, {z,x} show the limit of the set argument. Restricting to productive pairs while forgetting time changes 367 of the 4,346 masks. On this census the unrestricted phase-free greatest-action masks agree with synchronized masks, although individual ordered comparisons can differ.

## A binary test for this preparation family

For each x let Bₓ be the set of actions containing it at that step. The admissible representatives form the intersection of all nonempty Bₓ. A productive pair with disjoint nonempty supports obstructs this intersection. On **every** failed class, such a pair occurs in at least one of the two common phases. In 14 classes exactly one of those phases detects it. This converse is an exhaustive finite result. In general three supports {a,b},{b,c},{c,a} suffice to defeat it. Even strict pair replacement permits this abstract counterexample. Use three groups of three types, with each action including two groups. A pair inside a group emits its third member. A cross-group pair emits the other members of its two groups. All three populations are fixed, all pairs are productive, every pair occurs, and no action contains all groups. This auxiliary rule differs from the partition table.

| Outcome | Classes | Labeled preparations |
|---|---:|---:|
| No representative | 1,142 | 687,255 |
| One | 1,329 | 827,790 |
| Two | 149 | 85,410 |
| Three | 8 | 5,400 |
| All five | 1,718 | 949,335 |

In 588 failures D of the pooled population adds an impossible output at some phase. In 554 it exactly matches the next pool in both phases. An output-only audit misses these latter failures because the same output can have alternative parents. In [4,7,19,63], 24 and 68 belong to disjoint actions at the first common cyclic step, yet their outputs 1 and 202 are already available. In [4,7,11,92] all original return flags agree, productive encounters without timing permit all choices, and synchronized substitution uniquely requires delay 92. A representative can exist while the original F16 answers remain free.

The minimal number of deterministic states for answering the actual selected history's productive permissions at a fixed common phase and all successive steps is the number of distinct population columns, given this preparation and phase. The respective class counts for one through five states are 1718, 1309, 778, 428, 113. This is the F21/F22 quotient for the stated observation. It excludes a model that also inspects transient histories or action labels.

## Reproduce

Run python3 on calc.py, productive.py, envelope.py, pairs.py, native.py, commute.py, witness.py, verify.py and view.py in sequence. Then node check.cjs and bash ../force-return-29199/lean.sh from this directory with tmp present. Earlier orbit representatives, weights and the native relation table are inputs. [Verification](verify.py) recomputes the table by connectivity. The host computes cycles until repetition, checks period and scans for witnesses. [Admit.obl](Admit.obl) uses the 31 possible nonempty action-incidence patterns to compute intersection, mandatory, forbidden and free. [Commute.obl](Commute.obl) checks the host-selected pair per phase against the independently computed intersection. [Contact.obl](Contact.obl) unrolls five steps directly with the relation wired in. [Receipts](receipts.json) · [Pair receipts](commute.json) · [Example and previous checks](contact.json). No claim of an end-to-end proof of the census in Lean.
