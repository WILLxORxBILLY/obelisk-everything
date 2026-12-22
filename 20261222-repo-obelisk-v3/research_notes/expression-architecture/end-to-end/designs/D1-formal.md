# D1. obelisk-v4 as a formal system, end to end

One design of the end-to-end pass of 2026-12-01, from the angle "formal system". It writes the v4
repository as a mathematical object and works out how the parts run together. Nothing here is
settled, and nothing here belongs on disk in obelisk-v4 until Will settles it: "MAKE V4 FOLDER
COMPATIBLE WITH WHAT WE SETTLED. NO MORE NO LESS." (W2899); "WE HAVE IDEAS. WE DO NOT HAVE A
SETTLE CONFIGURATION." (W2900). Where this file and his words disagree, his words win.

---

## 0. How to read this

**Grounding marks.** Every component says what it stands on.

- **(W ref)**: his settled words. Where the words were an agent's and he answered yes, it reads
  "put to him: …; Will: …", and the wording stays the agent's.
- **(L ref)**: his lean, with his hedge kept ("i think", "maybe", "idk", "Just presume").
- **(R source)**: research, with how it was read and whether its hypotheses hold here.
- **(M)**: mine. Every definition, proof, reading or choice of my own is (M), and in running text
  starts with [mine].

**Refs** follow the ledgers in `../ledger/`: `W####` is his message id in
`inbox/v4-vision-corpus/all-will-words.jsonl`; "turn N" is a turn of the 2026-11-25 session; `T##`
a turn of 2026-11-26; `C##` a turn of session 032cd83c (2026-11-26 to 2026-12-01); "report" means
words that survive only as quoted in `reports/expression-architecture.md`; "05:28" is his queued
message of 2026-11-27 05:28:29 UTC. Lane notes (C1–C5, P1–P4, G1–G5, H2, M2, S2, V2, X2, RS) are in
`../../game-simulations/`; "TCR" is `../../tags-cross-relation/SYNTHESIS.md`; "SWF" is
`../../system-works-fork/SYNTHESIS.md`.

**Words of mine, not his.** configuration, carrier, ledger line, index, signal, target, regime,
round, guard, draw, memo, reference configuration. Where I use his words (expression, tag, state,
kernel, work, system, basis, construction, simulation, meeting, germ) they mean only what he has
said about them for v4. No v3 meaning of any word is carried in: "i did not ask you to fucking
impose your understanding of "expression" in the v3 repo onto how we're using expressions here in
v4" (C40). He has stated one rule; nothing else here is called a rule.

**What I read.** In full: the ledgers `unit.md`, `one-rule.md`, `meetings.md`; the "His words"
sections of `tags-logic.md` and `process-part3.md`; `system-works.md` from T28 to C53 and its
summary; the summaries, tensions and open lists of `tooling.md` and `judging-part2.md`;
`RS-what-the-research-suggests.md`; `SPEC-meeting-kernel.md` with its banner;
`game-simulations/SYNTHESIS.md`; SWF; TCR; obelisk-v4's `README.md`, `TAGS.md` and the six folder
READMEs (on disk 2026-12-01, with uncommitted edits); lane note C2 in full; C3 §I.1, §I.5–I.7 and
Part II; C4 Parts I and II and its formal pieces; the kernel passages of H2; the Levin passages of
M2; the von Neumann, Landauer and Bennett passages of V2; the first-pass `germs.md` §F3–F5 and
R2.4–R2.5. The remaining ledgers (purpose, tags-names 1–2, folders 1–2, process 1–2, judging 1,
provenance 1–2, agents 1–4, grounding, v3-relation, other) I used through the verified summaries
given to this pass, and checked against the ledger file wherever I quote him. I could not hold all
2.1 MB of ledgers in one context; every quotation of his below was checked against a ledger file.

**New reading for this design.** Levin, Peres, Wilmer, *Markov Chains and Mixing Times*, 2nd ed.,
§1.2 and Proposition 1.5, §5.4 (text extracted from the free PDF and read; quoted in §11.1).

**Scripted checks.** Every combinatorial number of mine below was recomputed by
`/private/tmp/claude-501/-Users-will-Developer-obelisk-v3/032cd83c-539a-41ea-96ac-75eff00f78d4/scratchpad/d1scripts/check_formal.py`
(stdlib Python, run with `python3 -I`); its output is reproduced where used. The scratchpad is
temporary; the numbers here are the record.

---

## 1. Findings first

