# How much memory can stay invisible under repeated actions?

[Report 25](README.md) · [Exhaustion](dynamics.py) · [Exact counts](dynamics.log) · [Menu data](menus.json) · [Lean scope](lean/Scope.md)

## 1. The weakest conditions

The [midnight criterion](../history/README.md) is to test two cases with an identical retained reading against each required continuation. For deterministic maps on a finite space, record $R$ carries its own updates precisely when every $R\circ T_a$ is constant on $R$-fibres. This includes every legality flag that the experiment asks to preserve. Necessity uses a one-letter continuation, sufficiency follows by induction. Any other response must itself factor through the new record. With no fixed future rule even a complete state cannot specify which actor will occur.

Let $\Phi(x)$ give all future record answers from $x$, including the current value. The least extra alphabet has size
$$
 \max_r|\{\Phi(x):R(x)=r\}|.
$$
Injectivity within a fibre is necessary. Index these future rows separately in each fibre. Prefixing the future arguments supplies deterministic updates. For surjective letters their induced maps are surjective on a finite set, hence permutations. [Lean](lean/Action.lean) checks this exact criterion. To predict an external query without record updates, count its distinct answers in each fibre instead. To reconstruct a past spelling, count the spellings. The three problems have different target rows.

If a supplied law has full support, this same necessity can be measured by adding the conditional variances of a separating list of binary future responses, with any strictly positive coefficients. The sum vanishes iff the responses all factor. A missing distinction at a zero-weight case must still be tested separately. With a supplied stochastic transition the corresponding one-step criterion for the *observed* chain for every starting distribution is equality of each probability of moving to each record cell on each input fibre, for each command. Compare point starts and iterate by conditioning. For a single prior only, cancellations can weaken that test.

## 2. Keeping a sign maximally hidden at every later reading

Now ask the complementary question. At a fixed active address let phase $i$ range uniformly over the 512 positions of [the actual trace](../cycle/winner.txt), with $s_i$ the bit, and let $Z$ be an additional record of the initial word. This uniformity is the counted conditional law. We ask whether knowing $Z$ changes the future sign distribution for **any specified common script**. No script is sampled. Each script is chosen in advance. A sequence of observations with a decision between them is a different experiment.

For a record kernel $K(z\mid i)$ and a family of event indicators $f$, the exact criterion is
$$
 \sum_i K(z\mid i)(f(i)-\overline f)=0
 \quad\text{for every }z,f.
$$
This follows by multiplying conditional probabilities by the mass of $z$. It applies to whole transcript events if those are what the device reveals. In this section tests are defined by one terminal window of consecutive signs. Deterministic records have indicator columns. For a single fair bit the criterion means that each positive row still has $A=0,D=I$ locally. By [Appendix A](Extrema.md) it is also exactly preservation of the global scalar crossing under that refinement, with the original flats fixed.

Let $l=1,\ldots,9$. Allow any number of block advances before reading one $l$-window. Every window has entropy $l$ before adding the record. The following is the **entire** answer for the prescribed trace.
$$
\begin{array}{c|rrrr}
 l&1&2&3&4\text{ through }9\\ \hline
 \text{rank including constants}&481&505&511&512\\
 p_l&32&8&2&1\\
 \text{maximum retained bits}&5&3&1&0
\end{array}
$$
The admissible columns are exactly the functions of $i\bmod p_l$. In particular this bounds arbitrary deterministic records, without assuming their own dynamics. The residue itself attains the bound and updates by cyclic increment. A random kernel satisfying the same test factors through this residue and has mutual information at most $\log_2 p_l$. Independent noise can of course enlarge its alphabet.

