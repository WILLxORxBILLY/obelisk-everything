# The exact cost of preventing collapse

[Production criterion](Participation.md) · [Exhaustion](closures.cpp) · [Complete counts](closures.csv) · [Checks](limits.py)

## B.1 An exterior comparison theorem

Let $q=2^r$ include zero. On the whole nonzero symplectic family of rank $r$ consider a proper nonsilent stationary support $P$ from Appendix A. For a connected support of size $s$ and degree $d$, let $p$ be the largest number of its members meeting any one outsider. Then
$$
 \min_P\max_O\lambda_O=\begin{cases}
 4/3&r=4,\\
 3/2&r\ge6.
 \end{cases}
$$
In rank two there is no such support. For connected $P$ the expression to minimize is $2p/d$.

For disconnected $P$ take a vector meeting one member in each of two different components. The two linear constraints are independent. It is external. The neighbours in a component of the chosen member $u$ pair up under addition of $u$, exactly one per pair meeting the external vector. Including $u$ there are at least $1+d_C/2$ hits per touched component. Thus this case gives amplification strictly above two.

Suppose $P$ connected and $s<q/4$. Take a positive triangle in $P$ and its two-dimensional plane. One of the $q/4$ cosets is entirely external. It cannot be the plane itself. A member of $P$ meeting the plane meets exactly two triangle vertices and exactly two points of this coset. Counting from the three vertices identifies $3d/2$ such members, hence a mean of at least $3d/4$ external hits over the coset.

For $s\ge q/4$ first note $s\le 3q/4$. An outsider $a$ meets $q/2$ vectors paired by addition of $a$, and both partners cannot be inside. Sum the squares of $\sum_{y\in P}(-1)^{B(x,y)}$ over $x$. Off-diagonal terms cancel by translating $x$ by a vector meeting the difference. The zero row and the $s$ internal rows alone give
$$
 qs\ge s^2+s(s-2d)^2,\qquad 2d\le s+\sqrt{q-s}.
$$
The mean exterior hit count is $s(q/2-d)/(q-1-s)$, at least $3d/4$ iff $2qs\ge(3q+s-3)d$. By the degree bound it suffices that $s\sqrt{q-s}\ge3q+s$. For $q\ge256$, set $z=s/q$. The function $16z\sqrt{1-z}-3-z$ is concave on $[1/4,3/4]$ and positive at both ends. This proves the required estimate.

For ranks four and six the finite lemma is by exact exhaustive enumeration. All nondegenerate alternating forms of a fixed rank are equivalent by splitting off a positive pair and continuing on its orthogonal complement. Use the two matrices in [the source](closures.cpp). Begin with all singletons. For each visited set adjoin each external neighbour and close under all positive sums, enqueuing new sums against the enlarged set until stable. Each new vertex is connected by construction. Any connected closed target can be reached by growing inside it along edges until nothing is missing. Deduplicate only identical sets. Including singletons and the whole this gives 57 and 6,128 sets respectively. Checking every degree and exterior maximum gives six minimizing sets of type $(s,d,p)=(10,6,4)$ in rank four and 315 of type $(12,8,6)$ in rank six. The rank-four example is the set of bit positions in integer 30584, numbered from zero.

For sharpness in every even rank from six take a totally isotropic subspace $L$ of dimension $r/2-1$. Use $P=L^\perp\setminus L$. The quotient is a positive triangle, so $s=3|L|$, $d=2|L|$. Outsiders detecting $L$ meet half of each coset. The remaining outsiders are silent to the support. Thus $p=3|L|/2$.

## B.2 The installed equality case

In the installed six-bit comparison take $L=\langle3,51\rangle$. Its support is
$$
 P=\{4,7,8,11,12,15,52,55,56,59,60,63\}.
$$
Here $B(51,x)=51\cdot x$ is the invariant comparison of the mounted transport. Every member gives a positive four-slide answer. Eight pass the genuine hit $B(63,x)=60\cdot x$. Thus even a hit with positive limiting frequency can see zero entropy on a history meeting the **nonstrict** threshold.

To construct that history first complete levels until every count exceeds a large $M$ and at most half the potential pairs of any compatible type are spent. This uses Report 37, since all spent pairs are from the preceding, asymptotically negligible inventory. At stage $k\ge1$ issue $k\lfloor\log_2(k+1)\rfloor$ requests for each inside meaning and $k$ for each outside meaning. Serve the oldest unused pair for each requested output by later then earlier birth index. The minimum count before the stage is at least $M+k(k-1)/2$. A single producing type provides at least half this bound squared after subtracting warm uses, before subtracting $O(k^2\log(k+1))$ further uses. A common finite $M$ suffices. Every individual pair has only finitely many older pairs, so is eventually served. Within-stage order cannot change the limit.

The shape converges to equal weight on $P$. Therefore $G\to0$ and the first test passes. Each outside count $W_i$ is asymptotic to $k^2/2$ and to $n/(s\log_2 k)$ throughout stage $k$. For an outsider $i$, the mixed decompositions of $i$ are exactly the two orders of $(u,i+u)$ with $u\in P$ meeting $i$. The second operand is external. External-external contributions are $O((W_i/n)^2)$ and the spent correction $O(W_i/n^2)$. Hence
$$
 p_i(n)=(\lambda_{O(i)}+o(1))W_i(n)/n,\qquad
 A_i(n)=(\lambda_{O(i)}+o(1))W_i(n).
$$
Indeed $W_i(n)/n\sim 2/(s\log_2 n)$ and the sum of $1/\log t$ through $n$ is asymptotic to $n/\log n$ by differencing. For nonzero amplification the ratio of service to opportunity tends to the reciprocal. At zero amplification it diverges if opportunity diverges. Inside, ratios tend to one. This attains precisely the claimed floor. On other connected families with several components in $P$, multiply inside requests by positive integers proportional to $1/d_C$. The same calculation replaces $s$ by the sum of those integers and gives the component formula of Appendix A.

Conversely choose any sufficiently small rational, nonconstant perturbation of uniform with full support. Request positive integer multiples of $k$ in those proportions. The same reservoir proof applies. Every service ratio tends to $x_iQ/F_i$, arbitrarily close to one by continuity. On any proportional window the empirical output vector tends to $x$, so the mean excess score tends to $-J/Q<0$. Thus the floor alone also fails. These schedules are logical witnesses to what the pair rule permits. They are additional choices if implemented.
