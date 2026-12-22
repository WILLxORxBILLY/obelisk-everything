# The Derived Join Theorem

On any positive edge, the existing calculus expresses the persistent join of two given bits. Choose names \(a,b\) with \(D(a,b)=1\). The original witness supplies \(a=4,b=39\).

Write \(xa\) for the term that equals \(a\) when \(x=1\) and equals the silent term \(a\oplus a\) when \(x=0\). Encode \(yb\) in the same way on the other endpoint. This is a separate, unary encoding of each supplied bit. A comparison with a silent operand gives zero by the distributive laws of the [existing comparison of terms](../recursive-otherness/Terms.lean). With both operands active, the response is \(D(a,b)=1\). Therefore

\[
B_D(xa,yb)=xy.
\]

Comparing the two complementary encodings makes the answer \(1\) exactly when both bits were zero. Taking its disagreement with the fixed positive reading gives

\[
J_D(x,y)=D(a,b)\oplus B_D((1\oplus x)a,(1\oplus y)b)=x\vee y.
\]

The construction uses one comparison of encoded terms and the fixed edge reading. Every formula built from scalar XOR, the original two bits and arbitrary constants is affine. Its four outputs XOR to zero. The four outputs of OR XOR to one. Thus zero comparisons of encoded terms are insufficient in this formula model, and one suffices. [Lean proof](Join.lean)

Both input bits must be supplied. In particular, the encoding takes a trace bit as input and carries no evidence that an act occurred.

## The Two Composition Laws Theorem

Let \(f\) be any one-bit composition of traces, with \(0\) a two-sided identity. Its first three entries are fixed.

| Input | XOR | Derived join |
| --- | --- | --- |
| \(00\) | 0 | 0 |
| \(01\) | 1 | 1 |
| \(10\) | 1 | 1 |
| \(11\) | 0 | 1 |

These exhaust the possible laws. Both are associative and symmetric under exchanging the inputs. They coexist as operations on the same original 64-name witness. If the first nonzero trace must survive another nonzero trace, the \(11\) entry must be one and the composition is OR. If applying another nonzero trace must be reversible on the one-bit state, the update must distinguish old states zero and one. Since \(f(0,1)=1\), this forces \(f(1,1)=0\) and the composition is XOR.

The unresolved choice is the single entry \(f(1,1)\). The rule making that entry one is equivalent to persistence in the one-bit model. Composition symmetry and the empty identity leave the entry free. A physical law would need to select the update using information beyond those hypotheses. [Lean proof](Join.lean)
