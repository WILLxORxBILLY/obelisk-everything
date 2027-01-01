# 21C · A sealed update and a pulse are different continuation tests

[Main proof](REPORT.md) · [Native projected action](Orbit.obl) · [Native phase load](Tape.obl) · [Exact bit equations](autonomy.json) · [Sensor kernels and circuits](tape.json)

## 1. What the records forced

**E6.** Take the projected calibration of [Report 19, sections 2 and 9](../joint/REPORT.md) and the seven-valued public winner L in [Entropy 42a](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f3426e253fb7faebafe845ef939bb708744d5f1/new/entropy-geometric-frontier-20261228/centre/e6/E6.md). Use its [exact table](front.json). Over all six-bit x in numerical order the update D has columns $32,16,8,52,10,9$ and the private tag F has columns $1,1,2,4,8,8$, low bit first. Both L and $t=Fx$ descend under D. The public request keeps L exactly. The private record $(t,z)$ must update by itself and together with L must recover **all six bits of x**. The bit $51\cdot x=t_0+t_3$ follows already from t. Conversely knowing it does not recover x.

The joint record without z has 35 names. Its first collision is (0,51). The event $x=51$ is Both there. One additional bit is necessary. [Orbit.obl](Orbit.obl) evaluates the 64 point questions on their original fibres and on the repaired fibres, tests the full inverse with `covers`, and certifies the two records' separate updates. The counts on the seven public cells reproduce the peer's (63,63), (29,29), (36,37), (39,40), (28,30), (19,23), (42,34) under the archived 512 phase credits. The optimization of L is the peer result. The price here is conditional on fixing this L and this tag.

**One simultaneous optimum.** At the receiving cut give only the six bits and a declared unit for formation. Then seal the private state between updates. Provide no public hint, history, old products, clock or alternative scratch. A fixed uniform-on-states transition receives only the four tag bits and the private bit. Count distinct Boolean products used at formation and per execution of the transition. The minimum bill for a reusable installation executed r times is

$$5+r.$$

It includes the private bit and the linear tag formation and transport. L formation, its own update, the final inverse, reading the taps and issuing physical turns are outside that tariff. Here and below all plus signs on bits mean XOR.

**Tape.** Instead let state i be the current position on the actual [512-phase order](../joint/origin.json) and let the context advance one place. Use the joint key $K_i=x_i+64x_{i+1}$ in ordinary integer packing. The [Entropy 42b trigger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a371bc595e468585fbe35d7f7910b2ba26c703b6/new/entropy-geometric-frontier-20261228/centre/Pulse.md) fires exactly at residue 125 modulo 128. Ask for the trigger **in all futures**, requiring exact equality of future rows for the final record. The resulting classes are exactly residues modulo 128. Translation preserves equal residues. A delay taking one residue to 125 distinguishes it from all others. The minimum additional width from blank is seven bits. Every instantaneous affine acquisition of the adjacent taps sufficient even to *determine* this quotient has rank at least **nine**, and every rank-nine success reveals all 512 phases. On each such bank the least possible maximum degree for the exact seven-bit quotient is **six**. With all twelve taps degree four suffices if output width is unrestricted.

## 2. What was supplied

E6 transports an x on a clean projected action. The tape order is a different action and may require two adjacent acquisitions. Neither is inferred from the existence of the other. The autonomous private equation can be dropped if the public label is returned between visits. Indeed the historical balanced record 9 permits the Report 19 joint solution. Under sealing the same-public and same-tag pair 12,63 would have to differ. In the tag-six cycle $12\to60\to63\to15\to12$ the equality pattern of a bit must be invariant under cycling. Hence opposite positions agree, a contradiction. Rows 38 and 39 of the historical system give $z_{12}+z_{63}=0$ and 1. Removing sealing is therefore a substantive change.

The E6 prices count executions of the same total module on attained states. Unrolling a known number of steps and asking only for the endpoint, caching intermediate gates across steps, a nonbinary memory or admitting an extra hint changes the problem. On a specified single orbit some transitions can even be stationary. The proof neither asserts an enactment nor charges a decoder as a free primitive.

For the chronological pulse the earlier minimum seven-wire coordinate sensor mask 2859 has key 2080 at phases 0 and 349. The trigger is false at both, but their future rows differ. On the trigger alone (0,124) is the least collision for next trigger. On current six taps alone phases 0 and 8 collide for the residue request. [Tape.obl](Tape.obl) checks these controls. Requiring merely a detected event, permitting a known start, observing multiple visits for synchronization, nonlinear acquisition or a different entropy objective alters the contract. An affine nine-wire raw reading itself suffices for the future question if overdisclosure is acceptable. It loses the prescribed forgetting of which of four visits occurred. The [peer law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a371bc595e468585fbe35d7f7910b2ba26c703b6/new/entropy-geometric-frontier-20261228/centre/Law.md) requires zero charge on each future class for exact balance. Here the mod-128 partition has 28 pure classes. No inference of balance follows from detection or an entropy objective. Giving different dwell credits also changes the exit question as in [Waits](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a371bc595e468585fbe35d7f7910b2ba26c703b6/new/entropy-geometric-frontier-20261228/centre/Waits.md).

