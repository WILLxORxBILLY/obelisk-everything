# Start here

1. **Trace a single computation.** Start with the [composed program](canonical/COMPOSITION.md). Compare rows 0, 3, 15 and 31 in its [receipt](canonical/composition/receipt.json). Follow the [boot guide](canonical/BOOT.md), then open the [guarded return](canonical/DELIVERY.md), the [four-case input](canonical/fixture/closure.obl) and its [worked derivation](canonical/ATLAS.md#four-cases). Identify the two cases that collide and the extra reading that separates them.
2. **Follow the result you need.** Pick a route below. The registry gives each result's hypotheses, dependencies, evidence status and pinned source. Check scope before transferring the result to a different model.
3. **Resume work from evidence.** Read [AGENTS.md](AGENTS.md), open the exact source version from the registry, and run the relevant [replay](canonical/REPLAY.md). Use the [audit](canonical/AUDIT.md) to locate the latest reviewed cut and gaps.

| If you need to… | Start with… |
|---|---|
| Find real port transport, C76 fusion or the spin annulus | [Proofs and replays](canonical/PORTS-AND-FUSION.md) |
| Run or change a native program | [The 32-word dictionary result](canonical/registry/THEOREMS.md#n32), [the native case fixture](canonical/registry/THEOREMS.md#n04) and [formal certificate replay](canonical/REPLAY.md#formal-variants-and-certificates) |
| Recover the original model and conventions | [Blueprint](20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/Blueprint.md), [the algorithm walkthrough lane](canonical/registry/LANES.md) and [December source reconstruction](canonical/ORIGINS.md) |
| Study return defects or entropy | [F09](canonical/registry/THEOREMS.md#f09), [the geometry and entropy comparison](canonical/ATLAS.md#same-test-different-resources) and [three-party return replay](canonical/REPLAY.md#three-party-return) |
| Trace a quaternionic construction or an L3 version | [C04 on the common quaternionic source](canonical/registry/THEOREMS.md#c04), [C13 on the later L3 definition](canonical/registry/THEOREMS.md#c13) and [I16 on cyclic splitting](canonical/registry/THEOREMS.md#i16) |
| Follow memory, fusion or source identity | [G02 on observable width](canonical/registry/THEOREMS.md#g02), [the fusion and phase route](canonical/ATLAS.md) and [U04 on persistent source access](canonical/registry/THEOREMS.md#u04) |
| Compare claims about computational cost | [K01 on complexity quantifiers](canonical/registry/THEOREMS.md#k01), [the prepared actuator menu](canonical/REPLAY.md#fixed-actuator-menu) and [the coherent count model](canonical/REPLAY.md#coherent-counts) |
| Distinguish possible responses from an actual occurrence | [Surviving a turn](canonical/CONTINUATIONS.md), [controller prices](canonical/RECEIVERS.md) and [foundations review](canonical/FOUNDATION-REVIEW.md) |
| Check a finite measurement against its physical assumptions | [Curvature](canonical/CONTINUATIONS.md#when-does-a-finite-reading-suffice), [L2/L3](canonical/CONTINUUM.md) and [PairFold](canonical/PAIRFOLD.md) |
| Rebuild an archived proof | [Find historical imports](canonical/MODULES.md), [diagnose a failed replay](canonical/RECOVERY.md) and [run the continuation checks](canonical/CONTINUATIONS.md#reproduce-the-checks) |
| Intake new or divergent work | [Pinned branches](canonical/registry/LANES.md), [review scope and exceptions](canonical/AUDIT.md) and [the staging procedure](canonical/INTAKE.md#produce-a-candidate) |

## Work from a verified example

For the original evaluator, use the [independent force and coverage checks](canonical/FIBRES.md) and [synthesis checks](canonical/SYNTHESIS.md). For a new comparison, follow [the source routes](canonical/ROUTES.md), [capacity assumptions](canonical/CAPACITY.md), [qubit and fusion extensions](canonical/EXTENSIONS.md) or [observer experiments](canonical/OBSERVERS.md). The [product experiment](canonical/ATLAS.md#from-a-question-to-a-reusable-source) connects a fixed-rank native read to a growing-rank resource question. See the [most recent source inventory](canonical/registry/current/manifest.json) for the branch cut.

## Find a claim or branch

The [registry guide](canonical/EXPLORE.md) has the full command reference. From a checkout containing `canonical/`, try the current scope summary, a claim lookup and the dependency impact of changing F09.

```sh
python3 -I canonical/tools/explore.py
python3 -I canonical/tools/explore.py claim U04
python3 -I canonical/tools/explore.py impact F09
```

Choose the actual admitted cases, record, target, legal continuations and unit of cost before comparing results. In particular, recognition of a promised pair, certification that the promise holds and authentication of the source require different observations. See [the pair experiment](canonical/ATLAS.md#when-the-pair-promise-disappears) and [the source identity test](canonical/ATLAS.md#a-test-of-source-identity).
