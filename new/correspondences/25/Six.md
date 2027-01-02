# Six contacts are necessary and sufficient

## 1. Forced by the declared interface

Use [Papers 24, Closed](../24/Closed.md) with one private qubit. The same comparator, on every use and every private vector m, has a classical report and action

$$|a,b\rangle m\longmapsto |a,b\rangle |a\oplus b\rangle U_{ab}m.$$

These are four unknown arbitrary unitaries on the same two-dimensional space. This form follows from linear isometric closure, exact truth and sharp return, as proved there. There is no oracle for its matrices, inverse, memory state, history or phase. The only other quantum tools are signed Majorana exchanges, pair products, paired preparations, pair-sign measurements and discards with classical steering. Allow arbitrary pair wiring. Work in a known signed frame. Keep failed preparations away from the target data.

**Theorem.** A six-contact trial heralds an exact four-mode positive cat with probability **1/17**, for every such device and every initial memory, even entangled with a reference. On success the cat factors from everything else. Repetition therefore supplies exact coherent disagreement almost surely, with 70 raw contacts in expectation with early stopping. Data input may have an arbitrary reference. **No universal exact successful branch with at most five contacts exists**, even with unlimited free paired ancillas, intermediate measurements, postselection and adaptive classical steering. The price is the minimum length of a universally sound heralded trial. We make no optimal expected-time or fixed-deadline deterministic claim.

[Lower bound](Five.md) · [Source and reset](Source.md) · [Exact checks](Replay.md)

### The otherness computation

For a fixed reported parity r put $M_0=U_{0,r}=A$ and $M_1=U_{1,1\oplus r}=B$. Use three binary alternatives x,y,z. The six first occupations, in chronological order, are

$$\boxed{x,\quad y,\quad 1-x,\quad z,\quad 1-y,\quad 1-z}.$$

The second occupation at each slot is the first XOR r. Use the same two modes of each block twice, flipping both before reuse and unflipping with the exact inverse. The complementary bits are original otherness against 1. Each alternative h=(x,y,z) gives the ordered memory product

$$W_h=M_{1-z} M_{1-y} M_z\, M_{1-x} M_y M_x.$$

Write $K_s=2^{-3}\sum_h(-1)^{s\cdot h}W_h$. The central fact is

$$\boxed{K_{111}=0,\qquad\sum_{s\ne111}K_s^\dagger K_s=I.}$$

Proof. Put $C=BA-AB$. Alternating the two visits of a bit around a middle operator M gives $F(M)=BMA-AMB$. Cayley–Hamilton yields $F(A)=(\mathrm{tr} A) C$ and $F(B)=(\mathrm{tr} B) C$, including their literal signs. Alternating x and z first therefore gives $F(M_{1-y})F(M_y)=(\mathrm{tr} A)(\mathrm{tr} B) C^2$ for **both** values of y. Subtraction gives zero. The second identity is Walsh orthogonality applied to eight unitary products. This proof works for arbitrary matrices in the cancellation step. No statistical independence of memory updates is used. A useful extension is any dimension where each pair A,B satisfies scalar monic quadratic identities, or simultaneous block sums of such pairs, block by block. The two parity sectors may use different decompositions.

### Compile the cancellation into allowed measurements

Each block i has two possible preparations.

* **Live.** Start with two Bell pairs of modes, each $(|00\rangle+|11\rangle)/\sqrt2$. Compare one member of each pair. Its first answer is fair and the two alternatives inside that answer have equal amplitudes. After the second visit and frame restoration, flip the second Bell block if r=1 to encode bit h as $|h^4\rangle$. Use an even product with a one-mode sign correction when necessary. In the repeated-bit subspace a pair product takes 00 to 11 and 11 to −00. A sign on the input 11 first implements the literal swap. Both states have even parity.
* **Probe.** Prepare $(|0,r\rangle+|1,1\oplus r\rangle)/\sqrt2$ directly. Both visits return r. After frame restoration project onto the relative minus. This crossing is a single pair read, for instance $-i\gamma_2\gamma_3=X_1X_2$ in one-based Jordan–Wigner order. For odd parity prepare with a compensating spectator. No fine occupation is read.

