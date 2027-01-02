# Free common coordinates

See [the first proof](Saturation.md) for notation, cited sections and the case without common coordinates.
Retain Report 28 H2's c≥0 free common coordinates z. Write n₀=a+b, n=n₀+c, and keep one label shared by all dead rows. Then the optimum k satisfies

    2a+b+c−2 ≤ k ≤ 2a+b+c−1.

The lower endpoint holds exactly when a>b, c=0 or (a,b,c)=(2,2,1). In the exceptional triple only, minimum width forces the upper endpoint. The statements are about the exact partition with free decoding.

## Lower bound

Here A,B still denote the two axes of the n₀-bit base, cylinders include all z. There are (2^a+2^b−1)2^c+1 classes, requiring a+c+1 bits. Equality at a cost one below the claimed lower bound would again force minimum hidden rank h=n₀−4 by Report 28 H4 and supported rank a+c+1. Take T,F,H as in §§1–3. All two-point tests apply on the graph of **any affine** map z=g(u,v), since all inputs on a graph are affine in the n₀ base bits. Two distinct projected points can be assigned arbitrary z values this way. A first pivot supported only over the shared origin is impossible by choosing a constant graph where it hits. Thus T and the erased H are pure on opposite cylinders, and their simultaneous separated program costs at most n₀−2. As before every hidden gate must have occurred before F.

Take any two punctured hits P,Q of T,H respectively. Their projections are independent. Prescribe their z values and an arbitrary z at the base origin, and extend affinely. By §2 both restricted masks are full. This also gives the full masks globally. To realize any other punctured point on the first axis, its projection is independent of the first projected hit (distinct nonzero vectors over the binary field), and of the opposite one. Prescribe its z too. With this second hit one can now vary z over the original projection as well. Both dimensions are at least two. Repeat for the other cylinder. Every affine graph consequently carries the full masks and admits §1's terminal-plane conclusion on all mixed rectangles.

Each erased trace wire therefore has the form

    W(u,v,z) = U(u) + V(v) + ℓ(z)

with ℓ linear. Indeed take the four corners (0,0),(u,0),(0,v),(u,v) for any nonzero u,v, with arbitrary z values summing to zero. The wire values sum to zero by choosing an affine graph. Alter any two z values by the same displacement. Their wire differences are equal, the initial pair of z values could be chosen arbitrarily. Thus every fixed displacement has a common difference independent of corner and z, since all rectangles contain the origin. These differences are additive, and z=0 gives the base decomposition.

Apply the rectangle determinant test to all pairs of the three blocks. If two blocks have nonzero operand-vector changes then all changes lie in a common line and the product is redundant. Otherwise both operands depend on only one block. A z-only product with affine z-dependence is redundant too. Hence all erased products are purely u or purely v, at the same saturated counts as §4. The smaller-first orientation is again impossible because F takes value one on (2^a−1)2^c distinct T=0 labels, more than the 2^(a+c−1) possible with F=1. In the remaining orientation all labels with T=1 occur.

For completeness take K first varying over the opposite punctured cylinder, including variation in z. On D use the same three-block determinant test for K's product, whose restriction is a sum of u-only, v-only and linear z functions. If operands are z-only, their product there is affine in z. Each operand is then a literal z-affine form plus an earlier supported combination, and the same holds for the adjustment. At fixed z, K thus depends on earlier pivots. This observation alone does not yet contradict balance: z could be a new bit. Instead, z-only implies the two affine operand linear parts in z are dependent (the product has no quadratic part), so the dependent case of §4 applies directly. In the pure u or v cases z-dependence is absent on D, so the raw affine z coefficients vanish and §4 applies without change. This proves the lower bound.

## Attainment

The universal upper endpoint computes T=[A], H=[B] for n₀−2 products and L=T OR H with one more. Emit T together with the a+c products L times (u+v,z), padding v with zeros. These distinguish all live rows from each other and from zero.

**One paid private coordinate handles arbitrarily many common coordinates whenever a>b.** Compute T=[A], U=T·u₁ and

    H = (1+u₁+U+T) · ∏_{i=2}^a (1+uᵢ).

