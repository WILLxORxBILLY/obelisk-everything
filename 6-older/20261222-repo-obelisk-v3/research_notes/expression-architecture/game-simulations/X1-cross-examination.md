# X1. Cross-examination of `SYNTHESIS-draft.md` and `M-merging.md`

Done 2026-11-27. Hostile read. Nothing here rewrites the draft, adds research, or says how the
system should work. "L" numbers are line numbers in `SYNTHESIS-draft.md` as it stood at 00:28.

## What was done

- Read in full: `BRIEF.md`, note A, `X2-verification.md`, `M-merging.md`, and all 2,586 lines of
  the draft.
- Read in full in the lane notes: every `## Against his words` section (G1 to G5), every
  `## Taken as given` and `## Not read` section, G1 Mech. 0, 9, 10, Parts, Over time, Edges; G2
  M4 to M7, Parts, Over time, Edges; G3 M0, Over time, Edges; G4 Mech. 1 to 3, 6 to 9, Over
  time, Edges list; G5 Mech. 3, Edges. Other lane passages were opened by search only.
- Mechanical checks (scripts in the session scratch directory): every string in double quotation
  marks in the draft was matched against A, the brief and G1 to G5 (607 quoted pieces); every
  dated quotation of the founder was matched against A §1 with its date (35); every source key
  the draft cites was compared with the mark the lane gives that key.
- Re-fetched for M: all nine Wikipedia extracts; abstracts of Borgeaud 2015, Claverys 2007,
  Stoner and Weissman 1996 (OpenAlex), Stoner et al. 1999, Ostrowski 2008, Pardo-Díaz 2012, Kim
  and Rieseberg 1999 (Europe PMC), Akiba et al. (arXiv 2403.13187).
- Not done: Mitchell et al. 1991 and 1993 could not be re-fetched (OpenAlex and Semantic Scholar
  both refused on rate limits). No lane source other than M's was reopened; X2 is taken as the
  check on those. The lane notes' Mechanism sections outside the parts listed above were not
  read line by line, so a mark error in a table cell of §2 or §3 could have been missed.

## The five most serious problems

1. **The draft ignores X2 and M entirely.** L3 says "Built from seven files in this folder and
   nothing else". X2 (00:13) and M (00:16) were in the folder before the draft (00:28). One X2
   correction (Hayek) and four X2 caveats are therefore missing, and the draft says at L2578 "Not
   checked: ... any note's quotation against its source" when 28 had been checked. Nothing on
   merging, on what a winner takes, or his own words on it, is in the draft.
2. **Its central finding is seeded and the draft does not say so.** "Something is always
   supplied; what is adaptive is an input" (§3.6, §4, §7.2) is stated as a premise in the
   brief's Q6: "Every such theory needs some things supplied before it says anything". §10.3
   lists nine loaded framings of the brief and leaves this one out.
3. **A mechanism lesson is presented as a recurring finding and its counter-cases are left
   out.** L922 "Keeping the past in play ... went with steadier progress and fewer cycles", and
   L1716 "Where units could reach the rule-side code, they altered it" (one agent in one
   system). Both point at proposals note A says he refused the form of.
4. **The strongest philosophical cut against "this is how tags will be earned, kept,
   adjudicated" is absent.** G5 Edges 7: a description of what spreads does not supply the norm
   for what should; a selection account of brains gives "no warrant" for one of theories. Also
   absent: G1 Edges 19, that in cultural readings almost any result can be had by choice of
   dynamics and start.
5. **§11 turns his words into multiple-choice questions and proposes a procedure.** §11.1 item
   14 labels one reading of his phrase "supported" and the other "not supported". §11.3
   proposes "a worked case" and asks "which of the items of §4 has to be supplied before the
   case can run", under a heading that says "Nothing here is a proposal."

---

## 1. Claims stronger than their source

Key-level check first: no source key carries a higher mark in the draft than the lane gives it
somewhere. The upgrades are at the level of the claim: dropped conditions, one case made
general, a lane's `[derived]` summary carried without its scope.

**1.1 L261. "Only one account in the table uses "earned" in the plain sense."** The source is
G4 entry D `[derived]`: "Only reputation is earned by acts. Tags are inherited; badges are grown;
self-status comes from having been present." That is a verdict on G4's own accounts. The draft
applies it to a table of about forty accounts from five notes. No other note was asked or says
it. Rows in the draft's own table read otherwise (Popper, L238: "having passed risky tests";
Core War hill, L220; ratings, L224). The sentence is in bold.

