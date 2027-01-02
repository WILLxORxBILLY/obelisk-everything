# Three tests for a proposed first act

## 1. Is a first event necessary?

Let C(s) be the set of complete histories admitted from a given initial configuration. Give each history its first enacted action, or ⊥ if it contains none. No clock is required. Project the resulting alternatives through whatever reads are actually present. The original four-valued force test on a fibre gives exactly the following.

| Available alternatives | First occurrence |
|---|---|
| Empty | Infeasible |
| Only ⊥ | Forced false |
| Both ⊥ and one or more events | Free |
| At least one event and no ⊥ | Forced true |

This table includes a genuinely infinite silent history if the model permits one. Declaring that an empty prefix has a legal extension does not say that this extension is taken. Excluding the empty history by requiring maximality or progress adds a condition on complete histories. A contradiction in the alleged static starting state instead destroys the fibre unless a separate admissible dynamical completion is proved. A well-defined first action also presupposes that a nonempty history has a first element, as in the ordered finite traces here.

## 2. Can the direction be selected?

Even when occurrence is forced, a deterministic rule respecting relabellings may not exist. On each orbit take the possible first events over a representative s. Such a rule exists exactly when the stabilizer of s fixes an allowed event in this set. Necessity follows by applying each stabilizer element to the proposed answer. Conversely transport a chosen fixed answer along the orbit. Two transports differ by a stabilizer element, so agree. For a partial observation use the intersection of valid answers over every world with the same record, and the stabilizer of the record. This assumes the observation and allowed-answer relation transform together.

The original positive pair illustrates the gap. Swapping its endpoints fixes the unordered comparison and exchanges the directed turns. Either produces the same XOR grade. This agreement on the result alone neither identifies a directed act nor asserts a token of that act occurred. [The native orbit proof](ORDER.md) makes the obstruction much stronger on a single signed pure input.

## 3. Can the direction be physically implemented without supplying another system?

For arbitrary pure preparations there is a further no-go even if any fixed finite number of independent copies is supplied. Assume an unknown deterministic real isometric processor, fixed auxiliary state permitted, no postselection, pure output ray in the same dimension d≥2 for **every** real unit input v. The amplitude input is v to the tensor power k, and discarded systems can be arbitrary. Then the output ray is constant or is [Ov] for a single orthogonal O. In the fully native-equivariant d=16 model only the identity ray map survives.

**Proof.** Write the joint output amplitudes after the isometry as a matrix M(v) indexed by output and environment. Every entry is a homogeneous polynomial of degree k. Purity says this matrix has rank one on the sphere, hence for all nonzero v by homogeneity. Its minors vanish identically. Over the real polynomial ring it factors as p(v)q(v)ᵀ with polynomial vectors. To see this, divide a nonzero column by the gcd of its entries. All other columns are rational multiples of the resulting primitive column by the minors. A denominator in lowest terms must divide every entry of that column, hence is a unit. Homogeneity allows p,q of respective degrees r,k−r.

Preservation of inner products gives the polynomial identity on two independent sets of indeterminates

    ⟨p(x),p(y)⟩ ⟨q(x),q(y)⟩ = (x·y)^k.

The bilinear form is irreducible for d≥2. As a polynomial in y with coefficients in R[x] it is primitive and linear over the fraction field. Unique factorization and bidegree force the first factor to be a positive constant times (x·y)^r. Its coefficient matrix on monomials of degree r has rank binomial(d+r−1,r), since the multinomial expansion is diagonal with positive coefficients. The left side for p alone has rank at most d. Thus r=0 or 1. For r=1 polarization yields a scaled orthogonal matrix. This proof uses all real inputs and fails for a promise of only a finite list.

A constant output cannot be invariant under the native sign characters because their only invariant trace-one matrix is I/16. For the orthogonal option, equivariance on rays implies gOg⁻¹=±O for each native g, since a linear operator fixing every ray is scalar. Under all J sign conjugations each common character space is one-dimensional, so O is proportional to some Jₐ. No nonzero grade is fixed by all eight transvections, since their tests separate every grade. Hence O is scalar. This theorem concerns real amplitude processors. It does not forbid nonlinear classical media, conditional branches, additional labels, or a mixed output.

## Direction versus update on the F09 sphere

If the normalized kinematic prescription Ẇ=[K(W),W] is chosen, even a small nonzero exact time step on **all** five-axis states cannot be the output of a fixed finite-copy linear channel. Restrict to two axes, x=cos θ and y=sin θ. The equation gives θ′=−sin(4θ)/2, hence tan(2θ(t))=exp(−2t) tan(2θ(0)) on each regular interval. The flow fixes the axes and the equal-amplitude diagonals and moves interior points for t≠0.

A finite-copy linear channel applied to identical inputs gives polynomial coordinates in x,y. A circle-preserving pair of such polynomials becomes a Laurent polynomial of unit modulus on |z|=1 by writing the pair as one complex number and z=exp(iθ). Only monomials have this property. If the lowest and highest nonzero powers differ, their cross term at the highest frequency in the squared modulus cannot cancel. A bijective monomial has exponent ±1. Fixing the two positive coordinate axes then forces the identity. This contradicts interior movement. Thus exposing the discrepancy in [the ternary response](ZERO.md) is strictly weaker than implementing its exact continuous flow by such a channel. No ban on approximation or time-dependent external control follows.
