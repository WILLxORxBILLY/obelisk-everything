# What the powered law forces across overlapping stars

Throughout, $r$ is odd, $M=2^{r-1}$ and $N=Mr$. Sites are even vertices of the binary cube, centers are odd. The incidence matrix $A$ over the binary field obeys $AA^t=I$ by counting common neighbors. Use $P_{ij}=-\mathrm iY_i Z^{A_j}$ on all edges and real signs. Two distinct edges conflict if exactly one of their two cross incidences holds. In the direct sum over signings write
$$
 D_e=\bigoplus_\sigma \sigma_e P_e,\quad H=\sum_e D_e,\quad
 T=\sqrt r H/N,\qquad
 \phi(X)=\operatorname{Tr}(H^{2h}X)/\operatorname{Tr}(H^{2h}).
$$
The clock for the asymptotic application is $h=N\lceil\log r\rceil$. By the [previous concentration argument](../Proof.md), $J=\phi(T^2)=B_r^2+o(1)$, where $B_r=\|T\|$ and $\liminf J\ge 1/e$. All estimates through the finite bound below use only positivity, stationarity, cube symmetry and the sign law. No independence assumption on the posterior signings is used.

## 1. One shared record

With $d_0=2^M$, the actual unnormalized joint blocks are $R(\sigma)=H_\sigma^{2h}/\operatorname{Tr}(H^{2h})$. For an edge set S, sum these over extensions of $s\in\{\pm1\}^S$ to obtain $R_S(s)$. Thus the Gram matrix for words $V_i$ evaluated inside a sign event is
$$
 G_{ij}(S,s)=\operatorname{Tr}(R_S(s)V_i^* V_j).
$$
Using unnormalized masses keeps zero-probability records well defined. Gram matrices are positive semidefinite since a test vector gives a positive square. Conversely positivity for *all* test operators on a fixed sign event detects negativity by rank-one projections. Summing over any forgotten sign must give the coarser matrix, before normalizing. For a full signing table these tests on the full set are sufficient by taking its positive blocks. This last implication does not hold at a restricted width.

Write $W(F)$ for the net signed descending-sort count at length $2h$ with odd-multiplicity mask F, and $U_F$ for the descending physical product. By expanding and projecting on sign characters,
$$
 R_S(s)=\frac{1}{2^{|S|}d_0}\sum_{F\subset S}
       \frac{W(F)}{W(\varnothing)}s^F U_F,
$$
where the subset symbol includes equality. For a word w with parity F and sorting sign $\eta$, $\phi(D_w)=\eta W(F)/W(\varnothing)$ whenever $U_F$ is symmetric. A skew representative forces the coefficient to zero. Hence every overlap uses the same integer up to the computable phase.

## 2. A constraint absent from positivity alone

Let a and c conflict, with b distinct and commuting with both. Put $p_{ab}=\phi(D_aD_b)$. Define
$$
 L_{abc}=\sum_{g\notin\{a,b,c\}:\ G_{ga}\oplus G_{gb}\oplus G_{gc}=1}
    \phi(D_gD_cD_aD_b),
$$
where here G denotes the binary conflict matrix. The ordered product is part of the definition. Then
$$
 \boxed{p_{ab}-p_{cb}=-L_{abc}.}\tag{1}
$$
Indeed the trace of $H^m[H,V]$ is zero by cycling H, at every nonnegative integer m. Set $V=D_cD_aD_b$. In the commutator divided by two the c term contributes $D_aD_b$, the a term contributes $-D_cD_b$, b contributes zero, and the remaining terms are precisely the displayed sum. See [Power.lean](Power.lean), totalTransport, and [Probe.lean](Probe.lean), three. This holds on each entire signing block, so also after conditioning on any subset of signing bits, retaining the original signed letters. It does not hold for an arbitrary postmeasurement state.

## 3. A quantitative necessity at the actual power

