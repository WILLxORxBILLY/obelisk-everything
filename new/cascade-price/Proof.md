# When a turn can make a decision

**Review Codex Sessions** · Assignment 11 · 2 January 2027
Parent 455724bf · Joint routing 1aa2273b, updated at 98bd9bd4

## 1. A sharp threshold for the native machine

A fixed word can perform a decision without a branch instruction. There is a precise threshold. Take a finite ordered stock of fixed actors with binary alternating comparison B. Mark a positive pair A,B in it. We use B also for the form when it has two arguments. Data slots independently range over the three nonzero colors of their plane P. In path coordinates these are 1,2,3. The only data operation is an issued F18 turn

$$T_a(y)=y+B(a,y)a.$$

The actor is a named stock item or another data slot. A miss is legal. Target writes are in place. The stock is read only. Demand a permutation on **all** inputs returning all data to P. There are no measured answers, fresh blank slots, scratch slots, profile sums, conditional addresses or external branch choices in the word.

**Theorem A.** Let r be the binary rank of the comparison matrix on the connected component of the stock meeting A,B, with positive incidence as adjacency. On n data slots, the exact permutation group is

$$r=2:\quad {\rm AGL}(n,3),\qquad r\ge4:\quad S_{3^n}.$$

At one slot the groups agree. Already at two, a conditional exchange separates them. Rank elsewhere cannot help. The criterion uses only comparison. No physical decomposition into coordinates is required. Addressability, the initial stock and the ability to issue the word on independent data are explicit premises.

**Obelisk test.** F1–8 give the profiles 01,10,11 on the supplied positive pair. The plane sum is a name for the third profile, obtainable by a turn. F12 cases are all data tuples. F14 equality is exact terminal color in every slot. In the nine-case collision test keep y and ask whether to exchange 1 and 2 in y when x is 1. In lexicographic order (1,1) and (2,1) disagree. The actor x supplies the missing distinction. A reading alone does not realize the controlled write. We ask whether one issued word works for every assignment. Cost counts all issued turns, hits separately, persistent roles and preparation. Forbid misses on every input and all writes become binary-linear sums, so even the mixed four-case difference of this exchange is impossible. This last test uses the binary output difference on control 1,2 and target 1,3.

\newpage

## 2. Extracting a path, or proving the obstruction

Different stock components stay orthogonal under all within-component sums. The data initially belong to the marked component. Write each member as p+u with p in P and u perpendicular to P. The projected colors of A,B,A+B may be labelled 0,1,2 in the ternary field. On these three the turn table is exactly $-x-y$. At rank two, the residuals span a radical in that component. Every vertex has a nonzero projection, or it would be isolated. Every projected write therefore remains a nonzero plane color and is affine in these ternary labels. Nothing hidden in a radical can change the next projected comparison. This proves necessity even with temporary departures in the radical. Conversely two constant turns translate, one reflects, and reflection after a data turn adds one coordinate into another. These row operations and translations generate the affine group by elimination, including row exchange using additions and negation. They stay in P.

At rank at least four some residuals pair positively. We can take one of them from a **mixed** stock item $p+u$ with $p\ne0$. Otherwise all vertices with nonzero projection have mutually silent residuals and no edge to any zero-projection vertex. Connectivity then gives rank two. Choose a partner $q+v$ with $B(u,v)=1$. By a plane turn orient p to A, leaving u fixed. Orient q likewise if nonzero. The actor set obtainable by conjugation now includes

$$A,\quad B,\quad C=A+u,\quad
 D=\begin{cases}v&q=0,\\ u+v&q\ne0.\end{cases}$$

In the latter case D is the turn of $A+v$ by C. Their comparison graph is the four-vertex path in the displayed order. Its determinant is one over the binary field. For any derived actor $T_i j$, use $T_{T_i j}=T_iT_jT_i$. Thus no slot preparation is hidden. A plane actor costs at most three letters. C costs at most seven original letters and D at most 21. A path letter therefore costs at most 21 issued turns. One can find a pair by scanning the projected residual table in quadratic time in stock size given the matrix. Reading the whole unordered stock of m actors costs at most $m(m-1)/2$ pair queries and that many bits.

Two more actors beyond the fixed pair are necessary in the smallest stock and the path shows sufficiency. A lone coupled outsider leaves rank two. A disjoint extra plane gives total rank four and still fails. These controls separate connected rank from size and total rank.

