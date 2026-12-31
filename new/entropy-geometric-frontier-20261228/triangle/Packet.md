# How much can move while the December crossing survives?

[Report 26](README.md) · [Program](packet.py) · [Data](packet.json) · [Exact checks](packet.log) · [Two advances and one loader](joint.json)

## 1. The actual phase action

The [native construction](native/Native.md) shifts the first address bit by $v\cdot q$ in two fixed total turns, keeping the same raw code $q$. Supply also [the 527-turn advance](../prepare/Design.md) on a specified installation. Both act reversibly. The different availability of the two letters matters. The advance alone never changes the address. The shifting command alone needs one extra comparison for future addresses. Combining them gives a sharp price.

Let $Q_i$ be the raw code at phase $i$, and let $p(v)$ be the least cyclic period of $v\cdot Q_i$. For any nonempty menu of these address commands the least reusable display on each active name is exactly
$$
 i\bmod p,\qquad p=\max_v p(v).
$$
After an arbitrary initial delay the difference between the old and new addresses reads the delayed bit. Equality of all these answers is equivalence modulo the common period, a maximum since all periods are powers of two. Conversely increment and address shifts act on this display. If additional phase permutations are admitted, take the **least multiple** of $p$ among the divisors of 512 on which they all descend. Indeed every invariant equivalence under increment is a coset partition, and the chosen one is sufficient. This is the prediction problem. The complementary problem, maximizing invisible information, takes the **greatest** admissible modulus dividing the invisibility bound.

