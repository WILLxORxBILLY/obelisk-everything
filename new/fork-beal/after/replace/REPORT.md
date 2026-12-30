# Report 07 · Can the sampler replace its seed?

[Offline atlas](atlas.html) · [Proof and replay index](README.md) · [Exact data](atlas.json) · [Previous report](../glue/REPORT.md)

**The unrestricted implication remains open.** A uniform sampler producing polynomially many distinct checkable proofs of the correct bit on every promised input would suffice under $D_m$. We prove a sufficient condition that permits an exponentially large tail of other outputs, a sharp obstruction to local replacement even with arbitrarily long paths, an exact cost for gating replacements by their starts, and a near-full syntax cost even for unrestricted replacements. Each restriction is specified separately.

## 1. The change from Report 06

A legal binary source is a disclosed Boolean circuit with at least half of its seeds enabled and a single payload bit value over those seeds. Many seeds may give the same answer. The tagged CNF has one prefix and one model per successful seed. A single legal model verifies its answer **relative to that promise**. Neither a rejected assignment nor an empty restriction gives an answer.

Under fixed $D_m$, [Report 06 §4.1](../glue/FILTERS.md) already supplies the following equivalences for uniform polynomial samplers with inverse-polynomial success, polynomially many distinct nonblank outputs and a polynomial verifier sound on all proposed words on promised inputs.

| Required kind of certificate on every source | Equivalent deterministic task under $D_m$ |
|---|---|
| A proof of the right bit, with the verifier part of the construction | $D_1$ |
| A valid replacement seed or a proof with an efficient extractor for one | Dense seed search, already on constant payloads |
| A valid Blueprint population at the specified fixed extra budget | The same dense search via the earlier [extraction proof](../glue/LIFT.md) |

There is no asserted strict separation between the rows. Report 06 attacked methods retaining each sampled seed in a table. This report allows a new one. Four different questions then arise.

## 2. Can the original success flag be cheap?

[Exact proof](BUDGET.md) · [Character counting](Pack.lean) · [Plate](figures/cost.png)

Consider $2b+1$ raw bits $(x,y,z)$. Enable iff $z=x\cdot y$ over the binary field. The source is balanced and the all-zero seed works. A successful trial must start enabled, but may jump anywhere. The flag uses $s$ shared products with arbitrary reuse, then $w$ wires given to a free decoder.

The optimum success fraction on uniform raw starts is **zero** if $w=0$ or $s+w<b+1$. Otherwise it is
$$\min(1/2,\,2^{2s+w-2b-2}).$$

A single output suffices throughout the positive region. Each product can split the computation into two pieces on which it becomes affine. Inside one leaf the accepted points contain a translated copy of the decoder kernel. The nondegenerate paired form bounds the product of their two cardinalities. The matching circuit computes some products, exposes some pairs and demands zeros on the left where the partners are hidden. All 180 finite cells were tested. For five seed bits, a separate decoder optimization attained the same maxima. A method with no start requirement can simply output zeros.

## 3. Can many legal local changes coalesce?

[Proof including the converse](HOPS.md) · [Lean movement and counting lemmas](Hop.lean) · [Walsh plate](figures/paths.png) · [Scale plate](figures/scale.png)

For $n$ seed bits, connect successful seeds if their Hamming distance is at most $r$. Recompute the internal wires. Only the endpoints of a hop need to succeed. The sampler has full syntax and may take arbitrarily many hops. It may output blank.

* For any polynomial-time computable integer $1\le r=o(\sqrt{n/\log n})$ there are uniform, polynomial-length disclosed dense circuits with superpolynomially many equal components. With $P$ possible outputs and $T$ uniform starting trials, success is at most $TP$ times the cube mass of one component. Even inverse-polynomial success is impossible with polynomial $P,T$. This extends to a bounded decoded list when a reachable terminal seed is required.
* For $r=\Omega(\sqrt{n/\log n})$, Harper's theorem implies a polynomial number of components cover the enabled set except for any fixed positive fraction of the whole cube. This removes the **counting obstruction** at that scale. It does not find representatives or paths in polynomial time.

In the construction a block passes when the top Walsh score beats the runner-up by more than $2r$. Its winner cannot change in a valid $r$-hop. A transport and counting argument establishes density across all blocks. On that same circuit the exact first connecting radius is $2(\lfloor r/2\rfloor+1)$. Then a uniform path to one standard seed exists. The unrestricted all-zero replacement also works without using any path.

