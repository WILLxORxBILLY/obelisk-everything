# Unbounded one-step dimension for a single noncommuting output

There is a fixed two-vertex experiment with **one 12-dimensional quantum state** at the stop and rate one bit per update, such that no finite dimension cap in the one-step optimization gives that rate, even as tolerance goes to zero. There are six commands per destination. Every command is legal at both vertices. The requested state depends on the command and the predecessor sign $s$. The destination is readable. No one receives the command or predecessor as side information.

This strengthens [the menu obstruction](Dimension.md). Simply appending a randomly chosen question to a classical sample would not suffice, by the classical formula and [finite partition construction](Flow.md). The off-diagonal entries below certify products of operators in **any** common dilation. This is a mathematical family of quantum outputs, with no extension of the native judgment language.

## A completely specified experiment

Use the alphabet $0,\ldots,5$ and ordered list of words
$$
 \mathcal W=(\varnothing,0,1,2,3,4,5,01,02,03,04,05).
$$
Use amplitudes $c_\varnothing=5/6$ and $c_x=1/6$ otherwise. Write $y^*$ for reversal. The real moment $f(w)$ is zero on odd lengths. On even lengths delete all zeros. The remaining list on the entries we use has length at most three. Its moment is

* one on the empty list and $1/\sqrt5$ on a singleton,
* one on a repeated pair and zero on a distinct pair,
* $1/\sqrt5$ on a triple with a repetition and $-2/(3\sqrt5)$ on a distinct triple.

For $x,y\in\mathcal W$ set
$$
 B_{xy}=c_xc_y f(xy^*),\qquad (D_a)_{xy}=c_xc_y f(xay^*),\qquad \sigma_{s,a}=B+sD_a .
$$
In particular $[B,D_0]_{\varnothing,0}=5/54$, so even the two states for command zero do not commute. The means are constant. [Exact check](words.py) gives mean rank ten and signal ranks five or eight. This is not an example with faithful signals.

## Attainment in the limit

Use the finite projection sequence, permutation sum and sign doubling of [Dimension](Dimension.md). In normalized trace the balanced involutions $S_0,S_1,\ldots,S_5$ have $S_0$ central in their generated algebra, and $S_i=S_0\operatorname{diag}(R_i,R_i)$ for $i>0$, with $\sum R_i=\ell I$, $\ell\to\sqrt5$. Let $U_x$ be the ordered product of the $S$'s, empty product identity. The normalized traces of the words above tend to $f$. Odd traces vanish. Even products drop the common sign. The singleton and distinct pair traces are $\ell/5$ and $b=(\ell^2-5)/20$. By cyclicity any triple with a repetition reduces to a singleton. Permutation symmetry makes every distinct triple have the same trace $q$. Multiplying $\sum R_i=\ell I$ on the left by a distinct pair gives $2\ell/5+3q=\ell b$ in normalized trace. This proves the table.

In dimension $N$ use signals $(I+sS_a)/N$. Same-letter supports are orthogonal and the maximum Holevo information is exactly one since each signal has entropy $\log_2 N-1$ and a fair sign averages to $I/N$. Use the **one** isometry
$$
 v\longmapsto\sum_{x\in\mathcal W} c_x|x\rangle\otimes U_x v .
$$
It is isometric since the squared amplitudes sum to one. Discard the second factor at the terminal read. Entrywise convergence to the states above proves positivity, normalization and vanishing worst-case trace error in fixed output dimension. The [one-step law](HiddenQuantum.md) at identical destination rows gives rate one. The origin term alone supplies the converse.

## Why no finite optimizer exists

Suppose a finite exact witness has maximum information one. As in [Dimension](Dimension.md), take a uniform prior. The six averaged states must coincide with some $K$. On its support $K>0$ and the signals have form $(I+sS_a)K$ with self-adjoint unitaries $S_a$ commuting with $K$. No relations **between** these unitaries are assumed.

