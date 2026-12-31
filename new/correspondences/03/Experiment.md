# Controlled operator experiment

[Actual executable](experiment.py) · [CPU output](cpu.txt) · [Exact controls](tests.txt) · [Source pins](can.tsv)

## Task and cost contract

Six channels, one spatial site, independent inputs $u=e_0$ and $v=t(s_0,\ldots,s_5)$ with $s_i\in\{-1,1\}$, $t>0$. Uniform census of 64 sign vectors at each of $t=1,1/8,8$. Keep the interaction output only. No input bypass or later access to v. Absolute context. The current duties are sign of the ordinary dot and sign of $w_{01}$. Command R rotates arms $1,2,3,4,5$ to read the next one, preserving the scalar. The sign of $w_{03}$ becomes observable after two calls. The entire future including undo has 64 classes because five stops recover every arm plus the fixed scalar. Six bits are necessary and sufficient for that duty at each scale. If the scale is hidden across trials it need not be retained for sign-only duties.

Each operator uses two dense 6×6 bias-free input maps followed by 12 raw features and a dense 12→6 affine contraction. **150 parameter slots, 144 dense MACs, 6 output bias additions, 18 elementwise products, 6 wedge subtractions and 6 SiLUs per token**. This counts the literal eager expressions, including recomputing the shared rolling product in model.py. All four run the dense maps, even for identity weights. The compiler selected five wedges offline. One extra edge (1,2) completes the matched six-edge shape. It is dispensable on this task. No timing equivalence is assumed for rolls versus indexed gathers or GPU fusion. These are installed deterministic weights, with zero training steps. Parameter slots do not measure nonzero coefficients, search cost, or the shortest possible implementation. In particular a bypass of v could solve the sign task directly.

* **Roll** calls the unedited model.py CliffordInteraction_PyTorch in full absolute mode with shift 1. This is a supported six-channel configuration, not a pretrained Nano checkpoint. Identity inputs. Its only nonzero wedge coordinates are $v_5,-v_1$ and its only potentially nonzero inner coordinate is $f(v_5)$. The contraction routes the two identified signs to their correct positions.
* **Group** implements the second paper on two contiguous triples in its 01,12,20 order. Identity inputs. The nontrivial entries are $v_1,-v_2,f(v_0)$. No upstream grouped execution is claimed.
* **Panel** uses the future closure in panel.py, followed by exact rank search with the scalar granted by the dedicated diagonal. On the anchor input this selects the five edges incident to zero. Six diagonal SiLU channels and the six specified wedges feed the same-size output. The contraction reads $f(v_0)$ and the five wedges. This is an application of the paper's proposed decoupling of the two sampling topologies. Acquisition here is compiled from the duty.
* **Repeat** calls the same unmodified rolling operator with its input state projection set to $\mathbf1 e_0^t$ and context projection identity. Each directed product now carries one sign $\operatorname{sgn}f(v_{i-1})$. The head unrolls them. This rank-one input map sacrifices generality to match the anchor promise. It is an allowed learned parameter setting found by construction.

### Results

Each score is the **number correct out of 64**. Rounding, initialization luck and train/test leakage play no role in the analytical counts. CPU float64 gave identical counts at all three scales.

| Panel | Raw records | Scalar | Current orientation | Hidden arm 3 | All five arms | Whole future | R descends |
|---|---:|---:|---:|---:|---:|---:|---|
| Roll | 4 | 32 | 64 | 32 | 8 | 4 | no |
| Group | 8 | 64 | 64 | 32 | 8 | 8 | no |
| Panel | 64 | 64 | 64 | 64 | 64 | 64 | yes |
| Repeat | 64 | 64 | 64 | 64 | 64 | 64 | yes |

**Optimality for the fixed feature maps.** Every missing sign is independent and uniform conditional on the visible ones. Any decoder demanding h of those missing signs succeeds on at most $2^{-h}$ of the cases. The installed output predicts plus at zero, attaining the upper bound simultaneously. The script independently maximizes over each raw fibre before comparing with the installed predictions. With a full sign record the inverse rotates in the opposite direction. For roll and group the same current record has two distinct possible next records. The exact state check finds respectively 8 and 16 record-transition pairs. Supplying a clock alone cannot repair that failure.

There is a rigorous advantage over the **fixed original sampling with identity inputs** for this workload. Repeat ties the selected panel. The latter also serves the full real star for arbitrary pairs through its five wedge outputs. Repeat cannot do that. Put $u=e_1,v=e_0$ or $u=e_1,v=-e_0$. Repeat's state stream vanishes in both cases and the required wedge changes sign. Panel's scalar **sign** guarantee is restricted to the anchor task. For a general pair even all activated diagonal values may fail to disclose the true scalar. No CIFAR performance, trainability or general model ranking follows.

### Additional controls

The CPU script compares two actual CAN shifts with independent indices in all six mode/context combinations, forward and backward. It checks the grouped reconstruction by numerical differentiation in all 18 configurations. The three-block CAN evaluation confirms the channel-offset invariance and final erasure predicted in Acquisition §5. The test begins after the stem. [Signed.obl](Signed.obl) separately checks the signed minor on all 16 binary pairs and issues covers tests on the three finite information sets. Those tables are derived analytically from the specified feature maps. The native runtime does not execute PyTorch. The exact Python controls check graphs and reconstruction identities separately.

## Adaptive module and machine-readable certificate

[adaptive.py](adaptive.py) takes batches with channels last. It chooses a largest-magnitude pivot at each spatial site, captures one wedge row and allows reconstruction without passing v to the decoder. It computes a padded zero entry at the pivot, thus n determinant lanes for n−1 informative comparisons. The 45-site float64 control uses widths 3, 6 and 32, including zero and one-hot anchors. It matches every dense wedge and the dense squared-energy gradients with respect to both operands. For u zero the code returns zero energy and zero residual by convention. No information about v is recovered there. This test checks correctness independently of the equal-budget census. It does not claim a runtime win.

[certificate.json](certificate.json) is emitted by panel.certify through checks.py. It includes raw rows, a state basis, the decoder, the two current readouts and both reduced command matrices. The supplied exact scalar is the first free row in this algebraic certificate. In the finite neural circuit its sign is obtained by a charged diagonal activation. The reduced matrices commute with sign readout here because they are permutations. The certificate also includes a separating context if the 03 edge is removed. In that example the context and its negative are tied on every remaining offered row and separated after two calls. These are exact rational statements, independent of Python tensor tolerances.
