@correction|Portfolio correction|What the ranking missed
# Three entries, one question

What does a record have to preserve when the next question is chosen later?

**The first register, page 158,** put MS131, “P versus NP through orthogonality,” in the archive. Two P vs NP histories in the earlier GrandFinal index contained only metadata, covering 383 and 481 positions. That index could never certify full coverage.

**Its page 195** separated P07 (which differences occur) from P08 (how much information the record carries). The first went to the archive. The second went to Wave 3. The separation between their answers is the interesting part.

<div class="accent"><b>Revised decision</b><br>Put all three in the foundations chapter with the detector and memory results. Lead with the sharp information and gate bounds. Treat the complexity equivalence as the test of what those bounds can prove.</div>

The revised ranking adds eight entries. F07 is a synthesis. F08 gives a quantitative cost for nonlinear encoding. B03a’s technical ranking is unaffected by this correction.

@memory|One question, many futures|How one bit forces 16 records
# One bit, sixteen records

Over a binary vector space let $B$ be nondegenerate and alternating. A turn about $q$ sends $x$ to $x+B(q,x)q$. The detector reads $B(j,x)$. Store a record before choosing any word of up to $h$ turns, including the empty word.

Connect the root $j$ and allowed axes wherever $B(u,q)=1$. Let $L_h$ span the vertices within $h$ steps of the root. On the full space, even for arbitrary deterministic encoding,

$$M_h=2^{\dim L_h}.$$

Pulling a reading back through one turn adds $B(u,q)B(q,x)$. Induction gives exactly the stated span. Two inputs agree on all future answers precisely when their difference lies in $L_h^\perp$. Count its cosets. On a restricted domain count only occupied cosets.

<div class="accent"><b>Four basis vectors with all distinct pairs positive</b><br>Take j = A+B+C. The reading is d. Turning D exposes total parity. A then D exposes a, and likewise for b and c. Depths 0, 1 and 2 require <b>2 → 4 → 16</b> records.</div>

Each fixed word asks a linear question. The exponential is a cost of reuse.

@cover|Critical binary exponential|Why every nonzero report appears
# The other exponential

Let $W$ be the distinctions to detect. Assume allowed binary tests are XOR-closed. A cover sends no member of $W$ to zero. If the minimum cover width is $d$, then

$$\min_{\text{covers }R}|R(W)|=2^d-1.$$

If a nonzero report $v$ is absent, quotient by the line it spans. Only zero and $v$ now map to zero. All new coordinates are XORs of old ones. Repeat until every nonzero report appears. At minimum width this must already hold.

### Eight positions

Even subsets modulo complement give six dimensions. I checked which of 2,825 linear kernels avoid the required differences.

<div class="grid"><b>Detect against zero</b><b>Bits</b><b>Optima</b><span>28 exchanges</span><span>3</span><span>30</span><span>35 balanced splits</span><span>4</span><span>56</span><span>All 63 differences</span><span>6</span><span>1</span></div>

The three bits detect every exchange. They need not identify which exchange occurred.

@seven|The decisive example|Seven states and four different counts
# Seven states are enough

Put $L,R$ below both $B,C$ with no other comparisons. Activate each point independently with probability ½. Record the activated points and everything below them. This set is called an ideal.

<div class="grid two"><b>Quantity</b><b>Exact value</b><span>Distinct ideals</span><span>7</span><span>Distinct XOR differences</span><span>16 incl. zero</span><span>Affine width</span><span>4 bits</span><span>Arbitrary fixed width</span><span>3 bits</span><span>Shannon entropy</span><span>2.5 bits</span></div>

If both upper points are off, four lower subsets occur with probability 1/16 each. Otherwise the three nonempty upper choices each have probability 1/4 and force both lowers on.

Every nonzero difference occurs. Any affine compression would lose one. Yet one OR is enough for an optimal three-bit code,

$$(L\oplus B,\;R\oplus C,\;B\lor C).$$

A zero flag leaves the lower bits unchanged. A one flag means both lowers are on, so complement the first two bits to read the uppers.

@height|Order ideals · P07 + P08|Exact bound at full affine width
# When every bit is forced

For a finite order on $m$ points, the XORs of two ideals are exactly the order-convex subsets. Intermediate points between endpoints must stay in the difference. Conversely, subtract a convex set from its downward closure to get a second ideal.

Thus **all differences occur** exactly when no three points form a strict chain. A missing difference permits quotienting out one bit. All states occur only for an antichain.

