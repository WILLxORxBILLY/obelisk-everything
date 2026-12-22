## What even the amount of shared information forgets

There is a stronger statement behind this example. Here is my synthesis of the notebook’s adoption product, the sign calculation, the one-bit question and the game. It holds on a whole family. Keep both labels fixed throughout.

Suppose a nonnegative two-by-two table has the same positive total M on each row and column. Subtraction forces its rows to be (a,b) and (b,a), where a+b=M. Use it once as a payoff table G and once, after dividing by 2M, as a joint probability law for two binary labels. The second use is a chosen interpretation. It is distinct from the population’s time-dependent mix s.

The joint law has fair marginals. Its disagreement probability is q=b/M, so its signed correlation is c=1−2q. Multiplication and subtraction now give

> det G = M²c, &nbsp; κ = 2Mc, &nbsp; dD(½ ∥ s)/dt = 2Mc(s−½)².

The last identity uses the given replicator law and an interior population. At fixed M and s away from balance, the direction of the change is exactly the orientation of the association. The determinant here belongs to the payoff table. Equating it with the cone’s determinant would require another map.

Both conditional distributions in the normalized law have the same entropy H₂(q). Mutual information in bits is therefore 1−H₂(q). Exchange a and b. The information is unchanged because H₂(q)=H₂(1−q). The direction of the game reverses. Conversely H₂ strictly increases on [0,½], so given the information we can recover the magnitude |c|. For c ≠ 0, one further bit identifying which association is stronger is necessary and sufficient for the signed rate given M and s. At c=0, or at s=½ when only the rate is requested, that bit is unnecessary. A label must have a shared interpretation for agreement to mean anything here.

For the photographed inquiry’s later example, q is ¼ or ¾ and both information values are about **0.18872 bits**. The missing orientation is one binary choice between models, a different quantity from information between the two labels within either model.

Now impose the notebook’s simple receptivity-times-sentiment product on this equal-margin family. An outer product has zero determinant. Thus c=0, every entry is M/2 and the rate vanishes. The two ingredients can matter for matching in a broader family, yet **neither signed example here can be produced by a single product of recipient and expression factors**. Each needs an association that survives controlling the totals.

This pins down part of R163. With the association oriented and the dynamics supplied, the sign is forced. Neither an entropy value nor the intensity of activity supplies the orientation, and this calculation gives no reason for a first encounter to occur. The [native test](case/orientation.obl) returns both alternatives, 6 and 9, before the reading. The [real calculation](case/Orientation.lean) checks the equal-margin reduction, determinant, flow and product obstruction. The mutual-information argument above is a written deduction.
