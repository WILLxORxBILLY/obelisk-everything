# What identity can otherness recover?

[Two triangles](Shared.html) · [Lean](Shared.lean) · [Finite check](shared-finite.log)

## Separate the two claims

Use two argument positions in one expression. A position carries no time or persistence information. In the completed nondegenerate binary algebra the profile itself is an element of V. Complete comparison agreement implies equality in V. Two different elements of V with identical complete profiles would contradict nondegeneracy.

To ask about representatives of the same profile, allow a surjection p from possible constituents X onto V. Compare constituents by B(p(x),p(y)). This is a test of what the observations determine. It does not posit that extra copies exist. The earlier [identity calculation](../minimum-recovery/identity/README.md) proved insensitivity for recursive disagreement. Here we also allow quantification and joint questions.

## Duplication invariance

An assignment e maps input positions to constituents. Allow any atomic predicate on the projected assignment p ∘ e. This grants arbitrary profile calculations, even equality of profiles. Close questions under negation, conjunction and existential replacement of any position. These also express universal quantification. Direct equality of representatives, counting distinct representatives and primitive relations that change when a representative is copied are outside this language.

For any two surjective presentations p and r, assignments with the same projected values agree on every such question. The atomic case is immediate. Negation and conjunction preserve agreement. For an existential witness in one presentation, surjectivity supplies a witness with the same profile in the other. Replace the corresponding positions and use induction in both directions. This proves duplicateInvariant without assumptions about size, linearity, a clock or a measuring device.

Consequently a question defining equality of the two representatives exists exactly when p is injective. For necessity take p(a)=p(b), then compare (a,a) with (a,b) in the very same domain. Even the population size agrees. Sufficiency uses equality of profiles, itself testable by agreement on every comparison in the nondegenerate case. The many-to-one presentation is a counterexample to deriving representative identity from profile data. It is not a second nondegenerate vector space of distinct copies.

## Where a joint operation could change the answer

Suppose two positions have the same nonzero profile v. A sum over distinct representatives is v if the inputs are identical and zero if they are distinct. Therefore this operation implements equality on that fiber. Conversely, an equality test suffices to compute the sum by branching. This is the extra power that needs independent justification. Zero is exceptional because both sums then vanish. Renaming invariance alone would permit an equality test, since even an arbitrary permutation preserves the diagonal. Duplication invariance tests a stronger property.

The earlier [two-triangle result](Continuation.md) reconstructs support in profile space under set union. It remains valid. In fact the orientation calculation needs only that space. For the two generating triangles {1,2,3} and {1,6,7}, the unique common profile 1 persists under splitting a representative. A shared role is recoverable even when shared numerical identity is undecidable from the observations. Neither multiplicity nor continuity of a bearer follows.

## Verification

Run bash verify-shared.sh as described in README.md. The replay checks all theorem declarations, excluding compiler-generated unsafe implementation helpers as identified in shared.log. Run python3 shared.py with the sibling Obelisk Core. The script exhausts 90 unordered pairs of intersecting canonical triangles in dimension four. Each is evaluated twice on the same carrier V × {0,1}, changing the representative of just one slot. Full rows on V suffice since both copies of each probe duplicate its answer. Five Core checks compare recovery of the assignment bit. The two successful controls are supplied with a sum already computed using literal identity. They cannot serve as evidence for deriving that identity.
