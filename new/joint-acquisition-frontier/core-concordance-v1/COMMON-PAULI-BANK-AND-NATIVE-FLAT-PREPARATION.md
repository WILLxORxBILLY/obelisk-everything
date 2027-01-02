# Core LIII — Complete common Pauli bank and native flat-state preparation from actual charges

## Closing a concrete preparation gap
Core LII certifies a full common coherent selector in the canonical 256-level real representation. Core XLVI's anchor test needed a known flat preparation and exact phase mask, which were explicitly additional interface assumptions. This result derives both from actual charged quarter words **in that same representation**, not from a supplied Fourier gate. It supplies a complete common 8-binary-coordinate X/Z bank, and a flat state on each prefix size 2^k, k=1,…,8, from one known basis ray in precisely k chosen native quarter operations. It is a constructive algebraic route to the 16-level (k=4) conditional reset test. Physical installation, preparation of the first basis ray, private entropy, and independently grounded detector are still not deduced from the abstract grade table.

## 1. Neutral operators from two actual charged labels
For X_i use the pure right address (0,2^i). For Z_i use the pure left address (a_i,0) where the E row maps a_i to mask 2^i. The exact admissible charged decompositions below have s+t equal to that neutral address and signed product J_s J_t=−J_(s+t) in both E and U. The all-positive chronological word s,s,t,t,t,t,t,t realizes +J_(s+t) exactly: R_s²=J_s and R_t⁶=−J_t; the two commute. No sign or global scalar is silently discarded.

| i | X charged pair | Z charged pair |
|---:|---|---|
|0|37992,38248|12298,12316|
|1|37992,38504|12293,12332|
|2|36968,37992|12297,12352|
|3|37992,40040|12298,12428|
|4|9482,13578|2577,2672|
|5|6661,14853|1320,1466|
|6|12298,28682|37992,38140|
|7|14597,47365|26772,26876|

The X words already enact identical bit flips on both full 256-level label spaces. For the Z bank, surround its 8-quarter word by the **same 86-quarter intrinsic selector from LII**, before and after. In E the selector is +I; in U it is +P_C and its own inverse. Thus the conjugated U Z address is C(a_i,0), whose physical comparison row is exactly the E row. This realizes literal identical coordinate signs in both charts, with common phase + and 180 positive quarters per Z generator. All 16 canonical generators, each of 256 basis vectors and both charts, pass exact integer-amplitude validation (8,192 full vector cases). The resulting standard Pauli relations on the 256-level label representation are a consequence of the actual constructed operators. No claim of an installed quantum computer follows from the representations.

## 2. Actual common flat preparation without supplying a Fourier primitive
The eight direct charged axes
    (259,515,1027,2051,4099,8195,16389,32777)
have right shifts 1,2,4,…,128 and left comparison rows that are exactly equal in E and U. Thus under the coherent real quarter representation R_s=(I+J_s)/√2 these are identical mixers in both charts. Starting at |0⟩, after the first k quarters the support is precisely the low-k-bit subspace, all amplitudes ±2^(−k/2). Proof by induction: the next right shift is outside the previous span, so the two parts of (I+J_s)|ψ⟩ have disjoint support and equal magnitude. No cancellation or assumed flat initial state occurs. Signs are generated automatically by the native β form. Complete exact amplitude evaluation for every prefix validates the common state.

For k=4 this gives a flat 16-ray superposition in four native quarter operations. The 16 distinct phase masks on those four bits yield orthogonal states by elementary character orthogonality, regardless of the deterministic signs of the flat state. Uniform private mask selection gives the tracial state on the slice. For k=8 this gives all 256 orthogonal preparations. This supplies the actual algebraic known-flat preparation invoked in XLVI, provided the tested physical bank is this installed slice and the remaining degrees are independently accounted for.

For every nonzero pure left address a, exhaustive catalogue enumeration also finds at least 3968 ordered compatible negative-product pairs, so its normalized common phase mask can be issued as one eight-quarter neutral word surrounded by the same selector, at most 180 quarters, not 8 separate selector sandwiches. The script's explicit bank is sufficient even without that one-mask optimization. These are upper costs, not physical contact tariffs or absolute word optima.

## 3. What is and is not complete
The same original pairing-derived grade alphabet now constructs an identical canonical X/Z bank and a common coherent flat preparation on an explicit 256-level representation; this relates the force algorithm, native charge, quaternionic selector and critical binary exponent to the exact physical-anchor test in XLVI and the Claude/Codex quaternionic result. If enacted coherently, four private random bits are enough for the known-flat 16-level reset calibration. A reference-signed phase map need not be assumed for this application.

The construction does not derive a Born probability rule, guarantee the actual physical carrier, independently supply the private random setting source, or prove that the 256-level representation has been implemented by the existing 16-level physical bank. A complete native universal computation claim would additionally require the non-linear/coherent control, fault and physical occurrence contracts. The complete original 32-word no-go against wholesale substitution remains valid; nothing in this algebraic preparation proves a named physical store exists.

## Replay
`node core53-common-bank-and-preparation.js` reconstructs the 86-quarter selector, the exact charged pair factors, all basis operations and flat states on every prefix. Integer arithmetic only, no numerical phase approximation, no new Lean/Rust compilation or hardware run.

Pinned LII `8b062e519bc9bc8ceb77fe68ce6c92ec8990fde3`; XLVI `a1bfbcbbf2cdbf12c4d88bdfd6e37f47d085b76e`; original signed bank through LI; physical reset threshold peer b84c4eef7eb3814eacf2364d138c9019d543bf6c.
