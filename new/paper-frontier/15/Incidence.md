# What incidence determines

## A group algorithm for every comparison graph

There is no graph restriction for **independent** actors in the [total-call contract](Tree.md). The input is $(\Gamma,h)$ including the target column. Neither actor weights nor a list of all grades is needed. Return a transversal presentation of $G$ with signed lifts and a basis of $K$, which also specifies multiplication in the extension. No assumption of a split extension is justified.

First close zero under the grade updates. Each generator acts affinely on the masks. Select an affine basis of live masks by eliminating augmented vectors $(1,x)$. Its pointwise grade stabilizer is trivial. Maintain a row for each basis point, with a signed representative per attained image fixing all preceding points. Begin with identities. Sift the input generators. At row $i$ an unknown image inserts the residual and stops. Otherwise multiply on the right by the inverse stored lift to fix that point. A final residual is a pure sign vector. Collect these by elimination.

At each row $i$ sift from $i$ every product of a row representative followed by a representative of row $i$ **or deeper**. Restart on insertion. At saturation close the collected span under pullback by the original generators. This is the signed variant of the classical Schreier–Sims stabilizer chain. [Executable](group.py) keeps the representatives internally and exports widths, orders, rank and work counts.

**Correctness.** The collected invariant span is contained in $K$. Modulo it each tested product rewrites as deeper representatives followed by a single representative of row $i$, by undoing the sift in reverse order. Induct down the chain. The set of deeper normal forms followed by one row representative is closed under right multiplication by each generator of these rows. Finiteness gives inverses. The original generators sift into this set at the top. Distinct normal forms differ in grade by inspecting the first differing row and cancelling common right factors. Thus the collected signs exhaust the kernel, and the grade order is the product of row widths. Retaining the signed lifts preserves any nontrivial relations between them.

For $n$ actors and $M$ live masks, at most $(n+1)M$ slots fill. Each restart and sign closure costs polynomial time in $n,M$. This requires no traversal of the transformation group. State size may be exponential and can equal group order for regular actions. No uniform polynomial time in $n$ is inferred. [Checks](group.json) compare against direct signed traversal on all 1,098 inputs through four actors. With $h$ supported at actor zero, ring and house on five actors both have 16 masks and grade order 1,920, yet ranks zero and ten.

## Reducing the number of questions

Every word sign is quadratic on masks. The increment is a product of affine bits, and substitution of an affine map preserves degree at most two. Let $v(x)$ list the constant, coordinates, and square-free pair products. Then
$$
 r\le\dim\langle v(x):x\in\Omega\rangle\le1+n+\binom n2.
$$
For nonzero $n$ save at least one more by the invariant
$$
 q(x)+(1+h)\cdot x=0,\qquad q(x)=\sum_{i<j}\Gamma_{ij}x_i x_j,
$$
when the polynomial is nonzero. Indeed toggling a live bit changes this expression by $\Gamma_i x+1+h_i=0$. If the polynomial is identically zero the actors commute and $K=0$.

The spanning rows can themselves be found without listing $\Omega$. Start with $v(0)$, apply each induced linear substitution to every retained row and discard dependent rows. When it stops, the span is invariant and every retained row is an actual prepared mask with a route. Paths have length below the feature dimension. This gives polynomial-size separating tests before the exact kernel is known. Restrict the final kernel basis to these rows and eliminate again for an optimal unweighted family. For a specified dimension $d$ of the binary carrier we have $n\le d$ under independence. The star at $n=d$ and $p=2$ achieves $(d+1)(d-2)/2$, so the leading quadratic coefficient cannot be improved.

