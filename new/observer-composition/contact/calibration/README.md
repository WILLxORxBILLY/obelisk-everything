# Five relative signs on the original issue word

[Emitter and independent arithmetic](act.py) · [Six traces](results.json) · [E one](EOne.obl) · [U zero](UZero.obl) · [U detached](UDetached.obl)

**Conditional interface.** An actual pulse of type $i$ has a fixed orientation $\delta_i$ in $D=M^\perp$. On a supplied signed probe of grade $t\in D$ its extra action is conjugation by the corresponding homogeneous word. The orientation therefore preserves the grade and changes the sign by $B(\delta_i,t)$. This test requires four simultaneous probe legs at two designated pulses, one selected probe at two later pulses, a retained signed comparator for each, and continuity of the orientation through inverses. The native program explicitly evaluates the indicated conjugations. It cannot establish that an external pulse really applies to these legs. The probes live on the calibrated signed-word interface. They are extra inputs, not new occupied ports.

Take [the original installation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8683c63e0ae265443306abbe5ea9a2784b8cd677/new/blueprint-eight/REPORT-23.md) on E or U, $A,B,C,D_\mathrm{actor},E=36,96,67,99,100$ and initial target 128. The native grade computation starts at the original eight ports. It produces 3 on the retained parents, adds 64 through the silent write, and runs the bank's five authorized installation updates. The word `AACBEBDDC` traverses $128,164,128,195,163,163,195,160,195,128$, with refusal of E at position five. The supplied schedule includes the correct reverse order. The signed probes here implement the separate orientation action on the complement alone. No coherent sum gate or endogenous reverse label is implicit.

## The calculation

Let $M$ be spanned by $H_i+63$ for the first four actors. The complement has grades

~~~
0  5  58  63  82  87  104  109  138  143  176  181  216  221  226  231
~~~

Use $P=(5,58,82,138)$ with dual $Q=(82,138,143,104)$. The four-by-four comparison matrix $B(P_i,Q_j)$ is the identity. Put $u=\delta_A+\delta_C$, $v=\delta_B+\delta_{D_\mathrm{actor}}$. The first and third letters of the alphabet act on all four probes at **positions 2 and 3**. Multiplying each result by the inverse of its original yields the central word of sign $b_i=B(u,P_i)$. Hence $u=\sum b_i Q_i$.

Four native indexed selections `read([unitw,dual_i],b_i)` followed by four ordered multiplications construct a signed probe of grade $u$ in the running program. The section sign of this new probe need not be known. Retain its initial representative, then use the second and fourth actors at **positions 6 and 7** on that probe. Multiplication by the inverse of the retained input and one more sign reading gives exactly $\Gamma=B(u,v)$. On rollback, invert the actual conjugations in reverse order, restore all five probes, clear the selected probe against its held representative and restore the original grade roles. The static evaluator retains intermediate expressions and the answer.

The signed word section uses the same $q_{255}$ diagonal and ordered XZ arithmetic as the [main native test](../native/README.md). The procedure only uses commutators, so a consistent change of section leaves it intact. Independent integer arithmetic checks all $16^4=65,536$ orientation tuples in the complement. This algebraic sweep does not grant physical availability for those assignments.

| Scenario on each bank | Actual orientations A,B,C,D | Probe source | Selected grade | Five bits | Independent Γ |
|---|---|---|---:|---:|---:|
| Zero | 0,0,0,0 | Actual | 0 | 00000 | 0 |
| One | 87,143,0,0 | Actual | 87 | 11101 | 1 |
| Detached | 87,143,0,0 | Zero copy | 0 | 00000 | 1 |

The two nonzero test orientations have $q_{255}=0$ and $B(87,143)=1$. The held-out diagnostic compares the two ordered composite products of the four actual orientation words, after the probe readings. Its extra visibility is supplied solely for this control. It is absent from the five-bit decoder. A receiver of those five results and grade trace cannot distinguish Zero from Detached. Giving the direct composite word to the receiver as a free test would change the tariff.

## Bill and checks

The 17 signed literals are one identity, four actual orientations, four detached controls, four probe roots and four dual roots. There are ten forward probe conjugations and ten inverse conjugations, each costing two multiplications and one inverse. Five closed sign comparisons take fifteen more operations. Four multiplications form the selected probe, two clear its restored value and nine perform the held-out comparison. In total this is 90 `enact` expressions plus four indexed reads. The profile program spends 28 turns, two productions and four additions. One further `other` expression computes diagnostic agreement. It emits nine grade flags, five relative signs, a repeated output bit, the independent sign and the agreement bit. Another 328 diagnostic comparisons check every listed profile under the original spanning panel. The evaluator retains 105 named signed expressions. Shared physical control of the pulse and its probes would cost its own implementation.

Use `B=/absolute/path/to/obelisk-lang bash verify.sh` here. All six files regenerate byte for byte. The native result is compared against exact grade, sign and word calculations. Both judgments in each file are separately reversed, for twelve expected single-index failures.
