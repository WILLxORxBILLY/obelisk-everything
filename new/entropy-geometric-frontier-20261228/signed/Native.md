# How high an order must a raw reading reach?

[Report](README.md) · [Native tables](words.py) · [Checks](native.py) · [Native results](native.log) · [Independent results](independent.log)

## Exact threshold for the twelve original signs

Condition on the early history. Write $z_0,\ldots,z_8,c_0,c_1,c_2$ for the twelve sign bits, with one encoding negative. In the [original packet](../intrinsic/packet/README.md) the address $R$ has bits $R_j=z_j\oplus z_{j+3}\oplus z_{j+6}$. The answer $X$ is the product of the twelve signs. Indeed $W/2=6-\#\text{negative}$ has the same parity as the negative count. Let $m_r=E[X\mid R=r]$, with uniform active addresses as in the crossing sphere. For a mask $s$ on three bits write $\chi_s(r)=(-1)^{s\cdot r}$. Then
$$
a_s=E[X\chi_s(R)]=\tfrac18\sum_r m_r\chi_s(r),
\qquad m_r=\sum_s a_s\chi_s(r).
$$
Summing over each address bit separately proves inversion. The product $X\chi_s(R)$ cancels precisely the measured triples selected by $s$. It retains the three hidden leaves and all unselected triples. **Its raw product order is $12-3|s|$.** These identities hold for arbitrary conditional completions within each address and sign.

Consider the experiment that reports expectations of individual raw products up to a given order. It includes all marginal tables up to that order by expanding products of bit indicators. It does not pair observations on the same word across tables. If signed depth $d=6/7+4a_0/147$ is supplied, order nine suffices to recover the entire labelled $m$. The upper bound needs only the seven nonconstant masks.

