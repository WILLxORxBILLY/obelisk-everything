# 25.4 · Compiling the frontier without expanding it

## Grammar and symbolic decision

Take n ordered paid actors with quota two each, at least one initially positive. Call the positive set P and its complement N. All distinct actors pair to one, self-pairings vanish. E is a single mandatory stationary refusal after m paid letters, m even, with guard zero there. The paid guard for j at count vector c and paid depth k is
$$
 [j\in P]\oplus(k\bmod2)\oplus(c_j\bmod2).
$$
Only a positive guard licenses payment. Use inversion parity of the paid word. The original Gram case has P equal to A and C, m equal to four. An E miss really consumes a letter. There are no intermediate observations in the atomic context query.

A live fragment has one of five symbols at each paid actor. They are absent, single with first position even or odd, double with first position even or odd. Positions count paid letters from zero in the fragment. A double requires opposite parities at the two positions. Also record the number t paid before its one E or its absence, and the paid inversion bit. Reject extra E, quota violation or impossible parity. This is the first-position version of the [paired reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/986a078bcdcce356377cf79030f1ba26130b0a1c/new/joint-acquisition-frontier/TWO-SIDED-FRAGMENT-REDUCTION-20270101.md). By §25.1, a common successful exterior forces every one of the unsigned symbols and the E offset, and an equal response forces the parity. Conversely those symbols determine all answers. Collapse infeasible keys to denial. Concatenation combines the counts, shifts right-hand positions by the left paid length, checks the repeated-letter parities, shifts E and adds both parities with the crossing term. Test feasibility again. A factor of an impossible fragment can be live, but no larger expression containing the impossible fragment can succeed.

**Finding a context.** In a full prefix, open P minus open N equals paid depth modulo two. The only balanced dead end for finishing has every P closed, no N open and some N unused. Indeed on an odd slot hold an open P through successive unused N open-close pairs, then close one P. At an even slot with open N close one to reach an odd slot. If none is open and an unused N remains, open an unused P. After unused N are exhausted close outstanding pairs in legal alternation and use remaining positive pairs. Reversal of the even-length payment sequence replaces counts c by $2-c$ and preserves the guard law. Thus a start requires no reverse trap on c and the end requires no forward trap. A viable completion after the fragment also proves viability of each intermediate prefix along it.

For a proposed paid starting parity b, a double must start unused and its first slot has absolute parity $[j\in N]$. Each single with relative parity r has starting count $b\oplus r\oplus[j\in N]$, either zero or one. Only absent actors remain free. Choose x open absent P. Balance fixes y open absent N. Choose z closed absent actors in total. This fixes the paid start k. The number of closed absent P lies in
$$
 [\max(0,z-A_N+y),\ \min(z,A_P-x)]
$$
with $A_P,A_N$ the numbers absent. When there are no open actors at start and $k>0$, require at least one closed P. When there are none open at the end and some paid work remains, require at least one P unused there. These change the two interval endpoints to at least 1 or at most $A_P-1$ respectively, when applicable. Used doubles start unused and end closed. Used singles are open at one boundary. Hence these are precisely the two trap exclusions. Choose any surviving integer. For paid length L, E may be inserted with $t=m-k$ when $k\le m\le k+L$. Absence requires $k\ge m$ or $k+L\le m$. Boundary equality permits the exterior to supply E. Construct left and right by the reversed and forward completions, inserting E at its actual cut.

The search takes $O(n^2)$ integer trials per pair of type histograms by varying b, x, z. It returns a context as well as a verdict. Compare disclosed words by scanning, testing viability individually and comparing keys. There is no pairwise domain XOR search here. The decisive additional observation from Blueprint 25 is that one shared success already fixes the required entering comparisons. Computing inversion parity and constructing the exterior by direct scans cost polynomial time, for example $O(n^3)$ with naive trap rescans when choosing each next actor. One can scan at most $2n+1$ valid letters before success or early rejection at an excess letter. Input consumption and verification of the end marker are separate for untrusted streams.

## Counting the actual fibres

**Internal count.** A paid key containing singles and doubles in parity groups of sizes $(s_0,s_1,d_0,d_1)$ is feasible internally only if $s_0-s_1=L\bmod2$. Each double takes one position of each parity. Compute even and odd spelling counts in a canonical labelling where all parity-zero singles precede parity-one singles and the doubles are last. The only orientation adjustment for an arbitrary labelling is the parity of inverted pairs among the singles between the two groups. In fact reordering labels changes inversion parity exactly once per reversed pair of labels of odd multiplicities. This follows by exchanging their order in every pair of occurrences. Keep order within each singleton type.

