# What a chart selector buys

[XLV](registry/THEOREMS.md#c45) · [XLVII](registry/THEOREMS.md#c47) · [XLVIII](registry/THEOREMS.md#c48) · [Finite construction](tools/remap.py)

The paid resource here is a **comparison address that can change with the chart**. Fix one translation basis, one ordered list of fourteen comparison slots per chart, one label per slot, and the same nonsingular cross matrix. Read labels must be directly eligible. Linear combinations of responses are allowed after readout. The chart is known. In this model exactly **two** slots must change for the repair at 15 and **four** for the repair at 63.

## Necessity

Work on L = D / span(v) from XLVII. Write B for the E pairing and Bᵤ for the U pairing. XLVIII gives Bᵤ(s,t) = B(s,(I+A)t) with A² = 0 and rank r equal to two or four. Equality of the columns on a spanning translation set forces tₑ = (I+A)tᵤ by nondegeneracy. Equivalently tᵤ = (I+A)tₑ. Thus the unchanged labels lie in ker A. All fourteen comparison columns must be independent. At most 14−r can be unchanged.

## Direct realization

The replay checks the common invisible direction v and uses the smaller integer in each coset modulo v. It identifies dual functionals on D modulo z. Matching the E functional of each label with the unique U functional computes the required permutation. Its square and the rank of its difference from identity are checked on the entire quotient.

Repair | Fixed eligible classes | Moved classes with both labels eligible | Shared rank | Rank after remapping
---|---:|---:|---:|---:
15 | 1,984 | 4,096 | 12 | 14
63 | 448 | 4,096 | 10 | 14

Take independent fixed eligible labels first, then extend them with moved eligible labels. Use this basis for both the translations and E comparisons. For U comparisons replace the last two or four entries as follows.

* At 15, (259,784) becomes (3587,992).
* At 63, (259,337,1313,4099) becomes (3331,3422,1502,57347).

All issued labels satisfy both charges and the shared sign test. Both charts give the same rank-fourteen cross matrix G. If a row vector a gives the translation coefficients, the normalized readout is aG. A fixed binary elimination gives the coefficients back. The native code tests the resulting XOR formulas on zero and all fourteen basis vectors per repair. Linearity extends agreement to all payloads. This checks the readout logic with supplied comparisons. A coherent sign comparison still requires an implementation.

## A stricter interface

Requiring the raw cross matrix to be the identity, with every translation directly eligible, changes the problem. At the price r all unchanged comparisons span ker A. A translation dual to a changed slot would then lie in its B-orthogonal complement, im A, since A is self-adjoint. The enumeration finds **no** eligible label in that image for either repair. At least r+1 switches are therefore necessary in the identity case. The construction above uses an invertible cross matrix and a fixed change of coordinates. It does not settle the identity case or the price of learning the chart.

## Address changes and charged attempts

The following results use different units. [XLIX](registry/THEOREMS.md#c49) implements the permutation I+A of **every** address with four or six charged transvections. A rank bound proves this optimal in its quotient model. [L](registry/THEOREMS.md#c50) gives a single issued word with the required differential action, so the controller can omit an explicit chart flag. [LI](registry/THEOREMS.md#c51) further corrects raw reference and adjoint signs. These words can precede each comparison. Their length is a cost per invocation. U07 counts changed entries of an ordered table.

## Exact scalar in one representation

Take the real space with 256 basis labels t. In chart R define

    J(a,b) e_t = (−1)^B_R(a,t) e_(t+b).

Multiplying J(a,b) by J(c,d) produces the extra sign B_R(a,d), exactly the doubled convention of LI. All issued axes have square −I. For each positive quarter use precisely (I+J)/√2. This fixes its scalar, an additional convention that cannot be read off a conjugation table.

The [matrix replay](tools/realization.py) forms each column by integer addition and signed permutation, deferring the common denominator. For the 120- and 86-step words the denominators are 2^60 and 2^43. On every column the numerator is zero except at the predicted row where it is exactly the positive denominator. Write E,U for the symmetric eight-dimensional pairing matrices. The resulting operator is I in E and the permutation e_t ↦ e_(E⁻¹Ut) in U. The latter map preserves the U pairing, as verified on its basis, so the permutation carries both coordinates of the signed labels to their calibrated values. This calculation covers the entire representation, including labels outside the tested hyperplane.

A physical actor multiplied by a scalar of modulus one has the same adjoint. Replacing even one occurrence by its negative reverses the total scalar without changing any adjoint test. Consequently the matrix result does not certify the relative phase of a controlled device or the continuity of its source.
