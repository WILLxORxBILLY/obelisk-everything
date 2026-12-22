# The Four-Hole Theorem

**Every finite-dimensional solution of the split exterior eight-equation system with four unmarked sites admits a Pauli replacement in no greater dimension.** This is a written proof pending independent review. It uses earlier written results. Lean and the finite checks below cover particular steps.

[Branching proof](Proof.md) · [Three further orbits](Extensions.md) · [Block Saturation](prior/Rank.md) · [Interactive atlas](index.html) · [8K poster](preview.svg) · [Lean](Probe.lean) · [Axiom ledger](Probe.log) · [Manifest](SHA256SUMS)

![Three stages of the branching correction](overview.png)

## Verification and replay

From this folder on the original host with the shared cache and native tools installed, use the following commands. The optional deep replay operates on the study copy.

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh
bash replay.sh --prior
~~~

| Layer | Result |
|---|---|
| Prior studies | [Replay](prior.log) of five-site path and its predecessor chain. The original five-site path manifest and its copy each passed 477 entries. The [queries](queries) returned no registered solution of this branching case. The registered larger noncentral examples impose different systems of tests. |
| Finite geometry | [First pass](verify.log) checks 210 placements in six orbits. For the four new orbits there are 2,916 basic list tests. Of these 2,899 have direct assignments. The other 17 are treated in [Extensions](Extensions.md). Adding 93 enlarged lists and ten center tests gives 3,002 constructions and 24,016 signed row checks. These count sufficient tests, not distinct systems. |
| Independent calculation | [Second implementation](independent.py) checks allowed labels by commutation parity, all basic lists and enlarged witnesses, and every computational basis vector for all four explicit systems. [Machine-readable choices](choices.json) use 55 and 59 as markers for enriched 54 and 58, and 540 for the center test. |
| Rational operators | [Stress test](stress.py) checks 24 rows through three stages in dimension 32. Set \(J_1=P_{01}X_4Z_4,\ J_2=P_{12}X_5Z_5\). Write \(R=(3I+4J_1)/5,\ S=(5I+12J_2)/13\). Put G₀₁=RZ₄, G₁₂=SZ₅ and use the inverse rotations in sequence. For A=R² and B=S² the exchange ratios at 23,24,34 follow \((A,A,-AB)\to(I,I,-B)\to(I,I,-I)\). The first two signs survive the second operation. |
| Lean 4.36.0 | [50 declarations](Probe.log) include cancellation and transport identities, the independent conjugation identity, correction layers, odd alternation, the three-target decoder obstruction and 32 concrete row checks. The [audit](audit.py) validates the allowed axiom set. A separate lemma uses Obelisk.BinarySign.compiled_action. The arbitrary operator proof, rank lemma and general bridge to the finite encoding remain written mathematics. No Lake builds. |
| Native Obelisk | [Checked request](native/retention.checked) and [ledger](native.log) reproduce ranks 6,6,6,8,8,10 for the total, active and four witness forms. The native core ran again with its expected SHA-256. Local recovery, finite_model and charges give the three targets, two-bit repair and charge dimension ten in the largest example. |
| Atlas | [Simulated DOM checks](atlas.log) cover 430 views, all 15 branching pairs, both draggable projections, the three correction states and 576 row-and-ket paths. The graph coordinates are illustrative. The coefficient bars and computational basis transitions come from the stated examples. The examples retain the representative labeling. |

## 1. What the record forced

The full record specifies the incidence and signs. The admissible inputs are Hermitian involutions on one nonzero finite-dimensional complex space satisfying pairwise commutations and the scalar product in each row. The five core equations have even column incidences and odd total sign parity. Rows a,b have private variables, c has none, and ac,bc both occur as exterior types. A hole is a two-core-row support with an available tag on no exterior row. Reassignment, scalar sector restriction and sign restoration are allowed. No preservation of the initial representation or statistics is claimed.

For 01,03,04,12 the active tree has an intrinsic symplectic basis. It either gives a direct three-qubit solution or admits normalization by the earlier transport theorem. Resolve 03 and 04, then 01, then 12. The product action on each retained free tag allows a neighboring subset to be replaced by its complement up to sign. Two sites can therefore use routes avoiding their only possible interference. [Proof §4](Proof.md) derives the interblock hypothesis before applying Block Saturation. Its completed alternating form K has rank at most twice the base-two logarithm of the input dimension.