With one fair independent switch per point, an ideal $J$ fixes every outside bit off and each maximal member on. Interior switches are free. If $a_x$ counts points strictly above $x$, then

$$H(J)=\sum_x2^{-a_x}.$$

A bit is fixed exactly when nothing above it is active. Sum the probabilities of being fixed.

<div class="accent">At full affine width m, the exact minimum is</div>

$$\min_{1\le b\le m}\{b+(m-b)2^{-b}\}.$$

With $b$ maxima, every other point has at most $b$ above it. Put all others below all maxima to attain equality. This minimum grows as $\log_2 m+O(1)$.

@bound|Extension · written proof|The sharp bound without a height limit
# Below two bits

**For a nonempty finite order with independent fair activations, entropy is below two bits exactly for a chain.** This yields a sharp bound when the optimal affine width $d$ is fixed and the number of points may vary.

Order the $m$ points from top to bottom. Point $i$ has at most $i-1$ above it. Hence

$$H\ge\sum_{i=1}^m 2^{1-i}=2-2^{1-m}.$$

In a nonchain one term increases by at least $2^{1-m}$, reaching two. A chain attains equality in the displayed bound.

A chain has $m+1$ prefixes. Its optimal affine width is $\lceil\log_2(m+1)\rceil$. Assign the prefixes distinct labels starting at zero. Choose each matrix column as the XOR of consecutive labels. The columns telescope.

<div class="accent"><b>Sharp range for every d ≥ 1</b></div>

$$2-2^{\,1-2^{d-1}}\le H(J)\le d.$$

The shortest chain of width $d$ has $2^{d-1}$ points and attains the minimum. A $d$-point antichain attains the maximum. The result also holds for optimal unrestricted fixed width.

@gmodel|The cost of compression|From exact bits to paid gates
# What one AND buys

In a complete two-level order, put each of the lower points below each upper point. Centre its indicator vectors by flipping all lower coordinates. Relabel the sides so $a\ge b\ge1$. The set of valid inputs becomes

$$S=(\mathbb F_2^a\times 0)\cup(0\times\mathbb F_2^b).$$

It has $2^a+2^b-1$ states. It fills the difference space. Affine encoders need $a+b$ bits. Arbitrary fixed-width encoders need $a+1$. Both bounds are sharp.

Charge one unit per binary AND in a common straight-line encoder. XOR, constants and reuse are free. Require injectivity only on $S$. What happens off $S$ is irrelevant. The decoder is unrestricted. If $m$ bits are emitted, write $s=a+b-m$ for the saving.

<div class="accent"><b>For s positive, k AND gates imply</b></div>

$$s\le 2k-1,\qquad k\ge\lceil(s+1)/2\rceil.$$

With just one parallel AND layer, the stronger bound is $s\le k$. Two sequential ANDs can save three bits.

@glower|Lower bound · written proof|Why a shared circuit matters
# Count the last gate once

For a common encoder $F$ consider the Boolean function

$$D(u,v)=\prod_{i=1}^m(1+F_i(u,0)+F_i(0,v)).$$

It equals one only at the origin. Its unique multilinear polynomial is the product of all $a+b$ complemented variables and has degree $a+b$.

Treat the outputs of ANDs as new variables. Every output is now affine. Because the two evaluations use the same wiring, each factor sees each pair of gate variables only through its XOR. Before substitution the product has degree at most $m$.

If there is no AND, this already forces $m\ge a+b$. Otherwise reduce powers of the **last gate difference** to one before expanding it. Each monomial contains at most one copy of its two evaluations. Substituting the product of its two affine inputs increases degree at most once.

Eliminate the remaining gates backwards. Each has two copies. Reduce powers before every substitution. Each copy costs at most one degree. Hence

$$a+b\le m+1+2(k-1).$$

@gdepth|Depth and width|Where the bound becomes exact
# Two sharper regimes

**One parallel layer.** No AND uses the result of another. Every gate difference is quadratic in the original bits. Regard all $k$ differences as single variables, reduce repeated factors, then substitute. Degree increases by at most $k$. Thus $s\le k$.

**One extra bit after paired XORs.** Emit $u\oplus\iota(v)$, with $\iota$ the zero-padding inclusion into $a$ bits, and one additional flag. Only pairs with $u=\iota(v)$ remain to separate. The XOR of the two flag evaluations must equal the OR of the $b$ matched bits. Its degree is $b$.

