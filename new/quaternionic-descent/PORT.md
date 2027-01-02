# Locating the input at a physical port with exactly eight positive turns

The question is whether the tested quantum information was present at a particular port **during** the operation. An endpoint demonstration, even perfect process tomography of every advertised word, leaves this open. Here is a test in which the intervening equipment may have arbitrary extra quantum memory around the port. The test needs no identity bypass, no coherent control of an unknown gate and no promise that the equipment uses the reported algorithm internally.

## 1. What must be physically accessible

Use the original grade bank, its fixed real word representation J on d=16 and R_a=(I+J_a)/√2. The tested equipment can be complex. A referee has a physically identified d-dimensional port S and the ability to apply one privately selected rotation **there**, without sending the setting anywhere else. It acts as R_a on S tensored with identity on the rest. A trusted input pair Φ of Schmidt rank d has one half inaccessible to the equipment. At the output the referee can test projection onto (I⊗R_a)Φ, scoring every run. For a known surrounding unitary change the conventions of input or output accordingly. Arbitrary scalar phases of the installed rotations are irrelevant.

The unknown equipment consists of any isometries

    V : input → S ⊗ M,           W : S ⊗ M → output ⊗ E.

M may include an entire undisturbed copy of the input routed around S, provided only one quantum input was supplied. Include all discarded systems and random coins in the dilation, forwarding inaccessible environments unchanged when necessary. Preparation is independent of the private choice. W has no setting label or result from the verifier. It may learn whatever can be inferred by one use at S. These hypotheses permit storage, replacement, measurement and feedback. They exclude a second unmonitored use, leakage of the setting, uncounted rejection and a false identification of the port. They do **not** assume that V puts the input there.

Define f as the Bell probability at reference × S immediately after V, ignoring M, in the indicated frame. Equivalently expand V=Σ_x J_x⊗v_x in the orthonormal real grade basis, allowing complex vector coefficients. Then f=‖v₀‖², Σ‖v_x‖²=1. The operational statement f=1 means Vξ=ξ⊗v₀ for every input ξ. This is the strongest input localization possible in this model. Changing a microscopic implementation inside a black box does not change this property.

**Detached negative controls.** Without a local intervention an external implementation can store the entire state in M, pass a blank through S and supply the identical endpoint map. Even private interventions by **all 256 basis words J_x** admit this alternative. V sends half of a fresh Bell pair into S. W receives one of the 256 orthogonal program states (I⊗J_x)Φ, reads x and applies J_x to the stored input. Every endpoint passes, but f=1/256. It succeeds on the channels of the central negatives too. This example excludes an argument from the number of questions alone.

## 2. The eight-command theorem

Use one uniform private positive pulse at S drawn from **1,2,4,8,16,32,64,128**. For true mean Bell rejection ε define

    r(ε) = min(1, (5/2)(4√(3ε)+6ε)).

Then **1−f ≤ r(ε)**. Perfect success forces V to put the complete input at S, completely decoupled from the bypass. W must deliver that input unchanged on the reached memory. In particular the equipment now acts correctly for *every* operation inserted at the port, including ones never tested. This is an exact minimal alphabet among single positive rotations of the original bank, even if the alphabet can use any produced actors. The stability constants are sufficient, with no optimality claim.

Use normalized Hilbert–Schmidt norm on maps out of the input, equivalently the norm on the normalized input pair. Write U_i=R_i and

    A_i=(U_i⊗I)V U_i*,         W A_i=I⊗e_i + r_i

by orthogonal projection to the identity matrix coefficient. Thus ‖r_i‖²=ε_i, ‖e_i‖²=1−ε_i. These are mathematical representatives for the implemented channels. A scalar phase can be removed separately for each test without affecting any statistic.

For a hot edge i,j the Hermitian part of U_i*U_j is I/2 by the two quaternion relations. Hence

    Re ⟨W A_i U_i, W A_j U_j⟩ = 1/2.

The contribution of the two identity components is Re ⟨e_i,e_j⟩/2. Each mixed term has magnitude at most √3/2 times the residual norm on its side. Indeed multiplying by the other relative unitary and projecting away the identity leaves squared norm 1−(1/2)². The residual-residual term is bounded by √(ε_i ε_j). Thus by the orthogonality of the decomposition

    ‖A_i−A_j‖² ≤ 2√3 (√ε_i+√ε_j) + 6√(ε_i ε_j).

