# C76 with hidden line labels

The [closed-boundary calculation](../c76-fusion-2cat/obelisk-gauging-reduction/closed-boundary/README.md) asks what remains without selecting an exchange line or sweeping over all simples. Here is one exact statistical answer. It changes the preparation, so it preserves the earlier impossibility for a single arbitrary hidden input.

**Observation.** Supply the two-site block and the projector closure of the square of one simple line. Read its binary vacuum-return trace. Supply independent fresh draws of a hidden line with replacement from a fixed distribution. The source law is unknown and can be anywhere within total variation $\delta$ of uniform over the simples in the block. All that is observed is the bit. There are no line labels, correlations across trials, or error in evaluating a single bit. This assumes access to the categorical trace. It does not construct a local gate implementing it.

**Collision.** A single arbitrary hidden line can return either outcome under either twist. Holding one line fixed during repetitions defeats a uniform worst-case guarantee. In particular the same identity line can be repeated forever. Even with fresh uniform sampling every finite bit string remains possible on either side. No finite sample gives zero error.

**What changes under resampling.** The [replayed tables](replay/gauge/closed/verify.txt) have 6/8 and 12/16 returns at zero twist, 2/8 and 4/16 at C76. The observed probability at uniform is therefore $3/4$ or $1/4$. Total variation moves that probability by at most $\delta$. Every displacement toward the other hypothesis up to 1/4 is attained by moving that much probability between the return and nonreturn sets, uniformly inside each. This works separately in either block.

**Sharp threshold.** Below $1/4$ the two sets of possible laws are disjoint. At or above $1/4$ choose a law putting half of its mass uniformly on each outcome class in each model. Both give independent fair coins forever. Each law is exactly $1/4$ from uniform. This is a composite-hypothesis lower bound allowing an unknown nuisance law under either hypothesis. A reference experiment constraining that law jointly could change the conclusion.

**Exact minimum samples.** Write $p=3/4-\delta>1/2$. For a fixed budget m, choose zero twist by majority of returns, with fair random tie breaking. Its worst-case error is
$$
 R_m=\Pr\{\mathrm{Bin}(m,p)<m/2\}+\tfrac12\Pr\{\mathrm{Bin}(m,p)=m/2\}.
$$
Indeed the error is monotone toward the closest pair by coupling draws to the same uniform variates. For that pair, $p$ versus $1-p$, equal prior likelihood comparison gives exactly majority. The two errors coincide, so their Bayes average lower-bounds every worst-case error and the rule attains it. This also covers adaptive stopping with hard cap m since the complete m samples can simulate early stopping. Ignoring an extra draw proves monotonicity of the optimal risk.

| TV radius | Minimum for error ≤ 5% | Minimum for error ≤ 1% |
|---:|---:|---:|
| 0 | 9 | 19 |
| 1/16 | 19 | 37 |
| 1/8 | 43 | 85 |
| 3/16 | 173 | 345 |
| ≥ 1/4 | impossible | impossible |

[Exact rational checker](hidden.py) tests the actual saved projector rows, the coincident-law witness, and both adjacent budget values at every threshold. [Output](hidden.log). These are numbers of complete categorical observations. The cost of preparing an independent line and measuring the projector still needs a physical model.

**Statistical distance.** In the Bernoulli family, integrate $du/\sqrt{u(1-u)}$ from $1-p$ to $p$. The worst separated pair below threshold has Fisher distance $2\arcsin(1/2-2\delta)$. At uniform it is $\pi/3$ and at the threshold it vanishes. This example makes a geometric prediction from a declared sensor and preparation law.

