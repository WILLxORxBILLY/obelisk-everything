# A-obl-001: the .obl blueprint, source audit and complete edition

## What this is

Files under `1-obl-language/20261222-repo-obelisk-obl-foundations/`: a 20 December 2026 blueprint folder (source audit, findings, evidence pass, 6,075-row decision table), the "complete edition", a few final-edition notes, and an undated "direction" study. The complete edition calls itself a private design review. It says no recommendation is recorded as ratified (051). All ids below start A-obl-001-. Every quote is from AI-written text or program output.

## How the three layers relate

1. **Small core.** `q ::= input | other(q,q) | change(q,q)`. `other` is XOR. `change` is AND and is paid for (003). Recovery is a judgement outside the language: equal records must give equal answers (004).
2. **32 words.** A larger, finite candidate dialect (005, 006). It adds words for models, cases, checks, searches, proofs and hardware. It says `covers` and `force`, not `recover` (007). ArkenOS moved it out of the product folders, so it is a research candidate (013).
3. **What runs.** A Rust reader and evaluator for finite, explicit tables, with receipts and some Lean checking (008, 009). It still builds on the v8 Rust core (012). v8 is a separate program taking five kinds of JSON request. There are also Swift and Python tools. Newer small programs (TwoTap, the policy circuits) ran in the pinned Rust reader. Python did much of the searching. Hardware output is partial: some branches only write comments (044).

Still missing for a live agent: a law for what happens, a chooser and a canonical trace (002). There is no autonomous scheduler (008). In one study, the extra readings produce no next action (056).

## The algorithm as proposed

Compute over what the participant can actually know. Check the claim. Admit only actions whose every reply leaves a way to finish. Commit evidence and continuation together (023). The formulation says what must survive, what may be revealed and what must stay possible (024).

The chooser works backward from finished situations (025). Force is recovery on one fibre: no case, forced 0, forced 1, or free, with "unknown" kept separate (018). State is what all allowed futures can tell apart (034). Interaction law A1 is the turn, under stated symmetry premises (030). It gives a transition only if invoked. Progress needs an extra commitment (031).

## Corrections and the latest statement

- **Choosing.** Latest: filter by the whole obligation, then price only viable plans (026). Split-first ranking must not be the general rule (027).
- **The decision table is the older rule.** `encounters.txt` is a two-offer toy (028). The neighbouring `Encounter.rs` and earlier `Blueprint.md`, outside my pack, show it ranks by worst-case remaining set, then price. My script confirms 6,075 distinct rows, 416 unresolved ties and 976 contradiction refusals. It also finds 976 commits that change nothing.
- **Crossing.** The algebraic crossing swaps even a silent pair. The guarded request used in the pilot does not (032, 033).
- **Static comparison does not fix dynamics** (048). F23 and F24 are withdrawn (049).
- **Signed words:** the printed count 2×4^n covers only real phases. All phases give 4×4^n (047).

## Contradictions and known faults

- The register says the constant one is never implicit (016). The candidate code supplies it automatically (015).
- The charge labels in F5 and in the dictionary use different coordinates (021).
- Two engines return different collision witnesses (042).
- The text reports these bugs: a false shared-junction witness (040), a failed `encode` certificate that drops width and budget (041), and count overflow (043).
- The replay check compares little (046).
- An older test run passed 7 of 12 Rust tests (045).
- Some new finite results have no Lean proof (039).

## Proved, within limits

Lean files are reported for the A1 classification, the public-inquiry theorem (029, 030) and transcript-plus-state conservation (035). The tree distance limit (037) is a written argument with finite checks, and assumes free unknowns. The tape simulation is conditional (055). I ran none of these.

## Still undecided

- Who may oblige whom to act (050).
- Who may learn what, who may continue a participant, what to freeze for release, who may ratify old claims, and what discovery to claim.
- Probe encoding, record form and other base-spec items (052).
- Translation correctness, migration and permission enforcement (054).
- Release is blocked by the listed defects (053).

## What I did not read, or could not settle

- I did not read the 6,075 rows of `encounters.txt` one by one. I saw the first 600 and last 76 or so, and checked the whole table by script. From the source audit to the end of the pack I read everything.
- The canon files are search printouts: theorem names and a few counterexamples. They define no algorithm.
- The pack's links point to `/Users/will/...`. Copies of `fundamental-9d56c052` (with `DICTIONARY.md`) and `TwoTap.obl` are in this repo. I did not check the reported bugs against that code.
- The ArkenOS register texts (D1–D7, F1–F22) are only summarized here. I did not search the collection for them.
- Folders such as `obl-forced-29580` and `obl-unified` were not in my pack. "Latest" means latest within this pack.
