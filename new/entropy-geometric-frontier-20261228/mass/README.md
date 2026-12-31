# 27 · What can a crossing weigh?

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Ten plates](atlas/Plates.pdf) · [Verification](Replay.md)

## 1. The obstruction survives every delay

**No.** Even with the fair signs of the original prediction experiment, the four-slide crossing leaves 285 independent parameters. It cannot force the counted measure. This remains true if we require stationarity under the reversible advance and all three address controls. [Three-output records](Three.md) using the same name and answer can recover every weight. Requiring those extra crossings is a separate premise.

Keep the [December 21 packet](../intrinsic/packet/README.md) intact. Its 294 names are eight active addresses and 286 indexed flats. Each address has 512 raw words. Each flat has one. Of these flats 269 answer plus and 17 minus. Let $a$ be the active probability and $b$ the positive flat mass minus the negative flat mass.

Under the source's conditional fairness the four-slide sign balances at every address, at every delay. The following two positive laws distribute mass uniformly inside each of the three groups, active, positive flat and negative flat. The flat totals are $(1-a\pm b)/2$.
$$
 (a,b)=(4/147,6/7)\quad\text{or}\quad(12/961,22/31).
$$
Both solve $3(b^2+a)^2=64a$. Only the first gives every name mass $1/294$. The two yield different disks on the same crossing curve. Even requiring the **same** disk cannot distinguish a transfer of mass between two positive flats. This changes the fewest possible atoms.

[Appendix A](Free.md) describes all invariant solutions. Crossing determines the scale once the signed proportion among flats is known. Every strictly positive choice of flat proportions with nonzero signed mean gives one solution. The actual controls leave these proportions free.

## 2. What the geometry measures

For the [F09–F11 signed return](../history/README.md), write $P$ for conditioning on the names and $T_j$ for multiplication by the delayed answer. On each cell with sign mean $m$, $PT_j(I-P)T_jP$ acts by $1-m^2$. Its average $U_j$ measures the folded disk area divided by $\pi$. With depth $d_j$, the squared radius is $t_j=d_j^2+U_j$. At the counted point these are
$$
 d=6/7,\qquad U=4/147,\qquad t=16/21 .
$$
The crossing $4k^2(r^2-d^2)=r^4$ at $k^2=16/3$ asks for $R_j=3t_j^2-64U_j=0$. It tests a relation between two readings. It need not identify either reading.

Now allow unknown conditional signs. The four chronological offsets are $0,4,6,10$. Over active addresses write $u_j$ and $v_j$ for the first and second moments of the conditional sign means. Then $d_j=b+au_j$ and $U_j=a(1-v_j)$. Put $T_0=b^2+a$ and $F=3T_0^2-64a$. Brackets average the 512 tests. The [exact identity](lean/Lean.md) is
$$
 [R]-F=3[(t-T_0)^2]+6T_0a^2[u^2]+a(64-6T_0)[v].
$$

A mean crossing exists precisely for $F\le0$ at feasible positive masses. **At the boundary** each conditional phase law must be uniform by [Report 26's span theorem](../triangle/Transport.md). In the interior, conditional predictability must absorb the difference. The shell boundary supplied by the old mass assumptions is exactly where that freedom disappears. The arithmetic average tests an ensemble of questions. It supplies no clock.

## 3. What reusing the port can miss

Even if every delayed crossing holds separately, activity can hide in the conditional means. For an exact example begin with a uniform active table of eight addresses by 512 phases, conditional on activity. In column zero alone raise four entries by half and lower four by half. Give every flat of each sign an equal share of its group's total. Take
$$
 b=6/7,\qquad a=699050/25690063.
$$
For every balanced sign shared by the addresses, $u=0$ and $v=1/1048575$. This remains true under any common phase permutation and arbitrary address permutations within each phase. Hence $a(1-v)=4/147$. Every counted depth, area and radius reappears. The fourth return $E[(1-m^2)m^2]$ changes from zero to a positive number. This alternative relaxes the original independent fair signs. It shows why one cannot infer those signs from the geometry alone.

[Appendix B](Ambiguity.md) classifies all such tables for the actual balanced products at nonzero $b$. Opposite phases can retain hidden differences in at most seven orthogonal directions. The tests equate squared lengths by residue class modulo four. Products of individual slides refine that comparison to classes modulo sixteen. Under the larger grant of independent address permutations within every phase, only a single exceptional column can survive.

[Appendix E](native/Native.md) constructs the complementary readings on the installed registers. Together they reveal whether a word is active. They do not assign a frequency to that event. On the separated implementation, incidence of repeated binary sums even forbids any fixed invertible linear word preserving the packet from transferring a single active word to the flats.

## 4. How to identify every weight without fixing either mass

[Appendix C](Recovery.md) proves an inverse theorem on strictly positive laws. It uses one common preparation law throughout. The following extra conditions together are equivalent to the full counted law.

1. Pool the active addresses for one four-slide reading. Keep the flat names. Ask for crossing with each of 286 choices of the 17 negative flags, using consecutive names in a circular list. Include the original choice. For two disjoint choices test the opposite active answer as well. The unsigned equations force the 286 flat masses equal. This fixes $a$ and $b$ by strict monotonicity.
2. Ask for the original mean crossing with all addresses retained. The square identity now forces uniform conditional phases.
3. Keep the same answer, but condition on an address translated by the four-slide bits at delays $1,3,5$. Ask for crossing once more. Its seven nonconstant character coefficients are all nonzero. This forces equal address weights.

The resulting mass per flat is $1/294$ and per active raw word $1/150528$. With the original conditional fairness supplied, just the 286 flag choices in the first step suffice, without opposite readings. **The number of distinct flat directions is sharp** for stationary flat labels and balanced active cells at the target. Even 4,573 individual exchanges can miss a false solution because the crossing squares the depth.

These are readings of indexed firing flags and reversible comparison outputs. If the indexed flags are discarded, the first step loses its input. The original crossing demands none of these extra experiments. [Appendix D](lean/Lean.md) specifies exactly which parts were machine proved. The [replay](Replay.md) includes the native controls and a source map.

## 5. Keeping the original answer is enough

The sharpest inverse changes only the record. [Appendix F](Three.md) shows that **three outputs are necessary and sufficient**. The result holds even though the answer remains a single bit.

After the original comparison, retain the name and answer long enough to group selected outcomes together. Report one of three results, inside that group, outside plus, or outside minus. If the group contains positive mass $p$ and negative mass $q$, the area of the folded disk is
$$
 \pi U=\pi\,\frac{4pq}{p+q}.
$$
The depth stays fixed across groupings of the same answer. Two successful groupings must therefore give exactly the same area. A sequence of substitutions fixes all flat masses relative to each other. A triangle of paired addresses then determines the total negative mass. This fixes the scale, and the 512 translates recover each raw probability.

With fair signs the construction uses 286 exact scalar readings. With no sign law it uses 4,381. Both are sharp for locally stable reconstruction. The full list and every group are [explicit](three.json). The [native program](native/Contract.obl) checks how to produce the three outputs from the disclosed flags. Two outputs cannot realize the required variance $5/21$ of the conditional means, even with an arbitrary deterministic partition of all raw words or additional finite fair bits.

Thus the original answer contains enough distinctions **when joined to the indexed name and regrouped**. The law becomes identifiable by asking for crossing under specified changes of record. The turn rules themselves do not demand those equalities.
