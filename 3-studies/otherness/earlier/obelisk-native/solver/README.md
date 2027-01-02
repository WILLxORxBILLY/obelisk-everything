# Which phases must agree?

The [fold](fold.py) counts the three-color solutions, gives one working code when possible, and answers **every pairwise forced equality** with a small set of actual witnesses. Its cost depends on the rank of the information crossing a cut. On a chain of 512 triples, the [checks](check.log) find exactly \(3\cdot 2^{512}\) assignments while retaining at most nine distinct boundary values per cut.

This is an unconditional algorithm. A poor cut can still have exponentially many boundary values. It gives a polynomial bound on families supplied with logarithmic cut rank, leaving the unrestricted complexity question open.

## Run

Use Python 3.9 or later in this directory. The scripts require only the standard library.

```sh
python3 -B check.py
echo '{"n":9,"triples":[[0,1,4],[0,2,5],[0,3,6],[1,2,7],[1,3,8]],"pair":[2,3]}' | python3 -B fold.py
```

Every label from 0 through \(n-1\) must occur. The default tree bisects that order recursively. An optional JSON field `tree` supplies a binary tree with each label at exactly one leaf. For the example, one choice is `[[[0,1],[2,3]],[[4,5],[6,[7,8]]]]`.

The example has six labeled solutions. All force labels 2 and 3 to agree, so the separating witness is null. Change the query to `[2,1]` to see a coloring that separates them. With zero solutions there is no working code and the program omits the pairwise questions.

In Python, `r = solve(n, triples, tree)` returns the exact count, `r.classes()` gives the equivalence classes, and `r.witness(i,j)` supplies a separating coloring when one exists. The integers in `r.span` form a binary basis with label \(i\) in bit \(i\). Use `r.colors(s)` to unpack each member of `r.samples`. The count includes all permutations of the three colors. For a connected instance, fixing the first phase divides this count by three.

## Why the fold is exact

The [two-marking theorem](../../inevitability/Phase.lean#L112) turns the connected flat-phase problem into two binary words \(u,v\) with \(Hu=Hv=0\) for the triple-incidence matrix \(H\). Each label carries one nonzero pair, encoded as \(u_i+2v_i\). A triple sums to zero precisely when it sees all three colors. Map the colors \(1,2,3\) to \(1,\omega,\omega^2\), with \(\omega\) a primitive cube root, to obtain a [three-message code](../../inevitability/README.md). On disconnected inputs the solver simply counts colorings of all components.

**What crosses a cut.** For a label set \(S\) and complement \(T\), retain the two partial sums \((H_S u_S,H_S v_S)\). An exterior assignment completes the interior exactly when its two partial sums match. As in [horizontal gluing](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/PairingHorizontalGluing.lean#L4), one sums over matching intermediate values and takes products within each match. Here the values are binary parities. The argument below is separate from the Lean result on charge paths.

Each partial sum must lie in \(V=\operatorname{im}H_S\cap\operatorname{im}H_T\). Its dimension is

\[
\lambda(S)=\operatorname{rank}_2 H_S+\operatorname{rank}_2 H_T-\operatorname{rank}_2 H.
\]

On every crossing row one side has just one label, so the matching pair there must be nonzero. All other rows carry zero. Choose \(\lambda(S)\) row coordinates determining vectors of \(V\) by elimination. Those coordinates are necessarily crossing rows. At most \(3^{\lambda(S)}\) pairs survive. The implementation keeps the actual row bits and enforces both tests. The tests need only be necessary. A surviving value might lack a completion until the other side is checked.

**Combining pieces.** A leaf tries all three colors. Add child partial sums by XOR. Reject failed cut tests and add the product of the child counts to the surviving parent entry. Every full solution survives at every cut. At the root the sums must vanish, so every surviving assignment is valid. Child restrictions are unique, hence the counts are exact.

**Keeping witnesses.** Within a fixed entry, all assignments accept the same exterior. Keep an actual assignment \(s\) and actual alternatives whose differences from \(s\) form a binary basis. This uses at most \(2|S|+1\) samples. For a product of child entries keep the two base assignments together, then vary one child at a time. These differences span the direct sum of both direction spaces. For a union of products reduce their combined samples around one common base. This preserves the affine hull exactly using only valid samples. It never counts or outputs a point merely because it belongs to that hull.

At the root, span the two words from each saved sample. A linear equality holds on the samples exactly when it holds on every solution, so the result is the [span of all covering planes](../../inevitability/critical.md). Equal columns of its basis are precisely the forced agreements. If two columns differ, some saved solution must separate them. This summary answers linear questions. Arbitrary later constraints can require keeping the separate boundary entries.

## Bounds and controls

For a supplied tree of width \(w=\max_S\lambda(S)\), each of its \(O(n)\) nodes retains at most \(3^w\) entries and inspects at most \(9^w\) child pairs. Each pair needs polynomially many bit operations for elimination and counting. Counts use \(O(n)\) bits. Space is \(3^w\) times a polynomial in the input. Time is \(9^w\) times a polynomial with ordinary amortized dictionary lookup, or conservatively \(27^w\) times a polynomial even with linear lookup. The program measures the given tree. It does not optimize the order. Deep custom trees are subject to Python's recursion limit.

The [independent test](check.py) compares the full count, affine hull, projected span, classes and witnesses with direct assignment enumeration on all 970 covered triple families of three through five labels. The prism and Petersen controls have binary nullity six but give 30 and zero colorings. In the missing-edge example ordinary nullity is four while the covering span has dimension two. Another control has 1,024 crossing triples but rank one at its widest cut. These are finite checks of the Python implementation. The algorithm and its bounds are paper arguments.

## Where every fold needs exponentially many entries

In \(K_{p,p}\), give each edge \(uv\) a private label and form the triple \((u,v,\xi_{uv})\). There are \(2p+p^2\) labels. Every binary fold has a cut with at least
\[
3\cdot 2^{\lceil p/3\rceil}-3
\]
distinct **extendible** signatures. These entries occur in full solutions even with perfect pruning.

Take a deepest node with more than \(p\) original vertices below it. Its two children and the remainder each contain at most \(p\). The largest part gives a cut with \(k\) originals on that side, where \(2p/3\le k\le p\). If the part is the remainder, use the same cut in reverse. Match each of these originals to a distinct opposite-class vertex outside. With \(a,b\) originals of the two classes inside, this is possible since \(a\le p-b\) and \(b\le p-a\).

On each matched triple, one original endpoint stands alone on its side. Its color is the shared residual on that row. The \(k\) singleton vertices are distinct. Their binary bits are freely assignable because the private bit on each edge is the XOR of the endpoint bits, so \(\lambda\ge k\). At least \(t=\lceil k/2\rceil\) singletons belong to one bipartition class. Give the opposite class a single color and vary the selected vertices independently over the other two. This always extends. Varying the omitted color yields all \(3\cdot2^t-3\) patterns using at most two colors. Different residuals cannot share any completing assignment because completion requires equality of the residuals.

This lower bound on explicit signature tables is exponential in \(p\), the half-size of the original vertex set. The global count has a short formula. At least one class must be monochromatic. Counting each choice of that class and subtracting the six doubly counted cases gives \(6(2^p-1)\) solutions directly.

Run `python3 -B width.py` for the [finite checks](width.log). For \(p=1,2,3\) the [checker](width.py) enumerates all cuts and all extendible signatures. It minimizes the maximum node cost over all binary folds by splitting each label subset in two, optimizing rank and entry count separately.
