# The Finite Eight-Equation Gap Theorem

**Eight equations suffice for a strict gap with both minima finite.** This 25-variable system has unrestricted minimum 64 and Pauli minimum 128. Even requiring just one observable to commute with one particular commutator raises the unrestricted minimum to 128.

[Proof and all operators](Proof.md) · [Interactive 3D comparison](index.html) · [Equations](gap.lcs) · [Lean](Probe.lean) · [Axiom ledger](Probe.log) · [Replay](replay.sh) · [SHA-256](SHA256SUMS)

![The two finite realizations and the seven independent signs](overview.png)

## 1. What the record forced

The same commuting-row binary LCS is used throughout. All observables are Hermitian involutions on one nonzero finite-dimensional complex space. The symbols below are one-based variable numbers. Write P = g₁ and J = [g₁₅,g₁₆], with group commutator [x,y] = xyxy for involutions.

| Allowed solutions | Exact minimum | Reason |
|---|---:|---|
| Arbitrary observables | 64 | Four retained sign tables and a forced orthogonal partner |
| Arbitrary observables with PJ = JP | 128 | Two commutators distinguish all four tables and both become invariant |
| All commutators central | 128 | Seven independently reversible signs on any irreducible summand |
| Tensor Pauli words | 128 | The same seven signs, with an explicit attaining assignment |

For the strict separation alone, read §§1–3 of [the proof](Proof.md). The two explicit solutions and a triangular binary certificate suffice. For exact optimality of 64, §§4–6 show how to pass from arbitrary operators to signed exchanges on a retained algebra. Sections 7 and 8 give rigidity and the single additional commutation result.

![The forced decomposition of an optimum into inequivalent retained representations](split.svg)

Every optimum has PJP = −J. One 32-dimensional irreducible block is exchanged with the direct sum of eight four-dimensional blocks. This is a statement about restriction to the algebra after omitting variables 1, 7 and 13. The decomposition need not be invariant under P.

### Verification

* Run `bash replay.sh` here. It uses the cached Lean 4.36.0 environment through `lean -j1 -DwarningAsError=true Probe.lean`, then the local engines and Node. No build is needed. The proof uses the variables and signs in [gap.lcs](gap.lcs), with the final bit of each line encoding minus as 1. The [operator file](data.json) uses zero-based row entries. Its 64-state columns are pairs of output basis index and sign bit. Its seven-qubit Pauli encoding is defined in §3. The fixed witness is specified in [finite.py](finite.py). Discovery trial 61847 is recorded in [high2](high2). Exploratory programs in discovery are outside the proof and need not run.
* [Independent matrix and equation checks](independent.py) verified both assignments and separately eliminated the full and retained systems. There are 273 within-row pair occurrences. The 16 full tables have ranks 14 and 16 with eight of each. [49 XOR derivations](certificate.json) force the seven independent signs without enumerating those tables. [Two](closurecheck.py) [implementations](centralrun.py) check the finite propagation on the retained algebra. [The ledger](closure.json) records the elimination of all 173 initially unsigned pairs. The remaining four tables are [here](sectors.json). These checks were made locally.
* [Lean](Probe.lean) checks 88 study theorems plus the guarded recovery theorem. This covers the concrete row tests, the parity identities, supplied table ranks, selected radical and diagnostic bits, group identities and conditional dimension arithmetic. [The audit](audit.py) checks the axiom reports against the standard three and checks the source for prohibited shortcuts. The passage to irreducible summands, soundness and full replay of commutator propagation, completeness of the two linear eliminations, character extension and dimension arguments use the written proof and exact finite programs. There is no end-to-end Lean theorem of the dimension minima.
* [Canon and closed-route readings](queries) were used to check the scope of the guarded results. The [core request](native/finite_gap.checked) rechecks 20 ranks plus the finite diagnostic, with digest `a5624ab3fc8e063630d95b54272bebee05ba015e914efadc409d59e51482c6d3`. [Local receipts](native.log) cover finite_model, recovery and charges. The engines check the supplied finite data. They do not infer the arbitrary-operator theorem.
* [Display checks](atlas.js) replay all 1,536 basis trajectories, 16 full tables and 64 transitions. The 3D arrays lay out basis states for comparison. The split diagram counts dimensions and does not specify the basis inside individual summands. [The vector poster](preview.svg) is also available.
* The [earlier 18-variable disjoint-edge example](prior/README.md) has no Pauli solution in any dimension. Its copied replay matched all [283 original receipts](prior.original) in the [replay log](prior.log). This study changes the incidence pattern to obtain two finite minima. The proof here is independent of the earlier seven-row bound. Combined with the [seven-equation theorem](prior/prior/prior/foundations/Seven.md) and its listed dependencies, eight is the least possible equation count.

## 2. What it did NOT force

No claim is made that 25 variables are necessary, that all eight-row systems have this gap, or that every optimum is unitarily equivalent. The extra commutation is a restriction on solutions and is absent from the eight input rows.

For a separate recovery diagnostic on the displayed six-qubit realization, encode the signs of (J, Q, Z₅, Z₆, Z₂, Z₃) as bits, where Q = g₁₆g₁₇g₁₈ = Z₁. These are commuting diagonal operators. Z₂ = g₁₁g₁₂ and Z₃ = g₉g₁₀. The six signs range freely because J = Z₁Z₄. Keep the last five and ask for the first. The basis indices 0 and 8 give respectively (0,0,0,0,0,0) and (1,0,0,0,0,0). They collide on the record and differ on the target. By `Obelisk.recovery_iff_constant_on_fibres` no decoder exists. All 32 fibres have that ambiguity.

## 3. Exact minimum repair

On that domain add the sign of g₉ = Z₄. XOR it with the retained bit of Q to recover J. The repaired record has constant target on each fibre, so `Obelisk.recovery_iff_constant_on_fibres` gives sufficiency. Together with the collision this proves the minimum of one binary probe. This classical readout cost and the one-qubit difference between operator minima have separate proofs.

## 4. Next foundational reduction

Can fewer than 25 variables retain a finite gap at eight equations? The exact test supplied here is whether the two retained table types can coexist while each uniform extension costs more. For this instance the two commutators of §8 separate all types, giving a concrete way to test which incidence columns are essential.
