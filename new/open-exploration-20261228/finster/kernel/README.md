# An exact kernel audit and a short proof on the full word orbit

> **Subsequent result.** The global comparison assumed or left open below has been [certified and replayed](../residual/README.md). This report preserves the argument at its original stage.

[check.py](check.py) reads just the [pinned JSON][json]. It derives polynomial Gram matrices using the 16 tensor products of Pauli matrices, checks signs by integer characteristic polynomials, and checks contact with exact first derivatives. It imports no originating checker. Run with Python 3 and python-flint, using `python3 check.py` in this directory with the source commit available, or `python3 check.py /path/to/kernel_all.json`. The SHA-256 must match. See [audit.log](audit.log).

The results separate two questions in [ELEVEN][eleven].

* For **all normalized admissible points**, the kernel has an exact positive lower certificate with a quantitative remainder. Applying it to the actual action still requires the global upper comparison of the kernel to the pair cost.
* For **all orientations of points with the word eigenvalues**, both terms S and T individually have sharp minima at the ten words. Below is a short rational proof independent of the large kernel and of the cell tests. It gives the whole multiplier range in that class. It also handles equality in the first result once the non-strict global comparison is established.

## A short independent inequality on the word orbit

Use trace 4 units for the operators. The orbit consists of
\(I+\sqrt2\,\Gamma\) with \(\Gamma\) a Hermitian involution of trace zero. Write \(s,t\) for the pair contributions to \(256S,256T\). Let \(X=\Gamma/2, Y=\Delta/2\) for two such points, \(p_k=\operatorname{tr}((XY)^k)\), and \(h_k=\operatorname{tr}(\operatorname{Sym}^k(XY))\).

The following rational polynomial works throughout this orbit.
\[
 H=6+\tfrac{71}{4}p_1+32h_2+20h_3,
 \qquad h_2=(p_1^2+p_2)/2,\quad h_3=(p_1^3+3p_1p_2+2p_3)/6.
\]
The double integral of \(H\) against any probability is at least \(34/5\). Indeed \(h_k\) is the Hilbert–Schmidt Gram kernel of the Hermitian operators \(\operatorname{Sym}^k X\), by multiplicativity. The trace of \(\operatorname{Sym}^2 X\) is \(1/2\) on a ten-dimensional space, so its identity component contributes \(1/40\) to \(h_2\). All remaining Gram integrals are nonnegative.

In a common decomposition into two planes, the two reflections on each plane have product eigenvalues \(e^{\pm i\theta_j}\). To see this, pair nonreal eigenspaces of \(\Gamma\Delta\) with their conjugates using \(\Gamma\). On each of the two real eigenspaces at \(\pm1\) the traces of both involutions vanish by the two total trace conditions, so pair opposite signs there. Put
\[
 c_j=\cos\theta_j,\quad x=1+2c_1,\quad y=1+2c_2,\quad
 u=\max(1,x),\quad v=\max(1,y).
\]
The trace-4 point product on the first plane has determinant one and trace \(2x\), and similarly for the second plane. Its eigenvalue moduli on each plane thus sum to \(2u,2v\) respectively. Directly
\[
 t=4(u+v)^2,\qquad s=4(u^2+v^2)-4-(u+v)^2,\qquad
 s-\tfrac14 t=2(u-v)^2-4.
\]
Also \(p_k=2(\cos k\theta_1+\cos k\theta_2)/4^k\). The polynomial inequality needed is
\[
 D=s+t/8-H-2(u-v)^2\ge0.
\]
Here is a finite hand certificate. On each side of 1 the expression is at most cubic in each coordinate. Parameterize each interval affinely by \([0,1]\). Its tensor Bernstein coefficients **multiplied by 18**, with rows for x and columns for y in increasing order, are listed for the low-low, low-high and high-high squares. Transpose the middle matrix for high-low.
\[
\begin{pmatrix}
0&12&36&27\\
12&28&51&36\\
36&51&68&42\\
27&36&42&0
\end{pmatrix}\quad
\begin{pmatrix}
27&90&156&180\\
36&93&148&156\\
42&88&127&114\\
0&30&48&9
\end{pmatrix}\quad
\begin{pmatrix}
0&30&48&9\\
30&68&89&48\\
48&89&108&60\\
9&48&60&0
\end{pmatrix}.
\]
Expand in \(\binom3i r^i(1-r)^{3-i}\) per coordinate, or interpolate at the four equally spaced nodes as in `word_pairs`. All basis terms are nonnegative. The only zeros are \(x=y\in\{-1,1,3\}\), including boundary cases, since every other point has a positive basis weight on some positive entry.

