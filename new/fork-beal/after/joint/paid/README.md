# Paid products for the descending records

[Parent report](../REPORT.md) · [Circuits](circuits.json) · [Bounds](bounds.json) · [Finite replay](check.py) · [Results](check.log) · [Lean](Paid.lean) · [Dependencies](Paid.log)

## 1. What is minimized

The inputs to this subproblem are the six acquired bits and the fixed one comparison in the [installed expression](../Seam.obl). The menu of labels comes from [entropy 36](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/descent.json), in its one-based order. All 64 ingress words occur among the 512 actual phases. Apply one common Boolean circuit across all positions. Each two-input change counts once per evaluation. XOR, constants and fanout are available for the algebraic minimization, with actual XOR statements and source access charged separately by the parent. There is no public array of answers, phase index, free nonlinear branch or arbitrary table of constants varying by lane. Additional supplied linear functions of the ingress, including the transport and its tag, leave the minimum unchanged. Nonlinear intermediate readouts from elsewhere would change the input contract.

The output must encode exactly the demanded partition. Extra distinctions are forbidden. Label names and redundant bits do not help here. Any at most three distinct binary codewords are affinely independent. Every decoding of those words into the peer's canonical bits therefore extends to an affine map, and so does every update permutation. The following bounds apply even allowing an arbitrary injective spelling of the labels. Repeated projected reuse after this first construction needs **zero** more changes. It uses identity or a swap. A live application of the transport is a separate demand.

| Peer entry | Labels | Minimum paid changes | Reason for lower bound |
|---|---:|---:|---|
| 17 | 2 | **3** | flat absolute Walsh spectrum 8 |
| 8, 16 | 2 | **4** | a Walsh coefficient of magnitude 4 |
| 2–7 | 2 | **5** | odd support |
| 11 | 2 | **5** | four-gate exclusion |
| 10 | 3 | **6** | coarsening 8 and one-gate exclusion |
| 9 | 3 | **6–7**, exactly **7** after requiring an optimal coarsening first | coarsening 8 and two-gate exclusion |
| 12–15 | 3 | **6–7** | coarsening 11 followed by an odd bit |
| 1 | 3 | **6** | [quadratic and odd output rigidity](STRIP.md) |

The last constant record 18 costs zero. Thus the exact price of *some* nonconstant fair descending record is **three**. Entry 17 realizes it as

$$x_0+x_1+x_4+x_5+x_2x_3+x_0x_4+x_1x_5.$$

The minimum among entries with worst ingress fibre 25 **and** worst phase fibre 194 is **six** via entry 10. The distinction between entries 9 and 10 is a compositional obstruction. They have the same four-gate binary coarsening, alphabet size, permutation action and cell cardinalities on the 64 words. Yet extending an optimally computed coarsening to 9 costs **three** further gates even if **all** its wires survive. For 10 the exact extra cost is **two** with a suitable realization. Only 32 of the 1,066 attainable intermediate spans work at that price. Consequently the public partition by itself does not price a refinement. Even the same minimum-cost public computation can leave different opportunities inside. With only the public label and no ingress or intermediates, such a split is impossible by the two-point collision test.

The intervals are explicit open one-gate gaps. In particular the result for 9 does not exclude a six-gate network whose first five gates implement the coarsening inefficiently. The extra restriction in the exact staged result is a declared optimization demand within the existing language. Entries with distinct stages in the native run do not imply a lower bound on sharing gates across tasks.

The [file](circuits.json) uses mask bits 0 through 5 for ingress, bit 6 for one, and bit 7+j for the output of gate j, starting at zero. Each gate lists the masks of its two XOR inputs. The output masks are low bit first. The verifier re-evaluates all gates on all inputs, reindexes by all 512 phases, and omits each gate individually by setting its contribution to zero. Every omission changes at least one answer. This is a sensitivity control, separate from optimality.

## 2. Exact finite optimization beyond the census

On any specified finite source set, represent wires by their entire truth columns restricted to that set. Let V be the available affine span over the binary field, including the constant if provided. From a span W add the single successor operation

$$W\longmapsto W+\langle ab\rangle,\qquad a,b\in W,$$

