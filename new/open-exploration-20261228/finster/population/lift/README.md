# 89 · One realization of the whole product table

[Compact price, 72](../../consistency/charge/README.md) · [Mixed cells, 61](../../bridge/slice/README.md) · [Six versus seven, 68](../../consistency/extension/README.md) · [Cofactors, 91](../correspondence/README.md) · [Full interaction from four coefficients, 92](../adversary/README.md)

**Global reduction.** For an authenticated table of spectra and signed product polynomials, existence of one joint matrix realization is detected on at most **363 labels** with invertible shapes, or **517 labels** allowing arbitrary ranks. Small realizations may use unrelated bases. These thresholds are independent of the number of shapes, the spectral gaps and any target saving. They concern geometric inconsistency. They do not bound how many labels one must price.

A cheaper iid law at the lower crossing exists **iff** there is a finite scalar table of the type below with invertible labels, realizable on every sublist of at most 363 labels and passing the single determinant and cofactor test in §4. The n in this alternative remains unbounded. Section 5 gives a fictitious strict saving which passes the cofactor signs and all six-label geometric tests.

## 1. Data and three Grams

Label i carries the real eigenvalues of a Hermitian shape of trace four, inertia at most two each sign. Write $d_i$ for their product. Each unordered pair including repeats carries the real elementary coefficients of the roots of $X_i X_j$, with alternating signs in the monic polynomial. The fourth coefficient must be $d_i d_j$. These are exact data with multiplicity. Moduli alone lose signed information.

The first three coefficient matrices $G_1,G_2,G_3$ are ordinary real Hilbert–Schmidt Gram matrices on any realized sublist, respectively of
$$
 X_i,\qquad Z_i=\bigwedge^2 X_i,\qquad Y_i=\operatorname{adj} X_i.
$$
Exterior powers multiply and the exterior cube pairing equals the adjugate pairing by the polynomial adjugate identity and cyclic trace. Dimension bounds are 16, 36 and 16, including defective products.

If principal submatrices of order at most $d+2$ are Gram matrices of dimension at most d, the whole matrix has this property. Choose a maximal positive definite principal block of size at most d. Schur complement diagonals against it are zero by nonnegativity and maximality. All other entries in the complement are zero by its two by two PSD tests. The argument includes an empty block. Under either local hypothesis represent the three Grams by abstract vectors $v_i,z_i,y_i$ in Euclidean spaces. On a realized sublist, isometries on their three spans send them to the displayed matrices. These isometries need not be conjugations.

Trace gives a single linear functional taking value four on every $v_i$. Fix a basis of at most sixteen labels and test each additional label against it, applying trace to the linear relation there. Similarly the prescribed traces of the other two matrices respect all linear relations. Also a dependence on $v_i^{\otimes2}$ implies the same dependence on $z_i$. In a realization this is linear compression to the exterior square. Globally choose a basis of at most 136 of the squares, since $\dim\operatorname{Sym}^2\mathbb R^{16}=136$. Test each extension of that basis by one label. The abstract Gram coordinates preserve the resulting relations. Together they generate every dependence.

## 2. The invertible threshold

Form $V_i=(v_i\otimes v_i,v_i\otimes y_i)$. On a realized set the second components lie in the kernel of
$$
 U\otimes W\longmapsto UW-\operatorname{tr}(UW)I/4
$$
as a real linear map from Hermitian tensor Hermitian to traceless complex matrices. This map is onto. Taking U equal to I supplies the traceless Hermitian part. Commutators of two Hermitians span the skew-Hermitian traceless part by commuting a diagonal with each Hermitian off-diagonal unit on each pair, then the two such units with each other. Thus the second span has dimension at most $256-30=226$. In total the rank of V is at most 362, since any 363 independent columns would contradict the local hypothesis on those columns. Tensor products of the Gram isometries preserve all these dimensions.

