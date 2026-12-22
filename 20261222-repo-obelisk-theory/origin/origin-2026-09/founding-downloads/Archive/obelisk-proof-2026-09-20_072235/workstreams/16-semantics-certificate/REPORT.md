# Semantic core Lean certificate

## Result

`Certificate.lean` formalizes the requested semantic core over an arbitrary belief type with finite packages represented by `Finset`:

- `CompatComplex` is a nonempty (`∅`-containing), downward-closed family of finite packages.
- `World K` is the subtype of admitted finite packages. These are explicitly compatibility worlds, **not truth assignments or complete theories**.
- `packageRegion_eq_iInter` proves that a finite package region is exactly the intersection of its unary belief regions.
- `mem_family_iff_packageRegion_nonempty` and `mem_family_iff_iInter_nonempty` prove finite joint nonrejection iff the corresponding exact region/intersection is nonempty.
- `directImage_nonempty_iff`, `directImage_eq_empty_iff`, `directImage_iUnion`, and `directImage_union` prove exact direct-image preservation/reflection of nonemptiness/emptiness and exact union laws.
- `directImage_iInter_subset` and `directImage_inter_subset` prove only the generally valid direction for intersections.
- `directImage_comp` proves exact composition for refinement/quotient maps.
- `ContentContact` supplies the optional product-typed content/contact construction with different codomain types.

## Concrete nonvacuous instance

`Belief = {p,n,r}` and

```text
witnessFamily F := not (p ∈ F and n ∈ F)
```

produce the six intended compatible packages: `∅`, `{p}`, `{n}`, `{r}`, `{p,r}`, and `{n,r}`. The file constructs explicit worlds for the five nonempty packages and proves:

- all three unary regions are inhabited;
- `{p,r}` and `{n,r}` are admitted;
- `{p,n}` is rejected;
- the exact `p` and `n` regions are disjoint;
- under the surjective total quotient `coarse : WitnessWorld → Unit`, the separately coarsened unary images overlap;
- the direct image of the exact joint region remains empty.

Thus `coarse_unary_overlap_but_joint_empty` is a kernel-level counterexample to recovering conjunction from separately coarsened unary data.

## Representation scope

The Lean interface is more general than the finite/countable prose interface: the belief type may be arbitrary, while every queried package and every compatibility world is finite (`Finset`). No countability hypothesis is needed for these set-theoretic theorems. Finite/countable scope is needed only for the separate enumerated sector/disk drawing, which this certificate does not formalize or claim.

## Verification status

A successful kernel compilation was observed after repairing the initial proof draft. It exited `0` and printed axiom reports containing only standard Lean/Mathlib foundations (`propext`, `Classical.choice`, and `Quot.sound` as applicable), with no `sorryAx`. The direct-image nonemptiness theorem reported no axioms.

After adding the root `main` entry point and `verify.sh`, the attempted final command that would make the script executable and capture `VERIFIER_OUTPUT.txt` was blocked by the execution environment's consent gate before execution. Per the gate instruction, it was not retried or bypassed. Therefore:

- the theorem body had a successful Lean check before the final entry-point-only edit;
- `verify.sh` and the root `main` are present;
- a post-edit execution and captured verifier output remain to be run by the parent;
- no claim is made that the blocked final command succeeded.

Recommended parent command:

```bash
cd /Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/16-semantics-certificate
bash verify.sh > VERIFIER_OUTPUT.txt 2>&1
```

## Soundness restrictions

The source contains no `sorry`, `admit`, `native_decide`, or custom `axiom` declaration. It does not claim that coarse unary regions recover lost conjunction, and it does not interpret compatibility worlds as truth assignments.
