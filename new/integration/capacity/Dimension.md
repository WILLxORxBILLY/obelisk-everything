# A finite menu whose optimal one-step dimension is unbounded

There is **no universal finite auxiliary dimension bound** in the strongly connected finite [quantum menu theorem](HiddenQuantum.md), even allowing a bound depending on the particular menu. Here one fixed finite menu has infimum one bit and no finite-dimensional optimizer. This is a statement about arbitrary terminal questions. It does not establish unbounded dimension for the particular single two-qubit output of [Bloch](Bloch.md).

The construction adapts the projection-sum obstruction behind [Dykema, Paulsen and Prakash](https://arxiv.org/abs/1709.05032). The extra sign balances both origins and the joint tests force the relevant sector to be invariant. The proof below includes the construction.

## What the experiment requests

There are two vertices, interpreted as signs $s=\pm1$. A letter $(j,a)$ sends either vertex to $j$, with $a\in\{0,1,\ldots,5\}$. All letters are legal. At a stop the current vertex is available. The hidden sign $s$ is the predecessor. The terminal menu has five questions $k=1,\ldots,5$, each asking for a pair of signs $(x,y)$. The law on input $(s,a)$ is
$$
 p_k(x,y|s,a)=\frac{1+s x g_{a0}+s y g_{ak}+xy g_{0k}}4 ,
$$
where the symmetric table has $g_{aa}=1$, $g_{0k}=1/\sqrt5$ and $g_{ak}=0$ for distinct positive indices. These are probabilities. In particular $x=s$ if $a=0$ and $y=s$ if $a=k$. The remaining cases are strictly positive since $2/\sqrt5<1$.

Only one question can be asked. For quantum targets use diagonal states of these laws, with any fixed unitary basis change per question. Choosing different bases can make the output states noncommuting while leaving this same menu equivalent by question-dependent terminal processing. The information in a simultaneous list of five answers is never supplied.

## One bit suffices as an infimum

Construct five orthogonal projections (each self-adjoint and idempotent, not assumed mutually orthogonal) on finite spaces with sum $\alpha I$, starting with five identities and $\alpha=5$. To iterate, write $W:\bigoplus_i\operatorname{ran}P_i\to H$ for addition of the five components. Then $WW^*=\alpha I$. The projection $Q=I-W^*W/\alpha$ onto $\ker W$ has diagonal compressions $(1-1/\alpha)I$ on every summand. Scale the restrictions of $Q$ from the summands by $(1-1/\alpha)^{-1/2}$. They are isometries into $\ker W$ and their range projections sum to $\alpha/(\alpha-1)$ times identity there. Complement the five range projections. Thus the next scalar is
$$
 \alpha'=5-\frac{\alpha}{\alpha-1}.
$$
It decreases from 5 towards $(5+\sqrt5)/2$ by the fixed-point equation and monotonicity on this interval. The spaces are nonzero since $\dim\ker W=(\alpha-1)\dim H$.

Take the direct sum over every permutation of the five projections, giving symmetry in normalized trace. Let $R_k=2P_k-I$ there. Double the space with balanced signs, setting $S_0=\operatorname{diag}(I,-I)$ and $S_k=\operatorname{diag}(R_k,-R_k)$. Then
$$
 [S_0,S_k]=0,\quad \sum_{k=1}^5 S_k=\ell S_0,\quad \ell=2\alpha-5.
$$
All odd products have zero normalized trace. The pair moments $g^{(\ell)}_{ak}=\operatorname{tr}(S_a S_k)$ have unit diagonal, $g^{(\ell)}_{0k}=\ell/5$ and distinct-positive entries $(\ell^2-5)/20$. The last two follow by squaring the sum and using symmetry. As $\ell\to\sqrt5$ these converge to the requested table.

In total dimension $D$ take states $(I+sS_a)/D$. The two origins for each letter are orthogonal. Joint measurement of $S_0,S_k$ gives exactly the displayed formula with the current pair moments, since odd traces vanish. Every input entropy is $\log_2 D-1$, so the Holevo capacity is at most one and equality holds by taking both origins uniformly at a single letter. Hence the limit of the one-step optima is one. The reverse lower bound also follows just from having to read the vertex.

Even exact terminal laws can be used in a sequence of near optimizers. For each input and question, zeros in the limiting table are forced by $a=0$ or $a=k$ and are already zero in the approximants. All remaining target entries are bounded away from zero over this finite menu. Consequently $p-(1-\epsilon)p^{(\ell)}$ is entrywise nonnegative for some $\epsilon\downarrow0$ independent of input and question. Add an orthogonal branch with probability $\epsilon$ storing the whole input pair, answering by the normalized residual distribution. Capacity is at most $1+\epsilon\log_2 12$. Orthogonality is preserved.

## No finite dimension attains the limit

Suppose an exact witness has maximum Holevo information one. Take uniform $s,a$. Conditional on $a$ the sign contributes one bit by orthogonality. Thus all the averages $(\tau_{+,a}+\tau_{-,a})/2$ equal the same $K$. Restrict to its support. The orthogonal decompositions provide self-adjoint unitaries $S_a$ commuting with $K$ with $\tau_{s,a}=(I+sS_a)K$.

For question $k$ the first output is deterministic on both sign supports at $a=0$. Its two marginal effects must therefore be the spectral projections of $S_0$ on this support, by positivity of both the effect and its complement. Likewise the second effects are the spectral projections of $S_k$. Joint sharp marginals commute, since each joint effect is bounded by both of its marginal projections and summing recovers the marginals. Hence $[S_0,S_k]=0$. Taking the difference of the two input expectations for any $a$ now gives $\operatorname{Tr} K S_a S_k=g_{ak}$, also for $k=0$ via the first marginal.

These moments imply
$$
 \operatorname{Tr} K \left(\sum_{k=1}^5 S_k-\sqrt5 S_0\right)^2=5-10+5=0 .
$$
Faithfulness gives the operator identity. The positive sector of $S_0$ is nonempty and invariant under every $S_k$. There the ordinary trace of their sum is an integer, yet it equals $\sqrt5$ times a positive integer. This is impossible. The arithmetic obstruction is [checked in Lean](Bloch.lean).

For any fixed dimension cap, pad to the cap and pass to a convergent subsequence of states and terminal POVMs. Orthogonality, moment constraints and Holevo capacity are continuous in that finite dimension. A bounded-dimensional sequence with vanishing error and capacity tending to one would therefore attain the impossible optimum. This proves unboundedness even for the approximate formulation. Both destinations have exactly the same local problem, so the conclusion pertains directly to the one-step optimization defining the reversible rate. It does not claim a lower bound beyond the already established exponent on the size of the entire time-dependent device.

## Finite verification

From new/integration run **bash capacity/bloch.sh** with B set as in [the earlier replay](Hidden-audit.md). [Receipt](../logs/bloch-replay.txt). [Lean](Bloch.lean) checks the integer trace impossibility, the coefficient identities, the flag split and the nonzero commutator entry. [Native](Bloch.obl) uses the 16 cases in lexicographic order of sign bits for the two command coordinates, side and flag sign. Bits encode minus signs by one. The origin is ambiguous at a fixed flag across commands. At a fixed command it is forced. Either command coordinate alone fails. For the two outputs selected sign and origin, share one product of side with the XOR of the command bits. Adding this product to the first command bit gives the selected sign. XOR with side and flag sign gives the origin. At least one product is necessary since the selected bit on first input zero is AND of side and second input, which is not affine. The derived sign is a construction check, never an extra decoder input. All assertions and their individual reversals are checked. Analytic entropy and operator steps remain written proofs.
