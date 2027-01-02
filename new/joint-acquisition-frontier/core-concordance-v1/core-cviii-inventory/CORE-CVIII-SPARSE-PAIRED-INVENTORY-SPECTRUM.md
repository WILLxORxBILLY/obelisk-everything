# Core CVIII — Exact low-cost spectrum of anonymous paired source inventories

This composes Papers 33's new source-reconstruction theorem with the Cursor native-occurrence distinctions and the original binary charged comparison rule. Under the stated paired-frame and calibrated-window contract, the first nontrivial alternate inventory needs eight excess source turns. We now classify *all* possible alternate inventories through sixteen excess turns, and every inventory whose individual replay multiplicity has support at most three. The entire cost spectrum is divisible by four, not just by two.

Source pins:
- [Papers 33, Incidence](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/Incidence.md), Theorems 2–3, exact conditional observation and saturation contract.
- [Papers 33, Reconstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/Reconstruction.md), Theorems 4–6, paired orthogonal ambiguity and eight-extra margin.
- [Cursor native occurrence/reuse](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5fed6f21c7efb838ea5d10ba900e9b6a2ef71304/new/native-occurrence-reuse/PROOF.md): the later answer, occurrence and future congruence are logically distinct; original/current complete comparisons cannot detect issuance at a fixed point.
- [Master unification TWIN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf3dc89d210d820dbd8dd7b2de986f4370f7107f/new/master-unification/selection/TWIN.md): even a complete signed gate can forget the integral sign of an actual word. The present theorem prices a different loss, inventory ambiguity, and does not supply the missing intervention.
- Classical orthogonal matrices over F2 and transvections are established mathematics; see [Parametrization of self-dual codes by orthogonal matrices](https://www.sciencedirect.com/science/article/pii/S1071579706000347). We prove the sparse-weight classification and its contact-cost interpretation directly; worldwide novelty is not adjudicated.

## 1. Native source model and cost

Keep the common q-hot silent inventory, rank saturation, fixed inventory cap and faithful cut contract of Papers 33. Let the reported differences be an ordered paired candidate basis of n profiles. Every compatible actual unordered paired inventory is represented in that basis by the columns of O with O^T O=I over F2; column permutation is irrelevant. For each reported candidate basis vector e_i, the actual actor parity vector is O^T e_i, so its minimal number of source turns is the Hamming weight of row i (all hot actors commute and each is productive at q). The sum of minimal source turns is wt(O), and the excess minimum over the n candidate singletons is

c(O)=wt(O)-n.

This is a minimum over compatible hidden words, not the actual number of turns, because inserting two more turns of one actor preserves the released effect. With an external total cap n+b, the set of admissible inventories is exactly c(O)≤b: each is realizable by the parity-required turns once each. If exact total count, rather than cap, is known, additionally require even remaining difference.

## 2. All-size mod-four quantization

All columns have odd weight w_j=2k_j+1. Pairwise distinct rows are orthogonal, so their integer overlap counts are all even. Summing every distinct row-pair overlap gives sum_j binom(w_j,2), which is therefore even. Since binom(2k+1,2) has parity k, it follows that sum_j k_j is even and

**c(O) is divisible by four for every binary orthogonal O.**

This is a joint global constraint on the minimal incidence ledger, different from the even surplus produced by repeated turns on one fixed inventory.

For even n, complementing every entry of O is another orthogonal matrix. Indeed it is multiplication by I+11^T, the native transvection along the even all-ones vector, since each row and each column has odd sum. It is an involution, exchanges cost c with n(n−2)−c, and bijects unordered inventories. Thus the full count spectrum is reflection-symmetric for all even n. For n=8 the exact endpoints are 0 and 48, and the enumerated spectrum is symmetric around 24.

## 3. Complete weight-three sector

Claim: If all columns have weight at most three, the unordered inventory is a disjoint collection of unchanged singleton coordinates and blocks of four coordinates, on each of which the four columns are the four complements of a coordinate. Equivalently each nontrivial block is I_4+J_4 (over F2, J_4 all ones), the weight-four transvection.

Proof: A singleton column kills that coordinate in all other columns; delete these private rows/columns. In the residual square orthogonal matrix all column supports are triples. Distinct triples have intersections 0 or 2. Sharing two coordinates is transitive among distinct triples: if the first and third each share two with the middle triple, they intersect in at least one, hence in two. Thus components are pairwise-2-intersecting families, disjoint in their support. A component's union size must equal its column count: independence forces no fewer coordinates, and all components together account for exactly the square residual matrix dimension.

A family of distinct triples pairwise intersecting in two coordinates has one of two forms: a common pair, or all triples contained in a four-set. To prove this take two triples {a,b,c},{a,b,d}. A third triple not containing both a,b must be either {a,c,d} or {b,c,d}. In its presence any further triple containing a,b must also lie in the same four-set; a triple not containing both must be one of those two. A common-pair family with k columns has union k+2 and cannot give a square component. A four-set family has union four and at most four columns, so the only square component has all four triples. This completes the proof.

Consequently for any n and k≤floor(n/4), exactly

n! / ((n−4k)! (4!)^k k!)

unordered paired inventories in this sector cost 8k excess turns. This is an explicit all-size combinatorial class, not a bounded search.

## 4. Full spectrum through cost sixteen

Delete singleton columns and their private rows as before. Let r be the remaining number of columns. Each costs at least two excess, so at c≤16 we have r≤8. For r≤5, weight five is either impossible or the all-ones vector, which cannot be orthogonal to any other odd-weight column; hence the weight-three theorem applies.

For r=6, residual columns weigh 3 or 5. With no weight-five column the previous theorem excludes r=6. With one, its missing coordinate must be in all five remaining triples. Their two-element remainders form a pairwise-1-intersecting edge family on five coordinates. Such a family is a star or triangle and has size at most four. So one is impossible. Two weight-five columns are possible: if they omit coordinates a,b, every remaining triple must contain both a,b. The four triples must then be {a,b,x} over the four other coordinates. This is an orthogonal basis and has cost 2·4+4·2=16. There are exactly binom(6,2)=15 such bases on a fixed six-set. Three or more weight-five columns give cost at least eighteen.

For r=7, the only possibility not already excluded by the weight-three theorem is one weight-five column and six triples (cost sixteen). Write A for its five-set and let p,q be the two missing coordinates. Each triple must consist of a pair from A and one of p,q. Within either p or q class the pairs intersect in exactly one coordinate; across classes they either coincide or are disjoint. If a class has at least three pairs, no pair in the other class may coincide with one of them (it intersects the others singly). So every pair in the other class must avoid the union of the first class, a set of size at least three. At most one such pair exists on the remaining coordinates. The first class has size at most four by the edge-family argument, giving total at most five. If both classes have at most two the total is at most four. This excludes r=7.

For r=8, every column must have weight three; the theorem forces exactly two disjoint four-blocks. Each fixed eight-set has binom(8,4)/2=35 partitions. We have exhausted every possibility.

**Exact count** of unordered paired inventories with minimal extra turn cost c through 16:

| c | Number |
|---:|---:|
|0|1|
|8|binom(n,4)|
|16|15 binom(n,6)+35 binom(n,8)|
|all other c≤16|0|

The sixteen-contact alternatives are two genuinely different geometric types: a six-profile overlapping construction (two weight-five columns), or two independent four-profile transformations. A count alone cannot distinguish their support structure.

## 5. Prediction and actionable check

A total cap of n+7 uniquely determines the unordered inventory under Papers 33's stronger paired and saturation assumptions. From n+8 through n+15 precisely 1+binom(n,4) inventories are possible; at n+16 it grows by the two families above. If the receiver must distinguish all of those candidates with a freely chosen binary code, the information-theoretic worst-case record is the base-2 ceiling of the count; this does not assert the available physical probes can generate that optimal code. For even n, maximal mixing is paired by the complement involution with the same counts at the opposite cost edge.

Native logic: the actor parity vector is obtained by the actual F18 otherness displacement and the supplied paired duality; the support identities are exact binary combinatorics. The model does not infer the stationarity or bounded inventory, actual delivered count, physical incidence, or existence of the common source. Unknown occurrence must remain a separate predicate, as Cursor and Papers both show.

Replay independently enumerates every unordered orthonormal basis through n=9; the exact per-size counts are in replay.txt. It checks the full low-cost coefficients, weight-three formula, and reflection of the entire even-size spectrum. No new Lean or native execution claim; the all-size handwritten proofs above are independent of finite enumeration.