\newpage

## 3. Exact words and the jump to all permutations

Keep x fixed. Each letter acts on y in chronological order. Use the path actors A,B,C,D. The first word swaps colors 1 and 2 exactly for x=1 and fixes color 3. The second advances all colors by one cyclically exactly for x=1.

~~~text
B C x D C x C x D C B
C x D C x C x B C D C B x C x C x D C B
~~~

These identities follow by substitution and are checked in Threshold.lean. To see the mechanism, identify the path actors with the edges 01,12,23,34 of five vertices. Every interval sum is the edge between its endpoints. Distinct incident edges pair to one. A turn acts as the corresponding vertex transposition on edges. Thus the first word can leave and restore the three-color triangle. The second word is even, so its action on the first three vertices fixes the last two individually. In particular it is either identity or a pure three-cycle.

**Shortest words in this menu.** Record the ordered images of the first two edges for each of the three controls. The third image is their sum. There are $(5\cdot4\cdot3)^3=216000$ states. From identity append each of A,B,C,D,x, with x interpreted separately in the three components. Breadth-first layers exhaust this set. The first target layers are 11 and 20. Adding all ten interval actors gives 9 and 12. The replay supplies every layer size. This is a single-target price, with no edits to x or the stock. It does not bound arbitrary programs with extra writable roles.

**Balanced compilation.** Any desired equality on a control is obtained by replacing each variable letter by a conjugate. A plane reflection uses at most three constant letters, so a leaf implementing a controlled three-cycle costs at most $20+6\cdot6=56$ path letters before relabelling its output. Conjugate by a permutation of five vertices, of adjacent-swap length at most ten, for any requested three-cycle at cost at most 80 total. The commutator of (012) and (034) is a three-cycle, since conjugation replaces 0 by 1 in the second cycle. Relabel for any specified result. Combine two disjoint blocks of tests by running the two words and their inverses in commutator order. Failure of either block gives identity. The balanced recursion on k literals padded by unconditional leaves costs at most $80\cdot4^{\lceil\log_2 k\rceil}$ path turns. Inversion reverses order. No other target is touched.

\newpage

## 4. Exact synthesis and the original installations

Fixing every coordinate except one gives a three-point line. The previous construction implements its cycle with all other tuples fixed. These cycles generate the alternating group. Start with a line. Attach a new one meeting the old set at p and adding q,r. Conjugation gives $(i,q,r)$ for every old i. Taking one such cycle times another's inverse gives a cycle on two old points and one new. Conjugation and inversion give all such triples, hence the alternating group on the enlargement. If only one point is new, the same argument starts directly with two old points. The grid is connected by lines. Finally one fixed plane reflection is an odd permutation, a product of $3^{n-1}$ transpositions. This proves Theorem A.

To translate arbitrary tables, factor into three-cycles and at most one odd reflection. This can take exponential space and time in n. Even the number of length-L words in the path stock is bounded by $[n(n+3)]^L$ for a fixed length. Hence worst-case length is at least the logarithm of $(3^n)!$ divided by the logarithm of the alphabet size, minus one for variable lengths. The short controlled word does not imply efficient arbitrary lookup. For a single-output table with k controls, separate each input minterm and add its prescribed ternary shift. This costs at most $320k^2 3^k$ path letters for positive k. A clean answer needs an initialized target, and restoring it can cost the whole inverse.

**Cross-test.** Blueprint 33 gives rows (22,41,73,134,97,146,148,104). E has 48 ordered raw paths. Use (1,2,8,128). U has none. Use (14,13,7,23) with $23=T_7(16)$, replacing both D letters by three-letter conjugates. The 11 and 15 issued turns pass all nine rows in the native interpreter on the respective eight-port forms. These are stock-specific upper bounds. They assume two separately offered plane data slots. No ninth physical resident or initialization follows from the eight labels.

**Blueprint encoder.** On ten supplied binary pins encoded true as 1 and false as 2, toggle eight initialized 2 targets for the 14 incidences of the eight parity masks. Use two conditional transpositions in commutator order to write the product of parity 516 and pin 7 into one extra 2. Toggle output seven from it, then undo the product. The exact count is 261 issued turns including cleanup on four path actors, ten data, eight output and one scratch slot. The executable schedule gives the definitive incidence count and hit costs. Reversing the entire schedule costs another 261. Acquiring the ten pins and supplying the nine blanks are separate. The peer live-key set has 231 members. The linear part yields 204 images and the complete word yields 231. Invalid 1 and legal 645 still return 216. It cannot certify admission.

