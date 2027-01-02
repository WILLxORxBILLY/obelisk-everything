# 34.3 · Where feedback stops helping

## Theorem

Ask $m\ge1$ scalar affine queries on the **ordinary binary digits** of an unknown rank in $[0,N)$. At most one reported bit is false. Queries may depend on all earlier reports. Require exact recovery including the fault position. Write $a=\lfloor\log_2 m\rfloor+1$, $F_m=2^{m-a}$ and let $C_m$ be the largest feasible $N$. Then

$$\frac{2^m}{m+1+a}\le C_m\le\frac{2^m}{m+1},\qquad
 C_m=F_m\ \Longleftrightarrow\ m\ge 2^a-a-1.$$

Here $F_m$ is exactly the best **fixed affine** capacity. Feedback has a strict advantage on every other length. The deficit in the denominator $D_m=2^m/C_m-(m+1)$ ranges between zero and $a$, attaining both in every octave $2^{a-1}\le m<2^a$ with $a\ge3$. Hence $\limsup D_m/\log_2 m=1$ and $\liminf D_m/\log_2 m=0$. This is an all-size sharp envelope. The [exact recurrence](parity/README.md) supplies the values inside it.

### Proof · converses

Each rank branches to exactly $m+1$ received paths. The first error splits paths permanently, even for adaptive questions. Distinct ranks need disjoint paths. In a fixed affine scheme the domain fills more than half its smallest binary cube, so every difference occurs. Distance three on that domain implies distance three on the whole cube, forcing dimension at most $m-a$ by the same packing bound. Distinct nonzero binary check columns including a basis attain this dimension.

Try $F_m+1$. By the exchange lemma in the [reader proof](parity/README.md) normalize the first $i=m-a$ questions to low bits with prefix discrepancy corrections. Follow rank zero with no lie. The clean residue has two possibilities, zero and $F_m$. Each of the $i$ earlier single discrepancies specifies a distinct, nonzero residue by triangular inversion, hence exactly one rank with no lie left. The remaining $a$ replies therefore need at least
$$2(a+1)+i=m+a+2$$
leaves. If $m\ge2^a-a-1$, this exceeds $2^a$. Restricting any larger strategy gives the same contradiction. At the left endpoint the deficit is exactly $a$. At $2^a-1$ packing is exact.

### Proof · sufficiency without searching a tree

On a plateau the fixed construction suffices. For $a<5$, the exact recurrence for $m=1,\ldots,15$ gives
$$1,1,2,2,4,8,16,24,48,86,128,256,512,1024,2048.$$
These meet both claims directly. Otherwise let $m\le 2^a-a-2$ and take
$$N=\left\lceil\frac{2^m}{m+1+a}\right\rceil,\quad r=a-1,\quad k=m-r,\quad t=N/2^k,\quad t_0=2^r/(m+1+a).$$
We have $k\ge2a$ since $2^{a-1}+1\ge3a$. Also $1/2<t_0\le t<t_0+2^{-k}\le1$, using $m\ge 2^{a-1}$ for the last inequality. Thus $k$ is the binary width and $N>F_m$.

At depth $i$ split on the next low bit. Write $C$ for clean size, $D$ for total previously spent size and $W=D+2C$. Give each odd spent sector whichever orientation balances the children. This is a legal affine parity because independent offsets are linear combinations of earlier discrepancies. The child weights sum to $W+C$. Their difference is a signed sum of units, one per odd spent sector and at most one from clean. Indeed the two clean halves have coefficients two and one because the opposite half arrives with a fresh lie. Consequently each child has
$$W_{i+1}\le(W_i+C_i+1)/2.$$
Since $W_0=2N$ and $C_i<N/2^i+1$, induction gives $W_k<(k+2)t+2$. Each sector now has size at most one. The required number of suffixes is
$$D_k+(r+1)C_k\le W_k+r-1<(k+2)t+r+1.$$
It suffices that $(k+2)t\le2^r-r$ by integrality. The margin before rounding is
$$2^r-r-(k+2)t_0=(a-1)(2t_0-1)\ge (a-1)/(2^a-1).$$
Rounding costs less than $(k+2)2^{-k}\le(2a+2)2^{-2a}$, strictly below that margin. Assign the clean sector the zero suffix with its error neighbours reserved if present. Give each occupied spent sector a distinct remaining suffix, implemented by discrepancy parities. This proves both sufficiency and strict advantage outside the plateau. The decoder determines the error by replay of the actual noisy path.

### Consequences and scope

The guarantee approaches full sphere packing uniformly. The normalized worst loss cannot be improved even asymptotically in this affine rank model. For example at 24 the exact capacity 655,360 lies above 620,928 and below the volume limit 671,088. At 26 the capacity sticks at 2,097,152 although the volume bound permits 2,485,513. A rank re-encoding, another lie budget or arbitrary membership queries changes the optimization problem.

[bound.py](bound.py) challenges both sides against the full non-shortcut recurrence through 512 and the two adjacent lengths at each transition through octave 13. [Small arithmetic](logs/bound.log) and [Lean](lean/Contact.lean) supplement the general written proof. The reader checks every affine pivot and split orientation through depth ten independently of the exchange argument.
