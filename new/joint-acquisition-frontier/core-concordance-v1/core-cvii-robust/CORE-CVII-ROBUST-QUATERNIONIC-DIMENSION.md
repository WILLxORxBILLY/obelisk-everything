# Core CVII — A quantitative, row-only quaternionic carrier dimension certificate

## Result and scope

Core CVI constructed a 20-variable, 20-equation binary linear constraint system from the rank-six Arf-one signed native geometry. This continuation proves that its real-versus-complex carrier dimension separation survives **operator-norm row errors below 1/sqrt(663), approximately 0.03883678**, without assuming exact commutation of different observables. Indeed, every real realization under that threshold must have dimension divisible by 16; every complex one must have dimension divisible by 8. The exact complex dimension-eight solution exists. In particular a real dimension-eight simulation necessarily has at least one row residual at least 1/sqrt(663).

This is a calibrated operator test, not a probability-of-winning bound for an untrusted game and not evidence that a physical implementation of Obelisk has been built. Input observables are exact self-adjoint involutions on one common finite-dimensional carrier. No Pauli structure is assumed. Row errors are uniform operator norm; an average over prepared states is insufficient.

## Technical source connections

- [Core CVI: exact polar-space LCS and quaternionic dimension gap](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0fb446a5a19bfcc37f0ba85f8e2376f00e22de8/new/joint-acquisition-frontier/core-concordance-v1/CORE-CVI-ARF-LCS-DIMENSION.md).
- [V7 binary LCS](https://github.com/WILLxORxBILLY/obelisk-v7-ship/blob/cursor/publishable-manuscripts-19d4/pdfs/binary-lcs-dimension-gap.pdf), arbitrary operator vs Pauli distinction; [V7 hyperbolic quadrics](https://github.com/WILLxORxBILLY/obelisk-v7-ship/blob/cursor/publishable-manuscripts-19d4/pdfs/hyperbolic-quadric-supersaturation.pdf), binary polar geometry.
- [V7 Even Clifford Harper](https://github.com/WILLxORxBILLY/obelisk-v7-ship/blob/cursor/publishable-manuscripts-19d4/pdfs/even-clifford-harper.pdf), Theorems A–C: even word degree doubles the infinitesimal gap, and the independent complex 2→3, 2→4 contractions give entropy decay 8/(3 ln 2). The present test certifies an exact signed representation of the prerequisite algebra on the same dimension, *not* automatically the degree-preserving heat semigroup, nor closeness of measured entropy production. 
- [V7 Pauli shells](https://github.com/WILLxORxBILLY/obelisk-v7-ship/blob/cursor/publishable-manuscripts-19d4/pdfs/pauli-shell-separation.pdf): Theorems A and B show signed word counts determine the operator norm, while vector relaxations can fail to capture vanishing. This is why the present bound uses operator norms, not a vector Gram proxy.
- Prior art: [Gowers–Hatami, inverse and stability theorems](https://arxiv.org/abs/1510.04085) discusses operator-norm stability due to Grove–Karcher–Ruh and Kazhdan, as well as Hilbert–Schmidt stability. [Coladangelo–Stark, robust LCS self-testing](https://arxiv.org/abs/1709.09267) is related but uses a different strategy-dependent metric. We use a direct finite-group averaging proof and a fixture-specific exact cost moment; no novelty claim for finite-group stability itself.

## 1. Row-only reduction

For every prescribed singular triple (a,b,c), assume
||X_a X_b X_c - s_abc I|| <= e,
where s_abc is its exact sign, X_a*=X_a and X_a²=I. Cyclic permutation is unitary conjugation; reversal is adjoint. Therefore the same error holds for ALL six permutations. It follows that ||X_a X_b-s_abc X_c||<=e, and ||X_a X_b-X_b X_a||<=2e.

A positive pair has the six-equation square of CVI. With corner notation A,B,C,D and signs absorbed into the four composite labels, the bottom row and right column both approximate the signed bottom-right variable. Substitution of two corner composites costs ≤2e for each product, so the two signed corner products differ by ≤6e in total:
||(AC)(BD)+(AB)(CD)||<=6e.
Without using any commutation, multiply left by A and right by D. This gives ||CB+BC||<=6e. To get the other positive pair A,D, interchange columns one and two of the same square; its six constraints are unchanged as unordered triples, and all permuted products obey the same bound. In the resulting corner notation the former A,D are the cancellable proof's B,C. Consequently every positive basis pair has anticommutator norm ≤6e. No additional pairwise measurement assumptions are needed.

For the compressed rank-six basis (4,8,13,14,16,32), the first four form a positive clique and the last two a positive pair. All eight cross pairs are silent. The corresponding pair swap prices w_ij are 6 for the seven positive pairs and 2 for eight silent pairs.

## 2. Approximate signed word algebra becomes an exact dimension constraint

Let n=2m and G be the finite signed central extension of the n binary basis bits, with generators u_i²=1, central z²=1 and u_i u_j=z^B_ij u_j u_i. Each element is uniquely z^s u_1^x1 ... u_n^xn. Define f(g)=(-I)^s X_1^x1 ... X_n^xn. This is an orthogonal/unitary matrix for each g, even away from exact satisfaction, and f(zg)=-f(g).

To multiply f(g) f(h), stable sorting moves each right factor past exactly the inverted left factors. Self-cancellations are exact. The triangle inequality under unitary left/right multiplication gives the uniform element-specific error
||f(g) f(h)-f(gh)|| <= e c(x,y),
c(x,y)= sum_(i>j) w_ij x_i y_j.

Now work in K=F^G⊗F^d, where F=R or C. Define Wv=|G|^-1/2 sum_h e_h⊗f(h)^*v. This is an isometry and P=WW* a rank-d projection. Let L_g be the left regular action on K. Since f(zg)=-f(g), L_z W=-W, so P is supported on the central-minus subspace.

Fix g. Reindex the sum for L_g W. The difference from W f(g) at h is f(g^-1 h)* - f(h)* f(g); its norm equals ||f(g) f(g^-1 h)-f(h)|| by unitary multiplication. As h runs uniformly through G, the bits of g^-1 h run uniformly. Therefore
||L_g W-W f(g)||² <= e² E_y c(x,y)² = d_g².
Let P_g=L_g P L_g*. W f(g) and L_g W are isometries; both cross projections have operator norm ≤d_g by subtracting the two isometries. Thus ||P_g-P||≤d_g (the squared difference of two projections is block diagonal in the decomposition P⊕(I-P)).

Average A=E_g P_g. It commutes with every L_g and is supported on central-minus. For a unit vector v in ran P,
<v,A v> = E_g ||P_g v||² >= 1-E_g d_g².
For a unit vector v in ker P, <v,A v> <= E_g d_g².
Set M=E_(x,y) c(x,y)². If e² M<1/2, the min-max principle says that the spectral subspace of A above 1/2 has exactly d dimensions. This is an **invariant, central-minus, exact** representation of G over the original scalar field. No enlargement of the dimension occurs in the resulting representation; the auxiliary regular space is only a proof.

The real central-minus group algebra is the twisted algebra from CVI, M_(2^m)(R) for Arf zero or M_(2^(m-1))(H) for Arf one. Each module dimension is a multiple of 2^(m+Arf). The complex algebra is M_(2^m)(C), giving the 2^m divisibility. Hence the approximate original dimension has the same divisibility. No approximate group representation theorem is needed as a black box.

## 3. Exact error threshold and generalization

For independent uniform binary bits x,y, and edges E={(i,j):i>j}, write w_e=w_ij. Direct evaluation of the second moment gives

16 M = (sum_E w_e)^2 + 3 sum_E w_e² + 2 sum_{e<f sharing left OR right endpoint} w_e w_f.

The final term concerns sharing the *same side* of the bit product; an x-bit and y-bit at the same position are independent. In rank six, sum weights=58, sum squares=284. In the displayed basis order the exact moment is 663/2. Exhausting all 720 basis permutations confirms no smaller moment for these weights (this optimality concerns the submitted sorting proof, not all possible robustness proofs). Exhausting all 4096 input word pairs confirms the formula directly. Thus e<1/sqrt(663) forces the stated exact dimension gap. This is over three times larger than the cruder uniform worst-product estimate 1/(58 sqrt(2)).

In arbitrary rank with the CVI collection of exact silent triples and six-equation positive squares, choose any independent singular basis and use the same expression for M; the threshold is 1/sqrt(2M). It is inverse quadratic in rank in the worst case. The binary construction and moment computation use no Euclidean or Hilbert space before choosing a candidate operator implementation. Operator dimension is a consequence of that implementation contract, not something smuggled into the binary geometry.

## 4. Consequence for the shared execution programme

Arf acquisition (Core CIV/CV) supplies a single sign-refinement bit; Core CVI turns that bit into a sharp scalar-carrier price; CVII now places a positive uniform separation around the forbidden real dimensions. A device advertised as a real carrier of the same dimension as the complex native model cannot pass all twenty calibrated exact-involution row tests within this tolerance. The fault cannot be fixed by changing the choice of real coordinates or by permitting arbitrary non-Pauli observables. This is a concrete bridge from signed geometry to an experimentally interpretable carrier requirement, conditional on the common-carrier operator calibration. It does not replace the separate occurrence, phase reference, preparation, physical implementation, information-theoretic, or standard-complexity obligations.

The replay verifies row masks, signs, symmetry of the six-equation witnesses, the exact 720-order and 4096-product arithmetic, and a complex dimension-eight realization with all 4096 signed products. Independent small rotations provide numerical error controls rather than proof of a physical gate. General proof above; no new Lean or native Rust execution claimed. The sharp optimum row-noise threshold, state-dependent versions, and measured L2/L3/Harper semigroup stability remain open.
