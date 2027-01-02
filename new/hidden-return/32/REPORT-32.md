# 32 · Can one level be removed?

## 32.0 · Result

**The unrestricted six-turn minimum remains 13–50.** At contrast $1/15$ on both requests, I can rule out every real one-dimensional deletion from the 50-level frame with arbitrary replacement unitaries. A new complex deletion clears that test. I constructed new writes, eight changed turns and a positive staged reader for that deletion. Its exact deadline is **one turn** for the full family of phase completions specified in 32.9. It fails by two turns even for just the first answer. This limit is specific to those writes and that gate family.

![The corrected device through one turn and its failure outside the proved window.](atlas/03.png)

The new unrestricted tests concern fixed mixtures and the size of the space of private differences. Any cheaper device must create new differences on each of its first five layers, while keeping their total span small enough to permit the remaining answers. Generic preparations and turns fail this requirement at every width from 13 through 49. A generic exclusion leaves exceptional designs open.

<!-- page -->

## 32.1 · Interface and provenance

Hidden return, continuing [Report 31](../31/README.md) at `199d73f95`. Use the original comparison rows

$$
   (22,41,73,134,97,146,148,104)
$$

on the eight single-bit ports $1,2,4,8,16,32,64,128$ in that order. Extend by binary linearity to $B$. The quadratic refinement has charge one on these generators. The charged set has 120 elements. A supplied pair of occupied charged endpoints has a difference $x$ in the bank of 135 nonzero singular grades. This bank is the specified restriction on input differences. All such inputs have lifts. F18 acts on both endpoints by $T_i x=x+B(i,x)i$, hence by the same rule on their difference.

At the fixed actor 1 the required law in return, other agreement, disagreement order is
$$
     p(r)= (2,223+15r,225-15r)/450,\qquad r=\chi_1(x)=(-1)^{B(1,x)} .
$$
Two requests can occur anywhere, including the same cut, within six total commands. Equality is conditional on the actual input and every positive transcript. Adaptive schedules are allowed. There is no timing, previous answer or preparation label supplied privately to the apparatus. The public answer alphabet is common to both stages.

Use the staged model of [30.28](../30/AUDIT.md). Pay peak persistent Hilbert dimension, allow a supplied preparation, fixed unitary commands per stage and arbitrary open instruments. The stage address is external. Requiring the same post-release gates would still allow the lower bounds. The new shortened upper construction uses a different residual register and post-release gates. No inverse authorization, protected source or physical hardware is assumed.

<!-- page -->

## 32.2 · The operational reduction

Use [Algorithm §4.1](../23/source/Protocol.md) and the inherited D1–D7, F1–F22 interpretation in [30.2](../30/REPORT-30.md). The cases are the occupied pairs with legal continuations. The retained record is the paid state. The relevant equality is equality of future answer laws at each available action. Test otherness on the actual two endpoints before reducing to the difference.

The original dictionary is

`model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute`.

[Shift.obl](native/Shift.obl) exhibits 16 pairs realizing all four-bit lists of initial and single-turn detector bits. A single command pulls actor 1 back to one of $1,3,5,17$. The difference of the initial comparison and the comparison after command 2 forces the detector bit after commands 1 then 2. Indeed the sum of the pulled grades $1$ and $3$ is $2$. Reversing those two commands instead gives grade 3. This fails covers on the same cases. Each of the four bits can vary while the other three are held fixed.

Thus 16 classical lists are needed for *deterministic access to all four ideal bits* on this fixture. That lower bound does not transfer to randomized delivery of a single later noisy response. Section 32.11 uses 16 orthogonal residual labels as an upper bound only.

For noisy tests score the first two outcomes $+1$ and the last $-1$. A single score has mean $r/15$, and two scores have product mean $rr'/225$ by the conditional law. Conversely each joint probability is affine in $1,r,r',rr'$. Equality on fixed tapes determines every adaptive leaf. This arithmetic extracts test rows from the specified distributions. A single noisy trace does not certify an ideal bit.

<!-- page -->

## 32.3 · What the two tests measure

![Initial-turn differences have one remaining null direction at six.](atlas/01.png)

* **[Fixed mixtures](BALANCE.md)** ask when a linear combination of the preparations could stay exactly unchanged by every physical turn. At six there is only one candidate probability vector. This gives a test independent of all eight chosen unitaries.
* **[Private differences](BALANCE.md)** compare an actual path with a fresh write at its ideal endpoint. Their span simultaneously limits and requires history dependence.
* **[Complex deletion](COMPLEX.md)** puts both tests to work. The uniform mixture is correct. Individual histories then impose enough distinct constraints to contradict a second turn.
* **[Independent replay](AUDIT.md)** separates formal, integer, native and display evidence. The [atlas](atlas/index.html) lets the reader change all eight phases, move the same occupied difference, and compare the required joint answers with the implemented ones.

The full problem permits preparations unrelated to the 50-level frame. No argument here forces the apparatus to be obtained by projection.
