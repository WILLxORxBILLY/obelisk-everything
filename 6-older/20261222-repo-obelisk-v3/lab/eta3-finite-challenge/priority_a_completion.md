# Priority A: an exact false positive of the diameter-three relaxation

One concrete relaxed configuration has formal full-pair score `10.001370341120276…`, strictly above the reviewed three-mode upper endpoint. It obeys the full undivided Schur equation, including both diagonal equations and its complex off-diagonal equation. **No centered Hermitian generator of norm at most 3/2 realizes it.** This is not a physical four-mode win or a global upper bound. The certificate is `priority_a_completion.py` (Python + SymPy, without `-O`).

## Exact input and reconstruction

Take `t=.0036, z=.7, R=.724, y=1.49432331` as rationals, `p=−t, q=−tz², k=1+p+q`, `D=diag(1,−k,p,q)`. Put `H=k+(1+k)²y²`. Define

```
A=[[1,(1+k)y],[(1+k)y,−k]],   c²=tH/[1+2(1+k)yR−kR²], c>0,
B=c [R,−1]ᵀ [1,z],            W=B†A⁻¹B=−t [1,z]ᵀ [1,z].
```

Form `Q=[[A,B],[B†,W]]`. It is traceless of rank two; the exact checker verifies `Q³=τQ`, `τ=Tr Q²/2>0`. It uses the actual `j=Tr(DQ²)` in `4τ²/(τ(Tr D²)²+j²)`. For this candidate (not for arbitrary complex configurations), `Q` is real symmetric and each pair of diagonal entries of `D` is distinct. Consequently every generator realizing `Q=D+i[G,D]` has the form `iS+diag(d)` with `d∈R⁴` completely free and `Sij=Qij/(Dii−Djj)` real skew for `i≠j`. In particular `S12=y`. The full off-diagonal equation reads `(p−q)S34=W12=−tz` and requires `S34=z/(1−z²)=70/51`. All four individual squared row budgets hold for `d=0`; the shared budget `FFᵀ≤(h²−y²)I` holds strictly (`F=S_{12,34}`, `h=3/2`). This is a concrete point of the existing relaxation, not just a large value of an upper polynomial.

## A separating witness independent of the entire diagonal

Set `u=(0,−6,−3,1)ᵀ`, `v=(4,0,−1,−2)ᵀ` and `Y=i(uvᵀ−vuᵀ)/(2√965)`. Its diagonal vanishes and the two nonzero eigenvalues are `±1/2`, since the squared area of `u,v` is 965. For **every** real diagonal,

```
‖G‖op ≥ Tr(YG) = uᵀSv/√965 = 1.522413870531977… > 1.5224.
```

The final strict comparison is done with the exact algebraic input, not the printed decimal. The completion optimum is actually `‖iS‖op=1.524081423724498…`: extracting `(G−conj G)/2` cannot increase operator norm, and zero diagonal attains that lower bound. In particular scalar shifts, opposite signs of diagonal shifts, etc., have all been optimized. No hypothesis that zero diagonal is optimal for *general* complex off-diagonals is made.

## What causes the failure; a reusable phase-sensitive test

Write `g=S34`, `f=h²−y²`. On the real skew slice with `f>0`, the Pfaffian is `yg−det F`. The two squared singular values (each counted once) have sum `E=y²+g²+‖F‖²_F` and product `(yg−det F)²`. Thus `‖iS‖≤h` implies

```
(fg+y det F)² ≤ h² det(fI−FFᵀ).
```

Indeed subtract `h² E` from `h⁴+(yg−det F)²`, multiply by `f`, and expand. Together with `E≤2h²` the condition is also sufficient on this slice. Here the interval center `−y det F/f` is `0.00122340437831…`, its radius `h√det(fI−FFᵀ)/f` is `0.00184709341609…`. Relaxing just the Schur-forced `g` to the center makes a zero-diagonal completion strictly feasible, as the checker verifies. The lost compatibility is between the **signed cycle product**, the weak edge, and the shared row budget, not an individual edge exceeding `h`. For general complex generators this inequality is **necessary in every diagonal phase gauge** when applied to the real skew matrix `Im(V†GV)`; extracting that part is contractive. Passing the skew test in one gauge is not sufficient in general. The fixed dual witness also excludes every nondegenerate candidate on which its pairing remains above `3/2`.

## Repeated responses and genuinely free entries

The witness above has a nonzero `34` entry and is **not** a separator if `p=q` and `G34` is free. At `p=q=s`, the undivided equation requires `W=sI`. Taking its determinant gives `s²=−|det B|²/H`, so `s=0` and `k=1`, even before choosing `G34`. Such a configuration cannot be a high-scoring relaxed point in the shared-budget model: `ℓ=1`, `τ=1+4y²+‖G_{12,34}‖²_F≤1+4y²+2(h²−y²)≤10`, hence `R≤τ≤10`. This score argument is independent of the entire free weak block.

If completion itself is desired for that degenerate case, allow arbitrary real diagonals in the anchor block `C` and an **arbitrary Hermitian two-by-two block** `Z` below the given generator coupling `J`. For `−hI<C<hI` the admissible `Z` are precisely the interval in Loewner order

```
−hI+J†(hI+C)⁻¹J ≤ Z ≤ hI−J†(hI−C)⁻¹J.
```

The interval is nonempty iff `C²+JJ†≤h²I`. This follows by the two Schur complements of `hI±G`; at a singular pivot use the range conditions and pseudoinverses (or use the original two undivided LMIs). Thus existence is over both real anchor diagonals and all four real coordinates of `Z`, including both components of `G34`. Its dual must have `Y11=Y22=0` and `Y_{weak,weak}=0`; a witness charging the free weak edge cannot be used there.
