# Must excluding one thing establish another?

[Rotate and test five examples](index.html) · [Structural proofs](Partner.lean) · [Interpretation](Establish.lean) · [Finite examples](Examples.lean) · [Replay](check.log)

## The Empty Case Theorem

There are two different questions. Does absence of x establish y? Does a recorded exclusion of x by something present establish y? The incidence data supply no notion of presence. To test necessity, [Establish.lean](Establish.lean) allows an arbitrary predicate S on existing positions with the single restriction that two present positions cannot be linked. Nothing requires even one present position. The empty interpretation works for every network. Thus absence alone never entails a particular presence. No list of exhaustive states is supplied.

## The Third Exclusion Theorem

The structural starting point is the [previous incidence model](Incidence.lean). A record has two ends, whose order is ignored. Write x # a for an explicit link. Missing records are not counted as exclusions or permissions. No complements, truth assignments, maps choosing partners or additional objects belong to the input.

For each existing x consider three descriptions of existing positions.

1. Positions linked to x.
2. Positions linked to every position in the first description.
3. Positions linked to every position in the second description.

**The third describes exactly the first.** The second includes x by symmetry. Thus the third requires a link to x. Conversely each neighbor of x is linked to every position in the second description by its definition and symmetry. This is [two and three](Partner.lean). It uses no self-exclusion prohibition and no finiteness. These are quantified statements about the given incidences, with no physical iteration. No group of positions becomes a participant. No complement of a subset in an ambient universe is taken.

## The Reciprocal Partner Theorem

Test an explicit link x # y. Require that for every recorded x # a and y # b there is also a # b. Only positive incidences enter this test. Call a passing pair structural partners. This is a question about the records, not a law imposing a partner or a logical negation.

Write x ≤ z if every neighbor of x is a neighbor of z. The test holds iff y is a least neighbor of x in this order. Equivalently, for every a,

    x # a   iff   y ≤ a.

The right side is the second description for y above. A passing link therefore lets a single position represent the entire first description of x in this precise sense. The test is symmetric. Any two partners of x have identical neighbors. Following the partner relation twice returns to the starting profile and reverses inclusion twice. One application reverses inclusion. Without self-links no profile can be its own partner. [Proofs](Partner.lean)

This yields a partial order-reversing involution on the represented profiles. It does not identify distinct positions that happen to have the same neighbors. A three-position path gives two different partners of its center with identical profiles. Both a triangle and a pentagon have no passing link. Even absence of triangles does not force representation.

## The Unblocked Partner Theorem

Only here interpret a position as blocked if some present position has a recorded link to it. Unblocked means no such blocker has been given in S. It does not mean physically possible, required, or actual.

For a link x # y in a network without self-links, the partner test is equivalent to saying no coherent S can block x and y together. Any two such blockers would themselves have a link. Conversely whenever the structural test fails, its two witnesses, possibly identical, can be marked together under this particular restriction. [availability](Establish.lean)

## The Sole Blocker Theorem

If x has a neighbor, blocking x forces y to be present in every coherent interpretation iff y is the sole neighbor of x. Necessity follows from the interpretation marking only one blocker. Sufficiency simply identifies that blocker. The two directions together require an isolated edge. This is the only case where reciprocal active blocking forces the partner in both directions, and even then both can be absent. [actual and isolatedPair](Establish.lean)

On A–B–C–D every position has a unique structural partner. The pairs are AB and CD. Mark C alone. B is actively blocked. A is unblocked and absent. This rules out even unique universal structural partnership as a derivation of presence. To deduce presence from being unblocked, a sufficient additional input would be “y is present or blocked.” [withDemand](Establish.lean) exposes that exact use of an exhaustion premise. It is absent from every earlier result.

## Scope and verification

The proofs reason about exclusions using ordinary mathematical logic. They do not derive logic or negation from the network. The distinction between an incidence, a guarantee about blockers, and an actual occurrence is essential. No recovery, collision or minimum repair experiment is used.

Run `sh replay.sh` for Lean 4.36.0 with one job and warnings as errors. The copied incidence source is compared with its original. Run `node test.cjs` for the SVG diagram. It checks all 31 coherent selections across five models and the partner criterion using a simulated document. Browser rendering was not independently verified. See [diagram checks](diagram.log).