## 3. Exact minimum repair

### 21C.1 · Linear certificate for the private bit

[autonomy.py](autonomy.py) derives the constraints from the original fibres. For each $i<j$ with $t_i=t_j$ append the first equation if $L_i=L_j$ and always append the second.

$$
z_i+z_j=1,\qquad z_i+z_j+z_{Di}+z_{Dj}=0.
$$

The first separates unresolved pairs. The second is equivalent to private reuse because D permutes the cases and the bit equality relation therefore transports both ways. This is the general bit theorem of [21.5](REPORT.md). The 125 equations have rank 42, hence $2^{22}$ possible bit tables. Each system entry stores a 64-bit coefficient mask and right-hand bit. The XOR of zero-based rows

    0 2 5 6 7 12 14 15 17 18 19 30 31 32 37 38 41 42 43 54 66 67 68 80 81 83

gives $\sum_x z_x=1$. Thus every valid bit has odd support and full degree six. All proper monomials on the complete cube sum to zero. A circuit with k paid products has degree at most $k+1$. Treat product outputs as fresh variables in an affine output and eliminate in reverse order. After multilinear reduction a single substitution raises degree by at most one. This proves the five-product lower bound against arbitrary sharing.

An affine transition on $(t,z)$ must have coefficient one on z. The pair 0,51 is fixed, split and has the same tag. Thus $z+zD$ must belong to the affine span of t. Append equations obtained by pairing this requirement with every vector in a basis of the annihilator of that span. Rows 53,56,66,81,137,141,145,149 of the resulting system sum to $0=1$. The [replay](autonomy.log) checks the exact certificates. This proves at least one update product even allowing a different feasible bit.

**Witness.** Let [m] be the XOR selected by mask m in the ordered bank $(x_0,\ldots,x_5,g_0,\ldots,g_3,1)$, referencing only earlier names. The winning private bit is

$$
\begin{aligned}
g_0&=[4][50],&g_1&=[70][71],\\
g_2&=[249][1204],&g_3&=[307][42],\\
z&=[1006][268]+[704].
\end{aligned}
$$

On all attained private states it updates by

$$ z'=z+(t_1+t_2)(t_0+t_1+t_3)+(t_1+t_2). $$

The linear tag transport exists because $\ker F$ is D-invariant. Applying FD to representatives $1,4,8,16$ gives $8,4,2,5$. The native update emits $(t_3,t_2,t_1+t_3,t_0)$ and checks all four components. The search first required the increment to lie in the span of quadratic tag monomials and eliminated the bit equations. [solve.cpp](solve.cpp) makes seeded choices of four products, then solves a linear system for a final product with one chosen factor and an XOR correction. The saved discovery at trial 142784 is replayed from scratch. Exhaustiveness of that search is unnecessary. The winning masks and their evaluations are the positive certificate. The lower bounds apply to every solution, including those skipped by discovery.

**Controls.** A second five-gate solution in `controlGates` needs two update products. In the order $(t_0,t_1,t_2,t_3,1,h_0,h_1)$ take $h_0=[12][10],h_1=[62][9]$ and increment [106]. On source indices 0,2,4,6,8,9,12,13 the next bit sums to one while all monomials through degree two of the available private inputs sum to zero. No one-product update fits even just the attained states. Its bit table is supplied to the native **update** control. The primary five-gate solution runs literally from the raw six bits.

**Clarification of the peer count.** Every tag except six requires two private colors. Tag six may use one. Thus 31 is exact as a minimum. It is not forced for every feasible bit with this very same public partition. In the optimum just constructed, toggle z on inputs 12 and 63 only. Tag six now alternates and the four public labels there are distinct, so recovery still works. All other tag cycles are untouched. The private partition has 32 classes. Native `compile` checks 31 on both costed codes and 32 on this reversal. The extra membership column in the 32-case control is supplied solely to test the partition claim. No price is attributed to acquiring it.

The [orbit realization](Orbit.obl) uses the peer's eight-slot coding $(\operatorname{bit}_0(D^j x))_{j=0}^7$. All 64 words have distinct codes and $D^8=I$. The zero and common-mark slots have vanishing comparison, so the seven adjacent braids implement a left rotation. This is a conjugate test of the projected transition. [Report 19's source](../joint/Seam.obl) handles the five original installed turns and clean ingress.

![Private word and transition](figures/orbit.png)

### 21C.2 · A complete acquisition census for the pulse

[The replay](tape.py) generates the 512 keys from the original ordered inputs. For an affine bank with kernel H, the exact feasibility test is

$$ H\cap\{K_i+K_j:i\not\equiv j\bmod128\}=\varnothing $$

