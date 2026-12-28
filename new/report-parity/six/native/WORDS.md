# Two readings of the same fifteen pairs

[SixGaps.obl](SixGaps.obl) supplies four binary coordinates. [TwoLifts.obl](TwoLifts.obl) tests two ways to represent those coordinates by real signed words. The signed multiplication law is an extra input. The comparison table alone does not choose between these two ways.

Use labels $i=(L,R,B,C)$ with integer code $L+2R+4B+8C$. The bits represent membership in the **translated** record. A word such as JX places $J=XZ$ on wire 1 and $X$ on wire 2. In each wire the normal order is X before Z. Only the real phases $0,2$ occur, corresponding to $+1,-1$. The order of representatives is always L, R, B, C.

| Basis | L | R | B | C | Negative squares among the six |
|---|---|---|---|---|---|
| q | JX | JZ | XJ | ZJ | All six |
| d | XI | ZI | IX | IZ | LR and BC |

For the representative $w_i$ with the indicated ordered factors, write $w_iw_j=(-1)^{f(i,j)}w_{i+j}$. Multiplication of the two-wire words gives

$$f_d(i,j)=R_iL_j+C_iB_j,\qquad f_q(i,j)=f_d(i,j)+L_iL_j+R_iR_j+B_iB_j+C_iC_j.$$

All bit sums are modulo two. To get the first two terms, move the new L and B past the earlier R and C. To get the diagonal terms, cancel repeated basis factors using their squares. Both choices therefore give the same order quotient $(-1)^{f(i,j)+f(j,i)}$. Taking $i=j$ instead gives square bits $LR+BC$ for d, and $LR+BC+L+R+B+C$ for q. Precisely the second formula selects the six rows. In each named plane, adjoining the two scalar signs gives eight elements. Six have order four in q and two in d. These are the quaternion and dihedral tables respectively.

## Changing a representative

The native check also uses $-q_L=q_Lq_R^2$. Here a raw sign is the coefficient in the X-before-Z convention. Each row compares two ordered products. Their quotient has zero masks and is a scalar.

| Products | Forward sign bit | Reverse sign bit | Quotient sign bit |
|---|---|---|---|
| $q_L,q_R$ | 1 | 0 | 1 |
| $-q_L,q_R$ | 0 | 1 | 1 |
| $q_L,q_B$ | 1 | 1 | 0 |
| $-q_L,q_B$ | 0 | 0 | 0 |

Changing that sign leaves squares and relative signs unchanged. Changing from q to d on the **same labels** changes squares, so that change is more than a choice of representatives.

## Forgetting the named planes

Both bases generate the same 32 real signed words. The finite [reindexing proof](WordRows.lean) gives the exact correspondence for these particular representatives. Let $T$ toggle all four bits when their parity is odd. Set $P(L,R,B,C)=(C,B,R,L)$ and $h=LR+BC+LB+RC$. Then

$$w_i^q=(-1)^{h(i)}w_{T(Pi)}^d.$$

For example $L$ goes to $LRB$ and $LR$ goes to $BC$ with a minus sign. Thus the identification moves the named planes. When comparing with the [abstract lift](../SixLift.lean) written in $(Z,X)$ order per plane, the d word has coordinates $((R,L),(C,B))$. Reversing the label order contributes $LR+BC$ in addition to the two cross terms in the correction. [WordRows.lean](WordRows.lean) checks the explicit formula against the language's own signed products, independently of the abstract proof.

## Replay

Use the prebuilt ForceDictionary kernel and obelisk-lang from the report-parity study, with Lean 4.36 on PATH. Supply the path to the original SevenIdeal.obl as the third argument to the first command.

~~~sh
python3 -IB replay.py "$KERNEL" "$BINARY" "$SEVEN"
python3 -IB replay_signed.py "$KERNEL" "$BINARY"
~~~

The first replay checks the four original columns and the six-point gap table. Its [finite bridge](GapRows.lean) links the program's case domains to every unordered pair. The second checks the [signed receipt](TwoLifts.json), the exact square and order scalars and the section change. It independently verifies all 256 ordered products per section and the eight-element factors. Neither script executes archive scripts. Replays compare evidence byte for byte. The raw exporter exits 2 on the unavailable StandardComplexity module. Following the language study's procedure, the replay removes that single unused import and checks all remaining Lean declarations. The two logs record the actual hashes and outcomes.

[Gap replay](replay.log) · [Signed replay](replay_signed.log)