Start with the empty counts $(1,0)$. At nonzero length remove a possible final label, in position $r=(L-1)\bmod2$. It is either a single of type r, or the second copy of a double of type $1-r$. A removed single contributes the number of higher singles to the crossing bit. A demoted double becomes the largest remaining single, of type $1-r$. Recanonicalizing moves it past $s_1$ names if $r=1$ and none otherwise. Higher doubles contribute evenly. Add each predecessor count pair with its indicated swap. Empty or impossible branches contribute zero as appropriate. This gives [canon](inventory.py) in polynomially many states. No occurrence identity of two indistinguishable copies is invented.

Given an exterior for the unsigned signature, **every** spelling counted internally works there. This follows because the starting guards, cut offset and end inventory coincide. Sort the two counts to give $(c_i,d_i)$ and use the label-dependent parity correction to recover their order when encoding a specific word. For unranking, partition the desired orientation by the last actor. Take each predecessor with that actor's multiplicity reduced and parity adjusted by the higher remaining singles. Subtract the appropriate interval and repeat. The E offset reinserts the real stationary step. If the inverse should print E next, remove it first at that position. These operations on the fragment do not need a prior supplied letter.

**Grouping.** For each of P and N group labelled keys by the numbers of their five symbols. The number of label assignments is the product of the two multinomials. Symbol counts give the internal sorted pair and the external feasibility test. Within a type, all doubles have the same first parity and those in the other type have the opposite. Iterate over the two numbers of doubles, the possible assignment of their parities, the two P single counts, one N single count and the imbalance bit. The last N count is forced. If there are no doubles take one signature and union both starting parities. For an included E count each distinct feasible offset once. For an absent E count one if there is any possible start. Multiplying by the label assignments gives all contributions to H, M, C and U. Distinct contexts for the same spell are never counted twice.

There are $O(n^5)$ type trials and $O(n^2)$ start trials per type, plus $O(n^4)$ cached internal counts with $O(n)$ predecessor additions each. Direct integer arithmetic on counts uses $O(n\log(n+1))$ bits per integer by the factorial bound on words and their cuts. Thus $O(n^7)$ arithmetic trials suffice without expanded tables. A stored group with many offsets can use an $O(n)$ list. Index the labels within it by lexicographic multiset rank and the offset index. [The implementation](compiler.py) ranks and unranks without materializing a permutation list.

## Compiling a schedule for exponentially many histories

A price formula alone could conceal a giant decoder. The following procedure turns the §25.2 coloring into a compact program.

1. Consecutive groups of equal $(c,d)$ use identical capacities. Spend cheap and then expensive reductions in order. Whole groups, at most one partially reduced column per boundary, and residual groups form polynomially many constant runs of $(c,d,t,f)$. Here t denotes test multiplicity, unrelated to the E offset.
2. Merge successive supports into bins of degree at most K, without cutting a support. Two adjacent completed bins have combined degree greater than K. Since total degree is at most $(B+1)K$, at most $2(B+1)+1$ bins are needed. Integer division packs an entire run or the part that fits. A proper coloring of this **stronger** incidence problem works on expansion, since each bin gets distinct colors.
3. Transfer test and fallback edges in long intervals to the opposite slots. The resulting square padded graph has order $O(B+1)$. Find a perfect matching on positive multiplicities. Subtract its smallest edge multiplicity **all at once** and assign a consecutive label interval of that length. At least one matrix entry vanishes on each pass and none is created. At most the square of the order many matchings suffice. Augmenting paths can be implemented in cubic time per pass. Each real edge bundle keeps its offset within the cell. Dummy edges are last.
4. Given a label, locate its matching, translate each slot to its bin offset and then to its support and ordinal by the run lengths. Emit one witness per chosen support. In reverse find the support's group, ordinal, orientation side and test or fallback slot. The same interval data return the unique label. These operations need only polynomially many comparisons, index calculations and scans of the compressed lists. This is a fixed program per family and budget.

Even if B is presented in binary, a trivial polynomial cap follows from $H\le W\binom{2n+3}{2}$, where W is the number of completed words. The largest orientation C is attained on the complete class. Indeed fix a completing context for any other class. It injects every spelling of a given orientation into one complete sign fibre. Conversely all completions have only the empty exterior. So $C\ge W/2$.

