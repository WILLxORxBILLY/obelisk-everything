# Fourteen readings are enough for the answers. Seven products can still be impossible.

[All shifts](rigid.json) · [Interactive differences](../atlas/shifts.html) · [Native decoder](Rigid.obl) · [Lean theorem](Shift.lean) · [Support lower bound](../zero/CAP.md)

## 1. A failed lower-bound strategy

Restrict to the union of the two axes, each axis containing five independent sites with the other five held at zero. A seven-product program has fourteen operand slots for free linear readings, since each operand is a free linear part plus a constant and a mask of earlier gates. An unrestricted decoder of those readings, plus final affine corrections, would therefore be necessary. **It exists.** In fact, we give a layout where no thirteen readings obtained by linear recombination suffice even for one nonzero output parity. And that same layout **cannot** be decoded in seven products.

This is a counterexample to charging fifteen independent readings by joint distinguishability on the two axes. It neither saves a gate in the bank nor establishes fourteen as a minimum for every layout. We use the [exact six-cell retraction](../../price25/EXACT.md). The free bank already includes the local contrasts. On the six labels define three linear readings as the following indicator masks.

| Cell | 0 | 5 | 13 | 12 | 14 | 10 |
|---|---:|---:|---:|---:|---:|---:|
| u | 0 | 1 | 1 | 0 | 0 | 0 |
| v | 0 | 0 | 1 | 1 | 0 | 0 |
| s | 0 | 1 | 1 | 1 | 1 | 0 |

Each has even parity. The true sign is uv. The pair ranges over all two-bit words. With the third reading retained, the image consists of zero and the entire four-point plane at $s=1$. Pullback to sixteen cells gives masks 2639,3951,3503 on the measured contrast basis, with the exact sign identity. The third bit is an ordinary free contrast in this calculation.

## 2. The layout

Write the fourteen positions, from low to high, as $C_0,C_1,X_0,\ldots,X_3,Y_0,\ldots,Y_3,s_0,s_1,t_0,t_1$. On A the five sites supply
$$(C_0,X_0),\ (C_1,X_2),\ (X_1,X_3),\ (Y_0,Y_1,s_0),\ (Y_2,Y_3,s_1)$$
in the orders $(u,v)$ and $(u,v,s)$ above, with t zero. On B exchange X with Y and s with t. These are simultaneous linear readings, each the XOR of its two contributions on the two disjoint site lists. On the intersection only C varies and both answers are zero. Each image has $2^6\cdot5^2=1600$ words and linear rank twelve. Their sum of spans has dimension fourteen.

Write $q(C,X)=C_0X_0+C_1X_2+X_1X_3$ and $b(Y)=Y_0Y_1+Y_2Y_3$. The answer is $(q(C,X)+b(Y),0)$ on A with roles reversed on B. A paid implementation of the first coordinate is
$$ (1+t_0)(C_0X_0+X_1X_3)+(1+t_1)C_1X_2+s_0Y_0Y_1+s_1Y_2Y_3 .$$
On A the two leading factors are one and each Y pair vanishes when its s is zero. On B each X pair vanishes when its t is zero and both s vanish. Exchange letters for the second coordinate. [Native](Rigid.obl) uses nine products per output on all 3,196 distinct words. Its eighteen products prove executability, with no optimality assertion. [Generator](rigid.py) independently enumerates the $2\cdot6^5$ labelled rows, checks a spelling for every distinct word, and tests every ordered pair of words below.

## 3. A general decoder obstruction

Let S be any subset of a d-dimensional binary space and F a two-bit answer on S. For every shift h form
$$D_h=\{F(x)+F(x+h):x,x+h\in S\}.$$
For each nonzero output parity p, take the maximum dimension $b_p$ of a linear subspace U on which $pD_h\subseteq\{l(h)\}$ for one linear functional l on U and every $h\in U$. The least number of linear probes of the d inputs determining pF with an arbitrary decoder and a final affine correction is **exactly** $d-b_p$. Necessity uses the kernel of the probes. Conversely extend l linearly to the ambient space, subtract it, and the corrected value is constant on every occupied coset of U. Use the quotient map. No answer on an empty coset is required for correctness.

