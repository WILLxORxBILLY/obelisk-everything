@correction|Portfolio correction|What the ranking missed
# Three entries, one question

What does a record have to preserve when the next question is chosen later?

**Page 158 of the research register** put MS131, “P versus NP through orthogonality,” in the archive. Two P vs NP histories in the earlier GrandFinal index contained only metadata, covering 383 and 481 positions. That index could never certify full coverage.

**Page 195** separated P07 (which differences occur) from P08 (how much information the record carries). The first went to the archive. The second went to Wave 3. The separation between their answers is the interesting part.

<div class="accent"><b>Revised decision</b><br>Put all three in the foundations chapter with the detector and memory results. Lead with the sharp information bounds. Treat the complexity equivalence as the test of what those bounds can prove.</div>

The 50 rankings assessed publication prospects. They missed part of the mathematical argument. B03a’s technical ranking is unaffected by this correction.

@memory|One question, many futures|How one bit forces 16 records
# One bit, sixteen records

Over a binary vector space let $B$ be nondegenerate and alternating. A turn about $q$ sends $x$ to $x+B(q,x)q$. The detector reads $B(j,x)$. Store a record before choosing any word of up to $h$ turns, including the empty word.

Connect the root $j$ and allowed axes wherever $B(u,q)=1$. Let $L_h$ span the vertices within $h$ steps of the root. On the full space, even for arbitrary deterministic encoding,

$$M_h=2^{\dim L_h}.$$

Pulling a reading back through one turn adds $B(u,q)B(q,x)$. Induction gives exactly the stated span. Two inputs agree on all future answers precisely when their difference lies in $L_h^\perp$. Count its cosets. On a restricted domain count only occupied cosets.

<div class="accent"><b>Four basis vectors with all distinct pairs positive</b><br>Take j = A+B+C. The reading is d. Turning D exposes total parity. A then D exposes a, and likewise for b and c. Depths 0, 1 and 2 require <b>2 → 4 → 16</b> records.</div>

Every fixed word still asks a linear question. The exponential is a cost of reuse.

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

The shortest chain of width $d$ has $2^{d-1}$ points and attains the minimum. A $d$-point antichain attains the maximum. The same proof works for optimal unrestricted fixed width.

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

Lean 4.36.0 recompiled the detector chain, cover, ideal lemmas and StandardComplexity with existing imports. Kernel replay passed on the four central modules. I checked 21 declarations and their axioms. New Lean proofs verify the representative algorithm’s size and survival invariant.

The SAT runtime argument and entropy extrema are written proofs. Direct enumeration checked all 5,231 naturally labelled orders through six points, including optimal affine widths.

@sources|Provenance and priority|Sources and prior art
# What was already known

The full-support problem is a coding-theory critical exponent. See [Johnsen, Shiromoto and Verdure (2015)](https://arxiv.org/abs/1505.05628). The description of convex sets by nested ideals already appears in [Szczesny (2010), p. 4](https://math.bu.edu/people/szczesny/Papers/PreLieIncidenceCategoriesTrees.pdf#page=4). The projection correction uses classical [dual total correlation](https://arxiv.org/abs/1809.10272).

The SAT proof belongs to the family of search-tree pruning arguments. [Mahaney (1982)](https://www.sciencedirect.com/science/article/pii/0022000082900022) uses a sparse complete set. [Bova and Slivovsky](https://arxiv.org/abs/1411.5494) use few residual subterms for ordered decision diagrams. Here we preserve existence alone within one layer. External priority for the two extensions has not been established.

### Internal sources

Research Register pp. 158 and 195 · GrandFinal entries 18 and 21 · Critical Cover, Saturation · Consciousness, Critical and Names · Observatory, Binary · Exponential 29199, “Critical differences and entropy of future permissions” · PNP Resume, Orthogonality · PNP Foundations Map §§6–8 · StandardComplexity, PanelEntropy and PanelCost.

<div class="accent">The new Layer proofs check the finite algorithm. They do not assume or establish P ≠ NP.</div>
