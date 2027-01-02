# Can irreducibility determine motion?

**The Obeliskal Theory of Otherness · Dynamics**  
[Explore the proof](Read.html) · [Kernel replay](verify.log) · [Finite checks](finite.log) · [Earlier invariant](../Otherness-Invariant/README.md)

There are two questions here. Which differences can be discarded today? Which differences can stay invisible through every repetition of the same experiment? The second question has dynamical content. In two binary dimensions it determines the exchange up to reversal. In four binary dimensions it fixes a different recurrence.

## 1 · What the static invariant leaves open

Let $V$ be a full binary vector space, $g$ a response and

$$K_g=\{v\mid g(x+v)=g(x)\text{ for every }x\}.$$

For a record required to answer $g(x+z)$ for any later choice of $z$, the minimum number of labels is $2^{\dim V-\dim K_g}$. Take $g(x)=[x=0]$. Now $K_g=0$ and every state needs its own label. Yet on the four charges both the identity and the permutation $X\to Z\to XZ\to X$ preserve zero, addition, the comparison table and the response. One has no motion whatsoever. A full record alone cannot select an evolution.

Even requiring that no state except zero stay fixed is too weak at larger scale. Repeat the four-state cycle independently on two registers. Only the joint zero stays fixed, but a question about the first register never reveals the second. The subspace containing differences confined to that second register stays hidden.

Here is the extra principle I propose testing. **No proper nonzero space of differences can remain closed under the update.** It concerns a deterministic, repeatable update $T$. Time is indexed by applications of $T$. The principle introduces neither a duration nor a direction. It is an additional hypothesis about how differences propagate.

## 2 · Deriving the evolution of the invisible differences

For the moment take $T$ linear. For any subspace $W$, put $K_0=V$ and

$$\boxed{K_{n+1}=W\cap T^{-1}K_n=\bigcap_{i=0}^n (T^i)^{-1}W.}$$

Here the inverse denotes a preimage. Each round discards from the invisible set every difference that can become visible on the next reading. With $W=K_g$, two states differ by an element of $K_n$ exactly when all answers $g(T^i x+z)$ agree for every $i<n$ and every reference $z$. These are queries of a stored profile. The reference does not perturb the ongoing evolution.

Thus the earlier invariant gives an exact law for minimum storage at every horizon,

$$M_n=2^{d-\dim K_n},\qquad M_{n+1}/M_n=2^{\dim K_n-\dim K_{n+1}},\qquad d=\dim V.$$

Indeed the shifted profiles have exactly the cosets of $K_n$ as fibres. Obelisk recovery requires distinct labels for distinct fibres, and the quotient map attains the bound. If two successive subspaces coincide, the recursion makes that subspace invariant forever. For proper $W$, irreducibility therefore forces a strict drop at every step until zero, in at most $1+\dim W$ readings. For nonconstant $g$, $K_g$ is proper.

**For a single nonzero linear bit $f$, each reading costs exactly one new bit until saturation.** Each additional kernel constraint has codimension at most one. With irreducibility forcing a strict drop, this gives

$$\dim K_n=\max(d-n,0),\qquad \boxed{M_n=2^{\min(n,d)}}.$$

No deferred shifts are needed in this linear case because $f(T^i x+z)=f(T^i x)+f(z)$. The critical exponential now has a step-by-step derivation. At saturation the record cannot be compressed further while retaining the required answers. Motion can continue.

Conversely, if a proper nonzero invariant space $U$ exists, some nonzero linear bit vanishes on $U$. Every start in $U$ then gives the same all-zero trace. Hence **irreducibility is equivalent to exact recovery from any one nonzero linear bit repeated for $d$ readings**. Measurements here are ideal readouts. The decoder knows the rule and the probe. One trace with an unknown rule is a different identification problem.

