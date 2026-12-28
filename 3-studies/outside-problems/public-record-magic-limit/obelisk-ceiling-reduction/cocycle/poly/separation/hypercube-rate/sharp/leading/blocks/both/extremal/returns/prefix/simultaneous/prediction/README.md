# Prediction in the maximizing signed prefix

**The unrestricted $1/e$ question remains open.** The proposed test requiring accurate global Z prediction on every maximizing prefix fails. There is a sharp prediction uncertainty bound, a pure example attaining the energy benchmark while defeating both global predictors, and a stronger sufficient condition using compatible measurements from both lists.

[Proof](Proof.md) · [Interactive experiment](explore.html) · [Lean](Probe.lean) · [Axiom audit](audit.txt) · [All prediction budgets](risk.txt) · [Native receipts](native_prediction.txt)

![Prediction risk and a compatible choice of Pauli observations](overview.png)

## Problem and conclusions

Take one odd cube component with $M=2^{r-1}$ qubits and the real signed operator $T=K/(M\sqrt r)$. A norm-maximizing signing has $B_*=\|T\|=\sqrt r E_r$. The input is $\rho_k=T^{2k}/\operatorname{Tr}T^{2k}$ at $k=Mr$. In the [earlier reduction](../../README.md), the maximum of the scaled absolute commuting far-pair sum agrees with $B_*^2+o(1)$. Its target is $1/e$, or $e^{-1/2}$ for the unsquared leading constant.

Write $Z_i$ for site bits and $R_j=Y_{B_j}$ for products on the $r$ neighbors of a center. A global predictor reads $o(M)$ bits in its list and guesses the full string. Risk is expected wrong bits divided by $M$. The two global experiments use separate copies. Queries can be adaptive. No decomposition label is given in this test.

* For every state, the minimum risks obey $p_Z+p_R\ge1/2-o(1)$. The proof uses a single-site conditional variance argument on subcubes and two disjoint training samples. It applies even to separate classical encodings of the complete strings into $o(M)$ bits.
* The dual unitary sends the prefix to the transpose signing. Thus at least one of any maximizing signing and its transpose has Z prediction error at least $1/4-o(1)$. The lower bound applies to every transpose-invariant signing individually. This does not imply both global predictors fail on every maximizing prefix.
* A pure state built across a Hamming-weight cut attains the sharp pair benchmark $1/e$ while both global risks tend to $1/4$. On a compatible list of $(1-o(1))M$ coordinates from both sides, the same state needs zero reads to achieve $r$ times expected mistakes divided by $M$ tending to $1/4$. This is a much smaller fraction of errors. The pure example is not asserted to be a prefix.
* For the actual maximizing prefix, a mixed-list predictor with a fixed positive probability of sufficiently few errors would close the unrestricted bound. It suffices to succeed sometimes. The unknown part is proving that such successes occur.

## Finite experiment

The first calculation uses the exact maximizing orbit at $r=3$ from [the rational pivot certificates](three.json). The second uses the symmetric flat signing at $r=5$. Whether it maximizes the norm there remains unproved.

| Dimension | Power parameter $k$ | Bits read | Minimum adaptive error | Best fixed error |
|---|---:|---:|---:|---:|
| 3 | 12 | 0 | 50% | 50% |
| 3 | 12 | 1 | 24.8081% | 24.8081% |
| 3 | 12 | 3 | 6.1541% | 6.1541% |
| 5 | 80 | 1 | 30.5936% | 30.5936% |
| 5 | 80 | 3 | 23.9024% | 23.9293% |
| 5 | 80 | 10 | 8.6445% | 9.4837% |
| 5 | 80 | 11 | **6.6807%** | 7.6814% |
| 5 | 80 | 12 | 4.8970% | **5.8854%** |

Here the 7% test is an illustrative finite threshold I selected after computing the frontier. It is unrelated to the asymptotic cutoff. Adaptive improvement is strict already at three reads for the five-direction signing.

**Three equal ways to compute the prediction loss.** For a fixed transcript partition of full strings into leaves $L$, with Born weights $w_x$, the optimal risk is
$$
 \min_{g}\frac1M\sum_{L,x\in L}w_x d_H(x,g(L))
 =\frac1M\sum_{L,i}\min\{w(L,i=0),w(L,i=1)\}
 =\frac12-\frac{1}{2M}\sum_{L,i}|w(L,i=0)-w(L,i=1)|.
$$
The second sum is the leaf cost for the adaptive recursion. At positive remaining budget minimize the sum of both child costs over every still unread bit. Randomizing cannot improve that minimum. When the mask is fixed, sum the leaf costs directly and minimize over masks. The [integer implementation](risk.py) does this up to symmetry. Mask representatives carry all their partial bit assignments, and child assignments are transported by actual verified permutations. The five-direction run uses 151 subset orbits and 249,603 partial assignments at terminal depths. This counts orbit representatives of masks with their labels retained, without quotienting the assignments again. At $r=3$ a second unsymmetrized recursion agrees exactly.