The free preparations use fresh blocks independent of the private memory. Their interactions may correlate them arbitrarily. For any nonempty subset L of the three bits, keep those bits live and project the others onto minus. **Always prepare x live initially** to obtain r. If x is outside L, read its full cat sign after its two visits, keeping minus. This is the product of two commuting pair signs with an overall minus. On the two-string support, each fine accepted outcome is proportional to a minus bra with an outcome-dependent common factor, by the one-dimensional restriction of the total sign. Its squared coefficients sum to one on that ray. For y,z outside L use probes, prepared after r is known. Require all later live first reports to agree with r. Conditional on the first report this costs a probability factor $1/c_L$, where

$$c_L=2^{|L\setminus\{x\}|}.$$

This counting uses orthogonal alternatives and unitary updates. No branch is conditioned on a hidden label. Postpone the sign projections until all six calls have completed.

**XOR on live blocks.** Fuse the live blocks in chronological first-visit order by the free contractions below. Keep the even tag at every join. The surviving bit is the XOR of the live occupations. In the cat sign basis the resulting map keeps the two all-equal signs and sends them respectively to the same output sign. Hence, with $\ell$ the indicator of L, the output before normalization is

$$|G_+\rangle K_{111\oplus\ell}m + |G_-\rangle K_{111}m,$$

up to the common fine-outcome factor, conditional on matching live parities. Here $G_\pm=(|0000\rangle\pm|1111\rangle)/\sqrt2$. The second term vanishes identically. The first can have zero norm, so heralding is essential.

**Why the contraction is free and signed correctly.** For each block write $(L_i,R_i)$ for its four oriented endpoint pairs with vacuum stabilizers $-iL_iR_i$. On vacuum, $L_1 L_2 L_3 L_4$ and $R_1 R_2 R_3 R_4$ both make the all-one pattern with positive sign. At a join read $-iR_i L'_i$ for i=1,…,4 with eigenvalues $(-1)^{t_i}$. On vacuum every four-bit pattern occurs with probability 1/16 by the vanishing of every nonempty measured product. The output pairs $(L_i,R'_i)$ have occupations $t_i$, because the product of the two old signs equals the measured sign times the new sign. Keep even total t. Correct the occupied outputs using the ordered product of the indicated L endpoints, an even monomial. This commutes with the full four-left flip. Represent the first input flip on the far left and the second on the far right. Both commute through the reads and the correction, and act identically on the corrected vacuum. Their product fixes it. Thus for any retained pattern the map on repeated bits is
$$ |a^4,b^4\rangle\ \longmapsto\ 2^{-2}|(a\oplus b)^4\rangle $$
up to a common phase and the measured state. There are eight accepted patterns. Summing the proportional Kraus maps gives one effective XOR divided by $\sqrt2$. On sign eigenstates that normalized XOR kills unequal signs and passes equal signs with coefficient one. Iterate it on L. The procedure never pays for a coherent four-body sign measurement.

### Select the right comparison without knowing it

The missing all-minus sector is exactly what makes the seven choices complete. Draw L with probability $c_L/17$ independently before the trial.

| L | x | y | z | xy | xz | yz | xyz |
|---|---:|---:|---:|---:|---:|---:|---:|
| Desired sign string, minus = 1 | 011 | 101 | 110 | 001 | 010 | 100 | 000 |
| Tickets | 1 | 2 | 2 | 2 | 2 | 4 | 4 |

At each r the accepted effects sum to $\sum_{s\ne111} K_s^\dagger K_s/17=I/17$. This is true on all incoming memory states after arbitrary failures. Conditional on any history, the probability of needing more than n **further** trials is $(16/17)^n$. No independent private reinitialization or unknown-parameter search is required. Use five fair bits from paired preparations and reject integers ≥17. Expected selection cost is 160/17 fair bits per trial. One may instead cycle the seven settings for a single private qubit. Each $K_s$ is a common phase times a real linear combination of unit quaternions since each path uses three A and three B. Hence each effect is scalar. The probability of a full failed cycle is bounded by $\exp(-\sum_s\|K_s\|^2/c_L)\le e^{-1/4}$ using the memory-independent probabilities. This alternative removes independent ticket randomness, retaining classical feedback and physical measurement.

