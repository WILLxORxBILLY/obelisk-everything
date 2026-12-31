# Three different prices of selection

[Overview](README.md) · [Elementary action](Action.md) · [Live instrument](index.html)

Assume $L=FF^tB$ on a separated binary space. Pins are common authenticated columns. Their known contributions can be removed if their participation in the test is known. Take masks below on the $r$ remaining factors. A genuine aperture suppresses actual contributions at source without changing their values or mixing the channels.

$$L_D=FDF^tB,\qquad P_D=L_DL^{-1}=FDF^{-1}.$$

This identity needs invertible $L$. Nontrivial proper $L_D$ is singular. A postprocessor masking *ambient* output coordinates generally implements a different map. Throughout, minimize worst-case exact calls under the named access, with no statistical promise or metadata leak.

## 1. Anonymous discrimination by scalar comparisons

A comparison costs one launch $x$ and one fixed scalar $B(y,L_Dx)$. All comparisons use the same unknown nonempty proper subset during a trial. Inputs may be chosen adaptively. A world is identified only if the transcript is impossible for **every** eligible subset in the other world. A side-by-side counterfactual with a visible relation between the two masks would be a different experiment.

For the cube the four upper pins 16, 32, 64, 128 see the lower factors by $I$ in $E$ and by $H=I+\mathbf1\mathbf1^t$ in $U$. This also defines a general family for even $r\ge4$ with matching exposures. Let $m$ be the vector of enabled slots with $|m|=k$. For a launch and reader with lower hit words $c,d$ in the first frame, the answers are

$$m\cdot(c\odot d),\qquad m\cdot(Hc\odot Hd).$$

For distinct one-hot pins $i,j$, the first answer is zero and the second is $(k\bmod 2)+m_i+m_j$. These are unmodified pin inputs.

| $k$ | First pair | Second pair | Possible rival words by increasing numerical mask |
|---|---|---|---|
| 1 | 16, 32 | 64, 128 | 01, 01, 10, 10 |
| 2 | 16, 32 | 16, 64 | 01, 10, 11, 11, 10, 01 |
| 3 | 16, 32 | 64, 128 | 10, 10, 01, 01 |

**Upper bound.** For odd weight, zero on both disjoint pairs would split both pairs, giving weight two. For weight two, zero on the overlapping pairs would make the first three bits identical. Neither happens. The cube always returns 00. An aperture changed between calls can defeat the panel. At weight one, choose masks 1 then 4. At weight two, choose 3 then 5. Each gives the rival two zeros.

**Lower bound, even with composite pins.** One scalar would have to take constant opposite values on the two mask families. A linear functional constant on a nontrivial weight layer has identical coefficients by swapping any two positions in a subset. The constant 1 value requires odd $k$ and the all-ones coefficient. A pointwise product equal to all ones requires both factors to be all ones, and every binary orthogonal map fixes that vector since $u\cdot u=u\cdot\mathbf1$. The other answer is then identical. This works for any orthogonal rival with the same weight promise. Even a diagonal comparison that flips under the *same* unseen odd mask can yield both bits under either hypothesis. One released OR of two answers still costs two comparisons.

### Growing panels

For $H$ and distinct one-hot pairs, form the graph whose edges are the tests, including isolated sites. A failing subset is exactly a weight-$k$ coloring with both ends equal on every edge for even $k$, or opposite on every edge for odd $k$. Adaptation cannot improve the minimum. The cube path through the decision tree consists entirely of zeros, and its tests must already exclude all rivals.

* For even $k$ a failure is a union of components. The exact optimum is $r-\max\ell$, maximizing over partitions of $r$ into $\ell$ positive parts with **no** submultiset summing to $k$. Spanning trees on those parts attain it. For example at $k=2$ there can be at most one singleton and no doubleton. The optimum is $r-\lfloor(r+2)/3\rfloor$ by taking as many triples as possible, with at most one singleton and any excess added to one triple.
* For odd $k$ a failure exists precisely when the graph is bipartite and one can orient the two sides of each component to total $k$. The optimum is two for $k=1,r-1$ by disjoint edges. It is three otherwise. Any two distinct edges are adjacent or disjoint, and both patterns extend to a proper coloring with at least three positions available per color. A triangle suffices.
* With arbitrary **linear combinations** of pins, every odd $k$ needs just two. Choose complementary nonempty even words $b,\bar b$. Test each against a singleton outside its support. The first frame gives zeros. The rival gives $b\cdot m,\bar b\cdot m$ whose XOR is one.
* If only nonempty and proper is promised, exactly $r-1$ comparisons suffice and are necessary, including adaptive composite probes. Use a spanning tree with bipartition sizes 2 and $r-2$. Equal endpoints everywhere force a constant. Opposite endpoints require even weight. Conversely follow the all-zero history. After at most $r-2$ scalar constraints the homogeneous kernel in **each** world has dimension at least two. Each therefore still admits a nonempty proper mask. This argument also rules out two tests for unknown $k$ at four sites.

