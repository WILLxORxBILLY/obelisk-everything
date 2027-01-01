# The return with a receipt for the chosen operation

## C.1 One permitted alternative per phase

Keep the [actual packet](../marked/packet.csv) and [Report 39 attachment](../gate/Geometry.md). It records 4,382 raw rows on 294 names. The 269 positive and 17 negative inactive names stay inert. Each of eight active names retains its 512 phases, including the raw rank, original sign, leaves and the separately constructed four-slide answer. Let $s_i$ be the low bit of the raw rank on this lap. The four bits at lags $0,4,6,10$ are positions $0,1,4,5$ of the six-tap word. The first two choose path $i$ and the last two path $j$, low bit first. The list is ABCD, CBAD, ADCB, CDAB. After path $i$ attempt E and follow the reverse of $j$. Write
$$
 \chi=(1,-1,-1,1),\qquad \eta=(1,1,-1,-1).
$$
Then the block sign $\sigma=\chi_i\chi_j$ is exactly the four-slide answer on the supplied lift. [Recounting](phase.py) gives the original matrix
$$
 \begin{pmatrix}38&34&26&30\\26&30&38&34\\32&28&32&36\\32&36&32&28\end{pmatrix}.
$$
Both margins are 128. In each outward row the aligned sign $z=\eta_i\sigma$ occurs 68 times positive, 60 negative.

**Control contract.** Allow replacement $i\mapsto i'=3-i$ or retention $i'=i$ before issue, with $j$ fixed. This is the entire alternative set preserving the return path and sign among the 16. It exchanges the order of each pair within the first four calls. It preserves the grade at cut four, actual refusal, every subsequent grade, all actor totals, and all 512 signs. It can change early grades and is a genuine change of commands. Require both margins to stay 128 unless a limit is specified. This preserves even the aggregate grade count at each cut. The original order of the raw inputs stays fixed. The exposure is one service per phase **if issued and credited**. None of the alternatives asserts the permission, preknowledge or physical act. If the old outward path must itself be used, there is no such freedom.