On A the first factor is zero. Off A it is 1+u₁, so H is precisely the other punctured arm. Therefore L=T+H is the exact live bit with no additional product. Emit T,U and the a+c−1 products of L with the last a−1 bits of u XOR padded v, and with z. This records all of A and the opposite punctured cylinder. On T=0 a nonzero payload distinguishes the second punctured cylinder from dead rows because v≠0. The cost is (b−1)+1+(a−1)+(a+c−1)=2a+b+c−2. The spare coordinate a>b is exactly what permits all b bits of v to fit after the private bit. If a=b that placement would drop a v bit.


For a different construction with arbitrary c and a≥b+2, use §5's local control as a constructive resource. Emit T,U,F and form the internal mask L=T OR F. The count to this point is

    (b−1) + 1 + (a−2) + 1 + 1 = a+b.

Here q is the OR of the first a−1 bits. The remaining a+c−2 products multiply L by the middle a−2 bits of u XOR padded v, and by each z bit. T=1 recovers uₐ from F and u₁ from U+F, the payload gives every other bit. T=0 and F=1 recovers the other punctured cylinder from the same payload. T=F=0 denotes the dead label. The total is the lower endpoint 2a+b+c−2. This works because two private positions fit on the larger arm. Unlike the failed shortcut in §5, this circuit explicitly pays for L and uses it for every remaining coordinate.

These circuits admit direct linear-size emitters and linear-time decoding on attained labels with O(n) bits of buffering, O(log(n+2)) counter bits and O(n log(n+2)) serialized gate bits. These constructions leave the CNF itself unchanged.

## Equal arms with at least one common coordinate

Let a=b, c≥1 and d=a+c. Suppose the lower endpoint is attained. Products are independent modulo affine functions on the full domain by deletion. The hidden rank h and supported rank r must be either

    (n₀−4, d+2)  or  (n₀−3, d+1).

Use all chronological supported pivots as a record. This remains separating and zero on D. Its width r may exceed minimum.

### A fact at minimum hidden rank

For **any** number of common coordinates including zero, at h=n₀−4 and r=d+2, the first pivot T is a full cylinder mask, the second F equals one everywhere on the other punctured cylinder, and all hidden gates precede F. Indeed §§1–3 and the graph argument above require only minimum h and a separating supported span for the separated-terminal construction. If there were two earlier pivots before F, both zero on the opposite punctured cylinder, then since F is one there, at most d−1 positions would remain to distinguish (2^a−1)2^c>2^(d−1) points. Thus F must be second. In particular **no live label begins 00**.

### Why one more hidden gate cannot help

Suppose h=n₀−3 and r=d+1. The live labels occupy the fraction 1−2^(−a−1)>3/4 of the entire r-cube. No supported pivot can come from a product of operands dependent modulo constants on D. By §4 such a pivot would be an earlier supported combination plus an earlier supported combination R times a wire expression. If R is zero identically this contradicts independence. Otherwise on the half of formal words where R=0 the fresh bit would be prescribed by earlier bits, excluding a quarter of all words.

Take the first product whose operands involve the raw common coordinates z. One exists, because without any, supported output combinations cannot use z even affinely, by vanishing on D. Shift one z bit occurring in an operand, keeping all other inputs fixed. The operands change by a nonzero constant pair. If this product formed a supported pivot, its difference on D would be a constant by the affine adjustment and absence of z in previous gates. Expanding the product difference makes a nontrivial combination of the two operands constant on D, already ruled out. Thus this is a hidden product.

Partition rows by the selected operand's value 0 or 1, substituting for the chosen z bit. This is an affine combination of earlier wires, remaining inputs and the fixed value. It may be nonlinear in raw inputs. It is executable at zero additional product cost because no earlier products use z. In either part the chosen product becomes affine and is removed. Each part has exactly the original live/dead geometry with c−1 common bits: each reduced row maps to one original row, the live test ignores z, and the original code separates every lifted live row while merging the dead ones. The new hidden rank is at most n₀−4: every old supported pivot still vanishes on dead rows, and only the other hidden products can increase that rank. Report 28 H4 forces equality.

