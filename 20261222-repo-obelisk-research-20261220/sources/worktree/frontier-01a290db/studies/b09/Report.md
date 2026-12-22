# A matched parity measurement needs one bit of reference

Keep [b08](../b08/Report.md)'s four admissible challenges. Write (U_w=W_w ⊗ I) for the left-block challenge, (D=C_LC_R=Q_5), and (ε=(-1)^{B(w,c)}). Grant ideal projective measurements of (D) immediately before and after the challenge on the same blocks. The prior joint density operator (ρ) is arbitrary and can include entanglement with an untouched auxiliary system.

For (x,y ∈ {+1,-1}), put (P_x=(I+xD)/2), extended by identity on the auxiliary system. Since (U_w† D U_w=ε D), we have (P_yU_wP_x=𝟙_{y=ε x}U_wP_x). Hence

    Pr_w(x,y) = tr(P_x ρ) · 𝟙_{y=ε x}.

The first reading creates the known sector used in b08, even if neither block individually has a definite sign. The relative observable (xy) equals (ε) in every nonzero-probability branch. Advancing from the first outcome to the challenge and return requires only the current sector bit and the corresponding blocks. The two phase events specify order without a global clock.

For an unbiased prior, either marginal collides across both values of (ε). The maximally mixed prior gives an obstruction even with arbitrary post-challenge access to the blocks if the first measurement is unread and supplies no accessible record. At a comparison device receiving only the final sign, any first-stage memory value shared by both first signs also collides: fix (y) and reverse both (x) and (ε). Thus two distinguishable record states are necessary in the worst case, and storing (x) is sufficient. After comparison the product alone is sufficient. The measurements must use the same sign convention, although a common reversal cancels. Measuring (C_L) alone twice also works if available. Under a challenge on both blocks the parity would acquire two identical factors and reveal no bit.

With independent pre and challenged draws, let (μ,ν) be the unchallenged parity means of the respective preparations. The product has mean (εμν). For fixed, known preparations its two laws have total variation (|μν|), with equal-prior optimal success ((1+|μν|)/2) from the product. Independent redraws reproduce a deterministic matched comparison only with both draws supported in single sectors, with the same sign for the raw product. Identically prepared unbiased draws give no information. The matched comparison halves the four candidates and leaves exactly b08's pair (w,w+h).

If the task is to identify all four (w), the additional native bond (Q_1=Z_u) commutes with (D). The joint projectors give the same branch identity on both signs, so matching two joint readings returns both distinguishing bits after one challenge, for any prior. Two output bits are necessary for the four values. For a comparison device restricted to the final joint signs, the maximally mixed prior allows every initial sign pair, so the same collision argument requires four distinguishable first-stage record states.