**General exact length algorithm.** If a shortest spectrum is also desired for arbitrary incidence, a larger search suffices. In the grade Cayley graph choose a shortest lift $t_g$ to every vertex. For each edge $g\to gs$ record $t_g s t_{gs}^{-1}$ with price $|t_g|+1+|t_{gs}|$. For a loop of length $L$, insert these inverse pairs. Each edge loop costs at most $L$ by the prefix and reversed suffix bounds. Their product is precisely the original loop. Hence greedy elimination by price gives the entire filtration. [Independent small audit](check.py) uses this more expensive enumeration only for validation. The [tree theorem](Tree.md) avoids it even for lengths. In general rank computation and shortest synthesis are separate problems.

## The maximal incidence-only guarantee

Now allow distinct nonzero actors whose grades can be dependent. Specify the category first. Use normalized involutions, binary central signs and one homogeneous line per grade. Let $D$ be the space of actor dependencies. Necessarily
$$
 D\subset R=\ker\Gamma\cap h^\perp\cap\{d:q(d)=0\},
 \qquad \text{minimum nonzero weight of }D\ge3.
$$
The first two conditions express silence against every actor and the target. The ordered product of a dependency has square $(-1)^{q(d)}$, forcing the last condition in the binary category. The quadratic restricts to a linear function on the radical. Conversely **every** such subspace occurs. In the universal ordered-mask group the products above $D$ form a central elementary abelian extension by the sign. Choose a basis lift and quotient by its span, retaining the sign. Grades become the quotient vector space. Adjoin a formal target with comparisons $h$ and complete any radical with dual partners. The sign multiplication extends by ordering the new generators with assigned swaps and squares. Thus no extra dependency is forced. This uses unrestricted ambient dimension. Allowing scalar phases $\pm i$ removes the square constraint and can change the kernel alphabet.

Here are two exact maximality tests, with different outputs.

1. **Marked live action.** Incidence forces the independent answer on live grades precisely when $\Omega+\Omega$ misses all allowed nonzero dependency vectors. Otherwise quotient by the offending line to reduce the state count. In the absence of a collision the mask chart remains injective. Choosing its representatives transports all signed calls.
2. **Marked groups and kernel alone.** For each inclusion-maximal admissible $D$ compare the independent grade order with that acting on the projected masks $x+D$. Equality for every test is necessary and sufficient. Project generators and use the same affine chain. Indeed the induced grade homomorphism is onto, and faithfulness on a coarser quotient implies faithfulness on finer ones. When faithful, any projected grade loop is already a universal loop. Its sign descends unchanged since the hit list agrees on merged rows and its total hit mask is zero. Thus no word identity changes in either signed or grade group. When faithfulness fails the grade orders already disagree. This finite criterion can require many subspaces but never enumerates group elements as a step. With a supplied dependency space **and** the central values on a basis, one can instead compute the quotient lifts directly by reducing ordered products.

## The first missing datum

For $n\le3$ a live collision $x,x+d$ with an admissible dependency would force even weight by subtracting the invariant equations, using $\Gamma d=0$, $h\cdot d=q(d)=0$. This contradicts the weight bound. At four, take silent actors with all guards initially one. Independent toggles give grade order 16 and rank zero. Set the fourth actor equal to the product of the first three, with either sign. All guards still hit. Grade order becomes eight. With positive product the rank remains zero, with negative product it is one. The shortest negative loop in the latter quotient has length four, using every actor once. Every even mask contributes positive sign in this commuting example. Thus even knowing the grade dependency need not settle the signed group. This is minimal in the stated binary, distinct-actor class. A restriction on ambient rank or a prescribed grade presentation is extra information.

A different obstruction concerns preparation. The comparison incidence alone does not license an arbitrary grade label as an input. The live orbit, a scheduled issuer, eligible reads and the relevant equivalence relation on histories are part of the experimental contract. In particular replacing the fixed-quota [Hinge](https://github.com/WILLxORxBILLY/obelisk-everything/blob/347f9d2ee272213deb9ced37c97aefb6d76c49f2/new/entropy-geometric-frontier-20261228/centre/hinge/Hinge.md#L3-L18) experiment by total calls changes the question. Our results do not discount any required occurrences in a fixed histogram.
