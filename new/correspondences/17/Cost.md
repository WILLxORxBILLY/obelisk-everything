# When the advance cannot be trusted

Here the input is a recorded list, with arbitrary stable signs. No common action is promised. Counts refer to different resources and must not be added across models.

## Two exact history codes

Use [Closure](Closure.md)'s section and write the supplied versions as
$$P'_{ia}=(-1)^{z_{ia}} P_i S(d_a).$$
There are 4,096 independently variable bits. The following are necessary and sufficient for the indicated kinds of consistency.

| Requirement | Exact form | Dimension | Independent binary checks |
|---|---|---:|---:|
| Same installed signs on all laps, free initial choices | $f_i+g_a$, $f_i=\ell(x_i),\ g_0=0$ | 272 | 3,824 |
| Same and one linear change of orientation on the roster span | above with g linear | 268 | 3,828 |
| Any single multiplicative lift, free initial choices | $f_i+g_a+\kappa w_i+(i\bmod2)u(a)$, u linear | 276 | 3,820 |

Here w is the sign list from the s twist relative to Φ, with $w_0=0$. The last row follows by splitting a character into W and U parts. The U part adds u at each step. The c bit and three drift bits are independent by the return tests. For the first row every hit pattern is independent of address and the address factors commute with the actors. Thus increments agree, giving the stated factorization by [Closure §3](Closure.md). The second row follows by the direct sum. Extraction is explicit. Read the address-zero list, solve for the actor signs, and take the seven phase-zero differences as offsets. For the third row measure the common timing syndrome and the three basis drifts, subtract them and check the first row.

For the first row use 247 zero-address timing tests, and 3,577 rectangles with corners $(i,0),(i,a),(i+1,0),(i+1,a)$ for every $a\ne0$ and $0\le i<511$. These force each offset constant along the path. The second row adds the phase-zero address planes 0123, 0145, 0246 and 1247. They solve for the four dependent offsets. The counts equal the codimensions, hence all checks are independent. A single endpoint change at $(511,0)$ violates just the last of the **timing** checks in the consecutive basis. A constant offset on address seven alone passes the first row but fails the second. Drift $z_{ia}=(i\bmod2)a_0$ passes the third and fails the first. Here $a_0$ denotes the low address bit.

## A sharp delay and work law

A test takes one retained target of known grade, adds parents by positive left writes in increasing phase order (specified tie order for addresses), ends at the starting grade, and reads one relative sign. One version can feed several tests. Charge each use. The input signs enter a test as the parity of a subset, even with sign-independent constant controls. Delays are last minus first in a linear lap, without wrap. Lower bounds permit adaptive tests on the accepting path, with no sharing of internal partial products. They do not charge time for capture, copies, idle storage, alignment, target setup or readout. Thus the word counts below are not total physical runtimes.

Consider first a single address of length $2M$, where M and b are powers of two, $2\le b\le M/4$, cyclic rank $r=M+b+1$ with annihilator $(1+t)^r$, and require that the sign difference from a known trajectory factor linearly through the grades. Put $N=M-b-1$. Binary tests need rank N on acceptance, since otherwise another history outside the code has the same replies. Conversely any basis suffices. For unrestricted calibrated parity measurements the optimum is

| Maximum span | Minimum total parent uses |
|---|---:|
| below r | impossible |
| r through $M+2b-1$ | $8N$ |
| $M+2b$ or above | $4M-8$ |

**Proof.** Every legal parity on acceptance annihilates the entire code in the fixed conjunction model. For adaptive membership this last assertion requires care. Here each admissible test is itself a zero-grade relation (or an allowed dual parity), so it annihilates the code. If arbitrary adaptive nondual tests are allowed, their span on the positive path must contain the dual but individual weight bounds need not follow. We make no such broader claim.

The relation polynomial has the form $(1+t^M)v$ with degree of v below M and v divisible by $(1+t)^{b+1}$. It has span at least r and weight divisible by four. The N shifts of the mask
$$\{0,1,b,b+1\}+\{0,M\}$$
are triangular with span r. Weight four occurs precisely when v has two terms with spacing divisible by $2b$, since the multiplicity of $1+t^j$ at one is the low set bit of j. This requires span at least $M+2b$. Such relations span dimension $M-2b$ by successive differences along each residue class. At least $b-1$ further relations cost at least eight each. To attain the bound take all consecutive differences with spacing $2b$ doubled at M, and the first $b-1$ shifts of the eight-term mask. Indeed folding v modulo $1+t^{2b}$ leaves two equal b-blocks of even weight, and these shifts give the adjacent incidence basis on b points. At one more tick replace the eight-term masks by shifts of
$$\{0,b,b+1,2b+1\}+\{0,M\}.$$
They have identical folds. This proves the table.

