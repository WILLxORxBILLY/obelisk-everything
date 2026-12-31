# 44 · When does a transfer force its own receipt?

[Question and interface](REPORT-43.md) · [Dynamics and the actual twins](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1de3bbdb966de3ddeae707baa2409192584df6bf/new/dynamical-grounding/Sites.md) · [Lean reduction](aperture/Omission.lean) · [Countermodels](evidence/ap-omit.txt) · [Source snapshot](heads-49.tsv)

**The two banks can be forced to change together without stipulating a diagonal actor.** The test uses counterfactual operations. In a fixed circuit with $k$ turns transmitting rank $k$ between two orthogonal copies, measure the transfer and the transfers obtained by omitting any $k-1$ of those turns, one at a time. Reciprocity of these maps is necessary and sufficient for **every** elementary turn to add the same profile to both banks. The omitted actors need never be identified. A stationary output on a single preparation is far too little evidence. Even the complete unperturbed transfer on every input can be too little.

This answers a question about the internal structure of a declared implementation. The bare register does not assert the two-bank implementation, its minimality, access to omissions, physical site fidelity or the occurrence of a next step. Below, each has a separate test.

## 1 · What a hit can witness without an event label

On binary profiles let $B$ be the alternating comparison. With $y=T_vx$,

$$d=x+y=B(v,x)v,\qquad B(x,y)=B(v,x)^2=B(v,x).$$

Thus the before and during values of **one** authoritative recipient give a one-bit test of an effective turn and, on a hit, recover the actor profile by disagreement. They need no actor address. Silence, bypass and a completed double turn all give zero at a terminal cut. Even a perfect profile decoder does not distinguish two physical occurrences of the same profile. This is already the limit of the inference from F18 alone.

For a smallest positive example take the plane $B(a,b)=1$. In one world a turn at $b$ produces $b+a$ and the reader sees that value. In the other the intended recipient stays at $b$ and an equal shadow undergoes the turn with the reader attached to it. A reader that follows the changed channel sees identical comparisons, with arbitrarily many subsequent interventions mirrored. Swapping the role of the channels intertwines the updates. A third world can compute the same pure response on a copy. These worlds disagree on the intended port. Two swappable roles are minimal for this substitution, and dimension two is minimal for a nonzero alternating comparison. A permanently attached before/during tap excludes the substitution by hypothesis or separates it in evidence.

At the **rational PairFold** boundary use the uniform table of Report 43. A fold followed by delivery, delivery from the unchanged input without a fold, and two separate commits with an unobserved intermediate cut can give the very same table, scalar, occupancy and future responses. This remains true with an open flag if it too can be advanced independently. Even off stationarity an emulator with access to the current table can compute the true next value elsewhere. No consequence of F1–F22 equates a particular physical fold with a receipt. Fusing the first capture saves the shutter distinction under that commit alphabet. It does not prove that alphabet is realized.

## 2 · An independent structural test

Work over $\mathbb F_2$ with a finite separated alternating bank $V$ and two copies with the **sum** pairing. Feed $(x,0)$. A fixed straight-line circuit consists of $k\ge1$ F18 turns with arbitrary actors $w_i=(a_i,d_i)$. The output map $C$ is the final second component. It is reciprocal if $B(y,Cx)=B(x,Cy)$ for all $x,y$. An omission $C_{-i}$ replaces just turn $i$ by identity. All others, including their actors and order, stay fixed. The experiment needs access to those actual interventions or a verified circuit description. A label indicating that something was suppressed cannot establish this premise.

**Rigidity theorem.** Suppose $\operatorname{rank} C=k$. For any one index $j$ the following are equivalent.

1. $C$ and all $C_{-i}$ for $i\ne j$ are reciprocal.
2. $a_i=d_i$ for every $i$.
3. Every elementary step preserves the sum of the two live profiles on every input.

If the omission maps arrive unordered, it suffices that they cover $k-1$ distinct gates and every tested map passes. Testing fewer cannot certify the result uniformly. This is a minimum in this single-omission reciprocity test model. An arbitrary detector with internal access need not pay for those interventions.

**Proof.** Let $A,D$ have the two lists of columns. Write $A^*x=(B(a_i,x))_i$ and similarly for other lists. Let $N$ be strictly lower triangular with $N_{ih}=B(a_i,a_h)+B(d_i,d_h)$ for $h<i$. A gate fires with coefficient $t_i$ from the initial test plus all earlier contributions. Thus

$$t=A^*x+Nt,\qquad H=(I+N)^{-1},\qquad C=DHA^*.$$

Each turn adds at most one direction to transmission. The rank hypothesis is saturation of that lower bound. It makes the columns of $A,D$ and of $R=DH,\ S=AH^t$ independent. In particular all are nonzero.

$S_i$ is the first projection of $w_i$ pulled through the inverse prefix, since $t_i=B(S_i,x)$ and the prefix preserves the pairing. $R_i$ is its second projection after the remaining suffix. Indeed perturbing the coefficient at gate $i$ by one changes the whole coefficient vector by $He_i$. Comparing the two actual executions therefore gives

$$C+C_{-i}=R_i B(S_i,-).$$

A nonzero binary rank-one map of this form is reciprocal precisely when $R_i=S_i$. To see it, compare the two products $B(R_i,y)B(S_i,x)$ and $B(R_i,x)B(S_i,y)$ and choose probes hitting each factor. Thus the tests give $R_i=S_i$ except possibly at $j$.

Full reciprocity gives the equality of maps

$$R A^*=C=C^*=S D^*.$$

