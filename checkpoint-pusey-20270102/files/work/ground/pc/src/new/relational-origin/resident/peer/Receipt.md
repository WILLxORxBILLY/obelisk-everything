# Sharp noisy receipt leakage — protected reference

This is an independent extension of [Entropy Report 33, Sharp.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2f1ba680f06b9cbe7e0013e11c3070b61f29eaa/new/entropy-geometric-frontier-20261228/exchange/Sharp.md). No assumption of quantum instrumentation arising from bare Obelisk logic. The theorem is conditional on the following isometric response experiment (over real or complex Hilbert space).

On an occupied record cell r, assign probabilities u_h>0 summing to one and the matched reference row Omega_r=sum_h sqrt(u_h)|h,h>. Let P project onto the span of these orthonormal cell rows, and T multiply the occupied h by its required answer sign. System-only isometry V uses a fixed clean apparatus, leaves the inaccessible reference unchanged, and has a registered two-outcome measurement on the retained apparatus. For every occupied basis h the correct sign is reported with probability at least 1-epsilon, where 0<=epsilon<=1/2. A projective measurement suffices; a POVM is dilated into the retained apparatus. All output registers are kept. Require the comparison against the original matched record span, not simply basis-label restoration.

**Theorem.** The positive leakage operator obeys
```
P V* (I - P tensor I) V P
  >= (1 - 2 sqrt(epsilon (1-epsilon))) * (1/2) P T (I-P) T P.
```
This is a sharp simultaneous operator bound for all cells and is achievable by a single isometry in the specified response model.

**Proof.** Write e_h for the component of V|h> on returned live label h, as a vector of the retained apparatus, with norm <=1. The unchanged reference makes the compression to P diagonal in cells; the retained success vector in cell r is sum_h u_h e_h. Let x be an h with answer + and y an h with answer -. Their correct-answer sector probabilities are >=1-epsilon. If p is the plus-sector outcome probability on x and q that on y, then p>=1-epsilon, q<=epsilon. The real part of <e_x,e_y> is bounded by
sqrt(p q)+sqrt((1-p)(1-q)) <= 2 sqrt(epsilon(1-epsilon)).
Indeed the sector norms of e are bounded by the corresponding original isometry's outcome probabilities, and Cauchy–Schwarz in each sector gives the first inequality. The last inequality follows by writing sqrt(p)=cos theta and sqrt(q)=cos phi with theta<=arcsin sqrt(epsilon), phi>=arccos sqrt(epsilon), and bounding cos(phi-theta). For same-answer pairs, overlap <=1.

With a=sum_{h:y(h)=+}u_h, this bounds retained squared weight by a^2+(1-a)^2+4a(1-a)sqrt(epsilon(1-epsilon)). Hence leakage >=2a(1-a)(1-2sqrt(epsilon(1-epsilon))). The compression defect entry is 1-(2a-1)^2=4a(1-a). This is exactly the claimed operator inequality since both operators are diagonal in the matched cells.

To attain, keep each live and reference label and append the apparatus vector sqrt(1-epsilon)|+>+sqrt(epsilon)|-> for + labels, and sqrt(epsilon)|+>+sqrt(1-epsilon)|-> for - labels. Orthogonality of the retained live labels gives an isometry. Same-answer inner products are 1 and opposite-answer overlap attains the bound. The same assignment works simultaneously for every cell. At epsilon=0 this reduces to the sharp-copy loss of Report 33, at epsilon=1/2 to zero, with no informative reply. QED.

For the counted folded geometry, where Report 33 identifies folded area divided by 2 pi with minimum mean sharp leakage, the optimal noisy counterpart in this precise model is that area times (1-2sqrt(epsilon(1-epsilon)))/(2 pi).

This is a worst-case per-basis reply-error criterion, not average error, a noisy joint-phase-receipt clock model, or an accessible-information theorem. The positive lower bound requires the protected reference, the actual reply, and the matched-superposition test. Rewriting the reference or demanding only local label restoration evades it, as in the source report. It remains open whether the required nonsharp apparatus or its optimum follows from the native primitive contract without added physical access; no intrinsic activation or issuance is asserted. Written proof only, not yet Lean formalized.
