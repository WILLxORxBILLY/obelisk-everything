# The directed-cycle theorem for fixed F18 programs

## Model and conclusion

Use [F18](Register.md) on a binary alternating space V. Write $T_a x=x+B(a,x)a$. A machine has finitely many mutable profiles, one at each vertex of a fixed directed graph. Each instruction targets **one** profile and uses either a fixed installed actor or the current profile at an incoming neighbor. The actor is unchanged. A command is a finite, predetermined word. Allow distinct words for distinct requested gates. There is no read, chosen branch, new constant, simultaneous write or reset inside a command. Self arrows are identities. Work counts issued turns including misses. The comparison space, initial code and permission to issue the command are supplied.

Use the standard reversible interface on n logical bits. Every NOT, controlled NOT and Toffoli on distinct requested wires must work after every finite composition. A clean code specifies one tuple per logical word. A general code admits multiple physical states per word with disjoint nonempty decoding classes, and requires the correct successor class every time. Reachable hidden records can be included in those classes. The commands never consult the decoder.

**Theorem.** Put $N=2^n$, $n\ge4$, $d=\dim V$.

* On any finite directed acyclic graph, irrespective of the number of roles, a clean machine requires $d\ge N$. This is exact when the alternating space and fixed profiles can be designed. Even allowing arbitrary finite hidden encodings,
$$\left\lfloor d/2\right\rfloor+v_3(\lfloor d/2\rfloor!)\ \ge\ v_3(N!),\qquad d\ge(2/3)N-O(n).$$
* Every directed cycle of length $r\ge2$ suffices for a clean machine in dimension $2(n+2)$ with exactly $2(n+2)$ named fixed actors of a specified shape. All but one resident are restored to fixed profiles. Local Toffoli takes $34+4(r-2)+4(r\bmod 2)$ issued turns after placement. The code and routing below cost at most $80(n+1)$ further turns per gate. Thus a directed cycle is necessary and sufficient for polynomial **dimension** on a fixed graph family with uniformly bounded cycle length, given freedom to supply the indicated form and actors. More generally the compilation time and word length scale linearly in n and r. Existence of a cycle alone in an arbitrary particular bank does not imply it has the requisite comparisons.
* On the alternating word of [Entropy](inputs.tsv), 526 of the original 527 actors realize the entire required family through **261 logical bits**. Only the two resident roles and control rights must be assigned for the length-two case. No new fixed profile, synthesized actor, independent sign, signed operation or answer-dependent selection occurs inside these gate words. No optimality of 261 or 34 is asserted.

### Why the command group contains the alternating group

Affine changes of binary coordinates are available by elimination using NOT and controlled NOT. With a spare bit, a flip controlled by m bits can be built for $m\le n-2$. The cases through two controls are given. For the induction, flip the spare by the product of the first $m-1$ controls, then the target by the spare times the last control, and repeat both operations. The spare is restored and only the full product survives in the target. Each recursive gate has at least one spare, which it restores.

At $m=n-2$ the support is an affine plane, with translation by a nonzero direction on it. Affine conjugation gives every such plane translation. Take two planes meeting at a single point in four independent directions. The square of their product is a single 3-cycle, since each translation swaps two pairs and only the pairs through the common point overlap. The affine group carries an ordered triple of distinct points to any other such triple, since two distinct nonzero differences over the binary field are independent. Thus all 3-cycles occur. Every generator is even at these n. The logical group is $A_N$. This is a standard reversible gate fact, reproved here.

### Clean lower bound

Topologically order the roles. All roles earlier than the first nonconstant code coordinate are constant **at command boundaries**. Their entire trajectories during a fixed word are then independent of the logical input. Consequently the first nonconstant coordinate transforms by one fixed linear isometry per command. Its equality relation is invariant under the doubly transitive logical group, so its N values are distinct. Reduce modulo the radical. If all projected values were identical, every pairwise difference would be fixed pointwise by all turns. Double transitivity would make all differences between distinct values identical, impossible for three distinct values. Thus the projections are again injective.

The off-diagonal Gram entries are constant. If one, the Gram matrix $I+J$ is invertible since $J^2=0$ for N even. If zero, the projected span is totally isotropic and has dimension at least $N-1$. Indeed any dependence with nonconstant coefficient list, added to its image by a 3-cycle meeting both coefficients, would identify two projected values. In the nondegenerate quotient an isotropic subspace fits in at most half the dimension. Both cases imply the claimed lower bound. For sharpness take N basis vectors with off-diagonal Gram entries one, one per logical state. A fixed transvection by the sum of two basis vectors swaps precisely those vectors and fixes every other basis vector. Permutations follow. This upper bound makes no efficiency claim for the exponential codebook.

### Hidden records cannot save an acyclic machine

On a finite physical space command permutations preserving the union of classes map it onto itself. Their restrictions permute classes, including under inverses. Hence their group surjects onto $A_N$. For a topologically ordered machine every word acts on each coordinate by an invertible linear map conditional only on the tuple of earlier coordinates. This triangular class is closed under composition and inversion. Project the command group to its action on the first j roles successively. The kernel of deleting the last visible role embeds in a direct product of copies of $\mathrm{GL}(d,2)$, one for every possible earlier tuple.

A nonabelian simple quotient of such a group must be a quotient of a subgroup of **one** factor. To see this, the image of a normal kernel in the simple quotient is either trivial, in which case the quotient factors through the projection, or everything, in which case restrict the quotient to the kernel. Apply this first down the chain of roles and then to coordinate projections of the finite product. This uses simplicity of $A_N$ for $N\ge5$. Merely multiplying the sizes of all memories would miss this constraint.

