# A signed one-wire crossing

[WordCross.obl](WordCross.obl) tests the exact cell in [GroupCross.lean](../GroupCross.lean). The reading under test holds a word on a silent comparison and uses the **ordered product, target first**, on a positive comparison. This is an explicit choice of how to read a signed result. It does not prescribe which comparisons fire or require a signed word at every turn.

The native program uses profile `turn` and `compare` to check which branches occur. It writes out those branches with the archive's [word multiplication and sign operations][example]. The comparison patterns are 1,0 on the left and 1,1 on the right, with a separate positive comparison preparing the right actor. Thus the left result is $xy$ held at the second step, while the right result is $(xa)(ya)$. No native signed turn is introduced.

## The smallest example

Write $J=XZ$, so $ZX=-J$. Start with $x=Z$, $a=X$ and use $y=xa=-J$. On the left $Z(-J)=X$ and X is silent to X. On the right $ZX=-J$ and $(-J)X=Z$, so the result is $(-J)Z=-X$. Changing only $y$ to $+J$ yields the opposite pair of signs. The masks agree each time.

| Actor $a$ | Target $x$ | $y=xa$ | Left | Right | $a^2$ |
|---|---|---|---|---|---|
| X | Z | −J | X | −X | I |
| Z | X | J | Z | −Z | I |
| J | X | Z | J | J | −I |

The native tests also swap $x,y$ in each row, negating both results. The [log](wordcross.log) gives all twelve choices of actor obtained by multiplying X, Z or J by $1,-1,i,-i$, with $y=xa$ recomputed. For those twelve, the left result is $a$ and the right is $-a^2 a$. The six actors squaring to $-I$ agree. The other six give opposite signs.

## Which conjugation?

A separate test fixes $x=Z$ and $y=ZX$ while changing only $a=X$ to $b=iX$. Now both results are $+X$. Conjugating Z directly by either X or $iX$ using the native inverse gives $-Z$ in each case.

The familiar rotation is a different conjugation. If $b^2=-I$ and $b$ is unitary, put $U=(I+b)/\sqrt{2}$. Expanding $(I-b)x(I+b)$ gives $2x$ when $x$ commutes with $b$ and $2xb$ when it anticommutes. Hence $U^*xU$ implements the indicated reading for this actor. The grammar expresses $b$ and $xb$. The sum defining $U$ is external. [wordcross.py](wordcross.py) checks the identity after clearing the denominator with integer matrices for six noncentral actors squaring to $-I$ and all sixteen one-wire inputs.

## Replay

Use Lean 4.36.0 on PATH with the directory containing `ForceDictionary.olean` and the archived Rust binary.

```sh
python3 -IB -u wordcross.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [shared runner](../../six/native/replay.py) checks all 19 judgments and 19 individual reversals. Raw `certify` exits 2 for the unavailable `StandardComplexity` module. Removing just its unused import yields the checked [certificate](WordCross.cert.lean). Some inline read lists export as literal bits. [WordCrossRows.lean](WordCrossRows.lean) imports the exported word terms and GroupCross, checks both masks and phase against the actual `lhs` and `rhs`, and ties the twelve sign discrepancies to the exported bit list. The certificate, GroupCross and the bridge have 95, 12 and 5 axiom reports, all standard or empty.

[example]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl
