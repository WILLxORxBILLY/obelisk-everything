# The optimized doubled-cube pair shell has exponent 1/2

For every positive integer r, put m = 2ʳ and n = 2m. For the alternating form with zero diagonal blocks and cube adjacency between the two copies of the r-cube,

$$
\boxed{\frac{1}{4\sqrt r+2}\le G_2(B_r)\le \frac{2}{\sqrt r}.}
$$

The exponent is sharp. The leading constant and the optimal distributions are open. The old upper bound was $(3/r)^{1/4}$. The new proof changes the upper estimate and supplies a complete product-state lower proof in the same finite model.

[Interactive figures](explore.html) · [Lean 4.36.0 receipt](lean.txt) · [Signed theorem](Signing.lean) · [Optimization](Optimum.lean) · [Session coverage](coverage.txt)

![Logarithmic bounds](bounds.png)

## What changed after the session review

The screening window ran from 2026-12-17 07:13:41 to 2026-12-18 07:13:41 UTC. The local rollout inventory contained 370 plain and 330 compressed files across live and archived folders. The time and thread-index filters selected 64 plain files, including continuations. These corresponded to 63 thread IDs, 37 ordinary and 27 agent threads, with no unmatched IDs against the read-only thread index at the snapshot. Compressed files were outside the window. The scan checked user and assistant messages and tool requests for related terms, with manual examination of relevant passages. This was a screen across local activity. It did not reverify all the mathematics in those sessions. [Coverage](coverage.txt) lists shortened IDs, activity counts and keyword flags. [Scanner](scan.py) uses the local live index, which may change after this snapshot.

The v7 integration thread ending in 8ab185fe reported that the pair witness compiled. The [registered Pair module](../../../../../../../../obelisk-v7/ObeliskV6/Analysis/Information/Pair.lean) and WALL entries for Cube.codegree and Cube.signedEstimate were checked directly. The session ending in f5beb57b emphasized what aggregate fourth moments miss in a different transport problem. Its constraints do not imply this result. Other Gram and Schatten hits involved different objectives. I found no independent recent proof of this exponent. The new step here is the local fourth moment of a **dual test matrix**, followed by spectral clipping and restriction back to the support.

## Model and formal boundary

Use one qubit per left label. For each left label x use $P_{L_x}=Z_x$. For each right label y use $P_{R_y}=\prod_{x\sim y}X_x$. The adjacency relation means Hamming distance one. Pairs use $P_iP_j$ on commuting inputs and $iP_iP_j$ on incident inputs, with the letter i in front denoting the imaginary unit. The two orientations differ at most by a sign. The independent choices of signs absorb the orientation.

The three equal descriptions are the signed Hermitian operator norm maximized over signs, the supremum of absolute signed Rayleigh expectations, and the supremum over unit vectors u of

$$
\sum_{ij} q_{ij}|\langle P_i u,P_j u\rangle|.
$$

Optimize each by taking the infimum over probability laws on distinct pairs. Lean uses ordered probabilities with zero diagonal. Summing the masses of the two orientations recovers an unordered law because the absolute correlations are symmetric, and any unordered law lifts by orienting each pair. The original sign maximum equals the third expression by choosing a sign independently for each real expectation. Repeated orientations can be aligned for the same state.

[Signing.lean](Signing.lean) proves reality of the normalized expectation, exact sign alignment, equality of the two variational suprema and the optimized signed bound. [Optimum.lean](Optimum.lean) proves the two displayed finite inequalities and $1/6\le\sqrt r G_2\le 2$ with genuine infimum and supremum definitions. The proof uses no hypothesis supplying the unknown optimum or any witness estimate. The operator-norm interpretation via Hermitian Rayleigh quotients and transfer to other representations via the [earlier paired-word argument](../../complex-pair-shell/README.md) are written bridges. No new representation-independence theorem is claimed in Lean.

## Upper proof

[Pauli.lean](Pauli.lean) constructs the complex bitstring operators. Use the real Gram H of $P_i u$ on the left and $iP_j u$ on the right. Let M retain only the cross blocks, and let $P=H-M$. Nonincident cross expectations are real and incident ones are imaginary, by changing the summation variable by the right flip. Consequently M vanishes off the edge support and its absolute entries on edges equal the desired absolute correlations. Both $P+M$ and $P-M$ are positive semidefinite by negating the right vectors, and $\operatorname{tr}P=n$.

[Sharp.lean](Sharp.lean) proves the following estimate for any such support with codegree at most two. Let A be any real symmetric matrix on the support with each row of Euclidean norm at most one. For each i,

$$
(A^4)_{ii}=\sum_j (A^2)_{ij}^2
\le 1+2\sum_k A_{ik}^2\sum_j A_{kj}^2\le 3.
$$

The diagonal term costs at most one. For distinct i and j, at most two common neighbors contribute to the sum defining $(A^2)_{ij}$. This is exactly where the codegree hypothesis enters.

