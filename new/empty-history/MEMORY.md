# Can an endpoint bear witness to its own making?

## Remove the last assumption about residents

[Passive.obl](data/Passive.obl) starts with the same E₈ table as [Tree.obl](data/Tree.obl). In the initial basis form the eight expressions with masks 1,255,212,252,240,32,192,126 using only other. Their entire comparison table equals that after the nine hits. The Rust force checks compare every row. Reversing the judgements fails. The expressions were obtained by replaying the shortest word on unit columns, collecting XOR terms and cancelling duplicates.

This works for **every** finite replacement word. Maintain one column per current resident in the original basis. A cold turn preserves it and a hot turn adds the actor column. Induction gives a simultaneous list of passive terms at every cut. This costs n² bits of coefficients and O(n) bit operations per issued hit given the contact bit, plus any contact computation. Output expansion uses at most n(n−1) binary other operations. There was actual work to discover and evaluate the terms. The counterexample concerns zero *resident replacements*. It gives no way to compute without execution.

Thus removing fixed residency destroys the nine-hit retrospective implication even with a known initial tree. The input question must specify what stays in place when a function of a register is observed. Merely changing the readout can change the charge of the displayed list.

## Exact reversible price for detecting an empty word

Take any nonempty set R of eligible initial base states. Consider legal words of up to H effective hits starting anywhere in R, including every prefix. Legality and the base transition depend on current base and action alone. A restart at any later eligible cut with a fresh register is allowed. The detector sees only final base and register. It must answer whether the word was empty, at every allowed stopping point. No external clock, path, incoming action label at readout or privileged start identity is available. For each fixed action, base transitions are partial injections and register updates at each base are injective on legal inputs. The register cannot alter the base, filter acts or restrict stops.

**The least register cardinality is the maximum number M of visits to R on a legal path of at most H hits, including the initial cut.** Equivalently the fixed binary storage price is ⌈log₂ M⌉. This excludes the readout and membership circuitry, control and a clean initial register.

* Lower bound. Consider a maximizing path. Restart the register in its ready value at each eligible cut and compare all these suffix runs at the common end. If two end registers agree, cancel the common tail step by step by injectivity. At the later cut the earlier run, already nonempty, then has the ready register of the newly started run. Their bases also agree there, contradicting correctness. Thus M distinct values are required. This argument only needs cancellation of the common register tail.
* Attainment. Start at zero. Increment modulo M on each arrival in R, including returns to the same base. With a known action and final base the increment can be undone and the predecessor recovered when defined. At most M−1 increments occur. Report empty precisely at a base in R with register zero. A positive path ending outside R needs no increment to be recognized.
* More generally a finite register works for unbounded duration exactly when visits are uniformly bounded. In a finite graph, unbounded visits are equivalent to a positive cycle through an eligible state. If a transition preserves the base but counts as an act, it contributes a visit too.

| Eligible initial base | M at horizon H | Attaining word |
|---|---:|---|
| Any table in the component | H+1 | Repeat one hot direction |
| Only the labelled cube or its shape | 1+⌊H/2⌋ | Repeat one hot direction |
| Only the labelled tree or its shape | H+1 | Use a leaf as actor repeatedly |
| One exact ordered resident basis with a hot pair | 1+⌊H/2⌋ | Repeat that pair |

At the cube each directed hit adds two edges since the actor has degree three and no common neighbour with its recipient. At a tree leaf the hit changes a resident while preserving the comparison table. A hot hit always changes the exact basis, and the second identical hit restores it. [memory.py](memory.py) maximizes visits on the whole quotient by dynamic programming through H=64 and exhibits wraparound failures with one fewer counter value whenever M>1. The proof for all horizons is above. The finite search takes O(H·arcs) time and O(classes) working integers beyond graph storage and outputs.

[Sticky.obl](data/Sticky.obl) instead synthesizes a one-bit irreversible update from a performed-hit input and previous flag. Its formula is equivalent to other(other(prior,hit),change(prior,hit)). The old value cannot be recovered even given the hit. The input and ready state are additional physical resources. The update cannot supply its own input. This prices an answer to one question about a past, far less than preserving the ordered word itself.

## Waiting for the first action

On an autonomous deterministic complete state s, if one silent update sends s to s, iteration stays there forever. If the device waits and later acts, some relevant state changed, an external input arrived, or the law was outside this deterministic model. A rule with no fixed point still needs an application. On an unlabelled cube even the first individual directed choice is obstructed by symmetry under the hypotheses of [SELECTION.md](SELECTION.md). Requiring a maximal progress history or interpreting an available distinction as a performed test excludes the empty explanation by a separate premise.

[Empty.lean](Empty.lean) checks the local Boolean rules, the finite charge-change implication, double-hit indistinguishability, the register cancellation lemma for two ordered cuts, arithmetic nonwrap, deterministic stasis and fixed-choice necessity. [Axiom report](Empty.log). The graph enumeration, identification of the source algebra, physical interpretation and full cardinality argument are outside Lean.
