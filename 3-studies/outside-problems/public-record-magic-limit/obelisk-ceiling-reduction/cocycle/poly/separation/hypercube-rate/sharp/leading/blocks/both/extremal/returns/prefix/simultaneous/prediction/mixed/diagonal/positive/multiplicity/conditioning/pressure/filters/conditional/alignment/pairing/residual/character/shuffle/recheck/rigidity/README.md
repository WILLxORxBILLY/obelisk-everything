# Physical states separate from two Gram optima

This continues [the earlier uniform ceiling](../README.md) and resolves its [finite versus uniform strictness question](../Barrier.md) for the flat objective. The unrestricted squared limit conjecture remains open.

[Flat proof](Proof.md) · [Entropy proof](Frustration.md) · [Lean](Probe.lean) · [Obelisk model](Orbit.obl) · [Checked Core receipt](native/orbit-replay.out.json) · [Verification](verification.txt)

## 1. What the record forced

For odd cube dimension $r$ write $S$ for the incidence block with entries $\pm1/\sqrt r$ on edges and $L=\|S\|$. Write $\beta$ for the signed Pauli expectation divided by $2^{r-1}\sqrt r$ and $m=\mathbb E|\sum_{i=1}^r\epsilon_i|/\sqrt r$ for independent fair signs. The two extremal sign patterns have different obstructions.

* **Flat signs.** The previous Gram optimum $1/m$ has a uniform relative physical gap of at least $2^{-4000001}$ for odd $r\ge2^{2000008}$. This is a deliberately small explicit constant. It follows from cancellation on distance three, a bounded inverse filter, and the fact that one state cannot concentrate on two small sets of complementary basis labels. Vertex switches preserve the result. A vanishing fraction of sign edits preserves the asymptotic upper bound.
* **All signs.** With $c=4\log 2$ the entropy proof gives $|\beta|\le(m+\sqrt{c((1+c)L^2-m^2)})/(1+c)$. When all squares have negative sign product the Gram optimum is 1 and the asymptotic physical upper bound is 0.9931035022... . The latter also holds if $L\to1$. This improves the earlier asymptotic ceiling at $L<1.67745745...$. Large $L$ is still uncontrolled by this estimate alone.

![Entropy bound by signed norm](norm.png)

![Flat proof and measured orbit](figure.png)

## 2. What it did NOT force

Knowing both complete diagonal distributions does not determine the signed current. On the three-cube use four site bits and the two states $(|0\rangle\pm\mathrm i|7\rangle)/\sqrt2$ in the site basis. The first star exchanges labels 0 and 7. Both site distributions are half on each label. Both star distributions are uniform over sixteen outcomes because all Walsh amplitudes are real and the two terms are in quadrature. Their first-star currents at label zero are $\pm1/2$. The other stars move the support to disjoint labels. Thus even the flat objective differs. The pair tests phases at fixed distributions. It gives no large-dimension advantage.

## 3. Exact minimum repair

On this pair, two symbols are necessary. The binary projector onto the plus state attains the bound. [The calculation](collision.py) uses Obelisk Local quantum on the two-dimensional orbit with the site, star and phase probes. The native finite check and local recovery use both full distributions scaled by 16. [The language model](Orbit.obl) encodes their common record ID and the phase reading. This cost concerns the two-state menu with no intermediate dynamics.

Run `bash verify.sh` here. The [replay](replay.sh) includes canon and closed queries, earlier fixtures and independent four-face counts. [Diagnostics](check.py) include both bases, the omitted-cancellation control, 1,000 exact binomial checks, every signed three-cube, and 256 entropy tests. [Lean audit](audit.txt) covers 20 new declarations plus two imports. The kernel verifies recovery on the encoded pair, scalar and finite-sum parts of the cancellation and counting arguments, projection and joint scalar implications, and entropy-bound algebra. The operator construction, physical orbit reduction, entropy chain and coupling, basis counts and asymptotic transfer are written proofs. The Lean file does not formalize these bridges end to end. No builds are used.

## 4. Next foundational reduction

For a hypothetical sequence with positive signed response approaching $b>\sqrt{2/\pi}$, the entropy estimate forces
$$
 \liminf L\ge\sqrt{b^2+(b-\sqrt{2/\pi})^2/(4\log 2)}.
$$
For $b>(1-2^{-4000001})\sqrt{\pi/2}$, the distance in edge fraction from every flat switch is asymptotically at least $(b-(1-2^{-4000001})\sqrt{\pi/2})^2/(4e)$. These necessary conditions apply together. Neither excludes $b$ between $e^{-1/2}$ and $\sqrt{2/\pi}$.

The flat argument uses two specific identities that a general signing may lose. It needs the polar factor to have aligned constant-magnitude entries on edges and the truncated inverse to pair with all neighboring stars through one coefficient. A generalization must control the resulting weighted sum of neighboring currents at the same time as the polar defect. The entropy bound supplies a separate check on any proposed generalization at the orthogonal endpoint.