**Proof.** For each possible window form its indicator around the cycle. The real span of all translates contains exactly the frequency spaces on which some indicator has nonzero Fourier coefficient. This follows by diagonalizing the cyclic shift over the complex numbers and taking conjugate pairs. Order $p=2^j>1$ is absent iff for every window the counts on each residue modulo $p$ equal the counts on the residue displaced by $p/2$. Indeed reduction of its integer polynomial modulo $X^{p/2}+1$ gives exactly these differences. The polynomial is irreducible by Eisenstein after shifting by one, so a single primitive zero suffices. The [integer check](dynamics.py) finds absent orders
$$
 \{2,4,8,16,32\},\quad\{2,4,8\},\quad\{2\},\quad\varnothing
$$
respectively. Together with constants these frequency spaces are exactly the functions of the stated residues. This proof applies to any power-of-two trace. For another trace the absent orders need not form an initial segment.

This is a loss of available memory through *joint* observations. Balanced individual bits alone do not imply a uniform window. The equivalent test of conditional balance of every nonempty XOR follows by character inversion, also [checked in Lean](lean/Scope.md). No one parity can be omitted for arbitrary response laws. Tilting the uniform law by $1+\epsilon\chi$ for the omitted character preserves every other test.

## 3. A control can erase all permission to remember

Add a menu of permutations of the same phases before the terminal window. Include the advance. For each assignment $Q_i$ of a raw code to phase $i$ consider the pulse
$$
 \pi_v(i)=Q^{-1}(Q_i\mathbin{\oplus}v)
$$
for an odd mask $v$. On raw words it is exactly one effective fixed leaf sum. On prepared states it is an additional implementation obligation, treated in [Appendix E](Control.md).

The weakest test still uses all pulled-back indicators. Its solution space is the intersection of all permuted copies of the old solution space. Indeed these are exactly all common-script tests with any final delay. Finite permutations generate a group even if only positive words are used. Each old space here is a unital algebra of functions of a partition, so the intersection is also a partition algebra. Explicitly, take the equivalence relation generated by all the corresponding within-cell equalities. Its classes are permuted by the whole group. Invariance under the cyclic advance forces a partition into cosets of a subgroup, since the class of zero is closed under differences.

Consequently replace $p_l$ by the **largest divisor** $p$ of $p_l$ on which every supplied control descends. For a single pulse test precisely
$$
 i\equiv j\bmod p\quad\Longrightarrow\quad
 \pi_v(i)\equiv\pi_v(j)\bmod p .
$$
Conversely any such partition remains admissible under all words, proving sharpness. This argument does not assume that the original record tracks its own evolution.

For the single terminal sign the [complete menu test](physical.py) gives the following results on each address.

* With the prescribed assignment, 252 pulses leave only the constant record, two leave parity and two allow 16 residues.
* With the optimized assignment, 128 pulses leave only the constant record and 128 allow 16 residues.
* For the original $e_9$ pulse ($v=1$), the prescribed assignment gives only the constant record. The optimized assignment gives 16 residues, with the pulse toggling the low phase bit modulo 16. For windows of lengths two and three this becomes eight and two respectively. Four suffice to exclude every nonconstant record even without pulses.
* With all odd pulses either assignment leaves only the constant record. With no pulses but the **same raw record required to work on both assignments**, the answer is again constant. The bipartite graph connecting their two mod-32 labels at each raw code is connected. A common column must agree along every edge. This also excludes a nonconstant column at every smaller allowed modulus.

The one-sign result is compatible with a completely different cost for predicting *every actual answer*. For one known assignment all phases have distinct nine-bit responses, requiring nine bits per address or eight besides the present sign. For a uniform phase the largest invisible record at one sign leaves only four further bits to identify the phase. Every fixed future date still carries one full conditional sign bit given those five retained bits. The four-bit *joint window* criterion has already forced the retained record to be trivial. These conclusions concern the same trajectory at the same weights.

## 4. Static maxima need not be executable factors

