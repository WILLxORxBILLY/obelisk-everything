# The same two trees disprove both carrying equations

[Fourth.obl](Fourth.obl) checks the [twelve-reading example](../FOURTH.md) on the original seeds X₀₀ and Y₀₀. At a positive node, take the cyclic order X,Y,Z and let $e$ be zero for a forward pair, one for the reverse. With children labelled $(u,a)$ and $(v,b)$, the new bits are $u+v+e$ and $a+b+u+e$, with addition modulo two. The first bit is a sign. The second reads extra information from the ordered construction. The underlying comparison and turn use only the meanings.

The seed names X and Y below abbreviate X₀₀ and Y₀₀. A silent comparison keeps its target.

| Tree | First product | Final reading |
|---|---|---|
| $(Y*X)*Y$ | Z₁₁ | X₀₁ |
| $Y*(X*Y)$ | Z₀₀ | X₀₀ |

For the actor Y on the right, these are the two sides of the carrying equation on the pair Y,X. For Y on the left and the pair X,Y, the same two trees exchange places. The native `refute covers` confirms that the meaning and sign together cannot recover the second bit.

For cyclic return use $a=Y*X$ and $b=Y$. Then $a*b$ is the first tree. The return $b*(a*b)$ gives Z₁₀ while $a$ was Z₁₁.

## Fourth powers

| Actor | Start | Once | Twice | Three times | Four times |
|---|---|---|---|---|---|
| Y on the left | X₀₀ | Z₁₁ | X₁₁ | Z₀₀ | X₀₀ |
| Y on the right | X₀₀ | Z₀₀ | X₁₁ | Z₁₀ | X₀₀ |

The native program obtains $e$ from ordered word multiplication relative to $q_X=iX$, $q_Y=iZ$, $q_Z=q_Xq_Y$. It compares these products with the chosen output representative via the native inverse. It then computes the two bits with `other` and `change`. Profile turns evaluate both trees and the underlying four-step path.

[FourthRows.lean](FourthRows.lean) checks the exported terms against the two-bit formula. It exhibits all twelve readings from the two seeds. For all 96 active ordered pairs it verifies the original signed product under projection, distinct readings on reversal and exact period four on both sides. It counts 48 cyclic return failures and verifies that for each actor some partner refutes both carrying equations. The [separate census](../CENSUS.md) addresses minimality.

## Replay

With Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable, run

```sh
python3 -IB -u fourth.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](fourth.log) records 18 satisfied judgments and 18 individual reversals rejected at exactly the changed index. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only the unused import and checks the [certificate](Fourth.cert.lean) and companion. Their 38 and 8 axiom reports list standard dependencies or none.
