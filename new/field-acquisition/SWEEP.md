# Exact price of deciding which rows to reuse

[Online construction and independent enumeration](sweep.py) · [Output](sweep-check.json) · [Implications for successive returns](SHARED.md)

A sweep is any segment between two observations of b, including implicit endpoints when appropriate. The word may be supplied one label at a time. The result below permits arbitrary legal rank-one moves, arbitrary initial invertible frames, dependent error lists and arbitrary nonzero labels with unequal neighbors. It answers an unrestricted question **about a sweep**. It does not prove a minimum observation count for an entire forced-penalty menu.

## 1. Projection theorem

All matrices are binary. Write the initial frame as F and fix any column list E with bE=0. In the application these are displacements on inputs kept fixed by all sweep edges. Let P=F⁻¹E. Write D for the stack of edge differences and B for any fixed independent list consisting of b and s target rows. Then

    max over legal sweeps  rank B F_end⁻¹ E
          = min(s, rank [B; D] P).                         (1)

Here [B; D] means vertical concatenation. A single deterministic online policy achieves equality for every continuation ending at b. It needs B and E at the start and only the next requested label during play. It need not know D in advance. All moves cost exactly two F18 turns.

**Proof.** For a step from sensor p to q put d=p+q. The right update is F → F(I+w d), with pw=qw=1. This changes the current inverse columns P to P+w dP. Its additive direction Fw is hit by b and the comparison pair of [ORDER](ORDER.md) implements it. Any input combination killed by both BP_initial and DP_initial stays unchanged and invisible to B. This proves the second upper bound, and at the end the b row vanishes.

For the matching policy let R be the span of the current inverse columns in ker p. If d kills R, every legal step fixes each column. Otherwise choose x in R with dx=1. The subspace R₀=R∩ker d stays fixed. The new x can be **any** z with qz=0 and dz=1. Indeed w=x+z has pw=qw=1. These z span ker q because d,q are independent. B on ker q has rank at least s. Thus whenever rank B R₀<s choose z with Bz outside B R₀. If that rank is already ≥s, any z works.

Until the target rank s is reached, the new kernel of the projected column list is exactly

    ker(B P_new) = ker(B P_old) ∩ ker(d P_old).

For a combination hit by d the new projection has the independent Bz component. A combination killed by d does not change. In particular every surviving combination has retained its **initial** value. Inductively the kernel is that of the initial list evaluated by B and every edge so far. Once rank ≥s is reached, losing one dimension on restriction to R₀ can always be repaired by the same choice. The terminal b row gives equality in (1).

The [implementation](sweep.py) maximizes the next projected rank over an affine basis of legal w. Such a basis maps to an affine spanning set of the allowable z. If moving out of B R₀ is possible, at least one candidate succeeds. Any maximizer satisfies the preceding reasoning. With n coordinates and O(n) columns a direct implementation uses O(n⁴) binary work per observation and O(n²) scratch bits when candidates are scanned serially. Storing every candidate vector also fits O(n²). This is a computation cost separate from the two actual turns.

## 2. Early versus late selection is an exact minimax gap

Let A be an a-dimensional pool of rows independent with b. Suppose the sweep edges together with b span exactly span(b,A). Put h=rank AP_initial. At the end we want s≤a independent pool rows whose evaluations on the final inverse errors have the **smallest** possible rank. The mover tries to maximize that rank. Rows are chosen as a subspace of A, and all subspaces are permitted. The edge list is fixed for this comparison.

|Order of choice|Worst inverse rank|Guaranteed independent rows killing the errors|
|---|---:|---:|
|Choose the s-space first and disclose it to the mover|min(s,h)|max(0,s−h)|
|Choose the s-space after the moves|max(0,s+h−a)|min(s,a−h)|

For the first order apply (1) with B equal to b and the chosen basis. For the second, apply (1) to the entire pool. In fact rank A P_end=h for **every** play. The common kernel of b,A is fixed pointwise by each right factor and its inverse, so the induced quotient map is invertible. At both ends bP=0. There are exactly a−h independent annihilating rows available, and basis completion attains the displayed rank. Thus the two orders differ by precisely min(s,h,a−s,a−h).

When a=2h and s=h, early choice guarantees zero clean rows. Late choice gives h, a linear gap. For example take b=1, A=(2,4), P=(2) and labels 1,2,4,1. Each fixed one-dimensional target can be hit. After the moves some nonzero combination of 2,4 kills the resulting inverse column. Exhaustive verification is in sweep.py.

## 3. What this says about sharing

For a retained input list X require dX=0 on all edges and E=(F−I)X. This makes E constant and known if F and X are known. Formula (1) then quantifies the exact danger to a preselected working space. For a sweep covering the pool, the charge i in [SHARED §4](SHARED.md) is realized whenever h=i, with B fixed before play. It is enough to have full visibility at the start. No arbitrary new projection needs to be posited at the end. If h<i, the exact charge is min(s,h). If E or the proposed target depends on future play, the online quantifier must be checked anew.

Full visibility can occur in reachable frames. With independent b,A and additional rows dual to protected inputs xⱼ, take eⱼ dual to the first h rows of A and X=(xⱼ). At b realize F=I+Σ eⱼ rⱼ on excursions rⱼ,rⱼ with rⱼ dual to xⱼ. Use a column hit by b and killed by every rⱼ, then that column plus eⱼ. The displacements square to zero and F⁻¹E=E. All later pool edges kill X. Conversely take eⱼ in a nonzero common kernel of b,A,rᵢ to obtain invisible displacements, with sufficient extra dimensions for independence. This shows why independence alone does not establish h=i.

The late order removes the projection loss in the half-size example. It does **not** retroactively place the narrow hidden load in the chosen space. To spend that gain a causal construction must maintain enough narrow support through the shared sweep and communicate the selected space using paid observations. The two-order theorem isolates this remaining requirement.
