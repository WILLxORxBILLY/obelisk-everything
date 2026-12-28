# I-older-rest-037

## What this pack is

One file, part 1 of 2: `records/runs/20261111-seal/lean-records-logs/reproduce-final.txt` from the obelisk-theory repo. It is the output of a script that rebuilds the Lean proofs and lists which axioms each item uses. The date 2026-11-11 comes from the folder name. This is before Nov 26, so take it with a huge grain of salt. The speaker label "ai" marks it as machine output from AI-written code; nothing here is typed by Billy.

## What it says the algorithm is

It states no procedure. There is no loop, no start condition and no finish test. It is a list of theorem names. Full statements are printed for only a few share-recovery results (020, 021). For everything else, what a theorem says is my reading of its name.

The mathematical model the names describe:

- Places in a cylinder around a cone, with the right angle singled out (006, 007, 039, 044).
- An "interior share" for places, with gaps under several candidate drawing rules: hull, shadow, sector, sweep, reach and tent (011, 012, 014, 045).
- Five kinds of move: slide, toward, down, turn, rise (040).
- Cone dynamics with a setpoint, a gap and half widths (025, 026).
- Persuasion, stale fact versions and content (030, 035, 036).

## Where December ideas show up early

- **Cone.** Present throughout (006, 007, 044).
- **Recovery.** Two different things. A real printed result: a single place's share fixes its departure divided by one minus height (020, 021). Also theorems named `recovery` in an interior-dynamics module (017). The log does not say what those mean.
- **Charge.** `chargeStep`, `charge_iterate` and `stored_charge` (016, 043), next to memory, dormancy and feedback-loop results (018, 019).
- **Force.** Only logical "forces", as in `gated_fixed_forces` (015). No force logic.
- **Otherness, the record test, the language.** I saw no theorem name for any of these in part 1. "Window outcomes" (absent, inoperative, unsigned, reading) may be a distant relative of a record test (004). That is a guess.

## What it corrects, or records as failing

- Cell bookkeeping by departure, and by tilt under the hull rule, fails (009).
- A single move can raise the share while the hull gap falls (008).
- H1 does not imply the expression reading (010).
- The sector rule can raise on a downward move (013).
- Reach sits inside sweep, not the reverse (014).
- Closure rules and hereditary rules are not the same class (012).

## Dropped or side ideas

- An "older encoding" of placement with a fixed ray (005).
- A "badGate" that meets the stated gate conditions but fails a zero condition (027).
- Three candidate potentials kept side by side: dep, rel, room (033).
- Persuasion needing two persuadable parties, and unpersuadable agents (028, 035).
- Order dependence outside but not inside (034).
- Which node-level aggregates have a law: mean and sum yes, majority, max and threshold no (037).

I cannot tell from this log which of these were later dropped.

## What "proved" means here

The main build completed (003). Most items use only the three standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); some use fewer or none. I saw no `sorry` and no error line in part 1. The warnings are deprecation and style lint. A clean build shows the Lean statements follow from those axioms. It does not show the statements mean what the names suggest, or that anything runs as an algorithm. The build root does not import the out-of-root modules; they are built separately (002). The olean cache step was skipped; the log says the build then uses prebuilt files already on disk.

## Contradictions

None found inside this pack.

## What I did not read, or could not settle

- I read the pack through a filtered view. I did not read the 574 lint warnings and their help text one by one. I counted them by type.
- Axiom-report rows with the three standard axioms were packed into lists of names. I read the names, not each row.
- Part 2 of the log is not in this pack.
- The Lean source files are not in this pack, so no theorem statement beyond the printed ones was checked.