In fact no further gate dependency can have appeared. Deleting one more product would beat the already proved lower bound at c−1. Hence all original supported pivots remain independent and in the same order, and the supported rank is (d−1)+2. In both parts the preceding minimum-hidden-rank fact excludes 00 for the **same first two original pivots**, even if the arm orientations switch. Together the two parts cover all rows. This contradicts occupation greater than 3/4.

### Minimum hidden rank and the exceptional quarter

Now h=n₀−4 and r=d+2. The first two pivots T,F are as above. Put T=1 on the first cylinder. On this cylinder F is independent of z and has **odd weight in u**. To see this, use the erased circuit of §3, in which all products are pure and independent of z. Before T nothing was altered. Thereafter the only correction in the original computation of F is to supply T instead of zero to affine operand or output expressions. All v-products were completed by T. Fix v=0 and supply a separate bit t in those correction positions. The resulting F(u,t) costs at most a−1 u-products, since all v-products are constants here. No raw z coefficient occurs in a corrected operand, since its erased version is z-independent and every earlier erased gate is too. At t=0 the function is the singleton [u=0], at t=1 it is the true restriction. Degree at most a in u,t means their difference has degree at most a−1 in u. Thus the top u coefficient remains one.

The larger F-class on T=1 therefore has more than 2^(d−1) points, and the smaller has at least 2^c. On the other punctured cylinder, T=0,F=1, and the d remaining pivots must encode (1−2^(−a))2^d points.

Consider **each** of the remaining pivots. The three-block rectangle test in the lower proof still applies to its product because all hidden gates preceded F. In the u-only case, both operands and the adjustment are determined on the other punctured cylinder by earlier pivots: the u-only hidden parts are constant there and the v-only parts must be constant for v≠0. In the v-only case both operands and adjustment are determined on the first cylinder by earlier pivots. This uses the same supported-span argument as §4 and does not require earlier pivots to be constant on either cylinder. Either case would prescribe this pivot by earlier bits on a set needing more than half the d-cube, impossible. The z-only case is dependent as before. Thus each pivot equals an earlier supported combination plus R times another wire expression, with R linear in earlier supported pivots.

If R uses any previous payload position after T,F, then on the formal payload cube with T=0,F=1, precisely a quarter of words are excluded by the prescription when R=0. This cannot occur for a≥3. For a=2 it can occur for at most one position: two distinct positions would exclude different quarters since the later forbidden set depends essentially on its own bit and the earlier forbidden set does not. Their union would be strictly larger than a quarter.

At every other position R depends only on T,F. It must equal one both on the larger first-cylinder class and on the other punctured cylinder, or a bit would be prescribed on more than half the cube. As a linear form in T,F it must then vanish on the smaller first-cylinder class: the three pairs are precisely the three nonzero binary pairs. Hence on this smaller class all but at most one of the remaining bits are prescribed in sequence. For a≥3 there is no exception and at most one word, impossible. For a=2 there are at most two words, impossible unless c=1.

### The exceptional circuit is real

At a=b=2,c=1 use T=[v=0], F=[u=0], and emit both along with

    X = (T+F) z
    Y = (T+F) (u₁+v₁+T)
    Z = (Y+T) (u₂+v₂+z).

This is five products. T=F=0 denotes dead, T=F=1 gives the shared origin with Z=z. On either punctured arm X=z and Y+T gives the first active bit. If it is one, Z+X gives the second active bit. If it is zero, the second bit must be one. The single missing quarter pays for exactly one shared coordinate. This emitter uses a five-bit trace. The main result is a product optimum with unrestricted record width.

In fact the exceptional saving **requires** five output bits. Any four-bit affine projection of a five-pivot trace has a nonzero kernel vector. In the exceptional case the three nonzero T,F pairs have payload sizes 6,6,2. There must be one exceptional position j whose R involves an earlier payload bit. In the small class the two words coincide before j and differ at j, because all other positions are prescribed in sequence. In each large class the missing two payload words are exactly the quarter forbidden at j. No two missing words coincide before j and differ at j, since the forbidden rule specifies exactly one bit value there given the preceding bits. A kernel vector with zero tag difference would force a collision within a six-word class by 6+6>8. A vector swapping the two large classes forces one by the same inequality. Otherwise it swaps the small class with one large class. Its translation cannot send both small words into the missing pair, again forcing collision. Thus minimum width costs six products in this case, attained by the universal upper circuit.

