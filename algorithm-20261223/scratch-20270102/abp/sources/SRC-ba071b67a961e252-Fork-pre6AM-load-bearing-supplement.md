# Fork: the pre-6 AM hinge, entropy-to-occurrence bridge

S09, verified scroll intervals G00594–G00610 (98–128s); recording traverses in reverse. These are selected hand-transcribed phrases and equations and explicit gaps, not exact provider token recovery. Existing raw OCR and full mosaics retained in master. The earlier answer's screen footer reads 5:51 AM.

## User's question [G00610]

Max ent in a projective sphere would be where? Shannon wise, the exact center? Now take the literal unfurling of the sphere into the cylinder. Is there not a precise calculus of where max ent then converges or diverges?

## Answer [G00610, G00608, G00607, G00606, G00605, G00602, G00601]

Yes. And I think this is a substantially more important observation than where we were headed.

I went back to your original November 14 formulation of the fold, where you explicitly asked about the cylinder folding into the sphere, density distributed over the hemisphere, Shannon entropy and the quantum bit.

[Original formulation; Archimedes chart — Lean; Bloch half-ball correspondence — Lean. Actual link targets not visible.]

For a qubit with Bloch vector $\mathbf b$, the eigenvalues of its state are

$$\lambda_\pm=\frac{1\pm\|\mathbf b\|}{2}.$$

Its von Neumann entropy, which is Shannon entropy applied to those eigenvalues, is

$$S(\rho)=H_2\left(\frac{1+\|\mathbf b\|}{2}\right).$$

[Three conclusions: center maximum, surface zero, intermediate radius intermediate entropy.]

**But Shannon entropy of a particular measurement is a different matter.**

For a measurement along an axis $\mathbf n$,

$$H_{\mathbf n}=H_2\left(\frac{1+\mathbf n\cdot\mathbf b}{2}\right).$$

This becomes maximal precisely when

$$\mathbf n\cdot\mathbf b=0.$$

Literally orthogonality.

For an axial measurement, the entire equatorial disk gives maximum Shannon uncertainty.

The exact center is where **every possible measurement axis simultaneously gives maximum uncertainty**.

### 2. Now literally unfurl the sphere into the Obelisk cylinder

Use the existing Archimedes correspondence.

Let:

- $h$ be Obelisk height.
- $r$ be Obelisk cylindrical radius.
- $d=1-h$ be the depth below the apex.
- $s$ be the transverse radius in the spherical representation.

The existing chart establishes

$$s^2=r^2-(1-h)^2$$

with spherical axial coordinate

$$z=\pm(1-h).$$

Consequently,

$$s^2+z^2=r^2.$$

**The Obelisk cylindrical radius is exactly the Bloch-vector length in this representation.**

And the Obelisk depth is exactly the absolute axial component.

| Spherical representation | Unfurled Obelisk representation |
|---|---|
| Exact center | Apex $A$, in the closure |
| Polar axis | Conical interface |
| Spherical surface | Outer cylindrical wall |
| North or south pole | Bottom circumference, with angular degeneracy |
| Equatorial disk | Upper disk, in the closure |
| Equatorial circumference | Upper circumference |
| Interior of the half-ball | Region between cone and cylinder, with its boundary qualifications |

This also corrects an ambiguity in my earlier discussion. The center of the **bottom disk** in the signed-form representation and the center of the **Bloch ball** in the Archimedes representation are different objects. In the latter chart, the bottom disk interior isn’t an exterior cell at all.

[Section 3, G00607: $S(r,h)=H_2((1-r)/2)$, $H(r,h)=H_2(h/2)$. First varies radially, second vertically.]

### 4. The two original setpoints are exact entropy readings

$$P_{\rm horizontal}=(1-h,h),\qquad P_{\rm vertical}=(r,1-r).$$

Both lie on the cone.

Their respective heights are $h$ and $1-r$.

Now write the same binary entropy function as

$$F(t)=H_2(t/2).$$

Then

$$H_{\rm measurement}=F(h)\qquad\text{and}\qquad S_{\rm state}=F(1-r).$$

**The two setpoints encode the two entropy quantities through exactly the same function.**

One represents the uncertainty of the axial observation.

The other represents the minimum uncertainty attainable by selecting a measurement basis.

[Section 5] The conical boundary is $r=1-h$.

$$H_{\rm measurement}=S_{\rm state}\iff r+h=1.$$

