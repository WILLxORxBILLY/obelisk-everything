# Recorded Words Not Yet Held in Root Files & Open Unanswered Questions

> **Epistemic Status — Recorded Design Intent & Open Questions (Governed by Antirule):**  
> This ledger records verbatim statements and open design questions from Will Miller across `obelisk-v3/inbox/` (`will-said/*.jsonl`, `v4-vision-corpus/`, `handoff-20261125/`, `handoff-20261126/`), `obelisk-v3/research_notes/expression-architecture/end-to-end/`, Codex Dec 3–4 sessions, and Antigravity sessions (`2db05082`, `8fc7aef0`, `03db73f9`) that were omitted or truncated in root [`../../README.md`](../../README.md) and [`../../TAGS.md`](../../TAGS.md).  
> By the Dec 8 **Antirule**, these records carry **zero mathematical or empirical authority**: they document design intent, scope guardrails, and open questions, not kernel-checked theorems or verified results.

---

## 1. Build Discipline & Scope Guardrails (Recorded Words)

- **Start `"lean and small"`:** `2db05082` step 96 (Dec 8) — keep the initial build lean and small (`status-and-open-horizon.md` Column D1).
- **`$0` Spend Gate:** `2db05082` step 222 (Dec 8) — no large cost budget *"unless we are just absolutely 100% certain of an economic outcome"*; paired with `WS/2026-12-04#7` (*"there's no product and no funding"*).
- **`"Not a theory of everything"`:** `WS/2026-12-04#307` (Dec 4) — explicit scope limit guarding `obelisk-v4` against speculative physics/cosmology scope creep from `obelisk-v5` / `obelisk-v6`.
- **Lean Should Not Dictate Architecture (`T44`):** `purpose.md` Settled 4 (`T44`, Nov 26) — *"we shouldn't optimize the architecture around the demands and constraints and meaning of a Lean proof"* (compatible with using pure-`Init` Lean as a specification and differential-testing oracle in Open Fork 3).
- **Evidence Stance (`S1 L111`):** Dec 3 Codex session — *"treat it all like it's undecided. treat experiments with a grain of salt not conclusive"* (aligned with the Antirule and `audit-numbers-and-grounding.md` measurement hygiene).

---

## 2. Full Big Question, Determinism & Deferred Tag Work (Omitted Clauses)

- **Full `T01` Big Question (`WS/2026-11-26#0`, `E2E l.2700`):** Root `README.md` `"Parked"` quotes `T01` on *"what is evolutionarily adaptive?"*, but omits the preceding thermodynamic/information clause:
  - *"it is both deterministic and thermodynamic. it is information-theoretical, the way a bit is causally related to thermodynamics."*
  - *Cross-reference:* [`../01-invariants/03-resource-and-traces.md`](../01-invariants/03-resource-and-traces.md) formalizes the resource-theoretic `(M, J, C, S)` preorder (loosely analogous to conservation and irreversibility, with Slack as dissipated degrees of freedom).
- **Mechanics Before Judge (`T01`, `purpose.md` Settled 2, `E2E l.1727`):** *"worry about the mechanics of the system for now, and the architecture"* — recorded design rationale for locking compositional/resource/geometric mechanics prior to answering who judges.
- **Turn 27 Determinism Cut (`turn 27`, `purpose.md` Tension 13, `E2E l.1064`):** Root `README.md:50` trims the sentence before: *"on some level there needs to be a lot more determinism … specifically on the level where"* (leaving open where determinism sits vs. stochastic/LLM variation).
- **Defer Tags Until Ready (`C34`, `WS/2026-11-27#46`, `E2E l.311`):** *"can always come back to the tags and make change"* — consistent with keeping zero tag names in the future pure-code repo until formally specified.
- **Standards for Tag Words (`T23`, `T29`, `T34`, `T37`, `T38`, `E2E §1 l.311–316`, `ledger/grounding.md`):** Criteria invoked while choosing the 12 tag words in `TAGS.md` (not recorded inside `TAGS.md`):
  - `T23`: *"more unambiguous language"*
  - `T29`: *"profound ontological consequences"*
  - `T34`: *"loss of clear attribution"*
  - `T37`: *"word salad and not an ontology"*
  - `T38`: *"edges are the whole point"*
