# The deficit is smaller than every fixed superlinear power

## Model and theorem

Let $\Gamma$ be the binary alternating comparison table of $n_0$ independent normalized actors. On guard $y$ the current mask $x$ starts at zero. Call $i$ hits when $y_i+(\Gamma x)_i=1$, toggling coordinate $i$ and adding $\sum_{j>i}\Gamma_{ij}x_j$ to the sign. Every call costs one. Relations return all reachable masks. Minimize the longest word in a spanning family of relation signs and take the worst roster and guard with $2n_0-\mathrm{rank}(\Gamma)\le d$. This is $B(d)$ in the [original contract](../17/Growth.md).

For even $d$ tending to infinity,
$$
\boxed{2d^2-d\exp(O(\sqrt{\log d\,\log\log d}))\ \le B(d)\le 2d^2+O(d).}
$$
In particular $|B(d)-2d^2|=O_\epsilon(d^{1+\epsilon})$ for **every** $\epsilon>0$. The upper side is [inherited](../18/Ceiling.md). The new lower side improves the [previous exponent 3/2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12dec8f5f412e8f03e6301b002edca362b537cf0/new/paper-frontier/20/Windows.md#L3-L13). A linear deficit or any particular sign of the correction for the worst roster remains unproved.

Use the [path reduction](../19/Theorem.md#reduction-to-a-register-problem). Attach $L$ actors in a chain to actor 3 of $(16,28,98,2,3,68,36)$ with $4\mid L$. Install any nonzero image guard. The trace functional forces some spanning word to have residual $rr^t$ for the radical generator. Its lift to a seven-bit head and $N=L+1$ path registers gives $T=I+uz^t$ on $M=N+7$ bits, with $z^tu=0$ and both vectors one along the path. Every cyclic rotation has every off-diagonal path dependency. Take $M=4\lfloor(d-8)/4\rfloor+8$, so padding costs at most two dimensions.

More generally allow arbitrary invertible linear operations on a head of size $c\ge1$ and the first slot, and charge adjacent path swaps. Assume the same endpoint and cyclic dependencies. Put $h_0=c+1$. The lower bound on these swaps alone is
$$
2M^2-K_\epsilon M^{1+\epsilon}h_0^{1-\epsilon}.
$$
The tests below are linear consequences of a common transformation. No off-orbit guard is granted as a physical input.

## One column replaces all batches

Cut after register $h\ge h_0$ with suffix size $m=M-h\ge3$. Label the first $n=m-1$ departing initial residents by exit order $f_1<\cdots<f_n=F$. Label the corresponding final positions the same way, with final entries $l_i$. Write $g$ for the remaining suffix position. Wires follow swaps even when bits agree.

Every initial wire must leave. A final entrance is strictly after every distinct initial position's departure by off-diagonal dependence, since simultaneous exchange cannot transmit between the two. Hence all final entries are after $F$, using the last discarded departure for retained positions and $F$ for the other one. For any internal residence $(s,t)$ and $s<f_i$ we have $l_i\ge t$. Indeed rotate just after $s$. The wire for $i$ is still exterior then. Its position at the rotated endpoint is supplied by the final wire for $i$ followed through the same opening swaps. If $l_i<t$, it cannot depend on the distinct slot occupied by the new internal resident. This is the [seam argument](../20/Windows.md#the-internal-ledger).

Use all unit tests except $e_g$, permanently replaced by $u$. This is a basis since $u_g=1$. Order retained units by decreasing label, above all head units. Insert $u$ just above labels $1,\ldots,p$ and below the rest, initially $p=0$. Immediately before each retained final entrance $l_i$ set $p\gets\max(p,i)$. This moves the same column up by **exactly $n$ adjacent priority steps in total**. For every threshold containing label $i\le p$, the higher test $u$ is available, so $e_i$ can equally be read as $e_i+u$ without changing the threshold span. This works for either parity. Since $T(e_i+u)=e_i$, the completed wire is exclusive on this combined test, even at intermediate times by inverse propagation through the remaining swaps.

## Pivot accounting

Eliminate rows from farthest to nearest, highest remaining test first. At each priority threshold, a row gets a pivot at or above threshold exactly if it raises rank on those columns over the rows farther out. Let $V$ count pairs having higher priority farther out, excluding pairs wholly in the head. One adjacent priority switch affects just one threshold. In ordinal ranks the two consecutive ranks involved can stay or trade positions. No other pair comparison can change even under head truncation. Thus each step costs at most one in $V$. [Lean](Carrier.lean) proves this for any subset of pairs from threshold agreement.

Changes of head rows preserve $V$. An exchange at the boundary affects at most $h$ comparisons in net since the pivot set of the first $h+1$ rows stays fixed. An exterior swap can change $V$ by at most one by the same threshold rule applied to rows. At fixed order the endpoint differs by rank one, costing at most $2M$ by [the truncated inversion argument](../19/Theorem.md#why-a-change-costs-at-most-twice-the-dimension). Comparing the two endpoint orders costs at most $n$ more. Write $S$ for exterior swaps, $k$ for boundary exchanges and $U$ for exterior increases. Telescoping gives
$$
 2U\le S+hk+2M+2n.
$$

Let $C=\binom n2$ and $P$ count pairs $i<j$ with $i$ initially nearer. Untouched initial rows have their exact pivots until their exits since $u$ is lower and their unit is exclusive. The $C-P$ other pairs must cross in increasing orientation. For a completed wire $i$, count lower pivots nearer than it. At entrance there are at most $h$. Later order changes are above $i$ and preserve this count. Its own pivot is at least $i$ by exclusivity. The count can increase only by passing a lower pivot outwards, increasing $V$.

At the endpoint the count is at least the number of lower retained labels nearer, minus one. Indeed at threshold $i$ all retained tests there can be replaced by pure output units and the extra column $u$ contributes at most one to rank on the suffix starting at that wire. More explicitly the number of lower pivots in that suffix is at most its size minus the number of its retained labels at least $i$. The only extra position is $g$. Thus the two classes pay at least $C-n(h+1)$ together.

## The internal payments

For an internal residence $E=(s,t)$ let $a$ count retained exits through $s$. Use the raw high inputs $i>a$. The seam gives $p\le a$ throughout the open interval, so this is precisely a top set even after $F$. If empty there is nothing to charge. The resident vanishes on those tests since they were untouched at its birth. The high rank farther out starts full and ends at most $h$ short. Each of the $d_E$ retained departures strictly inside requires a crossing inward of an exclusive column and hence a drop. Each unit gain requires a higher pivot going outward past $E$, an increase of $V$.

After $F$, work modulo the all-ones row on these tests. The switch loses at most one. All retained final rows crossing $E$ restrict to this common row by the seam. Thus a quotient gain is an ordinary gain and excludes a counted final wire. The inward wire identifies $E$ and cannot be an initial wire. This proves disjointness as in the [exchange proof](../20/Flag.lean).

At $f_i$ there are exactly $i-1$ internal residents straddling it, so $\sum d_E=C$. At most $m$ with positive demand extend beyond $F$. Short residences, ending by $F$, lose at most
$$
 R=\sum_{t\le F}\min(h,d_E).
$$
Combining yields $U\ge2C-(n+m)(h+1)-R$, hence
$$
 S+hk+2R\ge G,\qquad
 G=2n(n-1)-2(n+m)(h+1)-2M-2n.
$$
In particular $2M^2-G\le 16Mh$ for $h\ge2$. No batch-size or square-root term survives.

## A short departure forces traffic at every nearby cut

Charge each short residence to the last $\min(h,d_E)$ retained exits it covers. Let $L_i$ be the number charging $f_i$. All are present immediately after that exit and leave before $f_{\min(i+h,n)}$. Put $k_x$ for the number of exchanges across cut $x$ over the period.

For any offset $1\le r<m$, at most $r$ of these residents can start in the nearest $r$ slots. Each remaining one must cross cut $h+r$ **inward** in that window. Each swap supplies one inward wire and lies in at most $h$ such windows. Consequently
$$
 R=\sum_i L_i\le nr+h k_{h+r}\quad(1\le r<m).
$$
These are simultaneous inequalities. Put $A_h=\sum_{x\ge h}k_x$, so $S=A_{h+1}$. For $1\le\ell<m$, averaging gives
$$
 2R\le n(\ell+1)+\frac{2h}{\ell}(A_{h+1}-A_{h+\ell+1}).
$$
The old square-root estimate charged against all exterior traffic. Here even a very large exterior bill can have a small difference across a strip.

[The ledger](flux.py) recomputes the basis, pivots, rank gains, overlapping windows and each offset inequality. The [stress test](attack.txt) includes every rotation of the 111-call path witness at a sampled cut, as well as rotated, reversed and conjugated controllers with retraced insertions. These are tests of the argument, separate from its proof.

## A comparison sequence for the deficit

Write $D_h=2M^2-A_h$. It is nondecreasing. At any $h$ with $D_h>0$, the preceding bounds imply
$$
 hD_h\le(h-1)D_{h+1}+16Mh+M(\ell+1)+\frac{2h}{\ell}D_{h+\ell+1}.
$$
Here the discarded term $-2hD_{h+1}/\ell$ is nonpositive. For $0<\epsilon\le1/2$ take
$$
 \lambda=(12/\epsilon)^{1/\epsilon},\quad
 K=40(\lambda+3)/\epsilon,\quad
 H(h)=K M^{1+\epsilon}h^{1-\epsilon}.
$$
Prove $D_h\le H(h)$ backwards. Take $\ell=\lceil\lambda h\rceil$. If $h+\ell+1\ge M$, then $M\le(\lambda+3)h$ and $H(h)\ge2M^2$, sufficient by nonnegativity of traffic. Otherwise the induction margin satisfies
$$
 hH(h)-(h-1)H(h+1)\ge\epsilon H(h)
$$
by concavity of the power $1-\epsilon$. The far term costs at most
$$
 \frac{2(\lambda+3)^{1-\epsilon}}{\lambda}H(h)
 \le6\lambda^{-\epsilon}H(h)=\tfrac12\epsilon H(h).
$$
The explicit errors are at most $(18+\lambda)Mh\le\epsilon H(h)/2$. This closes the induction, including the case of arbitrary growing head size. The [integer comparison and strip arithmetic](Feedback.lean) are formalized separately from the analytic estimates.

At fixed $h_0$ choose $\epsilon=\sqrt{\log\log M/\log M}$ for sufficiently large $M$. Both $\log K$ and $\epsilon\log M$ are $O(\sqrt{\log M\,\log\log M})$. Padding loses $O(d)$, proving the assertion.

## A usable integer bound

Given $S\ge A$ and $A_{h+\ell+1}\ge B$, take
$$
 A_h\ge A+\left\lceil
 \frac{\ell(G-A-n(\ell+1))-2h(A-B)}{\ell h}
 \right\rceil
$$
provided $\ell(h-1)\ge2h$. Indeed the coefficient on $S$ before substitution is then nonnegative. The [solver](scale.py) uses $h\ge8$, widths starting at three, and also takes the maximum with the [earlier monotone square-root step](../20/Windows.md#an-integer-lower-bound) using the new $G$ and the [causal floors](../18/Transport.md#induction-and-sharpness-of-the-causal-relaxation). The incoming $S$ counts swaps inside **$m$** slots, so its floor is $\lceil 3(m-2)^2/2\rceil$ throughout.

At $M=1,048,576$, the [integer table](scale.json) moves the floor from 2,170,144,106,804 to 2,190,673,998,475. The [controller](../18/Controller.md) costs 2,199,010,672,653. The difference between the new floor and controller is 8,336,674,178 calls. These are analytic certificates, with no claim of having executed a trillion-call schedule.