Clip the eigenvalues of A to $[-1,1]$, giving B. In its eigenbasis, $P\pm M\succeq0$ implies $|M'_{ii}|\le P'_{ii}$, so $\operatorname{tr}(BM)\le n$. For $R=A-B$, the scalar inequality $(|x|-1)_+^2\le x^4/16$ gives

$$
\sum_j R_{ij}^2=(R^2)_{ii}\le(A^4)_{ii}/16\le 3/16.
$$

Mask R to positions where M is nonzero and multiply by two. This remains an admissible trial, and masking preserves its pairing with M. The finite supremum D of $\operatorname{tr}(AM)$ over trials satisfies $D\le n+D/2$, hence $D\le2n$. This proof avoids any limit of matrix completions.

Use $A_{ij}=\operatorname{sgn}(M_{ij})/\sqrt r$ with sign zero at zero. The degree bound makes it admissible. Dividing by nr gives the upper bound on the uniform directed edge law. It applies to every state and signing of that law. It need not hold for every law. For example, a point mass on a left-left request has value one.

## Lower proof

[Spin.lean](Spin.lean) builds three normalized states. The all-zero state covers each left-left request with absolute value one. The all-plus state does the same for right-right requests. For all mixed pairs use the product of the spinor

$$
\frac{(1+t,\ s+it)}{\sqrt{2(1+t)}},\qquad
s=\sqrt{1-1/(2r)},\qquad t=1/(2\sqrt r).
$$

The Bloch coordinates are $(s,t,t)$. Expanding the finite tensor sum gives absolute value $ts^{r-1}$ on incident mixed pairs and $ts^r$ on other mixed pairs. Bernoulli gives $s^{2r}\ge1/2$, so $s^r\ge1/2$. For every request the first two absolute values plus $4\sqrt r$ times the third cover one. Integrating against **any** law gives $1\le (2+4\sqrt r)g(q)$. This also handles r = 1.

## Verification and reproduction

Run from this folder with the shared read-only cache. Each invocation in the loop checks a single file and writes its object here. The checks used zero Lake builds. [Probe](Probe.lean) imports Obelisk, uses recovery and checks the registered overlap bound. The theorem files use that actual bound via Cube.strongMatrix. The [receipt](lean.txt) contains only propext, Classical.choice and Quot.sound.

~~~sh
bash finalcheck.sh > lean.txt
bash replay.sh > replay.txt
python3 -Werror draw.py > visual.txt
node test.js >> visual.txt
sips -s format png bounds.svg --out bounds.png
~~~

[Canon and closed results](canon.txt) · [Native and local replays](engines.txt) · [New two-row replay](rank37.txt) · [Old marked control](marked.txt) · [Walsh controls](walsh.txt) · [Cube checks](verify.txt) · [Stationary counterexamples](stationary.txt) · [Six-mode cut](obstruction.txt) · [Visual checks](visual.txt).

The shared-port counterexample forbids inferring a global Gram model from local triples alone. We construct it from a common state. The Walsh rival has different cross comparisons. The stationary and cut fixtures concern other fourth-moment inequalities. No commutation-only or cube-mixture domination principle is used. The rendered graph displays bounds capped at one, which follows directly from unit norms. The numerical checks use NumPy to test 80 signed blocks, including uniform signs, with both row and column checks on the cross block. They illustrate the proof. The interaction test uses a simulated DOM.

## 1. What the record forced

The doubled-cube commutation pattern, complex normalization and independent sign optimization give $G_2=\Theta(r^{-1/2})$. The earlier $W_2\ge1/\sqrt{29}$ now gives $W_2/G_2\ge\sqrt r/(2\sqrt{29})$. Strict separation follows for $r\ge117$. The first actual separation may occur earlier.

## 2. What it did NOT force

Retain the dimension, full binary rank and the bit $[W_2\ge1/\sqrt{29}]$. For r = 37 the cube and identity matching agree on this record. The cube adjacency squares to the identity over the binary field since each flip squares to identity and distinct flips cancel in pairs. The matching is already the identity. The cube has $G_2\le 2/\sqrt{37}<1/3$. In the matching, one qubit per matched pair and a product state with Bloch coordinates $(1,1,1)/\sqrt3$ cover every pair by at least $1/3$. This also supplies the vector floor by the earlier comparison. These matching and rank deductions are written, and the engine receives their target bits. The record omits the edge support. No future observations are permitted in this two-case test.

## 3. Exact minimum repair

For the binary target $[G_2\ge1/3]$ on those two inputs, zero additional bits fail by the collision. The bit asking whether the first vertex has degree one attains the minimum. Return that bit. [Local recovery](small/collision.out.json) and [checked native replay](small/paired-replay.out.json) verify the supplied table. The minimum concerns these two cases only.

## 4. Next foundational reduction

Determine the asymptotic constant, starting with whether the edge law is asymptotically optimal. Write $g_E$ for its value. Does $\sqrt r (g_E-G_2)\to0$? Cube symmetries permit averaging a law within each pair orbit by convexity. They preserve Hamming distance, so they cannot remove the nonedge orbits. A proof of optimality needs a state mixture controlling those orbits too, or an explicit competing distribution with a smaller leading constant.
