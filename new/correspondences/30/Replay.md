# Evidence, prior work and replay

## Source ledger and status

The isolated Papers branch continues the [provider checkpoint 7ccb1c6e](https://github.com/WILLxORxBILLY/obelisk-everything/tree/7ccb1c6eae946274bf2ea96bed19d0a17e8fcb61/new/correspondences/29). The local mirror 76983efc has the same verified complete tree de00a7e92eb944176a2a937bc03952b0604e1b55. [sources.tsv](sources.tsv) records revisions, paths, Git objects and individual SHA-256s. [Target29.obl](Target29.obl) is an unmodified copy of 29/Repair.obl for offline checks. [First checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/9041a81f20d89cc7b28aecb93b4121dd91870925/new/correspondences/30).

* Reg, Guide and Dict at d92abba4 and F1–F22 are the source of the [32 words](../27/Register.md). F2 otherness, F5 relative axes, F7 fusion, F8 comparison, F9 change, F12 formulation, F14 equality distinctions, F15–F16 fibre tests, F18 turn, F19 crossing and F20–F22 continuations suffice for the reasoning. No new primitive, probability, signed phase or Hilbert interpretation is assumed. A1 execution and A2 selection are not obtained from an algebraic identity.
* S12 §4.1 gives the December 21 protocol as reconstructed in the Algorithm walkthrough. Strip away the tag, keep the 84 requested answers, find a collision on label 4, then acquire a distinction that splits the required fibres. Reapply after composition. A second bit is needed for the literal predicate in the returned-probe model. S14 is the premise ledger. S0–1 and Six11 anchor the shared composition and Algorithm handoffs.
* Fixed0–2 distinguish address calibration, storage and coherent access. Fixed3–6 distinguish reset, continuing memory, a locator and a token. The [material intervention](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/LOCATOR.md) of the peer proof is absent in this model. The swap obstruction is inherited. The earlier 27 qubit result has a separate physical access law. It does not install these binary frame actors.
* The [gln charged-bit definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/Defs.lean#L10-L32) supplies the original indexed-flag motivation through [29 Orbit](../29/Orbit.md). Only the explicit finite index problem is used here. No number-theoretic theorem is required. The ability of a flag **index** to serve as an actual resident binary profile is proposed and conditional. The role of the calibrated probes and the absence of physical certification are essential.

## External comparisons

* [H. Van Maldeghem, Ten Exceptional Geometries from Trivalent Distance Regular Graphs, §4.3](https://cage.ugent.be/~hvm/artikels/116.pdf) already identifies the antiflag geometry and its real barycentric obstruction. This pass uses 29's chosen assignment as its continuation.
* [G. J. Janusz, Parametrization of self-dual codes by orthogonal matrices, Theorem 19](https://doi.org/10.1016/j.ffa.2006.05.001) gives the binary orthogonal group structure including the small permutation cases and the weight-four transvection. The four-coordinate obstruction is an application. We use the residual stabilizer to price individual openings against an anonymous sweep interface.
* [Dehaene and De Moor](https://arxiv.org/abs/quant-ph/0304125) and [Rengaswamy et al., §III-A](https://arxiv.org/abs/1907.00310) are prior work on binary symplectic representations and transvection synthesis. The turn formula, binary Clifford calculus, elementary quadratic degree argument, Gram factorization, reversible cleanup, decision-tree recursion and elimination are established tools. Our exact receiver, separation-to-inversion theorem, counts and access prices are derived here under stated hypotheses. The targeted source search does not establish international priority.

## Verification receipt

Unzip [the archive](release/Obelisk-Correspondences-30.zip) and compare its [digest](release/SHA256SUMS). Enter Obelisk-30. Keep Python assertions enabled. All listed release tests exited 0 in this environment. The two deliberate native mutations exited 2 as required.

~~~sh
python -IB replay.py
python -IB pack.py
~~~

Python 3.12.14 with its standard library suffices for the portable pass. It compares the inner manifest, previous native target columns, exact controls, generated circuits, HTML and vector plate. The second command rebuilds the ZIP with fixed metadata. Byte equality requires compatible compression. The original external repositories and compilers are excluded.

Set REPO to an Obelisk clone with the 45 pinned historical objects, LEAN to the Lean 4.24.0 executable and OBELISK to the pinned Rust reader from [27](../27/Replay.md). Run replay.py again. Each optional dependency is independently detected. The reader binary used here has SHA-256 2c5b851da6d42f8bc592162f5541f6a03eaa8c0b44d48a1b5d93e1401e528603. Separate controls can be run from this directory.

~~~sh
python -IB frame.py
python -IB banks.py
python -IB native.py --native
"$OBELISK" run Target29.obl
"$LEAN" --trust=0 -DwarningAsError=true Echo.lean
python -IB browser.py
~~~

* [frame.txt](frame.txt) includes all slot permutations, inversions, braid return, the full one-sweep linear menu with complements and two exact decision-depth controls. [banks.txt](banks.txt) covers all subspaces in dimension six and all minimum successful four-slot banks. The proofs for unbounded sizes are mathematical arguments in Rigidity.md.
* [native.txt](native.txt) records 10 and 9 new successful judgments, then the test harness rejects collapsing the second comparator and duplicating one slot reading. The pinned 29 program also passed six old judgments. Inputs to the native programs are enumerated test worlds. Direct lookup of an unknown frame number is unnecessary in the mathematical transducer. The interpreter does not contact a physical frame.
* [Echo.lean](Echo.lean) uses only Std. The general collision and adaptive lifting lemmas have no axioms. The canonical 28-case kernel check uses propext, with no sorry or native_decide. The correspondence from indices to the packed inputs is independently compared by native.py. The arbitrary-dimensional rigidity proof, resource lower bounds and material argument are not fully Lean formalized.
* [Atlas.html](Atlas.html) opens offline. The optional browser check uses Playwright 1.62.0 and Chromium 156.0.8078.79. It checks 168 trajectories, three reference banks, all 256 twin probes and mobile controls. [Plate.svg](Plate.svg) is the static vector version.
