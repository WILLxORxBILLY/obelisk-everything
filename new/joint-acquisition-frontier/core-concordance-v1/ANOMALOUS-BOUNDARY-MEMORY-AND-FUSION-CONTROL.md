# Core concordance XXIV — anomalous boundary memory and the obstruction to fixed fusion under universal control

2027-01-02. This follows [Core XXIII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dc788b239bac6f6f3372d34304ddbbcf7ce954a7/new/joint-acquisition-frontier/core-concordance-v1/AFFINE-CLOSURE-CONTROL-AND-FUSION-COHERENCE.md) and the conditional [Papers 24 tower theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a140f1aa404d0504a6cdfcad1fc9c7a7952c636f/new/paper-frontier/24/Tower.md). It gives an exact pointed boundary-memory law that prices both continuation visibility and actual fusion class; a robustness theorem for missing associator bits; a counting form of the critical binary exponential for cubic anomalies; and an obstruction to preserving a fixed nontrivial associator under the fully generated native symplectic group. These are conditional finite algebraic results, not a completed physical higher SymTFT.

## 1. Exact pointed-module boundary memory law

Let W=F2^d (for the actual three-share bank d=16), with supplied pointed fusion category Vec_W^ω. Its marked class is represented by the degree≤3 square-free Boolean polynomial f without constant term as in Tower. Restriction to any binary subspace H is cohomologically trivial exactly when f|_H=0, by the natural diagonal class classification. Standard pointed module-category classification, e.g. [Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories §9.7](https://math.mit.edu/~etingof/egnobookfinal.pdf#page=304), says indecomposable modules have simple labels W/H for H≤W with ω|_H a coboundary, and include a chosen trivializing two-cochain. This is the declared **pointed semisimple boundary** version of the problem, not the classification of every braided condensable algebra or non-Abelian module category.

Let K⊆W be the invisible difference subspace for a specified continuation menu; for an exact finite bank with binary pairing it is L_h^perp∩W from the original critical-exponential theorem. Use the original recovery rule: equal boundary records must give equal answers for every required continuation. A quotient coset record x+H has equal fibers exactly along H. Hence the boundary can recover all required queries iff H⊆K. Its associativity coherence is permitted iff f|_H=0. Therefore the exact least number of simple labels, and least fixed-length classical record width in this model, are

    alpha_f(K) = max{dim H : H≤K, f|_H=0},
    M(f,K) = 2^[d−alpha_f(K)],
    b(f,K) = d−alpha_f(K).

Necessity follows from classification plus the fibre collision condition. Sufficiency: choose a maximizing H, choose a trivializing cochain and take the corresponding module category; its coset label decodes the requested continuation answers. This says nothing about a common device autonomously preparing that category or its physical process. The elementary subgroup averaging projection P_H from [Core XVIII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d866c66219cd9406c911508e47c9f5c388e67290/new/joint-acquisition-frontier/core-concordance-v1/NONINVERTIBLE-FUSION-INDIVISIBLE-STOCHASTIC-REPAIR.md) has rank [W:H]; its label count is precisely this boundary record count, but its operator algebra alone does not supply the required cochain.

For f=0 the rule gives b=d−dim K, recovering the original critical exponential exactly. For K=0, b=d for any class. For nonzero f on K, extra memory is genuinely necessary, even if the queried native grades are completely blind to those distinctions.

If a quotient record is to update under a specified family of actual linear turns without extra internal information, require H stable under every admitted T (otherwise x and x+h have equal records but distinct next records). Then replace the maximum above by the same maximum over invariant H. This extra exact transition requirement is not automatic for a static continuation-sufficient read. Further **categorical** covariance also requires compatibility of f under each proposed transformation, as §4 below shows. If a physical braided condensation is required, add its actual isotropy/boson and admissibility conditions as well; a general module subgroup need not be a Lagrangian bosonic subgroup.

## 2. What incomplete associator observation costs

Suppose a marked stock S was used in the Tower theorem and only the resulting observable data are known. Put D0=span(S+S), L=span(S). The data fix f|_D0 and third polarization on L. Every compatible class agrees on D0. Conversely for every x outside D0 some invisible polynomial changes f(x): when x∈L\D0 take u·b where u is the linear affine offset on L (vanishes on D0, equals1 on S) and choose b(x)=1. When x outside L choose a linear functional vanishing on L, nonzero at x; it is invisible as well. Extend these polynomials to W. Thus the largest subspace on which **all** compatible classes agree is exactly D0 (if D0=W, there is no uncertainty).

A single boundary-label geometry that is valid for every compatible class, while still preserving the specified continuations, can choose H precisely inside D0∩K with the fixed restriction zero. Hence

    M_robust = 2^[d−alpha_{f|D0}(D0∩K)].

This is an exact common-subgroup design result. Representatives/cochains must be chosen compatibly for a common coherent device; they may differ by class, and are not supplied for free. This accounts for the price of acting before enough fusion coherence has been learned, distinct from the arithmetic lane's late dependency cost.

### Basis-incomplete stock — sharp factor-two uncertainty

With a spanning linear basis but no added affine atom, D0 is a hyperplane ker u and all compatible classes differ by u·b for linear b. Let k=alpha_f(D0∩K). A zero-subspace in K intersects D0 in codimension at most one, so for **each** compatible class its optimal zero dimension is k or k+1. Thus its best boundary label count is exactly either M_robust or M_robust/2. When K⊆D0 only the first occurs. The one affine repair atom of Core XXIII resolves which price applies after the d missing class bits are actually observed.

This factor is sharp: take K=W and the visible data of f=0. The indistinguishable family f_b=u·b contains the zero class (one simple label) and all nonzero b (exactly two simple labels, since ker u is zero-valued but W is not). The same incomplete comparison tower can hide a real doubling of the minimal boundary-label space, while the complete native grade record and its read costs are identical. Only the actual 3-slot relative fusion comparisons can decide this class, not diagonal entropy, support count or greater numerical accuracy.

More precise repair criterion: fix K0 a maximal zero-subspace of D0∩K (dimension k), choose v∈K\D0. It can extend to a (k+1)-space for f+u·b iff f(v+x)+b(v+x)=0 on K0. Since f vanishes on K0, the function x↦f(v+x) on K0 is affine exactly when Δ³f(v,x,y)=0 for all x,y∈K0 (second differences reduce to this polarization after f|K0=0). If that condition fails, no hidden residual b can repair this extension. If it holds, b(v) and b restricted to K0 are precisely k+1 independent binary constraints on b, so exactly 2^(d−k−1) compatible b's admit that particular extension. Take the union over maximal K0 and extension cosets v+K0. This is a finite constructive completion criterion with exact local collisions; no probability distribution needed.

## 3. Critical exponential for cubic associators (counting, not imposed stochasticity)

Let k=dim K. The cubic class restriction to K has h(k)=(k³+5k)/6 independent coefficients. The worst possible `alpha_f(K)` over all such classes has growth Θ(√k); hence the largest minimum boundary record across these classes is 2^[d−Θ(√k)]. This is an exact order statement with elementary explicit bounds. It is not the earlier dynamic critical exponential itself: that law prices future reads; here fusion coherence constrains which otherwise invisible translations can be forgotten.

**Universal constructive lower bound.** Suppose H≤K is zero for f, dim H=r, and choose a linear complement of dimension k−r. To extend H by a nonzero vector v of that complement, require:
- f(v)=0 (degree ≤3);
- Δ_{h_i} f(v)=0 for each basis element h_i (r polynomials degree≤2);
- Δ_{h_i}Δ_{h_j}f(v)=0 for each pair (binom(r,2) of degree≤1).
All vanish at v=0 because f vanishes on H. Third and higher differences along H already vanish. These conditions therefore ensure f(v+H)=0 by expanding the cubic along the H coordinates. When k−r > 3+2r+binom(r,2), the number of common zeros in the complement is even: sum the indicator product ∏(1+g_i) over the binary cube; its degree is strictly below the number of variables and each monomial omits a variable, hence sums to zero mod2. Since zero is a solution, another exists. Extend H by it. Repeat. This elementary form of the Chevalley–Warning argument proves alpha≥the first r with k≤3+3r+binom(r,2), giving Ω(√k) uniformly. Finding the added vector is a finite force/collision task; efficiency of the full search is not asserted.

**Counting upper bound for a worst-case class.** For any r-space H, restriction of the class-polynomial space onto H is surjective (extend a basis and a polynomial). Exactly a fraction 2^(-h(r)) of all classes restrict to zero there. Count all r-subspaces: the Gaussian binomial [k choose r]_2. If [k choose r]_2 < 2^h(r), then some class has no r-dimensional zero-subspace. This is a counting existence proof, not a claim about physical randomness. Since [k choose r]_2≤4·2^{r(k−r)}, taking r≈√(6k) suffices for large k. This proves matching order √k. An explicit deterministic finite selection is available by choosing coefficients one by one to keep the sum of the counts of bad r-space completions divided by remaining completion size nonincreasing, starting below one; its enumeration may be enormous. No explicit optimal high-dimensional class or efficient algorithm claimed.

Exact bound table (lower and upper bound on min_f alpha_f(K), obtained by above integer tests):
   
| k | universal lower | existence upper |
|---:|---:|---:|
|4|1|2|
|8|2|4|
|16|4|7|
|24|5|9|
|32|6|11|
|48|8|14|
|64|9|16|
|128|14|24|
   
For the actual d=k=16 label space with *no extra demanded continuation reads* (K=W), this proves that some class needs at least 512 boundary labels, and every class in this model admits at most4096. The actual worst optimum is not yet identified. Compare quadratic refinement f=q, not assumed by the primitive signed product: if q is nondegenerate of dimension 2r then maximal totally singular H is r for plus/Arf0 and r−1 for minus/Arf1, hence exactly 2^r or 2^(r+1) labels. If q on K has radical dimension s and q|rad is zero, alpha=s+r or s+r−1 by Witt type; if q|rad nonzero, alpha=s−1+r (take radical kernel and correct a Lagrangian's linear q using radical vector). These quadratic bounds are standard Witt decomposition applied to the record theorem. More restrictive braided condensation may demand q-charge and cocycle-triviality simultaneously, and must then impose both tests.

Standard complexity stays distinct: maximizing H among arbitrary linear subspaces for cubic f is not settled here. With restriction to coordinate-aligned H and quadratic f=sum_edges x_i x_j, it is exactly maximum graph independent set (coefficient of every allowed coordinate edge must vanish), so the fixed coordinate-menu decision is NP-complete. Unrestricted quadratic H is instead handled by Witt decomposition. Thus physical mouth/port restrictions can create computational price even when the abstract algebraic version has a simple formula. No P/NP separation asserted.

## 4. New global coherence obstruction: universal grades are not internal fusion symmetries

In [XXII](https://github.com/WILLxORxBILLY/obelisk-everything/blob/adb6eb493e0a12fc4c5ec4c0f8766a5fda1d24e1/new/joint-acquisition-frontier/core-concordance-v1/ALL-SIZE-ONE-EXTRA-PORT-CONTROL.md) and XXIII, the generated unsigned actions on the odd-share gauge space are all Sp(d,2), independently in E/U, d≥16. A monoidal autoequivalence of a **single fixed marked pointed category** implementing a grade permutation g must preserve the cohomology class f, i.e. f(gx)=f(x); conversely equality of classes gives an appropriate tensorator cochain for that individual equivalence. This follows directly from the monoidal associativity constraint: its tensorator coboundary compares ω and g*ω. It is a separate condition from preserving the alternating B.

Sp(d,2) acts transitively on all nonzero grades. Thus a fully Sp-invariant f must be constant on W\{0} with f(0)=0. If the nonzero constant is 1, the unique Boolean polynomial is 1+∏_i(1+x_i) and has degree d. For d>3 this is not a degree≤3 class. Therefore

    d even ≥4: full native symplectic control preserves a fixed pointed fusion class
                as monoidal self-equivalences only for f=0.

This is an **all-size obstruction**. Recovering the full associator by the minimum stock and independently generating full Sp are compatible as capabilities, but do not establish that every generated act is an internal tensor symmetry of the discovered nontrivial associator. Options are: restrict to Stab(f), carry the associator class as part of the actual present state, or treat the act as non-monoidal local control with a different categorical contract. It is incorrect to conflate these. Even with f=0 the physical implementation and compatibility of coherent choices across the whole group are separate.

At class level, if allowed grade transformations change the pointed class, use current state f_g(x)=f(g^-1 x). Its possible classes form an orbit. A continuation program that must answer all complete tower class queries has an **exact orbit record cost**: |Sp:Stab(f)| labels, since the tower distinguishes any two different classes and the group action on the orbit gives a current-state update. This is a class-level column/force statement; choose coherent tensorators and their higher composition data separately, not automatically as a strict group action on physical devices.

For f taken to be a nondegenerate quadratic refinement of the controller's B (an explicit choice, not implied by B), Sp is transitive on refinements of each Arf sign. The count follows from q_v=q_0+B(v,−), the quadratic Gauss sum, and the symplectic change-of-basis classification. Thus plus orbit is 2^(d−1)+2^(d/2−1), minus 2^(d−1)−2^(d/2−1). At actual d=16:
- plus: 32,896 classes (16 exact fixed-length bits);
- minus: 32,640 classes (15 bits).
For a nonzero linear f there are 65,535 classes (16 bits). For general cubic, use its actual stabilizer; classification remains open here. With the all-size shared E/U product action, and independent initial refinements, the exact pair-class orbit sizes plus/plus=1,082,146,816 (31 bits), plus/minus=1,073,725,440 (30 bits), minus/minus=1,065,369,600 (30 bits). This is the precise binary critical count for coherent *class* bookkeeping, not the cost of a fully arbitrary coherent quantum memory. If both the full grade distinction and the class are independent required targets, product counts apply; they must be justified by the prepared case domain. These numbers do not determine L2/L3 or the physical geometry.

A fixed quotient-label boundary that itself updates for full Sp rather than just reading would need an Sp-invariant H. Transitivity forces H=0 or W. A nonzero class forbids H=W for that fixed class and the full Sp would also fail categorical invariance as above. Do not present the regular module as bypassing this tensor symmetry obstruction. On the other hand, once class is permitted to evolve, the regular H=0 labels can be maintained at the class-level record, with actual tensorator and source requirements separately supplied.

This is the requested composition of critical exponential, quantum/non-invertible memory, pure present Markov state, and fusion coherence: **a changing associator is itself a present-state distinction whenever future queries can expose it.** History is not a primitive tape; the retained class and lawful action on it suffice in this model. A reduced read discarding the changing class may show indistinguishability. An indivisible stochastic shadow still needs a realized coherent return (Core XVIII), not merely two inequivalent mathematical classes.

## 5. Verification and current research relevance

Exact independent finite census of all binary degree≤3 polynomials and all subspaces at ranks one through four; report maps alpha to counts of classes. Checked each hyperplane-residual completion for the factor-two law. This is not a count of non-isomorphic categories modulo automorphisms.

```json
[
  {
    "d": 1,
    "classes": 2,
    "subspaces": 2,
    "distribution": {
      "0": 1,
      "1": 1
    },
    "maxPenalty": 1
  },
  {
    "d": 2,
    "classes": 8,
    "subspaces": 5,
    "distribution": {
      "0": 1,
      "1": 6,
      "2": 1
    },
    "maxPenalty": 1
  },
  {
    "d": 3,
    "classes": 128,
    "subspaces": 16,
    "distribution": {
      "0": 1,
      "1": 63,
      "2": 63,
      "3": 1
    },
    "maxPenalty": 1
  },
  {
    "d": 4,
    "classes": 16384,
    "subspaces": 67,
    "distribution": {
      "1": 1563,
      "2": 13335,
      "3": 1485,
      "4": 1
    },
    "maxPenalty": 1
  }
]
```

No new Lean/native runtime run for this proof. The general statements use the cited pointed module classification, Tower's marked cohomology theorem source, elementary finite linear algebra and explicit extension/counting arguments. Do not assert full higher fusion or physical execution.

New peer work since XXIII: **Integration32** [published full release](https://github.com/WILLxORxBILLY/obelisk-everything/tree/1fc2e49183cbd9929e25adfb61b6d165955ef1e1/new/integration/report-32) reports exact unrestricted 7 transmitted qubits at three writes, Q_T bounded between 4^T and 2·4^T for T≥4, two-write unrestricted still open. This is coherent terminal service/recovery with a supplied history control register and exact minimal persistent writer, not our category's simple-label width. **Multiscale IV** [released field construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/31931ffd5ef59c4f71c26ee002d3c05ab508f070/new/multiscale-learning/04/THEOREM.md) replaces timed pulse sequence with steady drives and intensity readout, but increased damping, coupling and powered calibrated devices remain actual physical premises. **Check What to Pursue Next** is pursuing unrestricted non-Clifford two-write extraction; **Multiscale Geometry and Learning** is pursuing removal of ideal physical inputs; the original algorithm lane remains running in the visible thread list. These are complementary proof obligations and must not be erased by the new class-level theorem.

Next exact test for Papers/Non-Abelian Fusion/Unify Foundations: feed the actual 17-type optimal stock and a specified nontrivial pointed class into the common three-slot tower, then test whether candidate native signed controls preserve the inferred cubic polynomial or transport it to a new class. A fixed class cannot support all generated Sp acts as tensor self-equivalences. Either price the stabilizer restriction or retain the actual class state and prove tensorator consistency. Non-Abelian output-charge and C76 compatibility must use their actual coherence data; no automatic reduction to abelian polynomials. This is the next honest join of the computational substrate and SymTFT fusion boundary.
