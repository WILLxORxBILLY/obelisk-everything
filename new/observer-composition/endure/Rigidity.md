# When reproducing the encounters forces the whole geometry

[Two shortest words](words.txt) · [Positive words](active.txt) · [Matrix search](solve.cpp) · [Independent line proof](rigid.py) · [Lean](formal/Endure.lean)

## No selected reading

Take the original eight independent grades in a binary space with a nonsingular alternating form B. The exact constants are in [bank.py](bank.py). Use one finite history of delivered F18 encounters. Its data for this test are triples of grades

$$(x,y,z),\qquad z=T_x(y)=y+B(x,y)x.$$

No sign, response bit, inequalities between labels, order, positional index or time is required in the constraint set. A stationary equation has $z=y$. Occurrence of that invocation is a separate premise if such equations are used.

Allow a competing binary space of **any dimension** with an arbitrary alternating bilinear comparison C, including degeneracy. An interpretation assigns one value f(x) to each encountered grade, including the eight inputs. It has exactly one obligation for each actual triple,

$$f(z)=f(y)+C(f(x),f(y))f(x).$$

It may identify values. It need not respect sums, original comparison answers, charge, independence or distinctness. In particular an actual hit may be interpreted as stationary. There is no requirement to determine any original answer. This is the question whether an alternative assignment reproduces the operation equations. One assignment across occurrences is essential. No physical observer is being given a register recognizing previous visits.

Call a history rigid if every such interpretation is constant or agrees on its support with a linear isometric embedding of the eight-dimensional source. If the image itself contains any positive pair, the constant possibility disappears. Conversely the exact interpretation contains a positive pair. Thus under rigidity, one unspecified surviving difference, positive comparison somewhere on the image, one changed represented recipient and full geometric fidelity are equivalent when the witness contains a hit. F2 on a larger exterior alone cannot exclude collapse on the eight.

## Exact theorem

**For either original installation E or U it takes exactly 35 invocations to obtain rigidity.** The examples make 14 changes and 21 stationary calls. With effective encounters only, the minimum number of **distinct unordered positive triples** is also exactly 35. Both installations realize this second bound in 70 changes on eight live positions, grouped into 35 two-hit exchanges. The 70 is an upper bound on raw positive writes, optimal among such doubled presentations. The proof does not minimize raw length among arbitrary positive words.

The formal chronological lists are witnesses. Arbitrarily permuting the symbols together or rearranging the list of constraints has no effect on the conclusion. The operations themselves need the indicated operands and an actual evaluation. A syntactic permutation of the issued turns can change the equations.

### Mixed lower bound

The argument works with n independent original grades. Set $m=\binom n2$. Write s for stationary calls, b for hits whose output grade is new and r for hits whose output has appeared before. Start with all n original grades present. Repetitions count any earlier appearance, including an original.

1. **Comparison rank.** For each observed ordered input pair write its alternating pairing as a linear functional on the m undetermined upper triangle entries. These functionals must span. Otherwise change the form by any nonzero element of their common kernel. Keep all encountered grade coordinates unchanged. All triples still hold, all initial images are distinct and the initial Gram matrix differs. Even a degenerate alternate form can be embedded as a subspace of a nonsingular larger alternating form by adding dual directions for its radical.
2. **Why a repeated hit contributes no rank.** For a coordinate vector v let $p(v)$ have entries $v_i v_j$ for $i<j$. The row for x,y is $p(x+y)+p(x)+p(y)$. Initially all p are zero. Every positive result contributes at most one new p, and every old p is already in the span of previous hit rows by induction. A repeated result adds no new row. Consequently $s+b\ge m$.
3. **Rejoining positions.** Join positions when the same grade has been present at both. Each new hit introduces one fresh grade only on the recipient. Each repeated hit can connect at most two existing components. All earlier occurrences of its output already lie in one component. Stationary calls cannot connect positions. With more than one component choose two distinct mutually silent target values. Assign one per component using both values. This is well defined on grades. Every update becomes stationary, so all equations hold. One can use two nonzero orthogonal vectors in a nonsingular four-dimensional space. This nonconstant interpretation lacks the original positive comparison. Hence $r\ge n-1$.

Thus $s+b+r\ge m+n-1=35$. In both examples $s=21,\ b=r=7$. The third step allows all comparisons on the image to vanish. If one adds an image-level F2 promise before asking for rigidity, this particular lower-bound argument changes. The all-positive lower bound below survives that promise.

### Positive lower bound and the unexpected role of three values

Let N be the number of grades seen, including launch, and l the number of distinct unordered positive triples. With no stationary calls the comparison rank argument gives $N\ge n+m$. Now assign a colour $c_v$ in the field of three elements to every grade, imposing just

$$c_x+c_y+c_z=0\pmod 3$$

