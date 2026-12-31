# 04 · The exact surcharge for the best protected return

Use Chapter 03. Add the physical comparison of [Receipt](packet/Receipt.md) on a uniform population of the $2m$ sign and command labels. The exterior retains a basis label $|s,j\rangle$ and has a protected matching reference. The controller cannot read either directly. The only available gates are controlled by actual delivered letters. Assume a clean coherent implementation on these basis cases, linear on their superpositions with no residual record in the apparatus other than the charged memory. This assumption is additional to native value evaluation. The independent payload may be entangled with a further reference.

At a live cut project the exterior and its reference back onto their original matched row. Leave memory alone. Call the worst loss over payloads $\mathcal L$. Test the sign by the registered binary apparatus on basis cases at the same cut. These are two specifications on the same premeasurement implementation. No measurement on the protected reference is used to control service. If the receipt is copied out and the reference is tested **after** that irreversible release, the copy must enter the environment and this theorem need not be sharp.

## Theorem 18.4 · Exact minimum disturbance

Put $p=\min(me,1/2)$ and $f(p)=2\sqrt{p(1-p)}$. For every intermediate cut the least possible leakage, simultaneously attainable, is
$$
 \boxed{\mathcal L_* = 1-\dfrac{1+f(p)}{2m}.}
$$
For $m=1$ this reproduces exactly the balanced [noisy sign](packet/Receipt.md) bound. For $m>1$ sharper constraints come from historically distinct commands that every future repetition of the sign will treat identically. Even a useless sign interrupt leaves leakage at least $1-1/m$. At the final sharp cut the leakage is $1-1/(2m)$, by the complete label separation. A sign-only formula cannot generally price this whole trajectory.

Let $V_{sj}$ be a payload isometry at the cut. For fixed $s$ the images across $j$ are orthogonal by the common continuation. Consequently
$$
               Z_s=m^{-1/2}\sum_j V_{sj}
$$
is an isometry. The wrong effect on this coherent sum is at most $meI$, by the triangle inequality on its square root. For any unit payload vector the real overlap of the two $Z_s$ is at most $f(p)$ by the two-outcome affinity bound. The amplitude for matched return is $(Z_++Z_-)/(2\sqrt m)$, proving the converse. A purified mixed seed works in the same calculation with the measurement tensored by identity. We require the claimed exact prices only for the specified clean-controlled model.

For attainment use one uniform Fourier mode over the $m$ names on each side and $m-1$ remaining orthogonal modes per side. Place the two uniform modes at $(\sqrt{1-p},\sqrt p)$ and $(\sqrt p,\sqrt{1-p})$ in a plane, and all other modes in private orthogonal spaces with sharp sign. The payload is unchanged. Each name has squared weight $1/m$ in its uniform mode, so its error is $p/m$. At $p=1/2$ the uniform modes may coincide. Reverse the Fourier coordinate choices when mapping each sign to its sharp final names. Thus the same receiver realizes the entire curve on every designated cut. For $b=1$ it even realizes the minimum width of Theorem 18.3: if $h=\lfloor 2me\rfloor\ge1$, share the uniform mode and $h-1$ other Fourier modes with fair sign test. The other modes are private. For $e<1/(2m)$ keep the plane construction.

