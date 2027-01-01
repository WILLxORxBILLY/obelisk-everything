# Blueprint 22 · The nine-role gate

[Run one gate](run.py) · [Explore the 560 routes](visual/index.html) · [Traverse the signed cover](lift/index.html) · [Sign theorem](SPARSE.md) · [Costs](COST.md) · [Replay](REPLAY.md)

## 1. Result

The same nine occupied addresses suffice for the full grade test. The [compiler](gate.py) generates a separate straight-line native program for each declared installation and suffix. The updated Graph, the current profiles and a four-cell signed representative of every role execute together in the unchanged interpreter. The sign can be predicted with **one bit and three fixed comparison profiles** for arbitrary active closed returns. The signed calculation checks that prediction and controls repair before reverse installation.

The two requests produce the same ordered refusal vector and the same successful counts. Before signed repair they end on opposite lifts of exactly the same target. After repair and inverse installation the nine original grades and their nine formal signed representatives are back in their original addresses. The retained packet still distinguishes the routes. Their intermediate target histories differ.

The physical conclusion is limited. A native refusal and a missing attempt have identical state effects. Three altered programs reproduce **every declared value** of the designated E96 gate. The formal word sign is computed from a supplied section of the comparison geometry. No physical encounter, absolute phase reference or scheduler follows from this calculation.

![Addressed execution and dependencies](visual/map.svg)

## 2. From the pinned input to native requests

The [joint gate](pins/NINE-ROLE-JOINT-GATE-20270101.md) at `8dfdc649bb62e8e2a3e82062dee3bf76f96f97f0` specifies two families. The [installation](pins/SIMULTANEOUS-AXIS-INSTALLATION-20270101.md) supplies labelled address schedules at `50f48e66401f75be858d715e6c2daa71205b4ede`. The 270 schedules use all 135 nonzero singular seeds for each original roster. The ten designated schedules are **different paths**, including when the initial roster and seed also occur in the larger family. The pinned Node replay reproduced its entire receipt byte for byte.

The fixed form has packed rows $(22,41,73,134,97,146,148,104)$ in low-bit order. The E and U rosters begin respectively with $(1,2,4,8)$ and $(14,13,11,7)$ and end with $(16,32,64,128)$. Port 8 holds the supplied seed. For inputs the compiler consumes the roster label, seed, installation addresses and requested suffix. It validates the installation and computes static wiring for an eligible held slot, preparation if necessary, and an ordering of the five held actors. The actual programs use neither the joint output receipts nor Rust traces as instructions. Their **expected data for verification** include the input and projected installed bank, hit pattern and requested branch sign.

All 267 direct arbitrary layouts and all ten designated layouts admit the gate without preparation. In the other three E layouts, seeds 191, 248 and 255, all four outside roles have weight four against the axes. The first four consecutive hits followed by a miss require initial mask 10100, since every paid hit flips all four other comparisons. Thus preparation is necessary with those fixed installations. Actor 36 hits slot 0 and changes 1 to 37. Its inverse after signed repair costs another hit. No tenth address appears.

![Direct and prepared routes](visual/census.svg)

### A concrete run

For the designated E96 path, address pairs $(1,0),(8,0),(8,2),(0,5),(2,6)$ produce the installed bank $(99,2,100,8,16,67,36,128,96)$. Addresses $(6,8,5,0,2)$ hold ABCDE, in grade order $(36,96,67,99,100)$. Target 7 remains occupied throughout.

| Input or attempt | Start | A | B | C | D | E | D | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ABC suffix |128|164|196|135|228|228|135|163|195|128|
| CBA suffix |128|164|196|135|228|228|135|196|164|128|
| Successful change | |1|1|1|1|0|1|1|1|1|

Read [ABC](native/tenE096ABC.obl) and [CBA](native/tenE096CBA.obl). The tenth attempt including installation is E. Its generated operations are

~~~text
h10 = compare([p2v3],[p7v9])
static10 = compare([p2],[p7])
G10 = turn(p2,p7,G9)
p7v10 = turn(p2v3,p7v9)
w7v10 = enact(w7v9,read([unit,w2v3],h10))
~~~

Here `v10` is a result binding at the tenth **attempt**. The target's successful write count stays at four through E. In particular D then consumes `p7v10` and `w7v10`. A declared version can represent an unchanged value.

![Two histories with common endpoint](visual/pair.svg)

## 3. Why both the Graph and the live operands matter

The original implementation is pinned by [the language manifest](../blueprint-dec21/archive/engine.sha256). In `engine.rs` the comparison table starts both the Graph named `compare` and the static space for ports. A three-argument turn takes two original port identifiers and the preceding Graph. It returns a new Graph with the affected incidences toggled on a hit. The meaning of bare `compare(pi,pj)` remains the original pair. In the two-argument turn and comparison, a current profile is a valid operand. These two versions of the operation have different types and neither updates the other automatically.

