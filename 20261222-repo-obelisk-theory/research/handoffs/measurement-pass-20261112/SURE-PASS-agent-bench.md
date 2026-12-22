# Second look before the go: is the agent-population test bench the right approach? (agent-written, 2026-11-11)

Status: literature and design only. Nothing run on real material, nothing spent beyond Emergent
Mind searches, repository untouched. Written by a worker session, not the lead.

## Will's words (typed by him in this session, 2026-11-11; for the lead to record)

- "no i trust your judgement on this. indeed i want the theoretical explanatory power to
  generalize across all sorts of "goal-directed systems" so i'm not pushing back. was just
  curious. why don't you do one more brief research pass (emergent mind) and really be sure of
  your approach. then come back to me and i'll give the go"
- Earlier the same day: "agent population? gimme tldr and plain english" and "and this is
  helpful for advancing obelisk theory?"

My reading (agent's interpretation, not his words): the bench is acceptable to him because the
theory is meant to hold for goal-directed systems of any kind; he wants me sure of the approach
before he approves anything being run.

## What was done

36 Emergent Mind searches (saved:
`/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/raw/em_papers_sure1.json`;
8,175 left this month). Five papers opened; one public code README read; this machine's
hardware checked read-only (Apple M4, 24 GB memory, 72 GB free disk, no local model software).

## What the pass changed

1. **Do not bet on one instrument. Use the bench to compare several.** There is a literature on
   measuring goal-directedness, and it supplies instruments with different blind spots from the
   response-to-push route:
   - A graded measure of how well an actor's behaviour is predicted by "it is working on this
     variable", whichever way. An actor perfectly working against the variable scores as high
     as one perfectly working for it; behaviour no better than random scores zero; an actor
     that cannot affect the variable scores zero. This would catch the constant opponent and
     the actor at full stretch, both of which the response route misses. It needs to know how
     actions affect the variable, which a bench provides and real records rarely do.
     (MacDermott, Fox, Belardinelli and Everitt 2024.)
   - "Agents are systems that would adapt their policy if their actions influenced the world
     in a different way." So: change what an actor's actions do to the variable and see
     whether its behaviour adapts. (Kenton et al. 2022.)
   - Information matters to a system to the extent that scrambling it lowers the system's
     ability to keep existing; the effect can be negative. So: scramble what an actor knows
     about the variable's standing and measure what changes. This is the nearest formal
     treatment found of "existential and consequential". (Kolchinsky and Wolpert 2018.)
   Together with pushing the variable and removing a strong holder, that is five handles. A
   bench with built-in answers is the place to find which of them, or which fixed combination,
   reads every built-in case in the right order. That is a stronger reason for the bench than
   the one I gave before.

2. **Drop "exact reruns".** Re-running the same model inference often gives different results
   from numerical noise (Karvonen et al. 2025, abstract). Replacement: in this game an agent
   is a function of what it remembers and nothing else, so its answer to an intervention can
   be measured at a saved moment by presenting the same remembered state with and without the
   intervention. That is an exact comparison and needs no rerun of the population.

3. **"Apathetic by construction" is exact for simple learners and only approximate for
   language models.** The reviewed criticism of language-model simulations is that validation
   is their weak point and the models are opaque (Larooij and Törnberg 2025). And the verified
   source for the naming game shows the models bring their own leanings (they keep a name that
   worked 99.4% of the time; the group prefers some names with no individual preference). So
   telling a language-model agent that matching pays nothing does not guarantee it is
   indifferent.

4. **Therefore add a rung below the language models: a population of simple learning agents**
   playing the same naming game. Each learns by trial and error from its own reward. Its goal
   is exactly its reward, so "no reward for matching" is exact apathy and "rewarded for the
   rival name" is exact opposition. The behaviour is learned, not written by me, which answers
   the reviewer's objection that my first check had its results built in. Choice probabilities
   are exact. It is standard Python, runs on this machine in minutes, costs nothing and needs
   no install. The public repository for the language-model study itself ships a minimal
   non-language-model version of the game.

5. **The removal test has precedent.** A simulated "knockout" of one rule at a time found two
   rules that are small minorities once cooperation is established and are nonetheless
   indispensable: cooperation is about 0.02 with either removed against 0.94 with all present
   (Yamamoto et al. 2017). The response-threshold picture of division of labour says the same
   for individuals: those with higher thresholds stay idle while others keep the need low, and
   engage when those others are taken away.

## Does this serve "all sorts of goal-directed systems"?

Yes, and it sharpens what the bench is for. Simple learners and language-model agents are two
different kinds of goal-directed system; a baboon troop would be a third. If one instrument
reads the same built-in cases correctly in more than one kind, that is evidence it is reading
goal-directedness toward A and not a property of the kind. If it works in one kind only, that
is found before any real record is touched.

## The approach now

- **Rung 1 (free, here, no install): simple learning agents.** Build windows with built-in
  answers: indifferent agents; supporters; agents rewarded for the rival name; an opponent that
  never varies; supporters behind one strong enforcer, then the enforcer removed; a committed
  minority overturning the name. Apply all five handles at saved moments, with sham
  interventions and a matched rival name as the comparison.
- **Stated in advance, the approach is wrong if:** no single handle or fixed combination puts
  the built-in cases in the right order; or the order changes with arbitrary settings (window
  length, number of samples); or indifferent agents read above zero under any handle.
- **Expected, and to be reported either way:** the response route reads the never-varying
  opponent as zero and under-reads supporters behind an enforcer; the directedness measure
  catches the first and not the second; only removal catches the second.
- **Independent review** of the script and results before anything is reported as a finding.
- **Rung 2 (not asked for now): language-model agents**, only if rung 1 leaves a question that
  simple learners cannot answer. Two ways, either needing his word:
  hosted model (a key and a spending cap; roughly 50 thousand short calls, about 30 million
  input words-pieces; price to be confirmed before any spending), or a small open model on this
  machine (no spending, exact probabilities, but an install and a download of several
  gigabytes; this machine could run a small model, not the 70-billion-parameter ones the
  published study used).
- **Rung 3 (later): a non-human record** (the baboon troop), then written-rule systems.

## What I am sure of, and what I am not

Sure: a bench with built-in answers comes before any real record; several instruments are
compared, not one; the free rung comes first; measurement at saved moments replaces reruns.

Not sure: whether the language-model rung will add enough over the simple learners to be worth
its cost. That is decided after rung 1, with numbers.

Unchanged and still Will's: how actors are combined into one degree. Nothing here proposes
that, and nothing here touches activation's meaning or its relation to the shape.

## Sources and read depth

- MacDermott, Fox, Belardinelli, Everitt 2024, "Measuring Goal-Directedness", arXiv
  2412.04758. [REPORT: an AI-generated full-text report from alphaXiv; the paper was not read
  line by line.] Limits the report states: needs the ability to run policies in the
  environment; sensitive to the choice of variables; may be costly to compute.
- Kenton et al. 2022, "Discovering Agents", arXiv 2208.08345. [PART: the defining sentence
  and the passage on mechanism variables only, lines 150 to 160 and 380 to 470 of the
  extracted text; the rest not read.]
- Kolchinsky and Wolpert 2018, "Semantic information, autonomous agency, and nonequilibrium
  statistical physics", arXiv 1806.08053. [REPORT: AI-generated full-text report.]
- Larooij and Törnberg 2025, "Do Large Language Models Solve the Problems of Agent-Based
  Modeling?", arXiv 2504.03274. [REPORT: AI-generated full-text report.]
- Yamamoto, Okada, Uchida, Sasaki 2017, "A norm knockout method on indirect reciprocity to
  reveal indispensable norms", arXiv 1703.03943. [FULL main text and supplementary tables as
  extracted; figures not seen.]
