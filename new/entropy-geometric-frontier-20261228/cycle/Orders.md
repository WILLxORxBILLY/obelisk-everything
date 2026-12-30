# Fair return and the exact rank test

[Report 23](README.md) · [Constructor](build.py) · [Witness](winner.txt) · [Replay](Replay.md)

## 1. What the register measures

Work over $\mathbb F_2$. A fixed F18 turn $T_a x=x+B(a,x)a$ is invertible linear and preserves the alternating comparison $B$. This follows by expansion using $B(a,a)=0$ and cancellation of the two cross terms. The same holds for one fixed word $U$ of such actors. At block boundaries put $x_i=U^i x_0$, $A=\operatorname{span}\{x_i\}$ and $s_i=B(c,x_i)$ for a fixed sign probe $c$. The signed reading is $(-1)^{s_i}$. Private state and every persistent control are in $x_i$. The block length and starting preparation are specified.

Let $E$ shift a sequence forward, $D=1+E$. Put $N=2^k$, $M=N/2$. Fair means that all length-$k$ consecutive windows, wrap included, occur equally often. In a cycle of length $N$ each occurs once. This is exactly a binary de Bruijn cycle. No probability law is needed to count those windows. Probabilities follow if one supplies a uniform phase or uses empirical frequencies.

Write $r$ for the binary rank of the cyclic shifts of the bit trace. Then
$$
 \dim A\ \ge r.
$$
Indeed the linear map $x\mapsto (B(c,U^j x))_j$ sends the orbit to the shifts. This is the operational factorization test of F15 with a requirement of **linear** realization. Two states with the same entire continuation can be merged for prediction. The linear spans are a further constraint beyond the number of different responses.

For period dividing $N$, $D^N=1+E^N=0$. The rank $r$ is the first exponent with $D^r s=0$. The preceding differences are independent by applying successively the largest usable power of $D$ to a putative relation. They span the shifts by $E=1+D$. In particular $D^{r-1}s$ is the all-ones sequence. A matching linear state is
$$
 v_i=(s_i,(Ds)_i,\ldots,(D^{r-1}s)_i),\qquad
 Uv_i=v_{i+1},\qquad (Uv)_j=v_j+v_{j+1},
$$
where $v_r=0$ in the coordinate formula. The [physical construction](Carrier.md) gives fixed F18 actors for this map and embeds the original packet. The half-difference $d_i=s_i+s_{i+M}$ has rank $r-M$ for an exact length-$N$ fair trace, since $D^M=1+E^M$ and $d\ne0$. This gives the rank recursion in the constructor.

## 2. The lower bound by parity

For $k\ge3$, let $j$ be the first index for which $D^j s$ has period dividing $M$. It is positive by distinct windows, and exists by nilpotence. Then $D^{j-1}s$ differs from its half-shift by the nonzero constant. Telescoping therefore gives
$$
 \sum_{i=0}^{M-1}(D^j s)_i=1\quad\text{in }\mathbb F_2 .
$$
If $j<k$, this same bit is a nonzero linear test on a single $k$-window, with coefficient one on its last used bit. Its full weight is $M$, hence its first half has weight $M/2=2^{k-2}$, even. Contradiction. So $j\ge k$ and $r=M+j\ge M+k$. In particular neither 257 nor any of 258 through 264 can work at nine. For $k=1,2$, the only cyclic choices up to phase are `01` and `0011`, giving 2 and 3 respectively.

### A longer clock cannot buy down this bound

Allow any finite period with exactly fair length-$k$ frequencies. Take the **least sign period** $m=2^t u$, $u$ odd. Fairness implies $t\ge k$. The monic polynomial $P$ of least degree annihilating $s$ under $E$ has degree $r$, the dimension of the shift span, by the first dependence and its translates. It divides $X^m+1=(X^u+1)^{2^t}$. The polynomial $X^u+1$ has no repeated factors by its derivative. Some irreducible factor has multiplicity greater than $2^{t-1}$ in $P$, or shifting by $m/2$ would already fix $s$.

For $k\ge3$ assume $r<M+k$. The multiplicity bound forces $t=k$ and this factor to have degree one, since $2(M+1)>M+k$. Thus it is $X+1$. Set $g=P/(X+1)^M$. Its degree is less than $k$. The sequence $z=g(E)s$ satisfies $D^M z=0$ but $D^{M-1}z\ne0$. The latter sequence is constantly one. Since
$$
 (1+X)^{M-1}=1+X+\cdots+X^{M-1}