The extension to all 210 four-hole placements uses the earlier star and five-site path and a separate start for a cycle of hole contacts with no initial unique witness. The four new orbits add 145 placements. The combined sufficient pattern count is 597 of 1,024, obtained by counting placements with at most four holes or at most one active disjoint pair. This counts support geometries under the stated assumptions only.

## 2. What it did NOT force

### The Two Independent Charges Theorem

Fix the exterior tags ac,bc and one private variable each for a,b. There are no heavies in these four examples. The core signs are ++++− and extra signs +++. Keep the following masks, erasing the two bits x,y that decide additional membership in b.

| Site | 01 | 02 | 03 | 04 | 12 | 13 | 14 | 23 | 24 | 34 |
|---|---|---|---|---|---|---|---|---|---|---|
| Tags | ∅ | a | ∅,c | ∅,c | ∅ | a,c | a,c | a if x=0, ab if x=1 | a if y=0, ab if y=1 | b |

Here ∅ is an actual empty-mask variable and a comma separates variables. The target is the minimum physical dimension. For these four systems,
\[
 d_{\rm unitary}=d_{\rm Pauli}=8\,2^{x+y}.
\]

Both C₁₃ and C₁₄ have negative flip because their complementary a tags commute with P₀₂ and their totals anticommute with P₀₂. If x=1 then W and V both fix P₂₃, hence C* fixes it. Its neighboring c factors are C₁₄, G₀₁=I and G₀₄. Therefore G₀₄ must have negative flip too. Similarly y=1 forces G₀₃ negative via P₂₄ and C₁₃.

A negative c tag has the form P times an auxiliary involution over the three-qubit core. All c tags commute. The negative tags at 04 and 13 therefore require anticommuting auxiliary factors when x=1. Likewise 03 and 14 when y=1. Across these pairs the four core labels commute, so the two auxiliary pairs must commute with each other. Successive eigenspace exchange forces the lower bound. Notice the crossed mechanism. C₁₄ forces the flip at 04, whose auxiliary partner is C₁₃.

For attainment assign a fresh qubit to each set bit. For x=1 use C₁₃=P₁₃ X and G₀₄=P₀₄ Z, with complementary X and Z. For x=0 use C₁₃=P₁₃ and G₀₄=I, with complements I and P₀₄. Repeat for y using 14 and 03. Put each other total on its only tag. Set W=I, V=C* and reset the private products. All pairwise and product tests are in [data.json](data.json). The four target values in bit order are 8,16,16,32.

## 3. Exact minimum repair

On this diagnostic the fixed record [29,7,8] gives the hole mask and the indices of the two sites with erased b membership, with the table above understood. Only x and y vary. There are no future operations. In particular 00 and 11 collide. By Obelisk.recovery_iff_constant_on_fibres no decoder on the common record exists. Any sufficient auxiliary alphabet needs at least three symbols since the target has three values. Reading x+y attains three. Even an arbitrarily chosen single binary probe fails, as proved in Lean. Reading the two incidence bits and returning \(8\,2^{x+y}\) gives constant targets on the repaired fibres and hence an attaining decoder by the same theorem. The exact minimum is two binary probes. These are exact reads of supplied incidence data. The physical qubit lower bound is a separate operator result.

In the data file a tag is its integer Pauli label and mask, with weights a=1, b=2, c=4. A row word (p,m) means i to the p times the X-before-Z word with successive low-to-high bit pairs of m giving X and Z exponents. All indices are zero-based in lexicographic edge order. [find.py](find.py) is the initial finite search for a one-bit example. It is not used for the general proof.

## 4. Next foundational reduction

For five holes the first representative by bitmask is 01,02,03,04,12. Its active components are 13–24, 14–23 and isolated 34. Neither crossing has an internal parent. The remaining question for this route is whether a joint normalization exists that keeps every required exchange across independent translates when both crossing components share hole actions with the isolated site. The present transport proof does not settle this. The unrestricted eight-equation problem remains open.