### Return the original data wires

Prepare the resource offline. Call four consecutive data endpoints $d_i$ and let $D=d_1d_2d_3d_4$, so disagreement reads the sign of −D. Set $L_*=L_1L_2L_3L_4$. On the four auxiliary pairs the cat is $(I+L_*)|0\rangle/\sqrt2$. Measure $T_i=-i d_i L_i$ with eigenvalues $t_i=\pm1$, joint projector $P_t$. Since $\prod T_i=D L_*$, $P_t L_*=P_t D\prod t_i$. On blank pairs $L_i|0\rangle=-iR_i|0\rangle$ and
$$P_t|\psi,0\rangle=\tfrac14 V_t|\psi,0\rangle,\qquad
V_t=\prod_i(I-t_i d_i R_i)/\sqrt2$$
where the denominator applies to each factor. This follows factor by factor on disjoint pairs. Apply the four inverse signed exchanges. The full corrected branch is
$$\frac1{\sqrt8}\,\frac{I+D\prod_i t_i}{2}|\psi\rangle\otimes|0\rangle.$$
Report parity r with $(-1)^r=-\prod_i t_i$. Eight records per answer give exactly the ideal two projectors, even with a reference. This is the established eight-anyon conversion in an explicit return frame. The raw performer never touches the payload. The proof remains valid for entanglement between the payload and private memory when the preparation transcript is ignored, since success has scalar effect. Individual refined records could condition a correlated reference if generalizing beyond one qubit.

## 2. What is supplied

These are paid, repeatable real contacts on stationary, closed, reachable memory and calibrated pair controls. The model grants classical selection, isolation and the indicated routing. Sharp reports can leave the laboratory. No fine record of a coherent alternative can escape. If a preparation secretly measures both operands and retains an unlimited external history, all correct answers coexist with zero cat capability. Exact assertions assume exact physics.

## 3. Price and minimum repair

A trial uses at most three four-mode live blocks, or fewer with two-mode probes and at most one compensating spectator per probe. Twelve modes suffice. There are two raw calls per variable, two simultaneous flips per block including reversal, at most three known frame repairs, at most eight join reads, and at most two sign reads for a discarded x plus one per probe. Preparation and correction require a constant number of other pair operations per block. The ticket, answer, mode frame and measurement flags use bounded live classical workspace if records may be discarded. Logging every failure instead costs linear space in trials, plus rejected random draws. Physical steering, travel, isolation and erasure have no supplied conversion to energy or seconds. Charging all six calls on aborted trials gives expected cost 102. Stop on mismatched live reports immediately at slot two or four. For tickets in table order the expected trial bills are 6, 4, 5, 4, 5, 7/2 and 7/2. For example with both y and z live one always pays two, pays two more with probability 1/2 and the final two with probability 1/4. The weighted sum is 70, so a reached trial costs 70/17 on average. Sum against the geometric reach probabilities to obtain **70 raw calls in expectation**. This does not multiply an assumed independent stopping time and bill. Data conversion adds four pair measurements and four signed exchanges.

Use two such exact comparisons with the three-block tree of [Papers 24](../24/Cost.md) for the signed 197 turn on 013578. The upper bill is 140 raw calls in expectation with early stopping. Opening link 92 permits 2469 at 70. These are implementations, with no direct-turn lower bound on raw calls inferred from the comparison minimum.

## 4. Remaining obligation

Exact comparison at the named interface, private-state restoration and literal original material identity are different claims. [Source](Source.md) proves the latter limits. The theorem supplies an exact herald, with unbounded possible delay. Whether a bounded circuit can guarantee success on every branch with no retries is not established here.
