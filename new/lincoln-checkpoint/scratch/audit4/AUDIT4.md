# Audit 4: part 1 (R1 to R4) and part 2 (L1 to L3)

Independent audit, 2026-12-26. "Checked" means I ran it or proved it here. "Judged" means I reasoned it out.
The files under test and the repository were not changed (checksums compared; git status clean).

Short names: MR = branch `claude/modest-ramanujan-xt1cwm`, folder `deep-pass-20261222`. CL = branch `claude/charming-lamport-jwhw0a`, folder `beal-pickup-20261223`. SPEC = `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec`. SEP = `3-studies/gravity-and-charge/charge-separation`.

## Verdicts

| Claim | Verdict | In one line |
|---|---|---|
| R1 | holds | I proved it again in Lean from weaker premises. Its heart follows from the core's own theorem. "One link less does not" holds on chains, not in general. |
| R2 | holds | 2^n - 1 is right for every start and is reached. The cancelling is stronger than claimed. |
| R3 | holds with a change | "Any two different meanings are other" is false for *nothing*. "2r" is right only for items joined by links. "Distance needs more pairs" says too little: with one item of every meaning, nothing is more than 2 links away, however many pairs there are. |
| R4 | fails as worded | R1 answers a different question from the one the notes call open. In the weaker sense of a graph, such cones were already in the collection. |
| L1 | fails as worded | The Lean is right. The definitions do not give its premise, and the premise is the conclusion in other words. The project's own audit already withdrew this argument. |
| L2 | holds with a change | Right for one fixed expression, the pair's own anchors, and no constant 1. |
| L3 | fails as worded | The note is right about decision 4. Every law of performing enters by D7's third route, not only a counting one. The last sentence, on "no priority", holds. |

---

# PART 1: R1 to R4

## 1. Rerun (checked)

- `Reach.lean`: exit 0, no `sorry`, no `native_decide`, no axioms of its own. It uses `propext` and `Quot.sound`.
- `reach.py`, `recover.py`, `orders.py`: same output as claimed. `reach_force.obl` is rebuilt byte for byte. Both `.obl` files exit 0 with the same output.
- `reach_force.obl` only reads a table that Python filled in. It adds no independent evidence.
- **The random test is weaker than it sounds.** Of the "447 cuts", 223 removed nothing. Only 154 removed an item that can be reached at all.

## 2. R1. Holds

**Does the Lean say what the English says? Yes, with one step left out.**
- `d` is any function that rises by at most one along a link and is 0 on the part. That is enough: such a `d` is never more than the true distance, so the theorem keeps at least what it must.
- That the true least number of links is such a function is not proved in the file. It is, and I proved it (`dist_links`). Items that cannot be reached get a large number and are cut too.
- It covers parts of several items, repeated items, opposites, items that mean nothing, and items that cannot be reached. It covers finite starts only.
- *Are the hypotheses ever empty? No.* The file gives no model, and says "true of PQ - QP" only in a comment. I checked the rules exactly on 6,000 random triples (one to five pairs, two sign rules).

**My own proof (`AuditReach.lean`, exit 0, no `sorry`).** `R1_words` states R1 for real signed words, for every number of pairs, with the distance computed from the start.

**What it really rests on.** I tested each item on up to 370 random starts, not one chain:

| Rule changed | Round 1 | Round 2 | Round 3 |
|---|---|---|---|
| no signs | holds | broken 70 of 70 | broken 7 of 7 |
| one order only | holds | broken 14 of 71 | broken 2 of 2 |
| random signs, two orders opposite | holds | holds (79) | holds (6) |
| random signs, no rule | holds | broken 35 of 75 | broken 5 of 7 |
| actor keeps; every pair again each round; both | holds | holds | holds |
| keeper chosen pair by pair | holds | holds (71) | holds (6) |
| law leaves out some pairs, both orders alike | holds | holds (65) | holds (5) |
| law looks at which part each item belongs to | not run | broken 87 of 381 | broken 14 of 24 |

So the author's list needs two changes:
1. **"The product rule for commutators" is not needed (Lean).** What is needed is simpler and is Obelisk's own: a thing silent to both makers is silent to their trace (comparison adds, F8). Any sign table will do, if the two orders get opposite signs.
2. **Two premises are missing.**
   - *The law and the keeper read only the two meanings.* If they look at where an item came from, R1 fails.
   - *Rounds must be complete.* Between rounds the limit is broken. On a chain of six, in the second round, up to 35 of 48 moments show a net effect from an item too far away. It is zero again when the round is complete. The process has no rounds of its own, so this is a rule about traces up to depth n, not about what a running process shows at each moment.

