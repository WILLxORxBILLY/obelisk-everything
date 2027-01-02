# A live test for arbitrary feedback with a bounded successful output

[Clean test](KICKS.md) · [Selectable interactions](CONTACT.md) · [Reference proof in VIII](../reset/MIXING.md)

There is a way to dispense with any alphabet or secrecy condition on the return. It changes both the test and the apparatus promise.

## 1. Replacement criterion

Fold **all** operations in a performed call, including any detector feedback, into a fixed quantum channel Λ from the complete input memory E (dimension m≥2) to SE. Nothing else re-enters. Score a rank-one φ on S with all returns enabled. Let h be a lower bound on its maximum success over hidden inputs. Require

    Φ = tr_S Λ is unital,           A = ⟨φ|Λ(I_m)|φ⟩ ≤ b I_m.

Here A acts on output E and b>0. It measures how much pass mass can be concentrated into a single outgoing hidden direction when summed over an entire input basis. For known m the exact universal threshold from these bounds is

    h > (m−1)b.

Put Δ=h/b−(m−1), r=1−Δ. Then 0<Δ≤1 and the squared traceless Hilbert–Schmidt norm of Φ is at most

    1 − b Δ (1−2r/m)².

Apply the reference argument of [VIII](../reset/MIXING.md) with m in place of d. If only a cap m≤d is known, h>(d−1)b forces m=d. For b=1/d this recovers the VIII score threshold 15/16 at d=16. Every channel of the kick form, including the coherent counterexample when each conditional kick is unital, satisfies Λ(I_m)=I_SE/d automatically. The actual score can fall when the return is enabled. A high **live** score suffices even if the entire suffix returns. This reconciles the result with [the disconnected attack](KICKS.md).

The structural bound follows for any bistochastic operation applied to τ_d⊗X, with any fresh randomness independent of X. In the kick construction the block input on I_m is exactly I_SE/d even though the control is correlated with the label. Otherwise auditing A requires access to the output memory on a tracial test, or an independent physical bound on the instrument. A visible marginal alone does not give the required bound. The theorem supplies no free access to that test.

## 2. Proof

In any input and output bases i,j put

    T_j = Λ*(|φ,j⟩⟨φ,j|),     C_ji = ⟨j|Φ(|i⟩⟨i|)|j⟩,
    B_ji = √(⟨i|T_j|i⟩/b).

C is doubly stochastic, C_ji≥b B_ji² and every row of B has squared norm at most one by the bound on A. For any unit e giving success at least h put v_i=|⟨i|e⟩|. Apply the triangle inequality to T_j^(1/2)e to obtain ‖Bv‖²≥h/b. In particular h≤mb. Write a for the leading singular value, l for its unit left vector. Then a²≥m−r, the sum of the remaining squared singular values is at most r and a² l_j²≥a²−(m−1)≥Δ for every j, by the row caps on all *other* coordinates.

For real y of sum zero and arbitrary real x let Y,X be the diagonal matrices. In the singular bases of B, take the off-diagonal entries u,v joining mode 1 to a mode of singular value c. In ‖YB−BX‖₂² the two entries give

    (au−cv)²+(cu−av)² ≥ (a²−c²)²u²/(a²+c²) ≥ (m−2r)²u²/m.

The first residual after clearing the denominator is a square. The sum of u² is the variance of y with weights l_j², at least (Δ/m)‖y‖² by minimizing around a constant. Hence

    Σ C_ji (y_j−x_i)² ≥ b ‖YB−BX‖₂² ≥ b Δ (1−2r/m)² ‖y‖².

Minimize over x to obtain ‖y‖²−‖Cᵀy‖² on the left. Choose the two bases diagonalizing the output observable and its pullback by Φ*. Duality on the traceless space and Hermitian decomposition finish the proof. Only the pass compression of the joint identity entered.

## 3. Sharpness and failure of visible-only calibration

For any 0≤h≤min(1,(m−1)b), dephase the input in a fixed basis, mix the first m−1 hidden levels uniformly among themselves and keep the last sealed. Emit success independently with probability h on input zero, never otherwise. A has eigenvalues h/(m−1) on the active block and zero on the last. Φ is unital and the maximum score is h. Two sectors survive. This proves necessity for **bounds** h,b, including equality.

At m=d compare two devices which first read hidden index i and emit visible |i⟩. One returns hidden τ_m. The other keeps i. Every visible single-call marginal agrees on every input, including any spectator of the input. Both hidden maps are unital. For pass zero the first has b=1/m and the other b=1. Even a perfect score and the correct tracial visible marginal cannot certify the compression. Multi-call interventions can supply more information under extra assumptions. Without a complete memory bound, [the residual factor](intake/RESIDUAL.md) gives an all-depth obstruction.
