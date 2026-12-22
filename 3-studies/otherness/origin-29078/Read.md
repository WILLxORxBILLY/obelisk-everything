# Which relation writes next?

[Explore all 62 registers](View.html) · [Lean](Origin.lean) · [Core](Minimum.out.json) · [Native enactment](Step1.obl) · [Run log](run.log)

## Correcting the previous interpretation

The seven-vertex survivor graph in [the earlier study](../witness-29078/Read.md) assumes named ports. Enumerating all 7! permutations gives 1, 2, 1, 1, 2, 1, 4 possible images of its prescribed successor under symmetries of the present graph, in order. At step 6 exchanging B/G or C/E leaves the input unchanged. Equivariance requires every input symmetry to fix the output. Therefore a rule on those surviving contacts alone cannot write that labelled successor. This study returns to the original graph and changes the observation model.

The [mobile origin study](/Users/will/open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/mobile-origin/POST.md) retains a physical spacer while eliminating the prescribed bond. Its [blind theorem](/Users/will/open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/mobile-origin/Origin.lean#L36) exhibits cancellation on balanced periods. [Clockless fold](/Users/will/open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/clockless-fold/POST.md) distinguishes removing a scanner from removing the phase condition. These motivated testing what actually carries the frame here. The binary result below is independent of those Hamiltonians. It uses neither their physics nor a claimed transfer of their proofs.

## The contact graph specifies its own circuit

Assume the [original contact law](../participation-trace/selector/Probe.lean#L168). A is the unique leaf, touching D. Remove A and D to expose a simple undirected graph R of minimum degree at least two. Write s for the subset of its vertices touching D. The only possible receiver is D. A cannot send because it has no common neighbor with D.

For an active candidate i and any active common neighbor j, each degree equals its degree in R plus one. The added ones cancel. Define

    Lᵢ = {j ∈ Rᵢ | deg_R j < deg_R i}
    enabledᵢ(s) = sᵢ AND [exactly one member of Lᵢ belongs to s]
    nextᵢ(s) = s XOR Rᵢ

Rᵢ is the neighbor set of i. A move changes only s, preserving R, the leaf and D. These equations apply at every size under the hypotheses. The same row provides both the comparison domain and the signed write by toggling existing contacts. A permission function alone need not specify equal-degree edges.

## Recover the circuit from pair responses

Use consistently identifiable ports. A pair probe activates exactly i and j and reports only whether any move exists. It reports one precisely on an edge of unequal degrees. The 28 probes force 13 edges. Exhaust all 2^15 subsets of the other edges, retaining exactly candidates whose unequal-degree edges agree with those answers. Exactly two survive. No degree sequence or preferred sender was given. Recording which end sends instead leaves one completion. A single extra anonymous triple probe BCE also distinguishes the two (20 of 56 triples do).

For reproducibility the following rows use low-bit order B,C,E,F,G,H,I,J. A chart names vertices, but neither completion is preferred.

|Graph|R rows|L rows|
|---|---|---|
|0|76 84 59 181 110 156 147 104|0 0 35 161 98 128 131 0|
|1|206 213 35 161 98 156 147 107|76 84 0 0 0 28 16 104|

The pair graph has just one nonidentity symmetry (B E)(C F)(G J)(H I), interchanging the completions. Thus the two graphs are isomorphic, but give distinct writes on the same ports. [Enumeration](anon.py) and [executable checks](run.py) use the earlier graph to generate the probe answers. This is a reconstruction experiment, with a supplied acquisition model.

## How an interaction reestablishes the frame

For each candidate k let V₀ contain every subset. Keep s in Vₙ₊₁ exactly when it has one permitted move and its successor belongs to Vₙ. The sets descend. Their common counts are 256, 123, 73, 52, 44, 39, 39. The fixed point gives exactly the starts with unique moves forever. Four moves here means four consecutive unique sends beginning at the source of the observed edge. It is a domain assumption, not a requirement to observe four moves.

|Required unique moves|Candidate-labelled first edges|First edges compatible with both|
|---|---:|---:|
|1|246|12|
|2|146|4|
|3|104|2|
|4|88|0|
|Forever|78|0|

At 118 both candidates take 118 → 229 → 121 → 234. Graph 0 then permits H alone, graph 1 permits C and H. Even the complete first edge cannot distinguish them under the weaker three-move promise.

For an observed edge s → t let m = s XOR t. The eight possible write masks include 59 and 206. Exactly one of these overlaps m oddly. The unordered pair is forced **among symmetry-exchanged legal write masks whose overlap parities are complementary on every possible write and separate the four-move arrivals**. All eight possible parity tests separating those arrivals are listed in run.log. No uniqueness over unrestricted encodings is claimed.

In this chart transmit b = parity(m AND 59). Equivalently carry the member of {59,206} with odd overlap. A change of chart exchanges the masks and complements the bit. Each completion and each resulting action relabels with it. The bit is an orientation relative to the pair, not a globally meaningful plus sign.

A general finite test gives this construction. Make the list of differences m XOR m′ whenever two admissible arrivals end at the same t but require distinct interpretations. A parity vector a separates them exactly when its binary inner product with every listed difference is one. Necessity and sufficiency follow by expanding the XOR of the two parity answers. A solution exists exactly when every zero-sum subcollection has even size. Indeed, assigning value one to each generator then extends consistently to a linear functional on their span and hence the ambient space. For a symmetry-exchanged pair add the equations a·(m XOR swap(m))=1. This last condition makes the physical choice transform with a change of frame.

Example at t=250 (CFGHIJ). Both completions visit it indefinitely. From 105 the write 147 gives b=1 and H must act next, giving 102. From 102 the write 156 gives b=0 and I must act next, giving 105. Zero additional bits cannot work. Core finds two fixed raw flip probes necessary, one parity sufficient. The bit costs an XOR computation and requires access to the write as it happens.

## Execution and limits

[Learn.obl](Learn.obl) derives the orientation from t and b, and refutes derivation from t alone. [All.obl](All.obl) compares that result to a degree-three Boolean polynomial obtained by elimination on the same 88 examples and executes both gated contact circuits. [Step1.obl](Step1.obl) and its successors read only eight current bits and the incoming mark plus constants. Every step emits the next eight bits and the next mark. The host passes these directly, with no side label. The 78 indefinitely continuing edges yield 62 distinct registers, closed under the map. These are attained registers, not a minimal automaton claim. The polynomial is a finite interpolation. No extrapolation beyond the admissible set is asserted.

At initial CFG both graphs allow one move. G gives EGHI with another unique move. C gives BCEFIJ with none. Requiring two moves suffices to initialize this particular run. At a general unmarked ambiguous start such as 250 no prediction of indefinite uniqueness breaks the symmetry. An arrival, extra probe or equivalent distinction is necessary.

Allowing ties breaks the result even with indefinite continuation. Both graphs permit 86 → 197 on viable paths. At 197 only E can act in one and only J in the other. Even the complete last edge fails in that larger domain.

[Lean output](lean.log) checks the finite threshold, stabilization counts, separation and necessity for the supplied two sets of row masks. The completion search, symmetry checks, minimum readings, polynomial and comparison with all 512 original ten-position menus are executable checks. The search and synthesis are host computations. The transition regenerates the distinction needed to interpret the circuit. It does not generate the contact law or the compiler implementation from nothing.

Run from this folder with `python3 -B base.py`, `python3 -B run.py`, `python3 -B view.py`, then `source ../witness-29078/env.sh` and `lean -j1 Origin.lean`. Core's first finite check uses a representative constant pair answer and BCE after Python checks all pairs. Remaining checks use all eight raw flip probes or the indicated parity. No frozen source is modified.