**"One link less does not" is true on chains, at every length** (one shortest path, so nothing can cancel; checked to 8 links). It is false in general:
- Smallest: {A, B, -B, D}, with D other to B only. D is two links from A. It never matters to A, because B and -B cancel.
- Without opposites or repeats: a start of six items on three pairs, where an item three links away does nothing in round 3 (`edge.py`, item 4).
So link distance is an upper limit on influence, not the influence itself.

**Premises:** finite start; signed count; both orders performed or neither, with opposite signs; silence is inherited by traces; a law and a keeper that read only the two meanings; complete rounds.

## 3. R2. Holds

- *Up to 2^n - 1 is right for any start, not only chains.* A trace of depth n uses at most 2^n start items, and they must hang together by links, or some act in it would be silent. It is reached for every n: I built the trace for n = 1 to 7 (item 127 at depth 7).
- *"Everything beyond n links cancels" is right as a sum:* the signed traces that use any item beyond n links add to exactly zero (700 starts, no failure).
- **The reason is stronger than the claim.** Sort the traces by how many start items they are built from, L. For L up to n + 1 they add to the (L-1)th nested commutator. For L above n + 1 they add to zero, *even when every item is near*. (Checked on 700 starts. Proof: put k copies of every start item, and compare powers of k.) So what survives is "one start item more per round". "One link per round" follows from that.
- *Plain counts* do have a limit: 2^n - 1 (0, 1, 3, 7 on a chain of nine). The author's own file proves this for round 2 (`covers(near3, raw2)`). So a finite reach needs no signs. Signs turn a doubling reach into a steady one.

**Premises:** as R1.

## 4. R3. Holds with a change

**What holds, for every r (written proof, not Lean).** If two start items are joined by links, they are at most 2r links apart.
*Proof.* Take a shortest path u0 to un. Only neighbours in it are other. Take u0 and u1 as one pair and clear it out of the rest: u2 becomes u2 + u0, the others stay. What remains, u2 to un, is a path of n - 2 links with r - 1 pairs. So each pair buys two links. Repeats and dependent items are included.
- *2r is reached for every r:* X1, Z1, X1X2, Z2, ..., Zr, Xr (checked to r = 12; full search for r = 1, 2, 3; 60,000 random starts never exceed it). For r = 1 the two ends are the same meaning.

