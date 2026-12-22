# What survives composition

[Exact replay](audit.py) · [Results](results.txt) · [Original derivation](../compose-contact-29199/Join.md)

The matched-cylinder calculation deliberately pairs two observations within a trial. The gate then uses two trials. These are different pairings. Keep the original within-trial observation law T, fresh conditional sampling across trials and the calibrated independent ticket. Allow the two starting sites X,Y to have any joint law J with both marginals P.

Write D = diag(π) for the positive stationary law. K subtracts the equilibrium-weighted split within each unordered endpoint pair. Write u(x) = K eₓ, using the unit mass at x. Use the model-specific pairing ⟨a,b⟩ = aᵀ D⁻¹ b. The verified matrix identity for the ticket-averaged repeat-minus-switch table C is Tᵀ C T = −Kᵀ D⁻¹ K / B. Thus, for c = Pr(repeat) − Pr(switch),

    −B c = E ⟨u(X), u(Y)⟩
         = ‖K P‖² + E ⟨u(X) − K P, u(Y) − K P⟩.

This follows by averaging each matrix entry against J and expanding about the common mean. The second term being zero is necessary and sufficient for the old magnitude formula. Independence suffices. A dependent example with zero correction draws one unordered pair with its P-mass, then draws both orientations independently from that pair's equilibrium split, when P = π. The conditional residual means are zero.

## Exact obstruction

In row order let 256v = (0,0,−1,1, 0,0,3,−3, 1,−3,0,2, −1,3,−2,0). This rescales the earlier circulation. Kπ = 0, Kv = v and ‖v‖² = 1/80. Put P = π + v. Draw independently from P + rv and P − rv then randomly exchange the two trial positions. Both positions have law P for every r tested. All distributions are strictly positive. Their joint law is PPᵀ − r²vvᵀ, giving Bc = (r²−1)/80.

|r|Bc|
|---|---|
|0|−1/80|
|1|0|
|3/2|1/64|

At r = 1 the relay has exactly the independent equilibrium pulse law. With fresh pairs and tickets across returns and a common initial mark, every finite relay sender trace has the same distribution as at independent equilibrium, by induction on returns. The original public trial data can still distinguish them since Tv ≠ 0. Conversely at π, choose one fair sign per pair and use π ± v independently conditional on that shared sign. This reproduces the independent P pulse law despite equilibrium marginals. These are equalities of projected laws, not sample-size limitations.

## What a continuation can ask

At a fork take the previous mark m and incoming pulse b. The new mark is m XOR b. Reading only whether the mark changed returns b, so both prior marks have identical future change words for every supplied pulse word. Reading the enacted sender distinguishes the marks immediately at b = 0. Thus the pre-input transducer needs one class for future change words and two for sender words at fork times, excluding a previous output from the view. This does not make an anonymous physical choice possible on the symmetric graph. It locates the information discarded by the readout.

[ArkenOS F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) fixes futures relative to a view. The [ten-participant construction](../witness-29078/Read.md) has a different accomplishment. A witness becomes the unique sender under the supplied rule. The [eight-participant construction](../compose-contact-29199/renewal.py) uses a delayed relation and an externally supplied pulse. Transferring the first construction's endogenous selection to the second requires a law that carries the distinction through the return and breaks the twin symmetry. The truth table alone cannot do this.
