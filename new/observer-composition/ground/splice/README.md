# A live rank-22 reader and an exact wrong-cut test

[Compiler, independent walk and controls](splice.py) · [Native results](results.json) · [All 40 rivals](census.json) · [Matrix proof](certificate.py) · [Lean](Splice.lean) · [Replay](verify.sh)

A reader can compute directly on a moving mass table, put an exact scalar and its site code in the same positive turn and restore the entire working apparatus. **The same release is possible when no such turn took place on the intended recipient.** The counterexamples below require no staged scalar, no pilot and no preloaded receipt. They hold even when a recipient knows both initial margins. The calculation also shows that positivity can expose some, but not all, wrong readings.

## 1. Experiment and sharp capacity

Use the [PairFold-6-v1 convention](../../witness/peer/PEERS.md). In the [Blueprint integer realization](../../witness/peer/pair.py) the initial 21 triangular masses are nonnegative integers of sum 24. Divide by 24 to get probabilities. Each tick supplies one of four attempted moves with equal weight and holds at blocked ends. Keep the numerator in units $1/(24\cdot4^t)$. Cuts are numbered from zero. The ten entries are the mass prefixes for the **maximum** at cuts $012,01,012,01$. Known margins are available to the geometry check. The native acquisition word never reads them. It computes the absolute numerators directly from mass words.

Use the rank-eight payload and the [rank-22 charge-preserving lift](../../witness/charge/README.md). Write an integer chunk $v=l+8h$ with $0\le l,h<8$. Use the four-bit halves
\[
 y=1+2h,\qquad x=2l+(1\mathbin{\mathrm{xor}}\langle l,h\rangle).
\]
The payload actor $a=x+16y$ has $Q(a)=1$ and pairs positively with the fixed clean payload $p=1$. For the site coefficient $i$, lift by appending $(y,iy,c,c)$, with $c=\mathrm{Tr}(iy^2)$ in the peer field. A single positive turn on the clean cell writes the body $1\mathbin{\mathrm{xor}}a$ and the lifted tag. The ten tag readings return $(y,iy)$ and three body readings return $l$. Decode $h=(y-1)/2$. The actor also restores the entire cell when applied a second time.

**Sharp local bound.** If only one fixed clean payload and its final cell can communicate the chunk, the tag is a fixed function of actor and fixed site, and a positive effective turn is required, there are at most 64 possible postimages. For any $p\ne0$ the 128 actors pairing to one are split by charge. Indeed on that affine hyperplane the sum of the charge signs equals
\[
 \frac12\sum_a (-1)^{Q(a)}(1-(-1)^{B(a,p)})
 =8(1-(-1)^{Q(p)}),
\]
since translating by $p$ gives the second sum and the split charge has sign sum 16. Hence exactly 64 positive actors for singular $p$ and 56 for nonsingular $p$. A zero payload never hits. The code attains 64. At $p=1$ the tag alone has only eight possible values even with the ten rails, so three extra binary body readings are sharp for the 49-valued first numerator. Another fixed payload still has at most fifteen nonzero $y$ values in a fixed-site tag alone.

For **self-contained, independent** scalar windows with no side information for decoding each number, a fixed number of such one-hit cells per window costs exactly **19 effective co-writes** in total. Each window uses the same prescribed clean recipient value per cell. The actor code is fixed, with no extra state represented by address, timing, placement or failed attempts. The first numerator $2m_{00}+m_{01}$ lies between 0 and 48. Every subsequent numerator has more than 64 possibilities and fits in two chunks. To verify the counts, compute the numerator on each of the 21 unit launches and take 24 repeated integer sumsets, permitting repetitions.

| Window in time order | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Attained integers | 49 | 97 | 97 | 143 | 332 | 418 | 1113 | 1455 | 1354 | 3892 |
| Maximum numerator | 48 | 96 | 96 | 144 | 336 | 432 | 1152 | 1488 | 1440 | 4080 |

This price excludes upstream arithmetic and restoration. A decoder with launch margins as side information, correlations from another delivery, an adaptive choice of address, or a different channel is outside the lower bound. Two chunks also require a common actual held version. Co-writing each separately cannot prove such a joint relation.

## 2. Geometric consistency of a single wrong cut

Here the recipient may use both initial margins. Fix the other nine window values. The question is whether taking **one other cut in the same actual table at the correct tick**, keeping its number and claiming the requested role, can yield an entire genuine ten-vector for a different positive or nonnegative launch with those same margins. Mark neither a timeout nor the cause of the fault. A changed number and an equal-valued substitution are different tasks.