## Whole computation at every width

Let s=(2^a+2^b−1)2^c, m=a+c+1, h₀=a+b−4. Use the affine dimension r of the exact message on the attained rows, after translating dead to zero. The exact sender price is

    h₀ + r + e(r).

The exact fresh receiver price for all literal suffix answers is s−r. Hence e is precisely the excess over the shared bank optimum s+h₀. Here is the complete function for m≤r≤s.

| Source geometry | e(m) | e(m+1) | e(m+2) and higher |
|---|---:|---:|---:|
| a>b or c=0 | 1 | 0 | 0 |
| a=b and c>0, except the next row | 2 | 1 | 0 |
| (2,2,1) | 2 | 0 | 0 |

**Proof.** The receiver and h₀+r bounds are [§6](Saturation.md). The lower bounds through rank m+1 follow from the preceding exclusions, including the projection proof when five products may have built a larger internal basis. Rank m is attained by the stated minimum-width encoders. For unequal arms with c>0 keep the punctured H as well. It vanishes on the entire first cylinder where T=1 and the other m−1 fields take every value, so it adds rank. For c=0 use the extra full mask of §6. For the exceptional triple the five fields have rank five by the projection obstruction.

For all remaining equal cases, the universal encoder already forms T,H,L. Along with the d=a+c masked payload bits these have rank m+2. Indeed on the first cylinder T=L=1, H is the nonlinear point indicator in the u variables, and the payload runs over (u,z). Any linear relation thus eliminates H and the entire payload, leaving at most T+L, nonzero on the opposite punctured cylinder. Send T and the payload, optionally H, optionally both H and L. These attain the three displayed prices. In every case the independent extension algorithm of §6 attains all higher ranks. It can use the starting transmitted coordinates as generators, scanning products against the maintained basis. The uniform time and space bounds of §6 hold with n=a+b+c and up to m+2 initial coordinates. In particular no unpriced decoder implements the suffix bank.

**Repeated handoffs.** Consider any nonempty finite chain of memory boundaries of widths w₁,…,wₖ. Each boundary must preserve the exact partition. Each next stage sees only the transmitted bits and constants. The last stage writes the full bank. If min wᵢ<m this is impossible. Otherwise the minimum total number of products is exactly s+h₀+e(min(s,min wᵢ)). Cut the whole program at a narrowest boundary. The prefix and suffix obey the sender and receiver lower bounds there, and e is nonincreasing. Conversely use the optimal code for that rank and relay it unchanged with blank padding if required. This counts logical products. Transport still has to deliver the bits reliably at each boundary. A fresh measurement, common hidden state, a different continuing request or distinctions among dead histories change the problem.

**Controls.** [Free.lean](Free.lean) checks the private mask, shifted product, smaller-class test and exceptional decoding for all Boolean inputs. [free.py](free.py) checks all rows of 50 parameter triples. [exception.py](exception.py) evaluates [the 14-clause source](../shared28/historical/cut221.cnf) on all 1,024 assignments. Existence collides at prefixes 0,1, distinguished by suffix 0. Both [minimum](Minimum.obl) and [extra](Extra.obl) programs operate on the 32 literal prefixes as paired charge comparisons. The first has four bits, six sender products and ten fresh products. The second has five bits, five sender products and nine fresh products. A raw difference witness for every nonzero direction appears in [exception.json](exception.json). For each deleted field the native checker refutes a concrete derivation. The universal exclusions are written proofs. They allow arbitrary other intermediate products.

A tempting padding shortcut at a>b fails. Multiplying u plus a padded z by T+[u=0] and keeping Tz loses the difference between u=0 and u equal to that nonzero padding on the first cylinder. The actual unequal construction uses the paid private bit before forming the mask.
