# 21.10 · A sharp price for actual restoration

![Two working protection matrices and their inverse tables](atlas/05.png)

**Terminal fault contract.** Keep the selected program of 21.5–6, use each letter once and fix the roster. Demand the order and the exact location of either no fault or one sign change on **any** terminal resident. The fault occurs after encoding has finished. Extra roles must be positive descendants. The final grade list is the same for either order, still of rank eight. Only current closed products, known grade data and fixed code are available. There is no old signed bank or retained order bit. Readout, subsequent control and inverse operations are reliable.

**Theorem.** Thirteen resident roles suffice and are necessary. Five binary reads suffice and are necessary even adaptively. The recovered location admits a two-hit sign repair followed by actual inverse operations.

**Lower bound.** With $n=8+k$ occupied roles, 21.7 gives at most $2^k$ distinct terminal answers, including the full joint set of all closed products. There are $2(n+1)$ distinct required replies. For $0\le k\le4$, $2^k<2(9+k)$. For $k=5$ there are 28 replies. A binary decision tree therefore needs depth at least five. The argument prices order **and** fault localization. Refer to the [reference integrity result](LEDGER.md) for the different decision-only question on a different bank.

<!-- page -->

## 21.11 · Encode using only positive births and hits

Slots 0 through 7 below are the occupied installed basis, in script order. Slot 8 is the finished witness. Use the following four recipes in order to create slots 9 through 12. Each digit indexes a current slot. Start with the ordered product of the first two, made on a hit. Each further digit hits that same child. No other helper is needed.

| Roster | 9 | 10 | 11 | 12 |
|---|---|---|---|---|
| E | 06374 | 01725 | 145678 | 237658 |
| U | 12458 | 04762 | 037125 | 041638 |

Each row costs four births and fourteen subsequent writes. All grades are distinct. The resulting lists, in slot order, are

* E · $27,134,4,7,58,226,91,136,69,245,243,200,119$.
* U · $226,134,27,7,58,39,91,139,69,197,19,212,71$.

For each extra slot $8+i$, take the ordered product of the installed basis slots in mask $a_i$ in increasing slot order, followed by that extra slot. Use **no inverse** in this convention. The grade vanishes. Collect the negative signs into bits $i=0,\ldots,4$, low first. Subtract the raw clean $AB$ offset by XOR.

| Stock | $a_0,a_1,a_2,a_3,a_4$ | Offset | Clean $BA$ after XOR |
|---|---|---:|---:|
| E | 51, 217, 167, 193, 223 | 25 | 25 |
| U | 23, 33, 213, 175, 76 | 15 | 19 |

Each hit, ordered coefficient and relation can be checked from 21.0 and these tables. The [replay](repair.py) does this for both stocks and all 256 root signs. The [native controls](native) compute raw signs independently on the canonical inputs.

<!-- page -->

## 21.12 · Decode, correct, reverse

Propagate the arbitrary initial sign bits by XOR through every hit. The installed basis is invertible on those bits. By 21.6, after the service $X$ has acquired a constant minus and the witness is a fixed signed product on the other basis roles times the order sign. Every new child is another such product. Its basis coefficient mask necessarily equals its grade coordinates, since both obey the same XOR rule. The closed reads therefore cancel every initial choice.

Write $H$ for the five rows $a_i$ extended by the corresponding row of the identity of size five. Let $h_j$ be its column $j$, with $h_{\varnothing}=0$. The normalized response is
$$
                 h_j + t\, [BA],
$$
where $t$ is the last table column. For no fault then slots 0 to 12, the two lists of $h_j$ are

* E · $0,31,21,20,18,19,5,26,30,1,2,4,8,16$.
* U · $0,15,9,29,24,5,10,20,12,1,2,4,8,16$.

In each case the list and its translate by $t$ are disjoint with no duplicates. This finite certificate proves the upper bound. [Lean](proof/Stock.lean) checks both disjoint unions and the strict shortage below five.

For a damaged slot choose any installed basis member hitting it, which exists by nondegeneracy and spanning. It is distinct from the damaged slot. Two successive hits by that odd actor restore the grade and negate the word. One successful positive turn cannot do this since it changes the grade. Uncompute the four recipes in reverse order, verifying the birth values before discharge. The recovered order determines which sealed inverse lists to issue. Retain the decoded output through any cleanup that needs it.

This corrects a late fault. A corrupted witness before fan-out can be propagated consistently to all descendants. The resulting bank is a clean codeword of the opposite order. Guaranteed recovery across that earlier cut is impossible by these terminal tests.
