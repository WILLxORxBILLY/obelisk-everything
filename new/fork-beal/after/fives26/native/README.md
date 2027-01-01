# Two fives · Construction, symbolic proof and failed saving

[Native program](TwoFives.obl) · [Compiler](five.py) · [Native evidence](certificate.json) · [Independent polynomial audit](symbolic.py) · [One-product reversal](Alias.obl) · [Replay](replay.sh)

## What is supplied

Use the [four-turn instance](../../bank24/FOUR.md) and the two-call switch format of [Report 24](../../bank24/FUTURES.md). The input to this straight-line program is the forty tap bits after capture. The ten sites vary independently. The calibration arrays are actual attained cells, each replayed through the original 45-bit spelling validator. The requested bank comprises all products of rows at each common future. The same vector of locally selected actions applies to every factor in one request. Only binary `change` is charged. Bits can be reused, and `other` on bits denotes XOR.

[Construction](five.py) adapts [Report 25's tensor compiler](../../price25/pair.py) to five copies of edge 01 followed by five of 12. The [switch program and log](native.log) record the calibrated physical columns, five 11s and five 14s in decimal. The row masks are 31 and 1,023, so XOR recovers either class sign. The route check compares the actual switch action with its column formula at all 1,024 sign corners.

One class basis consists of the unit, thirteen contrast labels on each of its five sites in site-major order, and the class XOR Q of the initial signs. It has 67 entries. The [actual contrast computation](../../bank24/four.py) gives the first four labels as raw bits, nine more by products, and $q=ad+v$ with v indexed by mask 4,975 on the thirteen labels. By the common-future decomposition the full bank is the tensor product of these two bases. Its coordinate $(i,j)$ is `y` followed by $67i+j-1$ for all pairs of indices from 0 to 66 except $(0,0)$. Thus `y65` is the second class XOR, `y4421` is the first, and `y4487` is their product.

## How the 4,454 products are built

| Native wires | Count | Role |
|---|---:|---|
| w0–w39 | 40 free | Input bits in site order, least significant first |
| w40–w129 | 90 | Nine products for each local contrast basis |
| w130–w4354 | 4,225 | Each of 65 first-class contrasts times each of 65 second-class contrasts |
| w4355–w4362 | 8 | Shared products for the two class XORs |
| w4363–w4493 | 131 | Either class XOR times opposite contrasts, and the joint product |

Following [the disjoint recovery construction](../../price25/CODES.md), each row below takes one product $(\sum_{i\in J}a_i)(\sum_{i\in J}d_i)$. XOR the mixed terms from the 4,225 already available to leave the diagonal. The raw products themselves can contain mixed terms.

| Wire | J, sites indexed from 0 | Include corrected result in |
|---|---|---|
| w4355 | 0,7 | A |
| w4356 | 1,8 | A |
| w4357 | 2,9 | A |
| w4358 | 3,5 | B |
| w4359 | 4,6 | B |
| w4360 | 3,7 | A and B |
| w4361 | 4,8 | A and B |
| w4362 | 9 | A and B |

Each A site occurs an odd number of times in the A sum and an even number in the B sum. The roles reverse at B sites. Add the corresponding free contrast corrections to obtain the class XORs. The unit and forty raw coordinates leave a dimension floor of $67^2-41=4,448$. This construction has six additional directions. Establishing a matching lower bound against other programs needs a separate argument.

## What was actually executed

The native domain uses 256 rows indexed by $16u+v$, $0\le u,v<16$. Local positions within either class run from 0 to 4. At position i in A set the cell to $u+2iv\bmod16$. At j in B use $v+2ju\bmod16$. Each cross-class projection is a bijection on the 256 pairs by the odd determinant $1-4ij$. The native run compares **every** wire and all 1,148,928 output bits on these rows. The outputs and unit have rank 251 there. The free sign fibre realizes all four pairs of class answers. Either class answer alone fails to determine the product. The pair derives it. The blank record gives a free response at zero and is infeasible at one. The literal product target occurs only in the test following the outputs. The checker charges 4,454 products. All six reversed judgments fail with the same goal evidence. The bit-parallel deletion checks in the compiler replace each one of the eight diagonal products by zero, one at a time. Each deletion changes outputs on 64 native rows. These deletion tests are separate from native execution.

## Why the identity holds on all 1,099,511,627,776 inputs

[The independent auditor](symbolic.py) parses the paid and output portion of the checked native source. It recognizes only assignments to the next wire using earlier wires, `other` and a single outer `change` on each paid wire. It first compares the forty raw arrays to the declared cells, then treats each raw wire as an independent variable. It represents a squarefree polynomial by its set of monomial masks. XOR takes symmetric difference. A product adds every union of a pair of masks modulo two. This exactly implements the Boolean identities $x_i^2=x_i$. Equality of the resulting polynomials implies equality on every bit assignment. Conversely these polynomials are unique by subset inversion.

The auditor reconstructs the orbit and difference rank from the saved local actions, checks the independent thirteen-label basis, inverts each sixteen-entry local truth table, forms both tensor factors, and matches all gate identities and every output polynomial. Binary elimination gives demand rank 4,489 including the unit and wire rank 4,495 including the unit. Of all 256 XOR masks on the eight raw diagonal products, only masks 0, 31, 231 and 248 lie in the demand. The latter three select both class sums by XOR, A, and B respectively, up to existing terms. See [counts and hashes](symbolic.json) and [the log](symbolic.log). This is an exact symbolic check of the specified circuit. The native evaluation remains confined to its declared rows.

## Why a calibration-only saving is unsound

[Alias.obl](Alias.obl) replaces `w975 = change(w4,w20)` by `w975 = w130`, where `w130 = change(w0,w20)`. On every calibration row the first two A cells have the same low bit. This **4,453-product** program agrees on every output on all 256 rows, even though each cross-class projection separately covers all 256 pairs.

Append the legal cell tuple $(0,1,0,0,0,1,0,0,0,0)$. The [reversal](alias.py) checks its exact spelling and finds a single mismatch on the augmented domain. At row 256 the output `y938` should be one and is zero. The marker `held` occurs only in the test. Native `force` proves the error bit zero on the original fibre, one on that added case and free on their union. All three opposite judgments fail. On the complete cube only `y938` can change, since no other wire uses `w975`. Its error is $(w0+w4)w20$, one on exactly $2^{38}$ inputs. [Receipt](alias.json) and [log](alias.log). This falsifies that particular saving.

## Reproduce

Set `BIN` to the absolute native CLI path as in [Report 25](../../price25/README.md). Run `bash replay.sh` from this folder. The script checks generated source and receipts byte for byte, replays both native programs with the extra opposite judgments, and runs the polynomial audit independently. Python 3.12 and the existing study files suffice for the symbolic check. The construction neither retrieves a historical spelling nor authenticates physical execution.
