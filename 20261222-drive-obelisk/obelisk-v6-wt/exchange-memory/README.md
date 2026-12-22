# The cost of going back

**December 12, 2026 · Obelisk · [Interactive results](Index.html) · [Proof audit](Audit.md) · [Lean scope](Formal/README.md) · [Exact replay](evidence/run/stdout.txt)**

Take $2^p$ distinct rational starts in the partner family. Give a decoder $L=2^q$ exchanges, with $q\ge2$. After any fixed positive number of simultaneous rounds the **worst-case minimum backup** over all such starting sets is

$$
\boxed{\max(0,p-q)\ \text{bits}.}
$$

Doubling this budget saves exactly one bit until the minimum reaches zero. The result allows all four record wires and reuse of intermediate values. A more restricted decoder that carries just one changing wire attains the same exact cost on **every** rational set of that size when $q\ge3$.

These are written theorems. [Lean](Formal/Backup.lean) checks the covering and bit-count arguments under explicit capacity and interpolation hypotheses. The proofs about projective functions, their arithmetic, and the synthesis of the decoder are written below and in the linked notes. No claim of priority is made.

## The ten-exchange question

For $2^{64}$ distinct rational starts and any positive round count, count only the fixed bits retained to select the decoder.

| What is allowed | Necessary | Sufficient | Argument |
|---|---:|---:|---|
| Unrestricted lookup on the attained records | 0 | 0 | The rational update is injective |
| Ten exchanges, one changing wire, any set | **61** | **61** | [Four ordinary matches per chain](Chain.md) |
| Ten exchanges, reuse allowed, worst case over sets | **60** | **61** | [Parameter count](Generic.md) |
| Ten exchanges, reuse allowed, a particular arbitrary set | **54** | **61** | [Degree and skips](Uniform.md), [all-round count](FourClasses.md) |
| Eight exchanges, reuse allowed, worst case over sets | **61** | **61** | [Power-of-two case](Generic.md) |

The open question for ten exchanges is whether the worst case needs 60 or 61 bits. To get down to 60 every set of this size would have to be covered by at most $2^{60}$ programs, averaging at least sixteen distinct assignments per program. To prove 61 it suffices to find one set on which every program handles at most fifteen. Neither direction follows from the one-wire result. The [earlier 53-bit calculation](evidence/prior/Recovery.md) is retained with its original checks.

## Experiment and cost model

Work over the rational projective line with ports $[a:b]$ up to common nonzero scale. The slope is $b/a$, including infinity. Multiply ports as complex numbers modulo rational scaling. Inversion is $[a:b]\mapsto[a:-b]$ and the partner is $J[a:b]=[-b:a]$. The harmonic exchange $S_{a,b}$ fixes the two distinct anchors and negates one coordinate in their basis. Equal anchors leave the target untouched. In particular $S_{y,Jy}(z)=y^2/z$.

The [balanced simultaneous round](../forcing/reversibility/Balanced.lean#L13) exchanges each ordered pair using the other old pair as anchors. The [projective representation](../forcing/recursion/README.md#L55) then gives

$$
(x,Jx,y,Jy)\mapsto(u,Ju,v,Jv),\quad (u,v)=(y^2/x,x^2/y),\quad uv=xy.
$$

Take $y=x^{-1}$. The four-wire record after $n$ rounds is $s(u)=(u,Ju,u^{-1},J(u^{-1}))$ at $u=x^{(-3)^n}$. Powers refer to the projective group. On numerical slopes the step is $r\mapsto(r^3-3r)/(1-3r^2)$. A rational projective cube equals the identity only if $b(3a^2-b^2)=0$, hence $b=0$. So every round is injective on the rational family. The [infinite collision example](../forcing/reversibility/Balanced.lean) uses unrestricted states outside this fixed family.

Fix a nonempty finite starting set $A$. The encoder can store any $b$-bit label as a function of the start. Each label selects one straight-line program with arbitrary fixed rational constants, all four returned ports and free wire copying. One gate computes one ternary exchange from available wires. The circuit has at most $L$ gates and returns the **original first port** $x$. It has no extra tests, arithmetic or lookup after selection. Its built-in skip on coincident anchors is essential. This is an exact gate count for a specified primitive. The program bank, precision of its constants and cost of encoding the label are uncharged. These numbers cannot be read as total hardware storage or heat. Recovering every original wire as a separate output may require additional gates.

Let $C_A(n,L)$ be the smallest number of programs whose success sets cover $A$. Then

$$
M_A(n,L)=\lceil\log_2 C_A(n,L)\rceil.
$$

A successful encoder provides a cover. Conversely choose any covering program for each start as its label. For a nonnegative integer $p$, a budget $L$ and $|A|=2^p$, an upper bound of $c$ successes per program forces at least $\max(0,p-\lfloor\log_2 c\rfloor)$ bits. If every group of up to $m$ starts can be handled by one program, partitioning into groups gives a sufficient $\max(0,p-\lfloor\log_2 m\rfloor)$ bits.

<a id="interpolation"></a>
## Interpolation

**Construction.** Any $m\ge2$ distinct rational input ports can be mapped to any $m$ distinct rational target ports in at most $m$ exchanges, using one changing wire. For $m=1$ return a constant. This is a finite interpolation statement. It gives no finite inverse on the entire rational line.

Write $v_i$ for the inputs, $y_i$ for the outputs. At distinct prepared ports $a,b$, the update $v\gets S_{a,v}(b)$ is a fractional linear map except at $v=a$. In a chart sending $a$ to infinity and $b$ to zero it doubles the slope wherever finite. At infinity the two anchors coincide and the target zero is returned. Denote the ordinary projective doubling map in this chart by $D_{a,b}$. A matrix representative has determinant 2, and the map fixes $a,b$. One gate can therefore redirect one selected input while moving all the others by a known invertible change of coordinates.

1. Write $k=m-2$. Choose rational matrix charts $A_0,B_0$ carrying the first two input and output ports respectively to infinity and zero. Let
   $G=B_0^{-1}\operatorname{diag}(1,t)A_0$ with $t=2^k h^2\det(B_0)/\det(A_0)$ for a positive integer $h$. The convention is $[1:r]$ for slope $r$. Then $\det G=2^k h^2$ and $G$ gives the first two matches. Avoid all cross-matches $Gv_i=y_j$ for $i,j>2$. Each forbids at most one $h$ since the corresponding chart values are finite and nonzero. There are only $k^2$ restrictions.
2. Put $z_i=G^{-1}y_i$ for $i>2$. These are distinct and outside the input list. Start with the identity matrix $P$. For each remaining $i$, set $a=Pv_i$, $b=Pz_i$ and apply the moving-anchor gate above. Update the offline matrix $P\gets D_{a,b}P$ with determinant doubled. Inductively, patched points are now $Pz_j$ and the others are $Pv_j$. Only the intended point meets the skipped anchor. The matrix computations choose literal constants ahead of execution.
3. The final correction $Q=GP^{-1}/h$ has determinant one. For $Q=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)$ find $R=\left(\begin{smallmatrix}r&s\\t&-r\end{smallmatrix}\right)$ with $r^2+st=1$ and $r(a-d)+bt+cs=0$. Take $(r,s,t)=(1,0,(d-a)/b)$ when $b\ne0$, $(1,(d-a)/c,0)$ when $b=0,c\ne0$, and $(0,1,1)$ otherwise. Both $R$ and $QR$ have trace zero and determinant $-1$, with rational eigenlines for eigenvalues $\pm1$. Their projective actions are fixed-anchor exchanges. Apply $R$ then $QR$ to obtain $Q$ because $R^2=I$. This finishes every match in $k+2=m$ gates.