Dilate the common decoder with component maps $V_x$ into an arbitrary environment, $\sum V_x^*V_x=I$. Put $Y_x=V_x\sqrt K/c_x$. Comparing diagonal means gives $\|Y_x\|_{\rm HS}=1$. Comparing half differences gives
$$
 \operatorname{Tr}(Y_x S_a Y_y^*)= f(xay^*).
$$
Whenever the right side is one, the squared Hilbert–Schmidt distance between $Y_x S_a$ and $Y_y$ vanishes. In particular
$$
 Y_a=Y_\varnothing S_a,\qquad
 Y_{0i}=Y_0 S_i=Y_i S_0\quad (1\le i\le5).
$$
These are the sixteen saturated entries. We cannot cancel $Y_\varnothing$ yet. This is where a mere list of word moments could give a spurious finite representation.

Write $D=Y_\varnothing^*Y_\varnothing$. The displayed relations give $Y_x=Y_\varnothing U_x$ using the written order. Isometry completeness and commutation with $K$ imply
$$
 K=\sum_x c_x^2 U_x^*D U_x,\qquad
 25(D-K)=-\sum_{x\ne\varnothing}U_x^*(D-K)U_x .
$$
The norm of the right side is at most $11\|D-K\|$. Thus $D=K$. The empty component is injective and the two paths to $0i$ force $S_0 S_i=S_i S_0$.

Finally $B_{ij}/(c_ic_j)$ for singleton words is the Gram table $\operatorname{Tr}(K S_i S_j)$, since $D=K$. Hence
$$
 \operatorname{Tr} K\left(\sum_{i=1}^5 S_i-\sqrt5 S_0\right)^2=0.
$$
Faithfulness forces the operator identity. On the nonempty positive sector of $S_0$ all five involutions restrict to involutions. Their ordinary traces are integers whose sum would be $\sqrt5$ times the sector dimension. This contradicts [the integer lemma](Bloch.lean). Compactness of states and channels at fixed dimension rules out bounded-dimensional approximations with vanishing error and capacity tending to one. This concerns the one-step auxiliary, not the finite device at a given horizon.

## Audit

The projection sequence is the same adaptation of [Dykema, Paulsen and Prakash](https://arxiv.org/abs/1709.05032) as in the menu case. The coherent output and heavy empty component transfer the obstruction to one decoder. [Run](words.sh) from the integration directory with the same B as [before](Hidden-audit.md). [Receipt](../logs/words.txt).

* [Rational and quadratic-field checks](words.py) construct the entire table, use exact Schur complements for positivity, and verify the commutator, sum relation and saturation entries.
* [Lean](Words.lean) checks the injection cancellation and weight arithmetic. The [earlier replay](../logs/bloch-replay.txt) includes the integer descent. The operator argument is a written proof.
* [Native controls](Words.obl) number words from zero in displayed order. Cases are the six empty extensions, then five $0,i$ paths, then five $i,0$ paths. Read the source x, appended letter a and endpoint y in little-endian bits. These are the sixteen specified products only. The same endpoint records are shared by both paths. Coverage checks determinism and inversion given the actual letter, with failures for missing fields. Each reversed judgment was rejected. This certificate does not grant the terminal decoder the path, nor does the native checker prove a matrix identity.

## Full-rank corollary

Even for **faithful noncommuting** single outputs no dimension bound depending only on alphabet and output sizes can hold. Replace every target by $(1-\epsilon)\sigma_{s,a}+\epsilon I/12$ with $0<\epsilon<1$. The commutator is scaled by $(1-\epsilon)^2$. Composing the limiting witnesses with this depolarizing channel keeps their cost one, so the rate stays one. By the [faithful correction](Flow.md) even the exact-output infimum is one for each fixed positive noise. If one cap worked along any sequence of noise levels tending to zero, taking a diagonal sequence with vanishing errors and excess costs and passing to a bounded-dimensional compact limit would give a forbidden exact witness at zero noise. Thus for each proposed cap all sufficiently small positive noise levels defeat it. This does not exhibit one fixed faithful instance with no finite optimizer.
