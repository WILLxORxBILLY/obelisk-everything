# Core XCV supplement — exact integrated transient record displacement

This extends the constrained execution theorem beyond peak and permanent displacement. Let V,K,W,F_S,r and the hot actor library be as in [Core XCV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf9705f15754f7a6da38d6cb1fe61d30ed68d5db/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCV-TRANSIENT-RECORD-AND-MONITOR.md). Put
  J(word)=Σ over proper prefix cuts j of rank((F_j−I)|K).
This is a discrete accumulated displacement count in the native panel, not energy dissipation, Hamiltonian time, entropy production or the adopted L2/L3 physical motion factor.

**Exact all-word minimum.**
- For 2r<n, min J = r+1.
- For 2r=n and r≥4, min J = r+2.
The same shortest-word constructions from XCV attain the minima.

Proof: split any word at each cut where its whole held panel has been restored. Each segment between successive restored cuts gives an endpoint-invisible q-isometry on K; this follows because both global prefix maps fix K, hence their quotient does too. Their ranks r_i are even and Σ r_i≥r by rank subadditivity under composition. Segments whose endpoint is not identity cost at least r_i+2 turns by the reflection-length lower bound. For each such segment the interior cuts have rank at least one by the definition of the split, so their accumulated contribution ≥r_i+1. Identity segments can only increase J and can be removed without changing the endpoints. Thus J≥r+h where h is the number of nonidentity segments. For nonmaximal r, h≥1 yields r+1, attained by the shortest one-block construction, which has rank exactly one at all its r+1 interior cuts. For maximal r, h≥2 gives J≥r+2; if h=1, that segment implements the maximal rank target and costs at least r+4 turns, so J≥r+3. The two-block construction has rank one at all interior cuts of both blocks, and zero at the shared restored boundary, so J=(r−2+1)+(2+1)=r+2. QED.

For actual J8 examples in XCV the rank-two word has displacement trace 0,1,1,1,0, J=3. The rank-four word has 0,1,1,1,0,1,1,1,0, J=6. Their permanent-sacrifice counts at completion are 1 and 2 respectively. At minimal length r+2, a nonmaximal target cannot have a proper fully restored cut, since two nonidentity segments already cost ≥r+4; identity segments would contradict length minimality. At maximal length r+4, every integrated-optimal execution has exactly two nonidentity segments and peak one throughout their interiors.

This gives a precise discrete temporal price linking the new monitor result to Observer54's continuity/restoration distinction, not a new physical L2/L3 law. It also exemplifies why the endpoint map alone cannot account for time-dependent costs. For an L2/L3 correspondence, the missing bridge is a measured dynamical calibration of these cuts and rank changes to the original motion/purity/connectivity definitions; neither endpoint charge nor this native sum supplies it automatically.