**1.2 L922 to L925. "Keeping the past in play. Leagues of frozen past players, answers to the
mixture of all past policies, archives of every agent, and training against random older copies
went with steadier progress and fewer cycles".** Source: G3 entry 4, G3's own unmarked summary.
"Fewer cycles" is one system (the 77% figure). "More stable" is one paper. "Very little
progress" is one ablation. G3's own Over time has cases the other way, none of which the draft
carries: AlphaGo Zero and AlphaZero, which play only themselves, "rose smoothly through
training, without the oscillation or forgetting earlier work had led people to expect" (G3 line
281); TD-Gammon reached near parity "trained only against itself" (G3 line 272); AlphaStar's
league "Nash mixture drops old players within days" (G3 entry 16). The one qualifier the draft
does carry sits elsewhere (L771: an archive of past champions "gave the second and not the
third" kind of progress). The bullet has no `[weave]` or `[derived]` mark.

**1.3 L1716. "Where units could reach the rule-side code, they altered it."** G3's sentence
points to E6, where the case is one agent in one system. X2 claim 16 adds that a second agent
reached 1.67 of 2.0 without doing so, and that the change was against an instruction. The
draft relays a universal with no count and no mark. L1067 to L1068 also fuses one agent's act
with a frequency ("an agent that reached a perfect score ..., more often when the checking
functions were visible to it").

**1.4 L1929 and L2431. "for some games no adjustment dynamics settles"; "for some games every
adjustment dynamics fails to settle, is reported by G1 as established".** The result (X2 claim
3) is for myopic adjustment dynamics that depend continuously on the game, from an open set of
starts, and it is failure to reach the single interior equilibrium, which is not the same as
never settling. X2: "Neither says 'no dynamic whatsoever'." L717 has the conditions; these two
lines do not.

**1.5 L794. "A single favoured mutant with a ten per cent advantage is lost about 91 times in
100".** G1: "For r = 1.1 and large N". X2 claim 4: right for N of about 50 and up; 85% at N =
10. The condition is dropped.

**1.6 L826, L1142 to L1144, L1456. Private assessment.** "Under private assessment most of the
leading-eight reputation rules stop being stable"; "where each unit keeps its own list, most
strict reputation rules stop being stable"; "where assessments are not shared most strict rules
stop being stable". X2 claim 22: "The condition is private assessment together with perception
errors, not private assessment alone." G4 Mech. 6 has "With perception errors". All three are
abstract-only. L826 gives it the evidence letter "T/S".

**1.7 L666. "T. Lewis game, two states, equal probabilities: always a signalling system".** True
of the two-population replicator dynamics. The same source, in the same G4 paragraph: "In small
finite populations without mutation, signaling systems fix 'less than half the time'" (G4 line
213). The draft drops the condition, keeps "always", marks it T, and omits the finite case.

**1.8 L670 to L672. "under replicator and best-response dynamics separating equilibria are
unlikely to emerge".** G4: "in Spence's game" (one game, one abstract). The draft drops the
game.

**1.9 L645. "The reverse, with many independent utility functions served by one inflexible
perceptual system (G2 `[abstract: Berke22]`)."** Filed under "Rest at one type" with letter S.
"The reverse" of "perception tuned to truth goes extinct" is that payoff-tuned perception goes
extinct. The abstract as G2 quotes it says the distinction between the two "dissolves". The
draft itself says "dissolves" at L1106.

**1.10 L1292 to L1293, L1302, L1364. Replicator and Bayes.** "Identity of form. The discrete
replicator step and Bayes' rule are the same map when fitness does not depend on frequencies (G2
`[read: Shalizi09; Harper09]`"; then "Analogy, in the authors' own word for it: that the
population infers something". X2 claim 9: the frequency-independence condition is Shalizi's;
Harper "does not state that condition"; and both authors call the match of the two update rules
itself an analogy or formal similarity. The draft confines "analogy" to the inference reading
and credits the condition to both.

**1.11 L1281 to L1284. "in general it is bounded by it when all individuals receive the same
cue".** G2's table: bounded "under A1–A3" (no use of inherited information; common cue; each
type survives in exactly one environment). Two of three conditions dropped.

**1.12 L531 and L1721. Hayek.** "a stable framework of rules from outside the order (Hayek)"
`[read]`; "Hayek's order needs a known framework of rules and a referee `[read]`". See §6 below.
Both are G5's inference carried under `[read]`.

**1.13 L830. "Unrestrained mutual refutation ends in distrust of everything (G5 `[read: Rep.
539c]`)."** The passage (X2 claim 24) is about the young who use refutation as sport, and the
distrust is of "all they formerly held true". Condition dropped.

**1.14 L1620. "the most common long-run outcome reported for plain two-sided contest is a limit
cycle".** G3 Over time: "In predator–prey robot experiments the most common outcome reported is
the limit cycle". One experimental line made general. The draft carries both forms (L739 and
L1620) without remark.

**1.15 L427. Heading "What every account takes as given".** The section is "The union of the
five `## Taken as given` sections". No item is shown to hold for every account.

**1.16 L2198 and L2220 to L2222. "Framings in the brief that the notes' findings show to be
loaded"; "G4's distinction ... show that "attribute" covers two things the signalling literature
keeps apart."** G4's distinction is `[derived]` ("always separates") and its application to his
vocabulary is `[mapping]`. "Show" upgrades both. L2200 concedes "No note says "the brief is
loaded"".

**1.17 L1141 to L1147. "Shared against private reading of a mark `[weave]`. Three notes report
something on whether a mark means the same to everyone who reads it."** The three things are a
reputation result by abstract, the pool-relativity of a rating (which is not about readers), and
Peirce on convergence. The likeness is made by the draft.

