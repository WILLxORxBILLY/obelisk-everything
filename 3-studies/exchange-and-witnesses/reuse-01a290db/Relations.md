# A bridge with several possible exits

[Main argument](Report.md) · [Exact calculation](native/relations.py) · [Extra exit](native/exits.json) · [Counterexample without a bijection](native/unbalanced.py)

## Result

Keep the finite square and Z. Let G be a total symmetric relation. Each traversal may use a different permitted edge. Put U = G Z G by existential relational composition. Assume there is at least one bijection whose graph is included in G. This is a condition on the allowed pairs, with no requirement that a particular path follow that bijection.

The following are equivalent.

* All old identity words can be distinguished from all old sign words in the new closure record.
* A single computable padded word E U S U S has no closed realization. E uses only U and S and its old code is identity.
* Every U edge switches the actual mark.
* All old closure answers are preserved.

Consequently every output of G at x has the same mark q(x), and q(Zx) = 1 + q(x). By reciprocity G exchanges the two responses on every edge. Every allowed execution therefore has the same future responses for given input responses and a given word. No deterministic choice of exit has been supplied. The two-substitution identity on the full state in the main report uses a functional reciprocal G.

## Constructing E

Begin with the identity relation from the empty word. While either f = S or f = U enlarges E, replace E by E f E f E. Also replace E by E E if that enlarges it. Stop when none does. Both letters are symmetric and total. Thus f f contains identity, all intermediate E are reflexive and symmetric, and the replacements only add edges. There are at most |X|² strict additions. Each step preserves old code zero. Store the relation and the sequence of replacements instead of expanding the word.

At termination E is an equivalence relation. On the blocks of E, either letter induces a single permutation that is an involution. Indeed E f E composed with itself equals E on the original set. On blocks the induced relation is symmetric and total with square identity. Two exits from one block would yield a two-step path between different blocks, impossible. A word w has an actual closed realization after prefixing E exactly when its block permutation has some fixed block. For the reverse implication take any path from that block and join its endpoint back to its start by E.

**Necessity.** If E U S U S closes, the product of the induced letters has a cycle of length one or two. The odd-period argument in the main report gives two words with old codes zero and two and identical closure profiles on the blocks. Prefix both by E. Whatever the surrounding contexts, rotate the closed word until this E comes first. Its closure equals the block answer just proved. We have a collision for the original experiment. This direction needs no matching assumption.

**How the block result reaches actual states.** A bijection g contained in G and its inverse belong to G by symmetry. Therefore U contains the involution obtained by traversing g backwards, applying Z and traversing g forwards. In particular the U permutation on blocks preserves their sizes. The same holds for S. Count blocks with weight equal to their size. Every physical quiet state is in an S-fixed block, so fixed blocks weigh at least half the total. If E U S U S cannot close, U sends all fixed blocks into nonfixed blocks. Weight preservation forces exact halves. The fixed blocks consist entirely of physical quiet states. All U edges must therefore toggle the physical mark.

**Sufficiency.** For x and Zx, any two G outputs are joined by U, since G is reciprocal. Their marks are opposite. Neither output set is empty, so each has a unique mark. Define q by this mark. Reciprocity and the square law now give the response table of the main report for every edge. Any closed path projects to a closed path on the four responses. In the opposite direction the involution contained in U toggles the mark and the four-state decomposition applies to this subrelation. It realizes every original positive closure. Thus every old answer agrees. Recovery follows from the frozen quotient theorem.

## Sharp controls

**A short loop misses a failure.** Index states by 4h+2p+s. Take the ordinary exchange within each hidden label and also allow the undirected edge 0 ↔ 6. The short test has no return. The four successive replacements with f = U,S,S,U make E universal. E and E U S U S are then equal as entire relations, while the original words have different codes. Even access to the whole padded relation cannot decode the sign. [Compiler collision](native/paddedPair.receipt.json)

Among 809 total symmetric four-state relations, 753 contain a permutation. Exactly four of those pass. Of 3,968 trials adding one absent undirected edge (including a self-edge) to the 128 passing eight-state reciprocal functions, 640 pass and 512 others pass only the short test. These counts are trials, since different starting choices need not define distinct modified relations. [Counts](native/relations.log)

**Without coverage by any bijection even exact closure can mislead.** Here is a 24-state witness. Use a 20-state component and an independent original four-state exchange. In the first component take all sixteen ordered pairs (i,j) of original four-state labels and add two more copies each of (0,0) and (0,2). Number originals by copy index k = 0 and extras by k = 1,2. Use S₀,M₀ for the original four-state permutations.

* G relates each triple to every available copy of its transpose (j,i). The three copies of (0,2) have only one possible image between them.
* Physical Z sends (i,j,k) to (S₀ i,M₀ j,k). It is free and involutive. Declare active every i ≥ 2 plus the original (0,0,0) and (0,2,0). There are ten active and ten quiet states, each class paired by physical Z. Physical S applies Z exactly on active states. This is the required physical square after relabeling the pairs.
* The projection to i carries physical S to S₀, and G Z G to M₀. Therefore every closure projects to an original closure. The independent four-state component realizes all positive answers. Yet some U edges connect two physically active states, for example 2 → 6 in the [physical numbering](native/unbalanced.json).

This witness preserves all old closure answers while failing universal physical switching. It separates observation through an abstract four-state quotient from operation on every actual square. The matching assumption is sufficient and cannot be discarded in general. We do not claim it is the weakest possible condition.

## A criterion without any matching assumption

There is also an exact decision procedure for the binary recovery question alone. On the blocks of E take the cycle lengths of U S. Discard repeats and any length divisible by a strictly smaller length present. **An old identity and an old sign are always separable exactly when one of the remaining lengths is divisible by four.**

To verify this, the closure function on rotation exponents is membership in the union of the corresponding sets of multiples. Its least period is the least common multiple L of the remaining lengths. Indeed any period t implies that the union contains the subgroup generated by d and t for each remaining d, since it contains every multiple of d and is invariant by translation by t. In particular gcd(d,t) belongs. A remaining length must divide that gcd, hence must be d by minimality. Thus every d divides t. The converse follows immediately.

The rotations representing old identity and old sign have exponents differing by 2 modulo 4. They are separated by rotation contexts if 4 divides L. Prefix those contexts by E, so the same separation holds on actual states. If 4 does not divide L, some multiple of L equals 2 modulo 4. Use that power against the empty word. Reflections also fail to separate them by conjugacy. Prefix both words by E to obtain a collision for all actual contexts. This argument holds for any finite total symmetric U. It does not assert eight-action recovery outside the hypotheses of the first result.