It follows that $N!/2$ divides $|\mathrm{GL}(d,2)|$. In its odd part $\prod_{j=1}^d(2^j-1)$ only even j contribute powers of three. For $j=2k$, $v_3(4^k-1)=1+v_3(k)$ by the binomial expansion for coprime-to-three exponents and successive cubing. Summing yields the claimed bound. Legendre's formula $v_3(m!)=(m-s_3(m))/2$ with ternary digit sum $s_3$ gives the asymptotic statement. Even at n=10 the clean bound is 1,024 compared with 24 constructed dimensions. At 261 bits the clean requirement is $2^{261}$ against 526.

## Realization with actual actors

Index the leaves $L_i$ and spine $S_i$, $0\le i<n+2$. All leaves commute, $B(L_i,S_j)=[i=j]$, and $B(S_i,S_j)=[|i-j|=1]$. This form is nonsingular by testing against each leaf then each spine. In the pinned 527 list take
$$L_i=a_{2i},\qquad S_i=a_{\min(2i+3,526)},\qquad 0\le i\le262.$$
Only actor 1 is omitted. [core.py](core.py) recomputes every pairing from the original 535-coordinate masks. The initial data resident is $X=L_{n+1}+\sum_{i<n}x_i(L_i+L_n)$. The last two leaves hold a parity and a constant one. Read data by spine comparisons. Other residents start with $S_0,S_1,S_0,S_1,\ldots$ along the cycle.

### Linear instructions on three adjacent teeth

Use local indices 0,1,2 for leaves and 3,4,5 for their spines. Apply the following actors in written order to one destination.

| Effect on leaf coefficients | Word |
|---|---|
| Swap the first two | 3 0 4 1 3 0 4 3 |
| Add the first to each of the next two | 3 5 2 4 1 3 4 5 2 4 1 3 4 5 |

For a direct proof, one turn at leaf i toggles its coefficient by spine coefficient i. One at a spine toggles its coefficient by its leaf and both adjacent spine coefficients. On the three unit leaves the first word therefore gives $(L_1,L_0,L_2)$ and the second gives $(L_0+L_1+L_2,L_1,L_2)$, with all spine coefficients zero. These finite identities, including all eight inputs, are checked in core.py and the circuit replay. Exterior leaf values do not contribute. In a window beginning at tooth 2, $S_0$ also commutes with every instruction. In the swap word the third tooth never occurs, so the same word applies unchanged to the last pair.

### Clean nonlinear gate

Write $u=x_0$, $v=x_2$ for the two leaf coefficients at the placed input. Put $D=L_3+L_4$. On the second role $Y=S_0$ execute the 16-turn word U consisting of the current X, the 14-turn addition at teeth 2,3,4 and the current X again. The successive values are
$$S_0+uX,\qquad S_0+uX+uvD,\qquad S_0+uvD.$$
Indeed $B(X,D)=0$ and $B(X,X)=0$, so the second X removes exactly the first payload. The product is obtained without measuring u or v. Apply Y and then the fixed $S_0$ to X. Both hit with bit u. The change is $u^2 v D=uvD$. The new X has unchanged controls, so reversing U using this **new** X restores Y exactly. This costs 34 turns, five of them between moving roles. Every single deletion fails on at least eight of the 32 local leaf inputs. This is an irredundancy check only.

### Relays on longer cycles

Write b for uv. A carrier $S_i+bD$ acting on $S_{1-i}$ and then its fixed base $S_i$ acting there both hit, leaving $S_{1-i}+bD$. Repeat down the cycle. If the last carrier has base $S_1$, use fixed actors $S_0,S_1$ on it to change that base to $S_0$ while preserving bD. The last role now acts on the first as above. Undo all relay and base steps in reverse order and then undo U. This gives the stated length and uses only the cycle directions. The directed graph constrains the **source** of a turn, never the order in which already permitted edges may be used.

### Placing any requested wires

For NOT or controlled NOT move the constant leaf or control, target, parity to the first three teeth. Use the addition and undo placement. For Toffoli place first control, a filler, second control, target, parity at teeth 0 through 4. Apply the nonlinear gate and undo placement. Each of at most five items needs at most $n+1$ adjacent swaps. The parity change is exact because only one data bit may change. All exterior data and the constant are restored. The proof is independent of the number of later commands. [core.py](core.py) is an executable compiler for the two-role case and exports the cycle word for any length.

## Resource interpretation

For fixed actors the maps on a single destination are linear. A current actor makes the joint update nonlinear. In binary coordinates, with known pairing matrix, one such instruction computes a bilinear guard and a conditional vector addition. For dimension d this takes at most d binary products for the guard after linear preparation and d for masking the actor, allowing free XOR. The five moving calls of the 34-turn word therefore have a straightforward upper bound of $10d$ binary products. The logical three-bit gate itself needs just one product with free XOR. There is no Boolean complexity speedup implied by the absence of an explicit `change` token.

This theorem concerns reusable fixed command words. Adaptive external branching, constant actors synthesized from the current data outside the word, arbitrary readout supplying new input, or simultaneous unrelated writes change the hypothesis. In particular the one-resident state-dependent actor implementation of [N83](inputs.tsv) is consistent with the lower bound. A graph of allowed influences is different from the graph of positive comparisons. A complete hit graph alone supplies no schedule.
