# When some disagreements have no participant

The all-label theorem has a real restriction. In the [cycle of nine](../Grand-Recovery-01a28995/Nine.md), positive products reach 36 of the 63 nonzero directions. Completing the span silently changes the available experiments. Here is a test that works on the actual active set.

## Input, observation and two distinct obstructions

Start with a finite symmetric self-silent binary table with distinct nonzero rows and a connected positive graph containing an edge. On a positive encounter require the result to compare with every old probe by disagreement of the parents' answers. This is a testable condition on the table. It makes the active rows a set A closed under adding positive pairs. It does not require all sums to be present. The row span V carries the canonical nondegenerate alternating pairing of [Rows.lean](../location-completion/quadratic-boundary/Rows.lean). In brief, extend pairings bilinearly on formal combinations of rows. A relation is a zero row exactly when it pairs to zero with every generator. Quotient by those relations.

Assume again two forms per row, deterministic active results, order reversal, and legal reassociation. The transmission and partner-independence arguments in [Forced](Forced.md) use only active sums. Obtain the square bits q on A. The following algorithm decides whether an associative group with a common central sign realizes ALL the given active products. It also prices the smallest one.

**Line test.** Choose any symplectic coordinates on V. Form the reference lift L(a)=i^(q(a)+q₀(a)) Xˣ Zᶻ, taking the exponent modulo two, where q₀=x·z. Because q sums to one on every active line, every active product closes up to sign. Compare the observed order table to the reference. The three relative signs per line must agree by the square equations. Call the single discrepancy f. Solve one binary equation for each active line

    g(a)+g(b)+g(a+b)=f(line).

Failure means that some set of lines uses every point evenly and has odd total discrepancy. It is a certificate against any common group implementation, even with extra hidden group elements. Success gives an implementation by changing the signs of the reference lifts. An individual four-line check from [Gluing](Gluing.md) is such a dependency. In a sparse set the decision test keeps all dependencies rather than presuming those short checks suffice.

**Size test.** On A alone, ask whether q+q₀ is the restriction of a linear form on V. If yes, the minimum order is 2·|V|. If no, the minimum is 4·|V|. This is a separate test after the first has succeeded. The first test concerns the consistency of the observed local signs. The second asks how much central information complete multiplication requires.

## Why even a larger group cannot bypass the line test

In any putative group the signs and squares are fixed by active products and cancellation. Silent distinct charges must commute. Indeed any two nonadjacent vertices have a common positive neighbor. Otherwise take a shortest path of length at least three. Replacing its first two internal vertices by their sum shortens the path because no chord was present. With the common neighbor t, use the factorization of a by t and t+a. Both anticommute with b.

Introduce a binary vector space W with one formal generator per actor and only the relations a+b+(a+b as an actor)=0 on positive lines. Write this precisely as W=F₂^A modulo the span of the incidence vectors of active lines. It surjects onto V. In the candidate group modulo the common sign, all generators commute, square to identity and satisfy those same relations. The same holds in the reference group. Choose an ordered basis of W from the actors. In either model form canonical words by multiplying those basis lifts in order.

The rule for multiplying canonical words is identical in the two models. Move like factors together using the forced commutators, and cancel duplicates using the forced squares. Every actor differs from the canonical word of its W-coordinate by a sign in each model, since equality in W implies equality modulo the common sign. Take the difference of those two choices of sign at every actor. This gives exactly the required function g. Even if different basis words become equal later in one model, the argument still works. It only uses relations already valid in W.

## Minimum size and the exact price of a missing actor

Any two different aggregate vectors have different commutation rows against A, and every aggregate occurs as a word. This gives the lower bound 2·|V|. If q+q₀ extends linearly, signs and lifts for all of V close at that size. Otherwise a dependence among A with sum zero has odd total q+q₀. Multiply one representative of each term of that dependence. The product commutes with every actor. Its square is minus identity, since its square bit is the sum of the q values plus the sum of all pairings, and the latter is the sum of the q₀ values by polarization at total zero. This gives four distinct central values over every aggregate. The reference Pauli realization attains 4·|V|.

For a homogeneous actor set, meaning every unsigned charge can be moved to every other by an automorphism of the signed table, q must be constant. On an active triple that constant can only be one. Hence the size test is exactly whether A lies in the one-set of a quadratic refinement. For the nine seed rows the 36 reachable charges have this property. A single new zero of that same refinement, other than zero itself, breaks it because the seeds already span and determine the refinement. The change in minimum order is 128 to 256 even before granting every other missing direction. This statement assumes that the added actor also has negative square. The restricted method applies to the resulting positive closure. No new dimensions of unsigned comparison are involved.

The [earlier central-square analysis](../Grand-Weave-01a28996/Fourth/Synthesis.md) starts with a product and assigned actor signs. Here the active signed table is input. Its own repeated encounters determine the squares. Its missing silent commutations are deductions. The line test can reject the table before any price is assigned.
