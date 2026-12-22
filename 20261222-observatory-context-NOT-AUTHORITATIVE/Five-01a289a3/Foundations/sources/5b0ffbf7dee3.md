# When does acquisition survive every detour?

Use the fixed graph update Reconstruction.turn. For linked charges X and Y the directed action X → Y toggles Y's links to the other neighbors of X. Acquisition means at least one previously negative comparison becomes positive. This need not create an independent information bit. The update and meaning of acquisition are model choices. Bare otherness supplies neither.

## The Unchanged Menu Theorem

If every positive comparison authorizes an encounter, a newly positive comparison authorizes a new encounter (opens). The original move remains available and repeating it undoes the acquisition. Different policies can even preserve the entire menu. In the five-site graph with A adjacent to everyone and extra link BC, permit a universal actor to act on a nonuniversal neighbor. A → B loses BC and gains BD and BE. A remains the only universal actor, so every permission stays fixed (Five.unchanged).

## The Four-Encounter Return Theorem

Classify every third charge by its two comparison answers to X and Y. The update exchanges 10 with 11 and fixes 00 and 01 (exchange). Let p count 10 witnesses and c count 11 witnesses. Permit a linked pair when p is odd and c is even. Every move acquires something and forbids its immediate inverse (Five.swapCount, Five.disables).

Initially A is linked to everyone. The other links evolve as follows.

| Move | Other links after the move | Gains | Losses |
|---|---|---:|---:|
| Initial | CD | | |
| A → B | BC BD BE CD | 3 | 0 |
| A → C | BD BE CE | 1 | 2 |
| A → B | BC CE | 1 | 2 |
| A → C | CD | 1 | 2 |

All four states return to the same named graph after a full circuit (Five.loop). By Obelisk.recovery_iff_constant_on_fibres every readout of this final graph alone conflates the idle and completed histories. An auxiliary record repairs this pair exactly when it separates them. Two values suffice and are necessary (Five.repair). No clock, move count or external trace is retained.

## The Isolated Witness Theorem

Allow arbitrary graph size. Require permission to depend only on adjacency, acquisition and which of the four witness types occur. No counts, identities, or links among witnesses enter the additional permission test. Given an allowed action, the immediate inverse is permitted iff an 11 witness exists (mixed). Indeed a 10 witness already exists. If both types occur, exchanging their populations leaves the set of types unchanged. Without 11 the reverse gains nothing.

Now test the action with one other neighbor of X at a time. Isolate all remaining positions, retaining only edges among X, Y and this witness. Require each test to produce a gain. This condition is equivalent to absence of 11 witnesses, hence to disabling the inverse for these rules (isolation, reduction). It is an extra universality demand on the witnesses. It neither follows from symmetry nor predicts which move occurs.

## The Persistent Link Theorem

If every permitted move in that class disables its inverse, each move adds links and deletes none (preserve, grows). Induction over arbitrary finite continuations proves persistence of every new link (persistent, forever). Walk uses the steps satisfying the inverse ban. If the whole policy satisfies the ban this covers every permitted continuation. The result extends to all finite prefixes of infinite paths. For a finite graph only finitely many strict steps are possible. A sustained arrow needs a further mechanism.

## The Ambiguous Origin Theorem

With only AB and AC present and two isolated sites, both A → B and A → C pass the isolated witness test. Both produce the very same triangle. Under the rule allowing gains without shared witnesses the link BC persists. By Obelisk.recovery_iff_constant_on_fibres the two histories have identical terminal readings for any function of the graph. Exactly one additional separating bit is required for the directed-action target on these two alternatives (Five.both, Five.author). Permanent acquisition alone does not authenticate a particular encounter.

Run ./check-detour.sh here with the optional v7 core path. The sibling participation-trace/reconstruction/Reconstruction.lean and v7 Recovery are read-only dependencies. The figure script uses Pillow and macOS Arial.
