# Where the minus sign enters

[Main obstruction](Proof.md) · [Prior unitary theorem](../complete-01a2915b/Proof.md) · [Field checks](computations/scan01/stdout.txt) · [Block checks](native/blocks.log)

**Question.** Once definite reversible labels fail, how much extra structure was actually doing work in the earlier unitary argument?

Consider an explicitly stronger execution rule. Histories ending on the same complete port add their coefficients in a field. Each port acts linearly on two copies of a nonzero finite-dimensional workspace K. The reciprocal is the ordinary inverse. No inner product, norm, probabilities, adjoint, chosen sign, or special field is assumed. This is a conditional calculation. F18 addition of binary profiles does not itself authorize adding physical histories.

Require that every workspace vector h at the blank input returns with survivor zero, with output components u h and v h on y=0 and y=1, and v nonzero. If each output merely lies on its corresponding input line for every h, linearity on pairs of basis vectors and their sums forces constant u,v. Checking basis vectors alone does not do this. Use the bare XOR route.

## One choice of blank

Write U with blocks A,B,C,D. Write the first block column of U⁻¹ as P,Q. Apply the final forward U to the desired output. Before the XOR, the x rows are selected by P and Q. The y=1 row exchanges them. Equality gives

    AP=uA       AQ=uC       CQ=vA       CP=vC.            (2)
    AP+BQ=I                 CP+DQ=0.                     (3)

The latter two identities are reciprocity. The following is the **complete** solution with v≠0, where s is a nonzero scalar, A is any invertible block and W is any involution.

    U = [ A     (sI−A)W ]       P = s⁻¹I,   Q = s⁻¹W
        [ AW       −A   ]       u = v = s⁻¹,  W²=I.       (4)

**Proof.** If Qh=0 then CQ=vA gives Ah=0, and CP+DQ=0 with CP=vC gives Ch=0. The first column of an invertible U is injective. Thus Q is invertible. Next D=−vCQ⁻¹. The bottom row of U is onto, so C is onto and therefore invertible. Now A=CQ/v is invertible. Hence P=uI and CP=vC forces u=v. Put W=Q/u. Then C=AW and CQ=uA gives W²=I. The two equations (3) give D=−A and B=(u⁻¹I−A)W. No exchange of noncommuting factors was used.

Conversely the first column of (4) maps h to (Ah,AWh), and multiplication by the displayed P,Q gives (I,0) for the inverse column. To see full invertibility, a vector (j,k) in the kernel satisfies k=Wj from the bottom row. Its top output is then sj, so j=k=0. Equations (2) now check return.

Even this one test forces the relative additive inverse D=−A and equal coefficients u=v. Over ordered fields a nonnegative transition matrix cannot satisfy the rule, since both A and −A would have to be entrywise nonnegative. Over characteristic two the minus sign coincides with plus. The example A=W=s=1 then passes one test.

## Two choices of blank

Demand the same test in the complementary label convention, with its own unknown output coefficients. In common coordinates this means testing XUX with the same zero-column recipe, where X exchanges the two labels. The XOR is defined relative to each blank. This is an additional, operationally different experiment. A mere renaming of a single experiment supplies no second constraint.

Apply (4) to XUX. Its leading block is −A. Call its scalar t and its involution V. Matching the lower left and upper right blocks gives

    V=(I−sA⁻¹)W,             (tI+A)V=AW.
    (t−s)A=tsI.

Since s,t are nonzero, A=aI for a nonzero scalar a. Now V²=I implies (1−s/a)²=1. The root +1 is excluded by s≠0. Therefore s=2a. This is impossible in characteristic two. In all other characteristics the exact family is

    U = a [ I    W ]          W²=I,   a≠0
          [ W   −I ]          u=v=1/(2a).

The converse follows from (4) twice, with reflected parameters −a, −W. The second test genuinely removes freedom. Over the reals, U with rows (1,0) and (1,−1) satisfies the first test with u=v=1 but fails the second.

In the scalar positive sector the unscaled matrix has entries (−1)^(ij) for the two binary coordinates i,j. On the generated plane this exponent is exactly the comparison Bpair(iA,jB). The **pattern** is available in F8. The new execution rule would have to make two contributions with opposite readings cancel on one and the same complete output. A table of comparison bits cannot do that by itself.

Over complex numbers, imposing norm preservation additionally gives |a|=1/√2 and W self-adjoint. Indeed column norms force W†W to be scalar, and W²=I forces that scalar to be one. This recovers the previous coherent family, with the usual one-half output probabilities only in this normalized reading. The [earlier result](../complete-01a2915b/Proof.md#4-why-the-complete-echo-can-still-fail) still applies. Direct exchange conjugation gives diag(W,−W). A three-defect return can pass while a bare central exchange moves the retained workspace. A separate edge test or the earlier cancellation circuit is still needed.

## Testing the distinction

At d=1 exhaustive inversion and direct summation over prime fields 2,3,5,7,11 gave respectively 1,8,32,72,200 one-frame passes and 0,4,8,12,20 two-frame passes. At d=2 over the binary field all 20,160 invertible matrices gave 24 single and zero double passes. The binary column arithmetic is a diagnostic of additive cancellation, not a probability model.

At d=2 the [additional check](native/blocks.py) generated every predicted one-frame parameter triple over fields of size 2,3,5. It verified actual inverses and path sums and the exact complementary test, including noncommuting blocks. For 3 and 5 this enumerates the predicted family only. Necessity follows from the proof above.
