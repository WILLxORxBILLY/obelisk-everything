# H · A five-dimensional reusable AND cell

[Report 17](../REPORT.md) · [Generator](switch.py) · [Exact data](switch.json) · [Test log](switch.log) · [Lean](Switch.lean) · [Dependencies](Switch.log)

## H1. Sharp local threshold

A scalar transcript lists triples $x,y,z$ and the observed bits $C(x,y,z)$. An extension is **one whole reusable product** obeying all those equations, over the binary dot metric in the disclosed basis. Count products, equivalently unordered orthonormal frames by [Reuse-rigidity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md). Throughout H a potential source may implement **any** such frame. A physically narrower class needs independent realizability proofs. H asks about logical inference from a fixed transcript. Choosing and acquiring more answers is a different resource.

**Theorem.** Suppose a printed collection of orthogonal blocks with disclosed orthonormal bases is enforced by the transcript, or required in the model. Products are direct sums. Allow arbitrary individual scalar triple observations on the total space.

* Through local dimension four, consistency, witness construction, counting, uniqueness and the possible answers to any additional scalar triple take deterministic polynomial time.
* At local dimension five, there is a polynomial transformation from 3-CNF giving exactly **one plus the number of satisfying assignments** many extensions. A baseline extension is known. A single distinguished scalar differs from that baseline precisely on the other extensions. Each observed bit can be zero with each probe leg of weight at most two. Alternatively **every** probe leg, even for the distinguishing question, can be an individual disclosed basis vector, with mixed answers and an explicitly computed baseline. The latter construction uses auxiliary blocks of dimensions one and three. The block partition in that version need not follow the disclosed coordinate axes.
* Thus existence is NP-complete after requiring the opposite answer. Even given a compatible baseline, deciding whether another product exists or the one answer can change is NP-complete. Deciding uniqueness or whether the baseline answer is forced is coNP-complete on those baseline instances. These hardness statements hold also for unrestricted ambient products, since the transcripts themselves enforce the decomposition. They concern a family of growing total dimensions with a fixed **local** bound. They do not assert hardness on a five-dimensional space.

Membership uses a polynomial-size binary basis matrix. Check orthogonality, evaluate every prescribed triple, and compare product tables on basis triples to check difference if needed. A sorted column list eliminates permutation multiplicity. On the opposite-answer instances the construction is parsimonious. On arbitrary possibly empty inputs, exact uniqueness also requires existence. We do not assert coNP membership for that combined question.

## H2. Where AND appears

[The peer aperture proof §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md) gives one unordered frame through dimension three, two in dimension four and six in dimension five. This can also be checked directly by the increasing odd-column recursion in [switch.py](switch.py). For dimension five a norm-one column has weight one, three or five. Weight five is incompatible with any further odd column. If all are weight three, their complementary pairs intersect pairwise in exactly one point. A pair family of this kind is a star or a triangle, since after $ab,ac$ the only pair avoiding $a$ is $bc$ and then no fourth pair works. Five such pairs are impossible. A unit column leaves a rank-four frame, where weight-three columns are exactly the complements of the unit vectors and orthogonality permits only the full complement change or a permutation. Hence one gets the identity and the five complement-four moves.

In direct sums each triple response adds the independent block contributions. Each two-choice block contributes an affine function of its choice bit, regardless of the weight of the legs. Solve the linear equations over $\mathbb F_2$, including either answer to a requested continuation as needed. A consistent transcript with $k$ free bits has $2^k$ extensions. Synthesis selects a solution by back substitution. These procedures use the disclosed blocks, not a search for an unknown partition.

In a five-block let $ijk=C(e_i,e_j,e_k)$ for distinct local indices. Put
$$
 (a,b,c,d)=(012,013,023,123).
$$
Read this as the integer $a+2b+4c+8d$. Complementing a four-subset gives a one exactly on the triples it contains. Consequently the codebook is $0,1,2,4,8,15$. The all-ones vector is the unit. Summing a distinct pair's triple over the third index gives zero, and repeated entries vanish for that pair. Therefore
$$
 x=024=a+c,\qquad y=034=b+c,\qquad w=014=a+b .
$$
One observed zero $d=0$ gives the following entire residual language.

| Code | $x$ | $y$ | $c$ | $w$ |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 1 | 0 | 0 | 1 |
| 2 | 0 | 1 | 0 | 1 |
| 4 | 1 | 1 | 1 | 0 |