[Orbit.lean](Orbit.lean) proves the three polynomial identities above and their nonnegativity on rational unit squares in Lean 4.36.0 with Std (run `lean Orbit.lean`, see [axioms](lean.log)). Extension to real squares by continuity, strictness, Gram positivity and the measure argument remain paper steps.

Rearrangement now gives
\[
 t=16+\tfrac83(H-2+D),\qquad
 s=\tfrac23(H-2+D)+2(u-v)^2.
\]
Thus \(T\ge9/80\) and \(S\ge1/80\) **separately on this orbit**. Equality in either requires the pair to be identical, opposite or anticommuting almost surely, hence on the support by continuity. The [geometry proof](../geometry/README.md) gives the five-axis limit and basis equivalence. On those axes \(s=32\) on the diagonal and 0 otherwise, and \(t=144\) on the diagonal and 16 otherwise. Both minima require ten equal masses.

In fact every \(\kappa>-1/4\) has this unique optimum for \(S+\kappa T\) on the orbit, by the identities for \(s-t/4\) and \(t\). At \(-1/4\) all laws with \(u=v\) almost surely on pairs tie. Below that, \(t\le144\) with equality only at an identical pair, so a single atom wins. This statement concerns the orbit only. See the [range analysis](../range/README.md) for competitors varying spectra.

## The large certificate for arbitrary spectra

