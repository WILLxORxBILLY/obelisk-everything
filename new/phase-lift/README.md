# Twelve contacts are necessary in the stationary hidden-qubit model

**Computer-assisted theorem.** Uniform deterministic exact preparation of the four-mode cat from paired blanks requires at least twelve raw calls. Consequently an exact coherent comparator returning the data to the named wires, with arbitrary references, has the following bounds when combined with the [triangle construction](../triangle-decoder/README.md).

$$\boxed{12\le N_*\le38}$$

The hypotheses are those of the [ten-call impossibility proof](../phase-deadline/README.md). In particular a raw operation preserves both occupations, classically reports their XOR and applies the corresponding one of four arbitrary fixed unknown unitaries to the same hidden qubit. The controller has discrete paired preparations and operations, pair projections, discards, classical feedback and a finite decision tree. Arbitrary interleaving is allowed. No charged catalyst or matrix advice is supplied. This lower bound does not assume packets, balanced visits, a fixed causal order of named blocks or a limit on classical storage.

The key change is a **shared measurement equation**. A real controller cannot explain the zero outcome using one parity equation on past phases and explain the one outcome using another. [Proof of the lifting rules](PROOF.md) · [Exact replay](HANDOFF.md) · [Discovery ledger](LEDGER.md)

![Two disjoint sets of compatible equations for a single split](split.png)

## A decisive split

Before the last call take the ten-bit report prefix 341 and surviving phase indices $0,64,128,192,256,320,384,448$. Consider the split taking $64,128,320,384$ to report zero and the rest to report one. Each side is extended by a fresh phase bit. The completed report indices are 682 and 683. For either, four of the eight surviving phases are already good by zero evaluation. Thus strict majority has yet to be reached.

There are 128 possible linear parts of an affine equation inducing this split. Among the eight phases on report 682 the remaining four are in classes containing the pairs $(129,516),(257,1028),(641,518),(769,1030)$. The corresponding pairs on report 683 are $(384,1152),(385,1153),(896,1664),(897,1665)$. A functional taking different values on either member of a pair forces that class to be good. To escape, **all four pairs on each report** must be constant for the same functional. Sixteen candidates survive on the first side and 64 on the second. Their intersection is empty. [Split.obl](Split.obl) verifies the simultaneous test with native other, change and force. [example.py](example.py) reconstructs the classes and enumerates the masks. This is an abstract game case.

## Complete proof by reduction

Apply the putative comparator to paired Bell inputs and correct the answer to the standard cat. Use the [paired phase simulation](../phase-deadline/README.md) for eleven calls. Its averaged state is always a paired mixture and the surviving phases are uniform on an affine set. For each forbidden output basis bra the scalar history vector is a stabilizer vector. Under exactness its formal memory polynomial vanishes. The [modular and affine support tests](PROOF.md) group Walsh evaluations of all such identities exactly up to sign, with some equalities possibly left undiscovered. Zeros from impossible prefixes, from the implied phase mask and from any remembered split equation transfer within classes. More than half the surviving phases certified in this manner contradict the paired overlap bound.

The two recursions in [game.cpp](game.cpp) cover all controller moves. A true W state rules out an exact continuation. A missing bit in the auxiliary lose set rules out a continuation subject to that earlier split equation. Both implications follow jointly by induction, using W at a state before using lose there. The [counts](counts.txt) give true at both first-call openings. Case reduction to initial report zero is by sector exchange. This completes the exclusion. Forgetting the common equation makes the forced-opening check return false. That negative control concerns this verifier only.

## Uniform approximation gap

The [quantitative proof for ten](../phase-deadline/ERROR.md) also applies here. The extra certificates are implications of **polynomial identity**, and the enlarged phase equations follow from the simulated stabilizer circuit independently of physical accuracy. More explicitly, at any actual simulated split select its actual linear extension. If the current state's contradiction needs a helper bit, the child is followed with that bit. The lose recursion may forget the bit upon entering a true W child. The ordinary W split may then start a different constraint. Every selected outcome still has probability at least one half, every open step at most doubles the posterior, and free splits halve it. All terminal contradictions use strict majority. No equality-at-half shortcut is used.

Thus the simulated mass of good-phase misses is at least $2^{-23}$. On any such nonzero forbidden amplitude the formal polynomial must be nonzero, by contraposition. A normalized stabilizer vector has at most $2^{11}$ unit entries, costing a factor at most $2^{22}$ in squared amplitude. The circle integral of a nonzero Gaussian-integer polynomial entry of degree eleven on radius one half is at least $2^{-22}$. The maximally mixed initial qubit contributes another factor one half. The common unitary ensemble from the quantitative proof preserves all entry expectations simultaneously and Jensen preserves the squared lower bound, also after averaging controller coins.

For **every** eleven-call approximation some fixed unitary tuple gives cat infidelity at least $2^{-68}$, hence at least this much worst-case half diamond distance of the comparator. Shorter caps may be padded. The stronger $2^{-62}$ floor at ten remains intact. Neither number is an estimate of typical device error.
