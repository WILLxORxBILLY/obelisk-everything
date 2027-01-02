# Gluing the two minimum roots across a genuine exchange

[Minimum classes](ROOTS.md) · [Native input](roots.py) · [Construction and controls](exchange.py) · [Witnesses](exchange.json) · [Lean checks](Quarter.lean)

**Theorem.** Choose an isometry between the two cells of an optimal support. Lift their interchange to the involution τ of G defined below, including its action on the central bit. Let K=G⋊⟨τ⟩. Use D with trivial G-action and choose either ordinary or conjugating coefficients on exchange. Either minimum root on that support extends to a scalar third class on K **exactly when τ acts by inversion on D**. The construction uses a single pair correction on the exchange face. The uncorrected formula fails already on four specific inputs. A 22-actor positive word realizes this particular signed exchange in the original chart and its actual data rotation squares to +I.

This is an assertion about the exchange subgroup. Unspecified changes of chart, a full automorphism extension and a physical antiunitary gate have different requirements. The original real rotations implement the signed permutation and the data operation. Reversal of coefficient phases must additionally be stipulated or derived for the recipient.

## 1. The necessitated sign

A cohomology class restricted from K must be fixed under the exchange with its coefficient action. Indeed inner automorphisms with their accompanying actions on coefficients induce identity on group cohomology. The exchange permutes the two ordered cells, so by the quaternion test in [the root theorem](ROOTS.md#2-the-moment-identity-forces-the-split) it takes γ to −γ. This differs from γ by β≠0. Trivial action on D is impossible. In the declared scalar menu this leaves inversion on D.

## 2. A cochain adapted to the two cells

Use matching coordinates (u,v,x,y) on each cell, with the quaternionic pair first. Write the following four pairs of linear characters in one cell.

    (Xᵢ,Yᵢ) = (u,u), (v,v), (u,v), (x,y).

Then q=u+v+uv+xy in that cell. Put eᵢ=Xᵢ∪Yᵢ. Use E₁,E₂ for the respective sums of the eᵢ on the two cells. Adjust the central bit as in [the chart formula](ROOTS.md#1-constructing-and-classifying-the-roots) so that δc=E₁+E₂. The coordinate interchange τ now fixes c exactly and preserves multiplication. The explicit change from the old triangular convention is verified on every grade pair.

For binary two-cocycles obtained from bilinear forms define

    U(A,B)(g,h,k) = A(gh,k)B(g,h) + A(g,hk)B(h,k).

The [checked identities](lean.log) give δU(A,B)=A∪B+B∪A and U(A,B)+U(B,A)=δ(A·B), with the dot denoting **pointwise** product. For one cell use the quarter numerator

    f(g,h,k) = Σᵢ Xᵢ(g)Xᵢ(h)Yᵢ(k)
           + 2 { Σᵢ Xᵢ(g)Xᵢ(h)Yᵢ(h)Yᵢ(k) + Σᵢ<ⱼ U(eᵢ,eⱼ) + P }.

The leading sum uses integers, braces use binary arithmetic and the numerator is reduced modulo four. P is the ordered cup polynomial with diagonal

    p = u+v+x+y + ux+uy+vx+vy+xy + uvx+uvy.

Pad each monomial to three arguments by repeating its last character. This choice is forced at the level of the desired diagonal up to polarization conventions. Indeed, write tᵢ=XᵢYᵢ on one vector w. The count Σ tᵢ equals q+2Σᵢ<ⱼ tᵢtⱼ mod four. The middle term on the diagonal is 2q and the cup-one terms vanish. Requiring

    f(w,w,w) = q(w) + 2 [w≠0 and q(w)=0]

gives p=1+[w=0]+Σᵢ<ⱼ tᵢtⱼ. The quartic cancels, producing precisely the cubic above. This supplies an analytic construction independent of the 135-row fit.

Write f₁,f₂ for the two copies and take

    N = f₁ − f₂ + 2 { c∪(E₁+E₂) + U(E₁,E₂) }  mod 4.

The differential of each fᵢ is 2Eᵢ² mod four by the adjacent-switch and cup-one identities. The cross term supplies both mixed products, and δc completes cancellation. The doubled scalar N/4 gives β in cohomology. On a total singular point the two q values are equal. The central term and the U term vanish on its triple diagonal. Thus N gives exactly the desired ten-point support, by the two one-cell diagonal formulas. Both roots are obtained by using N and −N.

## 3. Actual composition across exchanged charts

Let D₂(g,h)=2E₁(g,h)E₂(g,h) in quarter units. It is τ-invariant, and twice D₂ is zero. The second cup-one identity gives

    τ* N + N = δD₂    mod 4.

Write an input of K as (g,i), with i=0,1. The product is (g τⁱh, i+j mod 2). For three inputs (g,i),(h,j),(k,l), set a=g, b=τⁱh, c′=τⁱ⁺ʲk. A twisted extension in quarter units is

    Ñ((g,i),(h,j),(k,l)) = N(a,b,c′) + i D₂(b,c′).

Indeed, for four aligned inputs a,b,c′,d the ordinary δN cancels. The difference on the first face is −i δD₂(b,c′,d) because that face acts on coefficients and simultaneously changes coordinates. The correction terms contribute the same quantity modulo four, which cancels it because the values are even. Explicitly the first two corrections give ((−1)ⁱj−(i⊕j))D₂(c′,d). The three remaining ones give i times D₂(bc′,d)−D₂(b,c′d)+D₂(b,c′). [Lean](Quarter.lean) verifies the resulting general integer congruence, with both possible exchange bits and no truncation on the cochain variables.

The counterexample to simply transporting N without the pair correction uses the four inputs τ, the first quaternion axis of cell one, its mate under exchange in cell two, and their product. The uncorrected twisted differential is two quarters. The corrected differential vanishes. [The replay](exchange.json) also checks all 160,000 quadruples from the documented 20-element sample. The identities above prove the law on all quadruples.

## 4. A forward word for the signed involution

Use bases (1,2,6,33) and (27,97,143,231) in the native chart. Begin with the first order-exchanging word of the eight-actor breadth-first search. It exchanges the cells as sets. Match each individual point of the five-tuples to its desired image by postcomposing with within-cell transpositions. A transposition of singular partners p,q is the turn at the charged actor p+q. It fixes the three other points and the opposite cell. After the projected action is exact, the difference of central bits is a character, since the two maps preserve multiplication. The required correcting character is B(80,–) on the output. Two turns at 80 implement it. The result in chronological order is

    8 2 1 64 4 128 8 32 2 16 128 32 64 16 157 97 4 5 7 39 80 80.

The code checks all 512 signed labels and the square on each one. It multiplies the 44 unnormalized rotation numerators for two runs and obtains 2²² I, giving +I after normalization, including the central sign. The α of [the elimination witness](witness.json) evaluates to +1 quarter on the first cell. The direct N here gives −1 quarter there, so use −N to extend that α. All these labels and signs are relative to specified coordinate and chain conventions.

This gives an upper bound of 22 positive pulses for the exchange, with no optimality claim. A higher junction response requires evaluating the additional pair correction and the prescribed scalar action. The negative control isolates exactly why the exchange of the two data factors alone does not implement that response.