**Positive realization for the actual lap.** For a test with phases $i_j$ the target y needs initial comparisons
$$B(y,x_{i_j})=1+\sum_{k<j}((i_j+i_k)\bmod2).$$
This follows by induction. All masks used have even crossing count between parity sides, and the same-parity normalizations cancel. In the new eight-term mask, successive equal-parity runs have even length. Thus the raw actor 526, comparing one to every phase, suffices at span 273. It also works on rectangles and planes. Their canonical product is +1 by commuting address factors and cancelling square signs in pairs.

There is another exact resource trade here. Count **distinct preselected initial probe profiles**, allowed from the actor span, for the minimum work schedule at each listed delay. A fresh copy per test is allowed.

| Delay | Tests | Positive writes | Fewest probe profiles |
|---:|---:|---:|---:|
| 265 | 247 | 1,976 | 3 |
| 272 | 247 | 1,016 | 2 |
| 273 | 247 | 1,016 | 1 |

At 265 the degree bound after removing the first monomial forces exactly the consecutive basis. A start i requires pattern 1001 twice. Consecutive starts conflict, and so do starts separated by eight. Starts 0 through 8 give an odd cycle. Grouping by start modulo three works, taking a 256-periodic observer equal to one at residues i and i+9 modulo three within the first half and zero elsewhere. The two residues coincide. The exact actor combinations are in [atlas.json](atlas.json), obtained by elimination. The last first-half tap never exceeds 255.

At 272 take $a_{510}+a_{524}$ and its complement by $a_{526}$. Their restrictions on the required positions are checked by exact substitution in [audit.py](audit.py). For the lower bound every minimum-work basis must span the full space of weight-four differences by weight-four tests. Every phase occurs there, so a single probe would have to compare one everywhere. For a remaining weight-eight test with nonzero fold, its first-half v has four distinct residues, two opposite pairs modulo 16, by the equal-block condition. At span at most 272 they lie in an interval of length at most 16. In increasing order they alternate between the two classes modulo eight. To span the full even subspace on eight residues at least one such test must link opposite parities. Its first two phases have opposite parity, defeating the all-one probe. At 273 the replacement above removes this obstruction. These probe counts concern fixed initializations, without intervening probe recoding. A binary sum of actors is not automatically available by positive production.

## Eight addresses and optimal cost

For the first two history codes take the tests just given with the 273 schedule. **The exact costs are 15,324 and 15,340 positive parent writes.** For the lower bound project each mask by summing addresses at each phase. Its projection lies in the single-address relation code. The projections must span that code, which is already present at address zero. Every nonzero test has even weight since it annihilates constants. No weight-two test can annihilate every grade character because the grades are distinct. Seven independent projected directions lie outside the span of weight-four differences and need at least eight entries each. Thus for codimension h the cost is at least $4h+28$. The constructed tests attain equality. These lower bounds apply to individual dual parities, including closed products of the listed versions alone. Extra compensating controls that allow nondual tests are outside this model.

For a conservative parallel implementation allocate 3,828 targets of one type and issue the specified copies and comparisons. A final relative read per target and an accepting conjunction suffice. This construction grants indexed availability and fanout. A target restored in grade can be reused with a known running sign or a relative comparator. No passive interaction schedule, coherent superposition, physical copy process or online identification follows from the count.

## Exact deterministic streaming memory for explicit sign input

With a public clock, whole phases arriving together, a single pass, terminal yes/no and irreversible rejection allowed, the minimum peak state counts are
$$2^{247},\qquad 2^{254}+1,\qquad 2^{250}+1$$
for one address, free starts and one orientation respectively. Indeed every timing check is a first-half parity equated to the same second-half parity. Accumulate 247 parities by XOR, requiring zero at the end. Save seven offsets or three basis offsets at phase zero, checking each phase immediately (including dependent offsets). A rejecting sink suffices. At the midpoint every syndrome occurs by independence of the first-half v masks. Every allowed offset is independent of that choice. Each live pair has a nonempty set of completions disjoint from every other pair's set. A dead prefix is reachable for multiple addresses. These residual languages force the stated widths. The extra sink raises the fixed binary capacity by one bit in both multiple-address cases. This counts neither the phase clock nor signed physical targets. A bijective machine cannot generally coalesce all rejected prefixes into one sink.

## Boundaries

Agreement up to orientation is weaker than provenance. Even on accepted records, adding a grade character changes the actual replies without changing the consistency verdict. A sign-blind compression identifies all sixteen twist types, so a continuation needing their four bits cannot factor through it. With the promised signed interface the four relative bits are sufficient for precisely that decision family. This is the December 21 preservation test applied to a new domain. It neither certifies that the same source returned nor supplies the missing intervention.