Realize one basis of at most 362 columns. A relation $V_i=\sum c_j V_j$ gives $v_i=\sum c_j v_j$ and $y_i=\sum c_j y_j$ by contraction against trace divided by four on the first leg. Section 1 gives $z_i=\sum c_j z_j$. Hence all three maps from the realized basis are now defined on the entire spans. Write $X_i,Z_i,Y_i$ for their images. Linear contraction on the tensor relations gives
$$
 Z_i=\bigwedge^2 X_i,\qquad X_iY_i=(\sum c_jd_j)I=d_i I.
$$
The scalar relation on d follows by applying normalized trace of multiplication to the second components in a local realization of the basis plus i. Hence $Y_i=d_i X_i^{-1}$.

**Scale check.** To conclude we must still identify the actual determinant. Write the actual elementary coefficients of $X_i$ as $4,b,c,h$ and the specified ones as $4,b,c_0,d_i$. The first two are fixed by trace and the $G_1$ diagonal. By the $G_2$ diagonal
$$
 \operatorname{tr} Z_i^2=b^2-8c+2h=b^2-8c_0+2d_i .
$$
Trace of Y gives $c/h=c_0/d_i$. Also $\operatorname{tr}Y_i^2=c_0^2-2b d_i^2/h=c_0^2-2b d_i$. Thus $h=d_i$ if $b\ne0$. The only possible ambiguity requires $b=0$ and $c_0=d_i/4$. But $b=0$ implies $\sum\lambda_j^2=16$ on the prescribed spectrum and $c_0=(\sum\lambda_j^3-64)/3<0$ since each $|\lambda_j|<4$ for four nonzero eigenvalues. Yet $d_i>0$. Hence $h=d_i$ always and $Y_i=\operatorname{adj}X_i$. All coefficients and the inertia agree. This proves global realization.

## 3. Arbitrary rank including zeros

Use instead $W_i=(v_i\otimes v_i,v_i\otimes z_i)$. The universal span of $X\otimes\wedge^2 X$ has dimension at most 416. Complexify the Hermitian space to the sixteen dimensional complex matrix space. The coefficient functions are cubics vanishing on matrices of rank one. Restricting homogeneous cubics to $X=a b^\top$ maps onto the space of forms of bidegree $(3,3)$ in two four-vectors, since every such monomial is a product of three entries. The dimension bound is $\binom{18}3-\binom63^2=816-400$. It holds for real Hermitian inputs by complexification.

The two components share 36 coordinates. Exterior compression of the first is $Z_i$, as is trace contraction divided by four on the first leg of the second. Use the universal spaces of symmetric tensors and the span of $X\otimes\wedge^2 X$. The difference of the two contractions maps onto Hermitian six by six matrices even from the first component alone. Indeed all 36 two by two minors are linearly independent polynomials by their row and column sets after complexification. Hence the dimension is at most $136+416-36=516$. Any violation would be visible on 517 labels.

Choose and realize a basis as before. A W relation gives the identical relations on v and z by trace contraction, and on y by the minor expansion of the exterior cube from $X\otimes\wedge^2 X$ on the basis plus one label. Thus define all three isometries by this basis realization. The W equations now force $\wedge^2 X_i=Z_i$ and $\operatorname{adj}X_i=Y_i$ by those two linear contractions. The trace and $G_1$ diagonal give the first two spectral coefficients, and trace of Y gives the third. The displayed $G_2$ diagonal identity in §2 gives the last one even at singular points. This proves the all-rank assertion.

For exact data one can skip enumerating sublists. Check the global Gram dimensions, trace checks and indicated linear relations directly. Realize just the resulting basis and extend. Alternatively, check the centered Gram $(G_1/4-\mathbf1\mathbf1^\top)$ first and realize a basis of at most fifteen centered shapes. Each remaining shape is forced by a linear combination in traceless coordinates. Impose every spectrum and every product coefficient on these combinations **simultaneously**. This second formulation uses at most 225 real coordinates for traceless Hermitian matrices regardless of list size. The simultaneous equations are essential. Realizing each extension with a different placement of the basis is insufficient. The 363 and 517 local tests avoid imposing a common basis as a premise.

