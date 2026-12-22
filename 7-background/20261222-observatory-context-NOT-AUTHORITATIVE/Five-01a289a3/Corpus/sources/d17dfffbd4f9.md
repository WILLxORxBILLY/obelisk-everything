# Reconstructing a hidden relationship

There are three separate questions. Which extra directions explain the visible update? How much space makes that update preserve a larger comparison? Can that explanation be inferred uniquely? We solve these for the [hidden-plane laws](Witness.md), then give a general finite test.

## What the data determine

Take the four-bit space V with nondegenerate binary alternating comparison B. The two basis pairs are (1,2) and (4,8), and addition is XOR. Pick a two-dimensional plane L on which all comparisons vanish. Write T_a(x)=x+B(a,x)a. The visible law is

    F_a(x) = T_a(x) + Σ B(r,x)(a+r),

where r runs over the active members of L silent to a. Every controller is an involution. All 15 planes and ordinary exchange pass the same [positive two-step tests](Readout.md). Thus neither the static comparison nor those readings select a plane. The [five witness readings](Witness.md) do select it under this 16-law promise.

From the complete operation table one can recover L directly. Its active elements are exactly the controllers preserving every visible comparison. Indeed for a in L, F_a is the product of T_a and the three commuting plane turns. For a outside L there is exactly one active r in L silent to a. The defect

    D_a(x,y) = B(F_a(x),F_a(y)) + B(x,y)
             = B(a,x)B(r,y) + B(r,x)B(a,y)

has rank two since a and r are independent. This characterization uses the four-bit model, where the common perpendicular of L is L.

### How many extra directions must participate?

If a global answer stays in the span of its two lifted inputs, any linear projection sends the result into the span of their two visible labels. Even nonlinear encodings of the individual inputs cannot evade this. For a=1 and x=2 the plane L={0,1,4,5} gives 7 outside {0,1,2,3}. Thus a larger two-input system with that restriction cannot work at **any** dimension. Wholly invisible extra directions projecting to zero cannot help either.

Exactly two fixed additional projected directions suffice and are necessary for the span condition across the whole table. A basis of L suffices by the formula. To exclude a lone parameter s, first take s in L and choose active a=s (any active a if s=0). Choose x positive to a. The correction is a member of L independent of a, while the span of a,x meets L only on the line of a. For s outside L choose x outside the span of L and s, then choose a in L positive to x. The span of a,x,s again meets L only on the line of a. This proves necessity. Here directions are supplied as parameters and XOR combinations are available. The count is different from the number of hidden bits attached to a target.

## Exact reusable extension

Keep the visible probes as an orthogonal summand, as in the [existing composition model](../order-rank/space.md). Encode x once as i(x)=(x,h(x)) in V plus a hidden nondegenerate binary alternating space. Each command must be a linear comparison-preserving bijection U_a satisfying U_a i(x)=i(F_a(x)). The same encoding must work after every word, with no reset. A visible probe (p,0) still reads B(p,x).

Choose any basis u,v of L. **One extra binary pair suffices**.

    h(x) = (B(x,u), B(x,v))
    Ω((x,h),(y,k)) = B(x,y) + h₁k₂ + h₂k₁.

Thus the hidden part contains the readings against the two supplied directions. The combined comparison K(x,y)=Ω(i(x),i(y)) is generally different from B(x,y). Let r=B(a,v)u+B(a,u)v. Then K(a,x)=B(a+r,x).

A turn about the encoded charge i(q) sends i(x) to i(x+K(q,x)q). If r is nonzero, perform the two turns about i(a) and i(r). They commute and give exactly i(F_a(x)). If r=0, perform the turn about i(a) followed by the three plane turns. The encoded axes are prepared controls, including the extra plane directions. Each individual turn uses only its own two inputs. The controller program is conditional on the plane.

For L={0,1,4,5}, the event 1 acting on 2 uses encoded axes 1,1,4,5. The repeated 1 cancels. Acting on (2,10) in two-bit coordinate notation, the 4 turn is silent and the 5 turn gives (7,10). The visible witness 8 sees 7 because 5 participated. The comparison of 8 with the visible target need not survive when 8 is held fixed.

**Minimality.** Without any hidden dimensions the rank-two defect is impossible. A nondegenerate alternating space has even dimension. Thus two bits are necessary. The larger space has 64 vectors. Only 16 are encoded inputs including zero. For a fixed plane the tag is determined by x, so two extra coordinates need not represent two independent bits of unknown input or a history log.

### Uniqueness without assuming a linear encoder

The commands permute unordered pairs of distinct active labels. Repeatedly apply all commands to each pair until the orbit closes. For each of the 15 planes the [finite calculation](extension.py) gives just two orbits, of sizes 45 and 60. Any global code comparison K has to be invariant, so it takes a constant bit on each orbit. The hidden Gram matrix H=K+B on the 15 labels has the following possibilities.