[Compiler](interpolate.py) · [Ten-gate example and exact masks](evidence/run/results.json). An independent slope implementation replayed all 32,800 ordered injective tables of sizes 2 through 5 on the five-port pool, with 141,200 successful evaluations. Those are implementation checks. The construction above is the argument for general $m$.

## What the extra rounds do

**The decoding cost need not increase with time.** Use the real projective model, restrict the starts to directions $j\pi/10$ for $j$ modulo ten, and keep the same four wires. The modular step is $j\mapsto7j$, a permutation. The index after $n$ rounds is $u=7^n j$. Available projections give $u,u+5,-u,-u+5$. For odd $n$, only $0,5$ can be recovered by any projection. One projection recovers both. The other eight starts need distinct constants, giving nine labels and four bits at $L=0$. At even $n$, a projection recovers everything. At $L\ge1$ either partner triple gives $3u$ or $-3u$, supplying the missing inverse on odd rounds. Thus for this family

$$
M(n,L)=\begin{cases}4 & n\text{ odd and }L=0,\\0 & \text{otherwise}.\end{cases}
$$

[Lean proof](Formal/README.md) · [Interactive example](Index.html). The ten directions are a subset of the real model. A stand-alone exchange axiom on ten ports is not assumed.

**The oscillation can be arbitrarily large at any fixed positive budget.** Take $m=3^r-1$ equally spaced directions modulo $\pi$, $r\ge2$. The step permutes all $m$ starts. After $r$ rounds $(-3)^r\equiv(-1)^r\pmod m$, so a projection recovers the start. After just one round each fixed $L$-gate program succeeds on at most $C_L=3D_L+1+D_L+D_{L-1}+D_{L-2}-3$ starts, using the [original homogeneous degree proof](evidence/prior/Recovery.md#bound) with $D_{-2}=D_{-1}=D_0=1$ and the sum of the last three degrees thereafter. That proof holds over the reals as well. Hence at least $\lceil\log_2(m/C_L)\rceil$ bits are necessary there. For example $r=50$, $L=10$ gives $m=717897987691852588770248$ and $C_L=3158$, requiring **at least 68 bits** after round one. The refined [one-round count](Uniform.md) uses only projective identities and complex polynomial degrees, so the cap of 1,977 also applies to real finite sets. This raises the lower bound to **69 bits**. The projection at round 50 costs zero bits. This example compares separately optimized backups at each specified horizon, with the output record held exactly. It does not require recovery at every intervening time.

These results rule out a universal monotone arrow of time based solely on this terminal backup cost. A persistent-history requirement, loss of precision or an irreversible observation rule would change the experiment. None enters the exchange calculation here.

## Reproduction

* [Audit and exact one-gate method](Audit.md) · [Original proof](evidence/prior/Recovery.md) · [Route record](research/records/2026-12-12-exchange-memory.md).
* From this directory, run `python3.12 -B check.py`. Give a fresh JSON filename as a final argument to save the data. [Inputs and scope](contract.json) · [Run record](evidence/run/manifest.json).
* Run `bash Formal/replay.sh /Users/will/Developer/obelisk-v6` against a built checkout with the listed dependencies. [Proof scope and log](Formal/README.md).
* The package contains the code, proofs and saved checks. Links to sibling workspace studies and the older replay require the original workspace. The interactive calculation works offline.

