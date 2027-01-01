# What bounded continuation forces

## A circle before any measure

At a return section assume the two reusable words have gains $a>1$ and $0<b<1$. On this ray their availability includes **all** intermediate and endpoint tests. For the following exact sufficiency results require each word to be available whenever its new radius fits. For the necessary drift and rotation equations even a restricted menu suffices. Count one completed word per step. Durations, internal readings and restarting the section are separate issues.

Supply a wall at one and a maintained floor $s_0>0$. Use $x=\log(s/s_0)$, $W=\log(1/s_0)$, $P=\log a$, $Q=-\log b$, $L=P+Q$. Logs for lengths are natural. Take $0<x\le W$, or include zero if equality at the floor is legal. With $N_n$ expansions in $n$ steps,
$$
 x_n-x_0=LN_n-nQ,\qquad z_n=x_n\bmod L=z_0+nP\bmod L.
$$
Thus $|N_n-nQ/L|\le W/L$. Any path bounded away from zero forces the same expansion fraction $Q/L$, even if no one specifies the floor in advance. The upper cap alone admits repeating the contraction forever. More generally $N_n/n\to Q/L$ holds exactly when $\log s_n=o(n)$.

Suppose $P/L$ irrational, equivalently no positive powers of the two gains cancel each other. The phases are uniformly distributed **from every start**. For each nonzero integer frequency the exponential average tends uniformly to zero by summing a geometric series. Trigonometric approximation and continuous bounds on interval indicators give the claim, also on every fixed positive stride. An infinite confined path requires $W\ge L$ by density. This bound is sharp. In $(0,L]$ expand for $x\le Q$ and contract otherwise. Equality of the width forces these steps. With both endpoints included there is one possible tie at $Q$, encountered at most once. Its outputs 0 and L rejoin at P.

At minimum width the exact limiting occupation has density $1/(Ls)$ on $[b/a,1]$. This follows by interval counts and a change of variable. Every initial phase works. The induced half-open section map is a bijection, and its inverse requires the corresponding branch to be undoable for any physical reversal. There is no branch selector to resolve in the half-open minimum band. Installing or enforcing the band itself is additional. For every larger W there are different invariant bands of width L, each carrying a different limiting occupation.

For rational $P/L=t/m$ reduced put $g=L/m$. The allowed sites in the starting coset modulo g form a consecutive list of M points. Survival requires $M\ge m$ because all m residues modulo L recur. Every block of m sites is a cycle, by reduction modulo L. These cycles overlap and cover the list. Hence exactly m sites force unique occupation for that coset. A longer list admits competing cycles. The smallest closed width over starts is $L-g$, a strict infimum with one end excluded.

## All widths and attainable occupation

