# Exactly which depths can give the direct answer?

Take either order and ask at which depths some legal tree gives **that same reading**. Under right carrying by both seeds on active products, [Spectrum.direct_depths](Spectrum.lean) gives the complete list.

| Comparison in the reading | If it fails | If it holds |
|---|---|---|
| $A=x*y$ versus $C=x*(x*(y*x))$ | $1$ only | $1,3,4,5,6,\ldots$ |
| $B=y*x$ versus $D=y*(y*(x*y))$ | $1$ only | $1,3,4,5,6,\ldots$ |

Each row concerns its own direct answer. All four combinations occur. Depth is the height of the construction with leaves at zero, as in the [source depth lists](README.md#a-distinction-already-in-the-framework). An answer that occurs only at depth one can of course persist in a complete run. This theorem counts the depths of its representations.

## Why two is missing

A tree of depth two has an immediate child of depth one. Such a child has meaning $Z$, since the only active pair of leaves consists of $x,y$ in either order. The root must then have another meaning. This exclusion uses only the bare syntax and the active-pair requirement.

## Positive returns after two and three more layers

For **any** legal tree $w$ of meaning $Z$, use the two constructions

$$
U(w)=(w*x)*((x*y)*y), \qquad
V(w)=((w*x)*(x*y))*y.
$$

The ordered path from $w$ in $U$ has meanings $Z,Y,Z$. The last partner has meaning $X$ and negative sign. The path in $V$ has meanings $Z,Y,X,Z$ and uses positive partners throughout. Both paths keep the sign and first leaf, and all products are active. Since $w$ has depth at least one, the right children do not raise the depth beyond the two or three added layers. Each extension retains $w$ as a literal subtree. [The native program](native/Spectrum.obl) checks the two paths from both direct orders, including the full signed words in the [bridge](native/SpectrumRows.lean).

More precisely, `moves` proves that both constructions preserve the fourteen-state tag. Iterating them adds any integer at least two to the original depth, since two and three are available and each base case can advance by two. The theorem `extend` proves this on the original trees without any carrying hypothesis.

For a reading under the seed hypotheses, every such extension of a direct order has depth greater than one, hence its reading is fixed under the [projection](REUSE.md). Its ordinary tag equals the original one, so its reading is exactly the projected answer $R(C)$ or $R(D)$. Thus a passing test produces representatives at every listed depth. Conversely if any deeper tree has the direct reading, the [recurrence theorem](ReturnTest.lean) already forces the test to pass. No cancellation, finiteness assumption or extra rule of construction is used.
