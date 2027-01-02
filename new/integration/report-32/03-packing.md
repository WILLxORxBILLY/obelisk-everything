# 32.3 · Three simultaneous writes, then one qubit of slack

## What is forced

**Theorem 3.** In the unrestricted perfect-recovery experiment at minimum service memory,
$$
         4^T\le Q_T\le 2\cdot4^T\qquad(T\ge3).
$$
At $T=3$ the lower bound improves to 66, so the exact **binary width** is seven qubits. For every $T\ge4$ the width is $2T$ or $2T+1$. The construction sends **no classical index**. The finite dimension need not be a power of two.

The baseline is the dimension inequality of [§32.2](02-lower.md). In [Report 31](../report-31/05-rays.md) two words shared a 128-dimensional factor. Each subsequent pair used a fresh 16-space. Here **three** share that same 128-space. Each subsequent single write uses a fresh four-space. The old upper bound at three writes was 512 and at four it was 2,048. The new ones are 128 and 512.

## What is supplied

Use the minimum real product writer, including any allowed turns on its current line. For every legal path its reached vector is a product of real unit vectors $v_1,\ldots,v_T$ including any remaining blanks. Superpositions of paths need not be products. Only at recovery do we install a local isometry into two $Q$-spaces. We construct real orthogonal operator lists $U_{t,i}$ with $0\le i<16$, satisfying within each list
$$
          U_{t,i}^{t}U_{t,j}+U_{t,j}^{t}U_{t,i}=2\delta_{ij}I .
$$
Here the superscript means transpose. Lists need not commute with one another. Require that the ordered products $W_I=\prod_t U_{t,i_t}$ be trace-orthogonal for different tuples. Then
$$
       |I\rangle\longmapsto (W_I\otimes I_Q)|\Phi_Q\rangle
$$
is an isometry using the normalized local Bell vector. On every basis path, the operator on the first half is a product of real orthogonal matrices $\sum_i v_{t,i}U_{t,i}$, so the retained marginal is exactly $I_Q/Q$. Send just the first half. The path owner coherently inverts the product on the sent half. This restores every superposition, including scalar signs, with a fixed residual Bell state. The proof uses neither a released service answer nor an outcome flag.

## Minimum repair and construction

**Ground and formulate.** Use F8 for pairing, F9 for product, F18 for allowed turns and F21–22 for composition. Seven-qubit real words have labels $(a,b)$ for shifts and signs, acting as $e_j\mapsto(-1)^{b\cdot j}e_{j+a}$. Modulo sign these add by other. The square bit is $a\cdot b$ and its polarization is the commutator. The ordered sign still matters in the decoder. The grade-level obstruction to the Bell isometry is a collision of **whole products**. In F12 notation $X$ is the ordered triples of four-bit coordinate names, $S$ the fourteen retained product bits, $T$ the full triple. Allowed operations are word formation and comparison of the actual ordered products, with the dimension cost counted separately from finding a list.

For discovery use the binary space of fifteen coordinates modulo the all-ones vector. The function $\tilde q(w)=|w|(|w|+1)/2\bmod2$ is invariant under complementation. Its polar is dot product plus the product of weight parities. The 15 singleton classes form a charged, pairwise interacting family. Represent classes on fourteen bits by setting the last bit to zero. Splitting off interacting singular pairs gives seven hyperbolic pairs, explicitly in [the certificate](data/triple.json). They identify this space with the word labels. Thus an identity plus 15 pairwise interacting charged directions yields exactly the required transpose equations.

**Test and repair.** Denote by $\Delta(A)$ the 120 unordered pair differences of a list $A$. These differences are distinct for such a family since its only nonempty binary dependency among the 15 nonzero labels uses all of them. For the candidate lists $A,B,A$ the native [joint test](Crossing.obl) finds the first collision 0 and 257, the tuples $(0,0,0)$ and $(1,0,1)$. Force on zero is free on the low bit of the first component. Exactly sixteen fibres have size sixteen and 1,920 have size two. Keeping this failed interface requires sixteen additional repair labels, sharp by retaining the first coordinate. That is a diagnostic price. We use **none** of those labels in the attaining implementation.

