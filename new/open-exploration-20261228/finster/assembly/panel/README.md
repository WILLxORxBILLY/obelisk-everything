# 100 · One panel controls every supported price

[Stationarity, 72](../../consistency/charge/README.md) · [Determinant exclusion, 63](../../bridge/adj/README.md) · [Flag cells and polynomial estimate, 83](../../survivors/adaptive/README.md) · [Spectral mark, 94](../../population/scalar/README.md) · [Joint dual, 97](../dual/README.md) · [Exact rounding, 99](../global/README.md)

**Uniform conclusion.** For every unrestricted compact minimizer there is a finite panel of its own members whose rows determine *all* pair prices on its support up to an explicit, uniformly small error. The same panel works for every conditioning of either slot and for atomic or diffuse populations. The compression of 99 can preserve every panel row exactly and reach the exponent of 83. At the common support budgets below the guaranteed excess is over 17 times smaller than that particular estimate of 83. The sizes guaranteed here remain enormous.

## 1. A sharp selection lemma

Let a compact collection of real Hilbert vectors have the following property for some integers $m>r\ge1$. For every list of m vectors the sum of the smallest $m-r$ eigenvalues of their Gram matrix is at most $m b$, $b\ge0$. There is a panel of at most $m-1$ members with orthogonal projection P onto their span such that
$$
 \sup_v\|(1-P)v\|^2\le R,\qquad R=b\left(\frac{m}{m-r}\right)^2. \tag{1}
$$
In particular the Gram kernel and its panel projection differ by a PSD kernel with entries bounded absolutely by R.

If dimension is below m take a basis. Otherwise maximize the Gram determinant of $m-1$ vectors by compactness. Append any member of positive squared residual x. The resulting Gram G is positive definite and its determinant equals x times the maximal determinant. Every principal cofactor is bounded by that maximum. Consequently
$$
 \frac m x\ \ge\ \operatorname{tr}G^{-1}\ \ge\
 \sum_{i=1}^{m-r}\lambda_i^{-1}\ \ge\ \frac{(m-r)^2}{m b}
$$
for increasing eigenvalues, by Cauchy. For $b=0$ the higher dimension case is impossible. This proves the claim. With a prescribed initial span one can apply the same lemma to its residuals since subtracting a projection decreases every Gram matrix in PSD order.

**Sharpness for the list hypothesis.** It suffices for the proof to assume the tail bound on m *distinct* members. Take $m$ a power of two, $0<r<m$, and P the projection onto r columns of the normalized Walsh matrix of order m. Use exactly m vectors with Gram
$$ G=T P+I-P,\qquad T>1 . $$
Every diagonal of P is $r/m$. Here $b=(m-r)/m$ and deleting any one member leaves squared residual $1/(G^{-1})_{ii}=m/(m-r+r/T)$, approaching (1). Fewer retained members cannot improve it. Even lists with repetitions obey the same tail bound. Project their repeated Gram vectors onto the common r-dimensional component of size T and bound the remaining trace by $m-r$ from the constant diagonal. This is sharpness for general Gram data, without an assertion of Finster realizability.

## 2. A uniform trace estimate for actual minimizing supports

Use the exact compact conventions of 72. With compact minimum $c\le0$, $K-c$ is PSD on the support by 97, with continuous feature v and mean zero. Write $h\ge16$ for an integer scale, and set
$$
 B=1818\cdot10^{120}h^{54},\quad M=9000 h^{70},\quad U=180\cdot10^{60}h^{70},
 \quad J=19380,\quad r=B+M+JU .
$$
For **every finite list** of n supported points we prove the tail bound at r with
$$ b=423000 h^{-12}. \tag{2} $$
For $n\le r$ interpret the tail as zero.

First check that the cells of 83 apply even if the minimum is zero and the support infinite. At positive traces the shape law of 72 has price at most $.94$ and every supported shape has row at most $.94$ by stationarity. Thus 63 gives $\sqrt{\det z}\le157(\tau z)^2$. This extends to every support point by continuity since zero traces have zero mass by 72. Four absolute eigenvalues within a width of $1/20$ would all exceed or equal $19/20$, with two signs each, $0\le\tau z\le1/40$, contradicting the inequality. This is precisely the spectral break used in 83 §1.

Apply 83 §§2–4 to the finite list. At a regular flag the number of **linearly independent features** incident to it is at most 101. Indeed, restrict to independent vectors. Their Gram $K-c$ is positive definite, so K is strictly positive on nonzero zero-sum vectors there. The real-product positive index argument of 83 applies unchanged. Integrating on an independent sublist of all regular features bounds their span by B. This step does not bound the number of regular atoms of the original law. Multiple cells number at most M, and within each $(K(z,z)+K(w,w))/2-K(z,w)\le40000 h^{-12}$. The isolated cells number at most U. In each there is a polynomial in the two matrices of total degree at most eleven with entrywise error at most $3000 h^{-12}$ for K, including repeated and nonreal product roots. We use the explicit estimates of 83 here, with its padding convention for singular spectra.