| K on 45 | K on 60 | rank H | Minimum hidden dimensions |
|---:|---:|---:|---:|
| 0 | 0 | 4 | 4 |
| 0 | 1 | 2 | 2 |
| 1 | 0 | 14 | 14 |
| 1 | 1 | 14 | 14 |

The minimum singles out one H. Its zero rows recover the three active members of L. At minimum dimension the hidden labels span the hidden space. Equal Gram tables therefore force identical linear relations, by testing each putative relation against all labels. Mapping corresponding labels to one another defines a comparison-preserving isomorphism. This identifies the minimal tags up to a change of hidden coordinates. It does not identify the whole implementation. One may change the actions away from the encoded inputs or attach independent invisible systems. In this example K is nondegenerate on V since the map a ↦ a+r squares to the identity. The encoded subspace therefore has an independent orthogonal complement on which the ambient commands can act freely.

## If the hidden register starts blank

A different task starts at j(x)=(x,0), keeps the same global gates, and requires the visible projection to give the right result after every prefix of at most m uses. Hidden states may depend on history. No resets are allowed. The exact hidden dimension for the plane example is **2m**.

For the lower bound repeat a controller with rank-two defect. Write U for its lift and F for its visible action. Put d(x)=Uj(x)+j(Fx). This is hidden and its Gram form is the defect. For 0≤k<m, U^k d(x) is still wholly hidden by prefix correctness. These m copies are pairwise orthogonal. Indeed for k≥1, pair U^k d(x) with Uj(y)+j(Fy). The second term vanishes by hiddenness and the first reduces to pairing U^(k−1)d(x) with j(y). Their joint Gram rank is 2m.

For the upper bound give each time step a fresh pair e,f with Ω(e,f)=1. Use the coupling C(u,e) given by turns about u, e, u+e. It adds Ω(e,z)u+Ω(u,z)e to z. For a outside L, couple r to e, then a+r to f, then turn about a. Starting with a blank pair this yields F_a visibly. For a in L use only the visible turns. Rotate the bank of m pairs one place at every step. The command for a is fixed and the first m uses always meet a blank pair. [Small-case verification](blank.py) checks every reachable prefix through horizons one to four.

The same lower bound gives m times the largest defect rank for any finite family of linear visible maps with the zero-input convention extended linearly. It is attainable. Factor each defect as the Gram form of a linear tag in that many single-step dimensions, as in [comparison repair](../order-rank/joint.md). The map x ↦ (Fx,tag(x)) preserves the input form, so its image is nondegenerate. Extend paired bases to a global isometry and rotate the bank as above. In particular no finite blank bank works forever for a nonzero defect. This concerns reversible linear implementations with this initialization, not an unconditional physical arrow of time.

## General finite criterion for reusable codes

For a finite visible alphabet of distinct vectors and a family of deterministic commands, a finite reusable extension in the stated code model exists **exactly when every command permutes the alphabet**. Necessity follows from injectivity. For sufficiency there is also an exact minimum algorithm. No claim of efficiency is made.

Let M have a basis vector per label, X send these to their visible vectors, and B₀ be the visible Gram table. Enumerate alternating tables K invariant under the command permutations. Write H=K+B₀. Let R be the largest common invariant subspace in ker X intersect rad H. Compute R by closing the rows of X and H under all command pullbacks and taking their common kernel. Define

    s = dim R + rank(X restricted to rad H)
    minimum hidden dimension for K = 2(dim M − s) − rank H.

Minimize this integer over K. In particular K=0 is always available. The decoder and the command words are fixed parts of this model. No relations between different words on unencoded states are required.

To prove the formula, extend the tag assignment linearly on M, even if it is nonlinear on visible vectors. Its kernel S lies in rad H. All relations of the combined code are S intersect ker X, which must be command invariant. Consequently dim S≤s. Equality is attained by adjoining to R any complement of rad H intersect ker X inside rad H. On M/S the hidden form has rank rank H. Embedding it nondegenerately requires a new partner for each radical dimension. This costs exactly twice the quotient dimension minus rank H. The combined relations are invariant, and the commands preserve K, so each gives an isometry on the combined span. Such an isometry extends by taking a basis of paired vectors and radical vectors, completing the latter with partners on both sides and extending the paired bases to the ambient space. This proves sufficiency and optimality.

The criterion assumes permission to implement the resulting comparison-preserving commands. The explicit plane construction gives actual turn sequences. For a general permutation family the algebra alone does not install a particular menu. If commands can merge labels there is no such exact reusable code. If only single-use comparison repair is requested the weaker rank test in [order-rank](../order-rank/joint.md) applies.

## Checks and limits

Run `bash verify-extension.sh` in this directory with the sibling v6 toolchain. [Lean](Extension.lean) proves the visible defect, encoded transition and arbitrary-word behavior for L generated by 1,4. [Lean log](extension-lean.log). The [finite checker](extension.py) verifies the orbit calculation, minimum formula and lifts for all 15 planes. [Results](extension.log) and [blank-bank checks](blank.log). The general proofs above are written proofs. None of these results derives binary completion, a command schedule, an interaction event or an actual physical implementation from the static relation.
