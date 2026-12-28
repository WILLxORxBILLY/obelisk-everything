# F-outside-007: outside problems and papers

Ids below are short for F-outside-007-NNN.

## What this pack is

- Three outside papers: Simoncini's survey of matrix equation solvers (7 Dec 2026), Natur and Pereg on quantum channel simulation (9 Dec 2026), and Nayak on quantum automata (1999).
- Research notes from four folders: `obelisk-audit522`, `obelisk-coverage-20261220`, `obelisk-final-20261220`, and the paper texts in `obelisk-alpha-trajectory-20261220`. The P35 note is dated 16 Nov 2026, before Thanksgiving, so take it with a large grain of salt.
- Outside papers are labelled `unclear` (human authors, not Billy). The notes are `ai`. Nothing here is Billy-typed. P35 reports a button answer from "Will" (027).

## What it says the algorithm is

It does not say. No text here states the Obelisk algorithm, or says it was run on any of these outside problems. "How the algorithm was used" is therefore "not shown" for every item below.

The nearest things are two procedures:

- A release compiler (011, 012, 013): join rows the contract forces together, draw an edge between rows that must differ, colour the graph, then minimise the joint state count.
- P35's halving search for a hidden pattern (028).

## Item by item

| Problem | Claimed result | Status and later correction | Algorithm use |
|---|---|---|---|
| Matrix equations (survey) | None by us. It lists ten open problems, such as solution decay, non-low-rank solvers, convergence theory (001 to 003). | Open | Not shown |
| Channel simulation with unreliable resources | Authors: inner and outer bounds; exact rate for one transfer task (004, 006) | Whether the bounds meet is open (005). Authors used AI help (007). | Not shown |
| Random access codes, quantum automata | Nayak: m at least (1-H(p))n; exponential states (008, 009) | Published, 1999 | Used as a tool in the memory note (010) |
| Reversible release with side information | Optimum is chromatic number plus 2^(T+1) per split vertex (015). One bit can cost 2,097,154 states against 3 (016). | Written proof plus small exhaustive checks. Priority not established (017). | Not shown |
| Quantum boundary retention | Exact dimension recurrence; a Majorana graph formula (018, 020) | Written argument, priority unresolved. Has stated failure cases (019). | Not shown |
| Proposals in a research memo (associators, lifts) | Three restricted answers; a counterexample to a converse (021 to 023) | No claim of new classification | Not shown |
| Problem 6.2 and HGP codes | Frontier written; budget-eight exponent only conditional on PK and HLL (025, 026) | Universal tradeoff open (024) | Not shown |
| P35, unknown pattern | At most k times log2 N questions (028) | Set aside in part (027). Audit says Restricted (032). Physical access unproved (031). | Uses no cone and shows no 45-degree gain (029, 030) |
| Finite audit results | For example, equal future costs means same free additions; hidden dimension rank D (033, 034) | Audit's own "Proved core" rating. Overlaps with prior work noted (042). | Not shown |
| Entropy correction; seven-bit encoder | Equality characterised; two AND gates optimal (043, 044) | Written. Lean proves only injectivity for the second. No priority claimed. | Not shown |
| Matching circuit | Exactly 24 AND gates (039) | Written lower bound with some Lean; does not settle HC4 | Not shown |

## Corrections and what is latest

- P35: the two-moment protocol is set aside. The later audit says the oracle is not realised by a one-moment observation (027, 032).
- An older seven-mode text is superseded (035). A W-value priority claim was removed (036).
- A circuit filter emptying its list does not rule out all circuits (037).
- J17: exponent 53 is replaced by 55 binary factors; the 84-bit price stands (038).
- Smallest palette first can be strictly worse than optimising dimension (014).

The notes dated 20 Dec are the latest in this pack.

## Contradictions

I found no flat contradiction between files. One tension: P35 calls its halving steps "Settled" inside a declared setting, while the same file and the audit set its two-time access aside.

## Limits on the evidence

- The audit sampled folders and did not read every proof (041). Its literature checks are not exhaustive (040). The coverage pass recompiled nothing (045).
- I ran no code and checked no proof or citation. "Proved" here is the sources' word.

## What I did not read, or could not settle

- I read every line of the pack. The long reference lists and formulas were read but not checked. PDF extraction garbles many equations in the three papers.
- The pack does not say why these three papers were collected. Outside the pack, `obelisk-alpha-trajectory-20261220/read.py` fetches them among about 16 papers; I did not read the others.
- Files cited but not in this pack include Grand150, `ORDER.md`, `RESPONSE.md`, the judgement CSVs and the linked Lean files.
