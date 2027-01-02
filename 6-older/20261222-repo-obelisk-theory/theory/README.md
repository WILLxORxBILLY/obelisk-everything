# theory/

*Opening added 2026-11-14 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #228). The October planning checkpoint that used to open this file is kept word for word below, under a heading that dates it as history.*

**Where to start.** The model as it stands is stated in plain words at the top of [current.md](current.md) ("The model now, in plain words"), with the pictures that are superseded and must not be used as current. It restates the approved text, which governs:

- [CURRENT-POSITION.md](CURRENT-POSITION.md): the approved sections, keyed to Will's rulings ("approved, not ratified").
- [APPROVALS.jsonl](APPROVALS.jsonl): his rulings, verbatim, through W-105.

**What else this folder holds.**

- [changes/](changes/README.md): the change records (TC-) that carried each ruling into the approved text; the latest are TC-044 and TC-045.
- [history/](history/): every superseded sentence of the approved text and the companion documents, with the ruling that ended it.
- [THEORY.md](THEORY.md) and [formalization/](formalization/) (RULES, SIGNATURE, SYNTAX, ONTOLOGY, GAPS, LEAN): companion documents that restate the approved text (TC-045). They are not approval carriers. RULES.md is the formal encoding Will approved as S52; its section E is archived by W-091.
- [CLAIMS.jsonl](CLAIMS.jsonl) and [claims-bindings.json](claims-bindings.json): the claims register, an index of the approved text, not theory text.
- [conjectures/](conjectures/README.md): candidate records (C-), proved or open, none adopted.
- [proofs/](proofs/README.md): the Lean development and how to reproduce it.
- [decisions.md](decisions.md), [CONNECTED-RESEARCH.md](CONNECTED-RESEARCH.md), [REFERENCES.md](REFERENCES.md), [READING-PATH.md](READING-PATH.md), [current-source/](current-source/) and [sources/](sources/): meaning decisions, connected research, references and source records.

---

# History: the planning checkpoint of October 2026 (before 2026-10-20, when this file was imported)

*The text below is kept byte for byte as it stood. It describes the folder at the time, not now.*

## Current planning state

**Nothing decided.** The text below is the exact discussion checkpoint, not an approved file list or implementation order. Earlier filenames and draft PR #2 do not determine the folder design. No files, file separation, or wording are approved by this checkpoint.

Will's instruction: “Alright that is the state of the theory/ folder. Nothing decided. When we come back to this it should say exactly this. Next folder”

Source: [#hermes — preserve this planning state](https://discord.com/channels/1544765860248555600/1544765940355567696/1559399916306956361).

## Exact discussion checkpoint — Hermes's proposal

Starting from a blank `theory/`, I would require these **content objects**. We have not decided their file names or separation.

1. **Theory explanation** — what Obelisk represents, its scope, and how its parts fit together.
2. **Definitions and notation** — every object, quantity, symbol, and relationship needed to interpret it precisely.
3. **Assumptions and rules** — the premises, geometric constraints, and complete State Law that determine valid use.
4. **Results and proof status** — what follows, under which assumptions, with links to the supporting proofs.
5. **Application boundary** — what every application must preserve, what it must supply, and what it may choose.
6. **Limits and open questions** — what remains hypothetical, unspecified, or unsupported, so readers do not mistake it for established theory.
7. **References and attribution** — the external sources used, with a clear account of what Obelisk takes from each.

Separate glossaries, ontology files, diagrams, and reading guides are **not automatically necessary**. They must justify an additional role rather than duplicate these contents.

---

## Later bounded integration

The historical checkpoint above is unchanged. [Issue 8](https://github.com/canonicledaddy/obelisk/issues/8)
authorizes a separate, bounded reading set: [theory](THEORY.md),
[connected research](CONNECTED-RESEARCH.md), and [references](REFERENCES.md).
The [integration note](RESEARCH-INTEGRATION.md) states its scope.
This does not decide the remaining folder design or amend the historical checkpoint.
