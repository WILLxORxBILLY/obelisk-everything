from pathlib import Path
import re,csv,html,collections
r=list(csv.reader(open('heritage.csv',encoding='utf-8-sig')))[1:]
assert len(r)==1279
d={x[1]:x for x in r}
def src(k,label=''):
 x=d[k]
 return '['+(label or k)+']('+Path(x[6]).as_uri()+'#L'+x[7]+')'
def expand(text):
 return re.sub(r'@([a-zA-Z0-9-]+)',lambda m:src(m[1]),text)
def fmt(t):
 return html.escape(t,quote=False).replace('\\','\\\\').replace('*',r'\*').replace('_',r'\_').replace('[',r'\[').replace('`',r'\`')
def section(key):
 return [x for x in r if x[0]==key]
def entries(key):
 a=[]
 for g,i,t,v,e,c,p,l,b in section(key):
  a+=['### '+i+' · '+fmt(t),'','**'+e+'** · '+src(i,'Source, line '+l)+(' · [Companion]('+Path(b).as_uri()+')' if b else ''),'',fmt(v),'',fmt(c),'']
 return '\n'.join(a)
def write(fn,a):
 Path(fn+'.md').write_text(expand(a.strip())+'\n')
write('Acquisition',"""
# When two readings cost more than one

[All results](Results.md) · [Historical register](Heritage.md) · [Search](index.html) · [Independent calculation](gap_check.py) · [Output](gap-check.txt)

The question is how many fresh measurements a particular readout costs relative to the most informative single direction in the whole space. The most interesting finding is the separation between throwing away total power and keeping it. The two readouts have the same threshold, different departures from it and different large-scale limits. A second experiment that retains the field between taps changes what can be identified.

## What is being compared

Use the stationary calibrated Gaussian model at coupling g = 0. Normalize a finite Hermitian generator G to spectral diameter at most η. For orthonormal physical ports e and f put u = (e+f)/√2 and v = (e−f)/√2. Let T = uu†−vv†, P = T², and solve X + i[G,X] = T. In a spectral basis this divides entry Tᵢⱼ by 1+i(θᵢ−θⱼ). Let S = Tr(X²) and J = Tr(PX).

* Contrast alone has overhead Rq = 4‖X‖²op/S².
* Keeping both measurements with equal allocation gives R = 4‖X‖²op/(S²+J²).

The extra term is squared information in the common level of the two variances. Losing this term can change the optimum even when both designs use exactly the same physical ports. These are local Fisher information ratios. Converting a ratio into a finite-sample confidence guarantee needs a separate analysis. See @V3-074 and @V3-003.

## Five statements to keep together

1. **Exact range.** The worst case of both ratios over all finite dimensions is 1+η² precisely for 0 ≤ η ≤ 2√2. The proof forces the extreme eigenvalues of X on opposite sides of ±1/√(1+η²). An endpoint pair attains the bound. Above the transition three modes suffice to exceed it. @V3-091
2. **Sharp departure.** Put δ = η²−8. As δ decreases to zero through positive values, the contrast supremum exceeds 1+η² by δ²/384 + o(δ²). The full-pair excess is δ²/784 + o(δ²). The supremum allows arbitrary finite dimension at each η. This is an asymptotic expansion. @V3-082 · @Audit-082
3. **A finite comparison.** At η = 3, the baseline is 10. For the full pair the three-dimensional optimum obeys **10.001174053854020 < F₃(3) < 10.001174053854021**. The four-dimensional result gives F₄(3) = F₃(3), with equality described by extending the stationary three-mode solution by an unused eigenline, subject to the symmetries and degeneracies in the theorem. The result leaves larger dimensions at this diameter unsettled by these two certificates. @V3-060 · @V3-059
4. **Asymptotic cost.** For contrast, sup Rq divided by η² tends to (3+2√2)/4. For the full pair, R < η²+2 at every finite diameter and sup R − η² tends to 2. A single constant smaller than 2 eventually fails already in dimension three. @V3-081 · @V3-066
5. **Sign from time.** In the two-mode model A = kI + (−g+iΩ)T with exchange T and circular driving, a settled one-port reading loses the sign of g. A delayed cross-quadrature statistic after a nondestructive tap can retain it. The imaginary part of the two off-diagonal factors multiplied together is −2gΩ. Setting Ω = 0 removes this mechanism. The experiment requires continued evolution of the same field. @V3-087

## Checking the tiny excess above 10

I used the source's analytic reduction and proposed multipliers. I checked the resulting inequalities by a different exact subdivision argument and computed the lower witness with rational arithmetic. The two endpoints are only 10⁻¹⁵ apart. The polynomial check avoids relying on floating-point optimization at that scale.

**Reduction.** After changing the overall sign if needed, diagonalize X/‖X‖ as D = diag(1,−r,r−1), 0 ≤ r ≤ 1/2. Center G to norm ≤ 3/2 and choose phases so G₁₃ = iy with y ≥ 0. Set u₀ = |G₁₂|², z₀ = |G₂₃|², k = Re(G₁₂G₂₃) and let K have diagonal u₀,z₀ and off-diagonal k. Then 0 ≤ K ≤ fI with f = 9/4−y². For the upper inequality, restrict G² ≤ (9/4)I to real combinations of coordinates 1 and 3. The two imaginary entries contribute y² times the squared input length, the real diagonals contribute nonnegative squares, and the middle output contributes the form K.

Write a = 1+r, b = 2−r, c = 1−2r, p = r(1−r), ℓ = 1−p. Expanding U = D+i[G,D] gives

    E = (1−r)a²u₀ + rb²y² − c²z₀
    det U = p + E − 2abc yk = 0
    d = Tr(U²)/2 = ℓ + a²u₀ + b²y² + c²z₀
    j = Tr(DU²) = 3p + E
    R = 4d²/(4ℓ²d + j²)

Here U is proportional to a rank-two signed difference of projections, which explains the determinant constraint. Dropping j² would change the quantity under study.

**Upper endpoint.** Use the proposed upper endpoint Q and the exact decimals t and g₀ in [the calculation](gap_check.py). Apply j²/d ≥ 2tj−t²d and subtract g₀ det U. It suffices that (1+Qt²/4)d − Qℓ² − Qtj/2 − g₀ det U is negative. It is affine in K, of the form O + Tr(NK). Maximizing over all 0 ≤ K ≤ fI picks the positive eigenvalues of N. The alternatives are neither eigenvalue, both, or the largest alone. These cases reduce to positivity of −O, −O−f Tr N and the two leading principal minors of −OI−fN.

After substituting x = 2r and z = (2y/3)² these four tests are polynomials on the unit square. On each dyadic cell I rescaled about its center to coordinates in [−1,1]² and cleared denominators. A constant term greater than the sum of the absolute values of all remaining coefficients certifies positivity. I split undecided cells in four. The covers took **31, 28, 31 and 871 leaves**, respectively, with maximum depths 8, 8, 8 and 27. The code also checks that each cover accounts for unit area. The source uses Bernstein coefficients instead.

**Lower endpoint.** At energies 0, 3/2, 3 I orthogonalized the archived integer port vectors exactly and computed a Rayleigh quotient for a specified third vector. Substituting this lower bound on the norm into R yields a rational number beginning 10.001174053854020231201354. Exact rational comparisons put it inside the bracket. Compactness after centering gives the strict bound for the maximum.

**Limits.** This calculation independently checks the numerical certificate given the reduction. It leaves the four-dimensional proof to the archived analysis. The earlier @Audit-060 concerns three modes. The later @Audit-059 accepts earlier localization, stationary and boundary inputs to check the closing implication. I checked the local four-mode ZIP against that audit's SHA-256 and all 59 member CRCs. Those are file integrity checks. I did not replay its proof pipeline. Run `python3 -B gap_check.py` with SymPy and the named local ZIP to repeat my calculation.
""")
write('Priority',"""
# Which novelty claims survived comparison?

[Reader](index.html) · [Full historical tags](Candidates.md) · [Manuscripts and results](Results.md) · [Acquisition argument](Acquisition.md)

I would start with **M08, M01, D18 and V3-059–060**, then the separations in **RX14–20**. They offer an exact evaluation, a growing dimension gap, a reconstruction inequality with sharp constants, a finite optimization certificate and three demonstrably different recovery tasks. The [evidence notes](Evidence.md) identify the assumptions, closest comparisons and independent checks. The first four are my review priorities. They are not a count of original papers.

## How the December searches reconcile

The [December 10 ledger](../../obelisk-target/general-theory/NOVELTY.md) singled out 14 results. The [December 11 comparison](../prior-art-2026-12-11/Candidates.md) adds nine archived searches, then separately lists three refinements from a shared search. I checked the fourteen against the later [theory labels](../../obelisk-v6/THEORY.md).

* **Seven retained a NEW chapter label.** C22, C47, C52, C63b within C63, C65, C66 and C68. C66 depends on external inputs. C63b concerns twisted coefficients. C68 is the noisy parity result developed in M08.
* **Seven carry JOIN.** C48, C55, C64, C67, C72, C75 and C76. Describe the precise combination and compare its components separately.
* **The 19 NEW chapter tags and 143 December candidate tags** in [the larger list](Candidates.md) have different selection rules. Some refer to the same result, a subsequent refinement or a correction. For example, the first part of C49 has a specific earlier attribution. A chapter-wide tag cannot override that attribution.
* **Further corrections in the December 10 review** concern the untwisted Q₈ part of C63, C19, C30, the stabilizer portion of C16, and substantial parts of C74 and C14. The source also retracts the number of square classes as a criterion for decidability. These are historical literature judgments. The detailed statements below retain the prior comparisons made then.
* **Examples from the earlier program.** The entries for C-040 through C-095 preserve the source's known-law sections where present. In the complement acquisition result, extracting pivots and using Cholesky reconstruction are established techniques. Compare [Chen, Epperly, Tropp and Webber](https://onlinelibrary.wiley.com/doi/full/10.1002/cpa.22234). The claim to examine here concerns which physical entries can be read and the declared low-rank complement in @V3-004. Similarly, test the particular rigidity hypotheses of @S7 and the attained interface bounds of @I8 against standard observability theory. Calling the underlying row-space construction new would overstate the result.

The ranking here uses the evidence on disk and targeted comparisons. A negative search records that the reviewer found no matching result within its scope. Neither negative searches nor a checked formal statement establish priority, authorship or publication acceptance.

## Fourteen results with their nearest recorded comparisons

"""+entries('December priority review')+'\n## Nine archived results and three refinements\n\n'+entries('December archive searches')+'\n## Four later extensions and their qualifications\n\n'+entries('December extensions'))
write('Heritage',"""
# Obelisk from the first hypotheses to the v5 proofs

[Search all 10,225 records](index.html) · [151 selections](Results.md) · [December comparisons](Priority.md) · [Acquisition proof](Acquisition.md) · [All 1,279 additions](heritage.csv)

The early work contains a precise mathematical question that survives changes of vocabulary. **If two preparations look the same now, must they look the same after every allowed action?** A static measurement can lose information and still predict perfectly. The answer depends on what moves, what the observer can do and how accurately the observer must predict. These are the results I would read together.

## 1 · What the surface loses

* **Mirror and metric.** Exchanging depth D = 1−h and radius r exchanges the two triangles of the unit square. For slope k and squared metric r²+cD² the generalized exchange (r,D) ↦ (kD,r/k) preserves distance exactly when k² = c. Comparing coefficients proves it. The same choice balances the arms in the stated construction. This identifies the metric assumption behind the 45° conclusion. @P347 · @P348 · @C-085
* **Two ways of losing information.** On the triangular array, flat arrival is a cumulative sum of divergences. Taking differences recovers the divergence, so its kernel is the circulation space. The two-point average has rank n. The intersection of their kernels has dimension (n−1)(n−2)/2 and is spanned by rectangle differences. Their sum has codimension one with alternating witness (−1)ⁱ+(−1)ʲ. The overlap argument combines a hand derivation with finite checks. @C-086 · @C-087
* **The best product reconstruction.** On the positive triangular support the out-and-back pattern q* satisfies D(e∥r) = D(e∥q*) + D(q*∥r) for every positive product r in the stated class. Its margins make the log-ratio term cancel. At equal total it is the nearest product under relative entropy. The contribution to assess is the particular reconstruction on the constrained support. @C-074 · @C-081
* **Which information can grow?** In a flat slice with half surface weights and matching link rates, the specified hidden information cannot increase on positive patterns. The two-band rotational model allows an increase. The different measure and dynamics matter. @P349 · @P343 · @C-084
* **A measure can generate an apparent law.** Uniform volume gives exponential log separation with rate 1 outside, where D/r is uniform, and rate 2 inside, where r/D has density 2x. This describes sampling. A time evolution would need another premise. @V3-078

## 2 · When present observations predict the future

* **One step erases a difference.** In e′ = Φ(Ke), adding an element of ker K leaves every subsequent state unchanged. The fixed points correspond to those of y ↦ KΦ(y). For the continuous equal-pace instrument, the n arrivals and n stores form a closed state. With a common forcing path, the invisible difference decays as exp(−τt). @C-088 · @C-090
* **Rigidity of exact closure.** With differentiable cell laws fₓ and the source's richness condition, dependence of the total derivative only on Ke forces each local response to be affine in its own coordinate along every observation fiber, with common slope in a component. Perturbations in the kernel constrain the derivatives. Overlapping independent circuits force the slope to agree. One isolated circuit admits nonlinear exceptions. @S7
* **The price of unequal paces.** For positive, constant relaxation rates grouped into classes Xg and common observable forcing, exact prediction requires all class contributions K|Xg eᵍ. These close and have total dimension Σg rank(K|Xg) in addition to the visible store. Subtracting trajectories with equal outputs cancels forcing. Linear independence of the distinct exponentials then identifies each contribution. @S8
* **Exchange across an interface.** For the finite irreducible conservative law with no direct outside-to-inside jumps, retaining both side masses in a closed linear observation requires at least Dₒ+Dᵢ+3 independent readings with the source's graph depths. Allow direct jumps and the stated general lower bound becomes max(Dₒ,Dᵢ)+2. The equality criterion is a recurrence for the two derivative sequences. Paired moves give an explicit level construction. @I4 · @I8 · @I9. Keep the finite computations @I7 and @F5 separate.
* **Approximate prediction can cost much less.** Given a uniformization rate R, put P = I+Q/R. Keep h through hPᵏ evaluated on the initial state. The Poisson tail with mean Rt bounds the truncation error per unit mass for bounded h. At fixed Rt and accuracy the required k is independent of grid size. This qualification matters if R grows with refinement. The reverse inequality in @F2 imposes the nonoscillatory hypothesis. @F1

The original reviews distinguish standard observability and lumpability arguments from model-specific applications. See the [surface audit](SURFACE_AUDIT) and [interface and finite-accuracy audit](ACCURACY_AUDIT). The later comparison of a reversible machine, an irreversible merge and legal continuations is in D08–15 of [Results](Results.md).

## 3 · What a measurement can identify

* **Known baseline plus a low-rank deficit.** If T = ηI−D, η is known, D is positive semidefinite of rank r and the specified entries are accessible, read n diagonal entries and r pivot columns, excluding repeats. This costs n+rn−r(r+1)/2 scalar entries, or 21 for n = 8 and r = 2. Each positive pivot eliminates one rank. A positive semidefinite residual with vanishing diagonal is zero. The underlying factorization is standard. @V3-004
* **Semicircle measurements.** The mean squared contrast of half-circle cuts is (8/π²) Σ over odd n ≥ 1 of |μ̂(n)|²/n². Even nonconstant harmonics disappear. The squared contrast is rotationally invariant for every admissible input precisely when the design is uniform modulo π. For a persistent point among N = 2ᵏ equally spaced candidates, k noiseless adaptive cuts locate it, while fixed cuts require at least N/2 since each contributes only two endpoints. @V3-072 · @V3-077
* **A loop from pairwise data.** For one common nonsingular three-site Gaussian law, sign agreement identifies each correlation. Inverting the assembled matrix recovers the precision loop sign. A hidden fourth coordinate can reverse the inferred loop. Separate pair-specific laws do not supply the same conclusion. @V3-122
* **Quantum boundary access.** In the qubit ball the radial boundary is accessible for the Riemannian diffusion of the Petz metrics treated in the note. Using Euclidean volume as reference with the same inverse metric makes it an entrance boundary. The generator and reference measure are essential. @V3-113
* **Two-port acquisition.** The sharp threshold, two onset coefficients, certified three-mode bracket and four-mode equality are treated in [the separate proof note](Acquisition.md). It contains an independent arithmetic check of both ends of the bracket.

## 4 · Three v5 comparisons

1. **Fold.** On the native sealed equal-half grid, n ≥ 2, a coarse observable with zero instantaneous fold defect everywhere is constant. The general weights result assumes monotone successive slopes that are not all equal. Affine weights admit ⌊(n−1)/2⌋ additional invisible directions. @Lanes-1
2. **Interaction order.** On five endpoints, all ten pairs versus all ten triples have worst-case transcript separation Θ(ca/K) for minimum active share 0 < a ≤ 1/32, calibrated mask contrast 0 < c ≤ 1/2 and receiver condition cap K ≥ 14. The model permits anonymous matching and uses aligned signed rays. With passive data alone, the first exact ambiguity occurs at K*(a)−1 = Θ(a). @Lanes-2
3. **Exterior sensing.** For arbitrary allowed odd packets, eight readings with raw tolerance 10⁻⁶ cannot beat 1/2000 worst-case absolute error for any fixed finite-energy reference. Two compatible packets differ in cap mass by 1/1000. Restricting the source to six profiles changes the conclusion. The small theoretical upper bound there uses an enormous ideal reference. @Lanes-3

## 5 · What remains a conjecture

The five October hypotheses concern proportional slowing near the surface, the cost of shrinking a gap, persistence through a shared environment, a cycling reference and slower changes of enclosing agents. Both rounds of eight proposed dossiers have individual critiques. The statements about a shared environment, absorption changing the interior, and spontaneous circulation require laws beyond geometry. @P319 · @P323 · @P493. The six numerical findings of @C-094 refer to one scratch model.

The original numbered files split into **52 marked proved and 43 open**. Of the 43, the first 34 are pointer records. The adopted list includes all 52 proved files and three files still marked open. @C-089 includes inequalities proved under a landing convention. @C-091 combines a known reflection formula and checks for one smooth step. @C-095 distinguishes the cone coordinates from an interpretation of a reading. I retained both statuses. Adoption of a passage leaves its model assumptions and unresolved parts in place.

## How to use the sources

The [original statements](Origins.md) reproduce all 95 statement fields or pointers, 23 retained position items, 17 proof families, 10 reconciled conjecture sections, 31 model clauses, five October hypotheses, 16 critiqued dossiers, two syntheses and 33 surface, interface and accuracy entries. The [v3 guide](Third.md) has all 139 documents in the dynamism-readout index plus 25 limitations. Status counts are 76 proved-theorem, 44 conditional-result, 14 candidate-model, four lens and one registry. All 139 front-matter statuses match their index. Four documents needed the backup copy, V3-005, 099, 107 and 108.

Use the **Early work & audits** tab or the collection menu in the [reader](index.html) for the 33 claim-map entries, 106 module notes, 24 draft clarifications, 264 v2 study sections, five v2 test comparisons, 14 v4 sections, 336 v5 Wall declarations, eight v5 comparison rows, three closeouts and 57 retrospective entries. The retrospective separates 33 results including a null finding, 13 open loops and 11 error or attribution flags. Its own coverage warning remains applicable. [Priority review](Priority.md) explains the December comparisons.

The prefix matters. C-068 is an early fold claim. C68 in the later theory is noisy parity. Draft-C01, Oct1-C01 and Theory C01 also refer to different sources. Some source fields are excerpts. Ellipses indicate truncation. Local links to the December 16 backup require Mini-Dump mounted. The reader embeds the text and works without that drive. Of 34 early pointer files, all 34 have an additional source or context link. C-022–024 are scope questions, confirmed against the three original messages. C-029 matches the archived six-lane digest. C-030 links to the original placement discussion. Five more linked records match recovered ZIP members byte for byte. C-032 leads to the October 15 ledger. Lines 186273 and 186309 identify the two archives for C-017 and C-021 and refer to the integrated research that I linked. I did not locate OPEN-ITEMS.md and REMAINING-SCOPE.md in those original handoffs. The corresponding entries remain pointers. Leave them outside any count of proved results.
""".replace('SURFACE_AUDIT',(Path(d['S7'][6]).parent/'reviews/prior_art.md').as_uri()).replace('ACCURACY_AUDIT',(Path(d['F1'][6]).parent/'PRIOR_ART.md').as_uri()))
for name,title,groups in [('Origins','Statements from the original research',['Original conjectures','Early position','Early proof','Early conjecture','Early model','October hypotheses','October dossiers','October syntheses','Surface and interface']),('Third','The v3 theory index and its limitations',['v3 theory','v3 ceilings','v3 audit'])]:
 Path(name+'.md').write_text('# '+title+'\n\n[Guide and interpretation](Heritage.md) · [Search](index.html) · [Source records](heritage.csv)\n\nThe text below reproduces local statements and excerpts with white space normalized. Source notation is preserved. Follow the line reference for definitions, mathematical layout and proofs. An ellipsis marks shortened text. Labels belong to their source.\n\n'+'\n'.join('## '+k+'\n\n'+entries(k) for k in groups))