Let $x_j$ be the live grade represented by the current profile. The invariant is $G_{ij}=B(x_i,x_j)$. It holds initially. For a request $(i,j)$ put $h=G_{ij}$. The profile turn replaces $x_j$ by $x_j+h x_i$. Bilinearity changes entry $jk$ by $hG_{ik}$ for all other $k$. Symmetry and alternation give exactly the interpreter's remaining unchanged entries. Thus the actual graph guard and the explicit profile hit agree by induction on every well-wired request, including undo. The update is its own inverse at the grade level. It preserves the span, hence rank eight. The original Gram has rank eight and the nine-role Gram is congruent to it under these elementary updates. The native root and Gram checks bind the supplied table to the stated chart. The [audit](verify.py) additionally compares all emitted adjacency rows, measured profiles and signed words with independent calculations at every step. [Lean](lean/README.md) proves preservation of the silent set and checks addressed walks.

Freezing even a correct installed comparison fails at B, the earliest possible disagreement after a common starting table. Across the 540 runs, original bare-port lookups disagree **4,338 times**, including 270 false hits at E. Designated U67 is a useful exception where a faulty original-port reader would happen to pass both complete routes.

![Live and static reads](visual/roles.svg)

The language currently has no scalar Graph projection. The three-argument turn consumes a Graph and returns another. The checker rejects `compare(G,p)` and promotion of a generated profile to a Graph actor. The evaluator also rejects converting a profile directly to a word. The [denial controls](evidence/controls.log) exhibit all three boundaries. The Graph can be inspected in the execution result by the caller. The profile lane supplies the native scalar through a maintained invariant, never through a JSON feedback path.

## 4. Sign handling without a port cast

The form has the quadratic refinement

$$
q(v)=\sum_i v_i+\sum_{i<j}B(e_i,e_j)v_i v_j.
$$

Use the four ordered hyperbolic pairs $(6,33),(9,18),(105,106),(151,255)$. The [Rust check](audit/gate.rs) verifies them on 256 grades and the resulting law on all 65,536 ordered pairs. For pair $(p,r)$, set $X=B(v,r)$ and $Z=B(v,p)$. The four pairs give an invertible binary chart in which $q(v)=X\cdot Z$. The chosen formal section is the product of X before Z in each cell of the native word dictionary. The underlying multiplication, entirely over binary coordinates, is

$$
(X,Z,s)(Y,W,t)=(X+Y,Z+W,s+t+Z\cdot Y).
$$

The last coordinate represents phase 0 or 2 in the runtime. The commutation sign is $B$ and the square sign is $q$. Rank eight requires at least four cells in this representation class since $m$ cells supply a commutator of rank at most $2m$. This argument uses no ambient inner-product or measurement postulate.

The compiler realizes each dual grade by `other` on the input ports. This wiring depends on the declared E/U roster. It takes eight comparisons per incoming role. Each bit selects unit or the corresponding X or Z factor through `read([unit,axis],b)` and `enact`. Thus no table of signed actor values for future steps is supplied. The input section, its coordinate wiring and the unit and negative-unit literals are supplied and priced. In the historical implementation a two-argument `read` is assigned a generic Reading by the checker, selects a list element in evaluation, and the second argument to `enact` is checked as a Word at execution. This exact composition works in the pinned evaluator. The formal proofs cover the mathematics separately. No claim is made about a more restrictive type checker or automatic Lean export of this composition.

For each request the new signed target is its current word multiplied on the right by the current actor word when the measured hit is one. On a miss, the runtime selects unit and produces a new binding of the same value. The transformed word projects to the profile sum. The gate letters have square $+I$ and compare pairwise positively. In ABC order the successful word ABCDDABC takes nine inversions into grouped squares. For ABCDDCBA it takes twelve. Thus the returned target differs from its input by a central negative or positive unit respectively. The two histories have the same counts $(2,2,2,2,0)$, independent of how many writes were needed to install H.

![Signed check and repair](visual/signed.svg)

The compiler measures the incoming sign field and the closing sign field using `enact(w,"sign")`. Their disagreement is the central quotient **when the grade returns and the phase is real**. Neither sign alone generally gives the quotient. In 82 of 540 runs the entry sign was already negative. The checked section and multiplication above ensure the real-phase hypothesis. A separate [sparse calculation](SPARSE.md) consumes live profile comparisons and successful hits. Its output must agree. The route's declared sign appears in a test assertion, never as the selector for repair. A final conditional product by the measured central unit restores the exact previous signed target. All earlier installation and preparation updates then undo by right multiplication with inverse actors in reverse order. Using an actor again without inversion would fail for negative squares. The [restoration theorem](audit/README.md) gives a path-independent explanation of the cost of waiting.