on each unordered triple. A valid colouring is an actual F18 model. Use the three nonzero vectors of the binary alternating plane. On equal colours a turn fixes its target. On different colours it gives the third colour. Both cases are exactly the ternary equation, in every orientation. Field three here describes labels. The competing carrier itself is binary.

Constants have dimension one. If $l<N-1$ there exists a nonconstant colouring by elementary rank. Its image contains a positive pair and it fails eight-dimensional fidelity. Thus

$$l\ \ge\ N-1\ \ge\ n+\binom n2-1.$$

This explains the two penalties without specifying a target. Binary rank counts how many distinct expressions are needed. Ternary rank counts how many relations between them are indispensable. The older [binary reader calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/new/act-identity/READERS.md) studies additive readings. The ternary competitor is a full alternative turn interpretation, with no additive-reader hypothesis.

### Sharp construction and the role of recurrence

In both words a positive ij is paired with ji on the changed operands. In the mixed words stationary trials sometimes intervene. They must also be stationary on the images because the output symbol already equals the recipient. Put $a=f(x), b=f(y), c=f(x+y)$. The two equations are

$$T_a(b)=c,\qquad T_c(a)=b.$$

If $C(a,b)=0$, then $c=b$ and the second equation gives $a=b$. If positive, $c=a+b$ and the second equation follows. Hence the permitted triple is either constant or a mutually positive triangle of sum zero. This criterion is invariant under every permutation of its three vertices. [Lean](formal/Endure.lean) proves the equivalence and the two generating symmetries. A single bare unordered contact would not give these two equations.

The 70-hit words each visit exactly 36 grades and realize 35 different triangles. Their content after grouping is just an unoriented triple system. A common choice of values on its vertices is forced to be constant or faithful. Every one of its 35 triples is indispensable. The [colour solver](rigid.py) recomputes a nonconstant ternary assignment after each possible deletion. The [native plane tests for E](controls/PlanesE.obl) and [U](controls/PlanesU.obl) check every retained equation and detect the restored missing one for each assignment.

There is an even more direct test of attachment. Split a vertex shared by two or more triples into two separately usable copies, each with at least one old incidence. The new system has 37 vertices and only 35 equations. It admits a nonconstant ternary interpretation. Moreover some assignment **must give the two copies different colours**. Otherwise it would descend to the original system whose only colourings are constant. Thus even one false independence in the incidence pattern destroys the theorem. Occurrence-specific assignments are strictly weaker than assignment to a common value. No protected routing was inferred from the triple list.

### Sufficiency, including arbitrary hidden dimensions

Use a formal basis of eight initial images and an unknown alternating pullback matrix G. A current formal coefficient mask v represents its linear combination of those images. Its actual Gram answers are $v^TGw$. Along a proposed alternative execution branch on a hit or a miss and impose that linear equation on the 28 unknowns. The masks are known on that branch. A repeated source value must be assigned the same target vector as before. Necessarily the difference d of its masks satisfies $Gd=0$. This condition is also sufficient for existence on the branch. Use the space of masks modulo the radical of G, with the induced form. Now all required equalities hold, including earlier equalities transported through later steps. The same proof works for stationary calls. This produces a decision procedure without guessing an alphabet, a nondegenerate receiver, a favourite quotient or a canonical set of target coordinates.

The [first solver](solve.cpp) explores chronological update branches. It rejects conflicting linear equations by exact binary elimination. The [second solver](rigid.py) works on triangles and silent equations. For each triangle it branches on equal inputs or positive pairing, records the output mask and imposes agreement with any prior uses. It checks the seven repeat constraints in the positive presentations without introducing an actor label in those triangles. Two cases remain in each search.

| Bank | Witness | Chronological search nodes | Peak simultaneous systems in triangle search | Terminal Gram masks |
|---|---|---:|---:|---|
| E | Mixed | 184 | 10 | 0 and 216081675 |
| U | Mixed | 195 | 10 | 0 and 215939955 |
| E | Positive | 40,918 | 1,182 | 0 and 216081675 |
| U | Positive | 41,975 | 1,325 | 0 and 215939955 |

The nonzero mask uses lexicographic order of index pairs, low bit first. Both terminal solutions have all 28 bits determined separately. The solver uses $Gd=0$ only to exclude impossible matrices. When $G=0$, a target may still have many distinct orthogonal initial vectors. The seven linked positions rule out this possibility because every represented step then fixes its recipient and the same output must agree across a connected graph of positions. The [checker](rigid.py) verifies this connectivity through the paired hits. Thus the actual representation is constant. When G equals the source matrix, it is nonsingular. The initial linear map is an isometric injection, and the turn equations propagate it to every visited grade. This proves the dichotomy.

These arguments force a unique extension as an isometry on the generated span. If the same interpretation also obeys every positive product equation on the closure, generation forces its values on all 120 grades. The 35-triangle experiment alone puts no constraint on an arbitrary disconnected table of unused names.