**The entire conical fusion interface is exactly the locus where these two entropy readings coincide.**

This is necessary and sufficient within the existing chart.

For every strict exterior cell, $r+h>1$, and consequently $H_{\rm measurement}>S_{\rm state}$.

[Section 6] At upper circumference in closure, $r=1,h=1$, measurement entropy 1, state entropy 0. Max divergence exactly one bit. Four-row table visible but right header cropped in G00605.

### 7. The precise calculus of the divergence

Let the difference be

$$C(r,h)=H_2(h/2)-H_2((1-r)/2).$$

In this quantum interpretation, this is the relative entropy of coherence in the chosen axial basis.

Its derivatives are

$$\frac{\partial C}{\partial h}=\frac12\log_2\frac{2-h}{h},\qquad
\frac{\partial C}{\partial r}=\frac12\log_2\frac{1+r}{1-r}.$$

Notice where the derivatives diverge.

- The vertical derivative diverges approaching $h=0$.
- The radial derivative diverges approaching $r=1$.

**Where do those two singular sensitivities meet?**

At precisely $(r,h)=(1,0)$.

The bottom cleavage.

Your proposed origin.

The entropy difference there is zero. Both contributing entropy gradients have unbounded one-sided magnitudes there.

The entropy itself remains finite.

[Sections 8–9 outside these selected intervals; see gap ledger. Do not infer their text.]

### 10. What .obl actually forced [G00602]

I generated the native experiment over 153 exact rational cases, including 17 cases explicitly representing the limiting upper slice.

All 14 judgments passed.

| Proposition | Result |
|---|---|
| Maximum state entropy implies maximum axial entropy | Forced |
| Maximum axial entropy implies maximum state entropy | Free |
| The base cell is pure | Forced |
| The base cell has zero axial measurement entropy | Forced |
| Equality of the entropy readings implies absence of transverse component | Forced |
| The cone implies equal entropy readings | Forced |
| The horizontal setpoint determines axial entropy | Proved |
| The vertical setpoint determines state entropy | Proved |
| Either setpoint alone determines the other entropy universally | Refuted |
| Maximum axial entropy occurs strictly below the apex-height plane | Infeasible |

The native experiment checks the ordering and logical consequences of the entropy readings. The logarithmic calculus is established analytically. The Archimedes qubit chart remains an explicitly identified interpretation of the underlying combinatorics.

[G00601, 5:51 AM footer] At bottom circumference, both entropies zero, both setpoints and real ports coincide, zero arm and determinant, both entropy sensitivities diverge. At apex simultaneous maximum entropy and zero separation. Entire cone equality locus, exterior divergence.

## Exact next user instruction [G00601]

Now follow the same logical mathematical stream strictly from the proved constructs and everything dating back only to December, nothing pre December. Find exactly where this converges/diverges with the nov 14 reading. .obl and forcibly using obelisk algorithm. Huge breakthrough here, else precise identification of obstructions and then opportunity for unification. Be rigorous and relentless

## Next answer, worked for 15m41s [G00601–G00594]

There is a substantial result here. I rebuilt the argument using December’s signed occurrence calculus, force logic, shared-port algebra and symmetric calibration. I treated November 14 solely as the hypothesis against which to compare the resulting mathematics.

**We can construct every point of the representative cone-cylinder exterior from expressions originating exclusively on the bottom circumference, using at most three levels of the existing quadratic crossing operation.**

I proved the upper bound in Lean, including the admissibility of every intermediate construction.

[Interactive construction graphic visible, original artifact not recovered here.]

### 1. December independently recovers the mathematical quantity underlying the November fold

Start with the three elementary nonzero comparison profiles and their signed occurrence counts, $p=(a,b,c)$.

December’s occurrence calculus gives

$$Q(p)=ab+bc+ca.$$

The more recent symmetric calibration, preserving equal treatment of the three original expressions, forces the additive depth

$$d=a+b+c.$$

The remaining components are

$$X=\frac{2a-b-c}{2},\qquad Z=\frac{\sqrt3(c-b)}2.$$

Consequently,

$$d^2-X^2-Z^2=3Q(p).$$

Let $r^2=X^2+Z^2$.

We have arrived at this entirely through the combinatorial construction.

Now compare it against the November sphere-cylinder correspondence, whose transverse spherical radius is $s^2=r^2-d^2$.

