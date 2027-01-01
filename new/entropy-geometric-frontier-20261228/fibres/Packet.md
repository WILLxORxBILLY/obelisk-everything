# Two missing contrasts and the price of a truthful edit

## The December coordinates

The recovered [05:27 and 05:47 readings](Replay.md) answer different questions. The derivative determinant of $-uv$ and $v^2-u^2$ is $-2(u^2+v^2)$. With the historical projective identification and trace normalization this gives $I/2$. It pairs to zero with every difference of normalized states because that difference has zero trace. Its overlap with each normalized state is $1/2$. The later weighted rim criterion is cancellation of the summed directions. The cross does not credit any direction with a frequency.

[Rebuild the packet](incidence.py) from [the 4,382 rows](../marked/packet.csv). On each active name take the raw-rank low bit at lags $(0,4,2,8,6,10)$, in that order, as $x$. With binary dot product put $\chi_j=(-1)^{j\cdot x}$. The archive sign is $\chi_1$ and the four-slide target here is $\sigma=\chi_{51}$. The directions $((A+B)/2,(A-B)/2)$ with $A=\chi_9,B=\chi_{36}$ are the declared [Report 42 chart](../centre/Law.md). With one lap they have counts $208,208,48,48$, each split equally by the answer. They cancel at every delay. Total and two coordinates have rank three. All delayed totals including stock give rank 257, since $A$ reverses at 256 and $B$ is its second translate. On this order the paired comparison $AB=\chi_{45}$ supplies the other 255 independent directions by the dyadic residue test. Its complete response classes are 64 positive pairs, 64 negative pairs and 128 mixed pairs. Thus its *future* has $U=C=1/2$ although its present sign cells are fair.

The [cone and folded chart](../Geometry.md) use $d=|E\sigma|$, $U=E(1-m^2)$ and $r^2=d^2+U=1-\operatorname{Var}(m)$. The cone feet are $(d,1-d),(r,1-r)$ with corner $(r,1-d)$. The folded radius is $\sqrt U$ and the area $\pi U$, since $s\,ds=r\,dr$ at fixed depth. On the unit sphere at $r=1$ the corresponding sphere and cylinder bands have equal element $|dd|\,d\theta$. No counting convention follows from this equality.

Write $f(x)=h_2((1+\sqrt x)/2)$, with $h_2$ the binary entropy in bits. Axial entropy is $f(d^2)$, spectral entropy of the historical two-level reading is $S=f(r^2)$, conditional $C=E f(m^2)$ and joint $H(R)+C$. The [series proof](../gate/Geometry.md) gives strict concavity of $f$. Therefore
$$
 U\le C\le f(1-U),\qquad S+C\le2f((1+d^2)/2).
$$
The chord equality requires only pure and fair cells. The sum equality requires common absolute bias and equal arguments in the final Jensen step. The absolute continuous equilibrium is $d=0,r^2=1/2,|m|=1/\sqrt2$ with equal exposure of the two biases. It is impossible at finite integer stock. The 256-pair example reaches the radius on the lower chord. Spectral entropy alone peaks at $r=0$ and conditional entropy alone at cellwise fairness, hence $d=0,r=1$. The two centres are different readings.

Keep each of eight active names and assign one count per phase. Keep 269 positive and 17 negative inert names with 512 credits per name. Thus $d=6/7$, $U_{\rm all}=4\bar U/147$, $C_{\rm all}=4\bar C/147$, where bars average the eight active values. At $k=4/\sqrt3$ the historical crossing satisfies
$$
 4k^2(r^2-d^2)=r^4,\qquad
 r^2=36/49+4\bar U/147 .
$$
The residual $3r^4-64U_{\rm all}$ decreases strictly on this segment, since $6r^2-64<0$. Its unique zero is $r^2=16/21$, precisely $\bar U=1$. Each active cell must have zero charge. At complete active disclosure the squared radius is $36/49$. Uniform raw-row counting would already change the depth to $252/4382$. The displayed shell tests actual cancellation under the named calibration.

## A usable two-contrast diagnostic

Keep the [declared outward-only substitution](../service/Phase.md). On each phase one may keep the outbound word or switch both outward-choice bits, keeping the return word and actual answer. This preserves the opening inversion class. For the $4\times4$ table $N$ of [the append analysis](append/Append.md), write each row as $(s,t,u,v)$, and define
$$
 L=s+t,\quad R=u+v,\quad x=s-t,\quad y=u-v .
$$
Let $a$ be the inversion sign of the row. The first return letter after E distinguishes the left two from the right two columns. Give it sign $J=+1$ on B and $-1$ on D. Then the two row totals of $\sigma$ and $\sigma J$ are $a(x-y)$ and $a(x+y)$. The second can be read as a same-occurrence `other` after access to both signs. The first alone cannot detect an equal nonzero pair. Only the **joint** read detects the two branch charges; separate totals of $J$ and $\sigma$ omit their product.

The signed row groups are $(0,3)$ and $(1,2)$. Let $B_0$ sum within those pairs and put $D_c=[x\ \ y]$ with one row per prefix. The grouped table $B_0N$ is fixed, with rank two and nullspace the two within-pair column differences. Thus
$$
 \operatorname{rank}N=2+\operatorname{rank}D_c .
