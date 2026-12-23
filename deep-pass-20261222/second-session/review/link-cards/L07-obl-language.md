## What it is

The `.obl` language is the attempt to write all of Obelisk as one small programming language. Its stated mission: a deterministic language for quantum reasoning agents [001, 052]. It has three forms. (1) The register: items D1–D7 and F1–F22, with three words (`input`, `other`, `change`) and one outside test, `recover` [006]. (2) A 32-word executable dialect with a Rust evaluator and Lean files, made by other AI sessions [018, 050]. (3) The 20 December session and its two forks: 14 report stages, plus a small "sovereign" runtime. Around these sit 21 studies and three session dossiers. Bracketed numbers are evidence ids `L07-obl-language-NNN`.

## When

- 10 Dec: an older "checked-forgetting" `.obl` design (W5-s18-e3); its session ran 10–21 Dec.
- 18 Dec, 20:46–21:39 UTC: register items stated (message times in the raw transcript) [001]. F23–F24 rolled back that day [017].
- 18–19 Dec: the 32 words (blueprint's history table; file undated) [050].
- 20 Dec 18:04 to 21 Dec 00:40 UTC: main session (`conversation/timeline.tsv`) [028, 045]; the saved copy stops there [002].
- 21 Dec: dossiers packaged [056, 057].

All later than 26 Nov.

## What it says

1. **Mission.** The same program and inputs must give equal outputs and equal traces, on every run and machine [003]. Written only. The mission file is not in the collection; its content is reported [051, 002]. The register puts the risk in execution and selection [008].
2. **The small language.** One kind of expression, a query that gives one bit [004]. One constructor, otherness (XOR) [005]. A paid AND, `change`. Everything else must be built or declared [006]. Register text; random-trial notes only (R1-register-018).
3. **How each layer carries the older chain.**
   - otherness: D2, F2, word `other` [005].
   - four profiles: F5, from one positive pair [010].
   - pairing: F8, derived [011].
   - turn: F18; reversible, "not yet a law" [012].
   - crossing (braid): F19; an identity that needs an admitted interaction [013].
   - ports: words `port`, `line`, `compose`; in the dictionary only [020].
   - covers and force: F15, F16; the four force results are not the four profile names [014].
   - switch: a clause formula read as a force value; dictionary only.
   - derive: F17, "determined" equals "has a derivation", given a constant 1 [015].
   - reuse: the covers test on the next step; no memory word exists [021].
   Turn, crossing and profiles have Lean statements whose log I read but do not quote. Nothing was rerun [048].
4. **The 14 stages.** 1 Blueprint: the unit is a continuing expression [029]. 2 Reconciliation: expression, state, history and release separated. 3 Settlement: one expression is one AI session [030]. 4 A1/A2: the turn is unique under stated conditions; occurrence is not derived [033]. 5 Consolidation: preservation fixes memory, disclosure and next action [034]. 6 Phone copy. 7 Implementation audit. 8 Primitives put first [035]. 9 Adder example. 10 Four distinctions named. 11 Unified: force logic restored [036]. 12 Participation: one launch, shared port [038, 040]. 13 Force: a given operation has one result; direction is not forced [043]. 14 Direction: recoverable where an asymmetry exists [044].
5. **An expression is a session.** One launch is one sovereign unit: an LLM session, an agent, or a human with an LLM [038, 047, 057]. Two that meet stay two. In the runtime each owner's state is an `.obl` file, and only the finite computation is deterministic [025, 026, 027]. Code; not run.
6. **The cone.** It appears once, as wires on its exterior: a cone cell is restated as an ordered wire between two boundary marks, and a failed rewiring of four marks equals the paid AND [022, 019]. Kernel-checked by the source's log [023]. The register and both conversation files never use the word (my search). The author is reported to reject cone coordinates as primitives [053, 054]. The session_c dossier derives a 45-degree cone only after adding a metric [058].

## What it takes as given, and what it gets from that

Given: items, and a yes/no comparison that is symmetric, silent on itself, with one positive pair. Added inputs: a constant 1; a controlled step for the paid AND; a finite case list; an execution law (A1); a selection rule (A2); ports and a fixed case order (32 words); the imported v7 cone definitions (cone wires).

Derived: four profiles, pairing, turn, crossing, ordinary logic, force, derivability, and state as traces with equal futures.

## Links

- **Earlier, the v6/v7 core.** `UnifiedDots.lean` imports its recovery theorem, cone primitives and shared ports [022]. Shown.
- **Earlier, v8.** Four finite engines, no parser [024]. The 32-word tool says it replaces them.
- **Earlier, the notebook cone.** One theorem [022]. No wider link shown.
- **Earlier, the Gemini corrections.** One context per expression became the runtime rule [025, 057].
- **Register to 32 words.** Not shown: the dictionary items were removed from the register as not the author's [017, 050].
- **Later, the overnight sessions.** Bridge: the last open question [045]. My inference.

## What it says the algorithm or the method is

- "Obelisk algorithm": a user order [041]. The AI's use: run the preservation test, show the collision, compute the least that must be kept [042].
- "Force logic": the heading of register layer V; called indispensable to explaining `.obl` [036].
- "Engine": v8's finite calculators [024].
- "The method": nothing.

## Open, corrected or taken back

- 18 Dec: F23–F24 rolled back; dictionary items removed [017].
- 20 Dec: "the 32 words are the entire language" [037] and the "activation" layer [039] taken back.
- 21 Dec: the outside direction bit withdrawn [044].
- Open: execution law and selection [007, 043]; whether every query enacts itself [016]; whether one next action is forced [045]; cross-machine tests [051].
- Settled, by the archive: the unit of participation [046].
- 31 words: a plan; the code has 32 [056, 055].

## What the account lacks or has wrong about this part

- It never states the mission, nor that the mission file is missing.
- It has no layer map and no account of the 14 stages.
- `EDITIONS.md` lists Reconciliation before Settlement; the timestamps and the folders' own words say the reverse [031, 032].
- It misses the cone-as-wires theorem.

## Not read

Searched only: `Complete.md`, `Foundations.md`, `Read.md`, progress logs, Rust source, `ForceDictionary.lean`, `StandardComplexity.lean`, certificates, all PDFs. Read in part: both conversation files, most stage documents (first pages), two dossiers (index and two chapters each). Of the 21 studies: first lines of twelve; nine copy repo folders. Not opened: `participation-trace`, `shared-probe`, `sources/obelisk-*`, the uploaded-corpus zip.
