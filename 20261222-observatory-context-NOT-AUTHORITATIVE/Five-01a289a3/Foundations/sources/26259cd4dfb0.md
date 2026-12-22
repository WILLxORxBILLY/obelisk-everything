# What can a replacement erase?

17 December 2026 · [Lean lemma](TriangleParity.lean) · [Kernel log](parity.log) · [Enumeration](triangle_parity.py) · [Results](parity-finite.log)

## Session review

Screened 658 local thread index entries including 30 archived entries. The history database supplied latest final messages for 627 entries for keyword screening. Also inspected recent replies from 26 other recent Codex chats via the app and checked the relevant local artifacts. This is a targeted synthesis. I did not read every historical turn or replay all other projects.

The [earlier common remainder proof](../unify/research/codex-thread-outputs/01a267c5/comparison-memory/README.md) allowed silent replacements. The [parity study](../parity-from-otherness/README.md) characterized a silent-addition count. They supply complementary bits. [Static otherness](../static-otherness/README.md) still permits rest. [Relational identity](../relational-identity/README.md) gives conditional role matching with ordered snapshots. [Relational memory](../relational-memory/README.md) motivates checking joint readouts. None of these establishes which replacements actually occur. The [earlier union result](Continuation.md) concerns a different operation.

## A classification for cancelling records

Take a finite nondegenerate alternating binary space V of dimension d ≥ 4. A record S is a subset of nonzero labels with addition by symmetric difference. This assumes order independence and pair cancellation. Set

    s(S) = XOR of the labels
    m(S) = parity of the number of unordered positive pairs in S
    P(S) = |S| mod 2 XOR m(S).

Allow reversible toggles of {x,y,x+y} for distinct nonzero labels x,y satisfying the stated comparison. A toggle implements the formal replacement [x]+[y] ↔ [x+y] in any additive context. It is not a claim that all three labels are present or that a physical device executes rewrites.

| Allowed toggles | Complete class label | Classes |
|---|---|---|
| All silent triples | (s,m) | 2^(d+1) |
| All positive triples | (s,P) | 2^(d+1) |
| Both kinds | s | 2^d |
| Retain both classifications simultaneously | (s,m,P) | 2^(d+2) |

The last row takes the intersection of the two equivalences. It differs from allowing both kinds of moves. In dimension two the positive triangles give only the profile, since there is no independent silent pair.

## Proof

Every triangle has sum zero. The identity m(S+T)=m(S)+m(T)+B(s(S),s(T)) follows by counting cross pairs modulo two. It also holds for P. For a triangle with comparison b, all three internal comparisons equal b. Thus m changes by b and P by 1+b on every toggle. Empty, one positive triangle, one silent triangle and their symmetric difference realize all four pairs of bits at sum zero. Adding these records to any representative gives all four pairs at its sum.

For completeness in the positive case, let L be the span of the positive triangle masks in the binary space of records. Every linear functional annihilating L is a score f on nonzero labels satisfying f(x+y)=f(x)+f(y) for positive pairs. Extend by f(0)=0. The Lean theorem singleDefect proves that the error f(x+y)−f(x)−f(y) is constant over all independent silent pairs. Briefly, for fixed x any two silent partners admit a common positive neighbor silent against x. The positive relations identify the errors through that neighbor. A simultaneous transvection preserves the error because it changes f(u) by B(u,q)f(q). Transitivity then moves the first argument to any other nonzero label.

The linear map taking a score to this common error has a one-bit target. Its kernel consists of ordinary linear forms on V, since zero inputs and equal inputs give zero error automatically. Thus the annihilator has dimension at most d+1. The quotient has the same dimension by finite-dimensional rank-nullity. The invariants (s,P) already distinguish 2^(d+1) classes, forcing equality. This counts all classes, even if one uses nonlinear observations. The silent case is the earlier common remainder theorem, with zero treated as the empty record. One opposite-kind toggle then connects the two classes over every sum. This also proves the both-kinds row.

## The next test

For a specified family of observations on cancelling records, call a mask invisible if translating any record by that mask preserves all the observations. Invisible masks form a subgroup. If observations include the aggregate and collectively respect all simultaneous comparison symmetries, check representative positive and silent masks separately. For either orbit, one separating context rules out invisibility of the entire orbit. Invisibility of a whole orbit supplies its full span. If both orbits are detected, further tests are needed since their combinations could still be invisible. In particular length parity alone detects both kinds while ignoring their sum.

The concrete question is whether the existing operations can distinguish the empty record from a silent triangle in a common context without direct access to length, support, or a preassigned parity score. If all available operations factor through s, neither kind is detectable. An affirmative result must exhibit a primitive operation that does not so factor. This is an operational question independent of the counting theorem.

## Verification boundary

The general dimension argument is written here. Lean proves six new lemmas including the single-error lemma. Run bash verify-parity.sh in the setup described in README.md. The Python check computes both ranks in dimensions 2, 4, 6 and 8. For d=4 it exhausts the records and all individual mask translations. Obelisk Core checks recovery in both directions on the distinct class-label rows for the positive case, with a collision for s alone. It does not establish which operation is physically admissible. No priority claim is made.