**A uniform bound.** In fact the label-dependent budget to attain C is bounded by an absolute constant in this family. At a fixed split with i exterior letters on the left and j on the right, the paid left exterior contains at least $(i-1)_+/2$ distinct actors. Among four bins given by initial type and positive multiplicity one bin has at least $\lfloor(i-1)_+/8\rfloor$ labels. Permute those labels within the left word only. Guards and incoming conditions remain true, the inventory at its end is unchanged and all resulting words are distinct. Apply the reverse argument to the right exterior independently. Thus the number of different middle spellings at this split is at most W divided by the product of those two factorials. Summing, including the empty middle as an overcount, gives
$$
 H/W\le\left(\sum_{i\ge0}1/\lfloor(i-1)_+/8\rfloor!\right)^2=(1+8e)^2.
$$
With $M\le H$ the §25.2 formula therefore saturates by $B=\lceil 2(1+8e)^2\rceil-1$. This uniform bound is deliberately loose. The exact computable threshold is $\max(\lceil M/C\rceil-1,\lceil(H-C)/(2C)\rceil)$. This argument assumes tests of the same retained source. It does not say that the source itself has constant size.

## Sharp separation on all-positive guards

Let $m=2\lfloor n/2\rfloor$ and every initial guard be positive. Every positive opening forces its immediate mate. Thus the full words are permutations of n adjacent pairs with E inserted between pairs. All complete signs agree, $C=n!$, and each unsigned support has only one orientation by extension into a complete word. So $M=H$.

For an E-containing fragment trim $2r+\epsilon$ letters from the left and $2s+\eta$ from the right, with binary end bits. Neither trim reaches past E. Put $k=r+s$. The offset of E and length recover the two trims. Exactly k full pairs are outside. Once the visible names are fixed those k actors can be assigned to the exterior pair positions in $k!$ ways. Hence there are $n!/k!$ spellings per trim type. Each key has width $(n-k-\epsilon-\eta)!$, from the arbitrary order of its full visible pairs. A lone cut pair at a boundary fixes the single label there. In the case of two such singles the left one has relative parity zero and the right one parity one. Thus their order cannot vary inside the key.

For fixed k there are eventually $4(k+1)$ trim types. Terms are dominated by $4(k+1)/k!$. E-free words are confined to one half. Their total divided by $n!$ is bounded by $2(2n+2)^2/\lfloor n/2\rfloor!$ by fixing an exterior interval in a half and freely permuting the untouched half. Consequently
$$
 H/n!\longrightarrow 4\sum_{k\ge0}(k+1)/k!=8e,\qquad
 B_{\rm label}=\lceil H/n!\rceil-1=21\quad\text{eventually}.
$$

For the fixed-panel threshold sort by $d=k+\epsilon+\eta$. The widths are $(n-d)!$. At each fixed d their total mass divided by $n!$ is eventually
$$
 a_d=\sum_{u=0}^{\min(2,d)}\binom2u\frac{d-u+1}{(d-u)!}.
$$
For d from zero to five these are $(24,96,156,136,73,136/5)/24$. Their partial sums through four and five are $485/24$ and $2561/120$ respectively. The former is below $8e-1$, the latter above. In particular the least fixed budget reaching K equal to $n!$ is
$$
 B_{\rm fixed}=\sum_{d=0}^4 a_d(n)_d+
 \left\lceil\frac{H-(509/24)n!}{(n-5)!}\right\rceil
 =(8e-509/24+o(1))n^5 ,
$$
where $(n)_d$ is the falling factorial. For sufficiently large n an E-free class has width at most $\lceil n/2\rceil!$ by reordering its full visible pairs with its cut endpoints fixed, below the relevant band. The formula already holds for $n\ge12$. For $n\ge16$ all terms through k equal to five occur, giving at least 21.7 in normalized mass. The stated exterior bound plus $8e$ is below 22 there and decreases as an upper envelope on each successive pair of n. Use $2.718<e<2.719$ by the factorial series. For 12 through 15 the integer census verifies both thresholds directly. [Exact integer series](data/compile.json)

By contrast pure black-box denial certification has exponentially many independent tests even here. An arbitrary set of $\lfloor n/2\rfloor$ complete pairs before E gives a different support by histogram. A short abstract compiler, a cheap labelled decoder and a cheap unassisted discovery experiment are three different resources. No live rewriting can shorten the paid histogram in this fixed-quota language.
