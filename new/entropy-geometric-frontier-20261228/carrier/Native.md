# How close can the public turns come to the repaired reflection?

[Report](README.md) · [Native evidence](native.log) · [Independent checks](independent.log) · [Exact data](native.json) · [Composition](words.py)

**In the repair without an auxiliary, 446 of the 1,103 available opposite-sign pairs require changing the original address.** Two existing leaves and a single additional Boolean distinction beyond the old address and sign attain the sharp binary optimum. The exact signed reflection still fails. Even the best binary dispatch has mean square error $45/896$.

## Experiment

Use the [public star](../enact/README.md#which-operation-is-physically-allowed), flat inertia, [counted weights and rank](../signed/Native.md), and the supplied [first](../signed/atlas/partition1.csv) or [second](../signed/atlas/partition13.csv) repair. A step must preserve the repaired record $C$ pointwise and the word law in distribution. Additional old-address constraints are stated separately. Dispatch means choosing hold or a public leaf using the specified inputs. The upper bounds allowing arbitrary fixed odd leaf masks also cover these pulses. F18 supplies the turns. Conditional selection, threshold access and initial sampling are operational assumptions. There is no claim about preserving an ordered product of several interacting factors.

Of 4,382 words, 286 are flats of weight 512, and 4,096 are active with unit weight. With auxiliary size $H$ each word has $H$ copies of its weight, total $M=150528H$. The label stays fixed in our permutations. Write $X=(-1)^n$, $n$ the parity of all 12 bits. In an active word $x=(z_0,\ldots,z_8,c_0,c_1,c_2)$, least significant bit first, put
$$
R_i=z_i\oplus z_{i+3}\oplus z_{i+6},\quad R=\sum_{i=0}^2 2^iR_i,\qquad
j=256R+(x\bmod64)+64\lfloor x/1024\rfloor.
$$
The pair $(j,n)$ is bijective. The original active name is $286+R$, rank $2(j\bmod256)+n$. Each listed pulse toggles $n$. On $j$ the pulses $c_0,c_1,c_2,z_8$ XOR respectively $0,64,128,1024$. Only the last changes $R$.

For $H=1$, positive active entries go to A below 1056 and B above or at 1056. Negatives go to A below 578, B from 578 through 1102, and a pure negative pool thereafter. Adding the first 16 and next nine positive flats gives A and B masses $(9248,578),(5600,525)$ by sign. The other flats stay separate. For $H=13$, A gets 24 positive flats, every active positive and every active negative with label below seven, hence masses $(186368,14336)$. The remaining active negatives form a pure pool. The label is supplied uniformly and independently.

## Sharp ceilings

Write $m=E[X\mid C]$ and $Y$ for the next sign. Stationarity within $C$ gives
$$
E[(Y-(2m-X))^2]=4(U-p),\qquad U=E[1-m^2]=4/147,\qquad p=\Pr(Y\ne X).
$$
Indeed $(X+Y)^2=4[ X=Y ]$ and $E[X+Y\mid C]=2m$. For each record the two directional flows agree, each bounded by the lesser sign mass. Even arbitrary stochastic stationarity thus permits at most 1,103 pairs for $H=1$ and 14,336 for $H=13$, counting half the moved sign mass in integer weight units. All maxima below are disjoint transpositions with holds. Each pair contributes $2/M$ to $p$.

| $H$ | Available action and access | Pairs | Minimum error |
|---|---|---:|---:|
| 1 | Old address only | 512 | $4/49$ |
| 1 | Old address and sign, old address must survive | 512 | $4/49$ |
| 1 | Old address and sign, address may change | 768 | $10/147$ |
| 1 | $c_0$ and raw access | 625 | $1423/18816$ |
| 1 | $c_1$ and raw access | 642 | $703/9408$ |
| 1 | $c_2$ and raw access | 657 | $1391/18816$ |
| 1 | $c_2,z_8$ and raw access | 1,103 | $45/896$ |
| 13 | Label blind, raw word only | 0 | $16/147$ |
| 13 | $c_0$ with label test | 14,336 | $32/637$ |

**Limited controls.** An odd XOR chosen using only $(R,n)$ sends the entire 256-word cell to another entire cell. To preserve $C$, their label histograms must coincide. Only negative cells $R=0,1,3$ have positive partners. The first two can stay at their addresses. Cell 3 is entirely B and can reach B positives at 7 via $z_8$. This proves the 768 bound and construction. Without the sign, the same XOR must also carry cell 3 positives into negatives at the destination. The only whole B-positive destinations are 5 through 7, all with pure negative partners, ruling this out. Both 512 bounds are attained using $c_0$ at 0 and 1. With $H=13$ every active sign pair would violate $C$ at some label if moved independently of label. Exactly the label test $a<7$ enables all the needed swaps. These access bounds exclude private inputs correlated with the missing distinctions.

**One actor.** Given a fixed odd XOR $d$ in the $j$ coordinate, swap all allowed edges. Every move must use such an edge. For $c_0$ the positive and negative label pairs AA, AB, BB and B-pure occur $578,478,47,945$ times. Only AA and BB qualify. For $c_1,c_2$ all 578 A negatives qualify. Among B negatives only $j=1024,\ldots,1102$ can qualify, and respectively 64 and 79 do. In fact **no single fixed odd XOR on the original leaves can beat 657**. If the top bit of $j$ is unchanged, at most those 578 and 79 qualify. If changed, the 578 A negatives have only 32 A-positive destinations in the upper half, so at most $32+525$ qualify. Every odd mask acts this way by linearity of the encoding.

**Two actors and the exact address cost.** With the old address fixed, each direction within each $(R,C)$ is limited to the lesser sign count there. Summing gives 657 per direction, attained by $c_2$. If at most $b$ units of mass change address, at most $1314+b$ units change sign. For every integer $k$ from 657 to 1,103, retain the $c_2$ swaps and choose any $k-657$ negatives from $578\le j<1024$. Swap them via $z_8$ with $j+1024$. These B positives are disjoint from every existing target. This attains exactly $2(k-657)$ address changes. In particular 892 changed words are necessary and sufficient at the maximum.

## Exactly one more control bit

The 768 ceiling proves necessity for the full optimum beyond $(R,n)$. For sufficiency let $a,b$ be the middle and high address bits. [Steer](Steer.obl) issues visible and hidden enable bits
$$
V=(1-g)a(n\oplus b),\qquad D=g(1-ab).
$$
Use $z_8$ for $V$, $c_2$ for $D$. The enables are mutually exclusive. Choose $g$ on words with $a(n\oplus b)=1$ to be zero precisely on the specified visible pairs. Elsewhere take $g=1$ exactly on the hidden pairs. This works because the former region consists of negatives at 2,3 and positives at 6,7. Its only hidden movers are A negatives at 2, where $g=1$ enables the hidden turn. No hidden movers have $ab=1$. Every moved pair has the same $g$ at both ends. The controller is reversible even for an externally supplied fixed $g$, since the two enables survive their transitions. The computed gate can therefore be uncomputed from the output, with no persistent receipt on the raw word. For example negatives 577 and 578 have identical $(R,n)$ and require different leaves. One bit here prices the output of the control read. Computing it requires the stated distinctions on the input.

If only $C$ is retained, inverting the permutation needs an extra alphabet of at least the largest fibre size, exactly 1,650 or 41,272 respectively. Keeping $(C,Y)$ reduces this to 1,072 or 26,936. Indeed the bijection preserves fibre sizes when counting outputs, and indexing within each fibre attains the bound. This counts actual atoms including the auxiliary index, without expanding flat weights.

## Fixed signed masses leave every overlap possible

Keep the $H=1$ flats and positives fixed. Reassign the 578 A, 525 B and 945 pure active negative labels. The abstract joint law of $(C,X)$, its conditional means and the associated signed blocks are identical. The projection on raw functions changes. For any target $q=0,\ldots,1103$, let $v=\min(525,\lfloor q/2\rfloor)$ and $u=q-v$. Place $u$ A and $525-v$ B negatives opposite A positives, and $578-u$ A and $v$ B negatives opposite B positives. These fit since $0\le u-v\le53$ and the slot counts are 1056 and 992. Fill the remaining slots with pure negatives. Exactly $q$ pairs now permit $c_0$.

From the actual assignment, 478 B negatives face A positives. All must lose B and the same number must gain B elsewhere to reach 1,103. Exactly 956 changed negative labels suffice by moving the B interval to $[1056,1581)$. This changes the experiment. No such relabelling enters the two-actor solution above.

## Which measurement preserves the crossing?

Predict the **initial** $X$ using $C$ plus one instrument report. Put $p_C=\Pr(X\ne Y\mid C)$, $\delta=1-m^2$. Additional information reduces $U$ by the mean squared change of the posterior. Any strict reduction destroys the crossing since $d=6/7$ is fixed and $64U-3(d^2+U)^2$ increases strictly throughout this range.

**Logging the pivot defeats every nontrivial stationary dispatch on these repairs.** On $L=[X\ne Y]=1$ the initial signs balance by stationarity. On holds the posterior is $m/(1-p_C)$. Thus the loss is
$$
B_L=E[m^2p_C/(1-p_C)].
$$
All mixed bins have nonzero bias. At full capacity holds are pure, the new defect is precisely $p$, and the new defect-weighted mean is zero. The lost defect equals one quarter of the optimal mean square error. More generally, for a stochastic read $Z$ of $L$ alone given $C$, replace the integrand by $m^2\operatorname{Var}(E[L\mid C,Z]\mid C)/(1-p_C)^2$ by conditioning again. Preservation is equivalent to revealing no information about $L$ within each mixed bin, since $L$ is binary.

**Logging only the next sign has a different answer.** Binary regression is exact and $\operatorname{Cov}(X,Y\mid C)=\delta-2p_C$, so
$$
B_Y=E[(\delta-2p_C)^2/\delta]
$$
with zero contribution on pure rows. Preservation forces exactly $p_C=\delta/2$ in every mixed bin. Equivalently $X,Y$ must be conditionally independent. This forces $p=2/147$ and error $8/147$. It is attainable by a stationary reversible permutation with no random refresh.

* At $H=1$ swap 544 A pairs and 480 B pairs. Use $c_2$ on edges with negative endpoints $j<544$ or $1024\le j<1103$, and $z_8$ on those with $578\le j<979$. Use separate membership tests for the two commands. Exactly 802 original addresses change, minimal since only 79 B pairs fit internally.
* At $H=13$ use $c_0$ on labels below six, and also on label six for $j<1024$. This gives 13,312 pairs.

The [readout data](native.json) keep these two experiments separate from the maximal dispatches. They preserve the signed prediction and its moments at the first measurement. The enlarged raw projection can change. Every displayed dispatch is an involution, so the second sign reports $X$ exactly. A single measured time series alternates or stays fixed. Even exact one-step conditional independence supplies no independent path law.

## Checks and scope

[Triple](Triple.obl) and [Threshold](Threshold.obl) reuse the previous three-leaf turn and strict comparison with fresh model names. [Driver](native.py) composes native columns using relabelled triples, eleven-bit thresholds and the supplied routing logic. It checks every raw word and auxiliary value against both pinned partitions, stationarity by involution, signed moments, direct errors, the 2,048 odd masks and all 1,104 overlap controls. Flats are held. The symbolic bounds are proved above. The native certificates concern the local tables. Steer collisions $(0,8)$ and $(5,13)$ lose the gate when predicting sign and address respectively.

All 24 native judgments, 24 isolated reversals and 24 independent checks passed. The [archived stand-in](../native/README.md#reproducing-the-checks) emitted Lean certificates with exit 2 for unavailable `StandardComplexity`. Scratch copies deleting just that unused import passed Lean. The log records both hashes and dependencies. No primitive, law of arrivals or scheduler is inferred.