$$
over this field, each length-$M$ period of $z$ has odd weight. Yet $g$ is a nonzero linear test of one fair window, forcing exactly $M/2$ ones per $M$ dates. This contradiction covers arbitrary odd multipliers and nonminimal state periods. For $k=1,2$ the multiplicity bound alone suffices.

### Why the original 257 was sharp for a different reading

Without a linear sign probe the period argument only forces orbit span at least $M+1$. Indeed on a cyclic span of dimension $d$ with period $2^t u$ the operator $U^u+I$ is nilpotent, with index exceeding $2^{t-1}$. A single unipotent block of size $M+1$ started at a cyclic vector has period $N$ and span $M+1$. An arbitrary lookup on its distinct phases can print any desired word. Such a lookup is an extra instrument. The old sign is an incidence and hence linear. At the opposite extreme, unrestricted state-dependent permutation control can simply traverse the $2^k$ public words, with affine-bank linear span $k+1$. It uses a different class of updates.

## 3. Attainment for every order

The trace minimum is a classical result of [Chan, Games and Key (1982)](https://www.sciencedirect.com/science/article/pii/0097316582900383) and [Etzion and Lempel (1984), Theorem 3](https://etzion.net.technion.ac.il/files/2016/02/P4.pdf). Here is a self-contained construction adapted from the latter's paired cycles. We use a connected set of representatives, a projection between powers of two and explicit finite bases. The comparison carrier, its exact costs and the longer-period argument have separate proofs here.

Consider the affine successor $C_k$ on $k$-windows of the recurrence $D^k s=1$. It drops the first bit and appends one plus the sum of the old bits at indices $i<k$ for which $\binom{k}{i}$ is odd. The oldest coefficient is one, so this is a permutation. Each orbit has the same length $L$, the least power of two strictly exceeding $k$. Indeed $D^{k+1}s=0$ gives period dividing $L$, whereas $D^k s=1$ excludes period dividing $L/2$. The odd binomial positions are exactly the binary submasks of $k$ by repeated squaring.

Let $e$ flip the last bit. Seek a set $X_k$ with one representative per orbit, closed under $x\mapsto x+e$. Connect two representatives if their windows differ just at the last bit at the same phase $j$ of their respective orbits. We require this graph connected. Its phase-zero edges give the pairs. At any phase the existence of an edge depends only on the difference of the representatives by affinity. Hence flipping both representatives gives a mirror edge at the same phase.

### Small bases

Take both last-bit choices on the following even integers (the integer's least significant bit is the last sign). At eight use both choices after each indicated seven-bit prefix, from Example 1 of Etzion and Lempel.

* $k=3$ or $4$ uses 2.
* $k=5$ uses 2, 28.
* $k=6$ uses 2, 34, 38, 44.
* $k=7$ uses 2, 20, 22, 24, 26, 30, 86, 118.
* $k=8$ uses prefixes `0111111 0110111 1110111 1110011 0100111 0100101 1010111 0100110`.

These finite assertions can be checked by iterating the displayed successor $L$ times per start. All windows occur once. The [constructor](build.py) and [independent tests](audit.py) check the sets and edges. At eight the ordinary cube graph on the chosen starts is connected, with every coordinate used as an edge direction. This stronger condition starts the induction.

### Doubling a power of two

For $n$ a power of two, $C_n$ rotates a window and complements the wrapped bit. Its phase edges are ordinary cube edges. Suppose we have $X_n$ with the stronger property at eight. Let
$$
 Y=\{0v:v\in\mathbb F_2^{n-1},\ v\ne0\}\ \cup\ \{1^n\},
 \qquad X_{2n}=\{(y,x+y):x\in X_n,\ y\in Y\}.
$$
The set $Y$ picks one from each complement pair. It is connected and uses all directions, by turning zeros into ones within its first branch and then flipping the first bit. The map $D^n$ on the doubled windows takes the sum of the halves and commutes with one shift of the recurrences. A phase collision must therefore have offset zero modulo $2n$, and the remaining offset $2n$ would complement $y$. This is excluded. Counting gives exactly $2^{2n}/(4n)$ representatives. Closure under the last flip comes from $X_n$.

At fixed $y$ the second half contains a translated copy of the original connected graph. Each edge in $Y$ in direction $i$ can be crossed by using any $X_n$ edge of direction $i$ at the same time, leaving the second half fixed. This connects all copies and uses all $2n$ directions.

### Every intermediate order

For $n<k<2n$ use the full inverse image of $X_n$ by the finite-window difference $D^{k-n}$. The map is onto with kernel dimension $k-n$ by successive binary integration. Since the two recurrences at orders $n$ and $k$ have equal period $2n$, the inverse image is a transversal. It is closed under the last flip. It is also precisely the projection of $X_{2n}$ by $D^{2n-k}$. To see surjectivity onto this inverse image, fix $x$. In a preimage of $x$ the first $k-n$ bits determine all the rest. The projection makes these bits $D^{2n-k}y$, which covers them all since this onto map kills constants and $Y$ meets every complement pair.

A cube edge in $X_{2n}$ can be rotated to the last position at a common phase. Difference projection sends that last flip to a last flip and commutes with the phase advance. Projecting paths thus gives connectivity. This argument avoids constructing the larger graph in the actual program.

### Joining the two halves

Contract the phase-zero pairs and take a spanning tree. Orient the pairs starting at a root so the chosen edge at each new pair joins the first sides. The mirrored edge then joins the second sides at the same phase. Swap the incoming transitions to the two companion windows on each tree edge, and do the same on the mirror. Each swap preserves legal overlap since only the destination's last bit differs. No target is used twice since a target has a unique companion and the tree has no repeated edge. A swap across two cycles merges them. Thus each side becomes a cycle of length $M$ with exactly mirrored order and synchronized phases.

Finally swap the incoming transitions at the two root representatives. Starting there, the result is their concatenation. Corresponding windows in opposite halves differ by the linear part of $C_k^j$ applied to $e$ at phase $j$, even after every splice. Their difference stream satisfies $D^k d=0$, and $D^{k-1}d$ is one at the initial window $0^{k-1}1$. Hence the difference rank is exactly $k$. The cycle traverses every window once and has rank $M+k$.

At nine the mask is $385$ for zero-based time positions $0,1,8$ encoded most significant first. There are 32 length-16 cycles, 16 pairs and 15 synchronized tree joins per side. Starting at the root specified in [cycles.json](cycles.json), the half-difference is the periodic word `0000000011111111`. Its eighth difference is one and its ninth is zero.

## 4. A signed lag certificate for optimality

In a fair $N$-cycle put
$$
 b_j=\sum_i s_i s_{i+j}\pmod 2,\qquad
 C_j=N^{-1}\sum_i(-1)^{s_i+s_{i+j}} .
$$
The integer behind $b_j$ is $N(1+C_j)/4$, by balanced marginals. This $C_j$ is a time correlation of the measured signs. The compression cosine in Report 22 belongs to a different experiment.

**For $k\ge3$, rank is minimal iff**
$$
 b_j=\binom{j+k-1}{2k-1}\pmod2 \quad(j\ge0).
$$
Indeed encode the cyclic list by $S(X)=\sum_i s_i X^i$ modulo $(X+1)^N=X^N+1$. Multiplication by $1+X$ differs from the forward difference only by an invertible shift, so the exact multiplicity of $1+X$ in $S$ is $N-r$. Substitution $X\mapsto X^{-1}$ preserves it. The polynomial of $b$ is $S(X)S(X^{-1})$, whose multiplicity is exactly $2(N-r)<N$. The rank of $b$ is therefore $2r-N$. This formula holds for every trace of full power-of-two period.

Fairness gives $b_j=0$ for $1-k\le j<k$ by counting bits or pairs in one window. If $r=M+k$, then $D^{2k}b=0$ and the next value $b_k$ must be one, since $2k$ consecutive zeros would force the sequence zero. Pascal's identity gives the displayed unique solution starting at index $1-k$. Conversely that solution has rank $2k$ by the last nonzero difference. Periodicity allows verification over one cycle.

At nine the negative-pair counts are odd exactly at lags congruent to $9,11,13,15,17,19,21,23$ modulo 32. This tests the optimum from exact aggregate measurements without exposing a phase or a feedback law. A zero-lag reading or any of the first eight nonzero lags alone cannot tell the Report 22 trace from this optimum.