where juxtaposition is pointwise conjunction and the arrow is used only for a strict increase. For a partition R let C(R) be the vector space of columns constant on every class. A span can realize the partition with any spelling exactly when $W\cap C(R)$ separates all distinct classes. Indeed each output bit must belong to this intersection. Conversely a basis of it gives the required code. For fixed bit width t use the same criterion with some subspace of dimension at most t. For fixed output bits require those columns in W. If downstream actions must be affine on the chosen code, require the pullbacks of all the chosen outputs to lie in their span with the permitted constants. A restricted decoder, refusing transitions or additional paid updates should be included explicitly as extra output or gate requirements.

The least path length from V to an accepting span is **exactly** the minimum number of changes. Induct on a circuit to obtain a path, deleting dependent gates. A path gives an executable circuit by saving the XOR decompositions of its factors. Breadth-first search with lexicographic ties on reduced bases is a canonical compiler in the finite case, with no polynomial runtime claim. Exhaustion is definitive because there are finitely many subspaces. This is optimization of a known source contract. It grants no ability to obtain the input, supply a missing transition or recognize which situation actually occurred.

**Character bound.** If all initial columns have integer signed totals divisible by M, every column obtainable with k products has signed total divisible by $M/\gcd(M,2^k)$. Pointwise, with $\chi(b)=(-1)^b$,
$$2\chi(c+ab)=\chi(c)+\chi(c+a)+\chi(c+b)-\chi(c+a+b).$$
After one new gate every new sum has this form. Induct after summing over the domain. On the full six-cube choose M=64 and include each XOR with a linear mask. This is the Walsh bound used in the table. This argument ranges over the 64 distinct ingress values. The old 512 counts govern the different geometric constraint. The Lean module proves the closure, divisibility and exact separation criteria.

**Product closure and shared cost.** Given a demanded column space U containing V, iteratively close V under every product that remains in U. Call the fixed point A. A circuit attaining the dimension lower bound $\dim U-\dim V$ exists exactly when A=U. Indeed all its gates must remain in U. Conversely greedily add independent products until closure. More strongly, if A is proper, an implementation within one extra product exists exactly when some $z=ab$ for $a,b\in A$ outside U gives full closure inside $U+\langle z\rangle$. Necessity uses the first gate outside U. Sufficiency again uses greedy synthesis. The same recursion with successively enlarged targets gives an exact search by extra dimension.

As a control on the complete internal menu, let U contain all 17 records. This is **not** a fair joint release. Normalize each column at zero, eliminating constants since product offsets change a gate only by earlier affine terms. The initial rank is 6, target rank 17, first closure rank 9. The [joint search](joint.cpp) tests all 20,573 distinct one-dimensional enlargements by the first escaping product, each with terminal rank at most 12, below the required 18. Thus at least **13** changes are required even when all outputs can share gates. For each first factor a the legal second factors are exactly the kernel of $b\mapsto ab\bmod U$ (or modulo the enlarged target). Enumerating a and adjoining the products against a basis of that kernel is sufficient by linearity. For an internal upper bound, construct all 57 square-free monomials of degree at least two, each from a preceding monomial and one bit. All menu outputs are then free XORs by Boolean interpolation. The separate witness circuits use 93 changes before sharing. This lower bound for the menu is independent of whether a public joint use is lawful.
## 3. Exhaustive exclusions and the price of the split

**Four products.** Let H denote either coarsening 8 or 11. Each has a Walsh lower bound four and no nonzero constant derivative, verified directly. In any four-gate implementation, write every product factor as a linear form of the six raw bits plus earlier gate outputs. Constants in operands may be removed because they change the product only by a sum already available. The final output may differ from the desired one by an affine function of the six bits. All four products must increase the available dimension and the last one must occur in H. The raw forms in the eight factors must span dimension six. Otherwise translation along their common annihilator leaves all products fixed and gives H a constant derivative.

The [finite screen](screens.cpp) changes coordinates on the **six raw bits**. Process gates in order, with the r independent raw forms already seen as the first r coordinate bits. At any gate the two factors can be replaced by any two distinct nonzero members of their binary plane. Their product changes by at most a linear combination of the old factors, since $a(a+b)=a+ab$. Thus the available wire span is unchanged, and all further uses can be rewritten. Let t be the number of new raw directions modulo the preceding raw forms.

