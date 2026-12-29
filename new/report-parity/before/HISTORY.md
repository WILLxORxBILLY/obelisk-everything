# What can be identified before a reading is chosen?

**Distinct ordered construction trees always differ under some finite compositional reading.** For a particular pair, a finite reading can recognize the first tree among *all* trees. A single finite reading can also recognize every construction through any chosen finite depth. The reading may depend on the tree or depth being asked about.

This statement concerns the indexed, ordered trees already defined in `ByDepth`. It makes no demand to observe them, retain extra bits, change the test of legality or execute an act. Identical trees made on different occasions are the same `Item`. The reader has no time, occurrence number, node-sharing information or execution log to distinguish them.

## Source and scope

The pinned source is `8132b39c:framework-20261223/checks/pending/ByDepth.lean`. Lines 12–30 specify a start by its position in an arbitrary list and a product by its ordered children. `Good` requires an available start or two good children whose meanings pass the test $B$. The source supplies the following results.

- `same_in_every_order` at line 47 identifies the set of items eventually present in each complete run with the good trees.
- `upTo_iff` at line 72 and `once` at line 90 give a duplicate-free finite list of the good trees of depth at most $d$.

[History.lean](History.lean) uses these definitions directly. The proofs allow any inhabited meaning type, any binary meaning update, any Boolean interaction test, and any finite start list, including the empty list and duplicate meanings. They do not require `ByDepth.Rules`. The complete-run premise occurs only in `run_test`.

The distinction matters for the source's F13, especially O13.1. A mathematical function of a derivation can inspect its construction. Whether a formulation makes that information operationally available is a separate question. A test here can name a starting **position**. No invariance under permutations of indistinguishable starts has been imposed. See `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md`, lines 16–26, and the framework's `CHAIN.md`, steps 85 and 93.

## The universal map

Assign each start position a value and give a binary operation on values. For every legal tree, the value at its root is then unique. In `initial` the seed equations are required only for available positions and the product equation only for legal products. The witness is evaluation by recursion. Structural induction proves uniqueness. A total operation in a `Reader` supplies convenient values on unused arguments. Those values never enter the uniqueness argument on legal trees.

Thus each compositional reading has a unique evaluation on legal trees. Distinct readings can make different identifications. Intersecting their equalities still gives just tree equality, even if the readings considered have finite state spaces.

## A finite test

For a finite list $Q$ of target trees let $P$ be the set of all their subtrees, including each target itself. Store a tree in $P$ exactly. Send every other tree to one outside state. To combine two stored trees, try their ordered product against $P$. An outside input always gives outside, since a product belonging to $P$ would have both children in $P$.

This has $|P|+1$ available states, however often a subtree occurs. Its correctness is `probe_read` and `probe_exact`. Setting $Q=[x]$ proves `finite_identity` for any two trees, including raw terms. For a complete run, `run_test` says the test ever finds $x$ exactly when $x$ is legal. This is an eventual statement with no bound on waiting time.

Take $Q$ to be the entire source list through depth $d$. Its subtrees are already in the same list. By `round_pool` and `round_probe`, two legal trees give the same answer exactly when they are equal or both have depth greater than $d$. The test needs at most the length of `upTo d` plus one states. The outside state may be unused.

## Exact minimum when meaning must remain available

Suppose a reading determines the meaning of every legal tree. Require that it answer the individual equality question for each $q$ in a finite list of legal targets. This asks more than testing membership in their union.

**Every subtree of every target must then have a reading unique to that tree.** If a subtree had the same reading as a different legal tree, replace one occurrence by the other tree. Their meanings agree, so each ancestor is still legal. Compositionality preserves every ancestor's reading. The modified target differs from the original, contradicting its individual equality test. The Lean proof `required` descends through the two child positions separately.

Conversely, `watch` stores the meaning and the finite test together. It meets both requirements. The theorem `coarsest` gives an equivalence. A reading meets both requirements exactly when every pair it identifies on legal trees is also identified by `watch`.

For the minimum count, write $M_{\rm out}$ for the meanings of legal trees outside $P$. The exact number of **reached** states is

$$ |P|+|M_{\rm out}|. $$

Count a meaning in $M_{\rm out}$ even if it occurs inside $P$ as well. The theorem `image` gives the complete description of the reached states of `watch`. The theorem `minimum` injects these states into the reached states of every competing reading.

The theorem `finite_iff` proves that such a finite-state reading exists exactly when the reachable meanings admit a finite list. The ambient meaning type may be infinite. The forward construction trims the product reading to a finite cover and uses one fallback for inputs outside the legal domain. In the other direction, each reached state determines one meaning. Under this finiteness condition, `legal_identity` proves equality of legal trees is the intersection of the equalities of all finite meaning-retaining readings.

## Verification

Lean 4.15.0 core only. The pinned `ByDepth.lean` has SHA-256 `a6600b7031981df4dcfeff4f98185c1edfb9a23e2d7089771e4bf8f301f3ebb5`. Compile the pinned file in an isolated directory with `lean -j2 -DwarningAsError=true -o ByDepth.olean ByDepth.lean`. With that directory on `LEAN_PATH`, run `lean -j2 -DwarningAsError=true History.lean` here. Both checks exited 0. The [axiom log](logs/History.log) has 15 reports using only `propext`, `Quot.sound` and, where needed, `Classical.choice`.
