# Six modes: global fermionic magic optimum and the equality orbit

Private mathematical note for Will · 19 December 2026. This joins the live `em-p5-fermionic-mre-bound` certificate to a short normal-form argument. The orbit argument is a written proof, not a Lean replay. No priority claim is made.

**Proposition.** For a normalized pure state of six complex fermionic modes (twelve Majoranas) of either fixed parity, with the balanced self-convolution in `ExactFiniteNOptima.lean:350–374`,

$$\min \nu_2=23/128,\qquad \max M_2=\ln(128/23).$$

In the even sector the optimizers form a single $\mathrm{Spin}(12)$ orbit up to phase, represented by $(|0^6\rangle+|1^6\rangle)/\sqrt2$. The odd orbit is its image under one Majorana. This concerns fixed parity, not superpositions of the two sectors.

## 1. Invariance with the actual sign convention

Write $P$ for parity. Vectorizing the two-copy amplitude matrix in the source, the beam splitter is

$$B=\exp[(\pi/8)\sum_{j=1}^{12}\gamma_j P\otimes\gamma_j].$$

Indeed the summands square to $-I$ and commute in pairs by the CAR. The source's transpose on the right is exactly the second ket action. The objective is the purity of the first marginal after applying $B$ to $\psi\otimes\psi$.

For a spin rotation $U$, $U P U^*=P$ and the Majoranas transform by the same real orthogonal matrix on both copies. Orthogonality cancels the two matrices in the sum, so $B$ commutes with $U\otimes U$. The reduced state changes by a unitary conjugation. For $U=\gamma_1$, parity changes sign, hence $B$ is replaced by $B^{-1}$. But $B^{-1}=(P\otimes I)B(P\otimes I)$, and the input has fixed parity. This again leaves the reduced purity unchanged and interchanges the two parities. It suffices to treat even states.

## 2. Why five terms cover all states, including nongeneric ones

Identify even Fock space with $\Lambda^{\rm even}\mathbb C^6$. Choose a spin rotation maximizing the modulus of the vacuum coefficient; the group is compact. This maximum is nonzero: products of an even number of distinct mode flips are spin rotations and send the vacuum to each even coordinate vector up to phase. Make the maximizing vacuum coefficient $a_0>0$ by a global phase.

For each $i<j$ let $A=c_i^\dagger c_j^\dagger$. The two anti-Hermitian quadratics $A-A^*$ and $i(A+A^*)$ are spin Lie algebra elements. Differentiating the squared vacuum overlap along their one-parameter subgroups at the maximum sets both the real and the imaginary part of the $ij$ two-particle coefficient to zero. No second-order sufficiency is needed. The rotated state is therefore

$$a_0\,1+\omega_4+b\,e_{123456}.$$

Number-preserving $U(6)$ changes of basis are spin rotations up to a global phase. Under the anti-linear Hodge identification $\Lambda^4\mathbb C^6\simeq\Lambda^2\mathbb C^6$, the transformed two-form sees the ordinary unitary action up to a determinant phase. The unitary skew normal form (Youla decomposition) makes this two-form a sum on the three disjoint pairs $12,34,56$. Equivalently the four-form is supported on just the complements of those pairs. To see the decomposition directly, maximize the modulus of a skew bilinear form on an orthonormal pair. Holding either vector fixed and varying the other toward any perpendicular unit vector, with arbitrary phase, makes both cross blocks vanish at the maximum. Remove that pair and iterate; if the maximum vanishes the remaining form is zero.

Use diagonal mode rephasings with pair phase sums $u,v,w$. The phases acquired by the three four-body coefficients are $v+w,u+w,u+v$. The linear system has determinant $2$ and can be solved over real phase lifts to make all three coefficients nonnegative (choose any desired phase for a zero entry). The six-particle phase is free. Thus the source's `fiveTermState`, lines 4161–4175, meets every even orbit:

$$a_0|000000\rangle+a_1|001111\rangle+a_2|110011\rangle+a_3|111100\rangle+a_4e^{i\phi}|111111\rangle,\qquad a_j\ge0,\quad\sum_j a_j^2=1.$$

## 3. Exact certificate, checked directly

`check_n12.py` uses only Python standard-library rational arithmetic. It reconstructs the full Laurent polynomial in $a_0,\ldots,a_4,z=e^{i\phi}$ from the six single-mode beam-splitter rotations (`ExactFiniteNOptima.lean:504–512`, cf. `convMat_univ_entry` at 859). It does not import the existing polynomial or the original optimizer. All five input words have even parity and even pairwise Hamming distance, so the denominators from all unequal-bit steps combine to integer powers of two. The checker forms the reduced density matrix and sums the squared moduli of its entries.

The resulting 78 monomials have only phase exponents $0,\pm2$. Conjugate coefficients match, and all coefficients with nonzero phase exponent are positive. Since the amplitudes are nonnegative, $\phi=\pi/2$ minimizes the expression. For that phase the checker verifies **coefficient by coefficient**

$$128\nu_2(a,\pi/2)-23(\sum_i a_i^2)^4=\sum_{j=0}^7 b_j(a)^T R_j b_j(a).$$

Here $b_j,R_j$ are from the existing file `n12_exact_sos_cert.json`, SHA-256 `3d9849a6f6fd320c04d350d9d5648cd279564c71855620303d04d166da15a1f5`. All eight symmetric blocks have strictly positive rational elimination pivots, 60 in total. The identity and positive definiteness give the global lower bound. The balanced cat attains it. This is an independent check of the finite polynomial step; the source also contains `nu2_fiveTermState_ge` at line 5631.

## 4. Equality and the two listed witnesses

Equality forces every basis vector in the Gram sum to vanish. The first block alone contains the entries

$$a_i^2a_4^2\ (i=1,2,3),\quad a_0^2a_4^2-a_4^4,\quad a_1^4-a_3^4,\quad a_2^4-a_3^4,\quad a_0^4-a_3^4-a_4^4.$$

If $a_4>0$, then $a_1=a_2=a_3=0$ and $a_0=a_4=1/\sqrt2$; a mode phase removes $\phi$. If $a_4=0$, then $a_0=a_1=a_2=a_3=1/2$. This is the source's `code624State`. In either case the phase-dependent monomials vanish, and direct substitution gives $23/128$.

On each pair of modes encode $|0\rangle_L=|00\rangle$ and $|1\rangle_L=|11\rangle$. Pair creation plus annihilation and the shifted total number generate logical $X$ and $Z$ on this subspace. Thus $iH=i(X+Z)/\sqrt2$ is implemented there by a quadratic rotation. Three such pair rotations take the logical GHZ state to the equal superposition of the four even-weight three-bit strings, up to a global phase. In physical coordinates those are exactly the four words in `code624State`. Hence the two witnesses are **one orbit**, not two extremal species. The parity-flip argument in §1 completes the classification.

## Reproduction on the Mini

```sh
python3.12 -I -B ~/Downloads/Obelisk-Von-19Dec/check_n12.py \
  ~/Developer/obelisk-v6-wt/em-p5-fermionic-mre-bound/n12_exact_sos_cert.json
```

The original draft `FINDING_DRAFT.md:136` still lists the global $N=12$ question as open. No change has been made there. The obstruction to simply repeating this proof at seven modes is specific: the four-particle form is dual to a three-form, and there is also a six-particle component dual to a vector. One needs a simultaneous reduction or a bound not requiring one.
