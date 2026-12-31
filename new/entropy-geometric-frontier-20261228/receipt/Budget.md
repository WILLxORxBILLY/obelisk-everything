# Information in a causal transcript

[Report 29](README.md) · [Lean statements](lean/Lean.md) · [Paths](path.json) · [Reconstruction](path.py)

## 1. What belongs to the experiment

Fix a finite attained space with a specified probability. Include the unknown law or chart $\Theta$ if random, the prepared word, and private sources. A causal controller uses only its acquired history, available readings and private state to decide what to issue. For one recipient expose, separately, the chosen operation, its address, the delay, success and reply, any authentication of provenance, and the receipt retained at the cut. Use their actual order. A commanded lag and a realized wait can be different fields. A silence or stop can be an observation. Pad terminated bounded paths by a distinguished empty symbol. There is no presumption of independence.

For a full tape $\mathcal F_j$ is the prefix through disclosure $Y_j$, starting blank. At each positive history $h$ use the actual conditional kernel
$$
 k_j(y\mid\theta,h)=\Pr(Y_j=y\mid\Theta=\theta,h).
$$
Posterior weights are the old weights times this kernel, normalized. These factors multiply along paths by conditional probability, even if earlier replies select later questions. They include the probability of selection. A fixed intervention has no selection likelihood about the old state. Its effect on subsequent response can be substantial. No component can silently change the question. Fix a target sign $X$ on the common space, for instance the original four-slide sign at zero. Apply the theorem separately to every desired delayed answer pulled back to that space. A score for a policy-selected answer concerns that random target alone. A simultaneous table of incompatible physical measurements is unnecessary and must not be inferred from the notation.

For a possibly nonbinary hidden law, the increment $I(\Theta;Y_j\mid\mathcal F_{j-1})$ is the expected posterior KL divergence from the preceding posterior in bits. This is the chain rule by substitution. It vanishes exactly when the kernel agrees across all surviving hypotheses and is all remaining entropy exactly for disjoint conditional supports. These are the precise tests for selection alone. Deterministic choice from the recipient's existing history, or a fresh independent random choice using only that history, has zero gain. A private history or privately observed input can change this conclusion. Authentication discloses the asserted provenance only when the relevant issuer contract is in force. Under a deterministic contract the support test reduces to constancy on attained fibres.

## 2. The two simultaneous budgets

Let $m_j=E[X\mid\mathcal F_j]$, $X=\pm1$, $d=|EX|$, $U_j=1-Em_j^2$, $C_j=Eg(m_j)$ and $r_j^2=d^2+U_j$. Then
$$
 r_{j-1}^2-r_j^2=U_{j-1}-U_j=E(m_j-m_{j-1})^2,
$$
$$
 C_{j-1}-C_j=E\,{\rm KL}_2\bigl({\rm Ber}((1+m_j)/2)
 \parallel{\rm Ber}((1+m_{j-1})/2)\bigr).
$$
The first follows by expanding the square and conditioning. The second follows by expanding the logarithms, omitting null terms. Both hold conditionally on each parent with its own depth. Both are zero precisely when this sign's posterior is unchanged. The information in bits is at least the variance gain divided by $2\ln 2$, by $-g''(x)=1/((1-x^2)\ln2)$ and the tangent remainder, sharply for small symmetric splits at zero. No reverse linear bound holds uniformly near a pure sign. Revealing a rare exception of probability $p$ costs $h_2(p)$ bits for variance $4p(1-p)$. The cumulative gains from blank are $V_j=1-r_j^2$ and $I(X;\mathcal F_j)=g(d)-C_j$. Joint entropy is $H(\mathcal F_j)+C_j$.

Write $T$ for sign multiplication, $P$ for the old fibre projection, $Q$ for a refinement. Then
$$
 D_P=PT(I-P)TP,\quad D_P-PD_QP=PT(Q-P)TP=((Q-P)TP)^*((Q-P)TP).
$$
On old coefficients the difference multiplies by the conditional squared change of prediction. Its expectation on the constant unit vector gives the first gain exactly. This is the F09 **signed** defect. On a balanced fibre the old signed copy is orthogonal to the visible coefficient. The product of $T$ with $2P-I$ is a quarter turn on their plane. Neither the pullback of a permutation nor a binary physical reflection is inferred.

For nonnested retained records $R,S$ use their joint refinement $J$. The variance decrease is the gain $R\to J$ less the gain $S\to J$, and likewise for information. Thus a zero net change can hide simultaneous acquisition and erasure. For example two independent equally reliable noisy copies conditional on a fair sign, with error strictly between zero and half, have the same individual scores and strictly improve together. Reversible undo requires separating the prescribed preimages at a common output. A single deterministic map needs at least the maximum fibre size in auxiliary codes and that many suffice by numbering the preimages locally. This elementary open-cut price does not guarantee repeated closed service. Sign entropy alone gives no such capacity bound for unrelated hidden labels.

