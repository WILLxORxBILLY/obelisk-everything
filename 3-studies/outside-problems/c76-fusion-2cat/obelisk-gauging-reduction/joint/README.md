# Joint boundary measurements with unknown transport

[Open the interactive explorer](explorer.html) · [Lean theorem file](Joint.lean) · [Axiom log](lean.txt) · [Exact calculations](verify.txt)

**The optimal worst-case strategy can learn the action first.** For each allowed action F let d(F) count the independent closed signs including mixed products. For a decision tree T using only boundary line tests let ℓ(T,F) count the answers required on that action. Then the exact cost is

```text
J = min over identifying line trees T of max over F of [ℓ(T,F) + d(F)].
```

A tree optimized purely for finding F can be suboptimal. The optimal tree balances the cost already spent against the number of signs still needed at each leaf. The proof allows adaptive interleaving of sign and line tests. Under the model below interleaving cannot lower this bound.

![Worst-case costs across four finite experiments](costs.png)

## Inputs, target and price of an observation

We keep a finite group H of labeled invertible boundary objects with known multiplication and a finite abelian group B of labeled electric lines with known fusion. We supply a list of involutions gᵢ generating H for comparison to separate runs. It can be redundant. The right action F of H on B is **unknown**. We take every action compatible with the two tables in the examples. The formal theorem allows an arbitrary nonempty set of admissible actions. Relations such as F(gh)=F(h)∘F(g) come from composing transports. No ambient group multiplication is read.

* One line test asks whether moving c across the boundary object g produces line v. It returns one bit. Products g are allowed. The table of all such answers determines F, as proved by Joint.Transport.observed.
* One coherence test reads the sign of a closed contraction of product comparisons. It must be binary for every coherence class at that action. We count one sign even if the contraction has many cells. A charge or comparison unavailable at the actual action is not a free diagnostic. If an experimental device returns a complete permutation, an arbitrary complex number, or validity information, its cost model differs.
* The main target is the marked action and the full record accessible to these **closed signs**. We allow all additive, associative comparison phases modulo coherent changes of slide bases, independently at each action. In the four binary examples this identifies the full comparison class. In general it does so exactly under the exponent test below. The theorem concerns the electric transport model. It does not classify all other data of a fusion 2-category or derive the group tables from unlabeled observations.

This keeps the same record-and-decoder convention as the [single-transport result](../general/README.md). Reversibility alone does not supply a product law. The closed-route examples about deriving products from reversible dynamics and recovering a square trace without calibration do not provide this input. We measure line transport and retain the boundary product table explicitly.

## Which mixed products give signs?

Use an additive symbol [g,h;c] for comparing the two successive slides of charge c with the slide along gh. The symbols add in c. Let C₂ be the direct sum of copies of B indexed by H², and C₁ the analogous group on H. These are chain indices, unrelated to the cyclic group denoted C₂ in example names. Write [g;c] for an entry of C₁. For a realized action use

```text
∂[g,h;c] = [g;c] + [h;F(g)c] − [gh;c].
R(g,h,k;c) = [g,h;c] + [gh,k;c] − [g,hk;c] − [h,k;F(g)c].
L(F) = ker ∂ / ⟨R⟩.                      W(F) = L(F)[2].
d(F) = dim over F₂ of W(F).
```

Here L[2] means the subgroup killed by doubling. The underlying diagram is a comparison between (gh)k and g(hk), evaluated on c. We keep identity cells, so no unit-normalization assumption is hidden in the formulas.

A phase table is an additive character on C₂ with values in rational turns modulo one. Associativity kills R. Rephasing the slides by a character a of C₁ adds a∘∂ to the table. Arbitrary intermediate basis phases cancel along each path and the same endpoint changes cancel in their ratio. The finite character values are rational turns. This is the multiplicative electric-line model with coherent basis changes. It makes no claim that independent alterations of the structural tensor maps are gauge changes.

**Exactness.** Lean verifies ∂R=0 and that the comparison classes are precisely the characters of L. Restrict a table to cycles. Two restrictions agree iff the difference factors through ∂, since a character on its image extends to C₁. Every character of L also extends from cycles to C₂. The extensions use divisibility of Q/Z. Consequently a cell combination yields a universal sign exactly if its class lies in W. Every binary functional on W is realized, again by extension. A basis gives the decoder by linearity and every shorter fixed list misses a direction. The unknown-action proof below also covers adaptive measurements.

**Full phase target.** All signs determine the entire class iff 2L=0. When x+x is nonzero, choose a character u nonzero on 2x. Then 0 and 2u agree on all signs and disagree on x. No number of the stipulated binary comparisons can separate them. This obstruction is kernel-checked in Joint.separate, Joint.invisible and Joint.Transport.full_iff. If any admissible action fails this test, the full phase target is impossible for that family with this menu.