[Linear.lean](Linear.lean) proves the recursion, collapse bound, equivalence, shifted criterion and full-record conclusion. [Growth.lean](Growth.lean) proves the exact one-bit optimum at every horizon, including a lower bound for arbitrary deterministic records and an attaining encoder. At $d$ readings injectivity and equal finite cardinalities give a bijection onto all binary words of length $d$. Every shorter prefix therefore occurs, and longer records remain injective. The general intermediate quotient count follows by the written argument above.

## 3 · What fixes the period?

Retain the Obelisk comparison $B$ on binary charges. Assume it is additive in each input, its rows distinguish states, and $B(Tx,Ty)=B(x,y)$. Even without assuming linearity, equality of two outputs would imply equality of their comparison rows. The update is therefore injective and, on a finite set, onto. Comparing $T(x+y)$ and $Tx+Ty$ with every $Tz$ forces additivity. Over the binary field this is linearity.

For any nonzero state of period $p$, the kernel of $T^p-I$ is nonzero and invariant. Irreducibility makes this kernel the whole space. Applying the same argument to each other nonzero state shows they all have the same least period. Their cycles partition the nonzero states. A repeated linear bit can have at most $2^p$ different traces. Consequently

$$d\le p,\qquad p\mid(2^d-1).$$

There is a second restriction. **A single cycle through every nonzero state that preserves such a pairing forces period three** for $d\ge2$. Pick $u\ne0$. The nonzero state $Tu+u$ must be $T^k u$ for some $k$. Both $T+I$ and $T^k$ commute with $T$ and agree on $u$, hence on its whole orbit and on zero. So $T+I=T^k$ also preserves the pairing. Expand

$$B(Tx+x,Ty+y)=B(x,y).$$

Using preservation by $T$ and binary cancellation gives $B(Tx,y)=B(Tx+x,Ty)$. But the left side is $B(T^2x,Ty)$. Since $Ty$ ranges over every state, separating rows imply $T^2x=Tx+x$ and $T^3x=x$.

### Four states

Here $p\mid3$ and $p\ge2$. Zero is stationary and the other three states cycle. Consecutive states satisfy

$$\boxed{x_{t+2}=x_{t+1}\oplus x_t}.$$

A single exchange $E_q(x)=x+B(x,q)q$ fixes the line through $q$, so it cannot be irreducible by itself. In the native table, different nonzero labels pair to one. Apply $E_Z$ and then $E_X$. This gives $X\to Z\to XZ\to X$. Reverse their order for the other orientation. These exhaust the two possible maps with the neutral label fixed. The factorization exhibits a realization of the derived law. It cannot single out a unique microscopic implementation.

### Sixteen states

Here $p\mid15$ and $p\ge4$, leaving 5 or 15. Period 15 would put every nonzero state on the same cycle and force period three by the previous argument. Thus **every nonzero state has period five**. The sum of five successive states is fixed by $T$. As there is no nonzero fixed state, that sum vanishes. Hence

$$\boxed{x_{t+4}=x_t\oplus x_{t+1}\oplus x_{t+2}\oplus x_{t+3}},\qquad x_{t+5}=x_t.$$

For an explicit realization, take the even-parity words of length five. Store the first four bits as a number $x$ and infer the last bit from parity. The ordinary binary dot product on these words is alternating and separates states. A vector orthogonal to every two-position word must have all coordinates equal, and the all-ones vector has odd parity. Rotate the five positions. This preserves the pairing and has three nonzero cycles,

- $1,3,6,12,8$
- $2,5,10,4,9$
- $7,15,14,13,11$.

Any nonzero comparison bit distinguishes all 16 starts in four readings. [Sixteen.lean](Sixteen.lean) checks the rotation and all fifteen probes. [Period.lean](Period.lean) proves the general period restrictions and the four-term law. The counts in [check.py](check.py) independently enumerate every linear map for the chosen pairings. Of 65,536 maps on four bits, 720 preserve the pairing and 144 pass every linear bit. A period can be forced while many labeled updates remain available.

## 4 · Why the class of questions matters

