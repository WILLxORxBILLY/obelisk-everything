# Three forbidden sign pairs force a fixed-deadline comparison

## 1. What is forced

Use the [Papers 25](../25/Six.md) stationary closed comparator. For parity r put $A_r=U_{0,r}$ and $B_r=U_{1,1\oplus r}$. These are the two unknown qubit updates. No inverse or hidden read is available. Allow free signed pair gates, paired states, pair measurements, a finite classical controller, the specified wiring and isolated outputs. We will test one additional relation, without assuming that unrelated sectors satisfy it.

Prepare two live four-mode blocks as in 25. The first comparison on each uses one mode from each of two independently prepared Bell pairs of modes. The answer r is fair and leaves two equally weighted sharp histories, indexed by the first bit. Label these bits x and y for the two blocks. Keep both live. Use simultaneous flips and their actual inverses to issue the following chronological sequence:

$$x,\ \bar x,\ y,\ \bar y,\ \bar x,\ x.$$

Bars complement both compared occupations. Every revisit has the same report as its first visit. Afterward reverse the known sign frames and relabel the second Bell pair in each block according to its report, as in 25. Each bit is now encoded as 0000 or 1111. For reports r,s define
$$X=B_r A_r,\quad Y=A_r B_r,\quad V=B_s A_s,\quad W=A_s B_s.$$
The four ordered products for 00,01,10,11 are $YVX,YWX,XVY,XWY$. Write $G_u=(|0000\rangle+(-1)^u|1111\rangle)/\sqrt2$. In that basis the coefficient of $G_1G_1$ is
$$D_{rs}=\tfrac14\left(Y(V-W)X-X(V-W)Y\right).$$
Call one such two-block preparation a packet. The desired constraint forbids simultaneous minus signs. The signs are still quantum alternatives.

**Same report theorem.** $D_{rr}=0$. Indeed $YX^2-X^2Y=(\mathrm{tr}\,X)(YX-XY)$ and $Y^2X-XY^2=(\mathrm{tr}\,Y)(YX-XY)$. Subtract, using cyclicity of trace. [Lean](Fixed.lean) checks this over commutative rings. The two-bit schedule is the four-word support 010110, 011010, 100101, 101001 found in the [previous search](../25/rank.txt). It is the smallest support surviving there. The earlier construction used eight terms and a selective outcome.

**Fixed-deadline theorem.** The following circuit is exact on every branch if and only if
$$\boxed{D_{01}=D_{10}=0.}$$
This includes every device in which updates depend only on the first bit, in particular the noncommuting quaternion pair that refuted every positive word in [Papers 24](../24/Echo.md). It allows many different sector actions. No successful event is postselected.

### The actual Obelisk reduction

Prepare three packets on the same memory, giving sign variables $(a,b),(c,d),(e,f)$, with minus encoded as one. The constraint support consists of exactly the 27 Boolean strings allowed by $ab=cd=ef=0$, possibly with some amplitudes zero. A forbidden pair contributes the zero **operator**, so the argument holds in any temporal product even with correlated memory. Use only two kinds of queries:

* Read a sign, consuming it. Measure the two pair signs on the four left endpoints and take the signed product as in 25.
* Compare two signs, learning their otherness. Retain the first sign on a fresh set of four paired modes, consuming the other. Both outcomes work, as proved below.

Apply F15–F16 to the entire live set. A move must keep a physically available plus sign for every allowed continuation. The following finite controller works:

1. Compare a,c. If different, read the retained a. Return b for a=1 and d otherwise. The opposite member of the first or second packet is forced plus.
2. Otherwise a=c. Compare b,e. If different, read b. Return the retained a for b=1 and f otherwise.
3. Otherwise b=e as well. Compare the retained a,b. If equal, both must be zero by the first packet. Return the retained a.
4. If different, read a. For a=1, c=1 forces d=0. For a=0, b=e=1 forces f=0. Return the appropriate untouched block.

The output is never consumed to learn its sign. This is a decision about a permitted action, rather than a requirement that the record identify all six signs. The native [E](E.obl) and [U](U.obl) programs evaluate the decision circuit on all 64 assignments using other and change. Dropping any one constraint leaves Both in the surviving fibre. The returned plus sign on each record is a single ray, so it factors from every spectator.

**Sharp sign budget.** Three packets are necessary in this abstract sign game, and with three packets four queries are necessary in the worst case. [triad.py](triad.py) evaluates the following exact recursion on finite supports. Stop if some coordinate is constant (a known minus can be corrected). For each possible single read or pair disagreement split the support by its answer and project out the consumed coordinate. Win if one question has all nonempty children winning with one less query. Induction on size proves both directions. With one or two packets the controller loses even to exhaustion, since each question removes one sign. The argument assumes the full allowed support and the two listed operations. No lower bound of 18 raw calls for arbitrary circuits follows.

### The physical step that makes the deadline possible

Use the endpoint conventions in [Six](../25/Six.md). For each of four joins measure $-iR_j L'_j$ between the blocks. Write t for the four negative bits and p for their XOR. Restore the surviving pairs to their vacuum frame by flipping the indicated left endpoints. If p is odd include one spare endpoint on an independent spectator mode to keep the product even. Its resulting occupation is known from the record. With the first input flip represented on the left and second on the right, commuting these through the correction contributes $(-1)^{p x}$ for occupation x of the first block. The vacuum contraction has magnitude 1/4 for each t. Thus on the repeated-bit basis the corrected map, up to a common phase and known measured state, is
$$|x^4,y^4\rangle\longmapsto \tfrac14(-1)^{px}|(x\oplus y)^4\rangle.$$
On $G_a G_b$ this vanishes unless $a\oplus b=p$. Each of the eight compatible outcomes has amplitude of magnitude $1/\sqrt8$ and leaves $G_b$. A one-mode phase of $(-1)^p$ on the occupied string leaves $G_a$. Signs are retained coherently. Conditional on a fixed tag the mapping of sign strings is injective, since the deleted bit is recovered from the tag and surviving sign. A destructive read is also injective on the compatible remaining strings. This proves the controller works on superpositions and makes the converse below possible. [physical.py](physical.py) checks all tags, the parity correction, and the final signed four-data read in an explicit Majorana representation.

