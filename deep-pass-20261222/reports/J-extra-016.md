# J-extra-016

## What this pack is, and its dates

Lean text from the `core/Guardrails/ObeliskV6/` folder of the obelisk-v6 repo copy (snapshot folder 20261222). No file carries a date. The speaker label is `ai` (code and compiler printouts).

Almost all of it is printed definitions: `info: def ...`, structures and inductive types. It holds no theorem statements, proofs or axiom lists, apart from a few automatic equation lemmas (Forms/Enum, Fusion/Convolution). The files cover Bridges (most of the pack), Cited, Cocycles, Forms and Fusion.

Context from outside the pack: the top-level `Guardrails.lean` says these files pin exact printouts so that `lake build` fails if a definition changes (J-extra-016-043). So a definition here is frozen. That says nothing about what has been proved with it.

## What it says the algorithm is and how it works

The pack never states "the Obelisk algorithm". It has no loop, questions, start condition or finish condition. The nearest procedure-like objects are these.

- **Adaptive protocol.** A finite tree: act, see an outcome, choose the next subtree, and finally read an effect (007, 008). A representation lets a larger carrier stand in for a boundary state, provided steps and observations agree after retraction (009, 010).
- **Same predictions.** Two diagram combinations are equivalent when every protocol and outcome record gives the same result (011, 012). This is an operational definition of what can be remembered.
- **Ising instance.** Five action kinds, two of them steered by the outcome bit (013, 014). Separately, Gram equivalence identifies formal sums that no probe can tell apart (015).

## What it adds, changes or corrects

It corrects nothing and records no retraction. There is no later or earlier statement inside the pack to compare. What it adds is precise definitions.

- **Language.** The four names neither, is, is-not and both are the four elements of Z2xZ2 (001). A second indexing places them on ports (002). A small first-order language of terms over numbers is defined (005, 006). "Words" appear as sign-and-generator products (003, 004).
- **Core and cone.** A positive cone in a spin factor (020), a point "reading" a vector (021), a remainder element (022), a determinant t^2 - x^2 - z^2 (023), forward flow points (024). The setpoint ratio and a named cell with h = 2/29 (018, 019).
- **Otherness-adjacent.** A diagonal "escape" definition: a change that no table can absorb (026). The word "otherness" does not appear; the link is my reading.
- **Memory.** memoryValue = 4/d^2, the allowed spectrum, and what counts as a consistent two-channel memory (016, 017, 036).
- **Shadows.** Chance tables made from matrices (028 to 030).
- **Finite group and boundary machinery.** Mirror, swap and quaternion extensions, Lagrangians, gapped boundaries, certificate checkers (038 to 042). This is the bulk of the pack.

## Things to watch (matters for any "proved" label)

- Several "Cited" results are only implication shapes over abstract placeholders (031 to 034). A theorem that takes one as input is conditional on it. The placeholders do not by themselves tie the hypothesis to the physics named.
- `RobinsonHard` and `MinimalBoundaryClassification` are stated here as propositions (035, 037). The pack does not show whether they are proved, assumed or left open.

## Contradictions

None found. Some names are reused for different objects (two `Matching` structures, two `Omega` functions). They sit in different namespaces.

## Pointers to things not in this pack

`Obelisk.*` base definitions (points with r, θ, h; ports; distinctions; diagrams; chance tables), many certificate tables (for example `eqC3`, `cbarTable`, `piece0` to `piece15`), and the theorems that use these definitions. Some bodies are elided by Lean as `⋯` or `._f`, so recursive functions cannot be reconstructed from this text.

## What I did not read, or could not settle

I read the whole pack, lines 1 to 8741. The long certificate lists and repetitive printouts were read quickly, not checked entry by entry. I ran no Lean, so I cannot say the build passes or that any checker returns true. I did not compare these printouts with the source modules.