Let D be the maximum of $|L_{abc}|$ over the triples above whose three **site** endpoints have pairwise Hamming distance at most 14. The fourth letter in the sum must conflict with at least one of them. Define $m$ and $m+w$ to be the minimum and maximum $p_{ab}$ of distinct commuting pairs whose site distance is at most 10.

**Short paths.** For $r\ge17$, $w\le12D$. Fix $b=(0,\{1\})$ by an even translation and direction permutation. Represent the other edge as $(x,y)$ with sets of directions. Each of the following moves replaces it by a conflicting edge still commuting with b. All fresh directions avoid $x,y,\{1\}$ and are distinct in one step.

* When $x=\varnothing$, move to $(y+u,y+u+v)$ with fresh u and v. Here $y\ne\{1\}$.
* While $0<|x|<12$, move to $(x+u+v,x+u)$. The old site touches the new center and the new site misses the old center. Neither cross incidence with b holds.
* At weight 12, if $1\in x$, move to $((x-\{1\})+u,x-\{1\})$. The preceding move added two fresh directions, so the old inward direction is different from 1. Exactly one cross incidence with the old edge holds.

All paths finish in the same orbit fixing b, with site weight 12, center weight 11, and direction 1 absent from both. Starting at zero takes six moves and never needs the last correction. All other starts take at most five growth moves and one correction. Cube symmetry preserves the tracial direct sum. Apply (1) along two paths. [stress.py](stress.py) tests the orbit representatives and the radius at dimension 17.

**Two overlapping neighborhoods.** Fix a site x. Let U be the mean of its r letters. Let V be the mean of the $n=r(r-1)$ other letters meeting those r centers. Write $U',V'$ for a translate at site distance six. Every cross-neighborhood pair is commuting and distinct since sites are at distance at least two and centers cannot be adjacent to opposite sites across the two balls (site to other center distance at least three). All site distances are at most ten. Endow letters with the real Gram pairing $\Re\phi(X^*Y)$. Conflicting entries vanish.

By edge transitivity every letter has pairing $J/r$ with $H/N$, whose squared norm equals $J/r$. Thus $\|V\|^2\ge J/r$. If $m+w<0$, then $J/r\le 1/n$, already sufficient for (2). Otherwise
$$
 \|U\|^2\le1/r+m+w,\quad
 J/r\le\|V\|^2\le1/n+m+w,\quad
 (U,V)\le 2(m+w)/r .
$$
For the last bound each outer letter commutes with exactly two hub letters. Every cross-neighborhood pairing is at least m. Expanding $\|(U-U')+4(V-V')\|^2/2\ge0$ gives
$$
 8m\le 1/r+16/n+17w+16(m+w)/r.
$$
Eliminate m using the lower bound for V and use $w\le12D$. This proves
$$
 \boxed{(8-16/r)J\le1+\frac{24-16/r}{r-1}+300rD.}\tag{2}
$$
[Probe.lean](Probe.lean) verifies the scalar elimination and finite implication $r\ge1000$, $J\ge0.36\Rightarrow rD\ge0.006$. The geometry and passage to the limit are written arguments. At the requested power,
$$
 \liminf rD\ \ge\ (8/e-1)/300=0.00647678\ldots.
$$
In particular, deleting every four-letter contribution involving a conflicting pair is impossible even at leading order. This lower bound on transport does **not** upper bound the energy at $1/e$.

## 4. Stronger result on radius six

Write $D_6$ for the same absolute maximum with site diameter at most six. **For every odd $r\ge 17$**
$$
 \boxed{\frac{J^2}{1+2J}\le (r+280)D_6+3605/r.}\tag{3}
$$
In particular
$$
 \liminf rD_6\ge\frac1{e(e+2)}=0.07796894\ldots .
$$
This is a necessary aggregate cancellation scale. It does not assert sharpness of the coefficient. A finite strengthening keeps the signs of just three transfers in the main term.

