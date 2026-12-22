# Wave pass: brief for every strand

Agent-written 2026-11-09 (CST) by the coordinating session.

**Billy's order, verbatim, 2026-11-09 10:41 CST:** "consider that the expression space is akin to electron waves. it is not dotted with occupancy per se rather it's waves and clusters of activation. is this what's being modeled? if not do a deep fucking research pass to prove whether or not this is how it should work".

**The answer to his first question is no.** The current draft law (`notes/model-update-20261109/MINIMAL-LAW.md`, with `py/minimal_law.py`) models reality's cells as points with occupancy, each with its own worldline. His standard, verbatim, 10:29 CST: "Prove whether you should or shouldn’t. That is the standard". So every strand must prove or refute, with theorems, derivations, checks and read sources. Opinion does not count, and neither does analogy alone.

## 1. Read first, in this order

1. `/Users/wrm/Developer/AGENTS.md` and `/Users/wrm/Developer/billy/AGENTS.md` (machine rules).
2. `notes/model-update-20261109/THE-THREAD-PROVED.md`, in full. It holds:
   - results R1 to R9, with premises and corrections;
   - R8, the divergence route: the order acts on reality by constraint (Gauss), never by signal;
   - R4(c): reality's levels are annuli, with a loop round the axis that cannot be shrunk, while the order's levels are discs.
3. `notes/model-update-20261109/DECISION-FIXED-CELLS.md`. It holds Theorem C: under the cone's downstream order, nothing inside reality reaches the opposite part of the compass. The consequence is premise P-Sig′: influence inside reality runs in reality's own time, at a finite speed.
4. `notes/model-update-20261109/SIMULATION-RESULT.md`, for why the point-particle law failed.
5. The earlier wave findings, which you must not repeat but go past:
   - `notes/cone-model/survey-20261108/S5-waves-dynamics.md`;
   - `notes/cone-model/survey-20261108/pass5-dynamics/D3-finite-speed-waves.md`;
   - `notes/cone-model/survey-20261108/SYNTHESIS.md` item 8 ("The wave is decorative as built").

   In short, those found:
   - free Schrödinger spreading has no finite speed;
   - diffusion leaks outside a cone;
   - the persistent (Goldstein–Kac) walk and the telegraph equation keep a strict cone;
   - a quantum amplitude adds only coherences, which show only under an intermediate measurement;
   - a wave that A does not enter is decoration.
6. `notes/cone-model/THE-SPACE.md` §1, for the axes and the compass: outer 0°, output 90°, inner 180°, input 270°; the loop runs outer → input → inner → output.

## 2. Requirements any dynamics of the expression space must meet

Use these to test every candidate. Each comes with its source. Billy's words are quoted exactly.

| Id | Requirement | Source |
|---|---|---|
| Q1 | No dots: the state is a field over the space, not points with occupancy | His words: "should be wave functions like electrons if anything" (2026-11-08 14:48); "there should be no "dots" only the expressions of wave functions and probability" (2026-11-08 17:52); today's order |
| Q2 | Waves and clusters of activation that form and move | Today's order |
| Q3 | Each cell holds a wave amplitude | His pick "Wave amplitude" (2026-11-07 18:48), for what each cell of the network holds |
| Q4 | The waves live outside the cone, in reality. The order inside is deterministic and acts only by constraint. | His question "wait the wavespace is on the outside though right?" (2026-11-08 14:50); his ruling "The outside" (2026-11-09 08:44); "the inside and the cone itself is deterministic" (2026-11-09 09:10); R8 |
| Q5 | Finite speed of influence inside reality, per moment of reality's own moment index (not calendar time by definition; see §5) | Theorem C; P-Sig′; his "consistent with relativity in timespace" (2026-11-08) |
| Q6 | Memory across moments | "it fucking obviously needs to carry memory across moments" (2026-11-08 15:00) |
| Q7 | The loop can turn: cycles, and cycles of cycles | "the cycle of the movement" (2026-11-08 17:52); "it's really loops all the way down" (C-036, Obelisk); his Discord message of 2026-10-19 on "mini cycles and super cycles" and "the envelope itself being something resembling idk fourier or navier stokes" (`handoffs/obelisk-handoff-20261108/RULINGS-ALL.md`, L34) |
| Q8 | The order's content acts on reality at first order, and the edges never meet | His "it can massively influence the dynamics in a first order way. i just meant that the edges never really meet" (2026-11-08 23:37); his "one such idea is the divergence theorem, no?" (2026-11-09); his October "also I just saw this stokes theorem wow this is very close in some ways to what we're trying to do" (obelisk-theory `records/runs/20261023-measurement-from-a/PACKET.md` lines 9-12) |
| Q9 | Persuasion: persuasiveness ≤ persuadability; a constant signal is noise; two-way | R7; his words of 2026-11-08 23:57 and 2026-11-09 00:00 |
| Q10 | Probability is readable from the wave | "only the expressions of wave functions and probability" |
| Q11 | ML-testable | "it also needs to be ML testable and represent sort of a quantum agentic cellular neural network facet that evolves over moments of [variables] (time, probability, etc)" (2026-11-07 18:41) |
| Q12 | The geometry of reality is fixed: its levels are de Sitter (annuli round the cone), and the room grows exponentially toward the material | FORMAL-MODEL §13.1; R4(c); his "at the material level it is exponentially covering of more space" (2026-11-07 16:49) |