Explicitly, twice the deficit in Re ⟨e_i,e_j⟩ is bounded by four times the mixed and residual terms. Subtract ε_i+ε_j for ‖e_i−e_j‖² and add at most ε_i+ε_j+2√(ε_i ε_j) for the difference of residuals. The 12 hot edges of the original eight form a 3-regular graph. Average and use Cauchy–Schwarz to obtain 4√(3ε)+6ε.

For the opposite bound let L_i be the coefficient matrix of conjugation by U_i. It takes x to the native grade turn with sign (−1)^[B(i,x)η(i,x)]. With Δ denoting the mean of (L_i−L_j)* (L_i−L_j) over the twelve edges,

    Δ e₀=0,                 Δ > (2/5) I on the other 255 coordinates.

This is a finite integer certificate. [occurrence.py](occurrence.py) builds the signed matrix from the actual compiled full bank, checks the entries, and verifies positive leading principal minors of 60Δ−24I by fraction-free elimination. At each step the diagonal pivot is the next leading determinant by the bordered minor identity. Real symmetric positivity also bounds vector-valued complex coefficients by applying it on each coordinate. Consequently mean edge discrepancy is ≥(2/5)(1−f), proving the claim.

At zero loss V has only the identity coefficient. Any one perfect output then gives W(ξ⊗v₀)=ξ⊗e for all ξ by surjectivity of U_i. At nonzero loss let u be the identity coefficient of W(I⊗v₀). Comparing each W A_i with that same map shows

    1−‖u‖² ≤ r(ε) + (√ε + √r(ε))².

Indeed the norm lost before W is 1−f, and the rest is the squared nonidentity part after W. This bound refers to the whole connection, including subsequent delivery.

**Minimality.** Fewer than eight actor grades leave a nonzero t perpendicular to them. V=J_t, W=J_t* then passes every allowed intervention exactly with f=0. The input is in the wrong frame. This is a failure of the complete location-and-frame guarantee. A smaller test might still exclude some weaker class of disconnected devices. The actual [native collision file](occurrence.obl) uses the produced cases and compare, covers and refute on all 256 offsets. The omitted-axis witnesses in order are 22,41,73,134,97,146,148,104. The continuous isometry implication needs the additional Hilbert-space proof above.

## 3. Bracketing an unknown operation in fifteen configurations

Place two such trusted ports in the physical order

    input → V → C → N → D → W → output.

Only C,D are the referee's private pulses. Require the actual segment N between them to perform the advertised unitary G. N may also interact with all the hidden memory. Use the Bell target D G C. V,N,W are fixed independently of both choices. Use a star of just **15** pairs, varying C over the eight while fixing D at 1 and vice versa. Always use the same physical interfaces.

Perfect pass on the first row forces V=I⊗v by absorbing the rest into the delivery with the known endpoint correction. Perfect pass on the column forces N(C₁⊗I)V C₁* G*=I⊗n and W(ξ⊗n)=ξ⊗e. Thus N(ξ⊗v)=Gξ⊗n for every input ξ. Both cuts and the intervening action are located. Fifteen is an upper bound for joint configurations. Each port needs eight distinct positive settings by the same commuting offset inserted and immediately undone at its two neighbors.

For a quantitative version write r₁,r₂ for r applied to the two eight-test mean rejections, ε₂ for the second mean. Expand N=(G⊗I)Σ J_z⊗N_z, W=Σ J_y⊗W_y. Put v=v₀, n=N₀v. Then

    1−‖W₀n‖² ≤ r₁ + (√r₁+√r₂)² + (√ε₂+2√r₁+√r₂)².

Indeed the second input isometry is within √r₁ of N(I⊗v)G*. Its nonidentity part has norm at most √r₂. Hence the nonidentity part of N(I⊗v)G* has norm at most √r₁+√r₂, with identity coefficient n. At the output compare the actual second-column map, after undoing the desired input operation on the right, with W(I⊗n). Their distance is at most 2√r₁+√r₂ by those same replacements. The RMS residual adds √ε₂. Sum the three squared losses by isometry at each stage. See [the stronger randomized test](BRACKET.md) for linear stability and the physical meaning of this joint success probability.

**Scope.** A hidden relabeling that implements the same operation on the same boundary states is not distinguishable by this test. A source-bound switch acting only on an alleged location named by an untrusted controller also does not implement the stated intervention. The missing premise has been reduced to a calibrated and independently accessible port. A noisy port calibration can be charged by adding an upper bound on the induced change in test probability to ε before evaluating the formula.
