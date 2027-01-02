# Canonical transport from positive thirds

**A visible axis determines two local lifts of its transvection. Neither is canonical. Their product is canonical and nontrivial.** Its action exchanges the two members of each positive comparison class. Composing these exchanges recovers the visible sum even for silent pairs.

[Interactive 3D model](Transport.html) · [Lean file](Transport.lean) · [Native census](TrNative/README.md) · [Receipts](TrNative/checked.tsv) · [Kernel replay](TrData/replay.log)

![Two permissible turns on the same positive input](Transport.png)

## Record and scope

Use the full binary cover from the preceding [incidence result](Incidence.md). The carrier U has radical {0,r}. Its quotient V has dimension d = 2m. The uncoloured relation is T(u,a,v) when Ω(u,a) = 1 and u+a = v. The comparison row is equivalently the support of incident pairs in T. Two points have the same row precisely when they coincide or differ by r. We assume the stated binary cover geometry, including two points per row. A general ternary relation need not have these properties.

Fix a nonzero **visible axis**, meaning a row, with two possible representatives a and a+r. Call a point positive when its row meets this axis, and silent otherwise. A local map fixes every silent point and carries each positive triangle forward to a positive triangle. This is an explicit locality condition. A natural rule must commute with all incidence symmetries preserving its input. No membership test, preferred endpoint, probe outside U, state history or time direction is included.

## 1. What the record forced

### A point determines its own triangle rule

For an exact point a, use the unique third of u and a if one exists, and leave u fixed otherwise. This formula in T defines the involution Tₐ(u) = u+Ω(u,a)a. The graph respects every relabeling of the pointed structure. The theorems pointed, natural, invol and automorphism prove this directly. Specifying a point is stronger than specifying its row.

### The local classification

Choose any positive p. If p,q are positive to the axis and positive to each other, their third p+q is silent. Preserving this triangle forces g(p)+p = g(q)+q. If they are silent to each other, p+a is positive to both and the same equality follows in two steps. All positive inputs therefore have a common displacement h. This uses neither invertibility nor linearity of g.

For each silent v, either v or v+a pairs positively with p. Testing that edge and the edge to a gives Ω(h,v)=0. Thus h is in the span of a and r. The theorem four leaves exactly these possibilities for maps U → U.

| Displacement on positive inputs | Operation | Visible action |
|---|---|---|
| 0 | Identity | Identity |
| r | Exchange Sₓ | Identity |
| a | Tₐ | Transvection about x |
| a+r | Tₐ₊ᵣ | Same transvection |

Each possibility is realized. With the correct visible output on even one positive input the last two are exhaustive, by two. One exact output determines the entire map by determined. These are logical constraints on maps. Nothing here compels any event to occur.

### A canonical exchange

The two rival lifts commute on U and satisfy

    Tₐ Tₐ₊ᵣ = Tₐ₊ᵣ Tₐ = Sₓ
    Sₓ(u) = u + Ω(u,a)r.

The intrinsic definition in exchangeGraph requires no distinguished representative. Leave silent inputs alone. For a positive input return the unique different point with the same comparison row. This is invariant under incidence relabelings. Among nonidentity local maps commuting with all row-preserving shears, uniqueExchange proves that it is the only possibility. The exchange is invisible on V. It is a genuine change on U.

### All visible sums from these exchanges

![Two silent axes define a sum by composing their exchanges](Exchange.png)

An exchange acts independently on every pair of mates. Two swaps cancel. Thus

    Sₓ Sᵧ = Sₓ₊ᵧ,     Sₓ = Sᵧ  iff  x = y   in V.

Theorems exchangeSum, faithful, completion and exchangeDecoder prove that composition determines the sum row and exactly its two representatives. The input to this construction can be just the incidence table. Extract the rows, locate each row's unique mate, form the exchanges and match the composite operation to the row with that action. This calculation never chooses a preferred endpoint. The existing binary model is used to prove why the construction works.

For axes 1 and 4 the incidence is silent, yet their exchange product identifies row 5 with representatives 5 and 69. [TrSum.py](TrSum.py) reconstructs the actions directly from the table, checks all 16,384 ordered representative products, then verifies an eight-element silent example with Obelisk composition and a six-probe recovery table with Core finite. [Results](TrData/sum.log)