## 3. What every report must contain

**Where to write.** Write only your own report file in `notes/model-update-20261109/wave-pass/`. Write scratch code in `notes/model-update-20261109/wave-pass/code/<your strand>/`, and nowhere else.

**The sections, in this order:**
1. **Answer.** Numbered plain sentences.
2. **Theorems and derivations.** Each with:
   - a statement;
   - a proof, or a cited proof with the exact source;
   - a numerical check where one is possible. Checks use the standard library only, run as `python3 -E -s -B`; give the file name and output.
3. **For each candidate dynamics you assess:** which of Q1 to Q12 it meets or fails, each with its reason.
4. **What a test on data would have to show to tell your candidates apart.** Name a test that only one of them can pass.
5. **Verdict for your family.** Proved, refuted, or conditional on a named premise.
6. **Sources.** Each marked:
   - "full" if read in full or in its relevant sections this session;
   - "abstract" if only the abstract or summary was read;
   - "memory" if not checked.

   Resolve every DOI or arXiv id live (OpenAlex `resolve_references`, Crossref, or the arXiv API).

**Rules.**
- Label the file "Agent-written 2026-11-09". Plain English, and no em dashes.
- Never present anyone's words but Billy's as his.
- Do not edit any other file. Install nothing, download no data sets, fit nothing, commit nothing, and message no other session.
- **Tools:** Lune (`search_papers`, `search_papers_many`, `get_paper_fulltext`), OpenAlex, alphaXiv, Consensus and web search are available.
  - Billy's Emergent Mind key is in `~/.keys/emergentmind`. Use it only inside requests, never print it, and make at most 20 calls.
  - His Perplexity key is in `~/.keys/perplexity`, with the same rules.
- Return a summary of under 300 words, with the file path.

## 4. Added 10:48 CST: Billy's hypothesis, to be tested, not assumed

H-M, his words verbatim: "my hypothesis is that yes, things travel mimetically and that resembles something like travelling waves and clusters, and the right data would reveal this. (very inflormally worded hypothesis but you get the point)".

**Strands W2 and W4 address it directly.** "Mimetically" is his word. It can be read in two ways:
- spread by imitation, as in Girard's mimetic theory;
- spread of copied units, as in memetics.

Treat both, and say which a test can tell apart.

**What a report must give on H-M:**
- the mechanism by which imitation produces travelling waves and clusters, and the conditions under which it does not (for example simple against complex contagion, and threshold models);
- the data that would reveal it, and the test that would refute it.

## 5. Added 10:58 CST: two points from Billy

His words, verbatim: "i wonder if Levin's "mind meld" should also be invoked here? also remember that we're modeling across moments (of ____) rather than definitionally across time".

**Moments, not time.**
- The dynamics run across moments of an index he has not yet named. They do not run across calendar time by definition. His earlier words: "evolves over moments of [variables] (time, probability, etc)" (2026-11-07 18:41).
- State speeds and rates per moment.
- A speed measured in calendar units, such as metres per second or days, is data that a stated moment index would convert. It is not the law's own unit.

**Levin's "mind meld".** Checked in the full text of Levin 2022, TAME (Frontiers in Systems Neuroscience, doi:10.3389/fnsys.2022.768201). There, gap-junction signals carry "no metadata on that signal marking its origin". This "wiping of ownership information ... is critical to enabling a partial "mind meld" between the cells", so that the cells form a larger Self with shared memory.
- This is coupling without attribution.
- Persuasion (R7) assumes signals whose sender is known, so that perceived persuadability can gate uptake.
- Treat the meld as a second mode of coupling, and say what it is in your family. For example, diffusive or gap-junction-like coupling of neighbouring states, and synchronized clusters acting as one unit.