For an arbitrary rival $O$, accessible menu and prior, replace $H$ by $O^t$ in the second expression. The exact nonadaptive condition is disjointness of the two images of the admissible mask sets under the stacked row maps. For finite adaptive menus keep the two surviving sets, filter each by the observed bit and minimize over next tests the maximum remaining depth plus one. Use depth zero when one side is empty and infinity when no splitting test works. Discard constant tests. Induction on the size of the surviving pair proves the recursion, allowing test prices by replacing one with the test cost. This gives an exact criterion even with limited pin span. The component formula is specifically for distinct unit pairs.

## 2. Programmable masks with complete operator readout

Assume full $L$ is known, one call returns all of $L_D$, and the experimenter can give stable physical slots arbitrary on/off patterns independent of their unknown factor values. The target is the unordered basis, with unrestricted orthogonal alternatives on the unpinned block. Labels of slots within a common pattern need not be recovered.

A sequence of masks gives each column a binary word. The commuting $P_D$ are projections. For word $s$ multiply $P_j$ at ones and $I+P_j$ at zeros. The result projects onto exactly the span of that word's columns. Thus even if the chosen subsets were anonymous the spectra reveal their occupied joint cells. Empty intersections contribute zero.

To see exactly what remains, use the known coefficient metric $g=(LB^{-1})^{-1}=F^{-t}F^{-1}$. The columns are $g$-orthonormal. A competing frame with the same data must be an orthonormal basis in every joint cell. Conversely independent orthogonal changes within the cells preserve every operator. Equivalently, after matching word order, the orthogonal change commutes with every diagonal mask, forcing entries between different words to vanish. Remove pins by their $g$-orthogonal complement. Residual freedom is exactly the product of the cell orthogonal groups, modulo within-cell permutations. Enumerating orthonormal bases of each observed subspace gives a finite decoder. For a restricted physical problem intersect this list with the lawful frames, known incidences and other actual measurements before taking the desired quotient.

A cell of size at most three has only one unordered basis. A larger cell permits $H$ on any four of its members. Thus $m$ masks work universally exactly when one can arrange at most three factors per word, i.e. $3\cdot2^m\ge r$. The optimum for $r>0$ is

$$m_{\rm slot}=\left\lceil\log_2\left\lceil r/3\right\rceil\right\rceil.$$

Use word $\lfloor i/3\rfloor$ on zero-based slot $i$. Conversely, even an adaptive strategy with fewer tests leaves a cell of size four on its realized transcript. Apply the four-column change there. Every prior answer and hence every adaptive choice remains identical. For $r=0$ the price is zero. This is a worst-case theorem over all orthogonal bases. A charge law can exclude a rival and a graph quotient can make two bases equivalent. Uncontrollable masks can repeat forever. Full output is a strong price unit, potentially many preparations and scalar tests to perform tomography.

## 3. Common launch, full slice, no slot addressing

Suppose instead that one may choose a common $x$ and receive the complete linear map $y\mapsto Y(x,y)$ of [the same-lane experiment](Action.md). This fixes a mask by the actual responses. On the free subspace every coefficient functional can be launched, e.g. solve $Bx=gz$ for chosen $z$. Then hit $i$ is $g(v_i,z)$. Common known pins can be removed. For fewer input directions the following universal upper bound needs this surjectivity.

**Exact worst-case cost.** It is zero through three sites and $\lfloor(r-1)/2\rfloor$ full slices for $r\ge4$, even adaptively.

*Construction.* Find **any** reference orthonormal basis for the known free metric, by finite search if necessary. This is a computational choice, independent of actual elementary membership. Use disjoint pairs of its axes and launch their sums via $Bx=gz$. For odd $r$ use all pairs leaving one axis. For even $r$ omit the final pair. Any even vector orthogonal to all chosen sums has equal coordinates within each tested pair. Parity forces the last singleton to be zero or the omitted pair to match internally. All such vectors pair to zero with one another. If three actual columns $a,b,c$ had identical hit words, $a+b,a+c$ would be two such even vectors with pairing one. Impossible. Thus every cell has size at most two and its unordered basis is determined. For even size the omitted pair is why the price is one less than $r/2$.

*Adversary.* On a current cell of size $s\ge4$ all orthonormal bases are still possible. Project the challenge to this cell in any reference orthonormal coordinates and call it $z$. Zero or all-ones leaves it intact. Otherwise the following target hit word $t$ is realizable.

| Case | Target |
|---|---|
| $z$ odd | A unit at a zero of $z$ |
| $z$ even, $s$ even | Two units, one inside and one outside its support |
| $z$ even, $s$ odd | All ones except a one-position of $z$ |

In each case $u=z+t$ has even weight and $u\cdot z=1$. The involution $I+uu^t$ is orthogonal and maps $z$ to $t$. Consequently the adversary keeps a cell of size at least $s-2$ for even $s$ and $s-1$ for odd $s$. Inside that cell all future orthogonal changes preserve every preceding response **including the selected mask rule**, because the preceding restricted challenges are zero or the characteristic vector of the cell. A final basis therefore realizes the entire adaptive history. The recurrence $d(s)=1+d(s-2+(s\bmod2))$ above three gives the stated lower bound. In particular five slots cost two slices. One even challenge can leave four hits.

The two prices coincide at four, differ at five and diverge with size. Neither price proves the availability of a first mask. The cubic intervention avoids addressability by requiring a different physical connection. [bounds.py](bounds.py) independently enumerates small bases, solves the unit-panel cover problem and checks the constructions and adversarial splits.