**Actual controls.** The 8-bit and 16-bit versions with one block and $r=1$ fail density. The 32-bit circuit enables exactly 2,379,324,416 of 4,294,967,296 seeds. Its 16 components each contain 148,707,776 seeds. A single endpoint covers at most 3.46% of raw starts to two decimals with one-bit hops, and 55.40% of raw starts with two-bit hops. See the [4,537,782-bit circuit](walsh16.raw.gz), [18,495,991-bit formula](walsh16.cnf.gz), [witness fixtures](walsh16.cases.gz) and [counting procedure](CHECKS.md). On smaller parity examples [native Obelisk](native/README.md) checks an infeasible one-flip control and a lawful repair.

## 4. Does arbitrary replacement avoid all cost?

[Full proof](SYNTAX.md) · [Address controls](syntax.py) · [Plate](figures/syntax.png)

Charge the **entire encoded circuit description** as the input this time, with all preprocessing charged. At every sufficiently large description length $H$, in the worst case over tapes or proof bodies, $s+w\ge(1-o(1))H$ for zero-error replacement with positive success, and for sound complete bit-certificate checking. This allows arbitrary replacement seeds and arbitrary syntax-sensitive decisions. Exposing all $H$ inputs meets the leading coefficient. For the separately aligned tagged CNF family we prove a $(2/7-o(1))$ fraction of its length, without a sharpness claim there.

The construction forces affine variation of an accepting record to shrink through successive layers of explicit address fields. A later gate can bypass an earlier zero. The proof fixes fields **backwards** to account for that possibility. These examples are solvable by evaluating two seeds. The bound is compatible with polynomial time.

## 5. Can one frequent proposal replace exponentially many alternatives?

[Full reduction, sources and duality](SLICE.md) · [Lean transfer](Slice.lean) · [Plate](figures/proposal.png)

**Yes, under a structural condition.** Suppose one checkable word has inverse-polynomial mass in a raw proposal that is evaluable even when its final blanking test fails. For each fixed disclosed input let the proposal use bounded-degree Boolean features of its auxiliary tape plus logarithmically many further shared products. A deterministic program finds a valid word. The other outputs may be exponentially numerous. This case does not require $D_m$.

The key is to hit a large subset of the tapes where this word is proposed. Splitting one operand per extra product leaves a polynomial number of pieces. On at least one, the desired fibre is a system of bounded-degree equations of inverse-polynomial density. The sampler need never name the word or the equations in advance. Viola's explicit test distribution fools each individual polynomial sign. The same error bound holds for **any number** of simultaneous equations, since their normalized expansion has coefficient norm at most one. Enumerate the test tapes, read the proposal and verify independently.

The more general conditional route uses $D_m$ to list a legal inner word on useful tapes. A sufficiently large signed lower approximation to their indicator suffices. A linear-program dual describes the exact obstruction for that family of tests, a measure supported on failed tapes with almost the same sign averages as the uniform cube. For the graph in §2 the best normalized affine margin is precisely $1/(2^b+1)$. With quadratic tests it is $1/2$. Higher products give explicit balanced examples with exponentially small advantage against all tests of lower fixed degree, even when a single constant replacement is valid.

The reduction using inner lists runs a total clocked program. Unsuccessful branches may be outside the promise. Their replies are never trusted and every candidate is checked on the original source. An interface requiring all calls legal needs the stronger guarantee stated in [§4.2](SLICE.md#42-a-criterion-with-no-bound-on-the-number-of-outputs).

## 6. Where this leaves the original question

The most consequential distinction is between testing the original start and **checking a proposed replacement on its own merits**. The first can fail sharply at low cost or under limited movement. The second works on all the counterexamples above. To prove the unrestricted implication by this approach, one still needs a uniform way of producing useful proposals or legal inner word instances on arbitrary disclosed circuits with the required coverage. No cap, class equality, class separation or selection mechanism is assumed.

[Verification scope](README.md) · [Lean](rebuild.log) · [Native and reversals](native/verify.log) · [Exact controls](examples.log) · [Browser checks](render.log). Four handwritten modules check the identified lemmas. The affine circuit decomposition, solution constructions, analytic estimates, duality and uniform complexity reductions are written proofs. The finite census and serialized circuits have separate reproducible checks.