## Exactly when do mixed products save readings?

First condition on a measured action. Each individual involution has the preceding study's space Vᵢ = ker(1+Fᵢ)/im(Fᵢ−1). Its dimension dᵢ is the exact one-transport cost after learning Fᵢ. The square map sends c to [gᵢ,gᵢ;c]+[1,1;c]. The unit correction closes the chain. Changing c by (Fᵢ−1)b changes it by a sum of associativity relations. These maps combine into a linear map j from the direct sum of the Vᵢ into W.

| Quantity | Dimension | Operational meaning |
|---|---|---|
| s | sum of dᵢ | Standalone sign budgets |
| r | rank of j | Distinct information in all the chosen squares |
| o | dimension of ker j = s−r | Independent relations eliminating local readings |
| m | dimension of W/image j = d−r | Further signs invisible to the chosen squares |

**d = s − o + m.** The joint sign budget is strictly smaller exactly when o>m. Read a basis of the square image, then extend it to a basis of W. The second part can involve mixed products or squares of additional objects. A direction is called mixed here relative to the listed single transports. If only the restricted tuple of square classes is the target, the fixed-action cost is r. The simultaneous square record misses 2ᵐ possibilities per fibre of sign classes. The dimension formula is proved by Joint.Transport.accounting and beats. It uses the maps induced by the actual bar comparisons, including decorations that become dependent or trivial on extending to the joint group.

**Unknown action.** For an independent experiment i let Cᵢ be its minimum for learning its own action and its standalone sign class. It can be computed by the same tree rule with just that involution. Put S=Σ Cᵢ. The joint experiment beats the sum exactly if some identifying line tree satisfies

```text
for every admissible F,     ℓ(T,F) + d(F) < S.
```

Equivalently each leaf must have enough savings from shared calibration and local relations to pay for its extra mixed signs. The strict comparison is against genuinely separate runs with no sharing. These are not in general alternative decoders for the same target. They can fail to determine the mixed information at any cost. To compare with just the worst conditional sum of signs, use that number in place of S. To require a saving against every action's own conditional sum, the stronger test is ℓ(T,F)+m(F)<o(F) on every leaf.

**Why calibration first is optimal.** The upper bound learns F and then reads a basis. For the converse give a hypothetical interleaved protocol even more freedom. Each query can test a different linear functional at every still possible action. Follow its zero responses to the sign questions. Every action has a zero state, so these responses eliminate no action. Keep every line-test branch. On any surviving action, the prior zero responses leave the kernel of a linear map. The prior readings together with any final menu must be injective, hence they need at least d(F) coordinates. Deleting the zero sign steps gives an identifying tree with the asserted leaf bounds. The Lean proof tracks a linear map into the space of past answers, with no independence assumption on them. The relaxation is used for the lower bound only. The attaining protocol needs just the measured action and its applicable closed signs.

The finite minimization is explicit. At a singleton action return d. At any other live set take one plus the minimum, over nonconstant line questions, of the maximum of the two child costs. Distinct marked actions have a separating line question. This recursion terminates on finite action sets. It is implemented by memoized search in [verify.py](verify.py). Even if full transport permutations are available without cost, replacing d by a sum of local dimensions can give a wrong result. With free calibration the worst case is max d.

## Four experiments

Every row uses all compatible actions, with no externally supplied permutation. B of size four is the Klein four group. B of size two is cyclic. The second column names the chosen local objects.

| H and B | Standalone objects | Actions | Learn action alone | Action + square image | Action + all signs | Sum of independent minima |
|---|---|---:|---:|---:|---:|---:|
| S₃, four lines | three reflections | 10 | 4 | 4 | **4** | 12 |
| Klein four, four lines | two generators | 10 | 4 | 7 | **9** | 8 |
| S₃ × C₂, two lines | three reflections and central t | 1 | 0 | 2 | **3** | 4 |
| Klein four, two lines | two generators | 1 | 0 | 2 | **3** | 2 |

Each numeric column is independently optimized. Do not add worst cases from different columns. For S₃ with four lines the trivial action costs two signs, and all other actions cost zero. Ten possible actions already require four binary readings in the worst case. The optimal tree places the trivial action at depth two. For the Klein four with four lines the trivial action has four square directions and two more mixed directions. It requires at least three tests to isolate it. Each test agreeing with the trivial action can exclude at most four of the nine nontrivial actions. More precisely their excluded sets are 2×2 rectangles in a 3×3 grid of nonzero linear functionals and transvections, so two tests cannot cover the grid. The tree attains depth three on that branch. These figures are exact finite replays. The Lean theorem is parametric and does not embed these numerical tables as axioms.

![A mixed product distinguishes every colliding pair](witness.png)

**Explicit witness.** For S₃ × C₂ with two lines write p for permutation parity and t for the extra coordinate. The three sign coefficients x,y,z define the comparison exponent

