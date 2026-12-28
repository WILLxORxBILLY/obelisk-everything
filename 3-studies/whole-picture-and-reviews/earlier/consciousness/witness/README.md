# Can a system witness its own persistence?

[Lean and computational log](check.log) · [Obelisk requests and replies](recovery.json) · [Prior recording model](../persistence/README.md)

**A distinction can persist forever without the system being able to tell.** The four-name recorder gives an explicit example. Making the old answer available for later use requires a further capability. Certifying that it was continuously intact is a different task again.

## 1. A counterexample with an actual memory

Use the binary comparison model with four pairwise positive names A, B, C, D. Put $j=A+B+C$. The ordinary question $p(z)=B(z,j)$ asks whether the current readings can be reproduced within A, B, C. A register contains two independent coordinates d and e with $B(d,e)=1$. Both are perpendicular to the original space. Write $K=D+d$. The ordinary recording turns are around A, B, C and K, where a turn means $T_q(z)=z+B(z,q)q$.

For every reachable endpoint $z=y+rd$, the current charge is y and $r$ records the parity of changes of p. The initial answer is

$$b(z)=B(z,j+e)=p(z)+r.$$

Take two histories. Start with A and turn around A to reach A. Start with A + D and perform the recorded D turn to reach A + d. The present answers coincide. The old answers are zero and one.