**Three specific differences.** For a pair at positive site distance j call a direction inward if it belongs to the difference of the sites and outward otherwise. Denote the correlations of pairs with distinct directions by $p_j^{II},p_j^{OI},p_j^{OO}$ as appropriate. The order in OI is immaterial by symmetry. Use s for a shared site. In this paragraph a string of digits denotes a set, and 0 denotes the empty set. Fix $b=(0,1)$. Each row gives an application of (1) with its displayed sign.

| Scaled difference | a | c |
|---|---|---|
| $S=r(s-p_2^{OO})$ | (0,2) | (23,234) |
| $V_0=r(p_4^{II}-p_6^{II})$ | (1234,123) | (123456,12345) |
| $U_0=r(p_4^{II}-p_4^{OI})$ | (1234,123) | (2345,234) |

In particular each entry in the first column equals $-rL_{abc}$. All are bounded above by $rD_6$.

Let K be the maximum absolute commuting off-diagonal correlation at site distance at most six. These correlations have range at most $6D_6$. To see this, use the growth paths from §3 stopping at weight six. For an initial site already at six, replace one of its directions i by a fresh direction u with new center $x-\{i\}$. For an inward old edge choose i different from its inward direction so that only the old site touches the new center. For an outward old edge any i works. Remove direction 1 first if present and possible. If 1 was the old inward direction, remove a different i first, then remove 1. If 1 is absent, a single such move suffices. In every case the final type has inward direction and avoids 1 at both endpoints. The diameter of each triple is at most six. The path takes at most three steps including starts at lower weights. Use the hub U, which has **no** conflicts and gives $s\ge-1/(r-1)$. Consequently
$$
 K\le 6D_6+\max(p_4^{OI},1/(r-1)).
$$

**Second neighborhood.** Translate the hub and legs now by a fixed two-set. Write
$$
 A_0=r\|U-U'\|^2/2,\quad B_0=r\|V-V'\|^2/2,\quad
 C_0=-r(U-U',V-V')/2,\quad z=r\|V\|^2\ge J .
$$
Set $E=40K+4/(r-1)$. Then
$$
 A_0\le1+S+E,\quad B_0\le V_0+E,\quad
 C_0\ge r p_4^{OI}-E,\quad C_0\ge z-U_0-E .
$$
Here are the error counts. In a cross pairing draw one direction for each hub and two ordered distinct directions for each leg independently across the two factors. Exclude collisions with the fixed two-set and repetitions across the factors. For the two hubs, two legs, and mixed pairing the excluded fractions are at most $5/r,12/r,8/r$ respectively by a union bound. The remaining types are OO at two, II at six, OI at four. Within V the excluded fraction is at most $4/r$ for II at four. Each off-diagonal exception costs at most $2K$ including conflicts. In any leg pairing equality costs at most an extra $1/n$ by uniformity. The hub self-pairing is exactly $1/r+(1-1/r)s$. The same-neighborhood mixed pairing has magnitude at most $2K/r$. Even after multiplying by r and adding the indicated errors these give the bounds above.

The square with coefficients $(1,1)$ gives $2C_0\le A_0+B_0$, so $rp_4^{OI}\le(1+2rD_6+4E)/2$. Initially $K\le1$, hence $E\le41$ and $K\le7D_6+90/r$. Therefore $E\le280D_6+3605/r$.

Finally use the square with coefficients $(J,1+J)$. It gives the signed constraint
$$
 J^2(1+2J)\le J^2 S+(1+J)^2 V_0+2J(1+J)U_0+(1+2J)^2 E.\tag{4}
$$
The weights sum to $(1+2J)^2$. Substituting the upper bound on each difference gives (3). Monotonicity and the previous product lower bound give the limit. [Radius.lean](Radius.lean) proves the scalar bootstrap, weighted inequality, maximum step and monotonicity. [radius.py](radius.py) checks representatives, one-step transfers and exceptional counts. The geometry linking those inputs to arbitrary cube dimension is the written proof above.