Let G be the $n\times n$ feature Gram on the list. Use an orthogonal projector Q **on the n list coordinates**, block diagonal on these groups.

* For the regular block project onto the range of its principal Gram. Its residual trace is zero.
* On each multiple cell project onto constants. Its residual trace divided by cell size is the mean of the preceding two-point difference, at most $40000 h^{-12}$.
* On each isolated cell of size a project onto evaluations of all monomials through degree five. This rank is at most J by the fixed norm relation in 83 §5. With $Q_i$ this local projector, the approximating polynomial matrix F, adjusted by the constant $-c$, has $(I-Q_i)F(I-Q_i)=0$. Each monomial has degree at most five in at least one slot. Write $E=G_{ii}-F$ on this block, where ii denotes the entire principal block. Then
$$
 \operatorname{tr}((I-Q_i)G_{ii})=\operatorname{tr} E-\operatorname{tr}(Q_i E)
 \le (1+\sqrt J)\,a\,3000h^{-12} \le a b .
$$
Here $\|Q_i\|_F\le\sqrt J$ and $\|E\|_F\le a\,3000h^{-12}$. In particular there is no claim that F is PSD.

Summing gives $\operatorname{tr}((I-Q)G)\le n b$ with $\operatorname{rank}Q\le r$. By diagonalizing G, a projection of rank at most r captures at most its r largest eigenvalues in trace, proving (2). Cross cells need no smoothness at all. **Positivity of the full common Gram** is what lets a trace estimate using only diagonal blocks control the whole kernel.

## 3. One shared set of probes

Fix $m>r$ and include a prescribed maximal spectral mark y as in 94 when the law is an offending minimum. Apply (1) after projecting out y. The mark and at most $m-1$ further supported probes suffice. With A and w the anchor Gram and price columns of 99,
$$
 K(z,z')=c+w(z)^\top A^+w(z')+F(z,z'),\qquad
 F\succeq0,\quad 0\le F(z,z)\le R \tag{3}
$$
on the entire original support. This uses a pseudoinverse also when the mark is redundant. For **any** two supported conditional probabilities the error of the projected price is at most R by Cauchy and integration. For every partition in 97, simultaneously,
$$
 0\le d_i\le p_i^2 R,\qquad |H_{ij}|\le p_i p_j R,\qquad H\mathbf1=0.
$$
Thus each proposed floor must be achievable within this shared error budget as well as pass the full distance dual. The panel depends on the minimizing support. It is not an oracle for points outside it.

Preserve all panel rows and the residual length by 99. Let $d=m+2$ and add one to d per extra scalar statistic to be preserved. There is a probability q on at most $N=k+d+s$ original points with
$$
 0\le E=I(q)-c\le \frac{1+d/(s+1)}{k}R,\qquad
 \sup_{z\in\operatorname{supp}\nu}|K(z,q)-c|^2\le R E. \tag{4}
$$
Indeed the rounded mean is orthogonal to the panel, with squared norm E. Pair it with the residual of each z. For the dual discrepancy of 99 (4), the last term improves to $\sqrt{R V E}$ since the residual feature of the centered signed measure has norm at most $\sqrt R\sum p_i|\theta_i-\bar\theta|\le\sqrt{R V}$. This conclusion is simultaneous over partitions of q. No additional samplings are used.

In the finite necessity system of 99 include at most m marks and require (3) on all listed points and (4) there. Repeated marks are allowed. The finite-order emptiness converse of 99 still holds for fixed h and increasing k. In particular any actual listed q with negative I already gives a physical saving. Unlisted points need never be declared to obey (3) in the finite test.

For $m=2r,k=4r,s=2r$ and no extra statistics, $N=8r+2$, $R=4b$ and $1+d/(s+1)\le9/4$. Hence
$$
 E\le \frac{951750}{r h^{12}},\qquad
 |K(z,q)-c|\le 3b/\sqrt r.
$$
The second inequality uses $E\le(9/4)b/r$. At this N the bound in 83 (1) is $6000J/((7r+2)h^{12})$, over 17 times the new budget for $r\ge100$. This compares the displayed estimates at the **same number of priced atoms**. We also keep up to $2r$ probes, possibly unpriced. Asymptotically the excess is $O(N^{-41/35})$ and the simultaneous row error $O(N^{-47/70})$ since $r=\Theta(h^{70})$. Any fixed additional number of prescribed marks can be included before applying (1), paying their rank in d. There is no algorithm here for obtaining a maximizing panel from a hidden source without access.

[Exact ledger](scale.csv) · [Generator](check.py) · [Second reader](replay.py) · [Lean arithmetic](Panel.lean) · [Checks](check.log) · [Replay](replay.log) · [Axioms](lean.log). The analytic inputs are written proofs. Neither sign of the unrestricted crossing has been certified.