This cell computes $c=xy$ and $w=x+y$, with exactly one local product for each input pair. The AND is a constraint on **possible whole products**. No physical execution follows from its existence. All four rows pass every reuse test. Supplying successful reuse tests on the true product, including all pair sums, cannot by itself remove a row.

## H3. A switch with a unique inactive completion

Start with $n$ indexed variables and $m$ signed clauses of three literals, allowing repetitions. Charge the variable list explicitly or renumber the distinct variables appearing in the formula. Construct $B=1+n+2m$ five-blocks. Observe every mixed distinct basis triple to be zero. By symmetry and calibration this extends to mixed triples with repetitions. Thus distinct blocks annihilate one another and multiplication on each block stays inside that block, by testing against every exterior direction. Conversely every direct sum satisfies these pins. A singleton coordinate may be added with the same separation rule to make the total dimension even.

Include $d=0$ in every cell. Each pin is one scalar triple. To identify two ports on different blocks, add their respective three legs componentwise and ask for zero. The six mixed terms vanish, so that one weight-two triple enforces equality. No joint oracle for XORs of answers is needed.

1. The switch cell has $y=0$ and free $x=s$.
2. Variable cell $i$ has $a_i=0$ and $y_i=s$. Because $a_i=x_i+c_i=x_i(1+s)$, the input $x_i$ is zero when $s=0$ and arbitrary when $s=1$.
3. For a positive literal on $i$ take $w_i$ as its failure bit, for a negative literal take $x_i$. These are all zero at $s=0$ and exactly the false-literal indicators at $s=1$.
4. For each clause, feed its first two failure bits into cell $p$. Feed $c_p$ and the third failure bit into cell $q$. Pin $c_q=0$.

The $J=B+1+2n+5m=2+3n+7m$ local pins and identifications leave precisely the all-zero product code at $s=0$ and one product code per satisfying assignment at $s=1$. Uniqueness of the local truth table gives uniqueness of **all** intermediate completions. In particular even the identity frame is a known baseline. The one further query $x$ on the switch reads $s$. Pinning it to one enforces satisfiability. Forcing a baseline answer here quantifies over a nonempty fibre.

