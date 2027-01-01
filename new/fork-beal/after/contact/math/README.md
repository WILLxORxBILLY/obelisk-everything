# Two-order comparison under unequal sign retention

[Report 20](../REPORT.md) · [Lean proofs](Contact20.lean) · [Dependency log](Contact20.log)

## Which sign is the operation entitled to compare?

The [coherent cover](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/COHERENT-CONTACT-COVER-20261231.md) and [mixed-sign concurrency](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c/new/joint-acquisition-frontier/MIXED-CONTACT-CONCURRENCY-20261231.md) use fixed lifts. The [handoff](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20f037ea12ac5a8a34aeb5f2e763295319472c98/new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md) asks which actual operations implement the comparison. We separate three contracts.

* **Same signed parents.** The sign test depends only on four cross comparisons. Changing the same generator convention in both orders leaves the answer invariant.
* **Same signed contact actions on both visits.** If signs are the only possible difference in the parent representatives, this contract still allows a factor of minus one on an entire lift on one visit. The two actions together leave one relative sign unconstrained under independent visit slips.
* **Same unsigned grades only.** If each parent can independently return with opposite sign on its second appearance, the output can lose even its refusal status. The obstruction is exactly the parity of the four cross comparisons.

The last two are deliberately weaker counterfactual contracts. They are inadmissible as changes to the mathematical same-lift word. They test which conclusions follow from a receiver's limited evidence about what took place. In particular a hidden branch flip is a **different implementation**. It is not a gauge rephasing applied to both uses of a contact.

## 1. A direct algebra-to-bit theorem

Use an associative ring R with unit and $1\ne-1$. In the first branch write the actual signed parents $x_0,x_1$ and $z_0,z_1$, including their coefficients. Write $W=(x_0+x_1)(z_0+z_1)$. Assume

$$z_jx_i=(-1)^{M_{ij}}x_i z_j,\qquad
r_{ij}(x_k z_l)=[(i,j)=(k,l)]\,1_R$$

where each $r_{ij}$ is an additive map into R. These mathematical coefficient projections hold in the free charge description when the four product grades are distinct and have unit coefficients. Use their signed products as basis elements. They are not assumed to be physically accessible measurements. If grades coincide, the projections may fail.

Let the reverse-order word be

$$W'=\left(\sum_j(-1)^{v_j}z_j\right)\left(\sum_i(-1)^{u_i}x_i\right),\quad
N_{ij}=M_{ij}\oplus u_i\oplus v_j.$$

