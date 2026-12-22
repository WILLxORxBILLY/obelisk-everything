# A fourth-moment obstruction for all translated products on two 16-bit blocks

## Forced condition

Use centered coordinates z=1+x and moments over GF(2) of the accepting set. Write T for its symmetric cubic tensor including repeated indices and U for its fourth moment. We establish the following property of S₄ by exhaustive finite calculation.

For any two independent linear forms x,y, stack the two 32×32 contraction matrices T(x),T(y). Their joint rank is at least 16. If equality holds, let K be their common kernel. Then at least one of U(x,K,K,K) and U(y,K,K,K) is nonzero.

This property is invariant under invertible linear input changes. Adding an affine output has no effect on moments of orders 0 through 4 because the resulting monomial degrees are below 32.

## Supplied circuit model and exclusion

Allow any invertible affine change of inputs, free XOR, constants and an affine output correction. Before that correction let the answer be

    A(a) B(b + g(a))

on two blocks of 16 bits each. The first circuit computes A. The translation g is any affine combination of its wires and raw inputs, possibly with extra paid gates in this first stage. The second circuit receives the translated block and computes B. The product is one further AND. No internal restriction is imposed on either block. Claiming this architecture for an arbitrary DAG would be an additional hypothesis.

Full degree forces both factors to have odd support by counting. Thus each has degree 16 and needs at least 15 binary ANDs by the degree bound. Under a budget of 31 the first stage has exactly 15. On the accepting set of A its output is the constant 1. Since its output is an affine combination of inputs and products involving at least one product, one of those 15 product wires can be eliminated from all translation expressions there. Absorb linear input terms by a free triangular change of coordinates. Thus on the support the translation takes values in an affine space of dimension at most 14. Its difference space has at least two independent annihilating forms x,y on the second block.

Equivalently, under the product parametrization the centered support is (a,b+g(a)) with a,b independent centered odd supports and g of mean zero. To see this, translate each factor by its own parity mean and subtract the translation mean. This gives zero overall mean, the unique centering because mass is odd. Hence x,y evaluate as x(b),y(b) on the support. Let K₀ be all 16 forms on the first block. For p in K₀, T(x,p,·) vanishes. Indeed a third form splits into a function of a and a linear form on b. In the first term the b sum of x is zero, and in the second the a sum of p is zero. The same holds for y. Also U(x,p,q,r)=0 for all p,q,r in K₀ by the zero sum of x, and likewise for y.

The stacked rank is at most 16. The computed lower bound forces equality and K₀=K. The fourth-moment condition contradicts the two vanishing identities. This excludes the whole model for S₄ even if only the highest **five** ANF layers are required. It leaves open the four-layer problem and unrestricted DAGs.

## Exact finite checks

[all.cpp](all.cpp) and [verify.py](verify.py) use the previous symmetry cover over upper 16-bit words. They check every symmetry on the full tensor and coverage of all 65,536 upper words, then scan 184,287,232 representatives. The 184 nonzero directions of rank at most 16 have ranks 12,14,16 with counts 28,16,140. Any pair with joint rank at most 16 is among their 16,836 pairs. Exactly 36 pairs have rank 16 and none have less. See [results](results).

[quartic.json](quartic.json) lists the pair, common kernel basis and witnesses. The first quartic witness has masks 4369,1006672281,335596746,67371008. [check.py](check.py) independently recomputes all 36 values by multiplying four linear forms into the SAT expansion. A second check compiles the tests into Obelisk Boolean gates and replays 11 expected-hash batches on 2,593 parity-support points for this truncation. These points come from expanding the OR of the 16 witness indicators and retaining only centered monomials of degree at least 28. Lower degrees vanish in every tested sum. The mixed alternative U(x,y,p,q)=H(x,y)H(p,q) passed all 36 and gives no contradiction.

[Probe.lean](Probe.lean) checks the factorized zero-sum lemma, a fibre decoder and the counting lemma. The rank census, the moment interpretation and the complete circuit exclusion are exact computations and written deductions outside the Lean kernel. Run bash run.sh for replay.

## Repair and remaining question

For the record consisting of the pair and its joint kernel, the Boolean target “both fourth-moment restrictions vanish” is separated by one extra bit on the collision between the S₄ moments and the formal data that retains the first three orders and sets the distinct fourth entries in an adapted basis to zero on the tested mixed slots. Repeated entries there already vanish by the common kernel. Arbitrariness of degree-28 ANF coefficients realizes the altered alternating fourth difference in the Boolean moment model. One bit is necessary and sufficient for this yes/no target. This is not a gate lower bound for that repair.

An unrestricted circuit may feed first-stage information into later operands after products have begun in the second stage. The relevant necessary condition for a match is now independent of the product hypothesis. No 16-dimensional space of prefix forms can have two independent directions that annihilate both its mixed cubic and its one-against-three fourth moments. The open step is to derive such a space from gate constraints or construct a rival avoiding it.
