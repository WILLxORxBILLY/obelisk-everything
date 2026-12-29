# How many added probes expose a failure?

Fix a finite table with at least one positive pair. Write $r=\dim\ker D$. Consider a [compatible family of answers](UNIFORM.md), assuming throughout that replies agree under restriction and relabelling of the extra probes. Test each extension by at most $k$ probes, including the old table. In each test allow a different comparison formula, even one using the new names.

**Exactly $\min(3,1+r)$ probes suffice in the worst case for this table** to guarantee one old XOR formula valid everywhere. This counts probes in a single test. We quantify over all choices of their columns. Neither compatible answers nor additional probes are required by the starting dynamics.

## Three suffice

It even suffices to check mutually silent triples with old columns $p,q,p+q$, including repetitions. Compatibility assigns each new probe a definite value $f(p)$ by restriction to that probe. The triple has even total response on every old name and zero on each new name. An XOR formula respects this relation, so
$$f(p+q)=f(p)+f(q).$$
Taking $p=q$ equal to an old column creates a copy of that probe. Every formula gives the two equal answers, so the old probe obeys the same $f$. On a finite set any additive $f$ is a sum of coordinates, by expanding a column into unit columns. That sum is the required formula. The zero sum uses $a+a$.

[Three.lean](Three.lean) checks this argument and its converse using [Uniform](Uniform.lean), [Future.linear](../../../3-studies/otherness/Otherness-Discoveries-2006/input/Future/Future.lean) and the original [F4 recursion](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md). A finite covering list can contain repeats. For arbitrary starting sets the [unbounded theorem](UNIFORM.md) uses one larger extension instead. Additivity alone need not imply finite support in infinite dimension.

## Exactly what smaller tests force

This part is a hand proof. All vectors and dot products are binary. Write the old replies as $Dx$, using the test without new names. Subtract the replies of $x$ everywhere. Fitting by XOR is invariant under this subtraction. The residual replies vanish on old probes. Write $g(p)=f(p)+x\cdot p$ and $W=\operatorname{im}D=(\ker D)^\perp$. The annihilator calculation also underlies the [archived conservative probe theorem](../../../3-studies/otherness/Obelisk-Independent-Realization/presence/README.md).

* **One probe** requires exactly $g|_W=0$. For $p=Dz$, the new column is the sum with coefficients $z$ of the enlarged old columns, since $z\cdot p=0$ by alternation. Thus the residual answer must be zero. Conversely, for any column outside $W$ some radical vector evaluates to one there and gives zero at every old probe. It or zero supplies the fit.
* **Two probes** require exactly that $g$ vanish on $W$ and be constant on its cosets. Take columns $p,p+Dz$ and set the entry between the new probes to $p\cdot z$. Their sum is the sum of the enlarged old columns with coefficients $z$. The two residual answers must agree. Conversely any specified values on two cosets obeying these conditions extend linearly on the quotient. Indeed two distinct nonzero classes are independent over the binary field. Such a linear functional is evaluation by a radical vector, valid whatever the new mutual entry.
* **Three probes** force linearity also between distinct nonzero cosets by the triple argument.

With $r=0$ one test size therefore suffices. With $r=1$ the quotient has a single nonzero class, so two suffice. With no new probes one can assign zero to old probes and one to a new zero column, compatibly but impossibly for XOR. If $r\ge1$, the indicator of one single column outside $W$ passes every one-probe test yet varies within that coset, since $D$ has an edge. If $r\ge2$, let $g(p)=(u\cdot p)(v\cdot p)$ for two independent radical vectors. This passes every two-probe test and fails the triple where the two bits are $10,01,11$. All counterexamples define compatible families by applying the specified function separately to each new column. The [four-name star](native/STAR.md) realizes the last one using the existing Boolean operation `change` and is smallest by rank.

The two-probe necessity proof uses the freedom to choose the new mutual entry. Only the universal three-probe argument restricts the tests to mutually silent additions.
