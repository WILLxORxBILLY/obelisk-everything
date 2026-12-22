# What must survive for the next comparison?

The [December 17 circuit session](/Users/will/.codex/sessions/2026/12/17/rollout-2026-12-17T08-53-19-01a2847e-4bd6-7a20-bce1-170c1d8df63d.jsonl#L20889) and [December 18 correction](../blueprint-01a288cc/cost.md) distinguish determining an answer from emitting a wire. The recovery work exhibits this distinction on the four original rows.

## Which question exists?

For inequality on two points, compare the replies of both objects to the **same** probe. The [kernel](kernel.result.json) returns 01, 10, 11, 00 for the two objects, their comparison and a self-comparison. The third reply 11 exists as a question even though neither object represents it. For inequality with distinct starting objects, [Internal](../minimum-recovery/recursive-otherness/Internal.lean#L62) finds a representing third object exactly on a three-element domain. The [shared-probe study](../shared-probe/Paths.lean#L110) specifies when a missing comparison follows from a path.

For r=(a,b), e=a XOR b identifies r with its complement. Either coordinate resolves the pair since b=a XOR e. [Parity](../axiom-return-1220/Probe.lean#L26) and [Renew](../frontier-01a290db/proof/Probe.lean#L142) give two ways to see the missing reference. With known starting position the guarded advance reveals e+2(1−a) modulo four. Twice the same advance leaves only 2e. The intermediate observation matters.

[Future observations](../fundamental-9d56c052/lean/UnifiedDots.lean#L267) and [V8 stability](../../obelisk-v8/lean/V8Core.lean#L18) ask whether equal records stay equal after every allowed action. The [native routine](../obelisk-core/Sources/Finite.swift#L206) refines the supplied records under the supplied actions and both argument positions of a binary table. The recovery target is a separate input. Refinement identifies what must have been retained. It cannot reconstitute erased distinctions.

## The common four-corner calculation

My synthesis of [even_plain](../minimum-recovery/calculus/Limit.lean#L19), [cross_signed and noFreeAND](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L253) and the new [16 native cases](summary.tsv) is as follows. Take all four rows as possible partners and apply one binary Boolean rule g pointwise. Write + for XOR.

    k = g(0,0) + g(0,1) + g(1,0) + g(1,1)
    g(x,y) = c + ux + vy + kxy
    e(g(r,s)) = u e(r) + v e(s) + k (r₀s₀ + r₁s₁)

Replacing r by its complement changes the last line by k e(s). With s=01 the change is exactly k for either complementary pair. Thus k=1 forces all four states and k=0 leaves exactly two. In the separate scalar circuit question on independent raw x,y the same k is the exact crossing cost. Every affine expression has even table and one product suffices for every odd table.

For AND with fixed 01 the next parity is just b. It costs zero crossings given b and is impossible given only e. Conversely substitution of unary functions preserves the two classes since e(f composed with h)=e(f)e(h), although computing this induced operation on two variable parity bits costs one crossing. Substitution is a different operation from the 16 pointwise rules.

## Where the charge enters

[Build](../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/Recursive.lean#L13) closes a bank V under XOR and constants for free. Each paid step chooses two currently free functions, inserts their product and keeps V. All requested outputs must be simultaneously free at the end. The signed change is exactly this product. The file proves compilation, the converse, and the dual obstruction. See [fresh check](build.log). [PanelCost](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L84) allows arbitrary final decoding. Sending x,y unchanged determines xy at width two with zero encoder cost. Reusing xy as a wire requires accounting for its construction.

[Cycle 5](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L2271) forces a crossing for a mixed rectangle under the stated cut hypotheses. [Broadcast](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L2437) lets one crossing serve multiple cuts. A list of pairs separated by future contexts does not count distinct paid steps.

## One predicate measured both ways

[Subset incidence](../pnp-cycle3/QueryMixingDepth.lean#L21) asks whether every selected coordinate of u is set in x. [Cycle 5](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L633) gives J_w=max(2D−w,0) for D,w positive. [The machine](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L1176) allows individual flips and a conditional reset to zero on violations. Flips make equality of records translation invariant. The reset forces any nonzero invisible difference to collapse the entire reading. Thus for D≥2 every [nonconstant stable reading](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L1234) is injective. [Correct updates](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L1514) also require distinct labels for all 2D+1 actions.

The [control](stable.tsv) starts with only the first input bit observable in both arms. Flips alone keep two states. Adding the supplied reset requires 16, 64, 256 states for D=2,3,4. The final column evaluates the formula independently of the native state calculation. For this family and 1≤w≤2D, J_w+w equals the number of bits in the minimal live stable state. This equality follows numerically from two results. The machine takes reset as given and charges no circuit for its implementation.

[Cycle 7](../pnp-cycle7/StandaloneComplexityBridge.lean#L1255) requires a single NP language escaping every polynomial scalar bound for its nonuniform implication. The [uniform formulation](../fundamental-9d56c052/lean/StandardComplexity.lean#L1436) uses eventual blindness of each fixed polynomial test. Neither premise follows from the state counts here.

## Reproduction

Run `python3.12 run.py` here. The driver prepares tables and checks predictions. The original binary runs comparison, word, boolean and finite. Each request runs twice with the first digest required on replay. See [receipts](receipt.log), [record results](records.result.json) and [context results](contexts.result.json). Run `bash slice.sh` for the isolated Lean check using local dependencies. The [full import attempt](cycle5.log) encountered a duplicate Band.output. The extraction script records the exact source ranges.

## The existing generalization from four corners to d dimensions

[Cycle 5, line 233](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L233) pairs points by a nonzero translation invisible to w affine readings when dimension exceeds w. Every decoder then returns equal answers on each pair, hence even total parity. [Line 409](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L409) handles a shared circuit. At a product, fix one operand on each of two parallel slices. The product is now affine on each. The dimension falls by one and the remaining crossing budget falls by one. If the operand was constant, no split was needed. Different slices may have different invisible translations.

[Line 517](../pnp-cycle5/ObeliskNativeAlgorithms.lean#L517) concludes that odd target parity on an affine d-cube forces cost+w ≥ d. Below that threshold E=1. The four-corner odd rule is d=2,w=1. Subset incidence has three allowed choices per coordinate pair and therefore 3^D accepting inputs, odd on the full 2D-cube. This supplies the lower bound behind the exact curve. The upper bound requires the separate construction. The theorem controls the whole shared program without adding charges across cuts. Its numerical lower bound is at most input dimension for a nondegenerate cube.

The [isolated recheck](slice.log) passed for the odd-cube bound, injectivity of live stable readings and injectivity of action labels. The exact all-width equality uses the [existing Cycle 5 audit](../pnp-cycle5/ObeliskNativeAlgorithms.lean.out) and source inspection. I did not recompile that equality successfully.
