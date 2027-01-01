sources/SRC-1d550a35ee745fa0-Fork-0527-to-0547-reconstruction.md · SHA256 1d550a35ee745fa0bae2d86d2254e620da0bdd861fb4c552c353f30df5ef1fe5

### VI. Now impose the actual Obelisk port algebra (G00633/G00632)

This is where the new work begins.

Take two expressions originating on the rim of the common disk.

$$p=(1,x,z),\quad q=(1,u,v).$$

The existing ordered coefficient cross from [SharedPorts.lean] gives

$$K(p,q)=4(zu-xv,\ z-v,\ u-x).$$

Apply the existing conditions for a positive-depth expression inside the finite cylinder, retaining the raw scale of that operation.

Write $\delta$ for the oriented separation between the two rim directions.

Then $d_{\rm out}=4\sin\delta$ and $r_{\rm out}=8\sin(\delta/2)$.

The cylinder cap requires $r_{\rm out}\le1$.

Positive depth additionally requires the appropriate orientation.

Together these give

$$0<\delta\le2\arcsin(1/8)$$

or approximately $0<\delta\le14.3615^\circ$.

The algorithm can evaluate this through exact rational arithmetic without angles:

$$zu-xv>0,\quad32(xu+zv)\ge31.$$

No neighborhood radius was arbitrarily chosen.

This particular bound follows from the existing cross coefficient, the orientation and the finite cap.

#### Actual computational results

I constructed exact rational populations and evaluated the permissible interactions through the Obelisk algorithm.

| Positions | Locally admissible ordered interactions | Interactions surviving maximal marginal entropy | R[RIGHT CROP] |
|---:|---:|---:|---|
| 24 | 22 | 0 | I[RIGHT CROP] |
| 26 | 26 | 26 | U[RIGHT CROP] |
| 50 | 96 | 50 | U[RIGHT CROP] |
| 52 | 104 | 104 | M[RIGHT CROP] |

[24-position experiment · 26-position experiment · 50-position experiment · 52-position experiment; linked target bytes not visible.]

The 50-position example is especially consequential.
### XIII. Backreaction, memory and closed configurations (G00622 then G00620)

Recall the result from the previous investigation.

$$K(K(A,B),K(B,C))=-64\det(A,B,C)B.$$

[Intervening G00621 not part of this pass; use archived prior witness.]

$$g=64(\sin a+\sin b-\sin(a+b)).$$

Under our established cap, $0<a,b\le\alpha$.

And therefore, $0<g\le\sqrt{63}/8<1$.

The returning expression recovers the middle direction exactly.

Its absolute magnitude is strictly smaller.

I verified the return identities and inequalities for every consecutive triple in each of the surviving deterministic pairings of the rational experiment.

Now consider the condition for absolute self-reproduction of that middle expression.

$$s=gs^2.$$

For a nonzero solution, $s=1/g>1$.

That is outside the finite cap.

**Therefore a fully balanced, maximally entropic rim population with this particular raw double-cross wiring cannot sustain a nonzero, exactly scale-preserving self-return with fixed rim neighbors.**

This is a real obstruction.

It tells us that:
- Projective identity can persist.
- Wiring can persist.
- Reciprocal interaction can exist.
- Reversibility of the label pairing can hold.
- Absolute magnitude can nevertheless fail to reproduce.

We cannot silently identify those forms of persistence.

And we cannot introduce a normalization step merely because we would like the system to sustain itself.

That operation would have to be independently justified.

### XIV. Apparent stochasticity and the absence of history (G00620/G00619)

Take the two admissible shifts in our 52-position experiment.

Consider two preparations:
1. Select a shift once and retain it.
2. Select a shift independently at every application.

Give each alternative equal weight.

The one-application statistics are identical.

The two-application statistics are different.

| Net displacement | Fixed shared shift | Independent choices |
|---|---:|---:|
| Two positions | 1/2 | 1/4 |
| Three positions | 0 | 1/2 |
| Four positions | 1/2 | 1/4 |

The actual .obl judgment is

```obl
prove force(end,3,changed,1)
```

A displacement of three necessarily reveals that the shift changed.

[Native feedback computation · Receipt.]

An observer retaining only the single-use transition probabilities would lose a distinction necessary to predict subsequent composition.

Retaining the shared shift restores a deterministic local description in the first preparation.

There is no need for an expression to consult a transcript of prior events.

The relevant distinction is embodied in the present configuration.

This is exactly where the previous work on operational memory, `reuse`, `compile`, Markovian sufficiency and indivisible visible stochasticity meets the entropy question.