The independent [Entropy 34](https://github.com/WILLxORxBILLY/obelisk-everything/blob/53b0e4a2/new/entropy-geometric-frontier-20261228/reuse/native/Native.md) problem of coupling noisy output strings at all prefixes charges a seed and specified released strings. Here one later query reacquires the sign and the noisy read is an interrupt. It is essential that no issued order or earlier soft result be copied out secretly.

## Theorem 18.5 · Minimum dimension at minimum disturbance, two commands

For $m=2$ let $d_*$ be the smallest intermediate dimension attaining $\mathcal L_*$ on **every** payload while keeping the exact future service. The total price is $5b+L d_*$. The following is an exact staircase, including equality:
$$
 d_* =
 \begin{cases}
 4b, &0\le e<1/4,\\
 2b+\lceil b/K\rceil,\quad K=\lfloor1/(2-4e)\rfloor,
       &1/4\le e<1/2,\\
 2b,&e=1/2 .
 \end{cases}
$$
The first line follows from the general price lower bound and the plane construction. At one half simply keep both commands and ignore the sign. The middle regime requires a stronger converse than counting POVM traces.

### Interlacing proof

For $e\ge1/4$ equality means all unit payloads have real centroid overlap one. Thus $Z_+=Z_-=Z$ as maps, including phases. Set $W_s=(V_{s1}-V_{s2})/\sqrt2$. Each is an isometry orthogonal to $Z$. Write $B$ for the payload space in this proof. The two sign spans are $ZB\oplus W_sB$. If the ambient dimension is $2b+r$ with $0\le r<b$, their residual ranges share at least $b-r$ dimensions. Choose an isometry $U$ onto that many shared directions and write $U=W_s R_s$ with $R_s:\mathbb C^{b-r}\to B$ isometric. For the wrong-plus effect $E$ let $A=Z^*EZ$ and $C=U^*EU$.

Adding the two name inequalities on each side cancels every off-diagonal term between the uniform and difference modes. We get
$$
 A+W_+^* E W_+\le2eI,\qquad
 I-A+W_-^*(I-E)W_-\le2eI .
$$
In particular $(1-2e)I\le A\le2eI$. Compress by $R_+,R_-$ respectively and add. The $C$ terms cancel, giving
$$
         R_-^* A R_- \ \ge\ R_+^* A R_++(2-4e)I .
$$
If $r=0$ trace gives an immediate contradiction for $e<1/2$. For $r>0$, interlacing on the increasing eigenvalues gives
$$
  \lambda_{i+r}(A)\ge\lambda_i(A)+2-4e,\qquad i=1,\ldots,b-r .
$$
The longest chain contains $\lceil b/r\rceil$ entries and the available interval has length $4e-1$. Hence $\lceil b/r\rceil(2-4e)\le1$. This proves $r\ge\lceil b/K\rceil$. A mixed seed cannot evade the proof at any sought improvement below $4b$ by the single-sign support bound. The converse did not require the apparatus to split into a stored label and an independent payload tensor factor.

### Attainment by joining different payload directions

Partition a fixed payload basis into $r=\lceil b/K\rceil$ strings of lengths at most $K$. On a string of length $l$ use common centroid vectors $Z_i$. Take residual modes with
$$
 W_{+,i}=W_{-,i+1}\quad(1\le i<l)
$$
and the two remaining endpoints $W_{-,1},W_{+,l}$ private, orthogonal to everything else. Different strings are orthogonal. Receivers for the two names are $(Z_i\pm W_{s,i})/\sqrt2$ extended linearly over the unknown payload. This uses $l+(l+1)=2l+1$ dimensions.

Choose $E$ diagonal on these modes. On $Z_i$ give it eigenvalue $(2i-1)/(2l)$. On the shared residual link from $i$ to $i+1$ give it $1-i/l$. Use one on the private minus endpoint and zero on the private plus endpoint. Direct addition gives **every** name the same wrong probability $1/2-1/(4l)$ on that string. The error operator is diagonal on strings, so any payload, including one entangled with its own reference, obeys the cap. The common centroid gives leakage exactly $1/2$. A later physical sign input aligns the payload basis by the inverse of its own isometry. This last step is why borrowing is possible despite the cross-identification of different payload directions. All these partial isometries extend on the single paid carrier by Chapter 03.

### An explicit failure of simultaneous marginal optimization

Take $b=3$, $m=2$, $e=1/3$. Trace forces $d\ge8$. Eight suffice without the optimal return requirement. Use four shared modes indexed 1 through 4, and two private modes for each sign. On the shared modes put wrong-plus eigenvalues $1/3,1/3,2/3,2/3$. For plus, encode the first payload direction as shared mode 2 for name one and mode 1 for name two. Encode directions two and three as the normalized sums and differences of modes 3 and 4 respectively with their own private plus companions, one sign of the combination per name. For minus interchange pairs $(1,2)$ and $(3,4)$ and use the private minus companions. The private modes have zero error for their own signs. All payload error operators are $I/3$. These eight dimensions cannot attain the matched optimum by interlacing: $K=1$ forces **nine**. Three singleton strings attain nine, even with error $1/4$.

For one later call this gives the complete comparison.

| Obligation on the same experiment | Intermediate | Total |
|---|---:|---:|
| Classical closed observer with sign error at most 1/3 | 12 | 27 |
| Quantum with that sign error and sharp joint final service | 8 | 23 |
| Quantum also minimizing worst matched leakage | 9 | 24 |
| Quantum with the sign sharp throughout | 12 | 27 |

The one-unit difference repeats at every intermediate cut for the all-cuts obligation. It concerns optimal *return*, not a guessed cost of classical flags. At a fixed intermediate budget the semidefinite and rank test in Chapter 02 characterizes intermediate tolerances as well. No closed formula for all such tolerances or for optimal-return width at arbitrary $m,b$ is claimed.

### Relation to the December defect

On the single matched population let $P$ project to the old cell and $T$ multiply by the balanced answer sign. Then $D=PT(I-P)TP=P$ on that cell. The packet gives the sharp sign-only leakage $(1-f(e))/2$ with no command obligation. The command challenge adds a common-suffix constraint on the *directions* of the retained vectors. For $m=2,e=1/3$ it raises the least matched leakage from $(1-2\sqrt2/3)/2$ to $1/2$. The signed defect and population did not change. In particular the earlier one-cut point example in [17 §06](../report-17/06-joint.md) where a defect rank equals an additional width cannot be universalized. Here even leakage and exact memory have incompatible individual minima at the same cut.
