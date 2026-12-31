# Six bins, two stationary prefix taps, ten scalar measurements

[Report 15](REPORT.md) · [Exact compiler](pair.py) · [Data](pair.json) · [Log](pair.log) · [Lean](Pair.lean) · [Dependencies](Pair.log) · [Native replay](native/verify.py) · [Transcript](native/runs.json) · [Order and custody](ORDER.md)

## P1. Precisely which experiment is compiled?

Take the [v6 PairFold generator and exchange theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean#L14-L44) and [X9, the sealed walk and vertical cumulative readings](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95bc14fc9c6fee22a826e8e57540a87ff93/new/paper-frontier/06/Walk.md). X9 gives a band decoder with full endpoint profiles on successive ticks. The stationary schedule, native lowering and controls below are our explicit six-bin specialization and new work. The pinned X9 native trial itself uses four bins.

Use bins $0,\ldots,5$. The unknowns are 21 upper-triangle masses $m_{ij}$ for $i\le j$. The six row and six column totals at time zero are supplied, including their common positive sum. Only eleven are independent. If these totals are unavailable, ten scalar linear measurements alone cannot recover an arbitrary table. The physical tick is $I+\mathrm{sealedL}/4$, an admitted continuation. The measured scalar at cut $k\in\{1,2,3,4,5\}$ is the cumulative mass at vertical endpoint $j<k$. Scale tick $t$ by $4^t$ throughout. With initial integer counts one may normalize by the supplied total at the end.

Here **stationary** means two fixed cut addresses at every tick $1,\ldots,5$, ordered outer tap then inner tap. The public availability mask $a_1\ldots a_5$ is valid throughout those ticks. We read only these two scalar channels after each update. The single chronological transcript has ten numbers. This assumes exact tap access on the same evolution, not ten independent trajectory samples. The walk itself and the transfer of each number into a profile are declared physical inputs. We simulate them and count the work. No observation law follows merely from an endpoint equality.

**Theorem.** Exactly four unordered pairs of stationary cuts work on every feasible population. They are the Cartesian product of an outer cut from $\{1,5\}$ and an inner cut from $\{2,4\}$. Cut 3 can never serve in this two-tap five-tick task. For a public mask the following fixed rule succeeds exactly when any such schedule can succeed.

1. Choose 1 if available, otherwise 5 if available. Independently choose 2 if available, otherwise 4 if available.
2. Arm only if both choices exist. Otherwise issue no measurements. There are 18 feasible masks among 32.
3. Repeat these two commands for five ticks, requiring actual hits and the requested tick and cut at each receipt. Halt on the first failed guard. Decode after a complete transcript.

The selection is insensitive to the source values. It does not request several pairings and keep whichever reconstructs a desired result.

## P2. Rank, inversion and the stopping guard

Apply the scaled integer update $4I+\mathrm{sealedL}$ directly. At $(i,j)$ add to $4m_{ij}$ the difference of neighbour temperature minus local temperature for each allowed axial neighbour. Temperature is mass off the diagonal and twice mass on it. There are at most four neighbours off diagonal, at most two on diagonal. This proves nonnegativity. Each edge cancels in the total, so the new total is four times the old one. The update does not simultaneously move both endpoints.

The eleven margin rows are independent. To see this, regard an admissible cell as an edge from row $i$ to column $j$. All rows and columns are connected via column 5 and row 0, so any dependence forces one common row coefficient and the opposite column coefficient. The ten-dimensional kernel has the basis of four-corner squares
$$
 e_{a-1,b-1}-e_{a-1,b}-e_{a,b-1}+e_{a,b},
 \qquad 1\le a<b\le 5.
$$
Their double prefix sums are distinct elementary coordinates. In lexicographic order, run these ten signed patterns through the exact update. Read the two scaled cuts at each tick. This gives the integer matrix in the following table, ordered by increasing tap within each row of the table.

| Pair | 12 | 13 | 14 | 15 | 23 | 24 | 25 | 34 | 35 | 45 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Rank | 10 | 9 | 10 | 9 | 9 | 7 | 10 | 9 | 9 | 10 |
| Determinant | 200 | 0 | −6520 | 0 | 0 | 0 | 6520 | 0 | 0 | −200 |

[Exact rows](pair.json) and [fractional elimination](pair.py) reproduce every entry. Exchange of the two channels changes the sign by five row transpositions. For insufficient rank, any nonzero rational null vector expands to a nonzero signed table with zero margins. Clear denominators. Its positive and negative parts have equal, positive total and identical measured values. This also proves failure on some actual integer populations. In particular nine scalar linear probes cannot suffice for every real population, even adaptively. Run a putative strategy on a strictly positive table. Pick a nonzero kernel direction of the nine rows it chose and perturb a small distance along that direction. By induction, all issued probes and readings agree. A separate argument would be needed to infer such a lower bound on any preassigned small finite lattice.

A partial ten-probe schedule is extendible at the stated stationary budget precisely when its already chosen addresses and all public exclusions are compatible with one of the four ordered outer/inner plans. Test against that list. If availability itself is only partially disclosed, a completion *can* enable a plan exactly when neither group is fully blocked. A plan can be guaranteed under **every** completion only if both groups already have a confirmed available tap. Irrevocably arming a tap without that confirmation can fail. For example, with only 2 confirmed, one possible future enables only 1 and 2, another only 5 and 2. No common outer choice is guaranteed. The tested compiler chooses from a complete public mask. Ex post existence of a good sequence would not justify the call.

An exact decoder for a planned pair $S$ forms a $21\times21$ matrix $A_S$ on the actual cells. Use the six row sums, first five column sums, then ten scaled readings. Build the columns by applying the update to unit cells. Compute $V=dA_S^{-1}$ with the least positive common denominator $d$. For the four ordered issued pairs $12,14,52,54$ the denominators are respectively $100,3260,3260,100$. Return the table $Vy/d$ for the measured vector $y$. [Pair.lean](Pair.lean) checks the four inverse identities over arbitrary rational **kernel** variables and the Boolean selector and fibre condition. The program independently checks $VA_S=dI$ on the 21 actual cells. Integer division requires a divisibility test when counts are required. Parity of the measured numbers would lose information. Every displayed successful determinant is even.

[solve](pair.py) rejects missing readings, improper counts, inconsistent or zero total mass, negative or fractional decoded cells and failure of forward replay. It compares all twelve supplied margins. Under those conditions the verified result is a witness of a nonempty feasible fibre. Uniqueness on that fibre follows by inversion. Yet replay has not established that the claimed measurements were acquired from *this* population. That needs P5.

The exact rank histories also test every stationary subset of the five cuts through eleven ticks. With one through five installed sensors the earliest attainable ticks of full rank are $11,5,4,4,4$. For one cut at position 1 the rank at tick ten remains nine. Its ten independent times are $1,\ldots,9,11$. These latter schedules allow skipping dependent reads. Only the two-tap five-tick schedule is needed in P1.

## P3. Actual prefix quotas for switch permissions

A second use of prefixes is [C2](../repair/CAPACITY.md) on a **programmable** binary mask register. A subset of disabled hardware is not itself a register to choose freely. The marker here is failure of the guard, or any further marker proved to require that failure.

For a fixed partial mask, let $r_G$ count unfilled positions of group $G$. If the group already has a one, its number of admissible completions is $2^{r_G}$. Otherwise it is $2^{r_G}-1$. Multiply for the two required groups and multiply by $2^{r_{\{3\}}}$ for the ignored middle. Subtract the resulting good count from the number of completions of the whole mask. This is the exact failure quota.

For $B$ disjoint programmable banks permit a panel from one bank only. Test the banks in order and take the first complete one. All banks must fail to block the experiment. Multiply their failure quotas, since disjoint raw coordinates are being counted. No probability or random independence assumption enters. The arithmetic is polynomial in $B$, with $5B+1$ bits sufficient for all counts. Adjacent child counts sum exactly to the parent quota. One bank charges $14/32$ and cannot fit a quarter budget. Two charge $196/1024$, now inside. The lexicographic free path ends at 0000000011. The second bank gives the scheduled pair $5,4$. The [exhaustive controls](pair.json) check the 63 and 2,047 raw prefixes, including all terminal masks. This concrete class is independent of a $D_m$ premise. It does not assert that arbitrary reply maps admit this factorization or the nearly unanimous G1 promise.

## P4. Native selector, receipt and exact arithmetic

[Choose.obl](native/Choose.obl) computes readiness and the four selection lines by the same operations on all public masks. The simultaneous read columns are a test bench for all five input bits. No input is a list of winning choices. A single deployment uses the same gate body at its own mask. The successful result computes one address from each group. The [native run and reversals](native/verify.log) include 16 judgments and every single opposite assertion. An isolated replay removes only an unused import. [The exact unedited export](native/Choose.raw.lean) also passes with StandardReplay and 17 dependency reports. This export certifies the finite selector tests, not the full general decoder.

For each active tick the sensor supplies two words on named slots. The simulator updates the input table by the stated scaled recurrence and sums the requested vertical prefixes. No other prefix measurement enters selection. A slot carries its actual tag $5(t-1)+k$, its scalar integer and an incidence with a fixed pilot, in separate coordinates. The desired tag comes independently from the ordered issued commands. Tags 1 through 25 fit in five bits. For total count at most 4095 and five ticks, every integer receipt fits in 22 bits. [Tap.obl](native/Tap.obl) is a literal wrong-slot control. [emit.contact](native/emit.py) generates its unchanged body for all fresh installations, constructing and pricing the comparison matrix. Variable incidence rails are inputs. The release session and slot versions must be protected by the installation. Model substitution is not a physical attestation mechanism.

In the [Report 14 positive-turn convention](../packets/SITE.md) let $u,v$ be an auxiliary paired plane, $y$ the pilot, $t$ the slot and $s u$ the enabled drive rail. The plane is orthogonal to the slot and pilot, and $B(y,t)=1$. The gate $M(su,w)=T_{w+v}(su)+su+T_{u+v}(su)=sw$ for $w\perp u$ produces $g=s y$. Carry out the actual turn $z=T_g t$ and its restoration $z'=T_g z$. Then
$$ T_z z'+T_{z+u}z'=B(z,z')u=su. $$
Apply $M$ with this tap and $z'$ to obtain the delivered $s t$. The pilot reads contact. Five independent comparisons read the actual tag, five read the request tag, and the acceptance line ANDs the contact with all five equalities. The host stops on an invalid channel or a missing next tick, and never fills a missing reading from the proposed solution. The 22 payload comparisons read the two delivered slots. Each tick executes 16 turns, 26 total other operations on profiles or readings, five changes, and 33 written pair-of-values comparison reads. Charge both slots even for an invalid outcome. The full example also charges writing and parsing a $36\times36$ input matrix per tick, with port declarations and body. The measured information consists of two 22-bit scalars per tick, **plus** the integrity record and initial margins.

The [inverse emitter](native/emit.py) forms every integer numerator in .obl. For the input columns the bounds $b_j$ are 4095 on the margins and $4095\cdot4^t$ for each tick. Choose
$$ W=1+\operatorname{bitlength}\left(\max_i\sum_j |V_{ij}| b_j\right). $$
Unsigned input words use exactly $\operatorname{bitlength}(b_j)$ bits per column. Shift-add the positive and negative terms separately and subtract in $W$-bit two's complement. The ripple full adder uses $x\oplus y\oplus c$ and $xy\oplus c(x\oplus y)$ for carry. All intermediate operations are valid modulo $2^W$, and the final signed representatives are exact by the strict bound. The native gate also computes simultaneous nonnegativity. The host reads the resulting numerators with the printed denominator and the independent checker validates concrete models. Inputs outside declared lengths must be rejected before this step.

| Pair | Width | change | other | Printed batch bytes | Valid trials | Negative control |
|---|---:|---:|---:|---:|---:|---:|
| 12 | 31 | 12,380 | 18,297 | 1,072,427 | 49 | 1 |
| 14 | 36 | 35,533 | 51,647 | 3,046,324 | 45 | 1 |
| 52 | 36 | 41,656 | 60,484 | 3,572,880 | 45 | 1 |
| 54 | 32 | 26,155 | 38,138 | 2,240,627 | 43 | 1 |

These are counts of issued operations, allowing shared subexpressions. Multiplying by the number of test lanes gives the bitwise lane costs. Source and reply hashes, input sizes and selected-slot records are in [runs.json](native/runs.json). The [driver](native/verify.py) deterministically prints all four large source texts to a temporary working directory and runs the pinned native binary on each. Each plan depends on public availability and the declared bound. It does not depend on the values to reconstruct. These large programs are tested by execution and exact comparison, outside the scope of the small Lean export. The CLI limits an incidence model to 64 ports. For higher precision use successive fixed-width digit transfers with protected digit positions from the **same** scalar version, paying for each. The current six-bin physical installation uses one transfer per channel per tick.

## P5. What is actually forced?

For every good ordered pair and every one of its ten slots, solve $A_Sv=e_j$ for that measurement row. Clear denominators by multiplying $v$ and the right side by the same positive integer. Positive and negative parts of $v$ give two different nonnegative populations with identical profiles and identical readings at every other slot. Since the measurement difference is concentrated in one slot, **no nine-slot subrecord from this plan** proves the original population in general. As a two-unit example on cuts 1 and 2, take mass one each at $(3,4),(4,5)$ versus $(3,5),(4,4)$. Only the last reading differs. The two scaled values are 10 and 0.

[Native evidence](native/runs.json) executes every feasible mask, five fresh two-slot ticks per mask. The 14 impossible masks stop before an acquisition. The 40 omission controls disable the selected contact and the 40 address substitutions use cut 3 for that slot. Every affected guard fails. In 40 further controls a false trusted input uses the **right tag** and the other population's payload. The gate accepts, and the all-slots inverse can reconstruct the other valid population. No function of those bytes alone can distinguish that counterfeit from an honest reading of the other population. Replacing the terminal screen by an unprotected replay would therefore invalidate the history conclusion. See [O6](ORDER.md#o6-what-can-a-pairfold-certificate-force) for the ordered evidence tests.

On a nonempty feasible fibre the inverse fixes a unique initial **mass table**. It need not fix individual trajectories, ordering of repeated events or an earlier selection cause. An impossible inverse means infeasibility. Omitting a required slot leaves some fibres ambiguous. This is the same distinction as the [December 21 record and Force problem](../../PROVENANCE.md). Exposing a record sufficient for reconstruction and paying to form the recovered witness are separate tasks.

## P6. Replay

Run python3 -IB pair.py and compare with [pair.log](pair.log). Rebuild [Pair.lean](Pair.lean) with the study toolchain. Run python3 -IB native/verify.py with the binary path followed by --kernel and the isolated kernel directory in the [Report 14 environment](../packets/README.md). Compare [verify.log](native/verify.log) byte for byte. All generated tapes and the independent arithmetic are determined by these sources. No new native primitive is used.