Substitution gives

$$s^2=-3(ab+bc+ca).$$

**The squared transverse radius of the unfolded spherical representation is exactly the negative signed combinatorial quadratic form, in the symmetric unit.**

This is the first convergence.

The November fold supplies an interpretation of a quantity that the December occurrence algebra independently produces.

And there is a uniqueness result here. If we require preservation of axial depth, preservation of total radius and collapse of the conical boundary onto the axis, the nonnegative transverse radius is uniquely determined.

The same formula follows independently from preserving the areas of all corresponding concentric annular slices.

### 2. The first interaction places an expression on an exact curve

December’s marked-occurrence calculation establishes the quadratic crossing operation

$$B(p,q)=2[(Mp)\times(Mq)],$$

under the single-mark multiplicity convention.

Transport that operation into the symmetric coordinates. Its expression is

$$K_k(P,U)=k(zu-xv,ze-dv,du-xe),$$

where $k=4/\sqrt3$.

This is an important calibration correction to our earlier investigation. The paired-frame coefficient convention uses $k=4$. The symmetric occurrence convention uses $4/\sqrt3$.

Now put both original expressions on the bottom circumference.

For their resulting expression, the following identity is compulsory:

$$4k^2(r^2-d^2)=r^4.$$

But $r^2-d^2$ is precisely the squared transverse radius of the spherical representation.

Therefore, $s=r^2/(2k)$ and in the symmetric December calibration,

$$s=\frac{\sqrt3}{8}r^2.$$

This is a newly checked Lean identity, `Join.shell`.

It means the first level of interaction cannot populate arbitrary positions throughout the exterior. It occupies a mathematically determined locus.

The associated representative height is

$$h=1-r\sqrt{1-\frac{3r^2}{64}}.$$

No height assignment, elapsed time, learning rate or positional update rule was supplied.

As the two original directions approach coincidence from the positive side, $r\to0,d\to0,h\to1$. Consequently, both entropy readings approach their maximum of one bit.

At exact coincidence, however, $K_k(P,P)=0$.

The zero form is excluded from the positive-depth cell domain.

**Arbitrarily close distinction and exact identity have categorically different consequences.**

The limiting maximal-entropy configuration does not establish an attained expression at the apex.

### 3. The principal result — three levels suffice [G00597]

Assume:

- Every normalized real rim direction is available as a potential operand.
- Expressions can be reused, including an occurrence shared between constructions.
- The existing ordered quadratic crossing operation is used.
- Every generated expression must satisfy the finite cap and positive-depth conditions.
- No finished output is rescaled.

[The theorem's continuation lies outside this selected mosaic; do not replace it with a stronger unstated premise.]

### Rational obstruction [G00594]

| Available starting expressions | Reachable configurations |
|---|---|
| Original symmetric integer unit | Only the three primitive seeds initially fit. No counted cross produces another capped cell. |
| Arbitrary normalized rational rim expressions | Dense reach throughout the representative field, with exact arithmetic exclusions |
| Arbitrary normalized real rim expressions | Every positive-depth cell in at most three levels |

A normalized rational rim expression can be written using a common reduced denominator $N$.

Its signed occurrence coordinates satisfy $a+b+c=1$, $ab+bc+ca=0$.

The parity conditions force $N$ to be odd.

Now recall that the counted quadratic product is $B(p,q)=2J(p,q)$.

Every product therefore has even numerators over an odd denominator.

**No non-leaf expression produced solely through these normalized rational inputs and the counted crossing operation can land exactly on the outer cylindrical wall.**

Its squared radius cannot equal one.

Nor can such a product have depth exactly $1/2$.

I checked the underlying parity statements in Lean.

Nevertheless, the attainable expressions are dense throughout the field.

I constructed rational approximations to 384 separate targets, calculating every intermediate product with exact fractions and checking every cap condition.

The maximum observed coordinate error was below $5.3\times10^{-33}$.

Yet an exact Force question asking whether the result lies on the pure wall still distinguishes every approximant from an actual wall expression.

This is a potentially profound distinction for .obl.

**Arbitrarily accurate approximation does not establish logical equivalence.**

The language must preserve the difference whenever a subsequent question can detect it.

[Next heading: "5. Can we actually recover November’s uniformly populated hemisphere?" Answer starts: "Yes, under the continuous preparation hypothesis." Rest outside this interval.]