* At t=2 use the two raw parts as the next coordinates and keep their earlier product terms.
* At t=1 put the new direction first. Its raw part is the next coordinate. The second factor uses old forms. The first may be XORed with the second before selecting the coordinate. Pick the smaller of the resulting earlier-gate masks.
* At t=0 enumerate the two least nonzero masks of each plane. A dependent pair could not have increased the span.

All coordinates chosen this way belong to one invertible change of variables. Prune only if the remaining steps cannot reach rank six. Try every final sum including the last product, suppressing raw affine offsets. This gives 31,193,600 candidates, with redundant cases allowed.

The absolute Walsh multiset is invariant under affine changes of variables and adding affine functions. Both targets have a unique peak of magnitude 36 at the constant mask with negative sign. Normalize a candidate by XORing its peak mask and, when needed, complementing, to give a positive constant peak. This leaves a 14-point set S which must be affine-equivalent to the zero set of H. For each displacement d compute $m_d=|S\cap(S+d)|$. The multiset over $x\in S$ of $\sum_{y\in S}m_{x+y}^2$ is another affine invariant. The Walsh filter retains 39,424 and 4,224 cases for 8 and 11. The second filter retains 34,688 and **zero**. This proves 11 needs at least five changes. The witness uses five.

**All aligned wire spans for 8.** The [alignment check](check.py) verifies the following shape on each survivor and the target. Join two distinct points when $m_{x+y}=6$. There is one degree-12 centre c, one isolated point u and two groups of six, each a clique with no edges to the other group. Translate by c. Each six-set spans a three-space and omits precisely zero and one distinguished vector d of that three-space. The two spaces are complementary and the isolated point translates to the sum of the two missing vectors. An affine identification must carry centres and isolated points to one another and may interchange the groups. After translation, map the two three-spaces independently carrying each missing vector to its counterpart. This gives all identifications since each such map preserves the two groups and the isolated point. There are $2(6\cdot4)^2=1152$ choices by extending each prescribed nonzero vector to an ordered basis. The code uses one alignment then saturates under the automorphisms of the target. A previously visited reduced wire span already has its entire orbit accounted for. Exactly 22 orbits of spans arise, comprising 1,066 distinct spaces including the constant. No unverified implication from equality of spectra to affine equivalence is used.

**Fifth gate.** For 9 and 10 write f for the low output bit. Each of the two canonical bits has odd weight 25. Their sum is H=8, of weight 50. With a budget of five gates, every bit available after four gates has even weight by the Walsh bound. Hence both odd outputs must use the final gate. Their sum already belongs to the four-gate span W. Even the **full** span of pairwise products of W, containing W by idempotence, excludes f for every aligned W. Thus five gates are impossible. Exactly the same odd-output cancellation for 12 through 15 would require 11 after four gates, also impossible.

**Two extra gates after four.** Parallel gates still lie in the pairwise product span. For a nested pair, up to XORing available terms the first gate is $z=uv$. By the binary plane change one factor of the last gate is in W. The other may be written $z+b$. A possible extra z in the final sum can be absorbed by complementing the first factor and correcting by b. The exact test is therefore

$$f\in W+aW+a u v\qquad (a,u,v\in W).$$

Both orientations of a matter. Replacing u or v by a complement changes only $aW$. If a is constant this falls inside the already excluded full product span. For the other cases first check that f restricted to $a=0$ belongs to W there. For every surviving a,u, test linear membership in the sum of W, $aW$ and $auW$. The result is 0 successful aligned spans for 9 and 32 for 10. The actual circuits have their coarsening at XOR mask 1344 after four changes. In particular six are enough for 10 and seven for staged 9. The counts do not test every possible five-gate coarsening.

## 4. Replay and scope

Run from this folder with Python 3.12, a C++17 compiler named g++ and the parent Lean and mathlib environment.

~~~sh
set -eo pipefail
python3 -IB check.py | diff -u check.log -
lean -j2 -DwarningAsError=true Paid.lean | diff -u Paid.log -
~~~

All supplied circuits are explicit witnesses. The finite exclusions are exhaustive computer checks with the reductions above. Lean proves the generic bit identity, divisibility, public separation and the containment of span-restricted circuits. It does not certify the C++ or Python executables. Neither executable authenticates a physical source.