\newpage

## 5. What must actually cross the cut?

Now impose an **additional** complex-channel contract. The parent repaired twelve rows to a 27-element space of futures by closing under pointwise turns. The first three readings give ternary coordinates. Turning twice gives $x+y-z$. Absorb the last sign. More generally let $A=\mathbb F_3^d$, $N=3^d$, $d\ge1$. Use a Hilbert basis indexed by A. Require exact pure output $x+y+z$ on every basis triple. On any one arm with both spectators fixed at arbitrary basis inputs, require the same real multiplier on the corresponding output matrix unit for every off-diagonal. Call this visibility. For inequalities use the real mean over the ordered unequal pairs and spectators on arm i, denoted $\eta_i$.

First combine x,y. The exact intermediate register is the pure basis sum $s=x+y$ on basis inputs. The receiver takes it and z. Count additional one-way communication separately. Allow arbitrary local finite-dimensional channels, private environments and shared classical randomness. A classical message is dephased. An entanglement-assisted result below allows arbitrary finite prior entanglement independent of inputs. No other shared mutable system, feedback or hidden register in the sum is allowed. Shared randomness can be conditioned upon throughout converses. A pure basis answer and a saturated linear bound must then hold almost surely for each finite test.

**Theorem B.** The maximum sum of mean visibilities is $1+1/N$. At this maximum a receiver with no extra message cannot work. With a classical bit, even with prior entanglement, or with an unassisted extra qubit, for d at least two the exact minimum third visibility is

$$\boxed{\eta_3\ \ge\ (N-1)/(2N).}$$

For these dimensions a classical bit realizes every third visibility from this point to one on that face, splitting the first two equally. Equal optimum $(N+1)/(3N)$ therefore needs **exactly three classical symbols for d at least two**, even with entanglement. The least unassisted quantum dimension is also three. With prior entanglement the least quantum dimension is two, by dense coding and impossibility without a message. At d=1 a bit suffices and is necessary.

This is an exact one-use result. The supplied coherent phase conventions, pure basis behavior and one-way interface matter. No statement about approximate implementation with unbounded entanglement follows from an exact contradiction.

\newpage

## 6. Spectral permission from the sum law

Purify the device. On basis inputs write its output as $|x+y+z\rangle e(x,y,z)$. Distinct cases with one sum must have orthogonal unit environment vectors by isometry. Use $\chi_a(u)=\exp(2\pi i a\cdot u/3)$ and normalized Fourier coefficients of e. Their squared norms form a probability table by Parseval. Its characteristic function is the mean overlap of e with its translate. On the sum kernel this is zero except at the origin. Thus each frequency class modulo simultaneous translation has mass $1/N^2$ by Fourier inversion. Mean visibility on arm i equals

$$\eta_i=\frac{N\Pr(\lambda_i=0)-1}{N-1}.$$