Use the [geometric coordinates](../geometry/README.md). A trace-4 point is \(NP\), with \(P=X+wI/2\), \(\operatorname{tr}X=0\), \(\operatorname{tr}X^2=1\), \(w=2/N\). A prime marks the second point. Set
\[
 a=2\xi,\quad T_3=\operatorname{tr}X^3=3ad/2,\quad
 E=X^2-I/4,\quad J=X^3-X/4-T_3 I/4.
\]
In particular the feature named E3 in [the block recipe][recipe] needs the subtraction of \(X/4\) in this realization. The fields \(A,B,C,D,E\) in the JSON multiply, in order, the Schur traces \(h_3,s_{21},e_3,h_2,e_2\) at \(PP'\). Here \(s_{21}=p_1h_2-h_3\), and \(e_k\) has the same trace formula as \(h_k\) with \(p_2\) negated for degrees two and three. The remaining fields \(F,G,R\) multiply \(\operatorname{tr}(XX'),1,\operatorname{tr}(EE')\). Each coefficient is the specified symmetric bilinear form on \(a^i d^j w^k\). Write \(K\) for their sum. The normalized pair cost \(L\) uses the four moduli of the eigenvalues of \(PP'\), as in [bulk.c][bulk]. The cost in trace-4 units is \(N^2 N'^2 L\).

**Exact computational theorem.** The following is a positive semidefinite kernel on all such points.
\[
 K-\frac{34}{5}\frac{w^2w'^2}{16}-10^{-6}q q',
 \qquad q=(w-1/\sqrt2)^2+a^2+d^2.
\]
Thus for a bounded trace-4 probability, assuming the non-strict pair comparison \(L\ge K\), the mean cost is at least
\[
 34/5+10^{-6}\left(\int N^2 q\right)^2.
\]
Truncation and average trace are treated [separately](../geometry/README.md). The scalar square term forces the word spectrum in equality even if some cells can only certify weak inequalities.

### Why the angular decomposition is valid

The only feature recipe in the checker is `maps`. Each entry means a product of a scalar weight and an inner product of two explicitly indicated linear combinations of fields. The original [coefficient checker][original] assumes this decomposition. Here are the independent tests that prove it by finite polynomial identities.

1. Work first with **unconstrained** traceless Hermitian \(X\). Restore \(h=\operatorname{tr}X^2\) wherever a term is two degrees short, including in \(E=X^2-hI/4\) and \(J=X^3-hX/4-T_3 I/4\). Use the orthonormal basis of Pauli tensors divided by two, with coordinate zero equal to \(w\), and the 15 others the real coordinates of \(X\). Products of unscaled basis elements have index given by bitwise XOR, with the phase determined by the two ordinary Pauli multiplications. Hence the trace of a word vanishes unless the last index equals the XOR of its predecessors. Enumerating the first \(2k-1\) indices gives every coefficient of \(\operatorname{tr}((PP')^k)\) exactly, including its phase. Imaginary coefficients cancel. The same multiplication gives the individual coordinates of all scalar and adjoint fields.
2. Subtract the scalar and adjoint terms in `maps` from the five Schur traces. The remainder of \(e_3\) is identically zero. The quadratic remainders of \(h_2,e_2\) are independent of \(w,w'\). Their coefficient matrices on degree-two monomials are PSD of ranks 84 and 20. They therefore define Gram features \(U,W\).
3. Extract the part of the cubic \(h_3\) remainder linear in \(w\) and constant in \(w'\). Its coefficient array gives a proposed cross term \(\langle U,V'\rangle\). For the \(UU\) matrix \(M\) and cross array \(B\), choose independent pivot columns \(I\), solve \(M_{II} C=B_I\) and check \(M_{:I} C=B\). Consequently \(C^t B_I\) is a compatible \(VV\) matrix. This constructs a **joint** feature space, essential for the mixed term. The entire joint matrix also checks PSD of rank 84.
4. Subtract the Gram of \((2wU+V)/\sqrt2\) from the cubic \(h_3\) remainder, and those of \((wU-V)/\sqrt2\) and \(\sqrt{3/2}\,wW\) from the \(s_{21}\) remainder. The resulting two arrays are independent of \(w,w'\) and PSD of ranks 300 and 265. These define the final features. Setting \(h=1\) recovers the normalized identity. Irreducibility of any representation is unnecessary.
5. For every rational symmetric matrix tested, clearing positive denominators and taking \(\det(tI+M)\) over the integers proves PSD if all coefficients are nonnegative. Indeed a negative eigenvalue would give a positive root. The multiplicity of zero gives the nullity by symmetry. Splitting monomials by XOR index is safe because the code checks every nonzero entry stays in its block.

### Why multiplying by the JSON coefficients preserves the bound

Expand each coefficient against the same maps, reduce \(T_3=3ad/2\), collect identical monomials, then subtract the baseline and stated rank-one reserve in the scalar block. The matrices now act on scalar multiples of vector features, with the ordinary Gram interpretation. In levels 0 and 20 the vector evaluating the scalar factors at \((a,d,w)=(0,0,1/\sqrt2)\) is checked to be exactly null. Deleting one coordinate nonzero there gives a complementary principal restriction. Strict positivity of that restriction suffices by translating any vector along the null line.

Each remaining matrix is \(A+\sqrt2 B\) over rational entries. For \(n=\lfloor 2^{96}\sqrt2\rfloor\), calculated by integer square root, the two matrices at \(n/2^{96},(n+1)/2^{96}\) are both positive definite by strictly positive integer polynomial coefficients after denominator clearing. Convexity gives the exact required sign. This argument uses no floating-point margin.

| Level | Size | Rank after reserve |
| --- | ---: | ---: |
| scalar | 65 | 64 |
| adjoint | 100 | 100 |
| 20 | 28 | 27 |
| 84 | 50 | 50 |
| 265 | 22 | 22 |
| 300 | 22 | 22 |

### What contact means

At the words the normalized values \(64K\) are 50, 2, 2. Hence the centered kernel vanishes **in equal-weight average**, with nonzero entries on individual pairs. Its first-order matching is verified on the three [continued contact surfaces][jets]. The checker differentiates the defining square and fourth roots exactly in each variable on one side. Symmetry gives the other three directions. The \(R\) term contributes zero on these slices since the other point has \(E'=0\). These are derivatives of the reduced expressions. They do not presume differentiability across a spectral transition.

For another exact check on the orbit, `word_pairs` verifies the improved inequality for \(D\) above also with \(H=64K\) from the JSON, using \(\operatorname{tr}(PP')=(x+y)/4\), \(e_2=(1+2xy)/32\), \(e_3=(x+y)/256\). The 58 positive Bernstein coefficients exceed \(1/36\), and six corners, counting incidences, have exact zero. This checks the angular equality set without the general near-equality machinery.

[json]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/kernel_all.json
[eleven]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/ELEVEN.md
[recipe]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/forcedcheck.py#L31-L47
[original]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/exactfull.py#L1-L75
[bulk]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/bulk.c#L1-L10
[jets]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/jets6.py#L21-L37