For the sign alone the largest invisible phase record has 32 values. In either raw assignment computing it from a fixed panel of affine questions requires all nine independent bits. In fact the common kernel must be contained in the periods of the desired label as a function of the raw code, and any such kernel works. [All 511 nonzero directions fail](dynamics.log). On the loaded state these five bits are linear readings, since every function of the opposite-pair residue is a shift-space reading. This difference is a concrete use of the extra carrier.

At the one-address optimum in Appendix A the cell sizes are 255 and 257. A permutation inducing an update on that two-cell quotient must fix both cells by size, impossible for a transitive cycle. At the packet optimum every cell has size 128 or 256. A transitive factor can have only equal sizes, hence would have to be phase modulo four or two. Both factors have balanced signs and cannot have the optimizing biases. Thus **no maximizing refinement in either finite optimization updates by itself under this advance**. Equilibrium of a conditional entropy functional is weaker than reusability.

In the other direction an autonomous refinement of the address for the single cycle must be a residue factor. Among them the crossing survives exactly up to 32 labels. At 64, 44 rows remain balanced while twenty have signed imbalance four in eight. The [fixture](dynamics.json) includes all ten possible sizes, the exact residual $64U-3t^2$ and all signed row sums.

## 5. What does entropy favor if the record must update itself?

Keep the advance. Every deterministic refinement of the address which updates itself on every step is a cyclic residue, up to renaming. Indeed if a pair is identified, all its translates remain identified. The following sharp results use **the same objective** $S+C$ as Appendix A, with no preference for the number of labels.

**One address.** For modulus $p$ the mean defect $u$ and the sum in bits are as follows. Write $c=(44+20g(1/2))/64$.
$$
\begin{array}{c|c|l}
 p & u & S+C\\ \hline
 1,\ldots,32\text{ (powers of two)}&1&1\\
 64&59/64& f(59/64)+c\\
 128&3/4& f(3/4)+3/4\\
 256&1/2& f(1/2)+1/2\\
 512&0&1
\end{array}
$$
Read the biases by summing each residue in the trace. At 128 and 256 every row is either fair or pure, so $C=u$. The three interior sums lie in $(1.082062,1.082063)$, $(1.104578,1.104579)$ and $(1.100876,1.100877)$ respectively. The [integer certificate](autonomous.py) uses the series in Appendix A up to degree 199, bounding the tail before division by $\ln2$ by $x^{200}/(400\cdot399(1-x))$. The winner is **phase modulo 128**. Equal variance at 256 loses because conditional entropy hits its lower bound.

Include any one odd pulse. Neither 64 nor 128 survives on either chart by the [descent tests](menus.json). Hence 256 is uniquely best when available, otherwise every surviving factor ties at one bit. This gives respectively one win and 255 ties over the prescribed menus, 128 wins and 128 ties over the optimized menus. For several pulses intersect the allowed sets.

**All 294 names.** Allow different moduli at every address. From the table every local conditional entropy is at most $1.03u$. The same bound holds after averaging, since the inactive terms vanish. But $-f'(36/49)>1.07$ by the first 24 positive terms of the derivative series. Therefore
$$
 S+C\le f(36/49)-1.07U+1.03U .
$$
Full disclosure attains $f(36/49)$. It is the **only maximizing partition**, because only modulus 512 has zero defect. This remains true under any additional permutations within addresses. Requiring the old scalar crossing instead leaves all feasible factors through modulus 32 tied. The weights and the question matter even after fixing the motion.

**The exact hidden cost of retaining a static optimizer.** If a larger state carries one of Appendix A's maximizing displays and updates under advance, its future rows must distinguish every phase. At one address the 255-word cell cannot be a union of even-sized residue classes. At the packet optimum each local defect is $1-(55/64)^2<1/2$. Any display factoring through a proper residue has defect at least $1/2$ by the table and conditional orthogonality. Consequently the least additional alphabet at one address has size 257. On the packet it has size 256 if any orientation is left unsplit and 128 if all are split. Full phase indexed within the displayed cell suffices for reversible updates. These lower bounds persist with additional controls.