**What must change:**
- *"Any two different meanings are other"* fails for *nothing*: {is, nothing}. It holds for the three others.
- *"No two are further than one link apart" with one pair* fails for items: in {is, isn't, is} the two *is* are two links apart, and the second one first matters at round 2, as R1 says.
- *"No two start items are more than 2r links apart"* fails when no path joins them: {is, is}, or X1 and X2.

**"A second pair makes room for distance" is not supported as it stands.** More pairs allow distance; they do not give it.
- With one item for every meaning, any two are at most **2** links apart, for any number of pairs (checked for r = 1 to 5; general reason in SEP).
- The project names two starts: "one item for every nonzero meaning, or with fewer (the minimal two items)" (MR `STATE.md:45`). In the first the greatest distance is 2, in the second it is 1. **In both, R1 says nothing from round 2 on.** Distance appears only if the start is chosen thin, like a chain.
- It is a distance in the start only. Among the items *present*, the ends of a chain of nine are 8, 5, 3, then 2 links apart after rounds 0, 1, 2, 3.

## 5. Is R1 more than "nested commutators of a local Hamiltonian stay local"?

**Its heart is not.** In `core/CoreGivesReach.lean` I imported the core's `Locality.lean` unchanged. I took the links between start items as its sites, and got the author's `silent_far` back with the same bound, by its theorem `ad_supp` once per round (Lean, exit 0). The only extra premise is that comparison is symmetric. The rest is M1 and M2 from audit 2 (the total is fixed, and news is the commutator with it), plus one short step that cuts the start.

So what is new is the *joining*: the run is a sum of nested commutators, and each start item is one term of the Hamiltonian. That is fair, but smaller than it reads. "The comparison itself plays the second part" is **not** new:

**Missing from "What is not new" (all in the repository):**
1. **"The First Influence Theorem"**, SEP `README.md:92-98`, Lean `Cone.lean:18`. "Which notion of distance follows from these comparison operations?" Its links are positive comparisons. The first turn-count that can make x other to y is exactly their distance minus 1, both ways. It needs only comparison and turns: no signs, no Hamiltonian, no total. It cites Wang and Hazzard (arXiv 1908.03997) on "commutativity graphs".
2. **"The Symmetry Collapse Theorem"**, SEP `README.md:110-114`, Lean `common`, `collapse`: "A common positive neighbor therefore always exists." "No unbounded propagation distance follows at equal cost per turn. Long distances can occur if original names carry a privilege over composite reports". This speaks against the reading of R3.
3. **"The exact horizon"**, `3-studies/otherness/earlier/Otherness-Foundations-2148/domains/Horizon.md:5, 15, 44-50`: "With exact answers the cost follows from a ball in a comparison graph." It also has R3's chain on n pairs with 2n links, and its rank rule ("nullity zero for even size and one for odd size").
4. `3-studies/otherness/Otherness-Propagation/README.md:50, 64`: controls joined when other, and the exact record needed within distance h.
5. `3-studies/whole-picture-and-reviews/live-map-29199/light.md:28`: a "discrete causal cone" on a chain of relays, "speed one graph edge/update, not physical c or metric".
6. `core/.../Pairing/ValueWindow.lean:2`: "a light cone on the commutativity graph".

**"Speed limit"** says more than the mathematics: there is no time in it. "At most one link per round" is safe. **"Distance"** is fair as a count of links in the start, and no more.
"The part outside is only very small" (Limits, for continuous time) is true for short times only, and the file gives no check (judged).

## 6. R4. Fails as worded

- MR `WRITE-UP.md:337` points to one question: "Can the distinctions that remain recoverable, and the transformations that can affect them, force the structure ordinarily represented by a causal light cone?" (`Beal-late-F18-chronology.md:242`, in the Codex zip). It comes with a list (screen text `OCR-S08-all-registered.md:18004-18039`): is influence transitive; can two changes be mutually out of reach; which differences are lost for every continuation; can a boundary be rebuilt from the answers; is it forced to be Γ; when does it give Lorentzian geometry. Then: "We have not yet established that sequence."
- R1 answers a different question: *given* a start with its links, which items can a signed total depend on by round n? It takes the graph from the start. It does not derive a boundary, permanent loss, Γ or Lorentz. It touches one item of the list (out of reach up to round n).
- **"Recoverable" also points the other way here.** If the record is the items themselves, what a part holds after round n depends on items up to 2^n - 1 links away. One link per round appears only after throwing the items away and keeping a signed sum.
- In the weaker sense ("a limit on a graph, in terms of what can be recovered") a cone was already shown, by items 1, 3, 4 and 5 above. So the note's sentence is right in its own sense, and in the weak sense it was out of date before R1.
- *Correct sentence:* "The causal cone asked for on Dec 21 is still not shown. On the graph of otherness, limits on influence were already proved for turns. R1 adds one for the signed totals of the trace process."
- The core also bears on this: with cells that touch by their setpoints alone, "every two cells are two steps apart, so the commutator cone says nothing after two commutators" (`OPEN.md:673-674`). R1 on the full start meets the same fate.

## 7. The most serious problem in part 1

**The distance is put in by choosing a thin start.** On the two starts the project itself names, nothing is more than two links away, for any number of pairs, so the limit is empty from round 2 on. The repository already proved this and warned about it (Symmetry Collapse), next to a sharper cone theorem on the same graph. REACH.md cites neither.

## 8. Strongest statement that holds (part 1)

> Take any finite start of signed items. Let a law of performing, and a rule for who keeps the trace, read only the two meanings. Let the law treat both orders alike, with opposite signs. Then the signed total of a part, over all traces up to depth n, is the sum of its first n nested commutators with the start's total. Everything built from more than n + 1 start items cancels. So it is the same as if every item more than n links of otherness away had never been there. On a chain this is exact. Items joined by links are at most 2r links apart on r pairs. If every meaning is present, they are at most 2 links apart.

Lean: the "never been there" sentence, for every r. Written proof and checks: the rest.

---

# PART 2: L1 to L3

## 9. Rerun (checked)

- `LawReads.lean`: exit 0, no `sorry`, no axioms of its own. The three `.obl` files give the same output.
- The `.obl` files test little. `law_reads` and `law_company` check that four comparisons are still the same after two items are added. In `law_force` every column, "fewer than four" included, is typed in by hand, and only two laws are tried.

## 10. L1. Fails as worded

**The Lean is right, and says little.** An expression that names only certain items does not change when other items arrive. That is true of any expression that cannot mention them.

**Is a law of performing a query at all? The definitions say no, or not yet.**
- "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." and "**A1 Execution law** (model assumption)" (SPEC `D7/text.md`, statement and line 27). D7 comes after D1 and gives three routes. Being built from queries is one of them.
- "**The law must be a function of (record/trace, interaction)** with no unspecified choice." (`D7:38`; my bold). "execution law A1, presumably `𝒜` as a function of h" (`F20:8`). So the law is given the whole record. That is exactly "one expression for each state".
- "Execution still requires an actual law ... Neither is a consequence of static comparison alone." (`D6:27`). "A conditional over destructive actions needs separate execution semantics (A1)." (`F10:16`). F13 lists "an 𝒜-permitted interaction" beside the query rules, not under them (`F13:22`).
- Even if the law is a query, D1 leaves open what a query may be about: "**O1.2 The argument space X:** what can X be?" (`D1:19`). F21 has a query made from a whole history: "The trace now defines a query." (`F21:6`).

**Is `Q K` the right reading of D3, D5 and F3?** For pure terms, yes. As the whole language, no. Of "no names, literals, constants or binders" (`D3:17`):
- *Names* come back: a leaf "is named by its anchor" (`F3:3`), and "assignments name reusable results" (`F11:24`).
- *Constants* come back: "constants are available as inputs" (`D5:19`), and `bit` is word 06 of the dictionary. The running language takes `bit(1)`.
- *Binders:* the law "perform (u, v) when they are other", for all u and v, already needs two variables. The project's audit said so: "Either binders are excluded (and the pair law is not a D3 query either) or they are allowed (and set-wide laws are not excluded by D3)." (MR `audit-20261225/E.jsonl`, E-02).

**Can the running language see what is present? Yes, through its judgments** (checked in `.obl`). The same judgment line gives different answers when only the list of what is present changes:
- `prove covers(ra, rb)`: proved for {a, b}, refuted for {a, b, c, d}.
- `prove perp([ra, rb])` ("no two things here read alike"): proved with one *both*, refuted with two. That counts copies.
These are judgments, which D7 puts outside the query ("it cannot appear inside `q`"). So L1 holds for queries and fails for the language as a whole.
Also, *meaning* already looks at the company: F3 calls an item's outcomes "over all probes" its profile. Two items can read alike until a third arrives (Lean: `meaning_sees_company`).

**Could a law be a family, one expression for each state? Yes. Nothing in the sources excludes it, and D7:38 and F20:8 describe one.** Then it can count. Lean `family_counts`: "perform the other pairs, but only while fewer than four are present", from two expressions of the author's own grammar. From {is, isn't} it goes 2, 4, and stops. It names nothing, reads no history, and performs a positive comparison first. So it fits decisions 1, 2 and 4, and "no anchor beyond the pair".

