# Quantitative fermionic zero-set stability: a cross-manuscript extension

2027-01-02. **New written conditional theorem, self-audited, not independently refereed.** Source: Claude [CROSS-FAMILY theorem G/H/H′](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b658af3cb75eb4926d106e218f86448e3dc91dd/deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md). The December 19 paper 03 determinant identity remains an upstream obligation. The statement below is unconditional as a finite real matrix inequality. Its physical GM2 interpretation is conditional on that identity. Natural logarithms throughout.

## Theorem

Let P be a real positive semidefinite matrix, W real skew, and P+WᵀW≼I. Put U=W−P and
```
G(P,W) = (1/2) log [ det(I+WWᵀ)^(1/2) det(I−U) / det(I+UUᵀ) ].
```
Then
```
G(P,W) >= (1/4) sum_i log[(1+3p_i)/(1+p_i)^2]
        >= (1/16) Tr(P−P²).
```
Here p_i∈[0,1] are the eigenvalues of P. If PW=WP, or rank(P)≤1, the stronger inequality is
```
G(P,W) >= (1/4) Tr(P−P²).
```
The constant 1/4 is sharp in both restricted classes. The sharp universal constant is unresolved. In the original problem P=YᵀY for A maximally mixed; Γ_AB=[[0,Y],[-Yᵀ,W]] a contraction implies the declared constraint. Thus a rigorous dimension-independent quantitative bound for arbitrary W now follows, while the full sharp H′ conjecture remains open.

## Proof: unconditional matrix theorem

Set A=−W, B=I+A, M=P+A=−U, R=B⁻¹. Invertibility follows from skewness. Put N=P^(1/2) R P^(1/2), S=(N+Nᵀ)/2, K=NNᵀ. The Schur/determinant calculation of Claude Lemma F gives det(I+MMᵀ)=det(B)^2 det(I+K) and det(I+M)=det(B)det(I+N). To reconstruct: conjugate [[I,M],[-Mᵀ,I]] by the block Hadamard matrix, obtaining [[B,−P],[P,Bᵀ]], take the Schur complement over B, and use Sylvester's determinant identity. Also det(B)=det(I+WWᵀ)^(1/2)>0. Consequently
```
4G = log det(I+2S+K) − 2 log det(I+K).
```
Indeed det(I+N)^2=det((I+N)(I+N)ᵀ)=det(I+2S+K). This also holds for singular P by using its full square root, without inversion.

The important strengthening uses the **coupled covariance constraint**, not just P≤I. Since R Rᵀ=(I−W²)⁻¹ and S=P^(1/2)(I−W²)⁻¹P^(1/2), the inequality P≼I+W² gives
```
K = P^(1/2) R P Rᵀ P^(1/2)
  ≼ P^(1/2) R(I+W²)Rᵀ P^(1/2)
  = 2S−P.
```
Also K≼P because P≼I and RRᵀ≼I. Therefore I+2S+K≽I+P+2K. Monotonic positive determinant bounds 4G below by f(K)=log det(I+P+2K)−2log det(I+K). Along K_t=K+t(P−K), its derivative is
```
2 Tr([(I+P+2K_t)^−1−(I+K_t)^−1](P−K)) <=0,
```
because inversion reverses the positive order and P−K≽0. So f(K)≥f(P), yielding the first displayed bound.

For each p∈[0,1], (1+3p)/(1+p)^2=1+p(1−p)/(1+p)^2 and log(1+x)≥x/(1+x) for x≥0. The resulting p(1−p)/(1+3p)≥p(1−p)/4 proves the trace bound.

### Sharp commuting case

P and W simultaneously split into real one-dimensional zero-W and two-dimensional skew-rotation blocks of P=pI. Let a=1+w²∈[1,2−p]. Within a block, S=pI/a, K=p²I/a. The ratio inside 4G per dimension is
```
L = a(a+2p+p²)/(a+p²)^2.
```
For 0≤p≤1, the concave quadratic in a
```
F(a)=a(2−p)−p³−a(1−p)(a+2p+p²)
```
has endpoint values F(1)=(1−p)^2 and F(2−p)=(1−p)p³, both nonnegative. Rearrange to (L−1)/L≥p(1−p), hence log L≥p(1−p). Sum to obtain the stronger bound. W=0 and p approaching 1 shows sharp constant 1/4.

### Sharp rank-one case (commutation not required)

Write P=p vvᵀ, ||v||=1; N=n vvᵀ is scalar on its support. From I−W²≼2I−P obtain p/(2−p)≤n≤p. G=1/2 log[(1+n)/(1+n²)]. Its derivative changes sign once from positive to negative, so the minimum on this interval is at an endpoint. At n=p, log[(1+p)/(1+p²)]≥p(1−p)/(1+p)≥p(1−p)/2. At n=p/(2−p), log[(2−p)/(2−2p+p²)]≥p(1−p)/(2−p)≥p(1−p)/2. This proves the same 1/4 inequality. Again p→1 with W=0 proves sharpness.

## Quantitative interpretation in the original covariance model

Let Π be the spectral projector of P for eigenvalues at least 1/2. Then
```
||P−Π||_1 <= 2 Tr(P−P²) <= 32 G,
||WΠ||_F² <= Tr[Π(I−P)] <= 2 Tr(P−P²) <= 32 G.
```
For Y with YᵀY=P construct Y₀ by truncating the small singular values and rounding the remaining singular values to 1, keeping its singular vectors. Then ||Y−Y₀||_F²≤2 Tr(P−P²)≤32G. Thus a small GM2 certifies recovery of most of the ideal partial-isometric pairing structure on the maximally mixed stratum. It does not guarantee a particular full Gaussian purification or proximity of physical states; these are covariance-block bounds.

The Dec21 leakage defect D=PT(I−P)TP and the new P−P² here are different operators. However the same exact structural question now appears in independent families: quantitative failure of a compressed operation to be an exact projector, and the resources needed to retain the lost distinction. The sharp covariance-block bound gives a new test for any proposed common measurement contract, not an identification of the invariants. Connect with original [S10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/programs/S10.md) only through explicitly matched measurements; the six-mode pure spinor convolution inequality concerns a different entropy.

## Verification and remaining frontier

Supporting script `fermionic-defect-check.js` generates 5,500 noncommuting/ general, 5,500 commuting and 5,500 rank-one matrices satisfying P+WᵀW≼I by construction, dimensions 2–12, seed 1375317. The minimum numerical ratios G/Tr(P−P²) were .2515266391094647, .2512067287065741 and .25146303772155537 respectively. These floating point samples suggest, but do not establish, 1/4 for general W. The proof establishes 1/16 and the stronger cases independent of numerics. This is a direct extension of Claude H′; no worldwide priority claim.

Next decisive step: replace the determinant monotonicity bound with the sharp 1/4 constant for all W, or construct a valid coupled-covariance counterexample. Independently close paper03 Theorem 1 from the replica contraction, including odd local Majorana partitions. Neither result closes the all-X general positivity conjecture.
