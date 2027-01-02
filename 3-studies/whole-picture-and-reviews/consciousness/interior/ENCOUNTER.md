# When the hidden arrangement determines the next encounter

[Lean](Encounter.lean) · [Checks](encounter.py) · [Log](encounter.log) · [Preceding construction](README.md)

Fix a nonzero evaluator s in the finite nondegenerate alternating binary model. Let H be the set of x with B(s,x)=1. Its size is 2^(d−1) by translation by any positive partner of s. The ordered realizations of s are exactly P(x)=(x,s+x) for x in H.

## Generate both operands with the existing turn

Apply the same operation L as in the restoration construction, turning the first constituent about the second. Then L(P(x))=(s,s+x), whose sum is x. Applying L again restores P(x). This exposes x as an evaluator without a saved probe. Identity is restored every second step. To keep s unchanged throughout, one may instead compare the two first constituents directly if that access is granted.

Take two such pairs P(x),P(z). Their aggregate comparison starts at B(s,s)=0. After one L on each it becomes A(x,z)=B(x,z). No independently named probe charge is needed. The rule to turn and compare and the existence of a second pair are assumptions. If z=x is compulsory for every run the answer remains zero.

## Exact recovery statements

Each result applies [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) to a reading R of x. The baseline reading is the constant sum s. Auxiliary symbols augment that reading. No extra storage is needed if the actual ordered pair remains accessible.

* **One fixed partner z.** Target A(x,z). The two arrangements x and s+x are reversals of the same pair. They have equal R=s and opposite targets because B(s,z)=1. Both values occur on this fibre, so exactly two symbols suffice and are necessary. Save the bit itself when z is known. See fixed_failure and one_bit.
* **Any later partner.** Target the function z ↦ A(x,z), with z supplied after the record is made. Two equal rows agree on all vectors q. For B(s,q)=1 this is immediate. Otherwise q=(q+x)+x is a sum of two members of H. Bilinearity extends agreement, and nondegeneracy gives equal x. Thus recovery is equivalent to injectivity of R on H. The constant sum fibre requires exactly |H| symbols. Save x. See separates, exact_record and minimum. This is a prediction bound for all allowed encounters, not a claim that a single bit reports the entire row.
* **Isolated internal comparison transcript.** Target any fixed protocol's bit transcript using only the two constituents, XOR, turns, and choices driven by previous comparison bits. Every available charge is a s+b x. The Lean lemma blind gives B(a s+b x,c s+d x)=ad+bc. Hence the same initial coefficient pairs (0,1) and (1,1) yield the same bits and coefficient updates for every x, by induction. There is one target on the sum fibre. One symbol, zero extra bits, suffices. This excludes named coordinate access. It does not make the charge-valued next sum constant.

The path from one pair to two interacting pairs is not implied by a difference in possible outcomes. Nor does this construction exceed the internal capacity of the pair. A deterministic continuation of P(x) has at most |H| different future profiles as x varies. A larger requirement must vary more than x.

Run bash check.sh here. The Lean proofs cover the one-turn calculation, separation, exact prediction bounds, and the isolated pairing identity. The protocol induction and dimension count are given above. The finite replay enumerates every ordered future encounter for all common origins in dimensions 2, 4 and 6.