where plus inside braces now denotes XOR. There are 4060 forbidden vectors out of 4096. Starting with zero, add one of the 35 nonzero safe vectors, retaining a span only when its new coset also avoids the forbidden set. Deduplicate by reduced binary basis. Every admissible subspace occurs, since every flag within it has admissible prefixes. Counts by dimension are 1,35,25,4,0. The dimension-three bases are

    (1,4,64)   (1,32,2048)   (1,64,2048)   (32,512,2048).

Each drops three coordinates. Thus up to output basis, constants and redundancy the only minimum masks are 1503,1982,2014,4026. Every one attains all 512 nine-bit strings. All its linear recodings of full rank give the same degree filtration by affine substitution both ways.

**Degree obstruction.** Form all monomial columns through degree d. Intersect their span with the subspace invariant under translation by 128, by eliminating the shift differences while carrying the originals. This is exactly the space of allowable degree-bounded outputs. Its joint evaluation is the finest partition by such outputs. The following data show dimension and number of separated residues.

| d | Each minimum bank | All 12 inputs |
|---:|---:|---:|
|1|1 / 1|1 / 1|
|2|1 / 1|1 / 1|
|3|1 / 1|2 / 2|
|4|8 / 8|27 / 128|
|5|17 / 124|128 / 128|
|6|92 / 128|128 / 128|
|7|128 / 128|128 / 128|

At degree five the least surviving pairs in mask order are (10,90), (8,88), (9,89), (7,87). No number of degree-five wires suffices on these banks. For all twelve the degree-four assertion uses 27 directions including one and imposes no width constraint. At degree three only two residues by name are distinguished.

**Achieving seven bits and degree six together.** Index the truth table by the nine-bit key. An output depends only on residue if specified by a vector of 128 bits. The coefficient of monomial m is the sum of entries at submasks of m. Kill coefficients of degree above six. The resulting 36 independent equations on residue values apply separately to every output. Retain the four low residue bits. For outputs five and six use linear forms in the three high bits chosen separately over each low nibble. Substituting the 48 coefficients into the equations leaves dimension twelve. Enumerate this space, selecting a pair whose two forms are independent at each nibble. This gives 64 pairs of residues. For the final bit append one separation equation per pair to the original 36 and solve. [Exact source data](tape.json) give both chosen forms and the last bit for each bank. The replay checks the bijection, all coefficients, and the round trip. The degree profiles are 4,4,4,5,6,6,6. The general degree test alone would not have certified minimum width.

**Actual price and a general bound.** For any exact record encoding 128 distinct states the output coordinates span at least seven dimensions modulo constants, by cardinality. On a minimum bank every nonconstant linear combination of the output functions has degree at least four. The first two paid gates together with the raw columns have degree at most three. Thus at least seven more productive directions are necessary, so $k\ge9$. Generally, if nonconstant invariant signals start at degree d, and the code distinguishes r classes, then $k\ge d-2+\lceil\log_2 r\rceil$ for $d\ge2,r>1$. For the full 12 sensors only one nonconstant direction is available through degree three. It is the exceptional four-position pulse at residue 55 up to complement as in 42b. A seven-bit bijection has every nonconstant linear combination balanced on residues. Thus even there the seven-bit encoder must use at least nine gates.

For an explicit upper bound split input variables in two groups. Compute both nonconstant monomial bases, paying $2^a+2^b-a-b-2$ gates. For each left nonconstant monomial collect the right nonconstant coefficient vectors of all outputs. Multiply the left monomial once by each basis element of this row space. XOR recovers all requested mixed contributions. For this restricted scheme each left monomial needs at least that rank by projection onto its own coefficients. The script optimizes over all ordered nontrivial splits for the exhibited codes. It also checks the direct shared monomial construction as an independent upper bound.

| Mask | Direct load | Factored load | Direct update | Factored update |
|---|---:|---:|---:|---:|
|1503|440|108|96|30|
|1982|441|108|84|29|
|2014|430|108|85|30|
|4026|448|108|89|29|

[Tape.obl](Tape.obl) executes the first row on all 512 phases. The update uses only the seven emitted bits and a declared unit. The checker counts 138 products overall. Native joint coverage is checked both ways, every resulting bit is tested against the next phase, and the pulse is forced at each of the 128 names. First-appearance indices in `force` are residues because labels form a permutation. Prefixes and current index are never decoder inputs. The program's displayed verification arrays are outside the formation cut.

![Chronological quotient degree and construction](figures/tape.png)

## 4. Next irreducible reduction

The E6 bit price is exact on the sealed cut. The tape's affine acquisition rank, least degree on every minimum bank and minimum final width are exact. The tape's unrestricted number of gates for loading and for updating among all seven-bit namings remains open. A known phase index would bypass the acquisition problem entirely. A physical residence, the act of taking adjacent samples and authentication of their order remain separate premises.