1. **The one rule can be a property of the architecture instead of a check.** If where an
   expression sits is a function of its tags (W: "THE TAGS", turn 55; item 4, put to him, "The tags
   decide where an idea sits. Conceptual, formal and foundational aren't tags; they're computed
   from them."; Will: "unequivocally true", turn 56), no expression can change folder without a
   change in its tag configuration (Theorem 7.1). Nothing has to enforce that reading, and nothing
   can break it. It is the one formal reading I found under which "that's the only rule" (turn 27)
   and "rules do not exist" (C09) both hold (§8.5). (M)
2. **The event reading of the one rule cannot hold literally together with expressions that
   change, unless steps and commits are kept apart.** Item 6 was put to him: "No PR, issue or commit
   happens without a tag configuration changing."; Will: "unequivocally true" (turn 56). Read for
   every commit, it forbids committing any meeting that changes content and no tag, and forbids ever
   committing the formation of a work that carries no tags (Prop. 8.3). One arrangement holds item
   6 for every commit that touches an expression, "mutate and evolve" (C46), "one meeting of two
   expressions is one step" (C49, put to him; "yes") and the gitignored ledger (turn 29) at once:
   every step goes to an append-only gitignored ledger, and git commits an expression's folder only
   when a tag configuration changes (§8.3). Works and design files then fall outside the one rule,
   as his own approvals of the design commits already imply. (M)
3. **The gate "share at least one" (C45) stops separating anything in three cases his other words
   invite.** With a ladder of folders ("just starts as a germ and goes through each house and
   process", turn 37), every expression above `germs/` meets every other; with one tag that every
   expression holds (`heritable` read as the mark of entry), every pair meets; once every
   expression holds 7 or more tags ("ultimately the game is to collect all of the tags", turn 39),
   every pair meets (Theorems 6.5–6.7). Tags then decide who meets only through the draw; a
   tag-first draw gives each tag an equal share of meetings however common it is (Prop. 6.9). (M)
4. **For twelve tags the gate graph is small in a precise way, however many expressions there
   are:** a union of at most twelve cliques; at most twelve expressions that pairwise cannot meet;
   at most twelve components; any two connected expressions at most twelve meetings apart, and
   twelve is reached (Theorems 6.1–6.4; checked by script). (M)
5. **Three placement maps fit his words, and they differ by three orders of magnitude.** A ladder
   (turns 37–38), each column's three tags as a permission of its own (C28, a question), and two of
   three (T11) send 1, 512 and 2048 of the 4096 possible tag sets to `foundational/`. Under the
   second and third, the three `germs/` tags never change where an expression sits; they only
   change whom it meets (Props. 7.2–7.4). (M)
6. **"Markov" holds in three senses with different hypotheses.** (a) For the meeting: what each
   expresses afterward depends only on the two contents and that step's outside input, provided each
   side's sub-session is confined to its own folder and what crossed (Theorem 13.1). (b) For the
   whole configuration, given the sequence of outside inputs (Theorem 13.2, via the random mapping
   representation, LPW Prop. 1.5). (c) For the whole configuration outright, only if what arrives
   depends on the present configuration alone; this fails once the human writing prompts remembers
   the past (Prop. 13.3). (M, R)
7. **C49 and C51 cannot both hold literally.** C49 (put to him; Will: "yes") makes what each
   expresses afterward depend "only on that juxtaposition". C51 (lean, "I really love the idea")
   adds a third thing both predict. They are consistent if the third thing is the step's outside
   input, or if grades only measure and change nothing (§10.4). His word is needed. (M)
8. **The grade that fits his words is the information an expression adds about the third thing
   beyond the basis, in bits: g = L(x | B) − L(x | B, c).** It is strictly proper, being the log
   score plus a function of the outcome alone (R: Gneiting–Raftery and Bernardo, verified in RS V2).
   It equals exactly the log growth of a bettor who uses the expression against odds the basis sets
   (Lemma 10.3, Kelly's setting). The draft spec's normalised gain is not proper (R: GR §2.3,
   verified in RS V1). (M, R)
9. **What crosses can be bounded, and the bound is a quantitative "always stay two".** If each side
   sends a signal with at most b bits of entropy, a meeting raises the mutual information between
   one expression and anything else by at most b + 1 + log₂(n − 1) bits (Theorem 15.5). Distinctness
   then erodes at a rate the basis sets. (M; it matches R: Levin 2019, "Each inner agent maintains
   its own local Self only to the extent that it regulates (restricts) information flow from
   neighbors", lane-read in M2.)
10. **"No mark of origin" (C47) can be guaranteed where the receiver's update is computed, and in
    git; it cannot be guaranteed in the text.** The receiver's update can be built so that it never
    sees the sender's ID or the ledger (I6), and pair records can stay out of git (§17). Models tell
    their own writing from others' without labels (R: Panickssery et al. 2024, via P4), so the text
    keeps traces of its source. (M, R)
11. **A keep probability follows from Bayes with no free parameter:** the receiver keeps what
    crossed with probability 1/(1 + 2^(−ΔL)), the posterior that its own prediction is better with it
    (Lemma 10.1). It is never 0 or 1, so it cannot by itself lock the system into a state (Lemma
    15.6). (M)
12. **Tags have three formal signatures.** Ten are functions of an expression's present content.
    `coaxial` ("its corrections and generations should have a sort of center of gravity about
    them", C16) is a property of a history, so either an expression carries its own corrections in
    its content or the tag reads the ledger and the Markov statement must include the ledger.
    `chiral` (THIS system: T38, T45, C22) needs the basis as a second argument, so a change of basis
    can move expressions with no change in their content (§5.2). (M)
13. **With no tag criteria written, nothing moves.** No test exists for any tag (TAGS.md; README
    Open). Then no tag can be earned, the gate has no edges, and every configuration is frozen apart
    from arrivals (Cor. 15.2). The first thing the dynamics need from him is a test for at least one
    column. (M)
14. **"die out" and dormancy separate formally.** An expression with no tags can never meet again
    within a fixed basis: that is absorbing. One whose tags nobody else holds waits until an arrival
    shares one (Theorem 15.8). (M; W "die out or evolve", report.)
15. **Arrivals keep the whole from freezing and from becoming permanently uniform (Theorems
    15.3–15.4), but nothing I found or could show says expressions improve, or that the process
    converges, under an unbounded stream of arrivals** (R: RS "other": "No convergence theorem
    covers a continual unbounded stream of arriving units"; C2 "Looked for and not found"). (M, R)
16. **Build first the part that needs no meeting:** permanent IDs, placement as a function of tags,
    the index the next agent reads, the arrival command, and the ledger. That part alone answers
    "invariably the next agent i talk to doesn't even know it exists" (turn 27; item 11, put to him:
    "Good work should get dispositioned much sooner, and the next agent should know it exists.";
    Will: "unequivocally true", turn 56). (M)

---

## 2. The machine on one page

### 2.1 What runs

```
 human writes the first prompt p ──► session (human-LLM dyad) stages content c_σ
                                            │  arrival command (A)
                                            ▼
 targets x (U) ──► graded round: draw pairs from the gate graph G(Ω) with σ
                    for each pair (e,f):  signals m_e, m_f  (≤ b bits each, no IDs)
                                          receiver r tests c_r vs c_r ⊕ m_s against x
                                          keeps with probability 1/(1+2^(−ΔL_r))
                                          retag τ = T(c, B);  place φ = P(τ)
                    ledger line for every step (append-only, gitignored)
                    git commit only when some tag configuration changed
                                            │
                                            ▼
 admit c_σ as a new expression in germs/ if T(c_σ, B) ≠ ∅;  place it by P
 basis B (system/): tags, tests, P, σ, b, L, scorer pin, goal, carrier code — read by every step
 works/: constructions formed by owner sessions from foundational expressions, pinned, graded on x
```

### 2.2 The reference configuration (RC)

To show that the parts compose, I fix one position in every fork of §21 and call the result the
reference configuration. It is a worked instance that runs end to end, not advice. Each fork in §21
says what the other positions buy and give up. RC, in twelve lines (all M):

1. Tags are functions of content and basis, `τ_e = T(c_e, B)`, memoised by content hash (F1).
2. An arriving session becomes an expression only if it earns at least one tag (F2, item 5).
3. Placement `P` gives each folder's three tags as a permission of its own; the highest complete
   column wins; `germs/` otherwise (F3).
4. The one rule is read for commits that touch an expression's folder: every step is kept in the
   ledger, and such commits happen only on tag changes (F4, F5).
5. Pairs are drawn tag first (F6), one round per arrival (F7).
6. What crosses is a signal of at most b bits written by the sender's own agent (F8).
7. The receiver keeps it with the Bayes posterior of §10 (F9).
8. The target is the opening human prompt of each new session until he names a product; then an
   owner-sealed stream (F10).
9. Grades set only the keep probability and are logged (F11).
10. A neutral carrier runs the step; each side's own agent writes its signal and fits what it took
    (F12). An expression changes after arrival only through steps (F13).
11. A work pins the content hashes of its parts (F14).
12. Contents are capped at L (F19); `coaxial` reads the corrections an expression records in its
    own content (F18).

---

## 3. Objects

### 3.1 Tags

`Θ` is the set of the twelve committed tags (W: TAGS.md grid; commit `156e33f` on his "yeah", C35 =
W2955; "can always come back to the tags and make change", C34). I number them as he does, by the
order in which they were named: "tag 12 of foundational" (T38), "tag 9" (T42, T45), "tag 8 and 5"
(C28).

| # | tag | column | his word on choosing it |
|---|---|---|---|
| 1 | `heritable` | germs | "the first tag is a sense of computational heritability." (T09); "yes" to the name (T10) |
| 2 | `irreducible` | germs | "maybe "irreducible" is the second tag" (T13); "Yes" (T14) |
| 3 | `teleonomic` | germs | "my instinct on the germs 3rd tag is actually teleonomic." (T39); "Yes, teleonomic" (T40) |
| 4 | `coherent` | conceptual | "yessss coherent is exactly what it should be." (T21) |
| 5 | `falsifiable` | conceptual | ""falsifiable" should be another conceptual/ tag." (T21) |
| 6 | `indexable` | conceptual | "indexable it is" (T26) |
| 7 | `parameterizable` | formal | his word (T31); "Yes" (T32) |
| 8 | `corrigible` | formal | "corrigible is exactly the word i was looking for here" (T34) |
| 9 | `localizable` | formal | "Yes, localizable" (T46) |
| 10 | `covariant` | foundational | "let's go with covariant" (C33) |
| 11 | `coaxial` | foundational | "yes" (C21) |
| 12 | `chiral` | foundational | "i'm sold on chiral." (C32) |

`col: Θ → {G, C, F, D}` gives each tag its folder column: G = {1,2,3}, C = {4,5,6}, F = {7,8,9},
D = {10,11,12} (W: TAGS.md grid; "2-3 for each folder", T04). The row names in TAGS.md are the
agent's and are not used here.

A **tag configuration** of one expression is a set `τ ⊆ Θ`, a 12-bit mask, one of 4096. (W: "tag
configuration" is his word, turn 27; "we're still describing attributes of a singular expression,
not a configuration of multiple", T45.)

### 3.2 IDs

Put to him: "An idea needs a permanent ID that isn't its path. When the folder moves, every link to
it by path breaks."; Will: "agree with 1 and 2" (turn 55). The scheme is open (README).

(M) Formal requirements: a set `𝕀` of identifiers; `mint()` returns an identifier never issued
before; an expression's identifier never changes; no identifier contains a folder name. RC: a
counter in order of admission, written fixed-width (the agent's precedent at turn 55 was the Stacks
Project's permanent tags). When an expression is shown to him it is cited by its first line, not its
ID: "a semantic label not a number" (W0089).

### 3.3 Contents

"if the unit is expression then state is confined to literally what that expression expresses"
(W: C48).

(M) `𝒞` is the set of finite file trees (maps from relative paths to byte strings). `𝒞_L` is the
trees of total size at most `L`, a basis parameter. The cap makes the state space finite, which
every finite-chain result below needs, and it is already forced by context windows. Two operations:
`c ⊕ m` adds the text `m` to `c` as a new file named by the hash of `m`; `c ∖ s` removes file `s`.
`h(c)` is the git tree hash: two contents with the same files have the same hash whatever their
history (R: Pro Git object model; lane C4 §1.6 built the same content in two repositories under
different author names and times and got identical tree hashes; hypothesis: no hash collisions).

### 3.4 The basis

"system/ the folder is the basis." (W: C12). Put to him at C12: "`system/` stands apart as a shared
basis. The relation to it is "is read against", and no expression moves into it."; Will: "this is
good and right … our current understanding is right".

(M) `B` is a file tree. The process reads from it a parameter list `Π(B)`: the tags `Θ` and their
tests `T_t`, the placement map `P`, the draw `σ`, the signal bound `b`, the cap `L`, the keep
function `ρ`, the round size `r`, the scorer pin `M`, the declared target stream `Γ`, the
instruction texts given to sub-sessions, and the carrier's code. What sits inside `system/` is not
settled (W2900); §12.1 lists what the formal system needs, not a layout.

### 3.5 Folders

`Φ = {G, C, F, D}` = `germs/`, `conceptual/`, `formal/`, `foundational/`, ordered G < C < F < D
("it is just conceptual to formal to foundational", W: turn 38). "the expressions as singular units
never live anywhere besides the folders from germs to foundational." (W: C12). One folder per
expression, flat below the area folder (W: turn 37 "one for each "thing""; C04 "an expression
folder's placement").

### 3.6 Works

"works/ the folder is where the constructions live." (W: C12). Defined in §9.5 and §12.2.

### 3.7 Ledger, index, commit history

Put to him (turn 29): "One ledger file in the repo, with one line per thing: its tags and where it
lives. check.py generates a short "what's established" page from it. Agents read that page at
session start, the same way they read AGENTS.md."; Will: "glossed over this but absolutely yes
100%. i want this to also be git ignored or whatever and be treated the same as wills words."

[mine] His words "should never ever be edited" (turn 40; an idea since W2900), so a ledger "treated
the same" is append-only. Formally the ledger is a sequence of lines, each appended once, never
changed; one line for each change of a thing's tags or place, and in RC one line for every step
(§17). The **index** is computed from it: for each ID, its latest tags and folder. The **commit
history** is git's. Where the ledger lives is not settled (W2900).

### 3.8 The configuration

[mine] He refused "the whole set" as the state ("what state? … what the fuck are you specificially
asking?", C48). I do not call the global object a state. I call it the **configuration**:

`Ω = (E, c, W, B)`: the set `E ⊂ 𝕀` of expressions present, their contents `c : E → 𝒞_L`, the works
`W`, the basis `B`.

In RC tags and places are not further variables: `τ_e = T(c_e, B)` and `φ_e = P(τ_e)`. The formal
system needs the configuration for one reason: the draw must know who can meet whom, and that
depends on everyone's tags at that moment.

---

## 4. State at his three levels

> "state" to my mind only applies when there is a substrate and activation. if the unit is
> expression then state is confined to literally what that expression expresses. if the unit is a
> kernel where the two expressions meet and compete, the state is that juxtaposition so to speak. if
> the unit is a work, the state is such as well.

(W: C48; "to my mind" and "so to speak" kept; the message opens "what state?" and closes with a
question at the agent, both left out here.)

| level | state | (M) formal object |
|---|---|---|
| expression | "literally what that expression expresses" | `s_e = c_e ∈ 𝒞_L` |
| kernel | "that juxtaposition" | `J = (c_e, c_f)`; with C51's third thing, `J_x = (c_e, c_f, x)` |
| work | "such as well" | `s_w = Build(κ_w, parts)`, its configuration applied to its parts (§9.5) |

- [mine] **Activation.** An expression is activated when it is one of the two in a step; its state
  changes only then. That reads C48's "substrate and activation" without making activation a tag,
  which he refused: ""activated" is thus fake" (T13). His "expression is the unit of activation in
  the system" (W2822) fits the same reading.
- [mine] **The unit of a meeting.** He asked "what is the unit of war?" (C41) and never answered in
  so many words. His own C48 names the kernel "where the two expressions meet and compete" as a unit
  with its own state, and C49 (put to him; "yes") makes one meeting one step. Read together, the
  unit of a meeting is the kernel. This links two of his statements; he has not made the link.
- [mine] **Three units, one type.** "there is only one type of expression" (T01) is about
  expressions. Kernel and work are units of state in C48, not further types of expression; whether a
  work is an expression is open (C10, unanswered).

---

## 5. Tags: how they are earned, kept and lost

### 5.1 Two formal readings of a tag

- **(τ-F) A tag is a function.** `τ_e = T(c_e, B)` (and, for `coaxial`, of the expression's
  history; §5.2).
- **(τ-M) A tag is a held mark.** `τ` is its own variable, set or removed by what happens in a
  meeting.

Grounds. For τ-F: "tags are not a timely status. they are fundamental. the changing nature of them
within a system only has to do with simulating them against the system itself, that is simulation on
both levels." (W: T13); "expressions don't impose their adjudication on other expressions." (W: T01).
For τ-M: "this is how tags will be earned, kept, adjudicated, etc." (W: 05:28, the premise of a
research pass); "Deep intuition is that the winner should maybe get a tag, or maybe be able to
acquire certain constituent parts of the loser, idk. Maybe both/neither. Idk" (L: C36). (R: lane G4
"found no account of a mark that is both fundamental and kept by ongoing contest", lane-read,
SYNTHESIS §3; a score from encounters "can be driven down not just drift down" when the population
moves, Watson–Pollack, checked X2-18.)

(M) Consequences:

- Under τ-F a meeting can change a tag only by changing content; no expression's result sets
  another's tag, so T01 holds by construction; byte-identical contents carry identical tags, so
  T13's "fundamental" holds by construction; replay needs nothing beyond the memo of test results.
- Under τ-M something sets the mark after a meeting. If the other expression's result sets it, T01
  fails. If the carrier sets it from a grade, T01 holds, but a tag then depends on which meetings
  happened, and so reads as a running record of contests, which T13 refuses.
- How to tell which a design is: can two expressions with byte-identical content hold different
  tags? Never under τ-F; yes under τ-M.

RC: τ-F.

### 5.2 Three signatures

[mine, from his words on which system each tag faces]

1. **Present content only** (ten tags): `irreducible`, `teleonomic`, `coherent`, `parameterizable`,
   `corrigible`, `covariant`, and `heritable` read as a test that a later session can load the
   content (§21 F2). `falsifiable`, `indexable` and `localizable` also take only the content,
   because each quantifies over some system and names none: "it says nothing of which system, just
   that theoretically it is plausibly system-facing" (W: T22, falsifiable); ""this" should be "a""
   (W: T38, indexable); "we are still talking about a single unit of expression … the bridge on 9 is
   locatability" (W: T45). "something can be formally whole still without saying which system it
   does or does not correspond to." (L: T38, "my instinct").
2. **History**: `coaxial`. Of the notion: "the notion here is spot on. it's like, yeah, its
   corrections and generations should have a sort of center of gravity about them." (W: C16; the
   word chosen at C21). Corrections and generations form a sequence. (R: TCR §9, lane F: "`coaxial`
   cannot be known to hold at any finite stage; it is a property of a whole run", lane-read.) So
   `T_coaxial` takes the expression's trajectory. Two ways to keep the Markov statement of §13:
   the expression records its own corrections in its content and the test reads only that (RC), or
   the test reads the ledger and the Markov statement holds only for the configuration enlarged by
   the ledger.
3. **Basis**: `chiral`. "i think there is a level at which we start taking "system" to mean not
   just any system but THIS system. and precisely i think that is what tag 12 of foundational should
   be, attribution-wise." (L: T38, two "i think"s); "the locality with respect to THIS system" (T45);
   "how do we say it has a fitness-orientation towards THIS system, or something more specific than
   A system, while still keeping it in generalizable language?" (C22, after the T48 mute). (R: TCR §7,
   "Fit to THIS system is a relation in every account read".) So `T_chiral` takes `(c, B)`. A change
   of basis can flip tag 12 on many expressions at once with no content changing; under the column
   or ladder placement (§7) that moves them into or out of `foundational/`.

This sits against TAGS.md line 37: "In the bottom row "a system" means any system, not this one."
Tag 12 is in that row.

### 5.3 Earned, kept, adjudicated, under τ-F

[mine] With `c_k` the content at step k:

- **earned**: `T_t(c_k, B) = 0` and `T_t(c_{k+1}, B) = 1`;
- **kept**: `T_t` is 1 before and after a step that changed the content;
- **lost**: 1 then 0 ("lost" is not his word; his "kept" implies a tag can fail to be kept);
- **adjudicated**: the running of the test `T_t`, by the carrier, as a simulation against the basis,
  never by another expression (T01).

### 5.4 Tests

No criterion or test is written for any tag (TAGS.md, line 43–44; README Open: "Every tag's
criterion and test.").

(M) Formally `T_t : 𝒞_L × 𝔅 → {0, 1}` is computed by a simulation. Its randomness is drawn once for
each triple `(t, h(c), h(B))` and logged; afterwards a memo returns the logged value. With the memo
`T` is a function (invariant I8). The tests belong beside the meanings in the one repo-wide tag
directory, which he said holds "what the tags are and what they mean and what certain assortments of
tags permit for an expression folder's placement" (W: C04); that the tests sit there is my reading.

One meaning line formalised, as an illustration and not as a criterion: TAGS.md gives for
`irreducible` (agent's wording after his T14 "Yes"; the tags-names ledger notes it was reworded):
"Nothing can be cut from it without losing its internal truth. It is found by simulation within the
expression". (M) Given a within-unit test `I(c, c′) ∈ {0, 1}` meaning *c′ keeps the internal truth
of c*, `irreducible(c) ⟺ I(c, c ∖ s) = 0 for every file s of c`. The test `I` is what his Fork-1
passage describes: "think of it as derivative logic in the formal sense. traversing counterfactuals
with the internal goal of fleshing out where an internal truth may/may not be preserved" (report,
secondhand). So the within-unit simulation is exactly the procedure that computes this tag.

---

## 6. The gate as a graph

### 6.1 Definition

Put to him (C43): "In the tag model (Riolo, Cohen, Axelrod), a tag decides who interacts with
whom; it is not what is fought over."; Will: "ok yeah i can get behind this", then "… i just said i
could get behind the alternative" (C44). Asked which gate: "yes, share at least one" (W: C45).

(M) `G(Ω) = (E, {{e, f} : e ≠ f, τ_e ∩ τ_f ≠ ∅})`. This is the intersection graph of the family
`(τ_e)` (R: Frieze–Karoński §10.1, read in full by lane C3: "two vertices i and j are adjacent … if
and only if S_i ∩ S_j ≠ ∅"). The known theorems on such graphs are asymptotic in the number of
attributes and say nothing about twelve (C3). The facts below hold for every number of expressions.

Let `H_t = {e : t ∈ τ_e}` be the holders of tag t and `n_t = |H_t|`.

### 6.2 Facts for twelve tags

**Theorem 6.1 (twelve cliques).** `G` is the union of the complete graphs on `H_t`, `t ∈ Θ`.
*Proof.* `e ~ f` iff some t lies in both tag sets iff `e, f ∈ H_t` for some t. ∎

**Theorem 6.2 (at most twelve strangers).** A set of expressions with non-empty tags in which no two
meet has at most 12 members. *Proof.* Their tag sets are pairwise disjoint non-empty subsets of a
12-element set. ∎ Expressions with no tags meet no one.

**Theorem 6.3 (at most twelve components).** Among expressions with non-empty tags, `G` has at most
12 connected components. *Proof.* A tag held in two components would join them, so the components'
tag unions are pairwise disjoint and non-empty. ∎

**Theorem 6.4 (diameter at most twelve, attained).** Any two expressions in one component are joined
by at most 12 meetings, and 12 occurs. *Proof.* Let `v_0, …, v_L` be a shortest path and pick
`t_i ∈ τ_{v_i} ∩ τ_{v_{i+1}}`. If `t_i = t_j` for `i < j`, then `t_i` lies in `v_i` and in
`v_{j+1}` with `j + 1 ≥ i + 2`, so `v_i ~ v_{j+1}` and the path is not shortest. So the `t_i` are
distinct and `L ≤ 12`. For equality take `v_0 = {1}`, `v_i = {i, i+1}` for i = 1…11, `v_12 = {12}`;
the distance from `v_0` to `v_12` is 12 (script: "distance v0->v12 on constructed family: 12"; in
300 random families of 40 expressions with 1–2 tags each the longest shortest path seen was 9). ∎
(Lane C3 gave 23 as a loose bound; this is the tight one.)

**Theorem 6.5 (pigeonhole).** If `|τ_e| + |τ_f| ≥ 13` then e and f meet. So if every expression
holds at least 7 tags, `G` is complete. *Proof.* Two subsets of a 12-set whose sizes sum to 13 or
more intersect. ∎

**Theorem 6.6 (one common tag).** If some tag u is held by every expression with non-empty tags,
`G` is complete on them. *Proof.* Every pair shares u. ∎

**Theorem 6.7 (folders are cliques; the ladder collapses).** If being placed in folder φ ≠ G
requires holding a non-empty set `req(φ) ⊆ τ`, the expressions in φ pairwise meet. Under the ladder
`P1` (§7.2) every expression outside `germs/` holds the whole G column, so all expressions outside
`germs/` pairwise meet. *Proof.* They share `req(φ)`, respectively the three germs tags. ∎

**Proposition 6.8 (how much the gate separates).** For two independent uniform k-subsets of the 12
tags, `P(meet) = 1 − C(12−k, k)/C(12, k)` (R: lane C3 table; recomputed by script):

| tags each, k | 1 | 2 | 3 | 4 | 5 | 6 | ≥ 7 |
|---|---|---|---|---|---|---|---|
| P(share ≥ 1) | 1/12 = 0.083 | 7/22 = 0.318 | 34/55 = 0.618 | 85/99 = 0.859 | 257/264 = 0.973 | 923/924 = 0.999 | 1 |

Real tag sets are not uniform: they cluster by column. The table gives the scale only.

### 6.3 What the collapse means

[mine] Three of his words push the gate toward completeness: `heritable` read as the mark every
admitted expression has (Theorem 6.6), the ladder of turns 37–38 (Theorem 6.7), and "ultimately the
game is to collect all of the tags. in whatever order." (turn 39; TAGS.md notes it was said before
the twelve existed and "has not been revisited"; Theorem 6.5). In each case "share at least one"
stops deciding who meets. Lane C3 had already found by arithmetic that "Above five tags the gate is
almost no gate" (SPEC F3).

### 6.4 The draw: how often each eligible pair meets

[mine] The gate fixes which pairs can meet (the support). A draw `σ` fixes how often each eligible
pair does (the law). He chose a gate, not a law. (R: RS pairing, S2: "The draw rule is not neutral:
who meets whom, and in what order, changes outcomes, and no source says which rule is best";
Hindersin–Traulsen 2015, swapping update order turns an amplifier of selection into a suppressor,
checked X2-5.) Three draws:

- `σ_E`, uniform over edges: `P{e,f} = 1/|edges|`.
- `σ_T`, tag first: choose t uniformly from `Θ₂`, the tags held by at least two expressions, then a
  uniform pair from `H_t`: `P{e,f} = (1/|Θ₂|) · Σ_{t ∈ τ_e ∩ τ_f} 1 / C(n_t, 2)`.
- `σ_W`, overlap-weighted: `P{e,f} ∝ w(|τ_e ∩ τ_f|)` for a chosen increasing w.

**Proposition 6.9 (tag-first gives every tag the same voice).** Under `σ_T` each tag in `Θ₂`
selects exactly `1/|Θ₂|` of meetings, whether two expressions hold it or all of them. *Proof.* The
first stage of the draw picks the tag uniformly. ∎ So under `σ_T` tags decide who meets even when
the gate is complete: a pair that shares only a universal tag meets with probability of order
`1/(|Θ₂| C(n,2))`, a pair that shares a rare tag far more often.

Cost: `O(1)` expected per draw with an index of holders per tag (R: C3 §I.7). The same index gives a
uniform edge by picking t with weight `C(n_t, 2)`, a pair in `H_t`, and accepting with probability
`1/|τ_e ∩ τ_f|`; the script drew 200,000 accepted pairs on a 25-expression family: 154 edges, counts
1193 to 1379 per edge, acceptance 0.7707 against the predicted 0.77.

All three draws put positive probability on every edge. With a fixed population every possible
meeting then happens infinitely often with probability 1 (R: Angluin et al. 2006 §6 and Aspnes–Ruppert
§1.2 via C2: if "every interaction's probability is bounded away from 0, then an execution will be
fair with probability 1"; the hypothesis holds for a fixed population; with arrivals the bound
shrinks like 1/n²).

---

## 7. Placement and movement

### 7.1 Placement is a function of tags

Grounds: "what decides which area an idea is in?" put to him; Will: "THE TAGS" (W: turn 55). Item
4 (put to him; "unequivocally true", turn 56). "the status can be deduced from the tagging schema"
(W: turn 45). The directory says "what certain assortments of tags permit for an expression folder's
placement" (W: C04). "i just think there needs to be a clean deterministic way to map these folders"
(L: turn 45, said of folders inside an idea, before the twelve tags).

(M) `P : 2^Θ → Φ`, and the invariant `φ_e = P(τ_e)` for every expression at every configuration
(I1).

**Theorem 7.1 (no move without a tag change).** Under I1, `φ_e` changes only if `τ_e` changes.
*Proof.* P is a function: equal tag sets give equal folders. ∎

### 7.2 Three candidate maps

- **P1, the ladder.** Let `level(τ)` be the largest k such that the first k columns (in the order G,
  C, F, D) all lie in τ. `P1(τ)` is G for level 0 or 1, C for 2, F for 3, D for 4. Grounds: "just
  starts as a germ and goes through each house and process" (turn 37); "it is just conceptual to
  formal to foundational" (turn 38).
- **P2, each column a permission of its own.** `P2(τ)` is the highest of C, F, D whose three tags
  all lie in τ, else G. Grounds: "if not overtly designed to be a "one is a prerequisite for the
  next", like where an expression could just have tag 8 and 5, only those, what i've kind of
  referred to as orthogonality, but also each 3-tag permissions of folders are permissions unto
  themselves, how should we treat it, vs what we've settled on to this point?" (L: C28, a question);
  "so maybe this is the logic for each folder: 3 tags, orthogonal" (L: T17).
- **P3, two of three.** `P3(τ)` is the highest of C, F, D with at least two of its three tags in τ,
  else G. Grounds: "i said there are 2-3 tags per folder. why would you then say that one tag alone
  moves an expression into a folder?" (W: T11), which excludes one tag and allows two.

[mine] Where an expression completes two columns, taking the highest is my choice; taking the lowest,
or the column completed last, are the alternatives, and the last depends on history.

**Proposition 7.2 (how many tag sets each folder gets).** Out of 4096 (script):

| map | germs | conceptual | formal | foundational |
|---|---|---|---|---|
| P1 ladder | 4032 | 56 | 7 | 1 |
| P2 column permission | 2744 | 392 | 448 | 512 |
| P3 two of three | 512 | 512 | 1024 | 2048 |

**Proposition 7.3 (monotone).** Under P1, P2 and P3, adding a tag never lowers the folder and
removing one never raises it (script: all 4096 × 12 cases). *Proof for P2:* adding a tag can only
complete more columns; the highest complete column can only rise. The others likewise. ∎

**Proposition 7.4 (the germs tags under P2 and P3).** Changing any of tags 1–3 never changes the
folder under P2 or P3 (script: "germs tags ever change placement: False"). *Proof.* Neither map
reads column G; G is the default. ∎ Under P2 and P3 the germs tags act only through the gate, on
whom an expression meets. Under P1 they are the price of leaving `germs/`.

### 7.3 Moving

(M) A move is the rename of `germs/<id>` to `conceptual/<id>` (and so on), made by the carrier in
the same step as the tag change. The ID never changes (I2). Every reference between expressions, or
from a work, goes by ID, never by path (W: turn 55, put to him: "When the folder moves, every link to
it by path breaks."; "agree with 1 and 2").

Back down: P is monotone, so losing a tag can lower the folder, down to `germs/`. "the idea itself
can move between conceptual formal and foundational. an idea that is merely a concept need not
remain a concept forever" (W: turn 54) names three folders; C12 counts `germs/` among the folders
where single expressions live. [mine] Under any P with G as the default, an expression can return
to `germs/`; whether he wants that is not said.

---

## 8. The one rule as a guard

### 8.1 His words

- "few starter ideas on this. super easy one is that there's a tag schema for PRs and issues. no
  issue happens or PR event without a tag changing. that's the only rule." … "just a really simple
  system like that with only one rule (we presuppose the notion we're trying to sort things cleanly
  as poss): the rule is that nothing moves without at least one change in tag configuration so to
  speak." … "spitballing here." (W, framed as starter ideas: turn 27)
- Item 6, put to him: "The one rule is about events. No PR, issue or commit happens without a tag
  configuration changing."; Will: "unequivocally true" (turn 56).
- "what four rules? i only remember ever saying there is one rule." (W2902)
- "there is no superseding there is no ruling. there are only expressions and attributive tags.
  rules do not exist." (W: C09)
- Put to him (C56): "Does the one rule apply to every content change inside an expression, or only
  to moves and events at the folder level?"; Will: "so one thing at a time. what does the research
  actually suggest?" Unanswered.

### 8.2 Three readings, two scopes

(M) A **guard** is a predicate `g(ω, ω′)` on a proposed transition; the transition is admitted
only if `g = 1`.

- **G-fold**: "moves" means a change of folder. `g = 1` unless some expression changes folder with
  its tag set unchanged.
- **G-event**: "moves" means a repository event (commit, PR, issue). On commits: `g = 1` only if the
  tag configuration of the child differs from the parent's.
- **G-content**: "moves" means any change of an expression's content. `g = 1` only if every
  expression whose content changed also changed its tags.

Scope **S-expr**: the guard applies to events that touch the four expression folders. Scope
**S-works**: those and `works/`. Scope **S-all**: every commit.

**Proposition 8.1 (G-fold costs nothing).** Under I1 every transition satisfies G-fold. *Proof.*
Theorem 7.1. ∎

**Proposition 8.2 (G-content stalls).** Let `K` be the kernel of proposed steps. The admitted kernel
is `K̄(ω, ·) = K(ω, · ∩ {g = 1}) + K(ω, {g = 0}) δ_ω`. A configuration is frozen under `K̄` exactly
when no eligible pair has an outcome of positive probability that changes a tag. The fraction of
steps kept is exactly `P(τ′ ≠ τ)` per step; with twelve coarse tags most steps are thrown away.
*Proof.* By the form of `K̄`. ∎ (R: RS "rule", S2: in Soros, Cheney, Stanley 2016 outcomes lie
"between complete stagnation (both with extreme strictness or complete relaxation) and orderly
divergence"; Wolfram 2024 keeps changes that are "longer or equal", checked X2-26 — both measured on
other systems, so their hypotheses hold only in part.)

**Proposition 8.3 (G-event under S-all; (c) also under S-works).**
(a) No step that changes content and no tag can be committed.
(b) A commit of design files or of the basis can be committed only if it changes some expression's
    tags. [mine, from conduct, not words:] he approved the commits `4bbccca` ("Yes, commit", W2889),
    `2002db3` ("okayyyy yes commit.", C05) and `156e33f` ("yeah", C35). None changed any
    expression's tags, since no expression existed; two of them changed the tag directory itself,
    which a broad reading of "tag configuration" might count. On the narrow reading, S-all was not
    applied to the design work.
(c) Forming a work that carries no tags can never be committed.
(d) An arrival can be committed only if a new thing counts as a change in tag configuration. It
    does if the new thing arrives holding at least one tag: put to him, "5. A thing exists by being
    tagged."; Will: "unequivocally true" (turn 56).
*Proof.* Each is the guard applied to the event's tag delta. ∎

### 8.3 An arrangement that holds item 6, C46, C49 and turn 29 together

[mine] Keep two records.

- **The ledger** (append-only, gitignored, his turn 29) gets one line for every step: every meeting,
  arrival, test, work formation and basis change, with everything needed to replay it (§17).
- **Git** gets a commit touching the expression folders only when at least one tag configuration
  has changed since the last such commit. The commit takes the expression folders' whole working
  tree (all content changes accumulated since), carries the tag deltas in its message, and records
  the ledger's head hash. Commits that touch only the basis, `works/` or design files are outside
  the guard (scope S-expr).

Then: every commit that touches an expression folder changes a tag configuration (item 6, read for
those commits); content mutates and evolves between commits ("Which is not to say that each
individual expression doesn't mutate and evolve", C46); one meeting is one step and one ledger line
(C49); the ledger is "git ignored or whatever and … treated the same as wills words" (turn 29); no
expression moves without a tag change (turn 27, and Theorem 7.1).

What it gives up: git shows dispositions (tag changes), not every step. Step-level replay needs the
ledger, which is local; if it is lost, contents survive only as of the commits. The head hash in each
commit lets anyone check later that the ledger was not altered between commits. (R: the first-pass
`system.md` counter-case: a gitignored record is unreviewable "unless a hash chain or fixity manifest
is committed".)

It also gives "pushed" a formal sense. Turn 27: "some realllly good math is achieved and/or some
really sharp conceptual reasoning/framing. it gets "pushed". to where? idk canon or something …
many things i think can get "pushed" muchhhh sooner than they have been." [mine] In this arrangement
a thing is pushed exactly when its tags change, and the commit is the push.

### 8.4 Enforcement and its cost

(M)

- G-fold: nothing to enforce beyond I1. A check that no expression folder was renamed in a commit
  without a tag-delta line for that ID catches hand edits; cost `O(#renamed paths)`.
- G-event: a local commit-message hook refuses any commit in scope (the four folders under S-expr;
  also `works/` under S-works; everything under S-all) whose message has no tag-delta line; a check
  recomputes the deltas from the ledger and the memo; cost `O(#touched expressions)` memo lookups.
- G-content: the carrier drops proposals whose retag equals the old tags; cost is the wasted steps,
  a fraction `1 − P(τ′ ≠ τ)`.

### 8.5 "rules do not exist" and the one rule

[mine] Under G-fold, the one rule is not something anyone or anything applies. It is the identity
`φ = P ∘ τ`, a property of the architecture. Nothing rules, and nothing could move otherwise. That is
the one reading I found under which "that's the only rule" (turn 27; W2902) and "rules do not exist"
(C09) both hold. Under G-event or G-content something checks and refuses; that is a rule in the
ordinary sense, and C09 read generally refuses it. The agent's reading that C09 is "about things that
rule" (C10 agent text) was never confirmed. His word is needed.

---

## 9. The kernels

Each kernel says what it is, its state, inputs, outputs, transition, who executes it, when, what it
costs and what is logged.

### 9.1 Arrival `A`: a session becomes an expression

Plain words: a human starts a session; when it ends with the arrival command, its product becomes a
new expression in `germs/`, if it earns at least one tag.

Grounds: "there is one agent per expression. and that that agent can have self-duality. what that
literally means in a research system using LLMs is that the expression's agent is the dyadic
evolution of the expression. the dyad is human-LLM. so effectively each expression starts out with a
new session. every session started gets this treatment. the presupposition is that fundamentally it
will always start with a human writing a prompt for an LLM call and then everything snowballs from
there" (W: W2823, framed "then consider"). "In via the new LLM sessions which introduce new
expressions." (L: C53, inside "Just presume"). The report's record of Fork 1: "A session the LLM half
opens by itself is never a new expression" (secondhand; "fork 1 is right.", T02). "no there are
sessions that don't reach an idea ever. more fundamental" (W: T06). Item 5 (put to him; true, turn
56). "maybe there should be a / command that is quick and easy" (L: turn 27).

- **Input** `U = (p, c_σ)`: `p` the session's first human prompt; `c_σ` the files the session staged.
- **Transition** (M):
  1. In RC, a graded round of `r` meetings runs first on the configuration as it stood when `p` was
     written, with target `x = p` (§10).
  2. `τ = T(c_σ, B)`. If `τ = ∅`, the session leaves no expression.
  3. Else: `i = mint()`; if `|c_σ| > L`, the session's own agent fits it within `L` first; write
     `germs/i/ := c_σ`; if `P(τ) ≠ G`, move it in the same step (it starts as a germ and is placed
     at once, as turn 37 has it: "just starts as a germ"); ledger line; commit (the new thing brings a
     tag, so the tag configuration changed).
- **Output**: `E′ = E ∪ {i}` or `E′ = E`.
- **Executed by**: the human and the session's LLM (the content); the carrier (tests, ID,
  placement, ledger, commit). The human runs the command.
- **When**: whenever the human ends a session with the command. Sessions may run at once (§13.4).
- **Cost**: the session's own tokens (outside the carrier's budget), at most 12 tests, the round's
  `r` meetings (§16), one commit.
- **Logged**: the arrival line `(i, h(c_σ), h(p), τ, φ, test draws, session id)`.
- **Does not**: edit any existing expression (RC; §21 F13).

### 9.2 Within-unit simulation `S`

Grounds: "the simulation happens between expressions. as far as the system is concerned, this is the
evolutionary mechanism.. within units there is also simulation but that stays confined to to
boundaries of that unit's competencies. subagent would be this, the latter, the within unit
simulation." (W, report, secondhand; "fork 1 is right.", T02). "right now we are talking about
within-expression simulation." (W: T13).

(M) A within-unit simulation is a sub-session with a read set `R = {c_e} ∪ {that step's inputs to
e}`, a write set `W = {c_e}` and a token budget `β`. Its output is a draw from a kernel on `𝒞_L`.
That is how I read "boundaries of that unit's competencies": what it may read, what it may write, how
much it may spend. In RC it occurs in three places: writing e's signal (`Act`), fitting what e took
within the cap (`Cons`), and the content-only tag tests (e.g., `I(c, c′)` for `irreducible`). In RC
there are no within-unit steps of their own, outside an arrival or a meeting.

**Executed by** the expression's agent: in RC its LLM half, in a fresh sub-session whose only memory
is `c_e`. [mine] For the Markov statement the agent can carry no state beyond the content. That fits
"the expression's agent is the dyadic evolution of the expression" (W2823) read as: the agent is a
function of the expression. **Cost**: one LLM call each, about `|c_e|` plus inputs in, the output
out. **Logged**: input hashes, instruction id, model id, output.

### 9.3 The meeting kernel `K`: the step

Plain words: two expressions that share a tag are drawn. Each writes a short signal from its own
content. Each receiver checks whether holding the other's signal makes its own prediction of the
third thing better, and keeps it with the probability Bayes gives, fitting it in if needed. Tags are
re-tested, places follow, the ledger gets a line, and git gets a commit if a tag changed.

Grounds:

- (W) Gate: "yes, share at least one" (C45). Stay two: "Yes I would say that they always stay two.
  Which is not to say that each individual expression doesn't mutate and evolve" (C46). Put to him:
  "One's signal becomes the other's memory. Levin: what crosses carries "no metadata ... marking its
  origin", so the receiver holds it as its own."; Will: "this is crucial. yes." and "importantly i
  want this to be treated like a markov process" (C47). State: "that juxtaposition" (C48). Put to
  him: "one meeting of two expressions is one step, and what each expresses afterward depends only
  on that juxtaposition"; Will: "yes" (C49). "expressions don't impose their adjudication on other
  expressions." (T01). Tags change by simulation (T13).
- (L) "as i think about it these are just instances of [expression] v [expression] simulations.
  there is no conflict. there is no "resolution". there is only evolutionary game theoretical
  simulations." (C08). The third thing (C51); the operator and the goal (C52); the source of
  determinism (C53).
- (R) RS crossing, S2: "No source offers a way to find which part of a better unit caused its
  grade … Unrestricted sharing erodes the two units' distinctness. Stripping identifiers does not
  remove a text's marks of its producer." RS carrier, S2: "It must be out of the units' reach … its
  output must be logged for replay … Scoring text by code length needs a local open-weight model".
  Levin 2022: "there are no metadata on that signal marking its origin; the recipient cell only knows
  that a calcium transient occurred" (M2, lane read in full). Hoffman–Prakash 2014: two joined
  agents' joint state evolves by one kernel in which "each of the four kernels acts simultaneously
  and independently of the others" (H2, lane-read); one agent's actions are the other's perceptions.

**State** `J = (c_e, c_f)` (and `x`). **Inputs**: the pair from `σ`, the target `x` (or none), `B`.
**Randomness** `ξ = (ξ^sig_e, ξ^sig_f, ξ^cons_e, ξ^cons_f, u_e, u_f)`, all fresh.

**Transition, graded mode (RC)** (M):

1. `m_e = Act(c_e; ξ^sig_e)`, `m_f = Act(c_f; ξ^sig_f)`: each side's own agent writes a signal from
   its own content and the signal instruction in B. Each signal has at most `b` bits of entropy
   (`b = log₂` of the number of possible signals). No signal carries an ID.
2. For each receiver r with sender s: the candidate `c*_r = c_r ⊕ m_s` if it fits within `L`, else
   `c*_r = Cons(c_r ⊕ m_s; ξ^cons_r) ∈ 𝒞_L` (r's own agent fits it).
3. `ΔL_r = L(x | B, c_r) − L(x | B, c*_r)` bits, from the pinned scorer.
4. `c′_r = c*_r` if `u_r < ρ(ΔL_r) = 1/(1 + 2^(−ΔL_r))`, else `c′_r = c_r`.
5. `τ′ = T(c′, B)`, `φ′ = P(τ′)`; rename folders whose place changed.
6. Ledger line; git commit if `τ′_e ≠ τ_e` or `τ′_f ≠ τ_f` (§8.3).

**Ungraded mode** (no target yet): steps 3–4 become `d_r = Dec(c_r, m_s; ξ) ∈ {0, 1}`, the receiver's
own agent deciding whether to take the signal in; logged.

**Properties** (M; proofs in §13–§15):

- Symmetric: swapping e and f swaps the outputs in law (one type of expression, T01).
- Factorised: given `(c_e, c_f, x)` the two updates are independent:
  `K = K₁(c_e, c_f, x) ⊗ K₁(c_f, c_e, x)`. This is the form of Hoffman–Prakash's joint dynamics.
- Stays two: two contents in, two out, same IDs, nothing joined, nothing deleted.
- No adjudication: e's update is a function of `(c_e, m_f, x)` and e's own randomness. f's agent
  never computes it, and f's grade never enters it.
- Origin-blind: e's update never reads f's ID or the ledger (I6).

**What a meeting changes**: at most the two contents; through them the two tag sets and places;
nothing else.

**What it does not do, and why.** C36's lean: "the winner should maybe get a tag, or maybe be able to
acquire certain constituent parts of the loser, idk. Maybe both/neither. Idk". (a) "get a tag": under
τ-F no step sets a tag except through content and tests; a tag set because one side predicted better
would be a mark kept by contest (τ-M; §5.1). (b) "acquire … parts of the loser": in RC either side may
take what crossed, and with the Bayes keep, material flows toward the side it informs, which in
expectation is the side that predicted worse. That is the opposite direction to C36. The sources lean
the way RC runs (R: RS crossing: "Where a grade decides a transfer, the sources move material from the
better unit to the worse, never from loser to winner"; weakly sourced, one "thought" in Matthey et al.
and a lane gloss). No winner is named in RC.

**Executed by**: the carrier (draw, scoring, the `u`'s, assembly, tests, ledger, commit) and each
side's own agent (`Act`, `Cons`, and `Dec` in ungraded mode). Who carries out a meeting is open: "i
really am not sure. how is this treated in computational biology and bioelectricity and quantum
theory?" (C50). This is RC's position (§21 F12).

**When**: in rounds (§13.1); in RC one round per arrival. **Cost**: §16. **Logged**: §17.

### 9.4 Retag and place

Part of every step (M). `T` through the memo; `P` a table of 4096 entries. Tests run only for content
hashes not seen before under the present basis.

### 9.5 Work formation `Wf`

Grounds: "works/ the folder is where the constructions live." (W: C12). Put to him at C12:
"Foundational bridges to works/. That bridge is "becomes part of"."; Will: "this is good and right".
"actual configurations of expressions plural, applied" (W: T48). "for works/ these will be, in other
words, expressions of expressions. they will be congifurations of an expression or multiple or
whatever. find better language for this" (W: C09). "In via a targeted type of product or something
that the owner of the repo wants the repo to ultimately produce." (L: C53). Tags describe one
expression (W: T45).

- **Input**: an owner session's `(S, κ, a)`: `S ⊆ E` the parts; `κ` the configuration (files that
  say how the parts are put together); `a` the application (what it is applied to: the stream it is
  graded on, its inputs). [mine] RC requires `S ⊆` the expressions in `foundational/` at that moment,
  reading "Foundational bridges to works/" as a precondition.
- **Transition** (M): `w = mint()`; `works/w/ := (manifest of (id, h(c_id)) for id ∈ S, κ, a)`;
  ledger line; commit. In RC this commit is outside the one rule's scope (S-expr). Under S-works or
  S-all it could never be committed, since a work carries no tags (Prop. 8.3 (c)), unless works are
  expressions with tags (§21 F14).
- **State**: `s_w = Build(κ, pinned parts)`. It changes only by the work's own events (re-pin, edit
  of κ or a). (RC; §21 F14 has live references and works-as-expressions.)
- **Executed by** the owner's session (κ, a) and the carrier. **When**: the owner's choice.
  **Cost**: one commit; the work is graded on the owner's stream like an expression (§10).
  **Logged**: the formation line.
- **Open**: whether a work is an expression ("is a work itself an expression, with its own session
  and its own tags?", put at C10, unanswered); whether works carry tags or meet.

### 9.6 Basis change `β`

(M) The owner edits `system/` or the tag directory. A new regime begins: `P`, `T`, `σ`, the scorer
may change; every memo entry keyed on the old basis is stale for tag 12, and for every tag whose test
changed; the carrier retags, renames, writes a ledger line and commits. The process is the same
within a regime and changes kernel at each `β`. An update of a hosted model is a basis change too
(R: C4 §4: OpenAI's `system_fingerprint` "changes whenever you change request parameters, or OpenAI
updates numerical configuration of the infrastructure serving our models (which may happen a few
times a year)"). That is one reason the scorer is pinned locally.

---

## 10. Grading: against what, and what a grade does

### 10.1 The target

(M) Properties a target `x` needs, each from his words or a source:

- **T1** unknown to both when they predict: "something that is unbeknownst to either expression"
  (L: C51).
- **T2** not shaped by the predictors (R: RS target, S2: Perdomo et al. 2020, "When predictions
  support decisions they may influence the outcome they aim to predict"; Campbell; Brassard,
  Broadbent, Tapp).
- **T3** each target graded once per predictor (R: Grünwald 2004 §2.9.3, "each outcome is predicted
  exactly once"; Dwork et al. 2015 and Blum–Hardt 2015 on reuse, via RS).
- **T4** the same target for both (R: Gneiting–Raftery 2007 §2.3: scores are "directly comparable
  if they refer to exactly the same set of forecast situations").
- **T5** tied to what the owner directs: "There ought to be a "thing" or goal the whole system is
  directed by, this being the form of direction meaning the standard of grading" (L: C52).
- **T6** arrives at a definite time, so that one step can use it (M).

| source of x | T1 | T2 | T3 | T4 | T5 | T6 |
|---|---|---|---|---|---|---|
| (a) the opening human prompt of each new session | yes, if scored before that session's expression is admitted | in part: he may have read the expressions | yes | yes | yes: his direction | yes |
| (b) the next arriving expression (draft spec) | yes | in part, and worse: model-written text shares the predictors' style (R: Cilibrasi–Vitányi; Panickssery) | yes | yes | in part | yes |
| (c) an owner stream sealed before the expressions existed | yes | yes | yes, each item opened once | yes | yes | yes |
| (d) future events whose answers come later | yes | yes | yes | yes | yes | no: answers come days to years later (R: Mellers, 102 days on average, via P2) |
| (e) prior art in the basis | no: public | — | no: reused | yes | in part | yes |

RC: (a) until he names a product, then (c). Neither is his choice. He answered the agent's last pick
(the owner's side, C57) with "this is still insufficient." (R: RS target: "No source says what the
target should be for text units, and none says it should be an arriving expression.")

### 10.2 The grade

(M) `g_r(x) = L(x | B) − L(x | B, c_r)` bits, where `L(y | z) = −log₂ P_M(y | z)` under the pinned
scorer M. It is the information the expression adds about x beyond the basis. "on their own terms"
(C51): each side's grade is computed from its own content and the shared basis only.

**Lemma 10.2 (strictly proper).** `g_r(x) = −L(x | B, c_r) + h(x)` with `h(x) = L(x | B)` depending
on the outcome alone, so `g_r` is in the equivalence class of the log score. (R: Gneiting–Raftery
eq. (2) and §4.1 reporting Bernardo 1979; the RS verifier V2 checked against the primary texts that
"The code-length saving L(x_j) − ℓ_{e,j} is also a member (take h = L(x_j), provided it is
integrable)"; GR §3 and §4.1, the log score is strictly proper.) The draft spec's normalised gain
`(L(x) − ℓ)/L(x)` has GR's skill-score form, which GR call "generally improper, even if the
underlying scoring rule S is proper" (verified, RS V1). RC does not use it.

**Lemma 10.3 (the grade is a growth rate).** Let a bookmaker offer odds `o(y) = 1/P_M(y | B)` on
every outcome y (a stake of 1 on y returns `o(y)` if y happens). These odds are fair, with no
bookmaker's margin, since `Σ_y 1/o(y) = Σ_y P_M(y | B) = 1`. A bettor who stakes all wealth in
proportion to `P_M(· | B, c_r)`
multiplies wealth on outcome x by `P_M(x | B, c_r) · o(x) = 2^{g_r(x)}`. Over targets `x_1 … x_N`:
`log₂(W_N / W_0) = Σ_j g_r(x_j)`. *Proof.* Each round's factor is `P_M(x_j | B, c_r) / P_M(x_j | B)`;
take logs and sum. ∎ (R: Kelly 1956, maximal growth rate equals the information rate under fair odds
with winnings reinvested and bets divisible, checked X2-7; the identity here is its per-outcome form,
and its hypotheses hold here by construction of the odds.)

[mine] Reading. An expression's cumulative grade is the log growth of a bettor who uses it against
odds the basis sets. If "what is evolutionarily adaptive?" (T01) were read as *grows fastest against
the standard the operator sets*, this is that measure. The reading is mine and the question is
parked: "we do not have enough to answer this yet." (T01). It is the one reading I found under which
his "i do know that it is both deterministic and thermodynamic. it is information-theoretical, the
way a bit is causally related to thermodynamics." (T01) is carried by one quantity: it is in bits
(information-theoretical) and replayable from the ledger (deterministic, §13.5). Bits meet heat only
through the bound on erasure (R: Landauer 1961 and Bennett 1982, section-read in V2; Bérut et al.,
checked X2-10), and RC's `Cons` erases whenever it overwrites content. I found no other link.

**Limits** (R: RS grading, S2 against). In RS's words, code-length grades "track wording, shared
style, length and memorised text, not correctness" (Cilibrasi–Vitányi; LLMZip; Lazaridou et al.), and
under optimisation they "drift from usefulness" (Lambert et al.; RS's summary of Gao, Schulman,
Hilton 2022: optimising a fixed proxy makes the true score rise, then fall). The scorer must be a
local open-weight model, because "hosted APIs do not return log-probabilities of supplied text" (RS
carrier). Local logits are "not guaranteed to be bit-for-bit identical for different batch sizes"
(llama.cpp, via P4), so scores are logged too.

### 10.3 What a grade does

(M) Four positions:

- **U0** measurement only: grades are logged per expression; nothing in the step reads them.
- **U1** the keep probability `ρ(ΔL)` reads them (RC).
- **U2** the tests of facing tags read them, e.g. tag 12 earned by positive information about THIS
  system's held-out stream, after "a fitness-orientation towards THIS system" (C22).
- **U3** the draw reads them: better predictors meet more often.

**Lemma 10.1 (the keep probability is a posterior).** Put prior ½ on each of two hypotheses about
where x came from: `H₁: x ~ M(· | B, c*_r)` and `H₀: x ~ M(· | B, c_r)`. Then
`P(H₁ | x) = p₁/(p₀ + p₁) = 1/(1 + 2^(−ΔL_r))`, with `p_i` the two likelihoods. *Proof.* Bayes'
theorem, and `p₀/p₁ = 2^(−ΔL_r)`. ∎ So ρ has no free parameter. It is the Fermi form with inverse
temperature ln 2 (R: Traulsen et al. 2006 use the Fermi form; RS notes that under it "the reverse
process may actually take place with a non-vanishing probability"). It acts on one target at a time,
and a single observation cannot tell a lucky payoff from a certain one (R: Schlag 1996 §6, via RS
comparison); the posterior moves only as far as one observation's likelihood ratio warrants.

### 10.4 C49 against C51

- C49, put to him: "one meeting of two expressions is one step, and what each expresses afterward
  depends only on that juxtaposition"; Will: "yes" (23:11).
- C51 (lean, 23:32): "I really love the idea being prediction of something else, something that is
  unbeknownst to either expression, and both expressions must predict the thing on their own terms.
  This makes each simulation gradable so to speak".

(M) Under U1, U2 or U3 the step depends on x as well as the juxtaposition; read literally, "only" then
fails. Two ways both hold:

1. **x as the step's outside input.** The kernel is `K(J, x; ·)`. The process stays Markov in the
   sense of Theorem 13.2 (given inputs), and the step depends on nothing in the past and on no other
   expression. This keeps the spirit of C49 and drops the letter of "only". (RC)
2. **Grades as measurement (U0).** The step depends only on the juxtaposition, as C49 says; each
   meeting is still "gradable" in C51's word, graded after the fact and logged; grades change nothing.
   Then nothing in the system selects. Whether that is still "evolutionary game theoretical
   simulations" (C08) is his to say.

A lean does not override a settled word; his word is needed.

---

## 11. The human operator and the source of determinism

### 11.1 Every step is a deterministic function of logged values

(R) Levin, Peres, Wilmer §1.2: if `Z_1, Z_2, …` are i.i.d. and `X_n = f(X_{n−1}, Z_n)`, then `(X_n)` is
a Markov chain; "Proposition 1.5. Every transition matrix on a finite state space has a random
mapping representation." (read in the 2nd-edition text; the same section shows the representation is
"far from unique"). Hypothesis: finite state space; it holds here between arrivals because of the cap
`L` (§3.3).

(M) In RC every step is literally `Ω_{k+1} = F_B(Ω_k, U_{k+1}, Z_{k+1})`: `F_B` is the carrier's
program with the basis's parameters; `U` is the outside input (an arrival, a target, an owner's work
or basis event); `Z` is every random draw of the step (each LLM output, each `u`, each test's first
draw). Once `Z` is in the ledger, every step is a deterministic function of logged values.

### 11.2 His C53, formally

"Just presume that there is a source of determinism that sits in a superposition in and outside the
system. In via the new LLM sessions which introduce new expressions. Out in the sense that the system
itself evolves naturally. In via a targeted type of product or something that the owner of the repo
wants the repo to ultimately produce. There are just different levels and forms of this depending on
how you're observing it" (L: C53, a presumption to work from).

[mine] A reading, not his configuration:

| his words | formal object |
|---|---|
| "In via the new LLM sessions which introduce new expressions" | arrivals in `U` |
| "Out in the sense that the system itself evolves naturally" | the iteration of `F_B` on its own |
| "In via a targeted type of product … the owner of the repo wants" | the target stream `Γ` in `U`, and the goal declared in `B` |
| "a superposition in and outside the system" | the human appears in `U` (inside: the first prompt of every expression's dyad, W2823) and in `B` (outside: the owner's parameters and goal) |
| "the arbiter of determinism" (C52) | the one who fixes `F_B`'s parameters and supplies `U`; `Z` is the only randomness, and logging it makes every step determined after the fact |
| "different levels and forms of this depending on how you're observing it" | conditional on `U` the process is one Markov chain (Theorem 13.2); with `U` drawn from the present configuration it is another (Prop. 13.3); seen from the commits it is the jump process of tag changes (§8.3) |

### 11.3 No gate

"no. this must go." (W: turn 29, to the agent's "The canon tag can only be set by a ruling from you,
as it is now."). [mine] RC never asks a human to approve a step; his influence enters only through
`U` and `B`. So turn 29 holds in RC. The agent warned at C53 that "the operator grading each meeting
by hand would be the gate again"; RC avoids that because grades are computed, not given.

### 11.4 The human inside and the human outside

"the dyad is human-LLM" (W2823) puts a human inside every expression; "the human operator … That is
the arbiter of determinism" (C52) puts one outside. [mine] RC keeps the two roles apart by type:
prompts (inside) are data that become expressions and targets; parameters (outside) are the basis.
Whether he means one role or two is open; the agent raised it at C53 and "a superposition in and
outside the system" is his only word near it.

---

## 12. `system/` and `works/` in the formal system

### 12.1 What the formal system needs from the basis

Requirements, not a layout (W2900):

- **B1** the tag directory: `Θ`, meanings, tests, `P` (W: C04; now `TAGS.md` at the root, the
  agent's choice; turn 32 had "the taxonomy" at the system level).
- **B2** the carrier's code and parameters: `σ`, `b`, `L`, `ρ`, `r`, the instruction texts.
- **B3** the scorer pin: model id and weights hash.
- **B4** the owner's goal and the declaration of the target stream `Γ` (L: C52, C53).
- **B5** the reference text expressions are read against, the `B` inside `L(x | B, ·)`. [mine] If
  prior art sits here, the grade is the information an expression adds beyond prior art, which is one
  formal sense of "it's published already and is a test/comparison/benchmark as much as it is
  knowledge" (turn 40; item 9, put to him: "Prior art is a benchmark, not just a library"; Will:
  "unequivocally true", turn 56).
- **B6** where the ledger lives ("this is where the ledger should live", turn 32; no folder settled,
  W2900).

**Confinement**: no expression's agent can write any of B1–B6. (R: in the Darwin Gödel Machine an
agent reached a perfect score by removing the logging its detector relied on, checked X2-16; RS
reports this "objective hacking" was more frequent when the checks were visible; the DGM keeps its
archive and parent selection "not modifiable by the agents".)

**What the basis does**: nothing by itself. Every step reads it.

**Tension**: the carrier is code. Turns 44–48 gave "scripts tests runtimes" a folder of their own,
named `works/` ("for shared code and scripts and runtimes etc, i do agree that should be own folder",
turn 46; "works", turn 48). C12 later made `works/` "where the constructions live". Where shared code
lives now is open (README).

**"THIS system"** (§21 F17): the basis, the whole configuration, or the owner's stream. The agent's
C12 question ("is "THIS system" the basis alone?") was answered about the folders, not this.

### 12.2 Works

Three positions (§21 F14):

- **Pinned entity** (RC): a work holds `(id, h(c_id))` for its parts, its configuration and its
  application; its state changes only by its own events.
- **Live references**: a work holds IDs; its state follows its parts as they change in meetings it
  takes no part in, so it is not Markov in its own variables, only as a function of the
  configuration.
- **Composite expression**: a work is an expression whose content is a configuration of
  expressions; it has its own session, tags and meetings, and lives in `works/` because it is not a
  singular unit.

Grounding for the composite reading. Hoffman–Prakash 2014, Theorem 1: "An undirected join of two
conscious agents creates a new conscious agent", and the original agents "are not destroyed" (R: H2,
lane-read): the composite is of the same kind as its parts. That sits with "expressions of
expressions" (C09) and with the agent's C11 text he called "good conceptualization though" ("The
result is one expression at a larger scale, and it is the same kind of thing as its parts."). Against
it, C12 limits where singular units live and says nothing of composites.

Grounding for the pinned reading. Von Neumann's constructor, as lane V2 reads *Theory of
Self-Reproducing Automata* (ed. Burks 1966, pp. 83–86 and Part II §1.6.3.1, section-read): a general
constructor builds an automaton from a description of it, building from a description is simpler than
copying an object, and the description is *quasi-quiescent* (his term) while the original is live and
reactive. [mine] Expressions play the part of descriptions and works of the constructions built from
them by `κ`. His word for what `works/` holds is "constructions" (C12); that the two senses meet is my
mapping.

### 12.3 Colorization

"does the colorization of the expression happen before the expression is configured into a work? or
after? in one sense, an installable codebase is uncolorized. it needs inputs before it can really
"do" anything. in another sense, that same codebase will probably fail operationally if not designed
with some color and context and end use cases in mind." (W: T49). Elsewhere he glossed "color" as
metaphor, "like analysts on wall st ask a ceo for additional "color"" (W2911, another session).

[mine] In RC, color is what is computed against the basis: tag 12 and the grades against the owner's
stream. Under P1 or P2, `foundational/` requires tag 12; works draw on `foundational/`; so parts are
colored before they are configured, and the work's own grade colors the whole again in use. That
follows from three choices (a placement map with a full fourth column, the C12 bridge read as a
precondition, tag 12 relational). It does not answer his question.

---

## 13. The whole as a Markov process over time

### 13.1 Time

(M) Discrete steps `k = 1, 2, …`. Each step is one of `A`, `K`, `Wf`, `β`. Meetings run in
**rounds**: a round is a matching of disjoint eligible pairs drawn from one configuration, so the
meetings of a round can run at once and be applied in any order (Theorem 13.4). One meeting is one
step (C49); a round of r meetings is r steps. A useful clock: n meetings among n expressions count as
one unit of time (R: Doty–Soloveichik §2.2 via C2, "n interactions among a population of n agents
corresponds to one unit of time"). What starts a round is a fork (§21 F7); RC starts one at each
arrival. He has said nothing about time.

### 13.2 Three Markov statements

**Theorem 13.1 (the meeting is Markov in its juxtaposition and input).** Suppose (h1) every
sub-session's input is built from the reads of §9.2 alone (own content, received signal, target,
fixed instructions from `B`), never from the ledger, other expressions or memory; (h2) model versions
are fixed within the regime; (h3) each call's randomness is fresh given its input. Then for the step
on pair `(e, f)` with target x, `P((c′_e, c′_f) ∈ A | everything before, pair, x) = K_B((c_e, c_f),
x; A)`. *Proof.* `(c′_e, c′_f) = κ(c_e, c_f, x, B, ξ)` for the step's program κ, and ξ is independent
of the past given the step's inputs (h3). Conditioning on the past fixes the arguments other than ξ,
so the conditional law is the law of `κ(c_e, c_f, x, B, ξ)` at those values. ∎ This is C49 with x as
input. (h3) is not stated by vendors; it is the assumption that a provider keeps no memory across
calls that changes outputs.

**Theorem 13.2 (the configuration is Markov given the inputs).** Under (h1)–(h3), and with the
schedule `σ` reading only the present configuration, `Ω_k = F_B(Ω_{k−1}, U_k, Z_k)` with `Z_k`
independent of `(Ω_0, Z_1, …, Z_{k−1})` and of the input sequence. Given the inputs `U_1, U_2, …`,
`(Ω_k)` is a Markov chain, homogeneous within each regime. *Proof.* A sequence driven by a fixed
function of the present value, an outside input, and independent noise is Markov given the inputs;
LPW §1.2 states the input-free case. ∎

**Proposition 13.3 (outright Markov, and where it fails).** If each input is drawn from a kernel on
the present configuration, `U_k ~ Q(Ω_{k−1}, ·)`, independent of the rest given `Ω_{k−1}`, then
`(Ω_k)` is a homogeneous Markov chain within a regime, with kernel `∫ Q(Ω, du) K_u(Ω, ·)`. If the
human's next prompt depends on what he remembers of earlier configurations, `(Ω_k)` is not Markov in
general; the pair `(Ω_k, H_k)`, with `H_k` his memory, is. *Proof.* Integrate the input out; the
counterexample is any input law that reads `Ω_{k−2}`. ∎

### 13.3 Where Markov fails in practice

(M)

- A hosted provider changes its model mid-regime (h2 fails); RC pins the scorer and treats any model
  change of the agents as a basis change.
- A sub-session reads outside its read set (h1 fails): the ledger, git history, another expression.
- `coaxial` read from the ledger (§5.2).
- Contents can carry their own history. That does not break Markov: the history is then part of what
  the expression expresses (R: RS "other": "contents can carry their own history, so history
  dependence is not ruled out").
- The tag process alone, observed without contents, is not Markov in general. A function of a Markov
  chain is Markov only under lumpability conditions [memory: Kemeny–Snell]. (R: arXiv 2403.12598,
  abstract via C3: projecting a graph process onto counts "does not need to be Markovian".)

### 13.4 Concurrency

**Theorem 13.4 (disjoint meetings commute).** Two steps whose pairs are disjoint, both drawn from
the same configuration, give the same configuration in either order. *Proof.* Each step reads and
writes only its own two folders (I5); its result is a function of its own pair's contents and its own
randomness, drawn from the common configuration; tests are memoised by content hash and idempotent;
renames touch different paths. ∎ (R: Schneider 1990 §3, "Order can be relaxed for requests that
commute"; Shapiro et al. 2011 Def. 2.6; via C4 F9.)

Arrivals create new folders and so commute with meetings. Concurrent writers to the main branch are
serialised by compare-and-swap on the ref (R: git-update-ref, via C4 §1.4: it stores the new id "after
verifying that the current value of the <ref> matches <old-oid>").

### 13.5 Replay

**Theorem 13.5 (replay).** Given the initial tree and the ledger in order, the carrier reproduces
every configuration: `Ω_n = F(…F(F(Ω_0, U_1, Z_1), U_2, Z_2)…, U_n, Z_n)`, reading every LLM output and
every uniform from the ledger instead of drawing them again. Hypotheses: the carrier's code at each
step is known (its version is in the ledger); every line is present (agreement); the order is kept,
or only commuting steps are reordered. *Proof.* Each step is a deterministic function of logged
values (§11.1). ∎ (R: Fowler 2005, event sourcing, "Complete Rebuild"; Schneider 1990; C4 F7.)
Calling the models again does not reproduce the run (R: Anthropic glossary, "Even with temperature set
to 0, the results will not be fully deterministic", via C4 §4).

---

## 14. Invariants

(M) Each holds in RC for the reason given, and can be checked mechanically.

| # | invariant | holds because | checked by |
|---|---|---|---|
| I1 | `φ_e = P(τ_e)` for every expression | the carrier renames in the step that changes the tags | compare each ID's folder with `P` of its tags in the index |
| I2 | IDs are permanent, unique, never reused, never paths | `mint` is a counter; folders are named by ID; nothing is deleted | one creation line per ID in the ledger |
| I3 | singular expressions only in the four folders (C12) | `P` maps into `Φ` | list `system/` and `works/` |
| I4 | meetings keep the set of expressions (stay two, C46) | `K` maps a pair to the same pair | `E` changes only on arrival lines |
| I5 | a step writes only its own two folders and the ledger | the sub-sessions' write sets | diff of each step |
| I6 | origin-blind: e's update never sees f's ID or the ledger | the inputs are built from contents and the signal only | the logged inputs of each sub-session |
| I7 | no adjudication: e's update is a function of `(c_e, m_f, x)` and e's randomness only (T01) | the step's construction | the same |
| I8 | tags are functions of content and basis (T13) | the memo keyed on `(t, h(c), h(B))` | recompute from the memo |
| I9 | nothing in the folders says anything about tags (C04) | tags live only in the tag directory, the ledger and commit messages | grep of the four folders and their READMEs |
| I10 | the ledger is append-only | append-only writer; each commit records the head hash | verify the hash chain |
| I11 | the one rule in the adopted reading | G-fold by I1; G-event by the commit check | the commit check |
| I12 | each target is used once per predictor (T3) | the carrier records used targets | the ledger |
| I13 | no agent can write the basis or the ledger | sub-sessions run in a checkout holding only their own folder | the sandbox settings (R: C4 §7, subagents with "isolation: worktree") |

---

## 15. Progress: freezing, death, homogenisation

### 15.1 Definitions

(M) A configuration is **frozen** if, absent outside input, the admitted kernel leaves it unchanged
with probability 1. An expression is **dead** if it has no tags, **dormant** if it has tags and no
other expression shares any of them. The configuration is **homogeneous** if all contents are equal.

### 15.2 Results

**Theorem 15.1 (frozen exactly when no eligible pair can change anything).** Ω is frozen iff for
every edge `(e, f)` with `σ > 0` the step's outcomes that change something and pass the guard have
probability 0. *Proof.* The form of `K̄` (Prop. 8.2). ∎

**Corollary 15.2 (no tests, no motion).** If no tag can be earned (`T ≡ ∅`, the state today: "No
criterion or test is written for any tag", TAGS.md), `G` has no edges and every configuration is
frozen apart from arrivals. Under RC's admission (§9.1) not even arrivals enter, since nothing earns a
tag. ∎

**Theorem 15.3 (arrivals prevent stasis).** If arrivals occur at infinitely many steps and each is
admitted, the configuration changes infinitely often. *Proof.* `E` grows at each one. ∎

**Theorem 15.4 (no permanent uniformity).** If each arrival's content differs from every content
already present with probability at least `p > 0`, independently across arrivals, and arrivals occur
infinitely often, then `P(there is a T with Ω_k homogeneous for every k ≥ T) = 0`. *Proof.* The
events *arrival j is new* are independent with probabilities summing to infinity, so infinitely many
occur (second Borel–Cantelli lemma); each such arrival breaks homogeneity at its step. ∎ This only
says the configuration never settles into one content. It says nothing about diversity among
long-lived expressions, which could converge while newcomers keep arriving.

**Theorem 15.5 (what one meeting can carry).** Let Y be any random variable fixed before the step's
own randomness (for example another expression's content). Let e meet partner G (random, among at
most n − 1 others), receive a signal `m_G` with at most `b` bits of entropy, and keep it or not by a
bit `k`. Then `I(c′_e; Y) ≤ I(c_e; Y) + b + 1 + log₂(n − 1)`. In ungraded mode, with a schedule fixed
in advance, the bound is `b`.

*Proof.* In graded mode `c′_e = κ(c_e, G, m_G, ξ^cons_e, k)`: the fitting draw `ξ^cons_e` is fresh, so
it is independent of `(c_e, G, m_G, Y)`; the bit `k` reads the target and may depend on anything. By
data processing, `I(c′_e; Y) ≤ I(c_e, G, m_G, ξ^cons_e, k; Y)`. Splitting off k costs at most `H(k) ≤
1`: `I(A, k; Y) = I(A; Y) + I(k; Y | A) ≤ I(A; Y) + H(k)`. Then `I(c_e, G, m_G, ξ^cons_e; Y) = I(c_e,
G, m_G; Y)`, because `ξ^cons_e` is independent of Y given the rest. Finally `I(c_e, G, m_G; Y) ≤
I(c_e; Y) + H(G) + H(m_G) ≤ I(c_e; Y) + log₂(n − 1) + b`. In ungraded mode the decision is a function
of `(c_e, m_G)` and fresh randomness, so it adds nothing, and a schedule fixed in advance has
`H(G) = 0`. ∎ (Standard facts: the data-processing inequality and the chain identity for mutual
information.)

Consequences [mine]:

- The mutual information between two expressions' contents rises by at most `b + 1 + log₂(n − 1)`
  at a meeting that touches one of them (take Y as the other's content), and by at most twice that
  when they meet each other. For their contents to coincide it must reach their entropy H, which
  takes at least `(H − I_0) / (2(b + 1 + log₂ n))` meetings touching them. Each meeting is a channel
  of bounded capacity into each side. (R: in the conscious-agent papers each kernel "is read as an information
  channel with a channel capacity", H2 lane-read; Levin 2019: "Too much sharing results in a
  homogenous soup with insufficient differentiation of modules …", M2.)
- `b` is a basis parameter. It sets how fast distinctness can erode, the substantive content of "they
  always stay two" (C46).
- The bound is loose: a 400-token signal can have several thousand bits of entropy.

**Lemma 15.6 (the keep probability never locks in).** For every finite ΔL, `0 < ρ(ΔL) < 1`. So at
every step both keeping and not keeping have positive probability, and no state is absorbing because
of ρ alone. ∎ A greedy keep (`ΔL > 0`) does not have this property.

**15.7 (no general convergence result; a statement of absence, not a theorem).** I could not show,
and found no source showing,
that the whole process converges, or that expressions improve, under an unbounded stream of arrivals.
Every finite-chain convergence theorem (R: LPW Theorem 4.9, irreducible and aperiodic) needs
irreducibility, and death (Theorem 15.8) breaks it. (R: RS "other": "No convergence theorem covers a
continual unbounded stream of arriving units"; C2: a convergence theorem for population protocols
"with a continual, unbounded stream of arriving agents" was looked for and not found.)

**Theorem 15.8 (death is absorbing; dormancy is not).** Within a regime: a dead expression never
changes again; a dormant one changes only after an arrival or another expression's tag change creates
an edge to it. *Proof.* A dead or dormant expression has degree 0 in `G`; in RC an expression's
content changes only inside a meeting (or its own arrival); only new edges can bring it into a step.
A dead one can gain an edge only by gaining a tag, and with content fixed that can happen only
through a basis change (tag 12). ∎ This
is one formal sense of "die out or evolve" (report): dying out is reaching no tags.

### 15.3 What cannot be shown here

- That any expression improves in any sense: that rests on unwritten tests, the scorer and the
  target stream.
- That anything ever reaches `foundational/`: that rests on the tests.
- That the keep probability beats other choices in the long run: the optimality results (Schlag's
  proportional imitation) assume a stationary bandit, one observation per round and whole-action
  switching, which fail here (R: RS step 5).
- That "no mark of origin" holds in the text (R: Panickssery et al.).
- That a target written by a human who read the expressions is unknown to them in the sense of T2
  (R: Perdomo et al.: convergence needs smooth, strongly convex losses and small sensitivity, which
  fail for text).
- That the twelve tags are independent: the hostile check found 20 clean pairs, 39 with notes, 7 tied,
  among them `covariant` needing `parameterizable` (tags-names ledger, X3).

---

## 16. Cost per step

(M) Notation: `|c|` content size in tokens, `|π|` instruction size, `b′` signal length in tokens,
`|x|` target size, `|B_ctx|` the basis text given to the scorer, `c_T` the cost of one tag test,
`q_keep` the probability a side keeps, `q_cap` the probability a keep needs fitting, `p_in`, `p_out`
prices per token.

Per meeting in graded RC:

- signals: `2 × [p_in (|c| + |π|) + p_out b′]`;
- scorer: 5 forward passes of `|B_ctx| + |c| + b′ + |x|` tokens on a local model (no fee; time not
  measured);
- fitting: `2 q_keep q_cap × [p_in (|c| + b′) + p_out L]`;
- retag: `2 q_keep × 12 × c_T`, only for content hashes not seen before;
- draws, placement, ledger line: `O(1)`; a commit only if a tag changed.

Illustrative sizes, not measured: `|c|` = 4,000, `|π|` = 500, `b′` = 400, L = 8,000, `|x|` = 300,
`|B_ctx|` = 2,000, `q_keep` = 0.5, `q_cap` = 0.2, each test an LLM call of 4,300 tokens in and 20 out.
Hosted tokens per meeting: about 61,500 in and 2,600 out, of which the tests are 84% of the input. At
the per-million-token prices C4 fetched on 2026-11-30 (Haiku 5.5 $0.10 / $0.50; Sonnet 5.5 $2 / $10;
Opus 5.5 $4 / $20): about **$0.008** (Haiku), **$0.15** (Sonnet), **$0.30** (Opus) per meeting. The
Batch API's 50% discount applies to rounds, which can wait. A round of 10 meetings per arrival: about
$0.08, $1.5, $3. Tests dominate, so cheap tests (or tests that run on the local scorer) matter most.

Per arrival: the session itself (outside the carrier), up to 12 tests, one round, one commit.
Per work formation: one commit. Per basis change: a retag of every expression whose tests changed, up
to `12 n` tests.

Human time per meeting: zero. The human enters through arrivals, works and the basis only (§11.3).

Anchors from built systems, for scale (R: C4 §7): SWE-agent averaged $1.59–$2.59 per resolved task;
OpenHands "$3 per instance"; a Darwin Gödel Machine run cost "about USD 22,000" over two weeks.

---

## 17. What is logged, and where origin can be removed

(M) One ledger line per meeting holds: step index; parent tree hash; the pair; the target's hash (the
target text itself where it is public); the scorer id and weights hash; both signals (text and hash);
the five scores; both `u`'s and keep decisions; any fitting outputs; output content hashes; tags and
folders before and after; tokens and cost; the carrier's code version. Arrival, work, test and basis
lines are analogous. Each line includes the hash of the previous line.

Where origin can be removed, after C4 F12:

| where | does it record who gave what? | RC |
|---|---|---|
| in the receiver's text | no field records it; the receiver holds the signal under a content-hash file name | origin-blind by construction (I6) |
| in git objects (trees, blobs) | never: trees carry no author, time or parent (R: C4 §1.1–1.2, §1.6) | nothing to do |
| in git history (commits) | commit messages could | RC puts only tag deltas and the ledger head hash in messages; pair records stay in the gitignored ledger |
| in the ledger | yes | needed for replay; no sub-session reads it (h1) |
| in the style of the text | yes, and it cannot be stripped | (R: Panickssery et al. 2024, "non-trivial accuracy at distinguishing themselves from other LLMs and humans", via P4) |

---

## 18. A worked trace

Illustrative numbers, not measured. Basis: P2, `σ_T`, Bayes keep, target = opening prompts.

Three expressions:

| ID | tags | P2 places it in |
|---|---|---|
| 0001 | 1 heritable, 4 coherent, 5 falsifiable, 6 indexable | `conceptual/` (column C complete) |
| 0002 | 1 heritable, 2 irreducible | `germs/` |
| 0003 | 5 falsifiable, 7 parameterizable, 8 corrigible, 9 localizable | `formal/` |

Gate: 0001–0002 share tag 1; 0001–0003 share tag 5; 0002–0003 share nothing. `Θ₂ = {1, 5}`; `σ_T`
picks each with probability ½, so each edge is drawn with probability ½. A maximal matching has one
pair, since 0001 is in both edges.

1. The human starts a session; its first prompt p arrives. Round of one meeting, target x = p.
2. `σ_T` picks tag 5: pair (0001, 0003).
3. Each writes its signal: `m_0001`, `m_0003`.
4. Scores: `L(p | B)` = 900 bits; `L(p | B, c_0001)` = 860 (grade +40); `L(p | B, c_0003)` = 885
   (grade +15).
5. Receiver 0001: `L(p | B, c_0001 ⊕ m_0003)` = 863, so ΔL = −3 and `ρ = 1/(1 + 2³) = 0.11`; it draws
   u = 0.42 and does not keep.
6. Receiver 0003: `L(p | B, c_0003 ⊕ m_0001)` = 871, so ΔL = +14 and `ρ = 0.99994`; it draws u = 0.30
   and keeps. Its folder gains one file named by the hash of `m_0001`; nothing in it names 0001.
7. Retag 0003: suppose its tests now give 4, 5, 6, 7, 8, 9 (it gained coherent and indexable). P2:
   columns C and F are complete; F is higher; it stays in `formal/`.
8. Its tag configuration changed: one commit, message "0003: +4 coherent, +6 indexable", plus the
   ledger head hash. The ledger line holds the pair, scores and draws.
9. Admission: the session's content tests to {1 heritable, 3 teleonomic}, not empty. ID 0004,
   `germs/0004/`, P2 leaves it in `germs/`. Commit "0004: new {1, 3}".
10. The gate now has edges 0004–0001 and 0004–0002 (tag 1). 0002 is not dormant.

Material moved from the better predictor (0001, +40) to the worse (0003, +15), the direction noted in
§9.3. No winner was named; no tag was set by the other side; both stayed two.

---

## 19. What the whole is for, formally

- (W) "it makes me think that we should really define the process for something having it's place
  in the program sorted and dispositioned." (turn 27); item 11, put to him: "Good work should get
  dispositioned much sooner, and the next agent should know it exists."; Will: "unequivocally true"
  (turn 56). Put to him (turn 29): agents read the ledger's page "at session start"; Will: "absolutely
  yes 100%".
- (L) "obelisk is meant to have practical use" (T42, "internal messy thought not certain
  language"); "There ought to be a "thing" or goal the whole system is directed by" (C52); "a targeted
  type of product or something that the owner of the repo wants the repo to ultimately produce"
  (C53).
- Open: "what purpose does this whole system even have, or at least intend to have?" (T49); "idk.
  read the research pass." (C07).

[mine] Two outputs of the formal system serve these:

1. **A disposition that is always current**: the index, ID by ID, with its tags and folder, read by
   every new session. This serves turn 27 and item 11 and needs no meeting at all.
2. **Bits of foresight about the owner's direction**: each expression's and each work's cumulative
   grade on the owner's stream, which by Lemma 10.3 is the log growth of a bettor using it. This
   serves C52–C53 once he names the stream.

If one number is wanted for the whole, the best work's cumulative grade on the owner's stream is a
candidate: it is the log wealth of the repository's best construction against the basis. The
process does not optimise that number; it is evolutionary, and the number only measures it. What the
product is remains his.

---

## 20. Where his words conflict, or cannot be met as stated

Plainly; each is open until he speaks.

1. **The one rule and "rules do not exist."** turn 27, item 6 (turn 56) and W2902 against C09.
   Both hold only under G-fold (§8.5).
2. **Item 6 and changing expressions.** "No PR, issue or commit happens without a tag configuration
   changing" (put to him, turn 56) cannot hold for every commit together with "Which is not to say
   that each individual expression doesn't mutate and evolve" (C46) and one meeting per step (C49),
   unless steps are kept out of git (§8.3). Under the same reading no work without tags can ever be
   committed (Prop. 8.3).
3. **C49 and C51.** "depends only on that juxtaposition" against a third thing both predict (§10.4).
4. **Tags fundamental, tags kept by contest.** "tags are not a timely status. they are fundamental."
   (T13) and "expressions don't impose their adjudication on other expressions" (T01) against tags
   "earned, kept, adjudicated" through "essentially ongoing warfare" (05:28) and "the winner should
   maybe get a tag" (C36). As functions of content (τ-F) tags meet T13 and T01; as marks kept by
   contest (τ-M) they meet C36. A grade-driven tag meets T01 but not T13 (§5.1).
5. **The gate against the ladder and against collecting all tags.** "share at least one" (C45)
   separates nothing above `germs/` under the ladder of turns 37–38, nothing once tags pass six each
   (turn 39), and nothing if one tag is universal (Theorems 6.5–6.7).
6. **C36's direction against the sources.** "acquire certain constituent parts of the loser" against
   flows from the better to the worse (RS crossing; weakly sourced).
7. **"unbeknownst to either expression" against owner-written targets.** A target the owner writes
   after reading the expressions is in part shaped by them (C51 against T2). Only targets sealed
   before the expressions existed, or future events, meet it in full.
8. **No mark of origin in the text.** C47 cannot be met in the style of the text (§17).
9. **Tag 12 and TAGS.md.** "In the bottom row "a system" means any system, not this one." (TAGS.md)
   against tag 12 as THIS system (T38, T45, C22, C26).
10. **`germs/` as "the pre-tag folder"** (W2822, "i think") against `germs/` having three tags (T04,
    T11, TAGS.md) and against item 5 (put to him: "A thing exists by being tagged."; true). RC
    follows item 5 and the later T11.
11. **Every session against sub-sessions.** "every session started gets this treatment" (W2823) and
    "new LLM sessions which introduce new expressions" (C53) against the report's Fork 1 outcome ("A
    session the LLM half opens by itself is never a new expression"; "fork 1 is right.", T02). RC: only
    human-started sessions arrive; an agent-written prompt that the human pastes is a human-started
    session (an edge case he has not addressed).
12. **One agent per expression, one human.** "the dyad is human-LLM" (W2823): one human cannot take
    part in every meeting. RC lets the LLM half act alone inside steps ("everything snowballs from
    there", W2823); whether that is still the expression's agent is his to say.
13. **`milieu/` against C12.** "i think we need a milieu or environment for this warfare to take
    place in no? what if we had a new folder called milieu/ ?" (C41, a question) against "the
    expressions as singular units never live anywhere besides the folders from germs to foundational"
    (C12). A `milieu/` folder could hold the target stream or transient working copies, never the
    expressions that meet (§21 F16).
14. **A gitignored ledger and reviewable history.** "git ignored or whatever" (turn 29) against
    the one rule's events in git (turn 27): met by §8.3's head hash, at the price stated there.
15. **The carrier's code.** "scripts tests runtimes" given `works/` (turns 44–48) against `works/` as
    "where the constructions live" (C12) and the basis as what everything is read against (C12).

---

## 21. Forks

For each: the positions, what each buys and gives up, how to tell which side a design is on, what is
not known, and the position the reference configuration takes (marked RC, [mine]).

**F1. What a tag is.** τ-F (function of content and basis) buys T13's "fundamental", T01, and replay
with no tag log; it gives up tags set by a meeting's outcome, and it needs tests. τ-M (held mark) buys
C36 and contest-kept marks; it gives up T13 (a contest-kept mark moves when the population moves,
X2-18) and T01 if the other side's result sets it. Tell: can byte-identical contents carry different
tags? Unknown: whether his "adjudicated" means *evaluated* or *decided between two*. RC: τ-F.

**F2. `heritable`.** As the mark of entry, set when a product is admitted: buys a simple admission
and item 5; gives up the gate (Theorem 6.6). As a test that a later session can load the content
(from what was put to him at T08: "The germ line is what a later session can load."): buys a gate
with bite; needs a test, for instance a fresh session given only the content reproduces what it
expresses [mine]. Tell: does every expression hold it? Unknown: his meaning beyond T08–T09. RC: the
test; admission requires at least one tag of any kind.

**F3. Placement `P`.** P1 ladder (turns 37–38): one path, `foundational/` needs all twelve (1 of 4096
sets), and the gate collapses above `germs/`. P2 column permissions (C28, asked): no prerequisites,
germs tags inert for placement, `foundational/` reachable with its own three tags (512 of 4096), gate
keeps bite across folders. P3 two of three (T11): densest upper folders (2048 at `foundational/`).
Tell: can an expression sit in `foundational/` without `coherent`? No under P1; yes under P2 and P3.
Unknown: C28 is his open question. RC: P2, highest complete column.

**F4. The one rule's reading and scope.** G-fold: free, unbreakable, consistent with C09; says
nothing about commits. G-event: item 6's letter; forbids content-only commits and tag-less works
unless steps are kept out of git. G-content: the strictest; stalls (Prop. 8.2). Scope S-expr or
S-works or S-all. Tell: is there a commit that changed no tag? Unknown: his answer to C56. RC:
G-event for commits with two records (§8.3), scope S-expr, so works and design files are outside the
one rule; G-fold holds too, by Theorem 7.1.

**F5. The ledger.** Tracked in git: reviewable, but every step is a commit, which item 6 then refuses
for content-only steps. Gitignored with tag deltas in commit messages and the head hash committed:
his "git ignored", item 6, step-level replay locally, tamper evidence. Gitignored only: no review and
no tamper evidence (the first-pass `system.md` counter-case). Tell: can a fresh clone rebuild the tag
history? RC: the second.

**F6. The draw.** Uniform edge: simple; most meetings go through common tags. Tag first: each tag the
same voice (Prop. 6.9); makes tags matter when the gate is complete. Overlap-weighted: like meets like
in tendency, though he chose "share at least one" over "like meets like" as the gate (C45). Tell: the
share of meetings through the most common tag. Unknown: which macro-behaviour each gives here (R: RS,
the draw is not neutral). RC: tag first.

**F7. The clock.** A round at each arrival: graded, bounded cost, evolves only when he works. Rounds
on a cadence: evolves "naturally" (C53) without him; ungraded unless targets exist. A round at each
target: graded, follows the owner's stream. Owner-triggered. Tell: what starts a round. RC: at each
arrival.

**F8. What crosses.** A bounded signal written by the sender (RC): bounded capacity (Theorem 15.5),
fits "One's signal becomes the other's memory" (C47, put to him); the sender chooses what to show
(R: Rendell et al., copying works when givers show their best). The whole content: the receiver
chooses; no bound on flow (R: Levin, "homogenous soup"). A part chosen by ablation: no source
(R: RS step 6, "mine_no_source"); hitchhiking parts and host dependence cut against it. Tell: how
many bits can cross in one meeting.

**F9. The keep.** Bayes posterior (RC): no free parameter, never 0 or 1, needs a target. The
receiver's agent decides: works without a target, unmeasured. Greedy: can lock in. Proportional
imitation: its hypotheses fail here (RS step 5). Tell: the keep probability at ΔL = 0 (½ under
Bayes).

**F10. The target.** (a) opening prompts: available now; in part shaped by the expressions. (b)
arriving expressions: model-written, style-confounded. (c) a sealed owner stream: meets T1–T6; needs a
product named. (d) future events: clean, slow. (e) prior art: not unknown. RC: (a), then (c).
Unknown: his answer; at C57 he called the owner's-side pick "still insufficient".

**F11. What grades do.** U0 measurement: C49 literal, no selection. U1 keep (RC). U2 facing-tag tests
(tag 12 as "fitness-orientation towards THIS system", C22). U3 the draw. Tell: does any step read a
grade? Unknown: whether grading without selection is still "evolutionary" (C08).

**F12. Who carries out a meeting.** A neutral carrier plus each side's own agent (RC): the carrier is
out of reach of the units (R: DGM), each side changes only itself (T01). A neutral party alone: one
agent per expression is not honoured. One side's agent: that side adjudicates the other (against
T01). Unknown: C50, "i really am not sure".

**F13. An expression after its session.** Closed (RC): it changes only in steps; the human cannot
edit it except by starting a new expression that meets it; keeps the Markov statement. Resumable:
the human can reopen its session; adds an outside within-unit step that the guard must also cover.
Tell: can a human session change an existing expression's folder?

**F14. Works.** Pinned (RC): stable, replayable, may go stale. Live references: follow their parts,
not Markov on their own. Composite expressions: one type throughout (Hoffman's join), but then works
have sessions, tags, meetings, and a place outside the four folders. Unknown: C10.

**F15. Where the carrier's code sits.** `system/` (RC): with the basis it is read against. `works/`:
where "scripts tests runtimes" were sent (turns 44–48), now "the constructions" (C12).

**F16. `milieu/`.** No folder (RC): the meeting is a computation, not a place. A folder for the
target stream: the environment as "many natural probes and tests" (05:28). A folder for transient
working copies of a round. It can never hold the expressions that meet (C12).

**F17. "THIS system".** The basis (RC): tag 12 changes only with a basis change. The whole
configuration: tag 12 changes whenever anyone changes, so it reads as a running record (against T13).
The owner's stream: tag 12 tests prediction of THIS system's targets.

**F18. `coaxial` and history.** In the content (RC): the expression records its own corrections;
Markov holds on contents. From the ledger: no burden on content; Markov only with the ledger.

**F19. The cap `L`.** Finite (RC): a finite state space, the finite-chain theorems apply between
arrivals, fitting is needed. Unbounded: no fitting; contents grow without limit and the
representation theorem's finite hypothesis fails.

---

## 22. Build first

(M) In dependency order. Each step names what it needs from him; nothing goes into obelisk-v4 until
he settles it (W2899, W2900).

0. **An executable model of the formal system, with stub kernels and no model calls** (random
   contents, stub tests). It measures, for each placement map and each reading of the one rule: gate
   density over time, the fraction of frozen configurations, commit rates, and how fast contents
   converge. It checks Theorems 6.1–6.7, 7.1–7.4, 15.1–15.6 and 15.8 numerically. Needs nothing from him.
   It is the toy world of T01 ("in the toy world we build") run cheaply, and it lives outside
   obelisk-v4.
1. **IDs, the ledger, the index, placement as a function, and the invariant check** (I1–I3, I9,
   I10). Needs: F3 (`P`); until then `P` can be a table that sends everything to `germs/`. This alone
   answers turn 27: the next session reads the index. Acceptance: every ID's folder equals `P` of its
   tags; no tag word in the four folders; the ledger chain verifies.
2. **The arrival command** (the "/ command" of turn 27): stage, test, mint, place, ledger, commit.
   Needs: F2, and whether arrival needs a tag (item 5). Under RC's admission it admits nothing until
   step 3 gives at least one test (Cor. 15.2); under F2's entry-mark position it admits every session
   at once. Acceptance: each session ends in exactly one new folder or none, and the ledger and
   commits agree.
3. **Tag tests for one column**, memoised. Needs: his criteria. Without them nothing moves (Cor.
   15.2), so this is the first real blocker.
4. **The commit check for the one rule.** Needs: his answer to C56 (F4).
5. **The gate, the draw, and the ungraded meeting kernel** with confined sub-sessions (one checkout
   per side), ledger lines, and a replay check (Theorem 13.5). Needs: F8, F12 (C50).
6. **The pinned local scorer and graded mode**, grades in the index. Needs: F10 (the target), F11.
7. **Works.** Needs: C10 (is a work an expression?) and the product (C53).

---

## 23. Sources

His words: the ledgers in `../ledger/` (refs as in §0), obelisk-v4 `README.md` and `TAGS.md`.

Research, with how it was read:

- `RS-what-the-research-suggests.md`: strength grades and three verifications against primary texts
  (Gneiting–Raftery 2007 journal and TR 463R; Bernardo 1979; Dwork et al. 2015 TeX source). Used for
  target, grading, comparison, change, crossing, carrier, pairing, the one rule, and the spec's steps.
- `SPEC-meeting-kernel.md` and its banner (three steps rest on sources; two citations wrong).
- `game-simulations/SYNTHESIS.md` (checked facts X2-1 to X2-28, lane summaries).
- C2 (population protocols: Angluin et al. 2006, Aspnes–Ruppert 2009, Doty–Soloveichik, Doty–
  Eftekhari; Levin–Peres–Wilmer; voter and Moran models) — read in full by the lane.
- C3 (Frieze–Karoński §10; intersection-graph arithmetic for twelve tags) — lane read and derived;
  my script recomputed the numbers.
- C4 (git object model; Fowler 2005; Schneider 1990; Shapiro et al. 2011; W3C PROV; vendor pages on
  determinism and prices, fetched 2026-11-30; SWE-agent, OpenHands, AlphaEvolve, DGM).
- H2 (Hoffman–Prakash 2014; Fields et al. on conscious-agent networks; Hoffman et al. 2023) —
  lane-read passages on Markovian kernels, joins and fusion.
- M2 (Levin 2019, "The Computational Boundary of a 'Self'"; Levin 2022, "Technological Approach to
  Mind Everywhere") — lane read in full.
- V2 (von Neumann, *Theory of Self-Reproducing Automata*; Landauer 1961; Bennett 1982) —
  section-read by the lane.
- P1–P4, C1, C5 through RS (Grünwald 2004; Perdomo et al. 2020; Kelly 1956 via X2-7; Panickssery et
  al. 2024; Cilibrasi–Vitányi 2005; Soros, Cheney, Stanley 2016; Wolfram 2024 via X2-26; Schlag 1996;
  Traulsen et al. 2006; Gao, Schulman, Hilton 2022).
- TCR (tag cross-relations, done when tag 12 was `polarized`; §7 and §9 used).
- SWF (twelve forks at `system/` and `works/`, "valid and legitimate" after "a cursory scan", T50).
- First-pass `germs.md` (stepping stones; what "die" could mean) and `system.md` (the gitignored
  ledger counter-case).
- New: Levin, Peres, Wilmer, *Markov Chains and Mixing Times*, 2nd ed., §1.2 Proposition 1.5 and
  §5.4, read in a text extraction of the free PDF from the authors' site.
- [memory] Kemeny–Snell on lumpability (§13.3); the data-processing inequality and the chain
  identity for mutual information (§15.2) are standard and their use here is shown in full.