Let $C$ stack the six first-endpoint marginals, the first five second-endpoint marginals, and the ten numerator rows. This square integer matrix has determinant $-12$ in the stated ordering. It is independently reconstructed from doubled ordered masses in [the checker](certificate.py). Denote by $d_j$ the inverse column for numerator $j$. Any rival launch $b$ with just this number changed from launch $a$ must be
\[
 b=a+\sigma g d_j,\qquad g>0,\quad \sigma=\mathrm{sign}(\text{actual cut}-\text{requested cut}).
\]
Let $L$ be the nonnegative row of mass in the band between the cuts at this tick, pulled back to launch. With $u=(-\sigma d_j)_+$ and $v=(\sigma d_j)_+$, nonnegativity and equalities require
\[
 a=gu+r,\quad b=gv+r,\quad r\ge0,\qquad g(1-Lu)=Lr.
\]
Conversely these equations give exactly such a substitution, since $g=La$ enforces the actual observed value. For integral masses require $g\,d_j$ integral and integer $r$. Thus no witness is possible for $Lu>1$. Equality forces the entire shared residual to be supported where $L$ vanishes. These are necessary and sufficient conditions, including the actual cell constraints.

The displayed entries are $Lu$. Dashes mark the requested cut. The calculation constructs every row and checks all 40 alternatives by exact arithmetic.

| Tick | Requested | Actual 0 | 1 | 2 | 3 | 4 |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | – | 3 | 9 | 23 | 48 |
| 1 | 1 | 1 | – | 5 | 16 | 28 |
| 1 | 2 | 1 | 1 | – | 5 | 16 |
| 2 | 0 | – | 5 | 21 | 59 | 127 |
| 2 | 1 | 1 | – | 7 | 34 | 83 |
| 3 | 0 | – | 7 | 43 | 153 | 381 |
| 3 | 1 | 1 | – | 8 | 46 | 130 |
| 3 | 2 | 1 | 1 | – | 11/3 | 18 |
| 4 | 0 | – | 10 | 72 | 252 | 582 |
| 4 | 1 | 1 | – | 4 | 24 | 68 |

Consequently all **32 higher-cut** changes fail exact geometry. All **eight lower-cut** changes admit physical witnesses. For each choose the smallest integer step clearing denominators, and pad both tables at $(5,5)$ to total 24, an invisible cell for that band. A lower substitution forces a tie in the claimed prefix values at the actual and requested cuts, since the lower prefix was itself independently included in the packet. Such a tie rules out an interior *rival*, because $Lb=0$ and $L$ is nonzero and nonnegative. To check interior *launches* too, the finite test below verifies that in each case some cell with $L_i>0$ also has $u_i=0$, hence $a_i=0$. Thus on a strictly positive launch all these changed single substitutions are detected. Equal-valued errors and a separate copy feeding the window remain different problems.

For window 8 a smallest pair uses two units. Launch with atoms $(3,4),(4,5)$ instead of $(3,5),(4,4)$, and give each the same 22-unit pad at $(5,5)$. Both have identical initial profiles. Only numerator 8 differs, by 3. At tick 3 taking cut 0 instead of cut 2 on the first launch produces ten zero numerators exactly like the second. [Lower.obl.xz](Lower.obl.xz) computes this substitution in the actual word. One unit fixes both endpoints from the margins, so two is minimal.

## 3. An actual split across launches

For an arbitrary injection replacing one scalar while the other nine and margins are held fixed, the smallest integer launch mass admitting two different genuine packets is
\[
 n_j\sum_i(d_{j,i})_+,\qquad n_j=\mathrm{lcm}\{\text{denominators of }d_{j,i}\}.
\]
Necessity follows by the disjoint positive and negative parts above. They give attainment without a shared residual. The ten thresholds are $19,10,7,13,9,11,4,2,4,2$ respectively. This asks for compatibility of the packet, independently of how the value is supplied.

For the first scalar, subtract the two tables in [results.json](results.json). Their difference is the integer inverse column
\[
 (0,1,-1,-2,2,0,-1,0,3,2,-4,1,0,-5,4,-1,-2,3,3,-3,0).
\]
Take its negative part as $A$ and positive part as $B$ and add five units to $(0,0)$ in both. The negative and positive sums before padding are each 19. The two absolute panels are
\[
 (10,23,29,33,85,102,299,481,360,1127),\qquad
 (11,23,29,33,85,102,299,481,360,1127).
\]
The first row for $B$ and the remaining nine for $A$ form a complete genuine packet for $B$. Both true first codes have tag 739 at coefficient 26. The charged body after the hit is 52 for $A$, 55 for $B$. A recipient checking the complete geometry and all delivered body and tag data accepts the split whenever required to accept genuine $B$.

[Splice.lean](Splice.lean) gives an independent linear certificate of the 19-unit lower bound over all natural mass tables. Let $N$ sum cells where the inverse column is negative. The identity expresses $3N+57\cdot\mathrm{first}$ using common margin and other window rows alone, even omitting the last window. Subtract it between tables and use $0\le N\le\mathrm{mass}$. Lean proves the identity on the independently regenerated linear rows, the bound and three further lemmas. Computing the actual rows and classifying all 40 alternatives are exact executable checks with the proof above.

## 4. What actually executes

