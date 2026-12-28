# Can otherness start a comparison?

[Change the timing rule](index.html) · [Lean](Activation.lean) · [Finite checks](test.py) · [Results](check.log) · [Obelisk recovery trials](recovery.json)

**Otherness alone leaves occurrence undecided. Even ongoing interaction can continue forever without activating self-simulation.** In the previous model, however, two potential moves can become distinguishable by internal means before anything predicts them. And two successive turns can produce a delayed response without an independent clock or switch.

## What must happen and what could happen

The [actuality argument](../../Otherness-Actuality/README.md) admits the same complete comparison algebra with every possible interaction performed or none performed. Granting the algebra does not establish that any operation takes place. Here we grant more. A pair already interacts at every step. A forecast means the [previous device](../simulation/README.md) actually computes both candidate states before acting. A different question is whether those states *would be distinguishable*. A third is whether a response changes the default move. These have different answers.

Let $B(x,y)=1$, $z=x+y$, and let $r$ be a retained reference. Write $a=B(x,r)$ and $b=B(y,r)$. The available moves are $L(x,y)=(z,y)$ and $F(x,y)=(z,x)$. Both preserve the positive pairing. In charge arithmetic $L$ turns the left charge about the right. $F$ also turns the right about the new left. Throughout this study the order of the two slots and the reference are supplied.

| Present readings | After L | After F | Internally distinguishable alternatives? |
|---|---|---|---|
| 00 | 00 | 00 | No |
| 01 | 11 | 10 | Yes |
| 10 | 10 | 11 | Yes |
| 11 | 01 | 01 | No |

The update is $(a,b)\mapsto(a+b,b)$ or $(a+b,a)$ over the binary field. When $a\ne b$ the new right readings distinguish the moves. When $a=b$ the common turn about $z$ fixes $z,r$ and interchanges $x,y$. Hence every test invariant under common turns agrees on the two possible outcomes. This includes all [adaptive internal comparisons](../../charge-observer/README.md) constructed from the three resulting charges using XOR, turns and pairing. An independently held old charge or a record of the move is additional information.

**Opportunity theorem.** From any nonzero reading, one of the present and next configurations has distinguishable alternatives, regardless of which move occurs. This holds at every later round because neither move crosses between 00 and the other three. At 00 the alternatives remain indistinguishable forever. Thus even an arbitrary succession of these moves cannot suppress opportunities for two consecutive rounds on the nonzero sector. There is no duty to evaluate either alternative.

## The old rule cannot start from off

The original simulator runs on a live pair exactly when $b=0$. While off it applies $L$, which leaves $b$ fixed. With $r=x+y$ and a positive initial pair, both readings are 1. The path $11\to01\to11\to01\to\cdots$ has a changing charge on every step and a distinguishable choice every other step. The simulator never runs. The same trajectory can be executed on live pairs by XOR alone, without even consulting the reference.

## What a delayed start would require

Take any deterministic system with default motion $D$ satisfying $D^2=I$. Its update $H$ agrees with $D$ off a set $G$. Until the first activation the only possible states are $s$ and $D(s)$. Consequently there is ever an activation exactly when one of these lies in $G$. From an inactive state a first activation must occur on the next round or never. If that first attempt is blocked by substituting the default, the system returns to the original inactive state, then reactivates one round later. The [previous immediate retry](../recurrence/README.md) and this delayed first start cannot occur at the same attempt under these hypotheses.

Now leave the timing rule free among all 16 Boolean functions of the two readings. While inactive execute L. When active forecast both moves, taking F if their predicted right readings differ and L otherwise. Ask which rules admit a trajectory that starts inactive, activates later and then remains inactive forever. This is a conditional classification. We do not assume the universe must exhibit such a trajectory.

**Exactly the following choices work.** Start at 11, keep 11 and 10 off, and activate at 01. The choice at 00 has no bearing on this trajectory. To see necessity, the only default motion changing readings is $11\leftrightarrow01$. Activating at 11 cannot close because both moves send it back to 01, from which the default returns to 11. Activating at 01 sends it to 10, which must stay off. Conversely these choices give $11\to01\to10\to10\to\cdots$. A block gives $11\to01\to11\to01\to10\to\cdots$. If a forecast is forbidden when outcomes are internally indistinguishable, only the 01 rule survives. Knowing that outcomes differ is insufficient for timing since they also differ at 10.

## A fixed composition that produces the response

With the same ordered charges and reference at every step, apply

$$
z=x+y,\qquad u=T_r(y)+y,\qquad w=T_z(u)+u,\qquad (x',y')=(z,y+w).
$$

The elementary turn is $T_q(t)=t+B(t,q)q$. The first difference is $u=br$. Consequently

$$
w=B(y,r)B(r,x+y)(x+y)=b(a+b)z.
$$

The right charge changes exactly at 01. The same wiring operates on every round. The first turn registers whether the right charge meets the reference positively. The second transmits that difference through the sum of the two charges. At 11 the first difference is present but the second vanishes. At 01 the difference passes both stages. At 10 the first stage is silent. Breaking the order of the roles changes the response. The formula describes an already operating device, with temporary results discarded at each boundary. It supplies neither a first occurrence nor a proof that a separate forecast was computed.

**Two successive turn layers are necessary in the following circuit class.** Permit constant-free XOR of charges, arbitrary reuse of wires and any number of parallel turns on XOR inputs. With only one layer, the pairing of two such inputs is affine in $a,b$ because $B(x,y)=1$. Every output coefficient in the ordered generating triple is then affine. For independent $x,y,r$ the coefficients are unique. All four reading patterns occur independently in dimension at least four, by taking $r=d+bx+ay$ for a nonzero $d$ perpendicular to the live plane. The required coefficient of $x$ in $y'$ is $b(a+b)$, whose four values have XOR one, impossible for an affine function. This lower bound is a written argument. Lean verifies the nonaffinity and circuit formula. The finite checker also spans all 64 parallel turn choices together with direct wires and excludes the target. This is a bound on realizing the full update over all live triples in this circuit class. It is not a bound on an arbitrary detector, or a device with additional operations or a restricted initial set.

## Checks and scope

Run ./check.sh with a built Obelisk v6 checkout as optional first argument. Lean verifies the underlying identity of the charge updates, timing classification, opportunity theorem, symmetry and composition. The enumeration tests all 129,024 live triples on the six-bit space. The explicit forecast controller and fixed composition agree at every input and therefore on every ensuing trajectory. On the smallest plane Obelisk cannot recover the implementation label from five rounds of full states, nor distinguish 01 from 10 by opportunity alone. A supplied implementation tag and full reference readings respectively are positive controls. The [browser tests](browser.log) check the reading-level replay.

The distinction between implementations concerns the specified computation. Someone could interpret the fixed circuit itself as an implicit forecast. Equal state trajectories cannot settle that interpretation. Neither mechanism establishes experience or valence.