Try asking whether the state belongs to $\{1,3,6,12,8,2,4,5\}$. This set is exactly half the sixteen states. Five distinct starts say yes forever. It defeats the very same update that passed every linear question. [Switch probes in the reader](Read.html) to see the lost distinctions.

What if we require **every balanced binary question** to recover the initial state? Now take any set of $N=2m\ge4$ states and any deterministic map. No vector space or reversibility is assumed. Select one subset of size $m$ and repeatedly read membership, beginning at time zero.

**Classification.** Every such test eventually distinguishes all starts if and only if there is one fixed state and one cycle of length $N-1$. The worst test needs exactly $N-2$ readings, including the initial one.

1. If two different starts merge, choose a half-set containing both. Their first answers agree and their futures coincide. Recovery therefore implies a permutation.
2. Any forward-closed set of size 2 through $m$ can likewise be hidden in a half-set. There can be at most one fixed point. A moving orbit must be longer than $m$, and its invariant complement can have at most one member. A full even cycle fails the alternating half-set test because starts two places apart agree forever.
3. Conversely put $L=2m-1$. On the long cycle the number $w$ of yes positions is $m$ or $m-1$, so $\gcd(L,w)=1$. Two moving starts agreeing for $L-1$ readings agree on the last reading by equal totals. If their offset is $a$, every cyclic window of length $a$ then has the same number $c$ of yes positions. Counting over all windows gives $Lc=aw$, forcing $L\mid a$. The starts coincide. The fixed state differs from any moving trace because the opposite answer occurs $m$ times on that cycle.
4. Mark the even positions $0,2,\dots,L-1$ on the long cycle and leave the fixed state off. Starts at positions 0 and 2 agree for $L-2$ readings. At eight states their traces begin **101010** and **101011**. The sixth answer is necessary.

Combining this classification with pairing preservation selects precisely the four-state scale among binary systems of at least four states. Requiring only the comparison bits leaves the sixteen-state dynamics possible. This separates two proposed laws that agree perfectly on the smallest example.

## 5 · Proof record and limits

| Result | Lean entry points |
|---|---|
| Obelisk recovery on trace fibres, necessity and reversibility | [Turns](Turns.lean) · decoder, reversible, necessary |
| Converse and sharp time bound | [Horizon](Horizon.lean) · classification, sufficient, sharp |
| Pairing forces additivity, recurrence and four states under the stronger criterion | [Pairing](Pairing.lean) · additive, sumIsPower, recurrence, fourOnly |
| Two exchange orientations and explicit recovery | [Four](Four.lean) · orientations, examples, twoAnswers |
| Exact growth and saturation | [Growth](Growth.lean) · complete, growth, optimum |
| Linear and shifted probes | [Linear](Linear.lean) · dynamic, collapse, shiftCriterion, record |
| General period and sixteen-state recurrence | [Period](Period.lean) · equalPeriod, divides, periodBound, three, five, fifthLaw |
| Positive example with four-bit labels | [Sixteen](Sixteen.lean) · preserves, readFour |

Run `bash verify.sh` and `python3 check.py` here. The Lean build uses the built v6 tree at `$HOME/Developer/obelisk-v6` or `$V6`, imports its Obelisk recovery theorem, recompiles the [earlier invariant](../Otherness-Invariant/Invariant.lean), promotes warnings to errors and [replays](../Otherness-Foundations-2148/ReplayRepairs.lean) the local objects in the kernel. [Verification log](verify.log) lists axiom dependencies for all 47 new named theorems. PASS counts include generated declarations. The finite cross-check covers all maps at four and six states, all permutations at eight, and all linear maps on two and four binary dimensions for the displayed pairings.

The reader uses a rotatable projection of each orbit with scalable vector export. The drawing encodes adjacency and probe results. It assigns no physical distance. The proofs concern finite deterministic updates and nondisturbing observations. They leave open why a system must update, which comparisons nature supplies, why dynamical irreducibility should hold, and what sets the interval or direction. A quantum interpretation would additionally need a measurement model. No universal physical or biological law follows from the finite experiment alone.