Use [the pinned Blueprint 15 adder and tick](../../witness/peer/pair.py), [the register compiler primitives](../../witness/peer/machine.py) and the [charge lift](../../witness/charge/lift.py). [Source commits and checksums](../../witness/pins.tsv) identify the upstream files. At entry the native header contains 22 calibrated axes and two sets of 21 raw mass values in their low five bits. The auxiliary table is charged even when unused. The header does not give a cut scalar, a selector bit or an acceptance flag. Each installed unknown is a value in the comparison chart, whose physical loading is an external operation. Name strings and addresses refer to register positions only.

Unpack both launches using projections by turns. Evolve the primary through four full integer ticks, retaining intermediate words for reversal. At each batch sum the actual prefix cells by reversible arithmetic. The split variant takes the first cut from the other mass bank via $2m_{00}+m_{01}$, implemented by a shift and the same live adder. The wrong-cut variants instead wire another actual prefix of the same evolving table to the intended actor constructor.

To build the lifted actor use linearity of the site lift in all payload bits. From the constant lift of 17, each low or high bit contributes its lifted axis $u$. To route a bit carried on axis 1, pick $b$ with $B(1,b)=B(u,b)=1$. Turns by $1+b$ and $u+b$ take the one value to $u$ and zero to zero. The masks are constructed by actual sums of the installed axes. Three conditional products implement the correction to bit zero using the Blueprint adder's controlled toggle. The gate identity is $T_x(T_{17}(y))+T_{17}(y)=xy$ on a single binary rail, with $x,y$ interpreted as zero or axis 1. This turns a register holding the actor into the true data-dependent actor. The next F18 on a fresh recipient writes body and tag together. Uncompute actor and prefix scratch before proceeding. A literal reversal of the full instruction list returns all slots to entry. The release is sampled at the midpoint. A retained publication through whole undo would require extra storage.

| Native trial | What changes | Released observation |
|---|---|---|
| [Genuine](Genuine.obl.xz) | Primary $B$ | All 19 charged cells |
| Alternate | Primary $A$ | First body 52 instead of 55 |
| [Split](Split.obl.xz) | First from $B$, remaining from $A$ | Identical to Genuine |
| [Shadow](Shadow.obl.xz) | All actors and taps moved to equal clean copies | Identical to Genuine, intended recipients untouched by the hits |
| [Forged](Forged.obl.xz) | First displayed value formed by a profile sum on a copy, with no F18 hit at the demanded position | Identical to Genuine |
| Skipped | First actual turn receives the zero actor | First released tag zero and body 1 |
| Quiet and [WrongCut](WrongCut.obl.xz) | On Blueprint II the first true and next cut are both zero | All released cells coincide |
| Lower and Rival | Wrong lower cut on the two-atom pair versus truthful counterpart | All released cells coincide despite distinct true geometry |

The diagnostic harness has separate access to the actual recipient and shadow assignments and post-undo inputs. This stronger view is used to check the countermodels. The ordinary receiver sees only the ordered 19 released cells. The success forgery is intentionally a different allowed physical implementation of the delivered interface. A trusted verification of the executed instruction and actual route would change the hypotheses. None of these controls establishes its own physical assignment.

## 5. Resource ledger and replay

Genuine uses 64 declared ports, 2,016 independent off-diagonal comparison entries and one additional native self-sum for nil. With the replacement core the table, interpreter, two prepared mass banks, exact numeric scale and program issue are provided. Cells 1–22 hold the axes, 23–64 raw mass, 65–83 potential recipients, 84–102 mirrors and 103–124 constructed constants. Slot 0 holds nil. There are 210 unpacked rails. Every remaining value up to the peak of 1,202 slots is charged, including 867 positions above the constant and input rails. This allocates 26,444 binary coordinates at the full rank. It is one construction, with no optimality assertion for arithmetic or temporary space.

| Block | F18 calls | Sums |
|---|---:|---:|
| Calibrate and install | 0 | 170 |
| Unpack both inputs | 1,008 | 1,050 |
| Four complete mass steps | 14,400 | 18,672 |
| Prefix, actor, issue and local cleanup | 3,167 | 3,966 |
| Reverse all | 18,575 | 23,858 |
| Total | 37,150 | 47,716 |

The 84,866 instructions use 8,237 distinct directed source-target pairs. A direct slot word needs two 11-bit indices and one opcode, or 424,330 bytes in the two-16-bit-index plus byte format. A sequential pointer through halt takes 17 bits. On $B$ 20,844 instructions actually change their destination. All other calls are charged. The output interface may compare 13 rails for each of 19 cells, 247 binary results. In the stronger harness all 22 axes are compared on 1,316 samples, 28,952 results, including every final slot. The Rust source judgment is for one probe row. The Python checker separately validates them all and verifies the interpreter's source hash. Each of the ten trials has a reversed judgment required to fail. Per-trial ledgers include source and tape hashes.

Run `bash verify.sh` with `B` set to the compiled interpreter. To inspect a saved native file, use `xz -dc Genuine.obl.xz > /path/to/a/fresh/Genuine.obl`. The replay recreates the exact expression bytes, compares the shipped compressed cases before running them, and regenerates the Lean identity from the matrix. All necessary peer code is in the surrounding archive. No physical selector, site monitor or progress mechanism is certified by invoking the evaluator.