## 4. Exact strict-sign alternative

Use trace-four units and physical representatives $X_i/4$. Put $C_{ij}=.215\sum r_k^2-.045(\sum r_k)^2$ on the four moduli of the specified product roots. Form $K=C-.94\mathbf1\mathbf1^\top$. The single remaining test on a realizable list is
$$
 \det K<0,\qquad \operatorname{adj}K\ge0\quad\text{entrywise}.
$$
Indeed the trace reduction of 72 converts an arbitrary strict saving to one on shapes. Truncation and finite approximation preserve strictness for some finite law. One can perturb its matrices to full rank with distinct eigenvalues in both sign blocks, retaining trace four. Choose arbitrarily small convex steps in a sorted eigenbasis towards a strictly ordered diagonal with two signs each and trace four. Continuity of the root multiset preserves strictness. Minimize on an inclusion-minimal sublist admitting a saving. The cofactor criterion [91 §1](../correspondence/README.md) holds unchanged, either by its direct proof or positive diagonal congruence from compact coordinates. Every proper principal block is PSD. Conversely, after joint realization, normalizing $-K^{-1}\mathbf1$ to probability gives an actual strict saving. No choice of label weights can change product compatibility.

## 5. Two checks on scope

**A false winner at the original target.** Choose eleven labels of balanced squared radius two. Use the actual repeated-label product data. On every distinct pair prescribe the Clifford-star polynomial for cosine $-1/5$, namely $(z^2-1.2z+1)^2$. Every six-label subtable is realized by a regular simplex in the five-dimensional star. Seven fail since the normalized traceless Gram of n labels has eigenvalue $(6-n)/5$ in the constant direction. This uses only the signed trace, even if one allows every plane orientation. The price matrix is $8I+.14\mathbf1\mathbf1^\top$. At eleven the uniform price would be $477/550$, well below $.94$. Its excess matrix $8I-.8\mathbf1\mathbf1^\top$ has exactly one negative eigenvalue, every proper principal block is PSD and the inverse has zero diagonal and negative off-diagonal. Thus the cofactor signs and **all six-label** compatibility checks together still fail. This is a prescribed deterministic table obstruction, separate from the unlabelled exchangeability threshold of 68. [Data](phantom.csv).

**At least seventeen for unrestricted ranks.** Take seventeen pure shapes $4P$ of rank one, prescribing overlap $\operatorname{tr}PQ=1/5$ on distinct labels. Their product polynomial is $z^3(z-16/5)$. Sixteen can be realized. With $a=\sqrt{2+\sqrt5}, b=(1+\mathrm i)/\sqrt2$, normalize
$$
 (a+b,b+1,a-b,b-1).
$$
Use all sixteen cyclic shifts and modulations by the powers of $\operatorname{diag}(1,\mathrm i,-1,-\mathrm i)$, taking their line projectors. Direct expansion gives all squared overlaps $1/5$ off the diagonal. But the normalized centered Gram of the required seventeen lines has off-diagonal $-1/15$, impossible. This controls geometric arity only. These pure shapes are expensive. Neither example proves that the upper bounds are minimal.

## 6. Reproduction

The linear spaces used for the two bounds really attain dimensions 362 and 516. The [540 inputs](basis.csv) specify integer Hermitian matrices by diagonal followed by real and imaginary parts of upper entries in lexicographic order. Strict diagonal dominance separates the two signs and gives positive trace. Scale to trace four. For each lift a nonzero maximal minor after reduction modulo 1009 proves a nonzero complex minor over the rationals with the imaginary unit adjoined. The exterior cube is a fixed permutation and signed transpose of adjugate coordinates, which leaves ranks unchanged. The [generator](check.py) and [independent reader](replay.py) use different roots of minus one, determinant routines and rank algorithms. Both check the complex-line construction exactly. This proves tightness of the linear span counts only.

[Check](check.log) · [Replay](replay.log) · [Lean controls](Anchor.lean) · [Axioms](lean.log). The tensor and realization arguments are written proofs.