Each flag evaluation has degree at most $k+1$ by the same backward substitution. Their sum cannot exceed it. Consequently $k\ge b-1$. A flag equal to the OR of the second input block attains this.

<div class="accent">This second minimum assumes the specified first a outputs. At arbitrary output widths the universal bound still applies. There is no general proof here that every best encoder has this form.</div>

@gparity|Optimal width · written proof|The missing output fixes the gate cost
# One missing word

**For two levels of equal size $b$, every minimum-width encoder costs at least $b-1$ ANDs. An OR flag attains it.** All $b+1$ outputs may be chosen freely.

There are $2^{b+1}-1$ states. So exactly one output word $w$ is missing. Write $p=F(0,0)$. If $k<b-1$, each output coordinate restricted to either $b$-dimensional side has degree below $b$. Every monomial then omits a variable and occurs an even number of times. The XOR over each side is zero.

When the two lists are joined, the origin is counted twice. Counting it once gives total XOR $p$. But XOR over the entire output cube of dimension $b+1\ge2$ is zero. Removing the missing word leaves total XOR $w$. Therefore $p=w$, an impossibility.

<div class="accent"><b>The ten-coordinate example</b><br>Six output bits require exactly four ANDs. Seven output bits require exactly two. Giving the encoder one more bit halves the optimal nonlinear work.</div>

The argument uses equal side dimensions. For unequal levels there are several missing words, and the same inference does not follow.

@gcode|Two sequential gates · Lean|A 63-state witness
# Ten bits become seven

Take $a=b=5$. On the permitted inputs at most one of $u,v$ is nonzero. Number the coordinates $x,y,z,w,t$. Output the five paired XORs, then the two flags below. All operations are binary, and addition is XOR.

$$g=(u_y+v_z)(1+u_x+v_w)$$
$$h=(g+u_x+u_w)(1+u_t+v_z)$$
$$\text{flags}=(g+u_x,\ h+u_t).$$

Within each side, the first five outputs recover the input. Across sides, only equal five-bit words can collide. Call their common coordinates $x,y,z,w,t$. Set $P=x\lor y$. Equal first flags require

$$P=z(1+w).$$

The right second flag is zero because $z(1+z)=0$. The left second flag is $(P+w)\lor t$. Since $P+w=z\lor w$ under the collision condition, the second equality forces $z=w=t=0$, then $x=y=0$.

<div class="accent"><b>Exact cost at width seven</b> is two sequential ANDs. Two parallel ANDs cannot do it. The preceding parity argument fixes the six-bit cost.</div>

@gcheck|Results and limits|Where the generalization stopped
# An honest upper bound

For $a+c$ outputs, $1\le c\le b$, let $s=b-c$. Keep all $a$ paired XORs. A block of five matched coordinates uses two flags and two gates, saving three bits. A block of $r+1$ coordinates uses one OR flag and $r$ gates, saving $r$ bits. For unused coordinates give the second side verbatim.

Choose $q$ five-coordinate blocks, put $r=s-3q\ge0$, and require $2q+\mathbf1_{r>0}\le c$. The construction costs $s-q$ ANDs. The blocks must all use the same active side.

<div class="grid four"><b>a=b</b><b>Bits</b><b>Lower</b><b>Built</b><span>2</span><span>3</span><span>1</span><span>1</span><span>5</span><span>7</span><span>2</span><span>2</span><span>7</span><span>10</span><span>3</span><span>3</span><span>10</span><span>14</span><span>4</span><span>4</span><span>5</span><span>6</span><span>4</span><span>4</span></div>

The degree bound matched 100 of 156 tests. Parity adds nine more. An attempted recursive extension lost a state at $a=b=7,c=3$. The working encoder uses independent blocks. For unequal levels 6 and 5, seven bits still cost three or four gates by these arguments.

@entropy|Orthogonality and entropy|Which entropy is being measured?
# Two perpendiculars

For weighted signs $u,v$, let $q$ be their probability of disagreement. Since $E[uv]=1-2q$, the disagreement carries one bit precisely when the signs are orthogonal.

Now take **two equiprobable inputs with opposite target labels**. On that pair a sign reading is either constant or balanced.

<div class="grid three"><b>Reading</b><b>Revealed</b><b>Residual</b><span>Same on both</span><span>0 bits</span><span>1 bit</span><span>Different</span><span>1 bit</span><span>0 bits</span></div>

