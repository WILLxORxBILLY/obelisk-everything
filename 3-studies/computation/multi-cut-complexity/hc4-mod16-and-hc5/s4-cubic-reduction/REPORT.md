# S₄ cubic identity and the affine pair-product reduction

## Scope and verdict

The derivation below excludes the complete affine pair-product family from matching the top four layers of the actual S₄ sign-template function. It is a written proof using exact computed target coefficients. It is not a Lean proof of that result and does not exclude arbitrary 31-AND DAGs. The included Lean file kernel-checks two components only. The Obelisk core was used to check an explicit feedback control. The full native Obelisk workflow was not completed in this run.

The family consists of F(A)=ε+∏ᵢ fᵢ(y₂ᵢ,y₂ᵢ₊₁), with sixteen arbitrary two-bit Boolean functions and an invertible affine coordinate change y=LA+c on 32 bits. Here additions are in F₂. The top four layers mean the coefficients of monomials whose omitted coordinate sets have size 0,1,2,3. The constant ε is irrelevant to them.

## 1. Cubic identity for every invertible affine frame

A match to H₃₂(S₄)=1 requires each fᵢ to have degree two: the degree of the product is at most the sum of factor degrees. Every two-bit quadratic function can be transformed by independent translations in its own pair to αᵢ+y₂ᵢ y₂ᵢ₊₁, with αᵢ∈F₂. Absorb these translations into c. Put K=L⁻¹, uᵢ=K e₂ᵢ, vᵢ=K e₂ᵢ₊₁, and x*=L⁻¹(1+c).

In the product expansion, the term with all sixteen products is the indicator of the unique point x*. Every term with at most fifteen products has degree at most 30. Let w=1+x*. The coefficient of omission set D in the indicator of x* is ∏_{j∈D}wⱼ. Matching H₃₁=0 forces w=0, so x*=1 and y(1)=1.

For each omitted factor i, the corresponding fifteen-product term is the indicator of the affine two-plane 1+span(uᵢ,vᵢ), with coefficient αᵢ. For any nonempty omission set D, its coefficient equals

    ∏_{j∈D}uᵢ[j] + ∏_{j∈D}vᵢ[j] + ∏_{j∈D}(uᵢ+vᵢ)[j].

The fourth point of the plane has displacement zero and contributes zero for nonempty D. Terms with fourteen or fewer products have degree at most 28 and cannot affect omissions 2 or 3. Therefore, for every invertible affine frame satisfying the matched top two layers, the exact pair and cubic omission coefficients are sums of these plane contributions with weights αᵢ. When all αᵢ=1 this is precisely the proposed cubic identity, with no orthogonality assumption.

For omissions of size two, the matrix is K diag(αᵢJ) Kᵀ, where J is the 2×2 alternating swap matrix. The actual target's H has rank 32, so every αᵢ=1. This excludes all weight-one pair factors and proves the universal cubic identity under the actual matching hypotheses. `test_identity.py` independently checks 1,000 random invertible affine six-variable instances with all combinations of α values against full Möbius transforms. These are finite tests; the proof is the degree cutoff and four-point identity above.

## 2. From an affine frame to an orthonormal frame

Write sᵢ=1·uᵢ and tᵢ=1·vᵢ. Summing a cubic coefficient over its third coordinate, excluding the first two, gives the off-diagonal entries of

    A = K diag(Bᵢ) Kᵀ,
    Bᵢ = [[tᵢ, sᵢ+tᵢ], [sᵢ+tᵢ, sᵢ]].

The equality is a direct expansion of the six mixed cubic terms. The diagonal of A is H1. Exact enumeration of the actual S₄ target gives H1=1 and zero off-diagonal pair incidences in its cubic omission layer. Matching these conditions forces A=I. Since K is invertible, each Bᵢ is invertible. Its determinant is sᵢ+tᵢ+sᵢtᵢ, so (sᵢ,tᵢ) cannot be (0,0).

In each block, exactly two of the three nonzero vectors uᵢ,vᵢ,uᵢ+vᵢ have odd weight. Choose those two as the new pair. This is an invertible 2×2 change of basis. The pair bivector and the sum of the three cubic tensors are unchanged, so both top layers are unchanged. In the new coordinates Bᵢ=I₂, hence the new frame K' obeys K'K'ᵀ=I. Its pair matrix still equals H, giving H u'ᵢ=v'ᵢ. This is the claimed reduction, under the explicit assumption that the candidate matches the target pair layer and the target cubic pair-incidence parities. `reduction_audit.py` checks the three possible nonzero block parities and recomputes the S₄ matrix conditions from the saved exact coefficients.

## 3. The incidence contradiction

For odd-weight orthogonal u,v, expand the six cubic tensor terms and sum over unordered coordinate pairs away from coordinate i. The result is

    [wt(v)=3 mod 4] u[i] + [wt(u)=3 mod 4] v[i].

For example, when u[i]=1 and v[i]=0, the sum is the parity of C(wt(u+v)−1,2)+C(wt(u)−1,2), which is C(wt(v),2) modulo two because |supp(u)∩supp(v)| is even. The other three cases follow analogously. For odd w, C(w,2) is odd exactly when w=3 mod 4. The single-pair identity was also exhaustively checked in the preceding study on all 8,192 odd orthogonal pairs in F₂⁸.

Every row of the actual H has weight 27, and distinct rows have even overlap because H is symmetric and H²=I. Thus wt(Hu)=3 wt(u) mod 4 for every u. In each orthonormal pair (u,Hu), exactly one of the weights is 3 mod 4. Consequently the rival cubic-incidence vector is the sum of exactly one vector from each basis pair. The actual target incidence vector is 1, and for an odd orthonormal basis 1 is the sum of all 32 basis vectors. These two sums cannot be equal by linear independence. The generic proper-subset basis fact is kernel-checked as `FrameObstruction.basis_sum_ne`.

Together, Sections 1–3 are a written exclusion of all 16-factor affine pair-product circuits matching all four actual S₄ layers. This says nothing about general feedback DAGs without a reduction from those DAGs to this family.

## 4. Feedback control and unrestricted boundary

`feedback.py` searches unrestricted six-input, five-AND XOR-AND DAGs with shared earlier gates and a free affine output. It finds five circuits whose top layer is 1, next layer zero, and next polar rank is full six. The first has actual gate degrees 2,3,3,4,6. The full truth table, operand masks and affine output mask are saved in `feedback.json`. Native core boolean checks its 64 outputs and replays the expected digest. This is a smaller-dimensional control. It refutes an inference from those coarse top-layer conditions to a fixed low-depth pair-product topology; it is neither a 32-input rival nor an unrestricted lower bound.

The precise unresolved question remains whether *some* arbitrary 31-AND DAG matches all four 32-variable layers. The affine product exclusion cannot be promoted to that assertion solely from the feedback control or from sampling.

## Kernel and native boundary

`Probe.lean` kernel-checks the binary six-mixed-term identity by cases and the generic basis-sum lemma, with standard axioms listed in `lean.log`. It does not formalize the target ANF enumeration, degree cutoff, incidence formula, affine reduction, weight argument, or the final affine-family exclusion. Native core boolean checks the 64-point feedback witness. The prior study's exact target enumeration and the core/local recovery calls are frozen and referenced, not rerun as a complete native algorithm here. All code and receipts are local to this folder. No Lake build or native decision was used.