The [translated sign calculation](../action/Dynamics.md#2-keeping-a-sign-maximally-hidden-at-every-later-reading) says precisely which residues can remain invisible. At every delay, a terminal window of $l=1,2,3,4$ consecutive signs is uniform conditional on the record iff $p$ divides $32,8,2,1$ respectively. For residue records this follows directly from the counts for each residue in [the replay](packet.py). For arbitrary functions the Fourier proof uses the missing orders of the indicator translates. The test concerns one specified terminal reading and permits deterministic scripts. An actual preceding measurement available for feedback is extra information.

For one sign the exact crossing is retained iff $p\le32$. On each address the set of raw masks individually compatible with this under advance is the linear space
$$
 \{v: v\cdot Q_{i+32}=v\cdot Q_i\ \text{for all } i\}.
$$
It has dimension at most five, since $l$ independent masks on the entire raw cube give $2^l$ outputs. Conversely equality requires and suffices that the 32 phase residues are parallel affine flats of dimension four in raw coordinates. Indeed the five affine outputs then identify the 32 residues bijectively. This is the exact missing test on the assignment.

Here are counts of **nonzero masks** by period. Every one has identical compressed action on the old 294 names.
$$
\begin{array}{c|rrrrrr}
 &4&8&16&32&256&512\\ \hline
 \text{prescribed}&0&0&0&0&0&511\\
 \text{Report 24 optimized}&1&2&4&0&120&384\\
 \text{rank-three example}&1&2&12&0&48&448\\
 \text{joint optima below}&1&2&12&16&32&448
\end{array}
$$
In particular a single address command under advance can require nine additional bits or only two. The period of the sign itself is always 512. Original leaf 9 is a different command, a raw flip of sign within an address. [Report 25](../action/Control.md) found 511 versus 265 required binary orbit dimensions for that lift with advance. These linear dimensions are separate from the nine bits to name a phase.

## 2. Simultaneous optimality still leaves a choice

Keep the minimal placement of [the pulse theorem](pulse/Pulse.md). Simultaneously require as many liftable odd pulses as possible, as many original raw address masks as possible under advance without losing the crossing, and as many invisible retained bits as possible at one sign under the whole bank. The three separate ceilings **64, 31 and 5** are attainable together.

For phase $i$ write $i_j$ for its binary digits starting at zero. Put $b=s_i,\ a=i_1,\ t=i_3$. For $t=1$ take $e=b+i_5$ and $u=(i_6,i_7)$ low first. For $t=0$ take $e=i_8$ and $u$ the zero-based index of $i\bmod256$ in increasing order among positions below 256 of its sign and residue modulo 32. There are four such positions by the trace counts. Set
$$
 Q_i=(b,a,e,u_0+ae,t,i_0+at,i_2,i_4,u_1).
$$
Thus bits $1,4,5,6,7$ give exactly the five residue labels in invertible coordinates. The remaining four bits recover the sign and position in the residue. The opposite displacement toggles bit two, adds $a$ to bit three and $t$ to bit zero. Odd masks fixing bits one and four preserve the matching, act by fixed XOR on the five residue bits of phase, preserve the split flag and translate the low three phase bits. By the lift criterion they realize all 64 pulses. All 31 nonzero raw combinations of the five indicated bits work together. All pulses, slides and advances descend on the residue and every resulting cell still has eight words per sign. Under the supplied uniform conditional law every common script permutes these cells, retaining a full terminal sign bit.

**Second realization.** Exchange phases 0 and 256 only. This preserves the residue, opposite displacement, sign and the preceding criteria. It also preserves the entire installed state at each raw input, including private bits. [Exact programs](joint.json) give the same 255-product depth-three loader, seven generating pulse words and both 527-turn advances. The checker reuses the [rank-three compiler](pulse/pulse.py). Its invariant generators depend on the displacement and three low phase bits, unchanged in this new encoding. It checks actual transitions and inverses.

Even renaming every pulse in a directed isomorphism cannot identify these designs. The unique nine-window at every phase forces the isomorphism to match phases exactly. On raw words this is one transposition between codes differing by 4. Conjugating pulse 1 changes its displacement to 5 at a moved endpoint and leaves it 1 elsewhere away from these two edges. The result is no translation. Even if the address controls are also supplied, a sign-reversing pulse cannot be renamed to a sign-preserving slide. This argument works on every address, including under address permutation. A one-position change could never preserve a bijection.

More generally exchange the orientations independently on any of the 128 unsplit pairs. These operations preserve the residue, matching and all lifting criteria. The original private map as a function of the word can be kept, since orientation switches preserve the linear space and its pairing. Thus even the common maximum is nonunique. A specified order may be implemented without any external phase oracle. Selecting a particular wiring is a further specification.

## 3. The maximal joint hidden bank

Fix a stable residue $p\le32$. Among linear comparisons of the installed state require one to be the actual sign. How many can be jointly uniform conditional on that residue at every permitted stop? The answer is **exactly** $9-\log_2 p$. Each cell has only $512/p$ positions. To attain the bound, within each residue group opposite pairs into matched pairs of indices, pairing a double positive with a double negative, and two split indices with each other. Counts allow this since the signs balance and split counts are even. Label the groups by binary indices. Each index bit is a function on opposite pairs. Read sign and one other bit. On unsplit indices take the latter to be the half indicator $i_8$. On split indices take it to be sign plus the within-group index bit. Its opposite difference is identically one. All readings therefore belong to the installed linear comparison space
$$
 \mathcal H=\{f:f(i)+f(i+256)=g(i\bmod8)+c i_3\}.
$$
Every four-point group realizes all four labels. Together with the group index this gives each binary row exactly once per residue. Every legal permutation descending on the residue carries a uniform cell to a uniform cell, so all these joint readings remain maximally hidden at any specified terminal stop. The [basis arrays](packet.json) check rank and all labels. With $p=32$ this gives four simultaneous fair bits including the sign, even though **four consecutive future signs** cannot remain jointly uniform given this residue. The questions are different.

If the observer must also update the hidden answers from their present values alone, any autonomous display containing sign distinguishes all phases under advance by the nine-window property. Coupling the visible residue with the above hidden complement supplies all nine bits and admits such updates on the joint display. The minimal state count is 512 per address. A physical fixed linear carrier has the extra constraints described in [the pulse theorem](pulse/Pulse.md).

## 4. A formula for every conditional fibre

Use the loaded 265-dimensional orbit at one address with full access to the separated rank-534 comparison bank of [Report 25](../action/origin/Origin.md). For **any** subset $S$ of $n$ phases with the counted conditional law, let $J$ be its set of occupied opposite pairs and $D_2$ the set where both halves occur. Write $w_u=(e_{u\bmod8},u_3)$ in nine binary coordinates, and $n_j$ for the number of double pairs at $u\bmod16=j$. Then
$$
 \begin{aligned}
 k&=|J|+\operatorname{rank}\{w_u:u\in D_2\}-1,\qquad \log_2 q=533-k,\\
 \bar W&=\frac1n-\frac{3n^2-2n+24\sum_{j=0}^{15}\binom{n_j}2}{n^4}.
 \end{aligned}
$$
Here $q$ counts common actors, $k$ is affine dimension and $\bar W$ is the fourth return averaged over the full bank. The column model for $\mathcal H$ is $(e_u,i_8 w_u)$. The first entry at each occupied pair gives one independent column, the second contributes its difference. Constant one is available. This proves the dimension and avoids zero in the hull. A zero sum of four columns either repeats points in even multiplicities, giving $3n^2-2n$ ordered choices, or uses two entire pairs with the same $w_u$, in 24 orders. Character cancellation gives the formula.

As the number of residue bits rises from zero through five, the exponents are 269, 401, 467, 500, 517 and 525. At the last stop $\bar W=21/512$. **Five bits of information restore 256 bits of common effective choice.** Conversely one newly disclosed sign gives 65 such bits on average. Reading the first nine signs in order gains one bit of origin information at each step. The cumulative mean gain of log common count is
$$
 \begin{aligned}
 &0,\ 65,\ 158,\ 417/2,\ 471/2,\\
 &999/4,\ 4115/16,\ 8353/32,\ 263,\ 264 .
 \end{aligned}
$$
All comparisons here keep the ambient bank fixed. A pulse requiring the larger 511-dimensional extension changes that bank. These counts belong to the original 265-dimensional preparations. A count of choices makes no selection, execution or history law.
