# The cost of an unseen side

These proofs join the two interpretations of the same real matrix. One interpretation is a nonnegative first-harmonic sensor. The other is the binary entropy formula in the Obelisk qubit chart. The code uses the native pairing operator, the native diagonal fold, and the repository theorem about recovery on fibres.

## Read the result first

For fixed nonnegative front and back readings $f,b$ with $f+b>0$, the unknown side entry $y$ ranges over the entire interval $[-\sqrt{fb},\sqrt{fb}]$. Let $e$ be the least worst-case absolute error for estimating $(L-R)/(f+b)$ from the known readings. Let $D$ be the fold loss in nats.

[The joint theorem](Loss.lean#L175) proves

$$
e=\frac{2\sqrt{fb}}{f+b},\qquad
\{D\}=\left[0,h\!\left(\frac{1+\sqrt{1-e^2}}{2}\right)\right].
$$

Every point of this interval is attained. Adding the exact value of $D$ to the observations leaves the same worst error $e$ for the signed difference. The worst error in predicting $D$ itself from the two original readings is half the interval length. With $f=b=1$, both opposite saturated scenes have loss $\ln 2$ while giving signed differences $1$ and $-1$. The compatible scene with $y=0$ has zero loss. These three answers illustrate the distinction between the magnitude and the sign of a missing component.

## What the files establish

| File | Statements | What was checked |
|---|---:|---|
| [Turn](Turn.lean) | 8 prior | Unmodified copy of the earlier sensor calculation from [fusion-turn](/Users/will/Developer/obelisk-v6-wt/fusion-turn/Turn.lean). It verifies the pairing representation, its determinant bound and the attainable endpoints. |
| [Minimax](Minimax.lean) | 5 new | Uniform approximation at error $e$ is possible exactly when every pair with equal observations differs in target value by at most $2e$. On a nonempty domain with bounded gaps the minimum is attained at half their supremum. The zero case uses native recovery. A separate finite-transcript bound uses total variation. The final theorem excludes a finite error bound on $1-\lambda$ when the retained record is constant as $\lambda$ ranges over the reals. |
| [Bearing](Bearing.lean) | 12 new | The full side interval, minimax errors for all affine questions in the side entry, the normalized contrast radius, reconstruction with one extra probe and sufficiency of the sign on the determinant boundary. |
| [Loss](Loss.lean) | 15 new | Normalized pairing matrix, unit trace, diagonal fold, both characteristic polynomials, endpoint and equality conditions, all intermediate entropy losses and the joint theorem. |
| [Angle](Angle.lean) | 8 new | Angular error, exact recovery from four quadrature samples, mirror invariance of the loss, the optimal error even with entropy, minimax cost estimation and the precise one-probe recovery criterion using native recovery. |

## Hypotheses and limits

* The allowed sensor scenes are exactly the subtype in [Bearing](Bearing.lean#L10). They have the form $r(\phi)=a+x\cos\phi+y\sin\phi$, with $a\ge0$ and $x^2+y^2\le a^2$. The universe of scenes with prescribed front and back is what varies. The readout angle is known. A single additional reading suffices precisely if $\sin\phi\ne0$ or $fb=0$.
* The output norm is absolute error. The main minimax theorem assumes exact records and arbitrary decoding functions. The finite-noise result applies to finite normalized laws on transcripts and uses half their $\ell^1$ distance. No physical estimation algorithm or time bound is asserted.
* The entropy statement uses [FoldBit.loss](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/FoldBit.lean) defined via real binary entropy. The two characteristic polynomials are checked directly for the normalized [pairing operator](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Substrate/PairingSpace.lean) and its native fold. Interpreting the resulting numbers as a thermodynamic free-energy change requires a Hamiltonian, temperature and physical operation. No general von Neumann entropy theorem or biological mechanism is asserted.
* The initial-acceleration obstruction is conditional on the family $1-\lambda$ and an unchanged record. The construction of the corresponding geometric laws is a separate argument in [physical selection](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/selection/README.md). It is outside this formal development.

## Replay

Run the following from this folder with a prebuilt v6 checkout, its pinned Lean toolchain and Python 3. The recorded checkout and Lean version appear in [the replay log](replay.log). The script compiles the five local files in a fresh temporary directory. The external checkout supplies compiled dependencies. No repository build or source edit is performed.

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh /Users/will/Developer/obelisk-v6
~~~

The [audit](audit.py) checks the source theorem names against every printed dependency report, rejects missing reports and permits only propositional extensionality, classical choice and quotient soundness. The replay treats Lean warnings as errors. The five files constitute a separate development from the repository theorem registry.