Whenever $B(d_j,x)=0$, replace the right-hand $S$ by $R$ since the exceptional coefficient vanishes. Independence then gives $B(a_i,x)=B(d_i,x)$ for **all** $i$. In particular the functional of $a_j$ vanishes on the kernel of that of $d_j$. Both are nonzero, so over the binary field they agree. Hence $a_j=d_j$. Now put $x=d_j$. Self-silence gives the kernel premise, so **every other actor is orthogonal to $(d_j,d_j)$**. Pulling this actor backwards and pushing it forwards leave it unchanged. Therefore $R_j=S_j=d_j$ too. Cancelling $R$ in the displayed equation gives $A^*=D^*$, hence $A=D$.

Conversely, diagonal actors are mutually orthogonal. All turns commute, their sums and every partial transfer are reciprocal, and each hit changes both banks identically. Sum conservation requires $a_i+d_i=0$ on a hit, and each nonzero actor has a hitting probe. This proves the equivalence. □

[Omission.lean](aperture/Omission.lean) proves the argument from the two factorizations, injectivity, nonvanishing, defect symmetry and the prefix/suffix definitions through to all actor equalities. The triangular derivation and rank reduction above supply those hypotheses. [Axioms](evidence/ap-Omission.txt).

## 3 · Sharpness and genuine failures

Use plane coordinates $1=e,2=f,3=e+f$ and list a transfer by the images of $e,f$. [Direct runs](aperture/omit.py) execute each omitted circuit afresh.

| Actors in order | What survives | What fails |
|---|---|---|
| $(1,2)$ | Minimal, omission would be zero | The full map $(0,2)$ fails reciprocity |
| $(1,3),(3,2)$ | Rank two, full reciprocal $(2,1)$ | Both individual omissions fail |
| $(1,0),(2,3),(3,2)$ | Rank two, full reciprocal $(1,3)$, all three omissions reciprocal and different from the full map | The third turn exceeds rank. No actor is diagonal |

Pad the second row by $k-2$ independent diagonal directions orthogonal to that plane in a sufficiently large bank. Place the two bad gates in any two untested positions. All the tested omissions pass and the total rank is $k$. On the exact eight-dimensional operator the same cost is witnessed by the explicit unrestricted actors in [the log](evidence/ap-omit.txt). That example allows generated profiles. It makes no assertion about a smaller price under an additional positive-frame promise.

**Same operator, wrong local transfers, even with odd actors on each side.** In the verification basis of Dynamics let $B(x,y)=x^t J y$, with $J$ cube adjacency. $J=J^t$, $J^2=I$ since each two-coordinate flip occurs twice and the three returns have odd parity. The aggregate $L=J$. Put $P=T_3$ in this bank, so $P^t=T_{J3}$ and $P^2=I$. Use $a_i=P^t e_i$, $d_i=P e_i$. Both lists preserve the pairing, odd charge and generation, since $3$ and $J3=63$ are odd. The joint actors are mutually orthogonal. Their transfer is $P P J=J$. On preparations $23$ and $255$ both $P$ and $P^t$ fix the input. In all three implementations both banks finish at $(0,x)$ on those preparations. Yet six omissions of this split implementation fail. [Exact results](evidence/ap-omit.txt).

Even a positive rigidity test binds only the **installed profile changes**. A symmetric replacement of the entire instrument, a hidden third bank or unrelated shadow actors fall outside its inference. Its conclusion can hold in a correctly coupled simulator pointed at the wrong recipient.

## 4 · What is the weakest obstruction to bypass?

For genuine installed legs $v_i$ the derived turn now reads

$$(p,s)\longmapsto(p+h v_i,s+h v_i),\qquad h=B(v_i,p+s).$$

The residual and the delivered profile are two projections of this one action. The second bank is itself the evolving sum of actual contributions. No additional event flag is needed. Under a live slot contract a nonzero change is both that contribution and a receipt for it. This conclusion concerns a specified interval. Reversal erases it.

There is a strictly weaker criterion for forcing just **one** required occurrence by completion. Suppose the start is known and completed delivery requires displacement $y$. Allow freely composable binary increments from an actual alphabet, including all substitutable unpaid writes. Let $U$ be the span of increments available without the designated service, and assume some completion is feasible. Then every completion serves iff

$$y\notin U\quad\Longleftrightarrow\quad \exists\ell:\ell(U)=0,\quad\ell(y)=1.$$

The forward implication follows by extending a basis of $U$ through $y$. Conversely the functional detects a necessary crossing. If $y\in U$, expand it using unpaid increments and perform those. No historical fidelity, count or orientation is used. The span criterion is exact under free composition. Under guards replace that span by the reachable unpaid displacements. Out-of-span remains sufficient. An extra shadow writer producing the required increment can destroy the conclusion immediately. Full event parity is recoverable exactly when every relation among the permitted increments also cancels its requested parity, by descent through the linear map on subsets.

For an independent installed frame and invertible $L=\sum_v v B(v,-)$, put $d_v=L^{-1}v$. Then $B(w,d_v)=[v=w]$ on the frame by uniqueness of coordinates. Thus $B(d_v,s)$ reads the parity of real contributions to $s$ from that site without a history array. At $s=Lx$ every active site has odd parity, hence **must have occurred**, conditional on genuine completion through these legs. Neither extra pairs of hits nor their order can be recovered. At the stationary cut $Lx=x$ the distinction from inactivity resides in $(0,x)$ versus $(x,0)$. Identifying the two copies or permitting free reload destroys that distinction.

The remaining question is whether a completion is compelled at all. [Report 45](REPORT-45.md) treats selection and progress on the actual two frames. An inverse pair before delivery already shows why a theorem about all completions is insufficient.
