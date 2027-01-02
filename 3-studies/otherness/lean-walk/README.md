# What must survive the comparison?

[Open the searchable audit](index.html) · [Read the final Lean theorem](control/Criterion.lean#L69) · [See the kernel output](control/Criterion.log) · [Inspect all 13 removable negatives](data/removed-negative.csv)

**The pairing has to survive long enough to make the comparison. The names can then disappear.** Once the two readings are paired, there is a sharper result. For the experiment below the two unit directions can differ, but their dot product must have one fixed, nonzero value. The direction of either individual reading can change.

## What “one name” means

Imagine four cards called u, v, w and z. Each card has two numbers. The first row uses u, v, w. The second uses u, v, z. Pick one of the four cards uniformly. Count a card as inside exactly when its numbers are $(b,a)$, with $0<a<b\le1$. These numbers are the pair coordinates $x=1-h$ and $y=r$. This test agrees with [the native strict-interior predicate](control/Fan.lean#L34).

| Legal assignment | u | v | w | z | Fraction inside |
|---|---|---|---|---|---|
| First | $(b,b)$ | $(a,a)$ | $(a,b)$ | $(a,b)$ | 0 |
| Second | $(b,a)$ | $(a,b)$ | $(a,b)$ | $(a,b)$ | ¼ |

Both have first entries $a,a,b$ and second entries $a,b,b$ in **each** row. Even the global lists, taken once per distinct name, agree. They are $a,a,a,b$ and $a,b,b,b$. [Lean checks the collision and rules out every decoder of those separate lists](control/Erasure.lean#L17). The evidence rules out a specified erasure. It does not require keeping permanent names or storing every pair. Computing the relevant joint count before erasure would suffice too.

There is a second counting trap. On the same rows, $(I,C,C,C)$ and $(C,C,I,I)$ have two interior occurrences each, but one and two distinct interior names respectively. Picking a random position in a random row returns ⅓ for both. [Exact enumeration](control/check.log) verifies all nine legal assignments. Here $C=(a,b)$ and $I=(b,a)$.

The chosen target is $f=\sum_s w_s K_s/N$, the **mean fraction of distinct names inside**. Each component is a legal assignment on the same finite nonempty network. The weights are arbitrary nonnegative reals summing to one. A point reused on two rows has the same assigned pair in that component. Networks can vary across experiments. Legal means the two endpoint records hold. Requiring all points already to be cells would force zero interiors. [Population.Law and its target](control/Population.lean#L13) specify this precisely. The formal result covers all finite mixtures. For a fixed assignment it gives $K/N$. One mixture mean does not identify the individual components or the minimum possible $K$.

## Exactly what Lean proved

The [device](../disagreement-bridge/Device.lean#L7) picks one of three charges and one of three comparisons, cross, first with itself, or second with itself. Two signs come from the specified product law. The device may turn those signs into one bit by any randomized rule for that setting. Its only retained statistic is the exact probability of a one. The plan and processing stay fixed across the allowed inputs. Joint quantum measurements and other query protocols are outside this class.

Let $S$ be the nonempty set of allowed ordered pairs of unit directions $(u,v)$. Any allowed pair can occur at any name in any component. Require that cycling the axes of both vectors together keeps the pair in $S$. This assumption concerns the allowed states. It does not impose a uniform sampling plan.

[Anon.Population.criterion](control/Criterion.lean#L69) proves

$$
\exists\,\text{one device recovering } f \text{ on every allowed finite mixture}
\quad\Longleftrightarrow\quad
\exists t\ne0\quad\forall(u,v)\in S,\quad u\cdot v=t .
$$

The device can be chosen for the specified family $S$. To set the probabilities operationally we need its calibration $t$. The theorem gives no procedure to infer $t$ from the retained bit. It concerns a common dot product between **unit directions**, independent of the radii $x,y$.

**Why necessity is so rigid.** Recovery on real mixtures forces equal readouts for equal target values whenever a different target is attainable. This follows by [interpolating three readings](../disagreement-bridge/Mix.lean#L28). The two assignments above supply the different target. Subtract their output probabilities. All terms that involve only one column cancel. For arbitrary sign processing the surviving difference is precisely

$$
p_{\rm first}-p_{\rm second}
=\frac{(b-a)^2}{8}\sum_{j=1}^3 c_j u_jv_j ,
$$

where $c_j$ is the cross sampling mass times the signed [channel coefficient](../disagreement-bridge/Bound.lean#L20). This weighted sum has to be constant and nonzero. Cycle the three axes twice and add all three equations. The answer is $(\sum_j c_j)(u\cdot v)$ times the same prefactor. This proves the claim. [Rectangle identity and necessity](control/Invariant.lean#L33) · [Embedding into fully legal mixtures](control/Criterion.lean#L22).

**How to achieve it.** Put $d=|t|$. Pick a charge uniformly. For the three types of comparison use [these total probabilities](control/TunedDevice.lean#L25).

| Comparison | Probability | Retain one when |
|---|---:|---|
| Cross | $1/(1+d)$ | The answers differ for $t>0$, agree for $t<0$ |
| First with first | $db/((1+d)(a+b))$ | The answers agree |
| Second with second | $da/((1+d)(a+b))$ | The answers agree |

[The device calculation](control/TunedDevice.lean#L62) and [averaging](control/Population.lean#L47) give

$$
p=\frac12+\frac{d(b-a)^2}{6(1+d)}f .
$$

For the original aligned experiment $t=1$, $a=1/2$, $b=3/4$. The total weights are $1/2,3/10,1/5$ and $f=192(p-1/2)$. The example reads $1/2$ versus $385/768$. [Population.iff_design and optimal](control/Population.lean#L136) prove uniqueness for the original agreement/disagreement rule and the sharp gain bound for arbitrary sign processing in the aligned model. No uniqueness claim for arbitrary channels is needed.

### What changes when an assumption is removed

* **Allow a preferred axis.** The symmetry hypothesis matters. For example take $u=(3/5,4/5,0)$ and $v=(3/5,\pm4/5,0)$. Their dot products are 1 and $-7/25$. If those are the only allowed pairs, measure just the first axis. Each bias is the corresponding radius times $3/5$. All quadratic terms get multiplied by $9/25$, so the aligned type weights still work with gain $(9/25)(b-a)^2/4$. This is a direct calculation outside the cyclic hypothesis. Without that hypothesis the weighted sum above remains necessary.
* **Allow the two readings to use perpendicular coordinate axes.** [Lean proves failure](control/Alignment.lean#L25) for every sign channel with $u=e_1$, $v=e_2$. Even the pair is still present in this example. Two different allowed dot products also defeat one common device under the cyclic hypothesis.
* **Restrict the networks.** On a known network whose exact covers all have equal size, the cross comparison alone can double the aligned gain. [Criterion, proof and controls](control/README.md) include all 121 prism and 36 Petersen assignments. This simplification fails for the requested class of all legal mixtures.
* **Restrict mixtures.** For deterministic assignments alone, exact irrational encodings can distinguish rational coefficients. [The example](control/README.md#sharp-bounds-when-mixtures-are-allowed) explains why arbitrary real mixing is doing work.
* **Keep order but change the numerical scale.** Squaring the depths keeps the interior fraction and changes the aligned gain from $1/192$ to $25/3072$. [Adjacent checks](control/adjacent.md) also cover reversible versus erasing maps, global charges on real ports, the order of pooling and determinants, phase and entropy.

## The five explicit negative premises

[All five tests in Lean](code/Five.lean) · [Results](data/five.log) · [Original statements and verdicts](data/fraction-negatives.csv)

| Input to the helper theorem | What happens when it is deleted |
|---|---|
| $t\ne0$ in device_gain | **Removable.** At zero a fair coin implements the stated formula with zero gain. |
| $t\ne0$ in exists_device | **Essential.** The theorem requires nonzero gain. Perpendicular coordinate axes make the rectangle difference zero. |
| $v\ne0$ in of_affine | **Essential.** A constant readout gives the same answer on the two different legal fractions. |
| $v\ne0$ in recover_affine | **Essential.** A zero slope collapses even the two real targets zero and one. |
| $g(x)\ne g(z)$ in flat | **Essential.** A constant target is recoverable from a varying readout, so equal targets alone cannot force equal readings. |

These are helper hypotheses. In the final criterion, nonzero alignment is **derived** in the forward implication. In the reverse implication the construction uses that alignment to provide an actual decoder. The geometric inputs, measurement settings and legal mixtures are in the definitions and positive hypotheses. A search for negation alone would miss them.

## What the experiment still assumes

1. **A source for the pair.** The Obelisk swap preserves its meridian label. [Any direction assignment depending only on that label](control/Erasure.lean#L41) gives $t=1$. The map to physical preparations and the ability to compare a point with its own swap before erasure are extra inputs. A source giving only the separate lists above cannot do it.
2. **Which otherness.** [Abstract otherness](../otherness/Otherness.lean#L14) uses symmetry, irreflexivity and cotransitivity to make “not other” an equivalence. [Charge otherness](../forcing/ChargeRefinements.lean#L14) tests inequality of two **nonzero** charges. The neutral element is exceptional. The signed extension is a further choice. [The v6 theorem selecting Q₈](../../obelisk-v6/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean#L787) uses a refinement and NoPreferred. A fair sampling plan alone does not supply those assumptions.
3. **The probability law.** [Pooled.other](../minimum-recovery/otherness/Pooled.lean#L12) multiplies conditional sign probabilities for independent preparations. The same fair self-comparison recovers $r^2=3-6q$ and the six predicates at a supplied height. [Unequal weighting produces a collision](../minimum-recovery/otherness/Pooled.lean#L100) on the full ball, even [at a single nontrivial height](../disagreement-bridge/Height.lean#L10). A single cross rate gives the dot product. [Distance needs the self terms and handedness can be lost](../disagreement-bridge/Relative.lean#L38). The [affine effect argument](../minimum-recovery/from-otherness/Born.lean#L9) assumes a unit ball, validity on it and attainable extrema.
4. **Exact probability.** Every finite bit string has positive probability in both example cases under independent repetitions of the chosen device. An exact finite-sample decision is therefore impossible in this example. The [histogram calculation](../disagreement-bridge/Tail.lean#L61) starts with exact inputs. Neither an efficient physical estimator nor a search over assignments follows.
5. **What P = NP could change.** The [conditional search argument](../obelisk-native/README.md#what-follows-from-p--np) concerns finding minimum overlap from the full constraints. A witness is a pair of exact covers. A polynomial decision procedure could test thresholds and recover a minimizer by fixing bits. The graph assembly and complexity argument are written proofs. No complexity assumption can make a decoder give two answers to identical lists. Neither P = NP nor the generic Cohen sequence is a premise of the fraction criterion. The [general recovery test](../../obelisk-v6/core/Obelisk/Recovery.lean#L7) only asks whether equal retained data force equal targets.

[Audit methods, counts and reproducibility](METHODS.md) · [All sources](data/paths.csv) · [External assumptions](data/external.csv) · [Dependency paths](data/reach.csv)
