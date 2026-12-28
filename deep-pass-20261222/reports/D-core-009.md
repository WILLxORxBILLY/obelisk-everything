# D-core-009

## What this pack is
It is one file: part 9 of 13 of `2-core-and-proofs/20261222-repo-obelisk-v6/WALL.md`, about source lines 71582 to 80490. It is a list of Lean theorem names, their axioms and their statements. It has no dates. All of it is labelled `ai`.

The task said the pack holds v6 and v7 documents. It does not. There is no v7 text here.

## The algorithm
This pack does not state one. It has no steps, loop, questions, start condition or finishing rule. It names objects and lists facts about them. So it cannot say how v6 runs, or how v6 differs from any other version.

What it does fix, as theorem statements:
- **Cone and pairing field.** Its determinant is (1-h)^2 - r^2. Positive means interior, zero means lateral interface, and the field vanishes at apexes (003 to 006).
- **Mirrors and rotation.** For n of 5 or more, the two pairing mirrors generate an infinite group, and the pair rotation never returns to the identity (001, 002).
- **Repair** swaps the x and z coefficients of a binary form (007). One sign relation picks out the Ising value d^2 = 2 (010).
- **A quadratic law** follows from a transitive compact group on a gauge (009).
- **Memory.** A common model exists exactly when 4 <= 1/a^2 + 1/b^2 (021, 022). Three states reach size 2/3 at most (023). Two reflections at angle pi/m need m states (024). Hadamard matrices decide when n+1 states suffice (025). A current boolean is not enough memory in the approval example (029 to 031).
- **One bit.** The bound is attained exactly when P Q P = P/2 (039), which gives a quadratic cone (040).
- **Information.** Each message bit adds at most log 2 of shared information (034, 035). There are splits for coarsening and Markov approximation (036 to 038).

## What is proved, and on what terms
These are listed as Lean theorems. I did not build or check anything.

Most list only the three standard axioms. Some are conditional:
- Cited hypothesis ZSMV Eq. 4.4: the Ising and fold-cost entropy results (013, 014).
- Two cited physics hypotheses: entanglement equilibrium (015, 016).
- External computer certificates: the design gap and `DesignOptimum` (017, 018). `DesignOptimum` is therefore not proved outright here. `ExteriorBank` is reduced to a bank of entries that is itself assumed in that statement (019).
- "Blind over time means zero" appears only for cone sizes 3 and 4 (012). This is a finite result.

Several names are short lemmas with modest content, such as `harmonic_forced` (011). A theorem count would overstate the number of results.

## What runs
Nothing is shown running. There is no code output and no build log.

## Corrections and withdrawals
The pack records no withdrawal or retraction. It does contain negative theorems that rule out some constructions (046 to 049). The file does not say which earlier idea, if any, each one answers. Do not read them as retractions.

## Latest statement
The pack has no date, so it cannot settle which statement is latest.

## Contradictions
I found none. The sufficiency and necessity results for common memory agree (021, 022).

## Not read or not settled
- I read every part of the pack. Lines 1 to 1900 I read as they are. The rest I read in a condensed copy: long namespace prefixes removed, each statement joined onto one line, and the standard axiom list shortened. Quotes come from the source file.
- The last statement (`OptimalWitness.contrast_factor`) is cut off where part 10 begins.
- "Definitions locked" names (`CommonModel`, `DesignOptimum`, `repair`, `luders` and others) are not defined in this pack. My plain-English readings of them rest on the statements only.
- Outside the pack: while checking quotes I saw the top of the same WALL.md. It says the file is script-generated, that `lake build` fails if a statement changes, and that certificates are bounds not checked in the Lean kernel. It also points to `OPEN.md` and `archive/PROVED-archive.md`. I did not open those.
