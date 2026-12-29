# The minimum number of change nodes for an exact record

[State reduction](README.md) · [Native example](IslandsMix.obl) · [Sharing and cost](sources/F11.md)

An **exact** record has equal outputs if and only if the inputs have equal F22 futures. A record sufficient to predict the future need only satisfy one direction of this implication under [F15](../active-existence/sources/spec/F15.md). For instance, returning every supplied reading costs no changes but may distinguish inputs the future cannot distinguish.

Use the static Boolean model of [F9](../active-existence/sources/spec/F9.md) and [F11](sources/F11.md). The original comparison readings span M, additional linear inputs are allowed, XOR is free, and each distinct shared product costs one. Outputs may be any tuple of bits. The construction uses no constant one. The lower bound allows both constants. No nonlinear reading, precomputed state label or dynamic production result is supplied for free. This is a cost of constructing a record from linear readings, separate from the cost of learning it via calls.

## Upper bound

For b = 0 there is one class. For k = 0 use u alone. Both are free. Otherwise form the OR of the b bits of u once, using a XOR b XOR (a AND b) per binary OR. Mask each of the k complementary coordinates by that flag. The exact output is (u, [u ≠ 0]v) with b+k−1 products. [UpperGate.lean](UpperGate.lean) checks the shared program construction and the precise relation its output induces.

In [IslandsMix.obl](IslandsMix.obl) the positive pairs are a–b and c–d. All turns and production by c are offered. Probe a gives b = 2 independent lit rows and k = 2 additional marked rows. The record is built by these actual declarations, where the native names u,v are the two lit bits and j,k the other two.

```text
read live = other(other(u,v),change(u,v))
read jc = change(live,j)
read kd = change(live,k)
read exactRecord = [u,v,jc,kd]
```

The native partition and the record on all 16 inputs both have 13 classes, in the same order after canonical labeling. There are three paid nodes. All four raw readings would use zero nodes and would separate 16 classes. This distinction is visible in the two directions of covers.

## Lower bound for every output code

Assume b,k > 0. The linear map x ↦ (u,v) is onto because its rows are independent. Pick preimages of the basis vectors and extend linearly to choose one representative for each assignment. Restrict any proposed program to this linear section. Every free input is still affine in (u,v). No paid gate was added. It is enough to prove the lower bound on the section.

Let K be the subspace u = 0. All outputs are constant on K. Outside K, changing v by any nonzero displacement must change the output tuple. No assumption is made about the code assigned to a particular class.

### Remove one paid gate per hidden direction except the last

Arrange the shared products in a topological order. Until a product first uses an operand depending on v, every paid value is a function of u alone. If no product ever sees such an operand, the outputs are sums of functions of u and fixed linear functions of v. Constancy on K makes all the latter zero, violating separation when u ≠ 0.

An operand of the first such product has the form

    a = v_j ⊕ linear(other v) ⊕ g(u),

where g is available from earlier wires by free sums. Substitute the value of v_j making a zero. This costs no gate because earlier paid values depend only on u. The current product vanishes and can be deleted. For every fixed u this substitution injects the remaining (k−1) bits into the original hidden assignments. Thus constancy for u = 0 and separation for u ≠ 0 still hold for the reduced problem. Iterate k−1 times.

In [Circuit.lean](Circuit.lean) the coordinate-free substitution is x ↦ x ⊕ a(x)e for a hidden direction e that toggles the operand. Earlier products are invariant in that direction. The surviving hidden directions are the kernel of that operand's linear variation. [LowerGate.lean](LowerGate.lean) checks the remaining separation condition.

### The last hidden direction costs at least b more gates

Take the space of the b ordinary bits and the last hidden bit, and let e be the nonzero hidden direction. Start with the full space. Maintain a linear subspace containing e on which all wires processed so far are affine. For a product with affine operands f,g, do one of the following.

* If f has the same value at zero and e, restrict f to its value at zero.
* Otherwise, if g has the same value at zero and e, restrict g that way.
* Otherwise both toggle. Restrict f XOR g to its value at zero. The operands now coincide or complement each other, so their product is affine.

Every restriction keeps e and loses at most one dimension. After m products all outputs are affine on a subspace of dimension at least b+1−m. The output agrees at zero and e, so by affinity it agrees at every pair x, x+e in this subspace. Separation forces the entire subspace into K. Its dimension is at most one. Therefore m ≥ b.

Combining the two stages gives **at least b+k−1 shared products**, as required. [Slice.lean](Slice.lean) checks the subspace argument, [Circuit.lean](Circuit.lean) lifts it to programs, and Price.lower in [LowerGate.lean](LowerGate.lean) gives the quantitative bound in terms of finite subspace sizes. The identification of ranks with those sizes and the linear section argument above are ordinary linear algebra supplied in writing.

## Consequences

For b > 0 the number of classes satisfies 2^(b+k−1) < N ≤ 2^(b+k). Thus exactly b+k output bits suffice and that many are necessary. When k > 0 even an arbitrarily wide exact code still requires ceil(log₂ N)−1 products. When k = 0 the classes already have linear coordinates. With N = 1 there is no paid work.

For b,k > 0 let m be the minimum static cost and d the minimum worst-case erasures in the [interactive identification problem](Experiments.md). Then m+1 = c+d. This relates quantities defined in two different formulations by their common rank. It does not exchange a gate for a physical target or grant additional calls.
