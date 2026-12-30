# Which comparisons can acquire the history?

[Lean](Acquire.lean) · [Native controls](Acquire.obl) · [Finite audit](audit.py) · [Witnesses](data.json) · [Run log](replay.log)

An exterior observer may be allowed to inspect the changing target yet lack any direct access to the actors. What happens if even the inspections must come from the original pairing?

## 1 · The exact panel criterion

Use [the guarded action of Report 18](../../REPORT-18.md). Each **effective** step takes $x$ to $x+a$ when $B(x,a)=1$. In the finite case let $V$ be the full separated generated profile space of dimension $N\ge2$, with nondegenerate alternating binary pairing $B$. Every nonzero profile can be an actor. These are substantive hypotheses. The theorem grants an aligned, nondestructive comparison before and after each effective call against a fixed panel of profiles. It grants neither an execution clock nor the acquisition of these samples by the static pairing.

Write $A$ for the panel span and $K=A^\perp$ for the invisible subspace. Comparing to a basis of $A$ determines all readings against its span. Adjacent readings determine precisely the panel values of the actor by

$$ B(x,p)+B(x+a,p)=B(a,p). $$

Conversely the initial readings and the panel values of the successive actors reconstruct the entire observed sequence. The linear operation here follows from the generated profile model. This argument only needs access to the initial panel values, without knowledge of the entire initial point.

**Theorem A.** For a common chosen start, knowledge of the panel sequence, duration and complete partial action determines every feasible spelling iff $K=0$. In particular the minimum number of fixed comparison probes is $N$. For possibly infinite separated profiles replace spanning by separation, equivalently the absence of a nonzero invisible vector.

**Proof.** Separation recovers each actor. Otherwise take $0\ne d\in K$, choose $a$ hitting $d$, and put $c=a+d$. Then

$$a\,d\,c \qquad\text{and}\qquad c\,d\,a$$

both fix exactly the inputs hitting $a$ and missing $d$, and fail elsewhere. At $x=d$ the two target paths are $d,c,a,d$ and $d,a,c,d$. The panel misses the change between $a$ and $c$. The argument works simultaneously for every successful input. Any common admissible prefix and suffix preserve the collision, since the loops return to the same input. This last claim concerns passive panel readings on successful words. A protocol reporting the stage of a failure has additional observations.

[Acquire.panel](Acquire.lean) formally proves the equivalence even when the whole sequence is tested at every start using the unguarded running sums together with the guarded graph. The same necessity witness survives when only successful starts are tested. The formal proof uses the [pinned profile interface](../../realize/peers/origin/Origin.lean) and [actual graph definition](../../realize/spine/Two.lean). [Acquire.scan_iff](Acquire.lean) proves the exact conversion of equal panel traces to equal actor readings given equal starting readings. In the definition of `Exact` the quantifier over starts is universal. The necessity proof uses a pair indistinguishable even with that stronger access, while `readWord` gives sufficiency with one common start.

In the plane, different one-call words have different maps, and every feasible two-call word is uniquely specified at its length. A repeated actor has the entire corresponding hit set as domain. Two distinct actors $a,b$ have only $b$ as input and $a$ as output. Thus the mixed triple is minimal there. At $N\ge4$, choose $a\in d^\perp$ independent of $d$. The distinct commuting actors $a,a+d$ may already be interchanged at length two, on a common nonempty domain since the two functionals are independent.

**Known current target.** With $x\ne0$ known before a call and probes selectable accordingly, exact one-step recovery holds iff $K\cap x^\perp=0$. Every difference of two eligible actors lies in $x^\perp$, and any vector there translates the entire eligible set into itself. The optimum is $N-1$ probes. Extend $x$ to a basis of test profiles and use every basis member except $x$, since that missing reading is one by the promise. [Acquire.known](Acquire.lean) proves the criterion. Reusing this reduction requires an actual way to track $x$ and update the panel. A controller granted conditional preparation can use the recovered actor to update $x$ and issue a digit naming its index among $2^{N-1}$ eligible actors. To make this stream independently readable across arbitrary chunks it must also supply the necessary starting key or a translation rule.