$$
Indeed the kernel of $B_0$ restricted to the image of $N$ is the image of $\ker(B_0 N)$ under $N$. The unresolved charge table lives in $\ker B_0$ twice, so has four independent scalar directions. All four are genuinely available about a strictly positive balanced table, since one can transfer within a column between the two rows of a sign group. The current row charge vector supplies two combinations. The other two are supplied by the product. This is the sharp linear price on the affine family with arbitrary rational scaling. With one 512-count table fixed, it is an explicit sufficient test and a witness that the first vector alone fails. An unrestricted bounded-integer encoding could pack totals.

The exact formulas on the active panel are
$$
 \begin{aligned}
 512(1-U_4)&=\sum (x-y)^2/(L+R),\\
 512(1-U_6)&=\sum (x^2/L+y^2/R),\\
 512(U_4-U_6)&=\sum (Rx+Ly)^2/(LR(L+R)).
 \end{aligned}
$$
Omit absent cells and take the last term zero if either branch is absent. These identities follow by completing the square. At cut six both contrasts are required. Hence rank two is necessary and sufficient for the named crossing, and for the conditional maximum on active cells. At four or five only $x-y$ is required. The [native run](ReturnContrast.obl) has the same free support on every occupied prefix for the archive, the column exchange and a fair repair. At four the archive has $x=-y\ne0$, the exchange has $x=y\ne0$ and the repair has both zero. The first two have the same rank and normalized singular spectra. The archive yields $U_6=42671/42840$ and named $r^2=1199351/1574370$. At cut seven the actual reversible prefix resolves the answer.

This also distinguishes an aggregate audit from keeping a new observable. A joint population total of $\sigma J$ tests the missing contrast. Keeping both factors at a site discloses the answer there. No right to read, erase, replay or reassign is inferred from computing totals.

## The exact receipt frontier

Demand that the **edited** reversible prefix at six be fair. Let $e$ truthfully record whether the command changed. Given the new prefix and $e$ recover the old one by the same outward involution. Thus the joint evidence always refines the archived prefix, so its residual and conditional entropy are at most the original values. In particular no such joint record crosses. This differs from the signed monitor with an edit flag, where the old *signed monitor* is already fair.

In one fixed inversion group and return-letter block the old stocks are
$$
 \begin{pmatrix} a&b\\T-a&T-b\end{pmatrix}.
$$
The four triples $(a,b,T)$ are $(30,26,58),(34,38,70),(36,32,70),(28,32,58)$. The columns have opposite signs within this block. Fairness requires new rows $(z,z),(T-z,T-z)$. Let $(i,j)$ count transfers **from old first to new first**, including all unchanged first-row tokens. The four cells visible with the receipt then have ordered sign stocks, up to sign reversal,
$$
 (i,j),\ (z-i,z-j),\ (a-i,b-j),\
 (T-a-z+i,T-b-z+j).
$$
Nonnegativity and integrality are sufficient as well as necessary. The number of edits is $2z+a+b-2(i+j)$. The minimum is $|a-b|=4$, with $z$ any integer between $a$ and $b$ and only net transfers in each column. Thus 16 edits suffice and are necessary, giving $5^4=625$ tables. The [exact recount](bill.log) distinguishes the labelled assignments.

The refinement equality condition for either $U$ or $C$ says each old row must have the same mean in all its nonempty pieces. Consequently the transfer fraction to new first must be independent of sign inside each old row. The two old rows have opposite, nonzero charge, so fairness of the new first row forces the same fraction $q$ for both. Equivalently $i=qa,j=qb,z=qT$. Conversely these equations give equality. Since $\gcd(a,b,T)=2$, the only choices are $q=0,1/2,1$. The bill is
$$
 a+b+2q(T-a-b).
$$
Minimizing separately gives $56+68+68+56=248$. If both public rows must survive in every block, $q=1/2$ alone remains, costing $2\cdot58+2\cdot70=256$. These prices **preserve the old ambiguity with the flag** while the new public prefix alone is fair. They do not erase the old defect.

At minimal public cost the best joint value is $U=4667639/4823280$ and $C=0.968015025258\ldots$ bit. For every feasible exact bill from 16 through 496 by twos the two objectives have a common maximizing assignment. This last statement uses a finite exhaustive proof. Enumerate the displayed triples $(z,i,j)$ per block, keeping the best at each cost. Combine the four independent tables by convolution of costs. For each cell $(l,r)$ add $4lr/(l+r)$ for unnormalized defect, or multiply $(l+r)^{l+r}/(l^l r^r)$ for $2^{512C}$ with $0^0=1$. Both comparisons are rational. The [solver](bill.py) checks optimality and reconstructs both optimizing plans against the 512 phase identities at all 241 costs, testing for a common optimizer. [Native readback](Flag.obl) tests the actual 16, 248 and all-cells 256 witnesses and a false flag wire. Timing and authenticated attachment of that wire remain operational obligations.
