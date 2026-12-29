# How small can the two failures be?

**Five reached readings suffice to fail one equality. Six suffice to fail both, even when each maker can be recovered and every reversed order differs.** With the full signed answer still readable and either maker recoverable, the minimum rises to twelve. One twelve-state table realizes every pass pattern by varying the two starts.

Use the two equations of [`SeedSteps.Two`](../bare/SeedClose.lean#L46-L48), in order,

$$E_X:\quad x*y=x*(x*(y*x)),\qquad E_Y:\quad y*x=y*(y*(x*y)).$$

Only the two seeds and their legal ordered products are used. A reading retains meaning and computes its output from the two input readings. Different meanings fire to the third. Count only reached states. **No carrying by the seed actors is assumed here.** The [seed-promise theorem](../bare/SEED-BOUND.md) addresses that additional restriction.

## Sharp minima

“Single” means exactly one fails, with either prescribed order. Recovery of the second maker means that the product and first maker determine the second (`KeepsSecond`). Recovery of the first reverses these roles. Order distinction means $a*b\ne b*a$ at **every** active pair. Full symmetry means that every permutation of the three meanings lifts to an automorphism of active products. This permits arbitrarily relabelling the answers within each fibre. It need not take the selected starts to one another.

| Extra conditions | Single | Both |
|---|---:|---:|
| None | 5 | 6 |
| Equal fibre sizes | 6 | 6 |
| Recovery of both makers and order distinction | 6 | 6 |
| Full symmetry and order distinction, loss allowed | 6 | 6 |
| Full symmetry and recovery of the second maker | 9 | 6 |
| Full symmetry and recovery of the first maker | 9 | 9 |
| Full symmetry, order distinction and recovery of either maker | 9 | 9 |
| The original sign is readable | 8 | 10 |
| The sign is readable, with full symmetry **or** recovery of either maker | 12 | 12 |

These bounds concern observations of the given ordered trees. The additional properties are hypotheses about a reading, with no change to the firing condition. A symmetry actually exchanging the two chosen starts forbids a single failure, since it exchanges the equations. The simultaneous minima in the table can all be attained with such a symmetry.

## The first bounds

In $E_X$ the outer operation applies $x$ on the left to $y$ and to $x*(y*x)$. A failure separates these two readings of meaning $Y$ as well as the two results of meaning $Z$. With the seed $x$ that needs five states. A second failure requires a second $X$. Given second recovery, $E_X$ is equivalent to $y=x*(y*x)$, and $E_Y$ to $x=y*(x*y)$. Thus cyclic return suffices, even without recovery. These two tests on the seeds alone do not test cyclic return everywhere.

For five states take one $X$, two $Y$ and two $Z$ readings. Use $y_0$ as the other seed. Set $x*y_0=y_0*x=z_0$, $x*z_0=y_1$, $x*y_1=z_1$. Use index zero elsewhere. Precisely $E_X$ fails. Exchange the names for $E_Y$. [Minimum.lean](Minimum.lean) also verifies an example at five in which the repeated seed actor carries.

For six states put one bit on each meaning. Use XOR of the input bits plus a constant on each ordered pair of meanings. Put constants $A,B,C$ on $XY,YZ,ZX$ respectively and their complements on reverse pairs. Every active start generates all six, since using both orders supplies the two answers of the third meaning and the Latin operations then fill the rest. Direct substitution gives

$$E_X\iff A=C,\qquad E_Y\iff A=B.$$

The two inputs are recoverable, and order is distinguished. Taking $A=1$, $B=C=0$ fails both. With seed bits zero, interchanging $X,Y$ and flipping the bit just on $Z$ preserves this table.

## What symmetry changes

Index meanings by $0,1,2$ in cyclic order. Let $e=0$ for $i$ followed by $j=i+1\bmod3$ and $e=1$ otherwise. With binary answers $u,v$ the nonlinear operation

$$c\oplus e\oplus [u=e\text{ and }v\ne e]$$

lifts all permutations by flipping both answer names on odd permutations. Reversal toggles the output. For $c=0$ the seed bits $00$ and $11$ give opposite single failures. For $c=1$ the seed bits $01$ give both. All active pairs generate six states. This example allows loss.

Here is why one-sided recovery matters. In a finite table it already forces equal fibre sizes by injections between each two fibres using a partner in the third. At size two per fibre, second recovery makes the output $v\oplus a_{ij}u\oplus d_{ij}$. Under full symmetry the coefficients $a_{ij}$ are all equal, since local relabellings are bit flips. First recovery has the analogous form with the input roles interchanged.

* If both inputs occur, a local flip changes all six constants by the same bit. A cyclic rotation cannot complement all constants since three rotations return them to their original positions. Thus the cyclic constants agree and so do the reverse ones. Both tests pass.
* Dependence on the first input alone always passes, since the first input and both meanings agree at the roots of each comparison.
* With dependence on just the second input, a local renaming adds $t_j\oplus t_k$ to $d_{ij}$, with $k$ the remaining meaning. Thus $d_{ij}\oplus d_{ik}$ is invariant and the same for all $i$. The XOR of the three forward constants is invariant under these flips and a reflection takes it to the reverse XOR. Hence the common difference is zero. Both tests now pass or fail together. Keeping the last leaf realizes simultaneous failure with different seed bits. It recovers the second maker. Such an operation cannot distinguish every reversal.

At size three per meaning use ternary answers and output $u+v+j-i\bmod3$. Negate all answer names on odd permutations. Both makers are recoverable and every reversal differs. The [ternary generation argument](../bare/CENSUS.md) applies. With seeds $(0,u),(1,v)$ the tests pass exactly when $u=1$ and $v=-1$, respectively. Taking both zero gives two failures with seed exchange. There is even a table on nine states with both failures at **every** ordered active pair and all 54 such pairs interchangeable. Its answer is $-u-v+k+j-i\bmod3$, with $k$ the remaining meaning. This is the $\Delta=1$ case of the [classification](../bare/CENSUS.md).

## Keeping the actual sign readable

The sign starts at zero at both seeds and updates by XOR of the child signs and $e$. Here it must be determined by the resulting reading. All six signed meanings are reached. A failure of $E_X$ duplicates $Y$ of sign zero and $Z$ of sign zero. A failure of $E_Y$ duplicates $X$ of sign zero and $Z$ of sign one. Hence the bounds eight and ten. To attain them keep a marker on either selected seed or both. Set the marker at a product exactly when its meaning is $Z$, the first input has sign zero and the second input is marked. Marking $y$ gives the first failure, marking $x$ the second. The [replay](extrema.py) checks reachability for each choice. At eight this marks a product even if the first input was itself made. Keeping **both** leaves separate, as in the [seed-carrying example](native/Direct.obl), costs nine for a single failure.

Two independent reasons force all six signed multiplicities equal.

1. With recovery of either maker, fixing the other gives injections between signed fibres of different meanings. Choose the fixed partner's sign to reach the desired sign of the output. All six signed fibres are thereby linked.
2. Under full symmetry, any lift of $\sigma$ changes the sign by a constant $t_i$ on each meaning $i$. Take $t_X,t_Y$ from the images of the two seeds and set $t_Z=t_X\oplus t_Y\oplus\operatorname{parity}(\sigma)$. This works on every term by induction since the orientation bit changes by the permutation parity at each firing. Thus all meanings have the same unordered pair of sign multiplicities. If these differ, write $s_i$ for the larger sign class's bit. Necessarily $t_i=s_i\oplus s_{\sigma i}$, whose XOR over all three meanings is zero. A reflection contradicts this.

Consequently even one failure needs at least twelve states under either condition.

### One twelve-state example with a fixed reversal

Write states as $(i,u,a)$ with two bits per meaning. Use

$$(i,u,a)*(j,v,b)=(k,u\oplus v\oplus e,\ a\oplus b\oplus u\oplus v).$$

Either input can be recovered, first by its meaning, then its middle bit, then its last bit. Reversing **any** active product applies the same involution $(k,r,d)\mapsto(k,r\oplus1,d)$. Every meaning permutation lifts by toggling the middle bit on odd permutations. The lifts compose. Independent shifts of the last bits with zero total XOR are also symmetries. Together these act transitively on states.

For seeds $X_{u0},Y_{v0}$ the **readable sign** of $(i,r,d)$ is $r\oplus t_i$ with $(t_X,t_Y,t_Z)=(u,v,u\oplus v)$. This makes both seed signs zero and preserves the sign update. The middle bit by itself uses the seed-dependent names. Unlike the [earlier period-four example](../bare/FOURTH.md), the last output bit uses both middle bits symmetrically and omits the orientation.

| Seed middle bits | $x*y$ | Alternative in $E_X$ | $y*x$ | Alternative in $E_Y$ |
|---|---|---|---|---|
| 00 | $Z_{00}$ | $Z_{01}$ | $Z_{10}$ | $Z_{10}$ |
| 01 | $Z_{11}$ | $Z_{10}$ | $Z_{01}$ | $Z_{00}$ |
| 10 | $Z_{11}$ | $Z_{11}$ | $Z_{01}$ | $Z_{01}$ |
| 11 | $Z_{00}$ | $Z_{00}$ | $Z_{10}$ | $Z_{11}$ |

All 96 ordered active pairs generate all twelve states. Projecting to the middle bits fills the six labels. For any input $s=(i,u,a)$ choose a reached partner $t=(j,v,b)$ with $v\ne e$. The cyclic expression $t*(s*t)$ toggles the last bit of $s$ since its last bit is $a\oplus v\oplus e$. This fills every label. Thus the row with seed bits $10$ passes both seed tests while a cyclic return elsewhere still fails. Right and left doubles by $t$ toggle the middle bit and add respectively $v\oplus e$ and $v\oplus e\oplus1$ to the last bit. Hence every active period is exactly four on both sides. These doubles need not be the reversal involution.

## Counts and replay

Run `python3 -IB extrema.py` for [the log](logs/extrema.txt). It lists outcomes in the order both pass, first fails, second fails, both fail. It enumerates all 808 labelled tables through five states, all 4,096 order-distinguishing binary tables, both binary one-sided recovery families and all 13,824 order-distinguishing ternary Latin tables. To test all meaning permutations it searches for lifts of a rotation and a reflection. The 288 fully symmetric ternary Latin tables in that family have counts $48,48,48,144$ for the four outcomes, fixing the two seed indices at zero.

There is also a counting shortcut for arbitrary fibre sizes $(a,b,c)$. Before restricting to generated tables there are $a^{2bc}b^{2ca}c^{2ab}$ choices. In the uniform distribution the two failures are independent, with probabilities

$$\frac{(b-1)(c-1)}{bc},\qquad \frac{(a-1)(c-1)}{ac}.$$

Condition on the two direct products. Each test first needs a new reading of one seed meaning, then a different $Z$ result. The fresh cells for the two tests are disjoint, and these probabilities do not depend on the conditioned values. To count generated tables subtract all proper closures of sizes $(i,j,k)$ recursively. Each such table on a chosen closure has

$$\binom{a-1}{i-1}\binom{b-1}{j-1}\binom{c}{k}\,a^{2(bc-jk)}b^{2(ca-ki)}c^{2(ab-ij)}$$

choices of labels and extensions together. Outside choices cannot affect tests within the closure. The [script](extrema.py) checks this recurrence against the literal enumeration through size five, then applies it at six. The probability statement concerns the unrestricted distribution.
