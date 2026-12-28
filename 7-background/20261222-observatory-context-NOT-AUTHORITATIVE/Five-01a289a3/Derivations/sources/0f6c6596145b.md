# Symplectic population and the edge radical

The complete proof is in [SymplecticPopulation.lean](SymplecticPopulation.lean). It imports three read-only v7 modules and the existing Collective module. No local proof object is an input.

## The symplectic theorem

Start at `Twisted.symplecticPopulation` (line 1314). Its hypotheses are a finite-dimensional binary space, an alternating nondegenerate bilinear form, and dimension 2m with m ≥ 3. It constructs an extension on V × F₂ × F₂. A temporary basis witnesses existence of the quadratic refinement in `refinement_exists`. Neither a basis nor a refinement is an input to the theorem. The uniqueness statement concerns actions on a given completion with its named population.

For each model, r is the radical of the population span, while the ambient alternating form on E is nondegenerate. The actual statement about the radical line is `radicalLine`. The population spans r-perpendicular by `spanPopulation`. The lifting section is [x] = j(x)+(1+Q(j(x)))r for nonzero x. The internal convention sec(0)=r avoids partial functions. Only nonzero generators appear in `OnPopulation`.

| Lean declaration | What is checked |
|---|---|
| SP.displacement_flip | For any finite nondegenerate binary quadratic model, multiplying a quadratic isometry by a turn at a Q-value-one vector changes the parity of rank(g−I). |
| Twisted.Model.orthogonalParity | On the whole orthogonal group of the completed model in the stated rank range, d(GH) = d(G)+d(H) modulo two, even if G and H move r. |
| SP.genSp and SP.triple | Symplectic generation by turns and existence of the required isotropic three-space. |
| Twisted.Model.anyFlat | For every isotropic A of dimension three and every duplicate-free listing of A without zero, the ordinary product on E is Tᵣ ≠ I. The base and corrected products are both I. |
| Twisted.Model.centralExtension, central, stabilizer | Every base action has two lifts, differing by the central Tᵣ. The orthogonal stabilizer of r acts on the population. |
| Twisted.Model.populationIff, populationUnique | A symplectic group action carrying each named nonzero generator to its stipulated image automatically fixes r. There is exactly one such action. |
| Twisted.Model.onTurns, displacementCharacter | Its generator is T_[x] Tᵣ. Its image is distinguished by even displacement rank. |

The proof first constructs the parity-preserving lift. It then proves uniqueness without imposing parity on the competing action. If any nonzero generator had the ordinary lift, conjugacy would give ordinary lifts for all generators. The seven-turn relation would map the identity to Tᵣ.

## The edge theorem

`EdgeCollapse.edgePopulationRadicalCollapse` (line 1650) accepts any even N ≥ 6. The coordinates split the N marks into two equal halves along a perfect matching. The full population is represented by even subsets with equal comparison rows identified. The zero row participates in no positive triangle.

`EdgeCollapse.bridge` uses `Collective.iffTest` to recover thirds and prove equivalence between assignments on comparison rows and complement-invariant additive labels on positive pairs. The table itself passes the collective test. `Twisted.Model.thirdFromTest` handles the analogous full symplectic table. Closure alone makes no rank or nondegeneracy claim.

`EdgeCollapse.push` evaluates the inclusion on all admissible binary labels. Its value on edges is proved by `push_generator`, and `push_independent` removes the temporary choice of a mark. `edgeKernel` (line 1819) proves

    x ∈ ker(push) ↔ x = 0 ∨ (x = central ∧ 4 ∣ N).

The central vector is the all-marks vector. In the divisible case, a transversal and the successive positive triangles telescope. In the other case, a binary quadratic label detects the matching. The proof also gives a characterization quantified over abelian target groups in `RowKilled`.

The exact repair tests `minimumRepair`, `parityRepair`, `repairCriterion`, `recoverable_iff` and `oneBitSuffices` invoke Obelisk.recovery_iff_constant_on_fibres directly. For fixed base action, displacement parity separates the two lifts. For the collapsed edge kernel, a single coordinate suffices. These are mathematical recovery statements on supplied inputs. They assert no physical occurrence of a complementary witness.

## Reproduction

From this directory run `bash verify.sh`. It checks the toolchain and parent hashes, runs the single-file check below, audits all printed axiom sets and replays the resulting object through the Lean kernel.

```sh
source ./env.sh
lean -j1 -DwarningAsError=true -o SymplecticPopulation.olean SymplecticPopulation.lean
```

[Printed axioms](SymplecticPopulation.log) · [Axiom audit](axioms.log) · [Kernel replay](replay.log) · [Version](version.log) · [Parent hashes](parent-after.log) · [Proof hashes](hashes.sha256)

An independent finite check is available with `python3 -B RootNative.py`. It runs the original census and matching calculations locally and the pinned native Obelisk engine on 46 finite recovery cases, replaying each batch with its expected digest. [Finite log](RootNative.log) · [Requests and receipts](core.json). The finite checks are separate from the Lean proof.
