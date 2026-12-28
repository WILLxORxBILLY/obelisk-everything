# Orchestrator probes (2026-11-25)

Source marks: [read] primary text read; [abstract] abstract or excerpt only; [memory] unverified.

## Probe 1 — selection among competing units

- **Co-Scientist** (Gottweis et al., arXiv 2502.18864, 2025) [abstract]. Multi-agent system that
  generates, critiques and refines hypotheses; second stated contribution is "a tournament
  evolution process for self-improving hypotheses generation". Units compete pairwise and the
  ranking drives where compute goes next. Human scientist supplies the goal.
- **Darwin Gödel Machine** (Zhang, Hu, Lu, Lange, Clune, arXiv 2505.22954, 2025) [abstract].
  "maintains an archive of generated coding agents"; samples from the archive, makes a new variant,
  keeps it. Abandons proof of benefit: "empirically validates each change using coding benchmarks".
  Keeps low performers as stepping stones; reports this beats variants without the archive.
- Reading for the design: both systems (a) keep every variant addressable, (b) rank by a check that
  is not the author, (c) never declare a final winner. That is the same shape as "expressions
  contend, tags are awarded by a standard, mature ones keep contending".

## Probe 2 — the quantum framing and probability zero

- **Mathematics (no source needed).** In a continuous probability space an event of probability
  zero can occur (every single outcome of a continuous variable has probability zero). Separately,
  an amplitude that is zero at one moment can be nonzero later under unitary evolution. Both
  support "p = 0 is not 'cannot happen'".
- **Hoffman & Prakash, "Objects of consciousness"**, Frontiers in Psychology 5:577, 2014 [read,
  first 100k characters]. Defines a conscious agent as a tuple of measurable spaces (X, G) with
  Markovian kernels P (perceive), D (decide), A (act) and a counter N. This is a measure-first
  definition of "agent" by its kernels, close in form to the program's own measure-first framing.
  The portion read contains no passage on probability zero.
- **Hoffman on probability zero** [abstract, via search]. The claim attached to his name is that
  the probability that perception is veridical is zero (Fitness-Beats-Truth theorem, Prakash et al.,
  Acta Biotheoretica 2021; limit result in Prakash, Fields, Hoffman, Prentner, Singh, Entropy 2020).
  A 2026 critique in AI & Society argues the argument does not establish zero probability.
  NOT VERIFIED: a direct statement by Hoffman that probability zero does not mean impossible. It is
  a standard measure-theoretic remark and consistent with his limit result, but no primary text
  with those words was reached.

## Tools
Lune paper search: quota exhausted (0 calls ran). Firecrawl: out of credits. arXiv API: returned
empty. WebFetch and WebSearch worked.

## Probe 3 — the human–LLM dyad

- **Vaccaro, Almaatouq, Malone, "When combinations of humans and AI are useful"**, Nature Human
  Behaviour 8(12):2293–2303, 2024 [abstract, via search]. Meta-analysis, 370 effect sizes from 106
  experiments. On average the human–AI combination did worse than the better of the two alone, and
  better than humans alone. Losses concentrated in decision tasks; gains appeared where the human
  alone beat the AI alone. Counter-case for "agent = dyad": pairing is not automatically better,
  and it is weakest exactly where the pair is asked to judge. Implication: the dyad should produce
  the expression, and something other than that same dyad should award its tags.
- **Equational Theories Project** (Tao et al., arXiv 2512.07087, 2025) [abstract, via search].
  Settled all 22,028,942 implications among 4,694 equational laws by mixed human and machine work,
  coordinated through Lean, GitHub pull requests and a blueprint. Machine-generated results were
  the largest source by count; Tao reports modern AI tools played a minor role next to older
  automated provers. The kernel, not a person, accepted each contribution.

## Probe 4 — grounded standing, verified by computation (not by citation)

Ran the standard grounded labelling (an item is IN when all its attackers are OUT, OUT when some
attacker is IN, repeated to a fixed point) on four cases, stdlib Python:

| Case | Result |
|---|---|
| A and B attack each other | neither stands; both undecided |
| C attacks B, B attacks A | C and A stand, B does not (A is reinstated) |
| A and B attack each other, C attacks B | C and A stand, B does not |
| 500 items, 2,000 random attacks | 0.001 seconds |

So under grounded standing an unreconciled mutual conflict removes standing from both sides until
a third record breaks the tie, a beaten item comes back by itself when its attacker is beaten, and
cost is not a consideration at this repository's size. This matches the owner's rule "must not
conflict or must be reconciled" without needing a person to rule.
