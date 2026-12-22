# A finite-error certificate for the delayed answer

This written estimate does not assume a unitary update, a signed-word alphabet, or a continuous path of angles. Its constants are conservative. It uses a norm test on a whole input subspace, which is stronger than a test on two particular states. The simpler [angle bound](Generator.md) can be much better in the local coherent model.

Take the space, T, A, Qⱼ and L=2m of [the channel argument](Channel.md). Keep exact relabeling covariance under J with JAJ=−A and the dimension 2ᵐ. Use operator norm. Suppose

* For each 1≤j<L, the absolute sign expectation of Qⱼ on every definite A preparation is at most η. An error in probability is half this error.
* The sharpness defects ‖I−Qⱼ²‖ are at most ε<1 for those j.
* For some measured or proposed λ∈[−1,1], ‖T(J)−λJ‖≤τ.

Define

    d = 1−√(1−ε)
    δ = 2η + 2(L−2)ε + 4d
    α = L(L−1)δ/2.

For α<1/4 the following holds, with no requirement that the last output be sharp.

    ‖Q_L + λ A‖ ≤ τ + (2L−1+|λ|) (d+17α) + (L−1)√ε.

The same bound divided by two controls the absolute error in the predicted probability of reversal on a definite initial sign. Always cap an operator difference at two. If α≥1/4 this argument gives only the trivial bound.

## From operational errors to almost anticommuting signs

For contractions X,Y the isometry in the channel argument gives

    ‖T(XY)−T(X)T(Y)‖
      ≤ ‖T(XX*)−T(X)T(X*)‖^(1/2) ‖T(Y*Y)−T(Y*)T(Y)‖^(1/2).

Insert I−VV* between the two operators and factor it as its own square. For X=Qᵢ with i≤L−2 the first squared factor is at most ε by T(Qᵢ²)≤I. For an arbitrary contraction the other squared factor is at most one. The diagonal compressions of Qⱼ in the A blocks have norm at most η, so ‖{A,Qⱼ}‖≤2η. Shifting each pair with T increases the bound by at most 2ε per step as long as both output indices remain below L. Thus the first L questions have pairwise anticommutators of norm at most 2η+2(L−2)ε. Round each to Fⱼ=sign(Qⱼ). The spectral gap gives ‖Fⱼ−Qⱼ‖≤d. They remain odd under J. Their pairwise anticommutators are bounded by δ.

## Rounding the entire frame without changing the dimension

Here is an explicit averaging argument to avoid any unspecified stability theorem. Use the finite group of formal signed subset words on L involutions with distinct letters anticommuting. Its products are concatenation, sorting with a sign, and deletion of adjacent equal pairs. Associativity follows from the binary bilinear inversion count, or the actual Clifford matrices. Map a signed ordered word g to the corresponding ordered product f(g) of F's. These are unitary matrices. Merging two sorted lists requires at most L(L−1)/2 crossings. Hence ‖f(g)f(h)−f(gh)‖≤α. The central negative acts exactly as minus. Let χ(g) be (−1) to the word length.

On the group-indexed direct sum of copies of the original Hilbert space let U be left translation. Define the isometry V by (Vx)ₕ=f(h)*x/√|G|. Then ‖U(g)V−Vf(g)‖≤α, by applying the multiplication bound to g and g⁻¹h. The involution D acting at h by χ(h)J satisfies DV=VJ and DU(g)D=χ(g)U(g). Also the central negative translates V to −V.

Set P=VV*. Average U(g)PU(g)* over the finite group to obtain M. It commutes with every translation and with D. It lies entirely in the negative sector of the central sign and ‖M−P‖≤2α by the isometry estimate. As a positive contraction its spectrum lies within 2α of zero or one. The spectral projection P′ above 1/2 obeys ‖P′−P‖≤4α<1 and has the same rank. For the latter claim the orthogonal projection from either range to the other has trivial kernel. P′ still commutes with D and translations, and lies in the negative sector.

Take V′ to be the isometry in the polar decomposition of P′V. Its range is P′. The singular values of P′V lie in [1−4α,1], so ‖V′−V‖≤8α. The intertwining DV′=V′J persists, since V*P′V commutes with J. Compress translations by V′ to get a true representation on the original space. Each group element differs from f(g) by at most 17α, using the two changes of isometry and the original intertwining defect. In particular the generator images Gᵢ form an exact Clifford frame odd under J. Each is within e=d+17α of Qᵢ. This is a finite averaging construction, with no large-dimension limit.

## Recovering the forced sign

By the dimension argument iᵐ G₀⋯G_L₋₁ equals σJ for σ=±1. Replacing all G's by Q's costs at most Le. Apply T, then remove the first L−1 factors one at a time using the defect bound. Replace the first L−1 shifted questions back by their G's. This gives

    ‖iᵐ G₁⋯G_L₋₁ Q_L − λσJ‖ ≤ τ+(2L−1)e+(L−1)√ε.

By moving G₀ through L−1 letters, iᵐ G₁⋯G_L₋₁ (−G₀)=σJ. Left multiplication by the inverse unitary and replacing G₀ by A cost at most |λ|e. This proves the stated inequality.