With n shared products and two output bits, one nonzero parity is already available with at most $n-1$ products for $n\ge1$. The last gate's two coefficients admit a nonzero annihilator. The earlier products use at most $2(n-1)$ linear readings, keeping any affine correction separate. Consequently
$$2(n-1)\ \ge\ d-\max_{p\ne0}b_p.$$
In particular if $|D_h|\ge3$ for every nonzero h then all three $b_p$ vanish. [Shift.lean](Shift.lean) proves this last obstruction from `Can` in the form `barrier`. For every nonzero shift each parity must have a nonconstant derivative on the total space. Witnesses on S suffice for every extension because all gates define total functions on the bit inputs. The proof records a transcript of operand pairs. When two inputs yield the same transcript, every output has constant derivative in their difference direction. Thus a hard parity requires an injective transcript. [Dependency log](Shift.log).

Even if final free corrections were allowed to come from the original site readings outside these fourteen, the argument still applies to a decoder whose **paid operands** use only this layout. Such corrections would themselves factor on each axis since both the target and the decoder do. Every raw four-bit difference is the difference of two six-cell labels. Thus each free correction vanishes in linear part on the entire axis kernel, and extends affinely to that image span. The two linear spans intersect exactly on the C plane, all of which is attained on both sides. Hence the extensions glue to one affine form.

## 4. Every shift is witnessed

For shifts with no s or t change, use the whole affine A plane with s both one and t zero. On it the ten coordinates C,X,Y have a nondegenerate quadratic answer consisting of five disjoint pairs. Every nonzero shift in those ten bits gives both derivatives for A. Use the analogous B plane for B. The combined difference set includes 00,10,01.

If an s or t coordinate changes, take a cross pair, one endpoint from each axis. The A endpoint has s equal to the s part of the shift, and B has t equal to its t part. Take C at A freely, choose each active Y pair at A freely, and each active X pair at B freely. Inactive pairs are zero there. The other endpoints of these coordinates are fixed by the shift and are unrestricted. If $s_i=1$, the product of that Y pair occurs in A's answer. B's answer has no product internal to the pair, since its regular pairing crosses the two groups. Hence the A and sum parities vary. The B parity varies too, by the coefficient of $C_iY_{2i}$ in these free variables. The t case follows by exchange. Thus no nonzero parity is constant on the differences. In a binary plane this is exactly the test of having at least three points.

[All 10,214,416 ordered pairs](rigid.log) give the exact census. Encode the output as $A+2B$ and the set as the sum of powers of two indexed by the distinct outputs of the difference.

| Mask | 1 | 7 | 11 | 13 | 15 |
|---|---:|---:|---:|---:|---:|
| Shifts | 1 | 651 | 56 | 56 | 15,620 |

Only shift zero gives mask 1. The 16,383 others establish $2(n-1)\ge14$, hence **at least eight products**. For this layout the obstruction survives nonlinear reuse, arbitrary gate order and affine output corrections. An unrestricted program can change its readings.

## 5. An infinite family separating the two tests

Take r independent copies of the five-site layout on each axis, using one common active axis and XORing the answers. There are $14r$ readings for $5r$ sites per side. Every nonzero shift with a changed s or t coordinate admits cross pairs block by block. Keep all choices fixed except in one such block. The three derivatives vary there by the preceding proof. With no changed s or t, use the two full planes across all blocks as before. The exact linear width for **each parity within the given layout**, even with a free final affine correction, is $14r$. The shared decoder costs at least $7r+1$. Thus a proposed universal probe lower bound of $15r$ on the two axes fails by at least r. The diagonal construction uses $\lceil15r/2\rceil$ residual products on other readings.

The same argument works in blocks of three sites with C two bits, X and Y two bits each, and one s and one t. Use $q(C,X)=C_0X_0+C_1X_1$ and $b(Y)=Y_0Y_1$. This gives eight readings per block. A mix of r five-blocks and w three-blocks requires all $14r+8w$ probes after linear recombination and at least $7r+4w+1$ paid products in that layout when $r+w>0$.

## 6. A second native control

[Probes.obl](Probes.obl) uses one three-block and two regular sites per side. The regular sites share two new C bits with private second operands, adding six probes. [Generator](probe.py) and [receipt](probes.json) show the 1,280 words on either side, 16 common words and 2,544 in the union. A fourteen-product decoder succeeds. Every individual probe deletion fails with a recorded collision. That weaker coordinate-deletion check does not prove the derivative theorem for this different layout. Both [native logs](probes.log) and the [second log](rigid.log) include reversed verdicts. Run `bash replay.sh` in this directory. These decoders are defined for the union of axes. The full bank on simultaneous class inputs requires a separate construction.