Consider retaining $i'$ alone and then also keeping $e=[i'\ne i]$. The latter is equivalent to knowing $(i,i')$. Neither is the phase index, complete address trace, or delivered sign. Those stronger observations can already disclose the answer. We use $\sigma$ throughout. It coincides with the enacted comparison only under faithful execution.

## C.2 First price and the original crossing

With first path alone, the means on opposite rows for zero bias must be $(A,B,-B,-A)/64$. This follows by balancing both the sign and its checkerboard moment. Each stream $(\chi_i,\sigma)$ has 128 entries, divisible between its two candidate rows as needed. Thus the full square of integers from $-64$ to 64 remains feasible **even when the entire return path is fixed at every phase**.

The [finite bound](../gate/Geometry.md) now applies unchanged. At $|A|=|B|=45$ the sum $S+C$ peaks at about 1.201734934 bits, $r^2=2071/4096$. The exact $r^2=1/2$ instead requires $A^2+B^2=4096$, so both are even until repeated division leaves the unit axes. Thus $C=1/2$. These are different experiments from the limiting equilibrium of magnitude $1/\sqrt2$.

The minimum number of changed commands, charged as **changed outward paths**, is
$$
 2|A-4|+2|B-4|.
$$
For each parity class the positive row totals must move by the indicated distance from the original count. An equal number of negative moves in reverse restores the margins. This lower bound is attained by moving precisely these rows. The fewest changes to reach any optimum are 164. The least for fair outward cells are 16. The least for the exact half radius are 128. These are phase counts. No extra grade action is charged merely for changing which available addresses are issued.

At fixed exposure per name use the actual [Dec 21 coordinate ledger](../Geometry.md). With $d=|E\sigma|$, $U=E(1-m^2)$ and $V=\mathrm{Var}(m)$ we have $r^2=d^2+U=1-V$. The cone feet are $(d,1-d),(r,1-r)$. The annulus folds to radius $\sqrt U$ by $s\,ds=r\,dr$. The unit-sphere and cylinder bands both have area element $|dd|\,d\theta$. At the counted bill of 512 per inactive name and one per active word, the original $d=6/7$, $U=C=4/147$, $V=5/21$, $r^2=16/21$. With $k=4/\sqrt3$ the crossing $4k^2(r^2-d^2)=r^4$ is exactly $3r^4-64U=0$. For refinements of names, replace $U$ by $4/147$ times the mean active defect. The residual decreases strictly in $U$, so zero requires every attained active cell fair. Counting raw rows once gives $d=252/4382$, $U=4096/4382$ instead.

The 16-change construction preserves this crossing if only the new row is kept. **No switch policy can preserve it if the new row and switch receipt are both kept.** They recover the old row, whose mean magnitudes are $1/16$. Refinement can only decrease its defect $255/256$. The 16-change example actually gives $30/31$ with receipt, even though the flag by itself is perfectly balanced in sign. The obstruction comes from the joint reading.

## C.3 A sharp second optimum with the receipt visible

Use $g(m)=h_2((1+m)/2)$ and $f(x)=g(\sqrt x)$. Axial entropy is $g(d)$, spectral $S=g(r)$, conditional $C=E g(m)$, joint $H(R)+C$. At $d=0$ the axial maximum covers the disk, spectral maximum requires $r=0$, conditional maximum $r=1$ with all means zero. The sum bound
$$
 S+C=f(1-V)+E f(m^2)\le 2 f((1+d^2)/2)
$$
is Jensen twice, with equality precisely at common absolute means and $r^2=(1+d^2)/2$. The underlying series is $f(x)=1-\sum_{j\ge1}x^j/[2j(2j-1)\ln2]$. This carries forward the [midnight-to-morning dependencies](../marked/Arc.md), including the 05:47 loss of pairing and F09 reuse. No ambient physical metric is needed.

For a split of each old row by an arbitrary **binary** receipt, the best score on one lap at one active address is
$$
 1.201704789099761<S+C<1.201704789099762.
$$
Every row must split its aligned 68 and 60 into $(9,50)$ and $(59,10)$ up to exchanging the two bins. Equivalently the signed totals are $-41$ on 59 entries and $49$ on 69. Here $U=r^2=16465/32568$. The four rows can attain this simultaneously by making the first bin the switch. This costs exactly **236 changed phases at minimum** and also attains the 164-change experiment's optimum when the switch receipt is removed. Using only the 164 necessary moves leaves $U=323/696$ with receipt. Thus the same new-row optimum admits different losses under reuse. The 236 figure prices the minimum attaining the finer optimum, with the switch flag specifically. An arbitrary binary partition need not be a switch.

**Finite proof.** Relax the row margins. Each old row can have any split $(u,v)$ with $0\le u\le68$, $0\le v\le60$ in one bin. In that row let $X$ be squared mean on a selected bin, averaged by its size. Put $t=1/2$ and
$$
 L(x)=f(t)+f'(t)(x-t)-f(x)\ge(x-t)^2/(12\ln2).
$$
The quadratic term gives the bound and every later term has nonnegative tangent loss. At balance the exact gap to $2f(t)$ is $L(1-E X)+E L(X)$ over the entire ledger. Hence to beat or tie the candidate, no single row can have average tangent loss greater than four times the candidate gap. [Rational certification](receipt.py) uses the quadratic bound to reduce 4,209 possibilities to 12, then the full bound to six. Up to complement, bin size and signed sum must be
$$
 (57,-41),\quad (58,-42),\quad (59,-41).
$$
Comparing the 15 multisets of four rows gives only four copies of the last at equality. The program brackets $f$ by 64 terms with tail at most $x^{65}/(130\cdot129(1-x)\ln2)$ for $x<1$, evaluates the endpoint separately, and bounds $-2\ln2\, f'(t)$ by the series $\sum_{j\ge0} t^j/(2j+1)$ with a geometric tail. It uses $2\operatorname{atanh}(1/3)$ for $\ln2$. See [outward integer bounds](bounds.json). The optimum of the relaxation is feasible, proving sharpness.

## C.4 When the receipt can cost exactly zero

Take $K$ pooled laps with all row margins fixed. Demand the same normalized new biases as in the optimal one-lap coarse solution. More generally on a paired class write the new means as $\pm z/(64K)$ in the orientation of the old positive row, allowing either sign of nonzero $z$. Denote by $q$ the number of moves from **each** row, equal by conservation. Mean preservation under disclosure of the switch requires
$$
 q=64K(1-4K/z),\qquad q\equiv z-4K\pmod2 .
$$
Indeed the old oriented total $8K$ must equal the sum of a retained group with mean $z/(64K)$ and a moved group with its negative. The moved total is $4K-z$. Conversely these two integer bins realize the equality whenever $0\le q\le128K$ and $|z|\le64K$. The retained signed total is $4K+z$, with the same required parity. Use the symmetric opposite split. For $z=0$ the nonzero old mean forbids equality.

For $z=\pm45K$ the fractions are $2624K/45$ or $3136K/45$. Divisibility requires $45\mid K$. At the first multiple the moved signed total is odd and the bin size even. Hence **90 laps are necessary and sufficient** to keep that particular coarse optimum exactly unchanged by reading the switch. This fixes the normalized one-lap biases, not the reoptimized biases at other horizons. It is a property of counted exposures, not a required physical period.