All four ordinary operations fix d, preserve b, and send $z,z+d$ to another such pair. Every reachable probe is silent to d. Thus no sequence of ordinary trials on the two states can ever yield different readings. Adaptive choice cannot help because equal previous readings select the same next instruction. [Lean induction](Witness.lean#L27) · [General result for reversible extensions](../persistence/Recall.lean#L33)

This is stronger than saying the device has not looked yet. Even if it applies the ordinary operations indefinitely, it cannot tell which past it carries. Obelisk Local found 15 ambiguous classes among the 31 reachable states using every reachable probe. The remaining class is silence.

The meaning of *real distinction* matters. In the larger comparison space the difference d has a partner e and is real. If identity instead means agreement on every internally available experiment, the pair is one state in that quotient. Requiring distinctness **in that quotient** already requires some internal witness. It does not derive one from persistence in the larger space.

## 2. When does use force access?

Keep the same visible response p. Allow a controlled reading phase after recording. Suppose a fixed permitted program F, made of linear turns, lets the hidden difference change this visible response even on one pair. Then

$$p(F(z+d))+p(Fz)=p(Fd)=1$$

for every z. If the current y is known, $r=p(Fz)+p(Fy)$. The [earlier two-turn protocol](../critical/README.md#1-one-question-four-coordinates) can recover y from ordinary visible answers. Its trials can be reversed between readings. Thus **one reproducible effect of the hidden bit on an accessible response suffices to recover that bit on every input** in this model. Conversely a distinguishing experiment must have a first step at which the responses differ. This conclusion uses a one-dimensional trace and linear actions. A general nonlinear behavior that separates one pair need not separate every pair.

This is an operational criterion. It allows a decoder to retain readings. It says nothing by itself about whether the device already has a decoder or experiences the result.

### A three-turn test through the original question

Add only the ability to turn around e. Direct comparison with e is not supplied. Perform

$$K,\quad e,\quad K.$$

Let $p_i$ be the visible answer after i turns, including the starting answer $p_0$. The two K turns surround the new operation. Their composite is the turn around $e+K$. Since $B(K,j)=1$ and $B(e,j)=0$,

$$p_1=p_0+B(z,K),\qquad p_3=p_0+B(z,K)+B(z,e).$$

Hence

$$\boxed{r=p_1+p_3,\qquad b=p_0+p_1+p_3.}$$

| Joint start | Before | After K | After e | After K | Recovered old bit |
|---|---:|---:|---:|---:|---:|
| A | 0 | 1 | 1 | 1 | 0 |
| A + d | 0 | 1 | 1 | 0 | 1 |

Running the same three turns again restores the entire input. Restoration concerns the charge and register. Retaining the observed answers still needs a reader. [Lean identities](Witness.lean#L49)

For this menu the sequence is the unique shortest fixed program to recover the old answer from visible readings. No two visible readings suffice even at unrestricted depth. The [checker](check.py) closes the orbit of the question j under all five operations. It has 15 members. It then checks all individual and pairwise XORs of these response profiles. This rules out nonlinear decoders as well. On the five-dimensional space of endpoints, the actual trials omit only d. For any nonzero kernel difference there are 16 disjoint pairs and deleting one point destroys at most one pair. So a hidden difference on the full subspace remains a collision on the trials. Obelisk's exact selector separately checked the four time points of the displayed test.

### Testing all possible additional single turns

Put $U=\langle A,B,C,K\rangle$. This is a nondegenerate four-dimensional space with $U^\perp=\langle d,h\rangle$ for $h=j+e$. Write the extra axis $q=u+v$ in this decomposition.

* If $B(q,d)=0$, every available turn fixes d. The trace remains invisible.
* Otherwise $v=h$ or $h+d$. If $u=0$, the turn fixes every question in U. The two perfect readers of the past, h and $h+d$, do nothing to the visible questions when used as turns.
* For the remaining 30 axes, $u\ne 0$. Some ordinary question in the orbit of j compares positively with q, since that orbit spans U. Turning this question about q exposes d. Some visible answer can now depend on the stored bit.

With any single extra axis, the orbit of j stays inside $U+\langle v\rangle$. When v is nonzero this space has radical $\langle v\rangle$, fixed by all the turns. The orbit cannot enter that line from j. Neither h nor $h+d$ can become the lone final reading. When $v=0$ neither reader belongs to U. [Two additional controls suffice](Witness.lean#L63) without intermediate readings. Apply $D+e$ as one turn, then bare D. The original question now gives the old bit directly. This is an added capability and does not preserve the original recording contract during the reading phase.

## 3. Can the system certify that the answer never changed?

Compare the following trials, starting with the same charge and a blank register.

| Turns | Visible answers | Final joint state |
|---|---|---|
| A, A | 0, 0, 0 | A |
| K, K | 0, 1, 0 | A |

Even an observer of the entire endpoint and elapsed time cannot distinguish these histories. [Lean check](Horizon.lean#L5) The stored old answer remained correct in both. The present verdict changed twice in the second history. A record of net change cannot certify uninterrupted constancy.

### Exact finite-horizon cost

Consider a larger class of recorders. Each named instruction performs its usual turn on the present charge and a fixed reversible update on the joint state. All original inputs begin with the same blank. At any unknown stopping time from zero through T, the device must say whether the visible answer ever changed. Its current charge and one auxiliary label are all the decoder receives. There is no external clock or log. Auxiliary updates here may be arbitrary permutations, with no requirement that they preserve the binary pairing.

**Exactly $T+1$ auxiliary states are necessary and sufficient.** In fixed binary storage this is $\lceil\log_2(T+1)\rceil$ bits.

Repeat the D instruction. It interchanges A and A + D, changing the verdict every time. For each length i from zero through T start at A for even i and A + D for odd i. Every trial ends at A. If lengths $i<k$ give identical auxiliary labels, their entire endpoints agree. Cancel the last i identical reversible updates. This leaves a fresh input equal to a state reached after $k-i$ actual changes. The detector would have to answer both ways. [Lean injection](Horizon.lean#L39)

For attainment, increment a counter modulo $T+1$ on every change. The previous charge can be recovered by the inverse named turn and the increment then subtracted. No wrap occurs through T. The detector tests whether the count is zero. [Counter check](Horizon.lean#L61)

With no deadline, a single repeated reversible instruction on a finite state space eventually returns the complete initial state. If the first step changed the answer, an endpoint detector cannot distinguish that return from no steps. This already holds for a fixed source. [Lean proof](Horizon.lean#L15) Dropping reversibility allows a one-bit flag that stays set after the first change. An independent append-only log would change the contract too.

## 4. Can it certify the integrity of the stored memory itself?

A different challenge concerns a fault in the stored bit. The legal endpoint A + d is also exactly what results if a fault adds d to the other endpoint A. The two explanations assign different original answers. They give identical input to every subsequent diagnostic. The check finds 30 ambiguous endpoints across 31 valid trials and their single-flip versions. [Lean impossibility](Witness.lean#L66)

Adding a second copy of the trace and checking disagreement detects a single bit flip under a restricted fault model. A common flip of both copies evades that check. Even a pair of cancelling faults can leave the endpoint untouched. Full retrospective assurance requires a specified fault model and evidence that survives the proposed failures. Reading a bit correctly today cannot certify its entire history.

## Scope and replay

The distinction between a mathematical witness, a usable signal and a check on the past is the main result. No premise here identifies any of them with subjective experience.

Run `bash check.sh /Users/will/Developer/obelisk-v6` from this directory with the existing proof dependencies and the sibling Obelisk Local executable. [Witness.lean](Witness.lean) and [Horizon.lean](Horizon.lean) cover the identities and obstructions named above. [Enumeration](check.py) covers the 63 candidate axes and bounded counter trials through selected horizons up to 64. The orbit classification and counter construction are written arguments. [Obelisk data](recovery.json) preserve the actual requests and responses. A base-record collision in a probe search is expected. The additional columns are scored in the returned probe search field.
