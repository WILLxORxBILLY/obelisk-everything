# Closing the six-phase product above a fixed floor

## The obstruction for individual expressions

Use [Report 47's actual K and six rays](../recurrence47/Hex.md), the positive ordered product on signed triples at calibration $4/\sqrt3$. Require every successful result to have $0<d\le r\le1$ and $r\ge f>0$. A refusal on a required logical hit is a failure. Let $G(i,j)=i-1$ for $i-j=2$ modulo six and undefined otherwise. Separate the service of **all** finite compositions from one prescribed path.

Even without fixing rays, take a jointly available triple x,y,z at phases 0,4,2 in that order, with an exact one-expression-per-output contract. Form the three allowed pairs and then their three allowed pairs. The [formal determinant identity](../recurrence47/lean/Section.lean) returns the three original expressions multiplied by $h=32\det(x,y,z)$. For instance $K(K(x,y),K(y,z))=hy$. If the first two rounds work then $h>0$. Repeating k double rounds multiplies each by $h^{(4^k-1)/3}$ by homogeneity. Thus **each joint triple must have gain exactly one**. An odd-denominator rational triple has gain of 2-adic valuation at least five. The original six unit operands and all their descendants have odd denominator. Hence no such supply can realize all compositions with single expressions. This is a program witness independent of any chosen delay or probability. The same argument starts on odd phases. A single failing intermediate makes the obstruction earlier.

This does not exclude a specially prepared exact stock. Set $B=(18,2,-2)/21$, $L(a,b,c)=(b,c,a)$, $b_*=8/21$ and $S_{2j}=L^jB$. Use scales $21609/65536,b_*,b_*$ on $S_0,S_2,S_4$. Then $h=(1024/49)(21609/65536)b_*^2=1$. The odd phases are the three legal dual products. The next products return exactly, and the sign tests below give all refusals. Every radius exceeds $1/4$. This prices a different contract at exactly one exceptional operand if one may add arbitrary prepared expressions and use the original bank to make the other two. The even denominator is forbidden in the actual construction below.

## Three simultaneous copies suffice

The six rays are those of $S_{2j}$ and $S_i=K(S_{i+1},S_{i-1})$ for odd i. These references describe directions only. Given two positive inputs of radii u,v on rays i,j, a mismatch with G has zero or negative depth or falls inside the cone. For a match the direction is $i-1$ and the radius equals
$$
   \lambda_i uv,\qquad \lambda_0^2=108/7,\quad
   \lambda_1^2=112/27,\qquad \lambda_{i+2}=\lambda_i .
$$
These are the two values $4t,2/t$ at $t=\sqrt{27/28}$. [Direct multiplication](rail.py) checks every signed pairing before scale selection. In particular $2<\lambda_i<4$.

Represent a live phase by **three actual expressions** on its ray with radii $u,u/2,u/4$, where $1/2<u\le1$. Each input may have an unrelated top radius and history. The fractions describe relations between expressions, never instructions to divide. Attempting the pair of slot indices $\lfloor k/2\rfloor,\lceil k/2\rceil$ for $k=0,\ldots,4$ gives the candidate at $T/2^k$ on a match, with $T=\lambda_iuv\in(1/2,4]$. Use the following fixed decision tree.

* Try 2. Refusal here is exactly a phase mismatch. On a hit retain the result.
* Try 1. If refused, take 3 and 4. Otherwise retain 1 and try 0. On refusal of 0 take 3 instead.
* The three attained outputs, in increasing k, constitute the successor. No other output is written.

Indeed s, the least nonnegative k fitting the wall, belongs to $0,1,2$. The tree obtains exactly $s,s+1,s+2$ and $T/2^s\in(1/2,1]$. Thus **every success, including a probe, exceeds radius $1/8$**. There is no attempt producing a legal but subthreshold cell. Refused overflows exceed one. Phase mismatches are rejected by the original tests. The induction covers all finite products with storage and shared subexpressions. A single hit takes three products and at most one failed attempt. A logical miss takes exactly one refusal. Four attempts are worst-case optimal for a direct three-output transaction using only pair attempts and hit bits. With at most three attempts all must hit, fixing the same index set regardless of input, and all three different s occur at each parity on the stated domain.

For renewal generate all six outputs in parallel, each from its two neighbors. Replace the whole old bank. Alternatively three current phases of one parity generate the next three. The former retains 18 expressions between rounds. Each old phase is used on the left and right once. On each side, any one slot participates in at most two successful attempts per contact. Four successful reads per expression per round suffice. No original seed persists. Every stored value on a later round is an actual descendant. The paired-grade version needs a grade per phase, which can be updated by adding the two distinct grades on a hit. Reading that grade from raw product parity fails by [Report 47](../recurrence47/Service.md).

## Initialization within the same floor

Here is the full directed circuit, with all names local to one cyclic copy. Use $P=(1,0,0)$, $Y=L^2P$, $Q=(20,5,-4)/21$. Build the first line at all three cyclic shifts before proceeding. The input names are the six [Reentry operands](../native/controls.py#L79-L108). Juxtaposition inside K specifies its order.
$$
 B=K(P,Q),\quad p=K(P,B),\quad q=K(B,Q),\quad p'=K(p,B).
$$
Now $p=b_*P,\ q=b_*Q,\ p'=b_*^2P$. Use the already built $Y'=L^2p'$ from another copy. Continue with
$$
 D=K(p,q),\quad H=K(D,Y),\quad x=K(Q,H),\quad y=K(p,H),
$$
$$
 J=K(x,Y'),\quad V=K(y,Y'),\quad
 (K(Q,J),K(p,J),K(p,V)).
$$
The final tuple is $(256,128,64)b_*^6 B$ in the sense of three separate multiples. This follows by bilinearity and the [checked branch products](../recurrence47/lean/Section.lean). All 39 successes are above the floor. The smallest squared radius is $65536/4084101>1/64$ at D. Generate the three missing odd packets by three transactions. This costs 9 more successes and 3 refusals. [The ordered receipt](stock.json) lists every gate, with inputs and outputs, and tests six complete replacement rounds. All 36 potential pairs per bank are separate checks. Only six are needed per renewal. No coefficient is synthesized by its written fraction.

## The exact permission boundary

Logical presence, preservation of operands for repeated use, ordering, binding and retaining successful outputs, the wall response, intact operands after a refusal, and initiation of the next command are declared separately. A refusal can be registered by control flow. No numerical magnitude or phase reader is required. If every interaction consumes both operands to make one output, the finite population falls by one on each hit and perpetual production is impossible. If only the phases are readable, neither ordinary contact parity nor the alternate phase bit can see which scale responses differ. If operation stops, the equations do not resume it. This is a closed mathematical construction conditional on this service contract. No physical instrument, fresh source, random choice or force of motion is inferred.