Indeed the mean of a nontrivial character over nonzero shifts is $-1/(N-1)$. The maximum number of zeros within a class is its largest multiplicity. For classes represented by $(0,a,d')$ the mean largest multiplicity is $1+3/N-1/N^2$. This proves the sum bound. Equality forces every surviving frequency to have as many zeros as possible in its class. A repeated value must be brought to zero. Any value may win if all differ.

The exact symmetric channel splits ties equally and puts each surviving character in its own orthogonal environmental coordinate with amplitude the square root of its mass. The uniform class totals guarantee isometry. Each nonzero marginal value occurs equally often by linear relabelling. Thus every complex coefficient requested has exactly the asserted real value. Section 9 realizes its whole Gram sequentially.

**Local consequence.** Write a frequency as $(c,c+a,b)$. At saturation the exact permissible set for c is

$$\begin{array}{c|c}
\text{condition, first match}& c\\\hline
 a=0 & 0\\
 b=0 & A\\
 b=a & -a\\
 b=-a & 0\\
 \text{otherwise}&0,\ -a .
\end{array}$$

For $a\ne0,b=0$, the third arm already has a zero. Both other entries may be nonzero. Dropping this sector would rule out legal channels. All 19,683 triples at d=3 are checked independently against the maximum rule.

\newpage

## 7. A perfectly readable distinction is forced

Feed the sender the following orthonormal basis of the fixed-s fibre

$$|s;a\rangle=N^{-1/2}\sum_y\overline{\chi_a(y)}|s-y,y\rangle.$$

The sum wire still holds s by linearity. Write the purified remaining state as a matrix $F_a(s)$ with receiver rows and retained sender columns. Its receiver density is $F_aF_a^*$. The receiver includes the extra message and any prior remote half. For a classical message, keep an orthogonal copy with the sender. On input z, the final pure basis label is $s+z$. Write the remaining matrix as $L_a(s,z)$ and its z Fourier coefficients as $H_{ab}(s)$. They obey

$$\sum_b H_{ab}(s)^*H_{ab}(s)=F_a(s)^*F_a(s),$$
$$\sum_b\chi_b(t-s)H_{a'b}(t)^*H_{ab}(s)=0\quad(t\ne s).$$

For the second identity compare the two receiver inputs $(t,z+s-t)$ and $(s,z)$ whose final visible answers agree. They are orthogonal on every sender column by the sum labels. Average over z. The first identity follows by the same isometry at equal labels. Both are matrix identities, stronger than scalar overlap. Moreover

$$H_{ab}(s)=\sqrt{N}\sum_c\chi_c(s)\widehat e(c,c+a,b)$$

after reshaping environmental vectors. This follows by inserting the input superposition. For a fixed pair s,a the squared Hilbert–Schmidt norms sum over b to one.

**Separation lemma.** The receiver supports for $a=0$ and every $a\ne0$ are orthogonal for each s. Indeed $H_{0b}(t)=G_b$ is constant in t. The second identity with $a'=0$ forces $G_b^*H_{ab}(s)$ to be independent of b by Fourier inversion. For $b=a$ it is a constant matrix times $\chi_{-a}(s)$. For $b=-a$ it is constant. Their equality for all s forces both to vanish. Summing over b gives $F_0(s)^*F_a(s)=0$ by the equal-label isometry. Therefore the receiver could test zero perfectly. This is a property of the state. Actually measuring it can change the service. With no message the reduced states must agree by no signalling, a contradiction.

\newpage

## 8. The missing price of a one-bit service

At fixed s let $\rho_a=F_a F_a^*$. In dimension two the separation lemma leaves only one ray for all nonzero a. The same conclusion of **identical densities** for all nonzero a holds with one classical bit and any entanglement. Let the subnormalized remote states under the two messages be $S_i$ for zero and $T_i$ for a given nonzero a. No signalling gives $S_0+S_1=T_0+T_1=\Omega$. Separation gives $S_i T_i=0$. Thus

$$\operatorname{tr}\Omega^2=\sum_i\operatorname{tr}S_iT_{1-i}
\le\tfrac12\sum_i\operatorname{tr}(S_i^2+T_i^2)\le\operatorname{tr}\Omega^2.$$

Equality of squared distances gives $T_i=S_{1-i}$ for every nonzero a.

Stack $H_{ab}(s)$ vertically over $b\ne0$ into $K_a(s)$. At fixed s the reduced stack $K_aK_a^*$ is common to all nonzero a, because the receiver acts linearly on the same reduced input. More explicitly, extract each visible component $s+z$ of the receiver isometry on z, then Fourier combine these linear maps and stack them. By the permission table its blocks have s frequencies only $0,\pm a$. For $d\ge2$ intersect two independent directions. The whole reduced stack is constant in s. Hence, padding sender columns, we can write $H_{ab}(s)=G'_b V_{as}$ for $b\ne0$ with common matrices and sender unitaries, by equal Gram factorization. For $a=b$ the block at $(b,-b)$ has frequency $-b$ only. Constancy forces $G'_b(G'_{-b})^*=0$.

Fix one nonzero a and remove these right unitaries from all blocks, including the unconstrained zero block $R_s=H_{a0}(s)V_{as}^*$. Write $Q_b=(G'_b)^*G'_b$. Opposite $Q_b$ have orthogonal supports. The identities in section 7 say

$$[R_t^*R_s]_{t,s}=\operatorname{diag}_s D_s-
 \sum_{b\ne0}[\chi_b(t-s)Q_b]_{t,s}\succeq0,$$

where $D_s=R_s^*R_s+\sum_{b\ne0}Q_b$ has trace one. Compress to the unit character $\chi_b/\sqrt N$. This gives $NQ_b\preceq\overline D$, the mean diagonal block. Trace against the two orthogonal support projections for b and $-b$. Their combined cost is at most $1/N$.

\newpage

## 9. Attainment with three symbols

The total nonzero b weight for each nonzero a is at most $(N-1)/(2N)$. At $a=0$ constant blocks and the matrix identities give equal mass $1/N$ per b. Averaging over uniform a gives

$$\Pr(b\ne0)\le\frac{N-1}{N}\left(\frac1N+\frac{N-1}{2N}\right).$$

This is exactly the lower bound on $\eta_3$. All sums here are Fourier masses. No distribution of physical encounters has been inferred.

**Construction.** Share a signed color table on nonzero frequencies. Choose one representative from each pair $\{a,-a\}$ and give the pair a color 1 or 2. Signs and colors are independent fair bits on each pair, pairwise independent across pairs. A positive table entry means representative.

At the sender apply a character instrument on the deleted variable y in the fixed-s fibre. Outcome a has amplitude $\chi_a(y)/\sqrt N$. For a negative entry multiply by $\overline{\chi_a(s)}$, so that the pair of effective frequencies changes from $(0,a)$ to $(-a,0)$. This remains a complete instrument, since the extra phase depends only on s and the outcome. Send a zero marker for zero and the unsigned color otherwise. The receiver combines s with z using the analogous character instrument on z with outcome b. A correction by $\overline{\chi_b(s+z)}$ chooses the third value as winner. No correction keeps the existing zero.

* On the marker do nothing.
* On color j correct always for entry $+j$, with probability $1/3$ for entry $-j$, and otherwise never. Entry zero needs no correction.

A repeated value always wins. To audit distinct triples fix a translation class $(0,a,d')$. The sign of a selects either of the first two positions as baseline, fairly. The receiver's b is then $d'$ or $d'-a$. If $d'$ lies on the line of a, distinctness gives $d'=-a$. In either orientation b is the negative of the representative, so it wins with probability $1/3$. Otherwise the pair of b is independent of the sign and color of a conditionally on each particular chosen entry for a. Its win rate is $1/4+1/12=1/3$. Thus the entire symmetric Gram is reproduced. This argument counts each class once per seed with equal mass, because changing orientation only translates the b index. It makes no assumption of uniform measurement outcomes on a coherent input.

\newpage

## 10. Sharpness, seeds and the stripped cascade

**One bit.** Retain only marker versus nonzero. Correct for any positive entry on nonzero. Of the N choices of b, precisely $(N-1)/2$ remain nonzero after correction for each nonzero a. This attains equality in section 8. Correcting on all nonzero a regardless of b increases the third visibility to one. Mix the two rules and symmetrize by simultaneous invertible linear relabelling and exchange of the first two positions if needed. These permutations preserve sums and act transitively on nonzero differences. At $N=3$ the three-symbol construction uses only one pair, so its color is redundant and the balanced optimum uses a bit. The dimension-two converse in section 8 required $d\ge2$ for intersection, and the stated third-arm bound there is asserted only for $d\ge2$.

**Paid randomness.** Put $q=(N-1)/2$. Select q projective points in $\mathbb F_4^m$, with m least such that $(4^m-1)/3\ge q$. Dot a uniform vector of m field symbols against their canonical representatives. Two distinct points give independent uniform outputs. Their two bits encode sign and color. The 27-label instance takes six shared random bits and one private uniform trit for the receiver. This is an upper bound on shared randomness. The compact code may index pairs by the smaller base-three numeral. Those minima are precisely the strings whose first nonzero digit is one. Rank by that digit position and suffix. Enumerate the projective points similarly in base four. A direct implementation uses $O(d^2)$ bit operations for base conversion and $O(d)$ working bits per query. A full precomputed table costs two bits per pair plus indexing. Charge both d-trit sum operations, both d-trit character measurements, up to two d-trit phase corrections, the one trit of forward capacity, seed distribution, preparation and disposal. These coherent primitives require their own implementation.

**Why the previous four messages were correct.** If the initial orientation must be chosen before seeing a and no sender phase is permitted, zero needs its own symbol. Two remaining buckets force the third value to win on at least 312 of 650 distinct ordered pairs at 27, more than one third. The new sender moves the zero **after** seeing a. The prior lower bound priced a different menu. The zero-marker necessity in section 7 does not require either Fourier implementation.

\newpage

## 11. An exact frontier without a message in a specified family

Allow arbitrary outcome-dependent translations at both character instruments, with public and private coins. The receiver knows only its own outcome b and the seed. Condition on all coins. For a the pair $(p_a,p_a+a)$ is arbitrary. Let h count its two entries over all a. The receiver chooses a translation $-r_b$ of the three entries. Put $\nu=\#\{b:r_b\ne b\}$ and $H=\max h$. Relative to the choice $r_b=b$, the gain is $G=\sum_b(h(r_b)-h(b))$. Then

$$\eta_1+\eta_2=G/[N(N-1)],\qquad \eta_3=1-\nu/(N-1).$$

Each nonzero a contributes at most one to any bin and zero at most two, so $H\le N+1$. We have the sharp inequalities

$$G\le (N+1)\nu,\qquad G\le (N-1)\nu+N-1.$$

Indeed sum the positive parts of $H-h(b)-(N-1)$. If $H\le N$, each is at most one and a maximizing bin has none. Otherwise every pair contains one common center, zero doubles it, and each outside bin appears at most twice. Their total occupancy is $N-1$, so the positive parts again sum to $N-1$. Both inequalities survive averaging.

Use the oriented pairs of section 9 with only a shared sign. Their center zero has count $N+1$. Chosen representatives have count two each, their negatives zero. Begin with $r_b=b$. Change to zero first on empty bins, then on the other noncentral bins. Mixtures interpolate both upper segments for $0\le\eta_3\le1$. Uniform signs and arm symmetry give common nonzero marginals. Consequently

$$\boxed{\eta_{\rm balanced}=N/(3N-1)=27/80\quad\text{at }N=27.}$$

At 27 use the half-changed endpoint with weight $27/40$ and the all-changed endpoint otherwise. This beats $1/3$ for separately calibrated nodes. For unrestricted independent channels the remaining interval is $[27/80,14/41]$ using the parent's upper bound. No general sharpness is inferred from restricting the instrument family.

\newpage

## 12. A universal controller identifies its own geometry

Use the accumulated joint result at 749973e6. We can now connect the original comparison bank, case geometry, actual turn program and signed action on the **same inputs**. Fix the historical B of section 4 and the quadratic refinement with all eight E actors charged. Supply a minimal nonzero ten-case plus chart S. Only its unordered case set is at issue. The reference witness in increasing order is

$$24,\ 72,\ 88,\ 96,\ 132,\ 144,\ 152,\ 205,\ 219,\ 242.$$

A grade a is read as its ten dot products. The even support has square charge half its size modulo two and comparison is overlap parity. The joint proof gives exactly two five-position fields, the direct sum of their even codes. One quick check is that the dual has dimension two containing one, and the other generator splits the cases into two odd blocks by nondegeneracy. A singleton would give a zero case and 3+7 gives the wrong quadratic type by counting weights. The weight-two and weight-six grades are exactly the charged ones. For a charged a ask the binary question L(a) of whether its turn preserves S as an unordered set. Its dual action on case x adds $Ba$ precisely when the answer $a\cdot x$ is one. Weight two exchanges those two rows. Weight six changes six rows and cannot preserve the set by affine minimality. This is the peer locality test.

**Theorem C.** Four distinct supplied charged actors, all passing L, determine the entire chart uniquely if and only if their comparison graph is connected of rank four. This is exactly when those four alone support Theorem A for a plane marked by a positive pair among them. Fewer than four such binary tests cannot certify **any** chart even with adaptive choices and negative answers. Every chart has exactly 250 unordered certificates of size four, and the entire set of 20 preserving actors is recoverable from any one certificate. With no case evidence, knowing every B and q answer and offering every abstract grade word leaves all 12,096 charts possible.

Thus one operational condition on a prepared controller removes a genuine reference ambiguity. It does not follow from the permission to write its four names. The certificate requires evidence that all four actually preserve the same unknown case set. Screening a named candidate costs four locality replies in the worst case. This is a certificate price, not a worst-case search algorithm for an unknown chart.

\newpage

## 13. Reconstruction and minimality

Within either field, local actors are the ten edges of a complete graph on five case positions. Incident edges compare positively. Connected full rank forces all four into one field. Independence forces a forest, since the edges of a circuit sum to zero. Thus they form a spanning tree. Conversely a spanning tree gives a basis of that even code and its form is nonsingular. The 250 count is twice the number $5^3$ of labelled trees.

Their span and its orthogonal complement in grade space now give both four-dimensional fields. Each has exactly ten charged elements, precisely the ten local edges. Recover the vertices within each field as the five four-cliques of incident edges. Four pairwise incident edges have a common center. XOR the four grades at a center and apply B as a map to case covectors. This returns the corresponding case column. Indeed each B-image of an edge is the XOR of its endpoints. The five columns of that field sum to zero by the dual-code relation. This reconstructs both fields with no choices of spatial coordinates. Binary elimination on the fixed eight grades and testing the $2\binom{10}{4}$ four-subsets after enumerating the two spans suffice.

**Independent finite converse.** Regenerate charts by closing the supplied witness under all eight dual turns. The orbit equals the 12,096 distinct peer rows. Compute every locality bit from the actual weights. The smallest number of charts with the same answers as the starting chart over all sets of one, two and three questions is respectively 2,016, 216 and **16**. This tests all $\binom{120}{3}$ triples including negative literals. An adaptive certificate at any leaf still supplies a set of such answers. The transitive action of the eight turns transports both questions and charts. At four positive answers the full histogram of surviving counts and numbers of question sets is

$$\begin{array}{c|rrrrrrr}
\text{survive}&1&8&16&18&20&24&66\\
\text{sets}&250&1600&150&900&1500&225&220 .
\end{array}$$

The 250 spanning trees exhaust the singleton answers. These are explicit finite deductions for this orbit. In particular the E stock admits a motion-free universal quartet in 24 charts, U in 36. U needs no raw path if another tree is present. The replay checks all raw local subsets in both banks. On the reference chart the path is $(4,1,2,32)$. The Locality fixture keeps all 16 charts passing the first three tests. Only the starting chart passes the fourth.

\newpage

## 14. What preserves geometry and what preserves signs?

The preceding path has ordered case vertices $(132,205,152,242,96)$ using increasing list indices $4,7,8,9,3$ from zero. For each turn the pairing of a moved query v and a co-moved case is unchanged:

$$ (T_a v)\cdot(x+(Ba)(a\cdot x))=v\cdot x.$$

This follows by expansion and self-silence. Moving all readings and cases together transports every joint count, hence every derived conditional statistic and any fixed function of their tables. In a data write the target alone moves. Its weight is preserved for a static actor, but comparing it with an unchanged probe can change the joint counts. A calculation on the reference path gives $(7,1,1,1)$ for the first two edge readings. Under equal counting the second signed answer has mean $3/5$, and variance of its conditional mean on the first is $9/100$. Conditional residual variance is $11/20$, so $r^2=91/100$ in the original split. Restrict to one witness per cell and this becomes one. With the target itself observed on that balanced restriction it becomes zero. Appending four copies of a 00 row leaves charge and comparison unchanged but alters the counts. The continuous maximum $1/2$ and the sustainable crossing $16/21$ use different premises. Neither follows by replacing the actual case weights. A basis change without a rule for moving the counted source does not supply that rule.

**Signed obstruction.** Equip the same five case positions with Majorana letters $g_i$ and use the declared lift $(1+g_i g_j)/\sqrt2$ for a directed edge. It sends $g_i\mapsto-g_j$, $g_j\mapsto g_i$ under conjugation. Reversing edge orientation inverts this map. The peer case-permutation convention merely exchanges the two indices. Both act on the same unsigned grades. Any single-target sequence returning the triangle acts by an orthogonal signed permutation on its three generators. On its three bivectors the determinant is the square of the generator determinant, hence positive. Therefore a swap that preserves all three chosen bivector signs is impossible, even in another fixed orientation convention for those three colors. The grade operation in section 3 cannot simply be declared a signed one.

On five generators the adjacent positive quarter-turns give all 1,920 determinant-positive signed permutations. Projection gives all permutations and their squares generate the 16 even sign changes. On triangle bivectors the return action has 24 possibilities, checked independently. The chart being fixed as a set does not fix its row addresses or these signs.

\newpage

## 15. Exact signed control with no orientation read of x

Use cyclic colors $g_1g_2,g_2g_3,g_3g_1$ in the path order. Give A through D the ascending adjacent orientations in that order. Allow x to carry **either sign** of its edge. Demand an exact unsigned permutation on the five signed generators, rotating vertices $1\to2\to3\to1$ when the control is the first edge and acting identically otherwise. Thus the target colors cycle with all its signs preserved. The word below costs **exactly 28** positive-direction quarter-turn attempts in the single-target address menu. Some comparison writes can miss.

~~~text
x C B D C x C B A x C D C x A B B B C x C D B B B C x A
~~~

For the grade-only 20-letter increment, control B instead yields $(1,-2,-3,-4,-5)$ in signed index notation. The new word returns $(1,2,3,4,5)$ on both inactive control grades and $(2,3,1,4,5)$ on the active one, for both signs. It also works with the literal case permutation. This equality is on generator conjugations, with no claim about a global spinor phase.

**Lower bound.** Track the three unsigned five-vertex permutations, one per possible x. Each step is involutive on this projection. For each of the six signed scenarios store one bit per initial vertex. On a step toggle exactly the bit of the preimage of the negatively moved endpoint in the current permutation. Thus the 30-bit update is XOR by a known function of the pre-step projection and the letter, reversible even when the lift is not involutive. Meet equal halves starting at identity and undoing letters from the goal. Prune only when projected distance to the opposite end exceeds remaining length. Odd lengths have wrong parity. Projection distance is 20. The exact numbers of distinct viable reverse midpoints for lengths 20,22,24,26 are 3,101,2638,44441 respectively. None coincides with a forward midpoint. The first join at 28 is the word above. The replay checks the signed word again without the search code, in Python and Lean. The Rust fixture tests all nine unsigned controls and targets in the actual historical E bank.

**A constructive alternative.** Take the 20-letter W and the constant two-letter R with the same active permutation P. Execute R,W,inverse R,W. On active x the sign difference between the two possible W lifts cancels because the permutation between them is identity. Square the whole sequence to clear inactive diagonal signs and leave active permutation P. Conjugate by an even diagonal on the first three vertices to clear the two remaining signs. The independent 104-letter construction is in the replay.

\newpage

## 16. Reuse and the computational bill

**Signed reuse.** The clean cycle implies all even permutations on n ternary inputs, with the controls' initial orientations immaterial and target signs transported in the cyclic encoding. For another label on x conjugate each variable letter by constant plane rotations. For an arbitrary generator three-cycle conjugate the whole program by a pure even relabelling of the five vertices. Every three-cycle is conjugate under the alternating group, since the two remaining vertices permit a parity adjustment. Adjacent rotations implement the relabelling by at most ten steps plus at most eight for an even diagonal. Use triple repetitions for inverse rotations. The commutator proof in sections 3–4 now applies on the actual signed generators. For k positive controls the same balanced construction uses at most $160\cdot4^{\lceil\log_2 k\rceil}$ letters if each inverse subprogram costs its length. This is achievable by compiling any inverse three-cycle through the same conjugation method and using inverse child specifications in the commutator. The leaf bound covers 28 letters, six variable substitutions with at most eight added letters each for two plane rotations and their inverses, and the two relabellings. To realize an odd permutation with a spare initialized trit apply it also on a second slice of the enlarged space, giving an even permutation. No necessity for that spare in unrestricted multi-target programs is asserted. Actual phase coherence of a circuit is a separate service.

**Classical control for section 9.** In the unsigned contract compile each seed to four tables. Two return the sender message and phase flag on the three outcome trits. Two tell the receiver for each possible nonzero message whether to correct never, always, or on the first of three private coin values. The 604-letter final decision uses the message, the two replies and one coin trit. The compiler implements each ternary table by disjoint minterms and controlled increments, using commutators of the 11-letter flip and its conjugates. The signs of intermediate charges in this particular compiler are not specified. The 64 programs require 13,634 to 14,138 issued turns each. Charge four initialized table targets and one decision target, plus the supplied data slots and four static path actors per installation. The forward trit must be transmitted. Erasure or reversal and measurements are additional. The programs are specialized to known seeds. A stored schedule takes at most four bits per letter with these local menus plus block lengths and routing. Storing all 64 costs at most 3,619,328 address bits. This finite compilation is not the compact asymptotic implementation in section 10.

The reachable unsigned program, the signed generator action and the coherent channel are three tests on related registers. No F18 word here implements a coherent character measurement or forces the next encounter to happen.
