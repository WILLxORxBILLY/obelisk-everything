# Where the removed sign goes

[20:56:31 Chicago, 12 December · session line 2147](codex://threads/01a26737-41e2-70f3-9efd-ef08cc89ff66) · [Release and proof boundaries](../inputs/outlet/README.md)

The [two-bank argument](ResourceAudit.md) assumed that removing either bank left the true marginal of the other. The amendment separates two questions. What operation guarantees that marginal? What does the geometric conclusion actually require?

## The outlet test

On the code $|s,-s\rangle$, require each definite input to leave the correct pure surviving word. Include all discarded systems and purified randomness in the outlet. Any calibrated isometry then has the form

$$
 V|s,-s\rangle=|-s\rangle|e_s\rangle,\qquad
 \mathcal R(\rho)_{st}=\rho_{st}\langle e_t|e_s\rangle
$$

in relabeled survivor coordinates. The true marginal deletes every off-diagonal entry. It is obtained for every input exactly when distinct outlet vectors are orthogonal. Thus the full outlet needs $2^n$ dimensions, even if nobody reads it. Separate charge-conserving releases into fresh sharp-charge apparatuses suffice if each preserves definite survivors and the released records never return. At the first differing sign the records become orthogonal.

**Counterexample.** A collective intervention can export just $r(s)=(\sum_i s_i,(s_1s_i)_{i>1})$ into orthogonal report labels. Two distinct words collide precisely when they are balanced and complementary. For $s=(+,-)$ and $t=(-,+)$ the inputs $(|s,-s\rangle\pm|t,-t\rangle)/\sqrt2$ have identical true marginal $I_2/2$ on this pair. The device instead returns the corresponding pure superpositions. Their exchange means are $+1,-1$. Each state lies at trace distance $1/2$ from the true marginal. One exported sign resolves every collision. An unobserved environmental copy would also suffice.

## A consequence for exact storage

With outlet vectors exactly $|r(s)\rangle$, the channel retains every matrix entry within each report class and deletes the others. There are $b=\binom n{n/2}/2$ doublets for even $n$, zero for odd $n$, and $2^n-2b$ singletons. Direct enumeration through twelve pairs confirms the counts.

To reproduce **all** surviving measurements, the [block argument](WhatChargeRemembers.md) gives the following necessary and sufficient inequalities for $m$ flags of dimension $d$.

$$
 md\ge2^n,\qquad m\lfloor d/2\rfloor\ge b .
$$

Each doublet must fit coherently in some flag. Distinct blocks use orthogonal images there. Conversely place doublets first and fill remaining levels with singletons. For two pairs, four classical labels reproduce the true marginal but fail for the pooled device. Two flags of dimension two suffice. This prices the later survivor record separately from the discarded outlet.

## What gravity still needs

A weaker premise suffices for **coherence blindness**. In alternative trials release one $p$ leg at a time into a sharp sign record. All remaining response data are then unchanged by dephasing digit $i$. Regular tangent contacts put $J(\rho)-J(D_i\rho)$ on the line of $pp^\top$. A covariant half-turn exchanging the beams and commuting with dephasing puts that same difference on the line of $qq^\top$. Distinct velocities force zero. Iteration gives $J(\rho)=J(\operatorname{diag}\rho)$ without establishing the full two-bank identity. Common gain on definite inputs and averaging on diagonal mixtures still enter the constant tensor formula. The [Lean tensor argument](../inputs/outlet/Directions.lean) assumes the contact and rotation conditions. Their physical availability remains open.

## Only one parity condition remains

The two packing constraints simplify for this particular outlet. For n ≥ 1, changing the first sign sends every balanced word injectively into the unbalanced words. Hence 2b ≤ 2ⁿ⁻¹. When d ≥ 2, the bound d ≤ 3 floor(d/2) shows the total capacity already provides enough doublet slots. For d=1 no doublet can fit. At least one doublet exists precisely for positive even n. Thus, for the exact report outlet, the criterion becomes

    md ≥ 2ⁿ    and    (n odd or d ≥ 2).

With freely many classical flags, even a very large even bank needs only one qubit of coherence per flag, while an odd bank permits an entirely classical survivor record. This statement prices all measurements of the pooled output. It assumes the discarded system contains precisely the report in orthogonal labels. A further copy of the first sign at the outlet destroys all these doublets.

[Lean](../input/Joint/Packing.lean) proves the balanced-population bound and arithmetic reduction given the doublet count. The passage from arbitrary quantum readout to simultaneous block storage is the written argument above. [Exact verification](survivors.py) enumerates every report through twelve signs and all 1,728 combinations of bank size, flag count and flag dimension through twelve. [Results](survivors.log).

**A difference between individual and collective maps.** A collective encoder can decide to reverse a word only on the balanced subset. If the signs arise from independently variable local inputs and every edge comparison on a connected nontrivial graph survives every combination, the [common-flip theorem](../input/Joint/CommonFlip.lean) gives just one reversal bit for all vertices and inputs. Preserving total on even one unbalanced word excludes that reversal globally. Nothing in this argument recovers hidden local state. See [scope and counterexample](../input/Joint/README.md).