- **Hilbert-Space View of Expression Space (`WS/2026-11-25#192, #194`):** *"expression space is a Hilbert space: the probabilistic REPRESENTATION of the simulations beneath it; position things with rabbit-fox (predator-prey) calculus, game-theoretic, with the deterministic substrate following from A"* (paired with `T42` in `formal/README.md` on the `Hilbert space` vs. `3+1` practical-use fork; un-specced conceptual idea).
- **`T49` Colorization / Operational Failure Clause (`ledger/other.md l.641`):** `works/README.md:22–24` quotes `T49`'s question on when colorization happens, omitting the accompanying motivation: *"fail operationally if not designed with some color and context and end use cases in mind."*

---

## 3. Open Unanswered Questions (Never Answered or Settled)

1. **One-Rule Scope Over Content vs. Folders (`TC/turns-03.md C56`, Dec 1):** Does the One Rule (`"nothing moves without at least one change in tag configuration"`) cover every content change inside an expression, or only folder-level moves and PR/issue events? *(Never answered; additionally, `D1` Prop 3.6 showed a literal tag-flip-per-commit rule stalls design work, and the locked floor gates shared-complex promotion by a discrete `Constraint` step in Rule 4 instead.)*
2. **`milieu/` Folder & `"What Is the Unit of War?"` (`WS/2026-11-27#56`, `C41`, `E2E l.1433`):** Floated whether a `milieu/` folder is needed for where contests happen, asking *"what is the unit of war?"* — never adopted, never refused. *(Related constant-game research in [`../03-research/selection-dynamics.md`](../03-research/selection-dynamics.md) §2 notes payoffs must depend on other participants via a shared milieu or market scoring rule if `"expressions must survive one another"`.)*
3. **Meeting Outcome — Winner/Loser Part & Tag Transfer (`WS/2026-11-27#51`, `C36`, `E2E l.156`):** *"the winner should maybe get a tag, or … acquire certain constituent parts of the loser, idk. Maybe both/neither. idk."* *(Note tension across records: `Schlag 1998` imitation runs the opposite direction — worse copies better — while Dec 8 framed meetings as `"a natural harmonic mix of compete and compose"`, `2db05082` step 55, and `two_stay_two_factorization` keeps crossing strictly origin-free across boundary screens.)*
4. **Internal Expression Sub-Folders (`turn 39, 45`, `E2E l.363`):** Early idea of **8–10 named folders inside each expression** (never withdrawn, never specified).
5. **Tagged Lines (`turn 39`, deferred `turn 62`, `folders-part1.md l.224`):** *"tagged line or a not yet tagged line. all the way up and down"* (un-specced).
6. **`teleonomic` Sense & Two-Scale Goal Tension (`TAGS.md:56–57`, `purpose.md` Tension 16):** `TAGS.md` leaves open Pittendrigh's broad sense vs. Mayr's narrower sense of `teleonomic` (`"without claiming that anyone holds a goal"`), contrasting with `C52` (`README.md:208`: *"a 'thing' or goal the whole system is directed by"* held by the operator).
7. **Agent Telemetry (`T39`, `ledger/agents-part4.md l.805`) & Replay Log (`D3 §9`):** *"telemetry … an important thing too, especially when … applying all this to a LLM system or a system of agents"* (`T39`), paired with the append-only model I/O replay log candidate (`llm-nondeterminism-and-replay.md`, `status-and-open-horizon.md` Column D7).
8. **What the Future Code Repository Takes From `obelisk-v3` (`turn 37`, `E2E l.467–472`):** `v3` `engine/` was marked *"disaggregated and dissolved. later"* (`nothing in v3 deleted`, `W2899`); what (if anything) transfers from `v3` into the separate pure-code repository remains open (`status-and-open-horizon.md` Column D1).
9. **Product, Wedge & Outreach Details (Codex Dec 3–4):** Full democratization / gamified `"Robinhood-style"` vision, `"not the one to just bootstrap a startup solo"`, ideas as children/lineage/legacy, surviving candidate `Wedge 4` (`"I noticed something"` vs. `"legacy"` bet), un-endorsed `"front door"` plugin idea, `Emergent Ventures` grant option, and outreach ordering (**Eric Weinstein provisionally first** Dec 4, Michael Levin second) are recorded in full in [`../03-research/product-and-outreach.md`](../03-research/product-and-outreach.md).