Use [the corrected four-pair data conversion](../25/Six.md#return-the-original-data-wires) only after the plus resource is ready. For clarity, if $P=d_1d_2d_3d_4$ is the ordered data product, measuring the four signed data-to-left pairs with outcomes $t_i=\pm1$ and undoing the four indicated data-to-right exchanges gives corrected Kraus operator $(I+P\prod t_i)/(2\sqrt8)$ on the original data wires. Report the sign $-\prod t_i$. Eight records per answer give the two exact parity projectors. No hidden comparison is used to implement the comparison of signs.

## 2. What is supplied, and why the qualification is necessary

All four conditional memory matrices are unitary. Strip off determinant phases and use unit quaternions. Every word in a packet has the same overall phase. Each of the four real signed sums is therefore a scalar times a unitary, possibly zero. Each sign-pair probability is independent of incoming memory. For the purposes of the sign controller the probabilities multiply even if the overall preparation is entangled, because each measured record is injective on compatible sign strings. This is not an independent-samples postulate.

Write $X=(a,v)$ and $Y=(a,w)$ in the common normalized frame, with vectors in three dimensions, and $V-W=(0,d)$. Then
$$4D_{rs}=\left(-2(w\times d)\cdot v,\ 2a(w-v)\times d\right)$$
up to the common phase. Thus when $a\ne0$ the precise condition is $(w-v)\times d=0$. When $a=0$ only the scalar triple product must vanish. These conditions also handle zero commutators. Both report directions matter. In particular parallel commutator vectors suffice, and identical sector updates are unnecessary.

**Converse for the stated controller.** If $D_{rs}\ne0$ put $\delta=\|D_{rs}\|^2$. All three ordered reports can equal $(r,s)$, and all six signs can be minus, with weight $(\delta/4)^3>0$. Every comparison then reports equality and the output is minus. No cancellation from other assignments can remove this component, by injectivity with the residual systems retained. Thus the two zero conditions are necessary as well as sufficient. At the other extreme the squared overlap error is at most the mass of any forbidden pair, at most $1-(1-\bar\delta)^3$ where $\bar\delta=(\delta_{01}+\delta_{10})/4$. These bounds concern the prepared state.

**Counterexample to extending the compiler unconditionally.** Choose the first pair of updates $(1+2i,1+2j)/\sqrt5$ and the second $(1+2i,1+2k)/\sqrt5$. For either crossed order the four sign weights are
$$\frac1{15625}(3321,4880,2304,5120).$$
Thus the defect is 1024/3125. Even a different finite adaptive decoder restricted to fresh two-live packets and the sign reads and comparisons above cannot force a known sign on this device. On the positive-probability path of crossed reports every packet has full sign support. Reading a bit of a full cube leaves a full cube. So does comparison with a retained bit for either answer. Injectivity forbids interference on these refined records. This argument allows packet acquisition interleaved with sign queries and feedback. It does not cover arbitrary other pulse orders, changes of encoding, or joint measurements outside this menu.

## 3. Resource price and unconditional improvement

The fixed circuit uses 18 raw contacts, six blocks of four modes, twelve two-mode Bell preparations, known flips and corrections, and at most three four-pair joins and one two-pair sign read. Budget three spare modes if each odd join uses a separate spectator. The data conversion adds four measurements and four exchanges on the surviving block. All the controller memory is bounded. This is a logical operation deadline. Spatial routing, coherence time, scheduling and erasure require actual implementations.

Even for unrelated sectors the same four-term identity improves the earlier universal heralded protocol. Start x live to set r. Select one of the following three plans with probabilities 1/5, 2/5, 2/5. All use the six-slot order above.

| Plan | y | Condition | Kept sign sector |
|---|---|---|---|
| Keep x | two-mode probe fixed at r | y minus | 01 |
| Keep y | live, require r | x minus | 10 |
| Compare | live, require r | equal signs | 00 |

A two-mode probe encodes y as the coherent pair $(|0,r\rangle+|1,1\oplus r\rangle)/\sqrt2$. The relative minus is a free crossing sign. The live plans pay probability 1/2 for the match. In all cases the competing component 11 vanishes, so the kept block is plus. The three allowed sign weights sum to one at each r. Success is exactly 1/5 per reached trial. Mismatches stop at slot three. The expected number of raw calls per delivered comparison is $6+4(3+6)/2=24$, down from 70 in Papers 25. If the five-ticket draw is made from fair bits by rejection, price its unbounded draw time separately. This fallback requires retries. It is not used in the 18-contact circuit.

## 4. Next obligation

Can the sector condition be eliminated by another joint schedule with an arbitrary finite contact cap? The seven-slot obstruction in [Deadline](Deadline.md) and the unlimited-length sign-game obstruction above leave that question open for the general qubit instrument. [Boundary](Boundary.md) gives an independent obstruction to mistaking an observed finite transcript for proof of physical closure.