The mechanism is distinct from [Report 16 G2](../../closure/graph/README.md#g2-the-first-hard-rank-is-exactly-three). That proof hides graph colours and obtains a two-site boundary of real rank one or three. Here the only remaining visible site may be the switch, with support $\{0\}$ or $\{0,1\}$, both of real cut rank one. No graph colouring or expensive truth-table translation intervenes. Evaluation on a printed candidate stays easy. The difficulty lies in projecting the admissible completions.

## H4. Eliminate all weight-two legs

The following coordinate construction is useful when only basis triples are permitted. It is computable without knowing whether the given formula has any model. Work first in a design basis. Keep the $B$ five-blocks. Take the $J$ local queries of H3 **and** the switch query, and list all $L=3(J+1)$ leg occurrences $a_j$, indexed from zero. We replace the mixed-zero constraints by an explicit family of projector pins.

Add $L$ three-blocks, one residual singleton $z$, and if necessary a second singleton to make
$$D=5B+3L+1+\delta,\qquad \delta=(5B+3L+1)\bmod 2$$
even. Use as the first $H=B+L+\delta$ disclosed unit coordinate vectors the all-ones vectors $u_A$ on the five- and three-blocks and the extra singleton if present. Each has norm one. The residual singleton $z$ is **excluded** from this list.

For each leg $a_j$ add the unit vector of each five-block on which that leg has odd parity, obtaining $v_j$. Here and below the unit of a block means the all-ones vector on it. This makes $v_j$ orthogonal to the disclosed units. In three-block $j$ take $p_j=110$ and $q_j=011$, an even hyperbolic pair. Set
$$
 c'_j=p_j+\sum_{k<j}(1+\langle v_j,v_k\rangle)q_k,\qquad
 h_j=v_j+c'_j+z .
$$
The $h_j$ have norm one and are orthogonal to the units. For $k<j$, their mutual inner product is
$\langle v_j,v_k\rangle+(1+\langle v_j,v_k\rangle)+1=0$.
Add them as distinct disclosed basis vectors. Distinct occurrences can have identical original legs.

**Completion.** The orthogonal complement is nondegenerate and nonalternating. Its characteristic vector, representing $t\mapsto\langle t,t\rangle$, is the orthogonal projection of $z$ to the complement, since the ambient characteristic vector is the sum of the unit axes and $z$. This projection is nonzero. Indeed a combination of the $h_j$ and unit axes giving $z$ must have every $h_j$ coefficient zero by pairing with $q_j$. The units alone cannot give $z$. In a nonalternating residual space of dimension above one choose any odd vector other than its characteristic vector. Such a choice exists since exactly half the vectors are odd. One finds it in a spanning list by taking an odd vector and, if it equals the characteristic vector, taking another independent odd vector or adding an independent even vector. Its orthogonal complement again has nonzero characteristic vector, equal to the previous characteristic vector plus the chosen vector. Repeat, ending in a norm-one line. This is polynomial elimination. Denote by $Q$ the orthogonal matrix of all disclosed basis rows expressed in the design coordinates. The identity design frame appears as matrix $Q$ in disclosed coordinates.

**Projection enforcement.** For each disclosed unit axis, prescribe every basis triple involving that axis to agree with the computed reference $Q$. Repetitions need no probes. This fixes the entire linear multiplication operator $M_{u_A}$ to the orthogonal projector onto its design block. Associativity then gives
$$
 M_{u_A}(x*y)=(M_{u_A}x)*y=x*(M_{u_A}y).
$$
Therefore the blocks are ideals and annihilate each other. The intersection of the projector kernels is the remaining singleton $z$ and is an ideal by the same equations. Every three-block and singleton has a unique product. The five-blocks are free. Conversely every such direct sum passes the projector pins, since each block has the specified unit. These pins are sufficient under the reusable completion requirement. They do not assume the true source is already attached.

**Remaining probes.** Prescribe the $J$ triples of the corresponding $h_j$ axes to equal their reference answers. For every direct sum admitted above, the difference from the reference vanishes on all padding blocks and whenever a five-block unit is inserted. Hence the difference on each triple equals its difference on the original $a_j$ legs. H3 gave zero reference bits on those original queries. All $J$ constraints are therefore identical to H3, and the change in the additional query is exactly $s$. Each prescribed observation is now a single basis triple. The raw switch value can be complemented in this representation.

## H5. Length, checks and limitations

For the direct version put $d'=5B+(B\bmod 2)$. The number of printed replies is $N=\binom{d'}3-10B+J$. For the basis-only version it is $N=\binom D3-\binom{D-H}3+J$. Compute the logical bit length using Elias gamma headers for ambient dimension $r$ and $N+1$, then $N$ triples with one answer bit each, then the unanswered triple. Use $k=d'$ bits per mask in the first format and $k=\lceil\log_2 D\rceil$ per coordinate in the second. The second also includes $D^2$ bits for the baseline matrix. Thus the length is
$$
 |\gamma(r)|+|\gamma(N+1)|+(3k+1)N+3k+
 \begin{cases}0&\text{direct},\\D^2&\text{basis}.\end{cases}
$$
Radices are fixed by the format. Print each integer most significant bit first. The implementation hashes the logical ASCII digits in generator order. No baseline or hidden labels are needed to form the constraints. Even dimensions also admit a fixed nondegenerate alternating pairing in the separated operator model. This alone gives no actual port construction.

| Clauses | Products | Direct dimension / bits | Basis dimension / bits | Raw basis continuation |
|---|---:|---:|---:|---|
| $(x,x,x)$ | 2 | 20 / 67,922 | 138 / 7,272,445 | 1 or 0 |
| Previous and $(\neg x,\neg x,\neg x)$ | 1 | 30 / 365,851 | 212 / 26,744,999 | 1 |
| $(x,\neg y,x)$ | 4 | 26 / 202,745 | 170 / 13,637,103 | 1 or 0 |

[Switch.lean](Switch.lean) proves the six-code pin and gate lemmas, full switch reflection and uniqueness of encoding for arbitrary variable and clause index types at the local-code level. The frame classification, projection argument, basis construction, bit bounds and complexity reductions are written proofs. The standard-library generator independently enumerates the local frames, exhausts the pinned cell words on the fixtures and 64 further signed single clauses, and checks the actual orthogonal frames against every explicit scalar observation on the three printed fixtures. It also compares query differences under single-cell perturbations. The data contain all model codes, query recipes, sizes and stream digests. They contain no measured history.

~~~sh
python3 -IB switch.py | diff -u switch.log -
lean -j2 -DwarningAsError=true Switch.lean | diff -u Switch.log -
~~~

Run from this directory with Lean 4.36.0. Use `python3 -IB switch.py --write` to regenerate [switch.json](switch.json). A full source permitting additional genuine measurements could answer the missing scalar directly. The reduction constrains a compiler trying to **infer** it from existing evidence, and supplies no complexity separation.