```text
q(g,h) = x p(g)p(h) + y t(g)t(h) + z p(g)t(h)   over F₂.
```

The four squares read (x,x,x,y). Compare r then t against t then r, where r is any listed reflection. The charge is the nonzero line. These products have equal endpoints and their ratio reads z. Thus states 000 and 001 collide on every listed square and separate on the mixed comparison. Two redundant square coordinates buy one mixed coordinate and save one reading. The verifier checks all eight tables on all triples. For the two-generator scalar Klein four example the same cross term costs one extra reading with no local redundancy.

**A limit beyond the binary examples.** Let H be the dihedral group of order eight, generated by two reflections. Write g=(i,e)=rⁱsᵉ with i in 0,…,3. Let B=C₄ with reflection inversion. The quarter-turn coefficient of the return on charge 1 is
`q(g,h)=floor((i+(−1)ᵉ j)/4)` for h=(j,f). The verifier checks the twisted cocycle identity on all 512 triples. Every reflection square is zero. On the rotation cycle Σᵢ [rⁱ,r;1] the boundary is four copies of [r;1], hence zero. The evaluation of q is one quarter-turn. The classes 0 and 2q coincide on **every** sign and have rotation phases +1 and −1. This does not make that rotation observable a universal sign, since q itself gives i. The explorer shows the four possible phases.

## Reproduce and audit

Run `bash replay.sh` in this directory. It verifies prior study hashes, uses the shared cache one file at a time, checks engine receipts against saved digests, reruns the exact finite calculations and regenerates the offline explorer. No Lake command is used.

* [Joint.lean](Joint.lean) contains the preceding general proof verbatim up to its old axiom log, then the new development. The main entry points are Joint.Transport.unknown_minimum and beats_individual. Unknown.postpone and Unknown.profile prove the decision-tree identity. Joint.Transport.descent, realizes and classify prove the cochain reduction. Joint.minimum and Joint.Transport.joint_minimum prove the fixed-action minimum. Joint.Transport.includeSquare, combine, accounting and beats handle local redundancy. Joint.Transport.observed checks that the line tests identify the transport action. [Probe.lean](Probe.lean) repeats the guarded continuation control. See [lean.txt](lean.txt) and [probe.txt](probe.txt).
* [verify.py](verify.py) enumerates generator assignments, propagates them by words and checks every product and every charge. It computes cycles and relations by independent binary elimination. This use of binary chains relies on B being elementary abelian in the four examples. The Lean construction permits arbitrary finite abelian B. [data.json](data.json) stores the actions, optimal trees, ranks, basis cycles and witness. A cell [g,h,c] uses integer object IDs and XOR charge codes. g=0 is the identity. A square certificate stores [g,c,mask] with the bit mask of its echelon expression or dependency among the listed square inputs. In [verify.txt](verify.txt), the diagnostic called separate gives the tree cost with a terminal sum of local sign budgets after shared calibration. The independent minima are printed on their own lines.
* [Native results 0](checked0.json), [5](checked5.json) and [10](checked10.json) check the minimum extra readings on the 13 nontrivial sign spaces after the independent square coordinates are retained. The local [recovery control](recovery.json) checks the scalar Klein four collision. The native engine checks the supplied partitions. It does not certify the preceding cohomology computation or optimize the unknown-action trees.
* [explorer.html](explorer.html) works offline. Choose a hidden action, follow its optimal questions and delete signs from the basis. [test_ui.js](test_ui.js) tests the page logic on all 22 action branches, every individual basis deletion and the four rotation phases with a simulated DOM. [chart.py](chart.py) renders both PNGs on macOS using Core Graphics. [SHA256SUMS](SHA256SUMS) covers the local artifacts.

## 1. What the record forced

The unknown marked action and all closed sign comparisons have an exact worst-case minimum. An optimal strategy can learn the action first. With action known, local redundancies save readings precisely to the extent that they exceed the extra mixed directions.

## 2. What it did NOT force

All individual squares can miss a mixed phase. All closed signs can miss a nontrivial doubled class. The group law of boundary objects, electric fusion, available binary equality tests, unit price per closed sign, and the full family of compatible phases are supplied. The zero-branch proof need not hold for a restricted list that excludes the zero phase at some actions.

## 3. Exact minimum repair

Use an identifying line tree weighted by the remaining sign dimension. At each leaf read a basis of the independent square directions and extend it by representatives of the missing quotient. The resulting binary vector decodes every future closed sign by linearity. For full comparison-class recovery require 2L=0 at every leaf. Otherwise the sign-only menu has no sufficient repair for that target.

## 4. Next foundational reduction

Remove the supplied multiplication table on boundary objects. Distinct objects may act identically on all lines. A new observation would need to identify product relations inside that kernel before the mixed comparisons can be interpreted.
