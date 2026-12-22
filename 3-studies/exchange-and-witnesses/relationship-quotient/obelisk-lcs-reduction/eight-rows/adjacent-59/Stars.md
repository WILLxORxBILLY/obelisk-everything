# The Three Remaining Stars Theorem

Use the [model and conventions](Proof.md) §1. The three remaining shapes have a single active center, at least two active leaves, and at most one isolate. Every finite solution admits a simultaneous Pauli replacement in no greater dimension. The proof uses a finite sign-extension lemma with two exact implementations.

| Mask | Center | Leaves | Isolate | Number of placements |
|---|---|---|---|---:|
| 126 | 01 | 23,24,34 | — | 10 |
| 187 | 03 | 14,24 | 34 | 60 |
| 254 | 01 | 24,34 | — | 30 |

## The Single Center Reduction Theorem

Call a central mask viable when each leaf has a mask disjoint from it. A nonviable central tag commutes with a blocking leaf total, hence with all its neighboring totals by the common flip. For 126 the central ab tag is always even by the three-neighbor argument of [§2](Proof.md). Ignore it as a candidate there. At least one viable mask remains, since otherwise the center total would commute with every leaf total.

If one such mask is different from c, place the center total on it and each leaf total on a disjoint choice. Put an isolate on any mask, holes on their empty tags and heavies at identity. For central a,bc,ab take W=I. For b,ac take W=C*. With ab there are exactly two leaves, both c, so their exchanges cancel. The other cases follow by the disjoint choices and nonadjacency of the leaves and isolate. This solves the system at dimension eight.

In the remaining case the center has a c-only factor C_c, odd under every neighbor flip since all other central factors are even. Every leaf has a non-c tag. Pick a private singleton there if possible, otherwise ab. Use the same rule at an isolate when possible, otherwise choose any of its all-c masks, recorded as class 4. Denote the chosen isolate type by s, or 0 if absent.

In 187 let t indicate an available private singleton at the center, preferring a if both occur. Use t=0 if neither occurs. When t=0 the neighboring hole 12 cannot flip negatively. Indeed if the center is just c then P_c=C_c commutes with G_12. Otherwise the only other central tag is ab. It commutes with both leaf totals by its even flip and with their non-c tags by the private tests, hence with their c aggregates. P_c thus fixes both leaf aggregates, and it fixes C* by rigidity. This forces it to fix G_12. In 126 and 254 simply take t=0. In 254 the only central hole 23 touches no leaf or isolate, so its sign can be omitted in the record even if unknown. There is no central hole in 126.

## The Selected Star Theorem

For a rigid ab leaf, W and V both fix its total. The product of the three neighboring c flip ratios is therefore identity. Each individual ratio can be inverted alone by another neighboring total of its site, using the absence of triangles and squares. It follows that all three are involutions. The same reasoning applies to an ab isolate. For an all-c isolate the neighboring c factors individually commute with its total. All ratios obtained in this way commute with every total, heavy and aggregate by involutivity and independent flips.

Take joint sectors of these involutions and the heavies for counting only. Let U consist of the holes whose known ratios are negative, dropping the irrelevant central hole of 254. The center is always selected. Write S=U∪{center} and q_i for the parity of its neighbors at site i. The following are necessary tests.

* Every selected hole has an available c-only tag. If t=0 no selected hole touches the center.
* At each ab leaf q_i=0. The center contributes one to that parity.
* For s=3 the isolate parity is zero. For s=4 no selected hole touches it.

Shrink U to an inclusion-minimal subset still passing all tests. The removed signs need not be positive in the input. The argument uses only the retained negative signs. For each selected site k set Y_k=P_k C_k. These commute with all core totals on the counting sector. Their binary exchange matrix K is the Petersen adjacency induced on S. For neighboring selections the core exchange and the two crossed exchanges contribute three minus signs and the c aggregates commute. Put 2r=rank K. The dimension of the sector is divisible by 8·2^r by splitting off anticommuting pairs.

## The Star Sign Extension Lemma

Seek a core Pauli W₀ having bit q_i against a leaf or isolate carrying b alone and zero at other leaves and isolates. Require bit q_c at the center when t=2 and zero there otherwise. Its signs on S must lie in the row space of K.

There is such a word for every inclusion-minimal record. Here is the full finite procedure. Allow each of 1,2,3 at each leaf, t=0 for 126,254 and t=0,1,2 for 187, and s=1,2,3,4 when present. Allow every hole subset in increasing size, discard any failing a test or containing a previously retained subset for the same choices. Availability only deletes records because any subset of an available set is available. For each minimal record, test the 64 core labels, retaining a word with the requested signs for which adjoining the restricted sign row does not increase binary rank.

| Mask | r=0 | r=1 | r=2 | Failed |
|---|---:|---:|---:|---:|
| 126 | 46 | 18 | 0 | 0 |
| 187 | 153 | 20 | 4 | 0 |
| 254 | 14 | 2 | 0 | 0 |

[stars.py](stars.py) generates those tests. [verify.py](verify.py) supplies the symplectic realizations, all 2,056 signed row checks and the [ledger](choices.json). [independent.py](independent.py) regenerates the domain using powersets by size, counts distinct row sums, verifies each pair of auxiliary signs and tests the final W against every required label. The ledger entries are mask, ordered leaf choices, t, s, U, r, final W label and the ten auxiliary labels. Mask and site bits use the edge order in [Proof](Proof.md). No enumeration of input operators is involved.

## Reconstruction

On r extra qubits represent the selected Y's by the nondegenerate quotient of K. Choose an auxiliary multiplier for W₀ with precisely its requested signs against these Y's by the row-space test. Give a selected hole P_g Y_g on c and Y_g on the empty tag. Other holes get their empty total. At the center put P_c Y_c on c and Y_c on t when present. Without t the center has a zero K row, so Y_c is identity. At leaves and the isolate put the entire total on the chosen mask. An all-c isolate has no selected neighbors and uses any of its actual c masks.

At neighboring selected c tags the auxiliary exchange cancels the core exchange. All other site tests follow by incidence. W fixes every c factor and all a factors. C* acts on a non-c leaf or isolate total by q_i, and on the central companion by q_c since it fixes P_c Y_c. The rules give every b test for V=±WC*. At ab both private conditions agree by the parity tests. Restore row signs and private products as in [Proof](Proof.md). This realizes 8·2^r, within the sector bound. It works for any record extracted from any input solution. The full theorem for these three orbits follows.