**Nine is sharp even given every unlabelled moment of the conditional means.** Take the two coefficient vectors in increasing mask order, bit zero corresponding to $R_0$,
$$
a^{\pm}=(-2310,\ \pm597,\ 499,\ 0,\ 507,\ 0,\ -417,\ 0)/21038 .
$$
Inversion gives means strictly between $-1$ and $1$. Changing the sign of the singleton coefficient just exchanges addresses $r$ and $r\oplus1$. The signed operators at fixed named rows differ, as do the labelled defects. All permutation-invariant statistics agree. Both give
$$
d=62894/73633,\qquad r^2=55696/73633,\qquad 64U-3r^4=0 .
$$
Here $r$ in the crossing formula denotes the geometric radius. Give word $x$ probability $(1+X(x)m_{R(x)})/4096$ within the early history. This chooses uniform completions within each sign for the counterexample. The two densities with respect to uniform words differ by $(597/10519)X\chi_1(R)$. Distinct raw sign products are orthogonal under the uniform law by flipping one differing bit. Hence all 4,096 raw product expectations agree except this order-nine product. The same pair is realized by the correlated-mark construction of [report 18](../clocks/README.md#110-all-these-crossings-can-occur-none-passes-the-hidden-plane-test).

If the observer has only the crossing equation and the raw product tables, the threshold is twelve. For a sharp failure take the two constant poles of [the crossing sphere](../clocks/README.md#19-all-crossings-with-uniform-attained-names), $m=0$ and $m=\beta$. Use the same completion convention. The density difference is $\beta X$. All proper raw marginals agree. No assumption of low-order independence is needed for either upper bound.

## Address control lowers the sharp order to three

Change the experiment. Grant the original address for dispatch, the effective public turn on $c_0$, and the ability to measure products of a bounded number of output leaves. The cost counts the number of jointly inspected output leaves, excluding the supplied address. Each sample gives one such reading. No sign answer is otherwise supplied.

Let $H$ be the product of the three hidden signs. Then $X=H\chi_7(R)$. Turn $c_0$ precisely when the parity for mask $7\oplus s$ is one. Reading only the three hidden signs after the turn now gives
$$
H'=H\chi_{7\oplus s}(R)=X\chi_s(R).
$$
Each coefficient is accessible, including the mean. Repeating the controlled pulse restores the word because the address did not move.

Order two fails even for any signed permutation of leaves chosen using the original address. In the two rational preparations, fix that address and any two inspected input leaves. At least one hidden leaf is unspecified. Reversing it fixes the address and inspected bits but negates the density difference. Thus every conditional two-bit table agrees. A signed permutation fixed at each original address can only route, permute or complement these entries. This proof allows randomized choices conditional on that address. It does not apply if a control can combine several hidden leaves into one output, branch on additional private data, or reveal more than two input bits by retaining a joint transcript. The three-leaf access and conditional dispatch are supplied operational capabilities. Neither is asserted to be a compulsory observation.

## A legal read and a controlled experiment

[Triad](Triad.obl) realizes the three-leaf restriction of the [public star](../fork/Glide.obl) with one stem and three independent listeners. Each leaf pairs with the stem and is silent to the other leaves. F18 therefore toggles its own bit on all eight states. Listeners read those bits. The parity predicts every suffix of these three turns with exactly two classes. To recover the actual three bits given parity needs four labels, attained by retaining the last two bits. Dropping one gives the collision $(0,5)$.

[Masks](Masks.obl) uses rows $2R+h$, where $h$ is the hidden triple parity. It computes all eight signed products by `other` alone. The four joint bits at masks $0,1,2,4$ distinguish all sixteen profiles, since pairing the first bit with each other bit recovers an address coordinate. Four separate expectations have no such guarantee. The zero-`change` formula for bit seven is the XOR of bits one, two and four. The evaluator's derived tree has cost four, with no claim of optimality.

[Probe](Probe.obl) separates a controlled sign measurement from a subsequent requested overwrite. Given a fixed mask and address access, apply the actual $c_0$ turn when $s\cdot R=1$. Reading the resulting sign measures $X\chi_s(R)$. Apply the same turn again to undo it. This requires the indicated conditional dispatch, or equivalently one can compute the sign product from a joint read without moving the word. The operation is invertible on the support. Preservation of a supplied law additionally requires equal masses across each exchanged rank pair.

When a subsequent reply is enabled, save the disagreement bit, toggle by it, read the reply, restore and uncompute. Dropping the saved bit before inversion gives collision $(8,10)$ even with the mask known. One bit in addition to the shown answer and command suffices and is necessary here. Dropping the mask without retaining the address instead gives $(0,6)$. The additional receipt concerns the overwrite. A pure controlled measurement with retained address needs no such bit. Neither test imposes a clock or a source.

## Computing the new observation

[Bin](Bin.obl) processes one more significant bit of a strict comparison. On equality it keeps the lower comparison, otherwise it takes the threshold bit. It XORs that test into a supplied register and repeats to restore the register. Omitting the lower comparison or threshold from the undo test gives collisions $(0,3)$ and $(0,5)$. The driver composes eleven such comparisons from low to high for the thresholds of section 3. It checks both new labels on every input against the full assignment files, with 150,528 and 1,956,864 total mass units respectively. The threshold readings require access to raw rank and in the second experiment the auxiliary label. The driver supplies the comparisons to make and the output routing. The native word checks the local update.

## Verification

The driver composes the evaluated native columns on all 4,096 words using three visible triples and the hidden triple. It checks the rank formed from the answer, the first six $z$ bits and $c_1,c_2$, with bit zero toggled by $c_0$. It checks 32,768 signed products, 32,768 complementary hidden-triple probes and 131,072 enabled or disabled reply paths. All 528 conditional two-bit tables on the pair of preparations are compared. A separate exact Walsh transform checks the rational witness on all raw products. The native tables cover the local coordinates. The full composition, rational sums and order proof have separate scope.

All 36 judgments and 36 isolated reversals passed twice. The independent evaluator checked all 36 without omissions, including three derived formulas. Raw certification exited 2 at the missing `StandardComplexity` import. Scratch copies removing just that unused import passed Lean, with hashes and printed dependencies recorded in the log. [Replay and toolchain](Replay.md)
