# Composition from relational completion

## Two uniqueness statements

Work in the previous nondegenerate alternating binary space V. The relation R(x,q) means B(x,q)=1. Every q here is a mathematical variable in V. No trace, event, physical query or order of execution is involved. The formula below uses R alone. The proofs of existence and uniqueness rely on the specified model of R, including its binary linear structure.

**Explicit definition.** Call w admissible for x,y when it is silent at every q where x and y agree. Among admissible charges take the one whose positive profile contains every admissible positive profile. This is a first-order formula in R (top in Closure.lean). It introduces no operation on charges. The order is logical implication between predicates. The rule to take the greatest profile is a choice of mathematical specification.

The agreement set is the kernel of the comparison functional of x+y. Any binary functional vanishing there is either zero or that same functional. To see this, a nonzero candidate has a positive test r. At any q where it vanishes, q+r is positive, so the functional of x+y takes the same value 1 at q+r and r. Hence it vanishes at q as well. Nondegeneracy turns this into the exact candidate set {0,x+y}. The greatest profile is unique even when those coincide (pool, graph, relational, total). The graph is associative (associative). On positive pairs it is exactly the previously proved Third relation (positive). It returns zero on equal inputs, the other charge on a zero input, and the sum on unequal silent inputs. As a statement about profiles the rule is equivalent to disagreement. It does not independently derive binary arithmetic from an arbitrary graph.

**Implicit characterization.** Use only the Third relation on positive pairs as a partial multiplication table. On the same carrier there exists exactly one total associative extension (uniqueExtension). No symmetry, commutativity, prior unit, cancellation, dimension bound or greatest-profile criterion is assumed here. This is a uniqueness theorem about possible extensions. Requiring agreement with the third charge on positive pairs remains a condition.

1. A positive triangle has cyclic products. Associativity equates its three squares and makes the square of a vertex act as an identity on its neighbors on both sides. Any two nonzero charges have a common positive neighbor, so the squares coincide. If that common square were nonzero it would have a positive neighbor, contradicting the positive table. Thus it is zero. Associativity then also handles the zero square (edge, units).
2. For distinct silent nonzero x,y write w for their product. Associativity gives x acting on w returns y. Thus w is nonzero and silent against x. If q sees x,y,w, the two bracketings of q,x,w force (q+x)+w=q+y, impossible on pairing with q. Hence w is silent against every common positive test. Adding a common positive test to a common silent one shows w is also silent against every common silent test. The candidate set proved above now forces w=x+y (finish).

## Why ordinary closure cannot select an output

The double orthogonal hull retains the charges silent on all common silent tests. Even a positive triangle gives the same hull for all its input edges. Open triangle.html to switch edges. The input pair is still available to the explicit definition. Forgetting the pair and keeping its hull is a strictly weaker reading.

Directly by Obelisk.recovery_iff_constant_on_fibres, hullCollision rules out decoding the sum from the hull. By that same theorem hullRepair requires and suffices to separate every pair of different sums in each hull fibre. On the three input pairs of a fixed positive triangle, triangleRepair proves this is exactly injectivity of the extra reading, so three values are necessary and sufficient there. By the same fibre theorem agreementRecovery suffices on all inputs, and agreeExact proves its fibres coincide with the sum fibres.

The earlier constant-zero and meet operations still satisfy ordinary hull membership and associativity. Neither extends the positive Third table. No theorem here compels a separately postulated operation to follow that table or a physical system to instantiate anything.

## Verification

Run bash verify.sh from this directory. Lean 4.36.0 checks the five modules with -j1 -DwarningAsError=true and replays their declarations. See proof.log and axioms.log. checks.py constructs the relation directly in 2, 4 and 6 binary dimensions, exhausts 4,368 ordered pairs and checks all triples for associativity. It compares profiles by set inclusion. Native Obelisk Core evaluates 15 finite recovery problems in 65 batches of whole fibres. Repeated identical record-target pairs are coalesced. No fibre is split across batches. cases.json and core.json store arrays of plans and receipts. These finite tests supplement the dimension-independent Lean proofs.