A constant reading is perpendicular to the contrast $(1,-1)$. A balanced reading is perpendicular to $(1,1)$. The first misses the distinction. The second resolves it.

### Why averages can hide the problem

On uniform $n$-bit inputs, ask for the first bit. Keep all inputs distinct except merge the all-zero string with the string having just its first bit set. The residual entropy is exactly $2^{1-n}$ bits on average and **one full bit** on the worst opposite pair.

Exact recovery requires zero on every such pair.

@dtc|The correction term|When influence overstates entropy
# Counting a bit twice

For independent input bits with probabilities $p_i$, output $Y=f(X)$ and flip sensitivities $I_i$ (the probabilities that toggling bit $i$ changes the output), the exact identity is

$$H(Y)=\sum_i h_2(p_i) I_i-\mathrm{DTC}(X\mid Y).$$

Conditional dual total correlation is

$$H(X\mid Y)-\sum_i H(X_i\mid X_{-i},Y).$$

Once the other inputs are fixed, the output either reveals bit $i$ or ignores it. Thus each subtracted term is $(1-I_i)h_2(p_i)$. Independence and determinism give the identity.

For distinct switches generating an ideal, the conditional input is a product on a subcube. The correction vanishes. Two fair causes producing the same event by OR have total influence 1 and entropy $h_2(1/4)\approx0.8113$ bits. The difference matters.

<div class="accent">For a one-hot output vector, the expected squared residual after projection onto all inputs except i is 2pᵢ(1−pᵢ) Iᵢ. This is the precise link to orthogonal projection.</div>

@equality|When the correction vanishes|Which outputs preserve the sum?
# The equality case

For independent full-support binary inputs, equality between entropy and weighted sensitivity holds **exactly when every occupied fibre is a subcube**. Each output fixes some coordinates, leaving the others unrestricted.

Expand conditional joint entropy by the chain rule. Each term is at least its version conditioned on every other coordinate. Equality forces equality term by term. Put each coordinate first in turn. Given the output, each is independent of all the others jointly. Factor off coordinates one at a time.

The resulting product distribution has rectangular support. Full support makes that rectangle the entire fibre. Conversely, conditioning a product law on such a rectangle retains independence.

For Boolean output, two nonempty proper subcubes covering the cube must be opposite halves along one coordinate. Only constants, coordinates and their negations attain equality.

<div class="accent">All 65,536 fair four-bit truth tables were checked. Exactly ten give equality. The proof above allows biased full-support inputs.</div>

@pnp|Uniform computation · MS131|What P orthogonal to NP means
# The order of quantifiers

Every fixed pair of distinct strings can be separated by a polynomial-time singleton test. The pair has to move.

<div class="accent"><b>P ≠ NP if and only if</b> some NP language has a sequence of input pairs with opposite labels such that every fixed polynomial-time Boolean test eventually agrees on the pair. Each test may have its own cutoff.</div>

Enumerate the countable family of P tests. If some finite list of tests determines the target, a fixed Boolean truth table decodes it in polynomial time. Otherwise choose a collision for each longer prefix. Conversely a target in P would itself separate every pair.

For an NP-complete target, P = NP exactly when some finite panel leaves **zero worst-pair entropy** across all inputs. Equivalently P and NP then have identical families of eventually blind pairs.

The equivalences leave the existence of such a sequence open. Arbitrary advice by length also breaks the countable exhaustion argument for P/poly.

@layer|Stronger formulation · this review|Two assignments to the same formula
# A more local test

Fix a CNF formula $F$ with an ordered list of variables. At depth $k$, a prefix $a$ fixes the first $k$ variables. Call it live if a satisfying completion exists.

Let $R(F,a)$ be computed uniformly in polynomial time, with polynomially many distinct values **per formula and depth**. Its labels may be different at every layer.

<div class="accent"><b>P = NP exactly when</b> some such record never merges a live prefix with a dead one at the same formula and depth.</div>

**Proof.** Start with the empty prefix. Extend every retained prefix by both bits. Keep one representative per new label and discard the rest. A live parent has a live child, and merging preserves existence of a live node. At the last layer evaluate the actual assignments.

Only polynomially many nodes survive at each step. No decoder of labels is needed. Conversely if P = NP, use the live bit itself as the record.

No compatibility between the labels of parents and children was assumed. The algorithm extends the concrete representatives.

@escape|The strengthened equivalence|One sequence across all records
# How strong is the test?

