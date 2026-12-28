# Report: pack E-studies-001

## What this pack is
Working studies from `3-studies/computation`, all AI-written. Only the two forcing studies (Dec 11 and 12) and the commutation README (Dec 17) carry dates. The rest has no date. Most of it is circuit-complexity work on HC4, S4 and SAT templates. Only a small part bears on the Obelisk algorithm itself. I read all 3,078 lines.

## What it says the algorithm is
There is no single procedure stated here. The pieces are these.

- **Otherness and charge.** Comparison changes compose in exactly one way, symmetric difference. Its pairing gives v6 otherness (001). The four charges are the Klein four-group, two bits (002). The study says this is only a representation, with no qubit or physics (003).
- **The decisive question.** Charge cannot separate two ports of equal charge. What decides is whether the two ways of exchanging one triple give the same port (004). Equal gives four ports. Unequal gives the rational harmonic line, so infinity need not be a premise (005, 006).
- **Language of questions.** A question is a function from realizations to Bool. The constructors are bit, read, other and change. Other and change are XOR and signed change. AND comes from comparing x with its signed copy (033, 034). Completeness is an existence theorem with no efficient search (035).
- **Cost.** A decision, a reusable record and a list of answers have different prices (053). Formation cost J_w counts paid change gates over a shared encoder of width w (036).
- **Wiring from readings.** Six ordered readings need four more. The extra turns do not let you forget order (015). Equal totals can hide different wiring (016). Build needed observables backwards from allowed continuations (017).
- **Runs.** Closed.obl was executed with 193 judgments claimed (046). The hc4 studies run checks through the pinned native engine.

## What it adds, changes or corrects
- The global charge rule fails over the reals. A local exclusion replaces it (007, 010).
- The universal and second studies are the newest charge material here (Dec 11 and 12). The work after that is complexity, not charge.
- Dec 17 correction: the nonuniform circuit class makes the Dec 14 theorem vacuous. The uniform Dec 12 argument survives (038).
- The eight surviving S4 quartets were later shown to fail at two gates (062). A finite S4 gain would not bear on P versus NP (064).
- Multi-cut rank cannot force superlinear size (025). The multi-restriction charge was falsified (see the labelled-relation and restriction-charge files, not claimed here).
- The 18-slot minimum is only for permutation updates (048). The .obl model does not obtain u from an unknown circuit (047).

The latest dated item is the commutation README, 2026-12-17. The newest content overall is the 2026-12-17 and 18 S4 deficient work. These are complexity studies, not the algorithm.

## Contradictions
- HC4 cost is stated as 9 to 14 in the frontier-cut and one-bit studies (045, 049) and as [9,15] in the kernel and mod-16 studies (057). The 14-gate witness probably explains the change, but the pack does not say so.
- Prototype narrower than the historical language (032, 040). The pack does not say which counts as the algorithm.
- The force README says the work answers four questions. Several are stated only as equivalences with the construction missing (039).

## Status of each study
- **forcing/second.** Question: what is the unique law for composing comparison changes? Result: symmetric difference, with the v6 pairing. Status: proved, Lean-checked per the log, plus finite checks. Supplied: all distinct port pairs available, undirected changes, endpoint differences only. Bearing: fixes charge fusion and otherness (001, 002).
- **forcing/universal.** Question: does equal-charge ambiguity force infinity? Result: either four ports or the rational harmonic line. Status: Lean for the four-name model, collision, scaling and real obstruction. Field models and closure are written arguments, not Lean (012). Supplied: exchange laws, charge compatibility on the triple. Bearing: removes infinity as a premise.
- **bsd-reading.** Question: what does an outside rank paper add? Result: a determinant-recovery and Majorana-wiring study. Status: computed and partly Lean. The outside paper is not verified (013). Supplied: the supplied frame, ordered Majorana setting, stated promises. Bearing: wiring and memory limits (015 to 019).
- **commutation-elimination.** Result: beta equals q exactly when a nonsingular form passes (021). Status: proved and computed. Open: efficiency (023).
- **completeness-pnp-cycle2.** Mixed proved and computed. Lean boundaries are stated. Many items are Python only (026 to 029).
- **force-complexity.** A report that gathers Dec 11 to 18 work. Status: existence theorems, equivalences, one correction.
- **hc4 studies and multi-cut-complexity.** Computed, partly Lean. HC4 stays open between 9 and 14 or 15. No superlinear bound (052, 054).
- **s4-compose and deficient.** Computed, with several exclusions. Result: 4,993 constructed circuits defeat affine tests (059). Open: unrestricted S4.

## What I did not read or settle
I read every line. Quotes are exact. I did not rerun any code. I could not check the outside paper or the Lean claims. I did not decide which version is the algorithm.