## 2. What it did NOT force (exact collision witnesses + supplied choices)

There is a stronger obstruction than the existence of two examples. Choose w in the base with Ω(a,j(w)) = 1. The shear H(u) = u + Ω(u,j(w))r preserves incidence, addition and every visible row. It fixes the input j(w). Both possible outputs over its required visible image pair positively with j(w), so H exchanges them. A natural function must return a fixed output on a fixed input. This contradiction proves noNatural even for maps with no locality, linearity or reversibility assumption. The proof uses j(w) to exhibit a symmetry witness. No such witness is required as an input to the rule.

In the main plate the axis is row 21 with endpoints 21 and 85. Input 2 can go to 23 or 87. Both read as 23. Their joint action sends 2 to 66, its own mate. The native control uses row 1 and the same input, giving 3 or 67. The two models differ only in the chosen endpoint.

**Longer words do not remove the ambiguity.** Let p choose one lift over each visible axis. TrCoherence.allIff proves the following equivalence on U for the pointed turns about these choices.

    Every pair of equal base words gives equal lifted maps
    iff
    p(x+y) = p(x)+p(y) whenever B(x,y)=1.

Necessity follows from conjugation on a positive pair. Conversely each turn sends p(y)+i r to p(τₓ y)+i r. Every vector of U has such a representation. Induction transfers every word relation simultaneously. This concerns U, without an additional action on an external complementary space or signed phase data.

## 3. Exact minimum repair

| Target | Minimum under the stated record |
|---|---:|
| Visible transvection, unordered pair of local lifts, or canonical exchange | 0 additional bits |
| Select one of the two local transvection lifts | 1 bit |
| Identify a coherent transport in the spanning shear family | d bits |
| Identify any coherent local family at d = 6 | 7 bits |

Theorems collision and repair use Obelisk.recovery_iff_constant_on_fibres. An auxiliary record works precisely if it separates the two lifts. The binary choice of output within the common output pair on one positive input attains this minimum. A silent sample cannot help. TrCoherence.repair and bits apply the same bridge to the global shear family. The prior [section classification](Incidence.md) gives the exhaustion argument in prose. The finite calculation independently counts all choices at rank six.

For each of 63 visible axes at d = 6, the [census](TrNative/census.json) gives 256 permutations over the visible turn preserving incidence, 128 involutions among them, and exactly two that fix all silent points. Each local lift swaps 32 pairs. Across all axes, 128 families satisfy the positive equations, of which 64 have spanning axes. The distinction between the permutation count and family count is essential. The first lets the two isolated points exchange. The second chooses local turns coherently for all axes.

### Verification and reproduction

Lean 4.36.0 ran with one thread and warnings fatal. [53 theorem checks and the imported bridge](TrData/axioms.log) passed with only propext, Classical.choice and Quot.sound. [Kernel replay](TrData/replay.log) passed. No Lake builds. The protected checks and previous incidence manifest passed. The main native audit records 23 prior responses and 14 new ones. The sum test adds two further requests. Native engines verify concrete supplied tables and operators. Python performs the enumeration and binary elimination. The general proofs are independent Lean derivations.

Run from this directory with the prior Incidence.olean available.

```sh
bash TrVerify.sh
source env.sh
python3 -B TrNative.py --saved
python3 -B TrSum.py
node TrData/viz.cjs
shasum -a 256 -c Transport.sha256
```

Omit --saved to replay the main audit live. The model uses integer masks with low six bits in X,Z pairs and r = 64. Plot coordinates encode three coordinate pairs and offset radical mates. Neither metric distance nor colour is supplied to the proofs. Node checks covered all axes, inputs, triangles and five modes. The exported vector plates were inspected as raster previews. Browser controls were not separately exercised in a live browser.

## 4. Next foundational reduction

The canonical exchanges reconstruct V as an elementary abelian group. They do not orient a single radical pair. A sharper next question is whether the same relational construction works before assuming exactly two elements per comparison class. The exchange rule uses uniqueness of the other endpoint. With more than two endpoints the rule requires a new argument, and with a single endpoint the exchange is trivial. This identifies the exact dependency to test next.