If P ≠ NP, **one sequence** of same-formula, same-depth pairs can defeat every fixed uniform polynomial-time record with polynomially many values per layer. One prefix is live and one dead in each pair.

Enumerate these records mathematically. The joint record of any finite prefix is still admissible, since a fixed finite product of polynomials is polynomial. The preceding theorem forces a collision. Choose one at each stage. The reverse implication follows by testing the live bit.

### The collision must move into the tree

Let $N$ be the indexed formula size, at least the variable count. For each fixed positive integer $c$, a record can output the whole prefix when $k\le c\log_2 N$ and a dummy symbol otherwise. Another test can brute-force the suffix when at most $c\log_2 N$ variables remain.

Consequently both assigned and unassigned lengths eventually exceed every fixed multiple of $\log_2 N$. This is conditional on P ≠ NP. The enumeration provides no efficient way to find such pairs.

@limits|Proof audit and action|What survives the proof checks
# What I would publish

**First in the foundations chapter.** Combine the graph formula, critical cover, seven-state witness and the two sharp entropy bounds. The comparison of resource measures is the strongest story here. Keep the P versus NP equivalence as a precise limit of the framework.

**Keep the gate lower bound separate.** For a one-bit panel the minimum AND count equals multiplicative complexity. With arbitrary width and free decoding the raw input already suffices. The HC₄ record still gives 9 to 14 ANDs. Exhausting filtered profiles leaves the implication from arbitrary circuits to those profiles to prove.

### Verification in this pass

Lean 4.36.0 recompiled the detector chain, cover, ideal lemmas and StandardComplexity with existing imports. Kernel replay passed on the four central modules. I checked 21 declarations and their axioms. Lean also checks pruning, the scaled entropy threshold, the seven-bit encoder and the missing-word sum identity.

SAT runtime and the entropy extrema have written proofs. Direct enumeration checked all 5,231 naturally labelled orders through six points, including optimal affine widths.

@sources|Provenance and priority|Sources and prior art
# What was already known

The full-support problem is a coding-theory critical exponent. See [Johnsen, Shiromoto and Verdure (2015)](https://arxiv.org/abs/1505.05628). The description of convex sets by nested ideals already appears in [Szczesny (2010), p. 4](https://math.bu.edu/people/szczesny/Papers/PreLieIncidenceCategoriesTrees.pdf#page=4). The projection correction uses classical [dual total correlation](https://arxiv.org/abs/1809.10272).

The SAT proof belongs to the family of search-tree pruning arguments. [Mahaney (1982)](https://www.sciencedirect.com/science/article/pii/0022000082900022) uses a sparse complete set. [Bova and Slivovsky](https://arxiv.org/abs/1411.5494) use few residual subterms for ordered decision diagrams. Here we preserve existence alone within one layer. External priority for the extensions remains unconfirmed.

### Internal sources

Original Register pp. 158 and 195 · GrandFinal entries 18 and 21 · Critical Cover, Saturation · Consciousness, Critical and Names · Observatory, Binary · Exponential 29199, “Critical differences and entropy of future permissions” · PNP Resume, Orthogonality · PNP Foundations Map §§6–8 · StandardComplexity, PanelEntropy and PanelCost.

<div class="accent">The new Layer proofs check the finite algorithm. They do not assume or establish P ≠ NP.</div>


@comparison|External comparison|How much is actually new?
# The priority test

**Circuit cost.** [Find and Boyar](https://arxiv.org/abs/1407.6169) study vector-valued multiplicative complexity. [Braulov et al., 14 December 2026](https://arxiv.org/abs/2612.22834) obtain a lower bound of 1.5n minus a logarithmic term for an explicit scalar family in P. The problem here instead minimizes over all injective encoders on a promised union, at a fixed number of outputs. Neither result by itself implies the balanced optimum.

**Entropy.** The uniform subcube boundary has classical edge-isoperimetric antecedents. See [Ellis, Keller and Lifshitz](https://arxiv.org/abs/1702.01675). Treat the equality calculation as supporting material. The promising paper compares fixed width, fair activations and exact nonlinear cost together.

**Open check.** Search by injective Boolean extensions, almost bijections, partial functions and compression of unions of subspaces before claiming priority. The present searches found no exact match for those joint constraints.

<div class="accent">No inference from this encoder bound to a lower bound for deciding SAT is valid without an additional reduction that preserves costs.</div>
