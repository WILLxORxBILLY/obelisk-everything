# A polynomial-size decision procedure for two-sided signed fragment equivalence

[Blueprint generated closure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/research/obelisk-shared-boundary-5d1b7f0-7e7d98cd/new/blueprint-derive/compiler/contexts.py) reports 328 legal and 453 signed fragment transformations (including denial), on 820 distinct factors of 44 complete words. The [paired-hit reduction](PAIRED-HIT-STRUCTURAL-REDUCTION-20270101.md) and [signed-rank result](FORWARD-BACKWARD-RANK-DEFECT-20270101.md) give a way to remove the enumerated transformation tables **from the equivalence decision**. We independently reproduced those two cardinalities with the derived tests below.

## 1. A fragment is a compact constraint, not a list of all contexts

For n actors each with quota two, complete cross-hit form, initial bits P_j, and a stationary E at a prescribed even paid cut m, denote a live initial count profile c∈{0,1,2}^n, issue flag e, paid position k=sum c_j. The fixture has n=4,m=4. E does not alter active-count or signed comparison; its zero guard is assumed at the cut (verified for the actual fixture).

For fragment w record just:
- f_j, the multiplicity of each paid actor; E multiplicity f_E (0 or 1).
- a_j, parity of the paid position of the first occurrence of actor j, when present.
- t, number of paid letters before E if present.
- p, inversion parity of the paid word.

Reject if any f_j>2, f_E>1, or a repeated actor has its two positions of the same parity. This information is computable by scanning the fragment, with p obtained by tracking the parity of higher labels (or a Fenwick tree). Neither optimization strategy nor an enumerated monoid is a premise.

A live initial profile c,e admits w exactly if:
1. c+f satisfies all quotas.
2. For each used j, P_j XOR ((k+a_j) mod 2) XOR (c_j mod 2)=1.
3. If w contains E, e=0 and k+t=m; otherwise it cannot cross the E cut before E is issued.
4. End profile c+f is not the paired-hit deadlock (all initial positives closed, no negative open, some negative unused).

Proof: the first-hit guard follows from the complete cross form; subsequent hits on that actor flip permission exactly when their paid positions have the required opposite parity. Quotas enforce every intermediate count. E is stationary and fixed at its cut. The final trap test is necessary and sufficient to complete. If the endpoint can complete, every intermediate profile can complete via the remaining portion of the fragment plus that suffix. The domain is independent of the attained sign. A valid fragment sends c,e to c+f,e+f_E, and flips sign by p XOR Σ_{i>j}c_i f_j (mod 2).

Hence two nonempty signed fragment transformations on the attained signed forward quotient are identical **iff** their multiplicities (including E), domains on live count profiles, and p all agree. If both domains empty they are the same denial. For unsigned legal quotient omit p. For separate literal-action, actual-history, non-quota or physical contracts this classification is not claimed. Here live count or signed profiles are exactly the corresponding residuals because complementary terminal quotas reveal the count vector and every live profile has a completing suffix. On the real fixture the direct predicates reproduce 328 unsigned and 453 signed transformations including denial and reveal just 114 distinct domains (including empty).

## 2. Domain equivalence without enumerating the exponentially large labeled profile grid

The paired-hit theorem says unsigned live profiles satisfy phase consistency, open(P)−open(N)=k mod 2, no forward trap, and no reverse trap evaluated at 2−c. The reverse condition is exact by reversing a word of even paid length and complementing counts; E reverses to the stationary cut 2n−m. A lawful prefix and lawful completion can be concatenated since only these data determine the subsequent guards. This is reachability independent of inversion parity; the sign of a particular attained prefix is never assumed to be free.

To decide whether either domain is nonempty or whether two fragments with equal multiplicities have different domains, enumerate k=0..2n and the two e flags. For each fix, scan actors and choose c_j=0,1,2. Dynamic-program state retains:
- partial sum of c_j and partial open-balance,
- three Boolean OR flags for each of the forward and reversed initial traps and for each of the two endpoint traps,
- two Boolean flags saying each proposed fragment has passed the local quota/first-hit constraints so far.

The three trap bits say some initial-positive actor is not closed, some initial-negative actor is open, some initial-negative actor is unused. A trap means mask 100 (in low-bit-first numbering 4). For a reverse trap apply to 2−c_j. All flags update locally with one actor. Phase constraints are fixed at the start of each k,e trial. At the end accept only partial sum k, balance k%2, both initial traps false, and the requested domain predicate (one accepted or XOR of two acceptances). Backtracking a predecessor pointer yields an explicit count witness. The number of flag combinations is a fixed constant independent of n; partial sum and open-balance each have O(n) possibilities. Thus at most O(n^4) constant-state transitions across all k,e and all actors; O(n^2) rolling states, or O(n^3) state/predecessor entries for one trial to return a witness. The supplied replay stores witness vectors for simplicity, so copying them costs an extra factor n. The initial summary scan and signed inversion work are also charged. If multiplicities differ and either transformation is nonempty, they cannot be identical; if identical domains nonempty and inversion parities differ, they cannot be identical. Empty-vs-empty is denial.

This is polynomial in number of actors and explicitly supplied fragment lengths for the stated paired family. It does **not** enumerate all equivalence classes in polynomial time, find a globally shortest representative of every class, imply polynomial reduction discovery in arbitrary Obelisk programs, or decide the more general NP-hard problems. It gives a specific compositional equivalence test that can be used to certify candidate program substitutions **without** constructing the full residual automaton or transition monoid. Generic context closure remains available for other grammars.

## 3. Exact finite receipts

[Replay](fragment-equivalence.cjs) regenerates the Gram-equivalent guard grammar and its 820 factors, compares the direct summary with actual concatenation for all 231 prefixes of each factor and four extra words, and compares full signed behavior under every prefix. 190,344 domain cases, 1,745 admitted signed comparisons; 328 legal/453 signed transformations including denial. The grouped-state DP separately checks 824 nonemptiness tests and 105 equal-multiplicity pairs against explicit profile enumeration, with actual witness validity on every positive test. [Exact results](fragment-equivalence-replay.json). Executed in V8 with a strict assertion shim, not a fresh native .obl or Lean run.

The prefix-quotient 85, unsigned count 60 and signed fragment 453 are not interchangeable. The key additional reduction is a **pairwise two-sided equivalence decision** that bypasses the expensive full transform enumeration for this family. The next step is to synthesize shorter equivalent fragments, pricing both discovery and execution, and test the decision natively, then extend or locate the exact failure when the complete cross-hit or quota hypothesis is removed.