Keep $A$ as the identity and the 15 singleton labels. Search for $B,C$ by the order-five isometry cycling each of three disjoint groups of five positions. This search symmetry is a choice of algorithm, with no runtime control assumption. Enumerate five-cycles of charged points whose members pair to one. Join three cycles when all cross pairings are one. Adjoin zero. The first pair must have disjoint difference sets. For the third reject exactly when
$$
 \Delta(C)\ \cap\big((\Delta(A)\cup\{0\})+(\Delta(B)\cup\{0\})\big)\ne\varnothing .
$$
Necessity and sufficiency follow by subtracting two tuples. The forbidden set is a union of orbits, so 24 representatives test all 120 differences. [Synthesis](synthesis.py) finds 624 candidate five-cycles, then 1,700 lists compatible with the first. No new rule is installed. These representatives, cycled five times in the stated order of fifteen positions and reduced after each turn, reconstruct the selected lists.

| List | First cycle | Second | Third |
|---|---:|---:|---:|
| $A$ | 1 | 32 | 1024 |
| $B$ | 107 | 3298 | 5641 |
| $C$ | 1396 | 3160 | 3935 |

All 4,096 products are distinct modulo sign and hence trace-orthogonal. Each nonidentity real shift-sign word has vanishing trace. The first three native panels check negative squares and commutators. The independent operator replay checks the signs on the full coordinate basis. The simulation involves supplied words. It does not establish the physical availability of controlled rotations.

**Repeat after composition.** Appending just one slot by multiplying another list on the same factor fails. The triple sumset has differences equal to the entire 14-space. More strongly, even an arbitrary matrix $D$ with $\operatorname{Tr}(W_I^*W_J D)=0$ for all triples must vanish since these differences span the full matrix algebra. Thus in a right-product extension by unitaries $V_i$ on this space times a new $d$-space, one must have
$$
       \operatorname{Tr}_{d}(V_j V_i^*)=0\qquad(i\ne j).
$$
For each $i$ take the image under $V_i^*$ of the first-factor basis tensored with one half of a local $d$-Bell state. The resulting sixteen subspaces of dimension 128 in dimension $128d^2$ are mutually orthogonal. Hence $d\ge4$. For $h$ further inputs use all $16^h$ continuation products and obtain $d\ge4^h$. This proves **the exact all-length optimum for fixed-prefix right-product extensions**, even allowing general complex suffix unitaries. The prefix is fixed as a matrix tensor identity. A different joint encoding from the outset is an independent question.

**Attain that lower bound.** Let $a_i$ be the original singleton with index $i=1,\ldots,15$, $a_0=0$. Take the two masks $p_j$ whose fifteen entries are bit $j$ of the index, $j=0,1$. Each has weight eight and the overlap has weight four. Thus they are mutually perpendicular singular vectors and $B(p_j,a_i)=i_j$. Put
$$
 h_i=a_i+i_2 p_0+i_3 p_1,\qquad
 \lambda_i=(h_i\,;\,i_0,i_1\,;\,i_2,i_3).
$$
The last four bits are one fresh two-qubit shift and sign tag. Their square bit is $i_0 i_2+i_1 i_3$. The same correction appears in $\tilde q(h_i)$ and cancels. By linearity of the bit functions on the singleton presentation (each vanishes on the one relation), polarization preserves every pairing as well. [Panel 3](Panel3.obl) checks the actual nine-qubit words. Each new slot uses the **same** seven-qubit factor and its **own** two new qubits. Different suffixes differ on a fresh factor. With suffixes equal, cancel their common product on the right and use triple orthogonality. This proves the full construction and the bound for every horizon.

## Next irreducible reduction

The constant overhead here is exactly one extra qubit in the extension architecture. The rank proof uses all matrix differences of the installed three-write prefix. It cannot rule out a new global isometry at horizon four. To remove the extra qubit one needs an onto isometry at $Q=4^T$ carrying every admissible path to a maximally entangled vector. Section 32.1 tests this without imposing the product representation.