### Closure and the physical premise

The exact augmented meaning in this model may be taken as the partial action and the sequence of projected actor values $a_i+K$, including its length. Composition composes the two partial functions and concatenates the sequences. If the observation contract suppresses both tapes and duration for globally impossible words, collapse those words to a single absorbing value. A predetermined word reversal reverses the sequence and takes the partial inverse. Thus equality of this record is stable under these specified operations. The current target's visible value suffices to convert any incoming actor sequence into target readings. Conversely a tape of consecutive target readings can be converted into the actor sequence when the first input reading is retained.

This is a construction using the original relation at each call. To implement it one must offer the previous and current comparisons together or provide a means to retain the earlier reading, make room for the digit, and bind its acquisition to the actual effective call. The algebraic reversal of the spelling gives no physical operation that restores a discarded code. Every adaptive procedure accessing only this panel transcript and final effect acts identically on the paired histories above, even if it uses nonlinear internal processing. An ability to interrogate a new profile outside $A$, observe changed hidden intermediates by an active intervention, or learn about the stage of a failure changes this model.

## 2 · Every full-effect fibre at length eight

In rank four fix any nonzero start $x$, end $y$ and missed direction $d$. There are **two different eight-call words** with singleton initial domain $\{x\}$, output $y$, and identical readings at every step against every probe in $d^\perp$. This covers each of the 225 complete singleton-domain effects and every proper panel separately.

The finite lemma used here is that distinct nonzero points are joined by a four-call path with a singleton initial domain, and a five-call such return exists at each point. [audit.py](audit.py) constructs a path for every pair and checks the entire partial action on all sixteen starts.

If $y\ne d$, choose $z\ne x$ missing $d$ and hitting $y$. Two independent equations give four options before excluding $x$. Use the four-call path from $x$ to $z$, the two alternative loops of §1 with $a$ hitting both $z$ and $d$, and the final actor $z+y$. If $y=d\ne x$, reverse the construction for exchanged endpoints. Each actor is a partial involution and the observed paths reverse together. If $x=y=d$, use the five-call return and the loops. The audit checks all 3,375 constructions on every original input, including zero, as well as the step readings of the actors and targets.

## 3 · How fast does the missing information grow?

Let $C_L(x,y;A)$ be the largest number of spellings of duration $L$ in one observed panel sequence, all with the **same singleton-domain full effect** $\{x\}\to\{y\}$. Here $x,y$ are any fixed nonzero points. Set

$$k=\dim K,\qquad R=K\cap A,\qquad n=2^k,\qquad m=2^{k-\dim R}.$$

**Theorem B.** For the finite full-profile model, $C_L(x,y;A)=\Theta(\lambda^L)$ as $L\to\infty$, where

$$
\lambda=
\begin{cases}
\dfrac n4\left(1+\sqrt{1+8/m}\right)&\text{some two probes in }A\text{ hit},\\
\dfrac n2\sqrt{1+1/m}&A\ne0\text{ totally isotropic},\\
n/2&A=0.
\end{cases}
$$

Consequently, with the entire panel tape, duration and effect supplied as side information, exact spelling still needs $\log_2\lambda$ additional worst-case bits per call asymptotically. This is a counting result. Indexing within the remaining class attains the conditional static rate. The ability to acquire those extra bits is a separate requirement. If the panel is the only access and $\lambda>1$, even unlimited memory fed only by those readings cannot recover the spelling.

| Rank-four panel dimension | Panel contains a hit | Largest ambiguity growth factor |
|---:|---|---:|
| 0 | No | 8 |
| 1 | No | $\sqrt{20}$ |
| 2 | No | $\sqrt8$ |
| 2 | Yes | $1+\sqrt3$ |
| 3 | Yes | 2 |
| 4 | Yes | 1 |

In general a maximal totally isotropic panel leaves $N/2-1/2$ bits per call. Two equally large panels need not expose equally much history.

### Proof by counting paths between visible cells

