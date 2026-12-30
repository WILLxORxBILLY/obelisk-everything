# 3. Blueprint gives many certificates at an exact threshold

Source audited at [`7ddec84acad45adf724a4f89182199d8e64b6b8d`](https://github.com/WILLxORxBILLY/obelisk-everything/tree/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic). [Arms.lean](Arms.lean) · [Reports](Arms.log)

## 3.1 What the existing reduction supplies

The [threshold proof, lines 3–19 and 35–46](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/INTEGER.md#L3-L46) has every block available as a start, distinct labels, unit legal edges, a known input letter and one returned digit. For each legal letter and target $t$, a row requires $\sum_{s\in S} c_s\le R c_t$ on positive integers. See [row validation and feasibility](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-cyclic/src/lib.rs#L42-L95). At fixed radix, a feasible system has a unique componentwise least vector. The NP test for $c_X^*\le K$ accepts **any** bounded feasible vector with $c_X\le K$. The [determinant bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddec84acad45adf724a4f89182199d8e64b6b8d/new/blueprint-realization/LIFT.md#L23-L25) gives $H=N!R^N$ for $N$ states, so $N\lceil\log_2(H+1)\rceil$ bits suffice. Summing a row uses at most $\lceil\log_2(NH+1)\rceil$ bits on that side. The other side uses at most $\lceil\log_2(RH+1)\rceil$ bits.

The source proves NP-completeness in writing even when every image instance is feasible at radix 2. It does not assert uniqueness of the accepted capacity certificates. In its own final fresh copy of $Z$, the row $\{W,Z\}\to W$ just enforces $W\ge Z$. In the threshold window $BZ\le X\le K<2B$ gives $Z=1$. With all other coordinates least, $W=1,2$ both pass, provided this fresh copy is retained as described. Normalizing away the spare copy eliminates this particular ambiguity.

## 3.2 Strongly connected controls

For $d\ge1$ take $N=d+1$ states $X,Y_1,\ldots,Y_d$. For each $i$ use two fresh letters with only rows $\{X,Y_i\}\to Y_i$ and $\{Y_i\}\to X$. The union of the directed edges is strongly connected. With $K=1$ and radix 2, the conditions are
$$
 1\le x\le1,\qquad x+y_i\le2y_i,\qquad y_i\le2x.
$$
Hence $x=1$ and each $y_i$ independently equals 1 or 2. There are exactly $2^d$ distinct feasible vectors at the tight threshold. The least vector is all ones. Radix one is infeasible by the first row. This example has no unused component. [Arms.codes and count](Arms.lean) prove the bijection and count. An individual bit distinguishing 1 and 2 for any $y_i$ has **both** completions. The exclusive coordinate premise fails.

For the data use gamma headers $g(N),g(2d),g(2d),g(R),g(K)$, a fixed-width designated index, then ordered rows of letter, target, gamma source count and sorted sources. Write $b=\lceil\log_2 N\rceil$ and $e=\lceil\log_2(2d)\rceil$. The payload after the header and index is $2de+5db+d(g(1)+g(2))$ bits. Each accepted vector here fits $2N$ bits. This is an explicit study encoding, separate from any Rust serialization. The number of certificates is exponential in the arms and superpolynomial in this bit length. There is an easy canonical vector on this particular family.

## 3.3 A barrier on the hard image

If a polynomially balanced verifier certified the exact least $X$ coordinate on **every** instance of the published reduction, with at least one accepted value and all accepted values correct, the negative threshold instances in the image would have NP certificates for $c_X^*>K$. Composing with the published reduction would put the complement of an NP-complete language in NP, hence NP = coNP. The same follows for an exact-vector certificate. In the intermediate-cap case the prior [NP versus coNP implication](../witness/TOTAL.md#12-excluding-total-validity-histories-under-an-intermediate-minimum) rules out this total certificate contract. This uses the source's always-feasible guarantee. It leaves open different certificates restricted to YES.

The arithmetic checks in the source and the new finite-vector proof do not formalize its full NP-hardness argument. The [labelled-stop permanent](../bridge/READINGS.md) concerns weighted mass. Threshold feasibility concerns the existence of *some* vector. The multiplicity here changes neither that existential truth value nor the language's definition of Force from the two nonempty sides.