**Is it the conclusion in other words? Yes (Lean, both directions).**
- Every law in the pair's own anchors is blind to company (`pair_law_is_unseen`).
- Every law blind to company is one of four pair laws, with no grammar used at all (`unseen_is_pair_law`).
So "a law is one fixed expression in the pair's anchors" and "a law cannot look at what else is there" are the same statement.

**Already made and already withdrawn in the project:**
- Made: "A law that looks at the whole state would need a binder, which D3 excludes." (CL `NEW-RESULTS.md:1219-1220`). "So a law of what is performed is built from queries." (MR `SYMMETRY-PREMISE.md:13`).
- Withdrawn after audit: "**But the restriction is the premise itself, not a consequence of the grammar.**" (MR `SYMMETRY-PREMISE.md:52`); "Part 1 above ("derived") rests on a premise too." (line 55). See E-01 to E-04.
- *Against L1 in practice:* the project's own best-studied law counts what is present: "Exactly one common neighbor of a and b has fewer contacts than a." (`participation-trace/selector/README.md:39`, language repo). It is honestly marked "a supplied interaction law" (line 41).

**Premises L1 needs:** a law of performing is a query; it is one fixed expression for all states; its leaves are comparisons between items it names; judgments are not used.

## 11. L2. Holds with a change

- The Lean is right. It is `bare_laws` and `witnessed_performs_every_positive`, as the claim says. What is added: one step in one company gives every positive pair in *every* company. That comes from using one fixed expression.
- **"Only two laws" needs "without the constant 1".** With it there are four: never, other pairs, silent pairs, everything. Then "some step happens" is not enough. Smallest case: `other(bit(1), D)` performs only silent pairs (Lean `silent_law`; `law/bitlaw.obl`). The step must be a *positive* comparison, which is how decision 1 has it.
- "No anchor beyond the pair" is decision 3 (P2), not a result. The claim says so.
- **Premises:** one fixed expression for every state (the point L1 fails to prove); only the pair's anchors; no constant 1, or a first step on a positive pair; self-silence and symmetry.