**Numerical enclosure.** At $r=5$, use the [integer prefix columns](columns.json) with the [propagation certificate](../../README.md). The diagonal numerator is the squared norm of a column of $K^{80}$, since $K$ is symmetric. A coordinate permutation transports each representative to its orbit. The previously checked Frobenius error gives distance at most $2\cdot80\cdot32768/2^{54}=2.9103830457\times10^{-10}$ between normalized exact and rounded matrix purifications. This bounds the total variation of the resulting Z distributions, hence the change of every fixed policy loss in $[0,1]$. Taking minima preserves the bound. [Rational data](risk.json) at $r=5$ describe the integer surrogate with that radius. All $r=3$ values are exact.

## Verification and scope

Run `bash finish.sh replay` here for inherited checks and the new study. Use `bash finish.sh` with the saved [replay](replay.log) for the new computations only. The replay resumed at the inherited cubic filename comparison after correcting its source name. The inherited NumPy orthogonality test emitted floating warnings and reproduced the saved output. Its independent integer control passed. The [canonical queries](canon.txt), [signatures](sig.txt) and closed witnesses were checked. The argument uses the actual anticommutation graph. It makes no stationary trace or unsigned prefix domination assumption.

* [Lean 4.36.0](lean.txt) passed single-file verification with one worker and warnings as errors. [27 declarations and two imported checks](probe.txt) use only standard axioms. The kernel checks the conditional variance budget arithmetic, incidence counting, linear tradeoff, codeword selection inequality, adaptive weighted matching sweep, risk and energy loss implications, recovery, and finite threshold arithmetic. The quantum realization, subsampling argument, unitary transpose for general dimension, pure construction, localization and limits are written deductions. There is no end-to-end Lean proof of the main dichotomy.
* [Native and exact checks](native_prediction.py) include all 12 three-direction transpose identities, using Gaussian integer arithmetic, and the local engine on the full 16-dimensional states. The core ran the finite repair and a separate rational phase control with a [checked SHA-256 receipt](prediction-native/recovery-replay.out.json).
* [Pinching checks](pincheck.txt) directly test the operator identity on 64 adaptive trees. [Hybrid tests](hybrid.txt) use full states in dimensions 3 and 5 and exact binomial layer counts through dimension 4001. [Visual controls](visual.txt) were checked in a mock DOM. The rotating view uses three orthonormal projections of the normalized vectorization of $K^{12}$ on the first two row bits. The combined last coordinate contains both strings beginning with one. Those three normalized directions span all the displayed conditional vectors.
* All new files are inside this directory. No Lake builds. The study does not register new canonical results.

## 1. What the record forced

At least one transpose-related maximizing prefix has global prediction error on the order of the entire register after any sublinear number of Z reads. This follows without assuming a limiting spectral constant. In a different experiment where the observer can use compatible coordinates from both lists, a persistent excess above $1/e$ would force every allowed sparse predictor to have vanishing success at the stated accuracy. The [proof](Proof.md) specifies the quantifiers.

## 2. What it did NOT force

Even at the benchmark, global unpredictability in both descriptions is possible. In addition, the exact $r=3$ maximizing prefix and its conjugate by $X_1$ have identical individual bit marginals, all fair. The probability of bits zero and one both reading zero is respectively $3077944558933/9198529984740$ and $1521320433437/9198529984740$. The best forecast of bit one given bit zero therefore changes from copy to invert. These are two supplied maximizing signings in the same gauge orbit. Their Bayes risks coincide. The collision concerns the decoder orientation. If the full signing is provided this particular ambiguity is removed.

## 3. Exact minimum repair

With only the singleton marginal table as record on these two inputs, any exact decoder for the two possible next-bit forecasts must separate the inputs. One bit reporting whether the exact joint probability exceeds $1/4$ attains that minimum, verified by [both engines](prediction-native/repair.out.json). A single random outcome is insufficient for exact identification. Separately, the 7% loss frontier for the flat five-direction prefix has minimum 11 adaptive or 12 fixed reads. The dynamic program minimizes over all permitted trees or masks, and the minimum is attained by following minimizing branches. No claim of optimality for the general mixed measurement budget is made.

## 4. Next foundational reduction

Choose an independent set $I\sqcup J$ in the incidence cube with $|I|+|J|=M-o(M)$. The joint list $Z_I,R_J$ then commutes. Can a decision tree reading $o(M)$ of those bits on a maximizing prefix at $k=Mr$ achieve
$$
 \Pr\left\{\text{actual mistakes}\le C M(\log r)^\gamma/r\right\}\ge p_0>0
$$
for some fixed $C,p_0>0$ and $0<\gamma<1/10$, eventually in every odd dimension? One maximizing signing per dimension suffices. An affirmative answer would prove the unrestricted limit. Failure of this condition would only eliminate that proof route.