Return to the irrational case $W\ge L$. Use representatives $0<z\le L$, ignoring the measure-zero cut when discussing limits. The possible layers are $x=z+jL$ in the band. For a proposed limiting occupation let $u_j(z)$ be its conditional layer masses over the forced base $dz/L$. Put zero outside the allowed layers and $F_j=\sum_{i\le j}u_i$. Let $h=1_{z>Q}$ and $z'=z+P-hL$. The exact condition, almost everywhere for every j, is
$$
 0\le A_j(z)=F_j(z)-F_{j+h-1}(z')\le u_j(z).
$$
Here $A_j$ is the expansion mass, uniquely determined by occupation. Expansion goes to $j+h$, contraction to $j+h-1$. The lower cumulative mass at the next phase is therefore $F_j-A_j$. This proves necessity by conservation, also for empirical limits since initial and terminal effects vanish. Projection to the circle fixes an atomless base, so isolated boundary choices cause no limiting defect. Conversely the two nonnegative masses $A_j,u_j-A_j$ give precisely the required incoming masses by differencing. No positive flow reaches an illegal layer. Dividing by positive site mass constructs a stationary Markov witness for this feasibility proof.

Every such law is also attainable by **one deterministic path from any initial scale in the band**. Here are details since stationarity by itself would not imply this. Any two specified lifts at phases separated by at least
$$
 B=\lceil W/Q\rceil+\lceil W/P\rceil+2
$$
steps can be joined in that many steps. Contract down to the bottom section $(0,L]$ and from the terminal lift go backwards subtracting P until in that section. A zero endpoint, if present, enters the section by one forward or backward step. The intervening phases have unique bottom representatives and are joined by the bottom rotation. The backwards construction describes a forward path and needs no physical inverse operation.

Fix a long n and sample starting phases at stride $n+B$. Partition the circle into short intervals on which exactly the same initial layers and n-step words are valid. There are finitely many cuts from the finitely many affine inequalities. Within each interval use the witness's proportions of these finite options, rounded first to rational proportions and implemented by repeating a list on successive visits. The phase stride equidistributes, and singleton cuts occur at most once each. For a given option the spatial trajectories from two starts in one interval differ only by their initial offset. Thus averages of any fixed finite family of continuous site and edge tests approach the desired integrals up to the modulus of continuity, rounding error and the bridge fraction $B/(n+B)$. Choose increasingly accurate stages on a countable dense family. Each stage has a uniform finite burn-in bound for all phases by the geometric-series argument. Make the preceding stage long enough that even the next burn-in contributes a vanishing fraction of elapsed time. Use a bridge at each stage change. This diagonal construction gives convergence of all empirical site and edge averages. It supplies a witness word, with no claim that Obelisk must select it.

## The first extra width

Let $W=L+\delta$ with $0<\delta\le\min(P,Q)$ and $\eta=\delta/L$. Exactly the phases $0<z\le\delta$ have two lifts $z,z+L$. Their predecessor $z+Q$ and successor $z+P$ each have just one. The two local words are expansion then contraction, or contraction then expansion. They have the same final coefficient. All such choices are independent in the combinatorial sense. With closed endpoints any exceptions involve only finitely many visits. From a fixed start the number of n-step words is two to the number of visits to the duplicate arc at steps 1 through n for the half-open band. Consequently the logarithm base two of this count per step tends to **$\eta$ bits per section**. At zero slack the rate is zero. The existence of many words does not randomize their use.

In particular, with enough elapsed time, any fixed positive slack admits paths having no limiting scale occupation at all, by alternating successively dominant epochs on the lower and upper bands using bridges. Yet even then the action frequency and the projected occupation converge.

More generally for $L\le W<2L$, there is a nonempty interval of single lifts. Returns to this interval have bounded gaps by compactness and density of rotation. Cut the interval at pullbacks of all layer and wrap boundaries up to that bound. On each piece I the first-return length and number $M_I$ of permitted words between the unique endpoint lifts are fixed. These excursions concatenate freely. The exact word growth rate is $\sum_I |I|\log_2(M_I)/L$ by counting excursion starts along the orbit. Initial and terminal fragments are bounded. This is a statement about all permitted choices.

## The exact F09 region of the two actions

Use the first extra width. The experiment reads the branch sign $X=+1$ on expansion and $-1$ on contraction, retaining current section scale. This is a newly specified observable of actual words. Identifying it with any historical packet sign requires a separate proof. Denote its geometric reading by $d,r$ to distinguish it from the physical radius s. Use any attained limiting joint occupation and write $c(z)$ for the upper fraction on the duplicate arc. Ambiguity occurs only at its unique predecessor, with expansion fraction $c(z)$. At the two lifts themselves the next branches are opposite and forced.

Put $g(m)=h_2((1+m)/2)$, $f(v)=g(\sqrt v)$. In bits the conditional entropy C and dimensionless mean F09 loss U obey
$$
 d=|Q-P|/L,\quad r^2=d^2+U,\quad
 U=\frac1L\int_0^\delta 4c(1-c)\,dz,\quad
 C=\frac1L\int_0^\delta h_2(c)\,dz.
$$
These are limiting-law conditionals. Equivalently first take time limits in fixed interval bins and then refine the bins. Atomless site marginals and convergence of conditional averages on refining partitions justify the two limits. Conditioning a finite trace on exact scale gives zero empirical loss because no phase repeats. Interchanging these limits would change the experiment.

The exact feasible region is
$$
 0\le U\le\eta,\qquad U\le C\le\eta f(1-U/\eta).
$$
Indeed f is strictly concave, as follows by integrating the power series of $-\operatorname{atanh}(m)/\log 2$. Apply its chord and Jensen bounds on the duplicate arc. Fixed $|2c-1|$ gives the upper edge. Mixing fair and pure sites gives the lower. Splitting the arc between these constructions gives every intermediate point. Each split is feasible because the choices rejoin immediately. The path construction above applies. For a direct deterministic witness with piecewise constant c, choose a supplied number $\beta$ with $1,P/L,\beta$ rationally independent and take the upper lift at duplicate date n exactly when $\{n\beta\}<c(z_n)$. Two-dimensional equidistribution follows by the same exponential-sum proof. This particular witness uses a clock and a choice rule.

There is a sharp entropy-sum optimum with $t=(d^2+\eta)/(1+\eta)$,
$$
 g(r)+C\le f(d^2+U)+\eta f(1-U/\eta)
             \le (1+\eta) f(t).
$$
Equality requires and suffices that $|2c-1|=\sqrt t$ almost everywhere on the arc. Then $r^2=t$ and $U=\eta(1-d^2)/(1+\eta)$. In contrast, maximizing C alone gives $c=1/2$ and $U=\eta$. Only those ambiguous predecessor sites then carry the F09 quarter-turn. The minimum band forces $C=U=0$ given exact scale, even though the marginal action entropy is positive. The unrestricted equal-weight Jensen comparison at $d=0$ and two full entropy terms gives $r^2=1/2$. No such unit weight on the ambiguous term is available in this first band.

## A finite carrier changes the optimum

Impose an **ergodic invariant law of an autonomous deterministic realization**, with at most M private states over a given exact x. This differs from asking what one arbitrary word can emulate. Above each phase there are at most $2M$ states. The conditional support size cannot increase on passing to the next phase, since the base is invertible and each state has one successor. Invariance makes size constant almost everywhere, say k. The single-lift interval forces $k\le M$. Maps on conditional supports are bijections. Their sorted masses are invariant, hence constant. Unequal masses would make the maximal-mass atoms an invariant event strictly between zero and one. Thus every conditional atom weighs $1/k$.

Consequently $c(z)=j(z)/k$ for one common k, and conversely any such split can be realized in this mathematical contract. Carry a private residue advancing by one modulo k. On the duplicate arc use the upper lift for the first $j(z)$ residues. On the rest take the unique lift. The resulting graph is invertible under the joint phase and residue update, and ergodic since the kth iterate is irrational rotation on each residue. For piecewise interval rules every starting phase has the declared limiting occupation. Installing this controller, the exact scale and its comparisons is an extra operation. The private counter alone is finite.

For fixed k the sharp upper boundary replaces f in the C bound by the linear interpolant through $v_j=(1-2j/k)^2$, restricting $1-U/\eta$ to the convex hull of these nodes. This follows by concavity and mixing adjacent nodes on subintervals. Exact attainment of the entropy-sum optimum requires and suffices that $k(1-\sqrt t)/2$ be integral for some $k\le M$. In particular the maximum of C alone needs two private states. This is not fresh randomness. A deterministic finite lift has zero entropy rate because it is a finite invertible extension of rotation, here also seen for the interval construction by cutting the circle at at most linearly many translated interval boundaries per residue.

Finally put $D_M=\min_{k\le M,j}|v_j-t|$ over these grids. The sharp loss from the continuous optimum is $\Theta(D_M^2)$ for fixed parameters as M grows. In detail write $B_t(x)=f(t)+f'(t)(x-t)-f(x)$. The loss equals $B_t(d^2+U)+\eta E B_t(v_j)$ with the average on the arc. The power series gives $-f''\ge1/(6\log 2)$, so the loss is at least $\eta D_M^2/(12\log 2)$. Using the nearest node everywhere leaves $|d^2+U-t|=\eta D_M$. Taylor's bound in a compact neighbourhood of $t<1$ gives the matching upper order. This identifies precisely the rational approximation cost without assuming a universal approximation exponent.
