# Core LXXXIII — native positive-product force at a supplied record is coNP-complete

This is the standard-complexity companion to LXXXII's exact finite query prices. The native product menu itself can encode arbitrary satisfiability constraints as rank scales. The construction uses only independent positive charged pairs in a split binary quadratic space, and every solution of the chosen zero fibre is neutral. This is not a conjectural P/NP separation.

## Statement
Input: a binary split nondegenerate quadratic grade space (V,B,q), a list of pairs (a_i,b_i) with q(a_i)=q(b_i)=B(a_i,b_i)=1, and the product-read record that is zero in every entry. Product reads are B(a_i,x)B(b_i,x). Ask whether this fibre contains a nonzero grade. The decision problem is NP-complete; counting its nonzero grades is #P-complete. The complementary statement that the zero record forces the zero grade is coNP-complete. In the construction, one ordinary binary comparison t also has a precise Force Logic interpretation: the attained fibre contains grade 0 with t=0, and t=1 is possible exactly when the Boolean formula is satisfiable. Thus forcing t to be false at this supplied record is coNP-complete. This concerns a supplied record, not a global coverage claim across all records.

Membership is elementary: a candidate binary x is a polynomial-size witness verified by the listed pairings, and the nonzero count is a #P witness count. The hardness reduction below is parsimonious from classical #3-SAT (and hence 3-SAT).

## 1. Homogeneous product-only logical encoding
Given a 3-CNF formula with n variables and c clauses, introduce one bit t and one auxiliary bit z_j for each clause. Let m=1+n+c. All desired constraints are products of two homogeneous binary linear forms, required to vanish.

First require u(u+t)=0 for every non-anchor variable or auxiliary bit u. If t=0 this forces all u=0, since u²=u. If t=1 this imposes no restriction. Thus any nonzero solution has t=1 and zero is always a solution.

For each clause, let A,B,C be the false-literal forms: if a literal is x_i use t+x_i; if it is negated x_i use x_i. Under t=1 a false literal has value one. Impose four zero-product constraints
z(t+A)=0, z(t+B)=0, (A+z)(B+z)=0, zC=0.
At t=1 the first two say z=1 implies A=B=1, and the third says z=0 forbids A=B=1. Therefore z=AB uniquely. The last forbids ABC=1, which is precisely satisfaction of the clause. Every satisfying assignment gives one and only one nonzero homogeneous solution, with all auxiliaries determined; no other nonzero solutions exist.

## 2. Compile every constraint into a positive charged native query
Use m hyperbolic planes with bases e_j,f_j, B(e_i,f_j)=δ_ij, q(e_j)=q(f_j)=0. Adjoin two orthogonal anisotropic planes with positive charged pairs (A₀,B₀) and (C₀,D₀). Their Arf invariants 1+1 sum to zero, so the complete space is split of dimension 2m+4. This is ordinary binary comparison geometry, no Euclidean/Hilbert structure.

Force each marker plane zero in the all-zero record by its three valid products on the three nonzero axes: (A₀,B₀),(A₀,A₀+B₀),(B₀,A₀+B₀), and similarly for C₀,D₀. For each e_j use the product pair (e_j+A₀,e_j+B₀). Each has two charged axes and positive pairing, since e_j is neutral and orthogonal to the markers. Once marker values vanish, this query equals B(e_j,x)²=B(e_j,x). Therefore every zero-fibre grade has zero f_j coordinates and lies in X=span(e_1,…,e_m), a totally singular Lagrangian in the hyperbolic part.

Every homogeneous form l on X has a representing coefficient vector ℓ in span(f_1,…,f_m), neutral and orthogonal to all other such coefficient vectors. To compile l(x)r(x)=0, introduce the pair
a=ℓ+A₀, b=ρ+B₀
where ρ represents r. Both are charged and B(a,b)=1. On the already-enforced source subspace the added markers read zero, so the query is exactly l(x)r(x). This works even for a zero logical factor or repeated logical factors: the physical pair remains independent and positive.

Thus all target constraints become legitimate positive charged product queries. Every selected nonzero grade lies in X and is neutral. Dimension =2(1+n+c)+4; query count =7+2n+6c. Encoding size and construction time polynomial in input length. The original satisfying assignments correspond bijectively to nonzero grades in the zero fibre. This proves the decision and counting claims. Counting the entire fibre adds one for the always-present zero vector.

## 3. What the result does and does not say
The fixed eight-bit acquisition theorem LXXXII is small and exactly solvable. When rank and supplied menu scale, the actual Force Logic decision problem can be coNP-complete and exact collision counting #P-complete even with the native charge constraints, and even with all admitted zero-fibre states neutral. A mere query-count result does not establish polynomial-time force evaluation. This is the missing standard-complexity separation between a correct finite collision/derivation algorithm and efficient uniform execution of that algorithm. In particular if P≠NP, no uniformly polynomial algorithm decides this entire class of supplied fibre-force problems. It is not a proof of P≠NP and not a complexity assertion about every restricted native controller.

The available pair menu here is the class of charged positive products in explicitly constructed split quadratic spaces of varying rank. We do not assume the fixed original eight-generator fixture alone generates arbitrary-rank inputs. The comparison and product semantics are those of the native definitions. A future native implementation should compile these explicit lists and demonstrate the actual cost model, not substitute an external SAT solver while claiming a superior native algorithm.

Replay core83-positive-product-force-complexity.js verifies 14 small satisfiable/unsatisfiable formulas, all 186,368 full grade cases, every charged/positive pair, neutral source restriction and exact satisfiability counts. General hardness is the written parsimonious reduction. The classical NP/#P completeness of 3-SAT/#3-SAT is used; exact embedding of the constraints into this positive-product native contract is the candidate application. No fresh Lean, original .obl interpreter, or physical execution is claimed. Dependencies LXXXI 1fa4d62d11b7d43a6065fb95cf7358f6748fb48b and LXXXII 2aab627e0897bd479d9d3b2f19281c5a75007167, original F15–F17 and StandardComplexity restoration.