![Test of the fifth axis](visual/chart.svg)

## 5. What is actually observable

The nine packet positions are acceptance, E refusal, counts correct, target returned, predicted minus, measured formal minus, corrected sign, original grades and original signs. Acceptance is a computation over the declared profile and signed state. Each published route also has seven judgments. Refusal here means a real attempted zero-hit turn in the dictionary. It leaves the target and bank unchanged. It is distinct from an invalid program, and from a refusal to certify a damaged packet. The straight-line instructions still run to completion when a test fails. Software verification is the conjunction of source conformance, the native judgments, and the complete post-run Graph and word audit.

The [controls](controls.py) use the same named occupied installation with specific edited lines. Each altered body is identified by its own digest. A comparison between two different programs is a test of what their outputs can certify. It is not a claim that the two source texts are identical.

| Control | Native result | What distinguishes it |
|---|---|---|
| [Omit](native/Omit.obl), [duplicate](native/Duplicate.obl), or [substitute P3](native/WrongActor.obl) at G10 | All seven judgments and all declared values agree | Issued program or a trusted event record |
| [Omit successful D at G11](native/BrokenGraph.obl) on the Graph side only | Same accepted packet, wrong final Graph | External trace check catches the broken invariant |
| [Stale B](native/StaleB.obl) | Rejected, wrong tally | Actual incoming target version after A |
| [Different initial bank](native/WrongChart.obl) | Rejected | Measured Gram and installed chart |
| [Flip second A only](native/RenewA.obl) | Measured sign reverses, prediction and sign test fail | A changed signed version in the formal lane |
| [Flip both uses of A](native/BothA.obl) | Same packet, different intermediate signed target | Stable orientation cancels |
| [Omit signed repair](native/MissingRepair.obl) | Restored grades, failed signed restoration | Closing sign checks |

A minimal countermodel needs only one refused request. From the same state, perform that no-op once or leave it pending. Every subsequent response that factors through the state agrees by induction. The same issue arises if a second nonhit is substituted. If the full program is a trusted observable, these edited sources differ. The [external wrapper](run.py) can require exact equality with the compiler's source. That establishes which instructions were presented to this evaluator. For the stronger claim about a physical occurrence, compare two installations with the **same source text** and all identical dictionary inputs. In one, the intended resident participates. In the other, an indistinguishable replacement supplies its entire exposed interface. The deterministic evaluator sees exactly the same operands at every call. No program over that interface can distinguish those worlds. The histories have different source identity by hypothesis. No additional grade test repairs it.

For the signed limitation, change the hidden orientation of a single successful encounter and hold the complete grade trace fixed. Its product flips. The [Lean readout argument](lean/Readout.lean) shows why the sign cannot be recovered from that trace, even given the branch. Injecting such a change into the **exposed** formal word instead is detected, as in RenewA. It would be circular to assume that the physical change appears on that wire. Two possible physical signs need at least one independent distinguishing outcome. A bound binary comparison of the actual initial and final signed versions would suffice for the relative sign conditional on closed grade and real phase. That comparator and binding do not follow from these words.

## 6. Shift and access tests

![The same refusal under different numerical shifts](visual/shift.svg)

In the common-shift controls the five H grades each gain the same $z$ orthogonal to their four-dimensional span. Internal comparisons are unchanged. For target 128 the initial row is complemented exactly when $B(128,z)=1$. Of sixteen allowed shifts eight pass the four-hit refusal prefix. This constitutes one independent constraint. [The native controls](native/tenE096z063.obl) start from the post-install bank, issue the five requests, then reverse all five attempts including misses. For uniform program shape the suffix continues even after an unexpected first miss. The audit checks the pinned stopping prefix separately. Across ten designated layouts, 80 of 160 pass that prefix. The five-read held-panel check from the installation theorem accepts exactly ten unshifted banks. All 160 restore. This panel is a separate experiment under the shared-shift promise and is not necessary to run the supplied genuine bank. It does not establish physical identity.

## 7. Closure statement

Given the declared comparison table, admitted seed, specified command and stable formal section, the existing dictionary realizes the grade gate, its sign, the sharp local one-bit predictor and exact represented-bank recovery. The three-phase write bound is eight for the test plus the supplied installation and inverse, with the extra preparation pair on the three exceptional fixed banks. The 28-write worst-case optimality uses the peer shortest-installation theorem. This work replays those paths and proves the test bound. It does not redo the shortest-path search or bound protocols that interleave installation and test.

No issued command follows from the return bit itself. The empirical result gives no distribution over branches, no automatic actor continuity, and no physical signed reference. The smallest information still missing is specific to the question asked. The occurrence question needs a way to separate attempt from silence, the identity question needs an interface that separates copies, and signed renewal requires a measurement of its unresolved parity. None can be supplied by the grade endpoint alone.
