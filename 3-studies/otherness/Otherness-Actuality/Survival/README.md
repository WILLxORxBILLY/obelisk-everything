# The third charge and the product

Work in the existing binary vector space V with a nondegenerate alternating pairing B. The ambient vector sum is part of this model. Composition m is a separate unknown V × V → V. No finite dimension is needed. The only laws imposed on m are associativity, commutativity and covariance under the pairing symmetries Tq(v)=v+B(v,q)q. These are static permutations.

## What the relation supplies

For B(x,y)=1 ask which z compares positively with both and is silent against every charge silent against both. This formula (Third) contains no composition, addition, counting or equality of individuals. Exactly one z exists. The proof writes an arbitrary q as a component in the plane of x,y plus a common silent remainder. Its pairing with z must then equal B(x,q)+B(y,q). Nondegeneracy yields z=x+y (thirdIff, uniqueThird). The quantifier ranges over the whole space. It does not require the answer to be present in a particular configuration.

Open cube.html to explore both slices of the four-bit example. The pairing exchanges adjacent bits before taking the binary dot product. Charges 3,7,11,15 compare positively with 1 and 2. Of these only 3 is silent against both 4 and 8, hence against their span.

## What a product must do

Theorem three gives the full classification. Constant zero and meet both erase every positive pair. Meet returns x on (x,x), zero otherwise. It is surjective, even though every unequal pair vanishes. XOR is the only survivor when a positive pair exists. In the zero space the three formulas coincide.

The new step is anyPair. The earlier oneEdge argument handles positive pairs. For distinct silent x,y take d=x+y. If an axis q sees both, composing the two relabelings along q and q+d exchanges x and y. It must fix their product. The product is silent against d. If it saw q it would shift by d, a contradiction. An axis seeing neither also fixes the product. Consequently the product profile vanishes on the kernel of the profile of d. Over the binary field it is zero or the profile of d itself. If the product is nonzero, it is d.

In the absorbing branch neither input can then be zero. Choose an axis q seeing y alone. The turns along q and q+x fix x and exchange y with d. Hence m(x,d)=y. Associativity gives m(m(x,x),y)=y. The earlier unary dichotomy makes m(x,x) either zero or x, giving zero or d instead. This excludes absorption. The previous boundary theorem now gives XOR. If every unequal pair vanishes, the same diagonal dichotomy leaves precisely constant zero and meet.

## A static equivalent condition

With a positive pair and a fourth nonzero charge w outside its plane, survival is equivalent to failure of covariance under some permutation fixing zero (labelTest). Swapping x+y and w while fixing x and y witnesses failure for XOR. Both erasing rules respect every such permutation. This tests dependence on structure beyond equality and zero. It does not show dependence specifically on B, since XOR respects every invertible linear map. On the four-element plane every zero-fixing permutation preserves XOR, so the extra-size hypothesis matters.

## Recovery boundary

By Obelisk.recovery_iff_constant_on_fibres the target of survival across admissible operations cannot be recovered from any fixed base reading, including the entire pairing, when a positive pair exists (baseCollision). By that same theorem an additional reading repairs the ambiguity exactly when it separates every pair of candidates with opposite survival status (repair). The bit B(x,m(x,y)) for any fixed positive pair suffices (bit). One bit is therefore minimal for this question. Access to the product is extra. The same criterion explains the Core tests of surjectivity and diagonal readings. Meet shares surjectivity with XOR, while constant zero shares its diagonal.

## Reproduction

Run bash verify.sh here using the existing v6 dependencies. Lean 4.36.0 checks all modules with -j1 -DwarningAsError=true. The replay log and axiom report are proof.log and axioms.log. checks.py independently propagates all candidate outputs along the turn orbits of unordered pairs, then tests associativity exhaustively in dimensions two and four. It interns readings by equality and passes ten finite target problems to native Obelisk Core. cases.json and core.json contain the inputs and receipts. The general proofs are in Survival.lean.