One observed target fixes a coset of $K$. Two successive targets $u,v$ determine one effective actor $u+v$ exactly when $B(u,v)=1$. Put the incidence matrix $T$ of this relation between any two visible cosets. Such matrices have size $n$. Zero may be included as a dummy point since it has no incident edge. The number of paths consistent with a specified sequence is bounded above by $n$ times the product of their Euclidean operator norms, by multiplying the matrices between all-ones vectors. This counts a superset of the required paths.

Conversely take any pair of cosets yielding the largest norm $\lambda$. Alternate them. The trace of $(TT^{\mathsf T})^j$ is at least $\lambda^{2j}$, so at some nonzero starting point $u$ in the first coset there are at least $\lambda^{2j}/n$ returns of length $2j$ under that one panel tape, for $j>0$. These yield distinct spellings with that fixed start. Before this segment use each member of a basis hitting $x$ twice, forcing the initial domain to $\{x\}$ and returning to $x$. Such a basis exists since a nonzero functional's hit set spans. Join $x$ to $u$ in four calls and $u$ to $y$ in four or five calls. The nonzero hit graph has diameter at most two and each vertex lies on a triangle. A shortest path padded with backtracks and at most one triangle realizes these lengths. The connectors are fixed for each batch of returns. This gives the lower bound at both parities with bounded overhead, including the required complete effect.

### Computing the largest norm

Write $K=R\oplus W$ with $W$ nondegenerate, so $|W|=m$. Choose coset representatives $p,q$ in $W^\perp$. With row and column offsets $u,v\in K$ the matrix is

$$
2T=J-(-1)^{B(p,q)}D_q S D_p,\quad
S_{uv}=(-1)^{B(u,v)},\quad (D_q)_{uu}=(-1)^{B(u,q)}.
$$

Here $J$ is all ones. The diagonal signs depend only on the radical coordinates. Orthogonality of distinct binary characters gives $S^{\mathsf T}S=(n^2/m)P$ for the orthogonal projector $P$ onto vectors constant along each radical coset. Indeed the inner sum vanishes unless the two column indices differ in $R$, when it equals $n$.

* If both signs are trivial, $T$ repeats the hit or miss table of $W$ in blocks of size $n/m$. The hit table has constant nonzero-row degree $m/2$ on nonzero points, hence norm $m/2$ for $m>1$, and is zero for $m=1$. The miss table sends the all-ones vector to $(m/2)(\mathbf1+e_0)$ and $e_0$ to $\mathbf1$. Its positive eigenvector gives norm $(m+\sqrt{m^2+8m})/4$, including $m=1$ by direct evaluation. A positive eigenvector bounds every eigenvalue in modulus by scaling the matrix to constant row sums. Trivial signs imply $p,q\in R^\perp\cap W^\perp=A$. Thus the larger miss table occurs exactly when $A$ contains a hit.
* If at least one sign is nontrivial, transpose as needed so $D_q$ is nontrivial. Then $JD_qS=0$ by cancellation over $R$. Hence $4T^{\mathsf T}T=nJ+(n^2/m)D_pPD_p$. If $D_p$ is trivial the two top eigenspaces intersect and the norm of $T$ is $(n/2)\sqrt{1+1/m}$. Otherwise their ranges are orthogonal and the norm is $n/2$. Exactly one nontrivial sign is attainable whenever $R\ne0$, by separation against a nonzero radical element and taking the other representative zero.

The miss-table norm with the block factor exceeds both alternatives. If $A$ is nonzero and totally isotropic then $R=A$ and the one-sign case wins. For $A=0$ only the ordinary hit table remains. This proves the formula.

### Verification boundary

Run `bash verify.sh` with the pinned interpreter in `B` and Lean 4.36.0. Six new Lean dependency checks cover §1. The native plane exercises eleven judgments and their individual reversals. The spectral theorem is a written proof. [The finite audit](audit.py) checks the power sums of squared singular values through order $n$ for all 1,837 ordered coset matrices over all 67 rank-four panel subspaces. Newton's identities make these exact spectral comparisons. [Saved data](data.json) include representative collision words and census sizes. None of these tests provides a scheduler, a writable register or a probability law.