- Karvonen et al. 2025, arXiv 2511.20621; Song et al. 2024, arXiv 2407.10457; Wang and Wang
  2025, arXiv 2503.16974. [ABSTRACT.] Non-determinism of model outputs.
- Fontanari, de Oliveira, Campos 2023, arXiv 2308.07122. [ABSTRACT.] The response-threshold
  model. The removal experiments on social insects are from memory, not opened.
- Riedl 2025, arXiv 2510.05174; Vinitsky et al. 2021, arXiv 2106.09012; Gupta et al. 2025,
  arXiv 2510.14401; Anthis et al. 2025, arXiv 2504.02234; Zhou et al. 2024, arXiv 2403.05020;
  Orseau, McGregor, Legg 2018, arXiv 1805.12387; Biehl and Virgo 2022, arXiv 2209.01619; Xu
  and Rivera 2024, arXiv 2410.04683; Albantakis 2017, arXiv 1705.10854. [ABSTRACT.]
- Ashery, Aiello, Baronchelli 2025 code repository, README only. [PAGE, 2026-11-11.] It runs
  models locally or through a hosted interface, and includes a minimal non-language-model
  naming game. Licence not checked; no code downloaded.
- Not found on Emergent Mind (not on arXiv): the primate policing-removal study I recalled
  from memory. Not cited as evidence.