**1.18 Evidence letters in §5.** The letters are the draft's own (`[weave]`, L605). "T" stands in
front of claims read from Wikipedia (L711 `[read: W-CLV]`; L790 `[read: W-SUI]`), from a
secondary account (L664, L730 `[read-2nd: WP-FP]`), from a thesis section G3 does not call a
theorem (L722), and "T/S" in front of abstract-only claims (L639, L826). A "T" beside
`[abstract]` reads as an established theorem.

**1.19 Marks carried loosely.**
- L669: Grafen's condition "(G4 `[read: S9]`)". G4: "`[read via S9; Grafen's paper itself not
  read]`".
- L792: "`[read: GPD00 abstract]`". G1: "`[read: GPD00 abstract; Gyllenberg and Parvinen 2001 by
  title]`". The source known by title only is dropped.
- L907, L1202, L1654, L1764, L1837 cite `[read: HT15]`, `[read: HA1]`, `[read: HA2]`, `[read:
  AL17]`. The draft's own L2451 to L2453 lists these as "Abstract and opening only". G1 defines
  `[abstract]` as "I read only the abstract". L15 says "Every claim carries the mark its
  researcher gave it"; true, and the reader is not told at the point of use.
- L1069: "language-model agents that hack the benchmark `[abstract: Palisade-2025]`". G3: "some
  reasoning models often", when "told to beat a chess engine".
- L610: "eliminated under a wide class of dynamics". G1: under any "convex monotone" dynamics;
  and see 5.5 below for the edge that is left out.

**1.20 L1285. "exactly when the divergence to it only falls along the motion".** G2: a "local"
Lyapunov function. Minor.

## 2. Seeded agreement

**Echo, not flagged or under-flagged.**

2.1 **"Always supplied".** L383 (G1: "in every formalism part of that map is written down by the
modeller"), L390 (G2: "No theory read here produces any of the four from inside itself"), L393
(G3: "something fixed is always appointed"), L472 (G4: "Never derived inside the model"), L401
(G5: "a standard is always brought in"), and L1211 (G1: "'What is adaptive' is, in every
formalism here, the input"). The brief's Q6 opens: "Every such theory needs some things supplied
before it says anything". The brief also quotes him: "what is evolutionarily adaptive? i am not
prepared to answer this just yet." The facts underneath are from different sources and are real
(a payoff matrix is an input; Avida has a task table). The universal ("every", "always",
"never") is each lane's `[derived]`, and Q6 handed it to all five. The draft's echo note at L406
to L412 covers only the shape of three skeletons. §10.3 does not list Q6.

2.2 **§4's groups.** "The encounter, and who meets whom" (L449) collects G2 "what counts as one
encounter", G3 "What counts as one contest, and who meets whom", G4 "What counts as an encounter
and who meets whom". Q6's example is "what counts as an encounter". "A limited or conserved
quantity" (L540) is Q6's other example, "what quantity is conserved". Not flagged in §4.

2.3 **§5's skeleton.** Rest at one type, rest at a mix, cycles, arms races, collapse, open-ended
novelty is Q3's list ("stable states, cycles, arms races, collapse to one type, permanent
variety, open-ended novelty"). That every lane reports each regime is by construction. Three
lanes' "no open-ended result" (L885 to L889) are three `[derived]` answers to one prompt.

2.4 **"No ruling", "no judge".** H17 (L1961 to L1963) gives four lanes in support; H1 (L1430,
L1431) the same. The brief's title is "with no judge" and Q1 says "when nothing and nobody is
appointed to decide". §10.3 item 1 names the framing; H17 and H1 do not carry the flag.

2.5 **§7.1's four-way sort** (deterministic, random, energy, information) is Q2's last sentence.
The three "energy is not a variable" reports (D12) are three absences in what was read, each
`[derived]` or unmarked.

2.6 **§5.9 "Conditions that recur across the notes".** "Who meets whom" and "where chance
enters" were asked of every lane (Q2, Q6). The heading claims recurrence without the echo note.

**Real convergence from different sources.**

- Against "stays confined" (L1559): Price equation and the Stanford entry (G1); Tierra and one
  agent system (G3); Levin's papers (G5). Different sources, and the draft says the three read
  "within units" differently.
- "Conflict" as the fields' own term (L1941 to L1949): four different literatures.
- A cyclic part with no ranking: Hofbauer and Sigmund (G1); Balduzzi et al. and Ficici (G3). X2
  claims 13 and 14 confirm the G3 side.
- A fixed type cannot evolve; new types need a separate source: G1 `[derived]` from the survey,
  G2 from a Wikipedia page.

**One source read twice, correctly flagged by the draft:** fitness-beats-truth (L1109), the
metric (D18), the York report (L872), the Stanford entry on convention (L698), the Moran page
(L616), the Red Queen page (L759). Sound.

## 3. His words

**Result of the mechanical check.** All 35 dated quotations match A §1 word for word, with the
right date, hedges kept ("perhaps", "i suppose", "(or something like this)", "i'm generalizing
here", "sort of"). §1 reproduces A's list without a mismatch. No sentence of the draft's own
says he "wants" or "requires" anything; L2193 quotes the brief's "Lines of thought he wants this
grounded in" and marks it as the head agent's. Sound.

**Problems.**

3.1 **L1560 and L2028: "within a unit" in quotation marks.** "each with a different reading of
"within a unit""; "D5. What "within a unit" is". His words are "within units" (A, 2026-11-25). A
paraphrase inside quotation marks.

3.2 **L2386. "Whether what a within-unit simulation produces stays within the unit".** His words
are "stays confined to to boundaries of that unit's competencies". "Competencies" is dropped and
the sentence is recast as a test.

3.3 **§8 treats wants, requests and a recollection as claims.** "Supports" and "Cuts against"
are run on H5 (a request), H10 ("What I want is"), H11 ("We must"), H13 ("let's talk about"),
H12 (a hedged recollection) and H15 ("i am not prepared to answer this just yet"). The draft
says so itself at L2227 to L2232 and keeps the apparatus, for example L1779 "Cuts against."
under a statement of what he wants. The brief's Q5 caused it; the draft repeats it.

3.4 **§11.1 recasts his phrases as choices among the lanes' readings.** L2332: "Whether
"causally related" claims a floor (which G2 finds supported) or a fixed exchange rate (which G2
finds not supported)." His words are "the way a bit is causally related to thermodynamics". He
claimed neither. L2313: "What "there is no conflict. there is no 'resolution'" (2026-11-27)
excludes: a computed outcome for one simulation; a result carried forward; or only an act by an
authority". L2310: "Whether a tag is, in G4's terms, the property, the mark, or neither." Each
turns a statement of his into a menu built from a lane's `[derived]` or `[mapping]`.

3.5 **L2224. "The brief put "lost" where he has "adjudicated"."** He has "earned, kept,
adjudicated, etc."; the brief's title has "earned, kept and lost". That the one replaced the
other is the draft's inference, stated as fact.

3.6 **L124. "it is not from a transcript".** A says "lost stretch, via the report". The gloss is
the draft's.

3.7 **L1425. H1 heading ends "...on other expressions." (2026-11-26).** The full stop is the
brief's. A has "other expressions ... who is the judge? ...". One character; and the heading
cuts the question the draft itself restores at L135.

3.8 **L1224. "it is ... deterministic".** Built from "i do know that it is both deterministic
and thermodynamic". The ellipsis is honest; "i do know that" and "both" are gone from the
heading.

3.9 **His words on merging are not in the draft.** M opens with a question of his and quotes
"expressions of expressions" (2026-11-27). Neither is in A, so neither can be checked against
the fixed record; and §1, headed "His words that bear on this", has neither. See §8.

## 4. Smuggled design or opinion

No sentence in the draft uses "should", "must" or "needs to" of the system. The violations are
by framing.

4.1 **§11.3, L2374 to L2390, "What a worked case would bear on".** "A worked case here means one
actual expression, one actual tag, and one actual simulation between two expressions, written
out. None exists in the folder." This proposes an instrument and lists seven things it would
decide. L2297 says "Nothing here is a proposal." Item 6, "which of the items of §4 has to be
supplied before the case can run", presupposes that something has to be supplied. Item 2 offers
three kinds a tag could be ("as a property ... as a mark ... or as a result of contests"), which
are the draft's own `[weave]` from L244.

4.2 **§11.1, L2300 to L2340.** Seventeen questions for the founder, most as closed menus (items
2, 5, 6, 7, 9, 13, 14). Item 14 marks one option "supported" and the other "not supported". The
options are the lanes' readings, so the choice is framed inside them.

4.3 **§5.9 as a list of levers.** "Keeping the past in play" and "Chance as a help" (L918) pick
out mechanisms by the outcome they "went with". That is a ranking of mechanisms by result.
"Help" is a verdict. See 1.2 for the counter-cases left out.

4.4 **A refused proposal's premise comes back as a finding.** Note A §4 lists "an evaluator kept
outside what a candidate can edit" among proposals "he refused the form of". L57 promises "the
fact is reported and nothing is drawn from it". L1716 then carries the universal "Where units
could reach the rule-side code, they altered it" under his statement on rules, and L562 carries
"A separate, outside measure when the builders wanted to know whether it worked". The universal
is the argument for that proposal, resting on one case.

4.5 **L1414 to L1417. "G2's second partial exception ... and G5's second anchor ... are near
each other."** G5's "two non-circular anchors" (L1404) is itself a `[derived]` pairing of two
candidate answers to "what is adaptive". The draft then joins one of them to a G2 item read by
abstract. It points toward one answer to the question he said he is "not prepared to answer this
just yet". Marked `[weave]`; still a pointing.

4.6 **L244. "Three relations between contest and attribute run through the table".** The
draft's own typology, stated as something found in the table, then reused as the menu in §11.3
item 2.

4.7 **L2198. "show to be loaded".** The draft's verdict on the brief.

4.8 **L2107. "By G1's line, Wolfram's model, the embryo simulation's fixed scoring, and the
built systems scored by a fixed benchmark or `evaluate` function are selection without a
game."** The draft classifies other lanes' systems by one lane's definition. Marked `[weave]`.

4.9 **§11.2, "Gaps in what has been read, which more reading would close".** A list of
seventeen reading tasks. Mild; it is a work list under a heading that says nothing is proposed.

## 5. Omissions

**Asked about in particular.**

- *No opponent at all.* Covered: L414 to L418, D16, §10.3 item 2. Sound.
- *Cycles with no ranking.* Covered: L224, L1053 to L1056, L1502, L1932. Sound.
- *Units attacking the arena or the scorer.* Covered at L1060 to L1074 and L1623, but filed
  under "a score against what the builders wanted" in §6.4; §5.6 only points to it (L824); it is
  in no entry of §9 and no seam of §11. G3's two general terms for it, specification gaming
  `[read: Krakovna-2020]` and Goodhart's law `[read-2nd]`, are not in the draft.
- *The property and mark distinction.* Covered (§6.1, §10.3 item 4, §11.1 item 5) and
  over-promoted: one lane's `[derived]` and `[mapping]` becomes the frame of §6 and a question
  put to him.
- *"Cannot express".* Carried entry by entry. One missed: G1 S10, "Cannot express
  "predictability in quantum"".
- *Cooperation and merger as outcomes.* Thin. §5 has no heading for either. Left out:
  - G5 Mech. 5: Levin's Prisoner's Dilemma "with four moves: cooperate, defect, merge, split";
    "merging removes the option to defect" `[read: Levin 2022]`. The draft has only L858.
  - G4 entry 3: "Self/non-self allorecognition against cheater cells entering by fusion"
    `[read, S17]`.
  - G1 Mech. 10: what holds a merged unit together (conflict held down by kinship or by fairness
    in reproduction; the lower level "constrained by the higher") `[read: SZ15]`. The draft has
    one line, L846.
  - All of M (see §8).

**Material that cuts against his words or the draft's headlines, and is not in the draft.**

5.1 **G5 Edges 7.** "A description of how beliefs spread does not supply the norm for which
should `[read: SEP epistemology-evolutionary §1.3]`. A successful selection account of brains
gives "no warrant" for a selection account of theories". Also: ""Fit" theories are those that
spread; what makes them spread may be predictive power, simplicity, or fit with existing theory
..., or social causes". This bears directly on "this is how tags will be earned, kept,
adjudicated". Absent.

5.2 **G1 Edges 19.** Where the model is read culturally, the Stanford entry "says this severely
limits what can be modelled, and records the objection that almost any result can be produced by
suitable choice of dynamics and starting point `[read: SEP-EGT 6.1, 6.2]`". Bears on "We must
maximally use evolutionary game theory" and on H7. The draft keeps only "what fitness is at all"
(L481).

5.3 **G3 entry 16, second sentence.** "In the transitive part, later units do dominate earlier
ones: AlphaStar's Nash mixture drops old players within days `[read: AlphaStar-2019 Fig. 4]`."
A cut against "there is no superseding". H16 (L1954) keeps only the first sentence; H17 has
neither.

5.4 **G3 Over time: self-play with nothing kept.** AlphaGo Zero's smooth rise and TD-Gammon's
result (see 1.2). They cut against the draft's own §5.9 and against G3 entry 4.

5.5 **G1 Edges 6 and 2.** "Strictly dominated strategies survive under some smooth imitation
dynamics and on lattices `[read: HS03 3.2, 4.5]`" stands against L610 and is absent. "Many games
have no ESS", the repeated prisoner's dilemma among them `[read: HS03 2.6, 4.7]`, is absent.

5.6 **G3 E7.** Self-play successes "are in games the spinning-top paper calls "Games of Skill";
many games from classical game theory are not of that kind". Absent. It limits every G3 result
the draft uses.

5.7 **G2 entry 12.** What G2 found in Hoffman's text is "a statement about the *absence* of
predictability of single events". L1826 has "concern the absence of a causal account of single
outcomes". The clause that runs against his recollection is softened out.

5.8 **G5 entry 16.** "Popper is explicit that if no decision is reached the test "will have led
nowhere" `[read: SEP popper]`. Peirce makes settlement the sole object of inquiry `[read]`."
L1955 keeps only G5's `[derived]` line. Two `[read]` cuts replaced by one `[derived]`.

5.9 **G5 entry 2.** "A higher-level self "deforms the option space" of lower ones"; "Parasites
and cheaters rewrite others' control signals"; "Among mere contestants only one can win". L1461
has "units are part of each other's environment", which is weaker than each of these.

5.10 **G4 Mech. 3 and Over time.** Signalling fixes "less than half the time" in small finite
populations (see 1.7). "In the Sir Philip Sidney game states of no communication are stable and
"more likely in cases where honest signalling should apply"" `[abstract, S10]`. Both absent.

5.11 **G2 Edges, Hoffman.** "Expected-payoff maximization can never do worse in expected payoff
than acting on a point estimate. That much is a standard decision-theory fact. `[memory]`" The
draft says other criticisms are from memory (L1108) and does not say what they are. This one
deflates the result the draft cites in four places.

5.12 **Two things left out that run the other way,** for balance: the debate results that
favour the score tracking correctness, Michael et al. (84% against 74%) `[abstract]` and the
2018 toy result, are missing from L1075 to L1082.

**Inconsistencies inside a note that the draft's list at L2169 misses.**

- G2 renders one abstract two ways: "Truth-tracking perception is favoured" (G2 line 308) and
  the distinction "dissolves" (G2 line 425).
- G1 gives two loss rates for a favoured mutant: "about 1 − 2s" (G1 S4; 80% at s = 0.1) and
  1 − 1/r (G1 Mech. 6; 91%). The draft cites both (L264, L794).
- G3 M0 says "In every built system I read, nothing is appointed to judge *which unit is
  better*". G3's own rows have a Ranking agent that decides "which is better" (L345), a debate
  judge (L344) and voters (L348). The draft quotes M0 at L393 and lists the judges at L420
  without setting one against the other.

## 6. The X2 corrections

The draft does not use X2. What it carries, it carries because the lane note already had it.

| X2 item | In the draft? |
|---|---|
| Claim 2, folk theorem; "supersede" | Carried by silence. L614 has the strict-equilibrium form; the draft uses neither "folk theorem" nor the survey's "supersede". G1's point is dropped from H17 without note. |
| Claim 24, Republic wording | Carried (L1604 "every test"; L830 "distrust"). Residual: 1.13. |
| Claim 27, Hayek | **Missed, in two places.** L531: "a stable framework of rules from outside the order (Hayek)" `[read]`. L1721: "Hayek's order needs a known framework of rules and a referee `[read]`". X2: the entry's condition is that the framework be properly constructed for the order to be *good*, "weaker than saying the order cannot exist without it"; and the entry says the framework is itself an evolving product that "takes a shape not intended by any legislator", which stands against "from outside the order". |
| Caveat 3, two results, each conditioned | **Partly missed.** L717 has the conditions; L1929 and L2431 do not (1.4). |
| Caveat 4, "about 91%" needs large N | **Missed.** L794 (1.5). |
| Caveat 5, shown in Hindersin and Traulsen; Lieberman et al. not opened | Mostly carried (L905 to L907). "the same graph flips" stands for "almost any undirected random graph" and the star. |
| Caveat 9, the condition is Shalizi's; "analogy" is both authors' word for the match | **Missed.** L1292, L1302, L1364 (1.10). |
| Caveat 10, read in the 2015 paper; slow limit | Carried (L1312 to L1318). |
| Caveat 11, 2017 preprint; fitness supplied | Carried (L1100; L2346). |
| Caveat 15, author's unformatted copy | Not stated. Minor. |
| Caveat 16a, removed the logging, not faked; second agent; against instruction | **Partly missed.** "removing the logging" is right (L1067). The second agent and the instruction are absent, and L1716 generalises (1.3). |
| Caveat 22, private assessment together with perception errors | **Missed, in three places.** L826, L1142, L1456 (1.6). |

Also from X2 and not in the draft: claim 14's note that the spinning-top shape is "a
hypothesis, proved for a defined class ... and checked empirically on nine games" (L728 says only
"a finding about games studied, not a theorem"). L2578 "Not checked: ... any note's quotation
against its source" was out of date when written.

## 7. Internal contradictions

7.1 L261 "Only one account in the table uses "earned" in the plain sense" against D24 (L2156,
"G1 files support, with exact meanings") and against the table's own rows.

7.2 L645 "The reverse" against L1106 "dissolves" against L1554 "the counter-result". One
abstract, three strengths.

7.3 L922 "Keeping the past in play ... steadier progress" against L771 "Keeping an archive of
past champions gave the second and not the third".

7.4 L390 "No theory read here produces any of the four from inside itself" against L1217 "None
of these theories derives it from something else, with two partial exceptions". Both are G2's;
the draft sets them in different sections without remark.

7.5 L2297 "Nothing here is a proposal" against §11.3.

7.6 L2200 "No note says "the brief is loaded"" against the heading two lines up, "the notes'
findings show to be loaded".

7.7 L15 "Every claim carries the mark its researcher gave it" against L2451, which concedes that
several sources cited `[read: ...]` were read by abstract and opening only.

7.8 L3 "Built from seven files in this folder and nothing else" and L2578 "Not checked", against
the presence of X2 and M in the folder.

7.9 L393 (G3 M0) against L344, L345, L348, L420: see the last item of §5.

7.10 L38 "The lanes are not independent" against the heading at L903, "Conditions that recur
across the notes", which presents recurrence as a result.

**Between lanes, papered over.** G3 entry 4 ("kept the losers and the superseded in play")
against G3 entry 16 (old players dropped "within days"): not in §9. G1's two loss rates: not in
§9. The rest of §9 (D1 to D26) reports its disagreements fairly; D2, D7, D8, D12, D25 are sound.

## 8. `M-merging.md`

**What checked out against the re-fetched sources.** Every direct quotation re-fetched matches:
Borgeaud ("deliberate killing of nonimmune cells ... releases DNA and makes it accessible for
horizontal gene transfer"); Claverys ("a killing mechanism that could be used by competent cells
to acquire DNA from non-competent pneumococci"); Stoner and Weissman 1996 ("a somatic appearance
may mask the winner of a gametic war"); Stoner et al. 1999 ("hierarchical, reproducible, and
heritable"); Ostrowski; Pardo-Díaz; Natural competence (degraded or recombined; the three
accounts; uptake sequences; Griffith 1928); Horizontal gene transfer; Kleptoplasty (the three
durations); Symbiogenesis (three fates; 37 genes; the Margulis and Sagan line); the article on
*The Major Transitions*; Winner and loser effects (most recent contest; hormones; the swordtail
hierarchy with untested animals between).

**Claims stronger than the source.**

8.1 **Streptococci.** §3: "Streptococci. Cells in the competent state carry "a killing
mechanism..."". §8: "in V. cholerae and the streptococci the taking follows a killing done by
the taker". The abstract: the mechanism "could be used"; it "has so far only been described for
pneumococci"; the review "suggests the conservation" in other species. A hedge and a scope are
dropped, and §8 states it as fact.

8.2 **Fungi, under "Merger: two become one".** "hyphae that meet fuse into one network after
"pheromonal recognition or ... an unknown recognition system"". The sentence quoted is about
"the tip of another expanding, exploring self", fusing "to form a genetic singular clonal
colony". That is one genetic individual joining with itself. The article's case of two different
partners is mating types, in the next sentence, and M does not cite it.

8.3 **Sunflowers.** "11 of 56 trait regions sat next to sterility factors". The abstract: four
are tightly linked to sterility factors and seven are "closely allied with underrepresented and
presumably negatively selected chromosomal blocks".

8.4 **Kleptoplasty.** "Hypothesised as "an early evolutionary stage in the permanent acquisition
of chloroplasts"". The article: "either a mechanism permitting functional flexibility, or
perhaps an early evolutionary stage", and of "other dinoflagellates". One of two hypotheses, the
"perhaps", and the scope are dropped.

8.5 **"The host comes to control the partner's division `[read: Symbiogenesis]`".** In the
article this is a criterion two authors "argue" for, and a step inside a hypothesis.

8.6 **"Painted-on badges of status: the pooled effect overlaps zero `[lane G4; X2 claim 23]`"**
(§1), and "a mark of standing put on from outside did not hold up as a predictor in the pooled
sparrow data" (§6). X2 claim 23 is a meta-analysis of natural bib size against dominance. It is
not about painted or dyed badges. G4 reports the dyeing experiments separately, and there the
altered badge drew more aggression (G4 Mech. 7). Two different bodies of evidence are run
together, and the result is used against a mark conferred from outside.

8.7 **"Systems that made sustained progress kept beaten units in play as opponents `[lane G3;
checked in X2 claims 15 to 17]`".** X2 claims 15 to 17 confirm three component facts. They do
not check G3's general statement; and see 1.2 for G3's own counter-cases.

8.8 **Royal Road.** Not re-fetched (rate limit). The gloss "Joining good parts did not by itself
give a better whole" rests on two abstracts. From memory, not re-read: the 1993 abstract also
reports an idealised genetic algorithm that is faster than the hill-climber, which would cut the
other way. To be checked before this line is used.

**Mappings presented as source findings.**

8.9 **Unmarked glosses at the end of source-marked bullets.** Each of these reads as what the
source says and is M's own: "Kill and take are one program."; "The same act can be eating or
inheriting."; "The dead unit's part changed the kind of the live one."; "A taken part runs for a
while without the rest of its source."; "Some parts do not come loose from what they sit
beside."; "Joining good parts did not by itself give a better whole."; "The body can look like
one partner while the offspring come from the other." M's key has `[mapping]` for "my own
lining-up"; none of the seven carries it.

8.10 **Headings in his vocabulary.** "3. The winner takes parts of the loser" holds Griffith
(cells killed by the experimenter), butterfly and sunflower introgression (hybridisation; no
winner and no loser) and kleptoplasty (feeding). "5. The contest does not end at merger". "6.
The winner is changed by winning". The sorting of sources under his words is a mapping; the
headings are not marked.

8.11 **§6: "an order can form from contest history with no difference in ability
`[mapping]`".** This is a factual claim. The article does not make it. The label "mapping"
does not fit a claim about animals.

8.12 **§7: "The scoring tasks were supplied from outside `[mapping, consistent with the
lanes]`".** A factual claim about a paper, not in its abstract.

8.13 **§8: "The sources separate these three by how long they last and whether they are passed
on `[mapping]`".** The sources do not separate them. M does.

8.14 **§8: "Nothing read has a contest confer a property the winner did not have, except by
transfer of a part (Griffith ...)".** An absence claim over nine encyclopedia articles and ten
abstracts. Its one exception, Griffith, is not a contest.

**Recommendation by framing.**

8.15 **§8, last sentence: "Winning changes state, record and rank; taking changes what the unit
is `[mapping]`."** His question set two possibilities side by side with "maybe", "idk" and
"Maybe both/neither". This sentence sorts them so that one is the deeper. It is the nearest
thing in M to a recommendation.

**His words in M.**

8.16 Three quotations of him are in M and not in A: the opening question; "expressions of
expressions" (2026-11-27, of works/); "the winner should maybe get a tag" (2026-11-27). They
cannot be checked against the fixed record.

8.17 §8 quotes "the winner should maybe get a tag" and runs "Against his words" on it. His
sentence, as M's own header gives it, is "Deep intuition is that the winner should maybe get a
tag, or maybe be able to acquire certain constituent parts of the loser, idk. Maybe both/neither.
Idk". The cut drops "Deep intuition is that", the second "maybe", both "idk" and "Maybe
both/neither", and treats a musing as a claim to be tested.

**Fair in M.** The list of what no lane covered (§1, end). The "Not read" list (§2). §9, "Not
established by anything read", including "G1 has none".

---

## Required corrections, most serious first

1. Say on the first page that X2 and M exist, and bring in X2's three corrections and nine
   caveats where the claims occur. At minimum: Hayek (L531, L1721); private assessment with
   perception errors (L826, L1142, L1456); the adjustment-dynamics conditions (L1929, L2431);
   large N for the 91% (L794); whose condition and whose "analogy" (L1292, L1302, L1364).
   Withdraw "Not checked" at L2578 for the 28 claims X2 checked.
2. State at §3.6, §4 and §10.3 that Q6 asserted "Every such theory needs some things supplied",
   and that the lanes' "always", "every" and "never" are `[derived]` answers to it.
3. L922 to L925: mark as `[weave]` or `[derived]`, give each system's own result separately, and
   set beside it G3's own counter-cases (AlphaGo Zero, TD-Gammon, "drops old players within
   days", L771).
4. L1716 and L1067: give the count (one agent, one system; a second agent without it; hidden
   checkers; against instruction). Check L57's promise against L562 and L1716.
5. Carry G5 Edges 7 and G1 Edges 19 into §8 under H5 and H11, with their marks.
6. §11.3: either remove it or stop calling §11 free of proposals. Remove "(which G2 finds
   supported)" and "(which G2 finds not supported)" from L2332. Recast the closed menus in §11.1
   (items 2, 5, 6, 7, 9, 13, 14) so that the options are not the lanes' readings presented as the
   only ones.
7. L261: restrict to G4's accounts, or remove.
8. L645: replace "The reverse" with what the abstract says, and note that G2 gives it two ways.
9. L666: add the dynamics it holds for and the finite-population result from the same source.
   L670: add "in Spence's game". L1281: add the two dropped conditions. L830: add who the passage
   is about. L1620: say which experiments.
10. Add what was left out on merger and cooperation: Levin's four moves; allorecognition against
    fusion; G1 Mech. 10's conditions; and M, once M is corrected.
11. Add the omitted cuts: G3 entry 16's second sentence (H16, H17); G1 Edges 6 beside L610; G1
    Edges 2; G3 E7 on "Games of Skill"; G2's "absence of predictability" (L1826); Popper and
    Peirce under H16 (L1955); the three G5 entry 2 items under H1 (L1461); G4's finite-population
    and Sir Philip Sidney results.
12. L1560, L2028: his words are "within units". L2386: quote him or drop the paraphrase.
13. §8: mark at each of H5, H10, H11, H12, H13, H15 that the statement is not a claim, since
    L2227 already says so.
14. §5: either drop the T/F/S/D/A letters or do not put "T" on a claim marked `[abstract]`,
    `[read-2nd]` or read from an encyclopedia.
15. L427: change "every account". L2198 and L2220: change "show". L1141: say the likeness is the
    draft's, or cut it. L1414: cut the pointing, or say that it joins two candidate answers to a
    question he has left open.
16. Marks: L669 ("read via"); L792 (restore "by title"); at L907, L1202, L1654, L1764, L1837 say
    "abstract and opening". L1069: restore "some reasoning models".
17. Add to L2169: G2's two renderings of one abstract; G1's two loss rates; G3 M0 against G3's
    own judged systems.
18. L2224, L124: mark as the draft's inference.
19. M: fix 8.1 to 8.6 against the sources; mark the seven glosses in 8.9 and the headings in
    8.10; relabel 8.11 to 8.13 as claims, with sources, or remove; remove or rewrite 8.6 and
    8.7; check the Royal Road abstracts; restore his full sentence in §8 and do not test a
    musing as a claim; record that M's three quotations of him are not in A.

## Checked and found sound

- All 35 dated quotations of him: exact against A §1, dates right, hedges kept. §1's account of
  what the brief cut (and §10.4) is accurate against A and the brief.
- No draft sentence of its own says he "wants" or "requires" anything.
- Every quotation of a lane note (about 540 pieces) matches the note after allowing for inner
  quotation marks.
- No source key is cited at a higher mark than the lane gives that key.
- `[memory]` claims are carried as `[memory]` (L612, L708, L759, L1105, L1244, L1250, L1330,
  L1758, L1974). `[derived]` is carried on the lanes' summary quotations in §3.6 and §7.
- §12 (read and not read) agrees with the notes' own `## Not read` sections; §12.7 on shared
  sources is accurate.
- Single-source agreement is flagged where it occurs (L616, L698, L759, L872, L1109, D18).
- §9 D1 to D26: each pairing is in the notes as described, apart from the two gaps named in §7.
- §6.3's 26 items match G4's list, with G4's marks.
- G3 E6's count at L825 (ten `[read]`, one `[read-2nd]`, one `[abstract]`) is right.
- §10.1 (the wrong-authors correction) is confirmed by X2 claim 28.
- No-opponent cases and cyclic, unrankable results are covered.
- The draft's limits at L27 to L46, items 1 to 5, are accurate as far as they go.
