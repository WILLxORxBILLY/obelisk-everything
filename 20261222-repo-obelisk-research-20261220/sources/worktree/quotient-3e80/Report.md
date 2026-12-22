# The state with no active past

[Interactive diagram](index.html) · [All 32 definitions and executed examples](Words.md) · [Lean](Core.lean) · [Native program](Orbit.obl) · [Receipts](run.log)

## What the record forced

**The Active Image Theorem.** In the [earlier Device model](../first-orbit-3e80/Orbit.lean#L37), define an active predecessor of x to be a y with Uᵤy = x and u ≠ o(y). For arbitrary state sets, including infinite ones,

    x has an active predecessor   ⇔   Uᵤ² x = x for every u.
    R = Uₐ² ∘ Uᵦ²
    R x = Uᵤ² x whenever u ≠ o(x).
    o(R x) = o(x)                     R² = R.

R is a canonical map onto the active image. Any two distinct actors in either order give the same map. Every state outside the image loses its distinction from R x at the first active encounter, whichever active actor is chosen. Both alternatives are legal inputs and R x is reachable from x. No clock, trace query, demand for inversion, or produce operation enters this theorem. [Lean proof](Core.lean#L7)

**Assumptions.** A chosen positive plane gives the three nonzero endpoints a,b,c. Tᵤ fixes u and exchanges the others. Each actor is total on X. Its endpoint follows [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), o(Uᵤx)=Tᵤo(x). Silence fixes the whole state, Uₒ₍ₓ₎x=x. The [F19 crossing](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) holds on the whole state, UᵥUᵤ=U_{Tᵥu}Uᵥ. These last two lift endpoint identities to implementation identities. The existing Device also points to a state over a. The proof of the active image never consults that point.

**Proof.** Crossing twice makes each square commute with every update. For p=o(x), Uₚ fixes x and Uᵤ²x by silence. Move Uₚ through Uᵤ² by crossing. It follows that Uᵤ²x=U_{Tₚu}²x, equating both active squares. On an active output y=Uᵤx, the square indexed by p fixes y by commutation. Since p differs from o(y), both active squares fix y. The silent square does too. Conversely a state fixed by all squares is the active output of Uᵤx for any active u. The first active square in R lands in this image, and the other square then fixes it. Finally UᵤR x=Uᵤ³x=Uᵤx since the square fixes the active output. This identifies exactly which difference is lost.

**The Binary Carrier Theorem.** Suppose all 2ⁿ states carry one of the three endpoints. Even without silence and crossing, at most one actor can be injective. An injective finite update permutes its carrier and bijects the two endpoint fibres it exchanges. Two such actors equate all three fibre sizes. Three cannot divide 2ⁿ. [Lean proof including finite binary vector spaces](Global.lean)

With the Device laws, at least one state therefore has no active predecessor. On four profiles there is exactly one. The active image contains a state above each endpoint by applying R to the known representatives. The fourth is outside. Thus the initial state of the transient branch can be identified from the updates alone. Every active encounter from it enters the triangle. [Uniqueness](Core.lean#L89)

**The Triangle Decomposition Theorem.** More generally the active image is a disjoint union of triangles. Indeed on it every actor squares to identity. Starting at a point over a, the [existing transport table](../first-orbit-3e80/Orbit.lean#L48) identifies start with back and gives a closed triangle. Any other endpoint reaches one over a and can return by the same actor. Consequently two intersecting triangles coincide. Every remaining state attaches to exactly one triangle by R. It stays put on silence and otherwise moves exactly as its attachment would. For a finite carrier the number of states outside is |X|−3k, with k the number of triangles. Hence at least one for even n and two for odd n on 2ⁿ states. These bounds are sharp for n≥2. Use floor(2ⁿ/3) triangles and attach the leftover states to any vertices. For an attached state the crossing is inherited from its attachment once either side has an active step. Both sides stay silent exactly when both actors equal the starting endpoint. This decomposition and sharp family are paper corollaries of the checked identities.

## What it did NOT force

**The Three-State Separation Theorem.** Three different questions have different answers.

* A closed run of three states is legal. The [native control](Controls.obl#L9) compiles the nonzero triangle reversibly. The [earlier countermodel](../first-orbit-3e80/Orbit.lean#L106) satisfies every crossing. Even on the full four-state machine below, changing only the start from zero to a avoids every reachable merger. [Lean warm start](Internal.lean)
* An onto three-label quotient of the full plane respecting other in every argument context is impossible. Pick representatives i,j,k for the three labels. Their sum l must share one label, say i. Translating i and l by i+j gives j and k, a contradiction. [Lean noThree](Core.lean#L117)
* A reachable three-state orbit also fails if every difference other(x,Uᵤx), including silence, must itself be encounter-reachable. On the triangle every ordered pair is a one-step transition. Self-cancellation puts zero inside. The two remaining states have a difference distinct from all three by cancellation. [Lean forced](Internal.lean#L9) uses no coordinates.

[D2](../../../ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md) constructs disagreements. It does not say that every query value is an encounter state. F19 explicitly distinguishes a rewrite from its execution. A three-state compiled record can coexist with a four-value expression space. Full-carrier endpoint typing, reachable difference closure and a chosen start outside the image are different commitments. No scheduler follows from any counting argument. Even the unique transient can take its silent actor forever.

## Exact minimum repair

**The Return Bit Theorem.** On any four-profile Device, define m(x) by equality x=R x. This Boolean is derived by replaying two squared actors on a copy in the mathematical model. The pair (o(x),m(x)) identifies x, since there is one recurrent representative per endpoint and just one transient. So does (Uᵤx,m(x)), since the new endpoint determines the old one. For a merging actor a constant tag fails on x,R x. Thus exactly two tag values suffice and are necessary in the worst case. [Lean bit and repaired](Core.lean#L145) with [Core.recovery](Core.lean#L102) directly applying Obelisk.recovery_iff_constant_on_fibres. This is side information for an inverse. No side register was stipulated for the forward update. A physical replay on a copy would require access to that input.

**The Feedback Fork Theorem.** The [parallel residual construction](../generated-29078/Read.md) uses turn and produce. Here one profile suffices. With z=other(a,a), c=turn(b,a), write

    E(x) = other(turn(x,a), other(turn(a,x),x))
    A(x) = turn(a,x)       B(x) = turn(b,E(x))       C = A ∘ B ∘ A
    F(x) = turn(other(x,B(x)), B(x)).

E maps zero to a and fixes all nonzero profiles. Decode by E. The [native table](device.json) in order z,a,b,c is

| Input | Endpoint | A | B | C | R | F |
|---|---|---|---|---|---|---|
| z | a | z | c | b | a | c |
| a | a | a | c | b | a | a |
| b | b | c | b | a | b | b |
| c | c | b | a | c | c | c |

The two histories ε and bb have identical endpoints under every ordinary suffix by [noSuffix](../first-orbit-3e80/Orbit.lean#L265). Yet F gives different endpoints. It reads the disagreement during the computation, before discarding x. It cannot be applied retrospectively to B(x) alone. [Internal.minimum](Internal.lean) applies the recovery theorem to the joint current and feedback endpoints. [Native fork](Feedback.obl) and [generated Lean](Feedback.lean) check the concrete separation.

**The Four Checks Theorem.** For three distinct profiles chosen from the plane, omission of zero fails precisely the diagonal checks. If zero is present, precisely the unordered pair of nonzero representatives fails. Hence one diagonal and all three unordered pairs are a minimum fixed panel of membership checks across arbitrary label assignments. This counts fixed tests from that menu, not adaptive complexity. The Core audit uses all 24 injections plus the full-plane control. Each missing class collides with that control if its test is removed. [Force and Core replay](run.py) checks all 16 masks and the three minimum costs 4,1,1 for panel, feedback supplement and inverse supplement. [Core input](AuditIn.json) · [output](AuditOut.json)

## Next foundational reduction

The exact condition for a pointed run to admit a merger is that its start lacks an active predecessor. If inside, all updates preserve the image and act there as permutations. If outside, either active choice merges it with its return. Thus a proposed initialization principle can be tested directly against the active image, without introducing a history bit. A law compelling an actual event must additionally exclude indefinite silence.

## Verification scope

Run bash replay.sh for the deterministic audit or bash replay.sh --lean for the single-file checks. [Input hashes](INPUTS) · [output hashes](SHA256SUMS). Orbit is compiled from the preceding study into this folder. Controls, Lines and Tests are reused from that study. Panel adapts its Seed. The 32 dictionary words are exercised across six programs. The sole produce call is a separate negative control. The compiler’s 21-theorem certificate concerns Feedback. The abstract Lean proofs and the executable tables are separate checks, with no claim of a verified compiler translation. The panel build and encode judgments use declared language costs. A Boolean tag, a paid change, a probe count and a state count measure different resources.
