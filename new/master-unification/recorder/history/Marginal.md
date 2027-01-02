# A sharp trace bound beyond two maximally mixed parties

The independent [January 2 paper note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b658af3cb75eb4926d106e218f86448e3dc91dd/deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md#L126-L130) proves Proposition H′ with X=W=0. Its bound for general W is reported as a numerical observation. We obtain a stronger trace inequality when W preserves the spectral subspaces of the cross covariance.

### Conditional statement

Use the real skew covariance Γ with blocks X,Y,−Yᵀ,W and operator norm at most one. Let X=0 and P=YᵀY. Suppose PW=WP. For the Schur determinant functional in the note,

    G = (1/2) log [det(I−W) det(I−W+P) / det(I+(P−W)(P−W)ᵀ)],

one has **G ≥ tr(P−P²)/4 ≥ ‖P−P²‖_F/4**. Both constants are best possible. Equality in the first inequality holds precisely for projectors P. Logarithms are natural. The matrix statement needs no physical postulate. Identifying G with GM₂ uses the determinant premise of paper 03, including its replica and ordering conventions, which we do not prove. X=0 represents a maximally mixed A under those conventions.

### Proof

Positive semidefiniteness of I+iΓ follows by the norm bound. The Schur complement of the A block is I−P+iW, hence 0≤P≤I. Commutation allows orthogonal reduction of W separately on each real eigenspace of P. Pair coordinates on every nonzero skew block, allowing a pair of zeros as well. A lone zero of W contributes half the result for a pair with the same eigenvalue p and zero skew frequency.

On a pair we have P=pI₂ and W=[[0,w],[−w,0]]. The Schur condition gives |w|≤1−p. Set z=1+w² and d=2z−zp−p³. Direct evaluation gives

    G_pair = (1/2) log [z(z+2p+p²)/(z+p²)²]
           = (1/2) log(1+x),     x=pd/(z+p²)² ≥ 0.

Here d≥2−p−p³≥0. For x≥0 the difference (1/2)log(1+x)−x/(2+x) starts at zero and has derivative x²/[2(1+x)(2+x)²]. Thus G_pair≥x/(2+x). To make this at least p(1−p)/2 it suffices that

    F(p,z) = 2d − (1−p)[2(z+p²)² + pd] ≥ 0.

This polynomial is concave in z. Its two endpoint values on the allowed interval factor as

    F(p,1)           = (1−p)² (p+1)(p²+2),
    F(p,1+(1−p)²)   = 2p(1−p)²(3p²−3p+4).

Both are nonnegative. The logarithmic step is strict for 0<p<1. At p=0 or 1 the block contributes zero. Sum the blocks and use the nonnegative eigenvalues of P−P². For sharpness take W=0 and Y=diag(√p,0) with p increasing to 1. This is an allowed contraction with a single nonzero defect eigenvalue. Its G=(1/2)log[(1+p)/(1+p²)] is asymptotic to (1−p)/4. The same sharpness holds with W nonzero by appending an independent allowed W block on which P=0. ∎

**Boundary.** The extension permits both W and WP nonzero, for example p=w=1/2. The commutator condition has content. Take P=diag(1/4,1/2), Y=√P and w=1/4. The Schur block is positive definite since its determinant is 5/16 and its first diagonal is positive. The covariance is consequently a contraction by the paired skew spectrum. Yet W mixes the two eigenspaces. The simultaneous reduction fails there. No conclusion on the unrestricted conjecture or external novelty follows. [Replay](replay.py) checks the two factorizations, concavity, logarithmic derivative and scalar endpoint limit symbolically.