## 3. Which disclosure prevents equilibrium?

There is a second prediction process
$$
 z_j=E[m_n^2\mid\mathcal F_j]
     =m_j^2+E\left[\sum_{i>j}(m_i-m_{i-1})^2\mid\mathcal F_j\right].
$$
Future differences are mutually orthogonal conditionally by the tower rule. Put $q=Em_n^2$, $c=(1+d^2)/2$, $e=q-c$. The entire shortfall from the December 21 sum splits exactly into a radial term and a nonnegative cost at each disclosure:
$$
 2f(c)-S_n-C_n=
 \left[2f(c)-f(c-e)-f(c+e)\right]
 +\sum_{j=1}^n E[f(z_{j-1})-f(z_j)] .
$$
Indeed $z_0=q$, $z_n=m_n^2$, $r_n^2=c-e$. Concavity and conditioning give positivity of each expected difference, with zero exactly when $z$ did not change. Thus a reader can acquire the sign while adding no dispersion charge, or can disclose in advance where a later sign measurement will be precise without learning the sign yet. For the latter, disclose an independent gate that will reveal a fair sign only when open. For the former, reveal a fair sign completely. The attribution uses the whole specified future policy.

The [series](Equilibrium.md) gives the sharp quadratic lower estimate
$$
 2f(c)-S_n-C_n\ \ge\
 \frac{2e^2+\sum_j E(z_j-z_{j-1})^2}{12\ln2}.
$$
Here the quadratic coefficient comes from $-f''\ge1/(6\ln2)$. It is locally sharp for the Jensen terms near zero. For the radial term alone the sharp coefficient at fixed $c<1$ is $-f''(c)$ by even expansion in $e$ with all higher contributions nonnegative, and the limit at zero displacement. The sum of squared innovations is $\operatorname{Var}(m_n^2)$. With the [return moments](../carrier/README.md) $b_j=E[(1-m_n^2)m_n^j]$, it equals $qU_n-b_2$. When $U_n>0$ it is also $U_n(q-W)-b_1^2/U_n$ with $W=b_2/U_n-(b_1/U_n)^2$. Thus the second process accounts for the missing fourth moment. $W$ alone generally lacks the first tilted moment.

At unrestricted equality the remaining conditional variance bill at **every** prefix must be exactly $c-m_j^2$. Conversely this identity through the terminal cut gives equality. Overshoot on one attained branch is irreversible under retention. Given an intermediate prefix the best weighted completion is [the constrained equilibrium](Equilibrium.md). With already committed names replace $c$ by their required terminal squared magnitudes in the branch test. At the exact finite optimum those are one on flats and $(55/64)^2$ on active names. The identity tests an achieved optimum. Existence of a deterministic completion from an arbitrary prefix needs feasible integer splits. In this packet a prefix in one active name with counts $(p,q_-)$ can be refined to the optimum exactly when
$$
 (p,q_-)=u(119,9)+v(9,119),\qquad u,v\ \text{nonnegative integers}.
$$
Necessity follows by reducing both allowed ratios. Sufficiency follows by grouping the indicated numbers of each sign, given individual access. Equivalently both components of the inverse with numerator matrix $(119,-9)$ and $(-9,119)$ and denominator 14080 must be nonnegative integers. For example two balanced children of size 256 each admit completion, whereas a balanced child of size two already forbids it. The two records can have identical present sign information. This is an operational obstruction invisible to the continuous geometry.

## 4. Actual paths in the atlas

[The data](path.json) use the prescribed 512 phases at each address and all 286 unchanged flat names. Every flat is silent after the name. On active address $k$ write $b_i$ for the actual minus bit and $E_i,Z_i$ for the [mark and optimal receipt](Equilibrium.md). The supplied script has private same-start access with restoration. Release the direction index $o=b_{i+1}$ of the $b_i$-controlled toggle, then address $k\oplus(2^o b_{i+3})$, then lag $j=2+3b_{i+7}$. Answer with the XOR of membership at that address after the toggle and the sign bit $b_{i+j}$. Finally issue $E_i$. These are comparison formulas on available inputs. They use the specified access and require no intervening redraw. The schedule is an experiment, with no proposed new command.

The quiet channel uses a fixed command and releases $Z_i$ in the answer field. Its variant returns $E_i$ too. Another policy makes $Z_i$ the authenticated choice between two successful operations, with a constant success reply. A last policy releases $b_i$ outright. In these four examples the disclosed address repeats $k$ and the delay is zero. Choice and quiet attain the same final geometry with different causal charges. Disclosing both code and mark leaves no sign uncertainty. The data give exact rational gains, the field-by-field tree at address zero, and numerical entropy readings. Other addresses use the same code with address coordinates translated.