## 12. L3. Fails as worded

- **The note is right about what it says.** MR `FORMULATIONS.md:70` is about decision 4: "the law of what is performed reads the meanings (profiles) of the present state, not derivations" (CL `NEW-RESULTS.md:1512-1513`). How many items of each meaning are present is a fact about the present state. The audit that asked for the note gives the example: "Perform every positive comparison while fewer than M items exist" (MR `audit-20261226/G.jsonl`, G-05).
- **"Counting can enter only as a declared extra assumption, by D7's third route" is true, but true of every law.** D7 lists the execution law itself as a model assumption, and F12 places it in a formulation (`F12:10, 14`). "Perform every positive pair" enters the same way. So "Obelisk itself" has no law of performing to compare with.
- *What is fair (judged):* a counting law needs an extra number, and "every positive pair" does not. That is a good reason to prefer it. It is not a proof.
- *The last sentence holds:* the grammar allows a third anchor, so "no priority" stays a decision (E-01; `F3:3`).
- The two branches read decision 4 differently. MR lets a law count. CL's Lean has a law in the pair's anchors only. **That is a question for Billy, not something the definitions settle:** *may a law of performing look at how many things are there, or only at the two it is about?*

## 13. The most serious problem in part 2

**L1 brings back an argument that the project's own audit took down on Dec 25, without saying so.** The step from "expressions are built from queries" to "the law of performing is one fixed expression about the pair" is the whole content, and D7 and F20 say the law is a function of the record.

## 14. Strongest statement that holds (part 2)

> Suppose the law of performing is one and the same expression in every state, its leaves compare only the two items of the pair, and no constant 1 is used. Then it is "never" or "when they are other", and one performed step anywhere means every positive pair is performed everywhere. The other way round, any law that answers the same for a pair alone and in company is a law of the pair alone. So "the law does not look at the company" is a premise. It gives the result, and the result gives it back.

---

## 15. Not checked

- R3's bound and the sorting by number of start items are written proofs with checks, not Lean. So is the reading that R1 holds when every pair is performed again each round (370, 70 and 7 starts).
- The Lean files in SEP and on the two branches were read, not rerun (they need Mathlib or a newer Lean).
- The screen text of the Dec 21 question is machine-read from images.
- Outside literature: I confirmed only that Wang and Hazzard's paper exists and what its abstract says. That it uses a commutativity graph is SEP's statement and my memory.
- "Not found" means keyword searches in the folders named in the task. Zip files, apart from one Codex zip, were not opened.

## 16. Files here

- `AuditReach.lean`: R1 from weaker premises, for signed words on every number of pairs, with the true distance.
- `core/CoreGivesReach.lean`: R1's heart from the core's own theorem. (Run in `core/` with `LEAN_PATH=.`)
- `ind.py`: own run from the definitions; R1, R2, sorting by number of start items. `rests.py`, `owner.py`: each premise changed. `edge.py`: exact edges and counterexamples. `steps.py`: one act at a time. `room.py`: R3. `rule_check.py`: the rules on real words, and what the author's random test covered.
- `law/LawAudit.lean`: families, "unseen" both ways, the constant, judgments. `law/see_alone.obl`, `see_company.obl`, `copies_3.obl`, `copies_4.obl`, `bitlaw.obl`. (`see_company` and `copies_4` exit 2 on purpose.)
- `copy/`, `law/`: reruns of the files under test, with paths changed only. `logs/`: output of my files.