By distribution, $r_{ij}(W)=1$ and $r_{ij}(W')=(-1)^{N_{ij}}$. Consequently

$$W'=(-1)^s W \iff N\text{ is constant }s.$$

The unscaled recombination $W+(-1)^s W'$ has coefficient 2 exactly in grades with $N_{ij}=s$, and zero elsewhere. Thus a mixed pattern gives nonzero terms in **both** sectors and refuses the request for a single relative sign. This is a coefficient result on the algebra, or on a representation retaining those coefficients. It does not promise this behavior on every chosen probe in a quotient module. Lean proves these facts in `coordinates`, `contact_iff`, `branch_coeff`, `drift_iff`, `sector` and `recombine`. The statements require no field or choice of norm. Recovering a normalized one-sector experiment additionally requires any necessary scalar inverses and actual access to that experiment.

For row-major entries $a,b,c,d$ of N, the exact typed output is given by

$$A=(1+a+b)(1+a+c)(1+a+d),\qquad Y=Aa$$

in binary arithmetic. Here $A=0$ encodes a refusal with a canonical zero payload, while $A=1$ gives the sign bit Y. `decode` and `refuse` prove both directions. These are calculated labels only. They cannot be used to create the aligned signed operands that justify them.

## 2. A narrow failure even when every single-contact action agrees

For anticommuting involutions the unscaled square of a parent sum is 2. Its unscaled action on the first parent is $2x_1$. After the two signs u change, that action becomes $(-1)^{u_0+u_1}2x_1$. Assume $2x_1\ne-2x_1$ and the corresponding condition for z, as in the characteristic-zero source algebra. Then equality of the whole signed action before and after a visit is equivalent to equality of the two signs **within that visit**. The first-parent probe proves necessity. Simultaneous negation cancels on the two sides of every argument, proving sufficiency. See `same_action`, `transport_mode` and `locked`.

For both contacts together this leaves $N_{ij}=M_{ij}\oplus e$ for a single bit $e=u_0\oplus v_0$. When M is mixed the refusal survives. On either constant M, two allowed cases of e exchange the two outputs. The branch shift can be represented by negating both representatives of one contact on one visit. The entire unscaled action remains equal. No function of an identical record can solve this two-world instance. For records with decidable equality, `rooted_iff` proves that a decoder exists exactly when the records differ. The upper bound uses a comparison to the known record for the first world. Its input and reference must actually be obtained. It is not automatically a paid physical readout.

## 3. The exact larger ambiguity without signed contact agreement

An unrestricted change to the two pairs of signs preserves the XOR of all entries of M. Conversely every same-parity N is reached. Indeed write $D=M+N$. Set $u_i=D_{i0}$ and $v_j=D_{00}+D_{0j}$. The three entries in the first row or column match by construction. The last one matches exactly by even parity of D. Thus there are eight effective patterns.

* For odd M, all eight are mixed and the sign request is always refused.
* For even M, the eight include both constant and six mixed patterns. Every typed outcome is possible, so no function solely of the unsigned cross readings can predict the actual result. For example $M=(0,0,1,1)$ becomes all-zero by changing the second x sign only.

See `invariant`, `complete`, `odd_refuses` and `even_all`. This extends directly to an $m\times n$ array if all corresponding product grades are independent in the required coefficient sense. The invariant consists of the $(m-1)(n-1)$ rectangle parities

$$M_{00}+M_{i0}+M_{0j}+M_{ij}\qquad(i,j>0).$$

The same formula for u,v proves completeness. There are $2^{m+n-1}$ effective patterns with any given invariant. A constant pattern is reachable only for all rectangle parities zero, in which case both constant patterns are reachable. This rectangular extension is a written proof.

## 4. Affine acquisition versus nonlinear decoding

On any binary linear domain of effective patterns containing zero, an exact, fixed panel of XOR readings that suffices for this trichotomy must separate every pair. If two readings agree, XOR-translate their arguments by one of them. Now a difference has the same reading as zero. The pure plus output at zero is unique, so the difference must vanish. `full_panel` states this result using precisely the translation stability of equal readings. This lower bound is about fixed affine readings, allowing arbitrary terminal decoding. It does not apply to a supplied nonlinear measurement or imply that a newly required measurement can be made.

Thus the full four-bit domain needs four affine bits, and the even fibre needs three. In the latter case read the first three and omit the last difference factor from A above. Lean verifies the even-domain sufficiency and separation in `even_read`, `triple_xor` and `even_separate`. The same separation law can be applied to affine readings of underlying drift coordinates, modulo the kernel of their map to effective patterns, by translating equal readings to a pattern of all zeros.

Charging for the decoder with one supplied, free XOR and fanout, the exact count of binary products is three on the four-bit domain and two on the even fibre. The formulas attain these bounds. The payload Y is the indicator of the single all-ones input in four or three independent coordinates. It has full degree, since XOR over all rows of every proper monomial vanishes. A circuit with k products has degree at most $k+1$ by treating product outputs as variables and substituting in reverse order, squaring each bit to itself after each substitution. The bound also survives any injective binary spelling of the three possible outcomes since a selector for one word among three extends affinely. This product count is a written proof for the classifier after acquisition.

## 5. Return and scale

`receipt_square` and `return_route` show that reversing the two parent sums restores four times the input in the unscaled convention. With both unit normalizations the factor cancels. `recombination` computes the unscaled binary split, relative sign and recombination on arbitrary ordered pairs, giving twice the identity or twice the swap. In normalized routing coordinates let P retain the first sector and T exchange the sectors. On $(x,0)$, `unsensed` and `return_defect` compute $PTP=0$ and $PT^2P=P$. These are the two terms behind the F09 example when the discarded sector remains available for the real return. No arithmetic premise establishes the legal production of those sectors, the comparison of returned coefficients or an instruction that must fire.

## Replay scope

Use [Contact20.lean](Contact20.lean) and [the dependency log](Contact20.log) with the parent verifier. With the same Lean 4.36 and mathlib path one can also run `lean -j2 -DwarningAsError=true Contact20.lean | diff -u Contact20.log -` from this directory. The refusal proof selects a mismatch by three finite equality tests. The dependency log reports only propositional extensionality or no dependencies. No interpretation of code, compiler authenticity, arbitrary lawful branch alignment, hardware activity or sampling law is certified by this module.
