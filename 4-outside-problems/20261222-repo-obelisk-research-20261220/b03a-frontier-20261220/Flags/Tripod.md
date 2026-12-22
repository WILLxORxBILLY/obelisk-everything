# Weight five with the complete-flag factor

**Verdict.** The flag factor works. The only nontrivial local actions that require a special check filling permute three arms. The construction below gives check weight at most five and total qubit degree at most six. It multiplies length and the reciprocal of each sector distance by at most constants. It uses the local chain construction in [Hsieh, Li and Lin, §§4.1.1–4.1.2](https://arxiv.org/html/2510.09601v2#S4.SS1) and the explicit maps in [Reduction.md](Reduction.md). This is a written proof with a finite gadget check.

## Which stabilizers matter

Use the chamber and hub matrix of §1 of `threshold/POST.md`. Write \(q\) for a classical site and \(j\) for a classical row. A chamber site has at most two consecutive-index equalities and exactly one panel row. A higher-panel hub has three equalities to the chambers incident with that panel. The only ternary row is a type-one panel parity.

Write \(s,u,v\) for an inner qubit, inner X check and inner Z check, with matrices \(A_{su},E_{vs}\). Assume the inner X list is independent, both A row and column weights and E row weights are at most five, and the inner total degree is at most six. Keep the inner Z checks at \(P=\{(C,1)\}\) only. This set is invariant and determines every word of \(\ker B\) by the consecutive-index path in each chamber and the hub equalities.

The A-row bound also follows after a simple preprocessing if one starts with distance at least two, check weight five and total qubit degree six. Whenever an inner qubit has no E incidence, its singleton X commutes with the stabilizer. It must therefore be an X stabilizer. Delete that qubit and project the X rows onto the remaining coordinates. Since the removed singleton lies in their span, the original X space splits as the direct sum of the singleton and the projected space with a zero inserted. The Z rows already vanish there, so exactly a fixed one-qubit factor was deleted. Logical dimensions and sector distances are unchanged. On the remaining qubits at least one E incidence leaves at most five A incidences. Now choose an independent X sublist. These operations never increase weight or degree.

The product qubits are \(H(q,s),V(j,u)\). The nonzero check lists are

| Check | Horizontal neighbors | Vertical neighbors |
|---|---|---|
| \(X(q,u)\) | \(H(q,s)\) for \(A_{su}=1\) | \(V(j,u)\) for \(B_{jq}=1\) |
| \(Z(j,s)\) | \(H(q,s)\) for \(B_{jq}=1\) | \(V(j,u)\) for \(A_{su}=1\) |
| \(Z_E(q,v)\), \(q\in P\) | \(H(q,s)\) for \(E_{vs}=1\) | none |

Discard any zero E rows. No marked site is a hub. For any fixed \(v\), the rows \(E_v x_q\) as a function of \(q\) form a word of \(\ker B\) whenever \(Bx+Ay=0\), by \(EA=0\). Thus retaining the marked inner Z rows leaves the old kernel and hence the old row space unchanged. The product has check and total degree bound \(w=8\). For the distance estimate below any fixed \(w\ge8\) works.

The group acts trivially on inner labels. For a pair \(X(q,u),Z(j,s)\) with nonempty overlap, the overlap consists exactly of \(H(q,s),V(j,u)\). Pair them. For an overlap with \(Z_E(q,v)\), pair the common inner positions once for \((u,v)\), independently of the chamber. This is possible by \(EA=0\). These choices are equivariant, as required by [HLL §2.3](https://arxiv.org/html/2510.09601v2#S2.SS3).

At each product qubit form one tree on the X neighbors and one on the Z neighbors. The tree on a list of size \(t\) ordinarily has a path on \(\max(2,t)\) vertices with a separate leaf at each of the first \(t\) vertices. Label leaves by the neighbors. Order lists with trivial stabilizer action at orbit representatives, then transport. There are two exceptions.

* At \(H(h_P,s)\) the Z neighbors are the three mixed checks of the higher panel. Use a tripod with its three edges subdivided once.
* At \(V(j,u)\) for a parity row \(j\) the X neighbors are its three chambers. Use the same subdivided tripod.

The three arms in either case are labelled by incident chambers. The group transports the tripod by these labels, fixing its center in the stabilizer. All other neighbor lists are pointwise fixed by their qubit stabilizers. A chamber fixes its distinct indexed incident rows, and an equality row fixes its two endpoints since their types or indices differ. Inner neighbors carry fixed inner labels.

The boundary of an X check uses the **Z-neighbor trees** of incident qubits. The boundary of a Z check uses their **X-neighbor trees**. This distinction resolves a potential obstruction. A mixed hub-equality Z check sees an ordinary X tree at its horizontal hub qubit. The flip of the two unused Z neighbors acts only on the other tree and fixes its selected leaf. Likewise a chamber X check adjacent to a parity row sees the ordinary Z tree of its vertical qubit. Consecutive-index mixed checks see only ordinary X trees. Marked E checks see ordinary X trees as well. In every such case the entire boundary graph is fixed pointwise by the check stabilizer, including the vertices obtained by identifying paired leaves. Choose a cone at one representative and transport it, acting trivially inside the cone for stabilizers. This uses the relative incidence bounds of [HLL Lemma 3.2](https://arxiv.org/html/2510.09601v2#S3.SS1).

Exactly two types remain.

* For a hub X check \(X(h_P,u)\), put \(t=|A_{\cdot u}|\). Its three vertical neighbors give three ordinary combs. Its \(t\) horizontal neighbors give \(t\) tripods.
* For a parity Z check \(Z(j,s)\), put \(t=|A_{s\cdot}|\). Its three horizontal neighbors give three ordinary combs. Its \(t\) vertical neighbors give \(t\) tripods.

In both cases the comb teeth follow the same inner order in each arm, chosen globally on the inner list. The forced square pairs identify the tooth of index \(i\) on arm \(a\) with the end of arm \(a\) of tripod \(i\). The check stabilizer acts through the diagonal permutations of the three arms.

## An equivariant filling

Use \(a\in\{1,2,3\}\) and \(1\le i\le t\). Let \(A_{ia}\) denote the backbone vertex, \(L_{ia}\) the paired leaf, \(B_{ia}\) the tripod subdivision vertex, and \(O_i\) its center. The letters A and B here label vertices. For each arm the boundary has the following paths and backbone edges.

\[
 O_i - B_{ia} - L_{ia} - A_{ia},\qquad A_{ia}-A_{i+1,a}.
\]

When \(t=0\) the three separate two-vertex paths are joined by a new vertex adjacent to one endpoint of each path. This is a tree. For \(t=1\) keep the one extra backbone vertex on each arm as a pendant vertex.

For \(t\ge1\), add a vertex \(C_{ia}\) adjacent to \(B_{ia}\). Make the three C vertices at each index into a triangle. Join \(C_{ia}\) to \(C_{i+1,a}\), and add the diagonal \(B_{ia}L_{i+1,a}\) at each successive pair of levels. The new edges exhaust the list.

Attach the following faces in cyclic order. For the last two rows suppress the common arm label and write a prime for level \(i+1\).

| Index | Cyclic face boundary |
|---|---|
| Each level and unordered pair \(a,b\) | \(C_{ia},B_{ia},O_i,B_{ib},C_{ib}\) |
| Each successive pair of levels and unordered pair \(a,b\) | \(C_{ia},C_{ib},C_{i+1,b},C_{i+1,a}\) |
| Each successive pair of levels and arm | \(B,L,A,A',L'\) |
| Same | \(B,L',B',C',C\) |

The last two pentagons split the octagon \(C,B,L,A,A',L',B',C'\) by a diameter. The endpoint at the next level is the **paired leaf** \(L'\), so the diagonal takes one spare incidence at the lower B and one at the upper L. The orientation uses only the inner order. All six arm permutations preserve every family of cells.

### Homology and contractibility

Each triangular C cross-section is capped by three pentagons meeting at O. Between consecutive caps the three quadrilaterals form the sides of a triangular prism. For each arm the remaining octagonal disk meets that prism construction along \(B,C,C',B'\). It also shares the paths \(B,L,A\) at the adjoining levels with neighboring disks.

To see the retraction explicitly, first collapse each octagonal disk through its free backbone edge \(AA'\) and then through the exposed diagonal \(BL'\). The extra pendant edges for \(t=1\) may be deleted as well. At each arm and level the residual path from B through L to A is now pendant and retracts to B. What remains is exactly the stack of capped prisms. Attach one three-cell to each closed prism. The result retracts onto a single end cap by collapsing the solid prisms successively. Each three-cell can be transported by the same arm permutation as its bounding sphere, for example by coning the sphere. This supplies an equivariant contractible three-dimensional filling.

Use only the cellular groups and differentials through degree two in the CSS construction. The two-skeleton is connected and has zero first homology because adding three-cells does not change either group. Its second Betti number is \(\max(0,t-1)\). These are redundant face checks. For an X cone the extra cohomology lies in chain degree zero, and for a Z cone it lies in chain degree two. Neither affects degree-one logical classes. More explicitly, the cleaning and lifting proof in [Reduction.md](Reduction.md) uses only \(H_1(X)=H_1(Z)=0\), one-dimensional \(H_2(X),H_0(Z)\) per check and the qubit blocks. It never requires \(H_0(X)=0\) or \(H_2(Z)=0\). This also applies after transposing and exchanging X and Z. There is no need to select a symmetry-breaking independent face list.

### Complete incidence count

A cone vertex check has weight equal to its graph degree plus the number of attaching tree copies containing it. A cone edge qubit has degree two plus the incident face count plus one for each attaching tree containing the edge. The tables give upper bounds and include those attachments.

| Vertex | Graph degree | External | Weight |
|---|---:|---:|---:|
| O | 3 | 1 | 4 |
| B | 4 | 1 | 5 |
| L | 3 | 2 | 5 |
| A | 3 | 1 | 4 |
| C | 5 | 0 | 5 |

| Edge | Faces | External | Total degree |
|---|---:|---:|---:|
| OB | 2 | 1 | 5 |
| BL or LA | 2 | 1 | 5 |
| AA' | 1 | 1 | 4 |
| BC | 4 | 0 | 6 |
| C triangle edge | 3 | 0 | 5 |
| CC' | 3 | 0 | 5 |
| BL' | 2 | 0 | 4 |

Every face has at most five edges. The special \(t=0\) tree has weight and degree at most three. All qubit trees, including the subdivided tripods, have maximum degree three with attachments at leaves only. The unchanged local qubit-block counts of [Reduction.md](Reduction.md) therefore apply. They bound check weight by five and qubit degree by six.

## Consequences

Using the same restriction, evaluation and inclusion maps as in [Reduction.md](Reduction.md), paired teeth make the two-step cross map zero. Transport commutes with the matrices and the natural logical isomorphism. The new action on logical X is the old full GL action, with the corresponding dual action on logical Z. Positive CSS coset states are permuted without phases. All tree sizes are at most \(2w\) and cone sizes are uniformly bounded, so the cleaning bound remains \(d'_X\ge d_X/(2w^2)\) and \(d'_Z\ge d_Z/(2w^2)\). There is at least one new qubit per old qubit and only a bounded number per old check or qubit.

For inner length \(s\) with independent inner X list, the complete-flag counts thus give
\[
 \log_2 n'=\tfrac12 k(k+1)+\log_2 k+\log_2 s+O(1).
\]
The coefficient \(1/2\) applies to the flag overhead. In particular it applies to total length when \(\log s=o(k^2)\). For larger inner scales the inner length term must be included. The argument preserves the distance up to a constant and assumes the stated inner supply separately.

## Reproducible check

Run `python3 -B tripod_check.py`. It explicitly constructs every edge and face, checks all six permutations on the cells and attachment multiplicities, computes the binary cellular ranks by elimination and counts incidences. The output for the complete allowed range is

```text
t V E F b0 b1 b2 check degree
0 7 6 0 1 0 0 3 3
1 16 18 3 1 0 0 5 5
2 26 39 15 1 0 1 5 5
3 39 63 27 1 0 2 5 6
4 52 87 39 1 0 3 5 6
5 65 111 51 1 0 4 5 6
```
