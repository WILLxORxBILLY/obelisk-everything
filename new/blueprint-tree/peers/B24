# 24 · Minimum physical width of the original packet

[Operational closure](REPORT-23.md) · [Computation](operational/network/affine.py) · [Native register](operational/network/Store.obl) · [Exact witnesses](operational/network/affine.json) · [Interactive plates](operational/index.html)

**With the same 512 necessary future classes, minimum persistent width can be 9, 256 or 510 bits.** A fourth relevant number is ten, the minimum *writable* width with a particular in-place reversible gate library. This tests a proposed compiler. An invariant record alone gives no instruction to move its contents. Even the rank of the linear orbit of the answers can charge too much when readout is allowed to be nonlinear.

## 1 · Fix one genuine input and one continuing register

Use the [original packet and first four columns](operational/packet/PACKET.md), one active address at a time. The apparatus receives the actual nine raw bits at installation. At a fixed chart $Q$ these cover all codes exactly once. At phase $i$ the terminal answer is the supplied sign bit $s_i$. Use the prescribed chart $Q_i=\sum_{j=0}^8 2^j s_{i+j}$, with indices modulo 512, or explicitly change to [the optimized assignment](operational/peer/entropy/Control.md). The named commands are advance $a:i\mapsto i+1$ and, when offered, pulse $b:i\mapsto Q^{-1}(Q_i\mathbin{\oplus}1)$. Also require inverses. The index $i$ is a coordinate in the proof. No index, fresh packet, sensor history or elapsed time enters a later step. One terminal function reads the register on every history. Commands use separate fixed blocks. A variable command wire and selector would be additional resources.

Here are the minima with affine binary updates including a supplied constant, unrestricted installation from the nine raw bits, and the indicated readout. All lower bounds permit multiple physical representatives per phase and affine maps singular on the ambient space. The upper bounds give genuine affine permutations and restore the actual preceding code.

| Commands | Distinguishable cases | Arbitrary terminal decoder | Affine terminal decoder |
|---|---:|---:|---:|
| Advance | 512 | 256 | 264 |
| Advance and optimized pulse | 512 | 256 | 264 |
| Advance and prescribed pulse | 512 | 510 | 510 |

**Theorem 24.1 · A period bound independent of decoder complexity.** Suppose a family of commands permutes a finite set of jointly distinguishable meanings. Every meaning can be lawfully initialized. Fix any command word inducing permutation $\pi$. In a $d$-bit affine realization let $F$ be the homogenized matrix of the word on $d+1$ coordinates.

* For every cycle length $m$ of $\pi$, the order of $F$ on its stable image is divisible by $m$.
* If $2^e$ divides a cycle length, $e\ge1$, then $d\ge2^{e-1}$. For distinct odd primes $p$ in the lengths, distribute them into groups. A group charged to the same irreducible factor costs at least $\operatorname{lcm}_{p\ {\rm in\ group}}\operatorname{ord}_p(2)$ dimensions. The sum for some such grouping is at most $d$.

**Proof.** A reachable register cannot describe two meanings. Some common continuation followed by the one decoder would have to distinguish a code from itself. Repeating the word from a loaded member of each cycle eventually repeats physical codes. Every sufficiently late code lies in the stable image, on which $F$ is invertible by stabilization of rank. Returning after its order must return the same meaning. This proves divisibility without assuming every visit to a meaning has the same code.

Over a splitting field each nonzero eigenvalue has odd order since it belongs to a finite field of characteristic two. A unipotent block of size $h$ satisfies $(I+N)^{2^j}=I+N^{2^j}$. Thus a factor $2^e$ requires a block of size greater than $2^{e-1}$. For each odd prime in the order some eigenvalue has order divisible by that prime. An eigenvalue of irreducible degree $k$ has order dividing $2^k-1$, giving the stated divisibility of $k$. Distinct irreducibles add their degrees. The homogeneous coordinate requires the additional factor $X+1$ even when the linear part is singular. This proves both bounds. They are necessary in general. The witnesses below make them sharp here.

**Apply it.** Nine future observations, each made as a possible terminal test, distinguish all phases. Advance is a 512-cycle. For the prescribed pulse use this word **in execution order**.

$$a^{81}\ b\ a^{280}\ b\ a^{154}\ b\ a^{6}\ b\ a^{381}\ b.$$

Following the 512 raw codes gives exactly two cycles of lengths **139 and 373**. Both numbers are prime. The orders of two are 138 and 372, with least common multiple 8,556. Separate factors cost at least 510 and a common one costs even more. The [integer check](operational/network/affine.py) derives the permutation directly from the trace, counts cycles and checks primality and both orders by exhaustion. It uses neither a postulated linear encoding of the meanings nor equal starting weights.

## 2 · Matching registers and one common decoder

Write $P_k(i)=\binom ik\bmod2$. By expanding $(1+X)^i$ with binary powers these are the square-free monomials of the phase bits indexed by masks $k$. They form a basis by triangularity. Under advance, $P_k$ becomes $P_k+P_{k-1}$ for positive $k$, also at wrap since $\binom{512}k$ is even for $0<k<512$. Hence a column with largest index $m$ generates precisely $P_0,\ldots,P_m$ under shifts and sums. Apply the shift plus identity repeatedly and use triangularity.

For advance store $P_1,\ldots,P_{256}$. This includes all nine phase bits at power-of-two indices. The sign has highest index 264 and the only mask at or above 256 is 264, as verified by the binary subset transform. Read that term as $P_{256}P_8$. **One product** suffices on readout. With a purely affine readout all delayed answers must be affine functions of the *same installed columns*. Their span has dimension 265 including the constant, forcing 264 stored bits. Storing through $P_{264}$ attains it. For the optimized pulse, the same transform of every basis column after the pulse has maximum index at most 256 or 264 respectively within each bank. Both spaces are invariant. Invertibility follows from the permutation on phases and finite dimension. Full affine span of the installed codes ensures the inverse on that span is an actual affine inverse. Installation is possible by a truth table of the raw input. A crude upper budget is all $512-10=502$ nonlinear monomials on nine bits, formed in degree order with one product per new mask, then sums. The nine raw readings themselves are necessary for these panels.

For the prescribed pulse store the following 510 bits directly on the raw code $q$.

$$v_i(q)=[q=i]+[q=511],\quad 0\le i<510.$$

Recover $v_{510}=1+\sum_{i<510}v_i$ and set $v_{511}=0$. These columns together with 1 span the entire 511-dimensional even-weight function space. For **any** raw permutation $\sigma$, wire
$$v_i(\sigma q)=v_{\sigma^{-1}i}(q)+v_{\sigma^{-1}511}(q).$$
The decoder sums the odd-indexed $v_i$, including the zero convention at 511. The resulting bit is $q_0$ also at $q=511$. Every inverse uses the inverse permutation. This supplies the sharp affine upper bound. The earlier [Report 25 orbit calculation](operational/peer/entropy/Control.md) uses linear coordinate counts 265 and 511. Removing the free constant accounts for one bit. Allowing nonlinear readout further reduces only the first of these two optima.

### Installation has a different lower bound

With an **affine decoder** in the prescribed two-command task, all delayed answers are affine functions of the installed code. The shift argument already gives $P_{22}$. Its pulse pullback has highest mask 510. Shifting again gives the full space through 510. This applies to arbitrary redundant codes and widths. The raw bits with constant span ten columns. Every `change` gate can add at most one independent column, hence at least **501 products** are necessary even with shared intermediates.

They suffice. On the low eight bits form all 256 indicators $d_i$. Starting with two complementary indicators, split each level on the next bit, computing all but the last upper half by products. Recover the last by summing the others with the new bit. This costs $\sum_{r=1}^7(2^r-1)=247$. With top bit $h$ form $h(d_i+d_{255})$ for $i<254$. Recover the term at 254 as the sum of those terms with $h$. These 255 terms give $v_{256},\ldots,v_{510}$. Adding the corresponding low indicators gives $v_0,\ldots,v_{254}$, and $d_{255}=v_{255}$. Total $247+254=501$. Discard the redundant output. [Store.obl](operational/network/Store.obl) executes this bank, both updates, one feedback and the common readout. The independent evaluator compares all 7,906 named truth columns including the three test references, each at all 512 inputs. References have no path to a register bit. The native controls are also reversed individually. The compiler emits combinational columns. Persistent hardware, actuator routing and a command source are explicit additional premises.

The decoder hypothesis matters. With unrestricted width and nonlinear decoding, load slot $j$ with the nine bits $q\oplus j$ by affine wires. A command permutes all 512 slots according to its permutation of raw codes. The unique all-zero slot starts at $q$ and follows the true code. The one decoder adds the zero tests on odd slots. This costs 4,608 persistent bits, zero installation products and at most $256\cdot8$ products per terminal read. Inverse commands undo the slot permutations. The 501 lower bound does **not** cover this contract. The optimal installation price with arbitrary decoder and exactly 510 stored bits remains open here.

## 3 · One compiler test across four levels

**Rank-four comparator.** [The bank proof](operational/bank/BANK.md) starts from full separated binary profiles, pure total named transvections, a realizable panel and arbitrary continuations. Taking adjoining hits computes exactly the joint future answers. Each irredundant basis is an executable register with one affine update per fixed name, because the pulled-back rows themselves are linear combinations of that basis. Full-domain accessibility gives all syndromes. Visible refusal adds every guard before closure. On probe 1, actor 8, loading the old reading alone seeds the illegal tie $1\sim5$. A legality output forces an answer collision at the first rectangular test. Sensing the additional guard gives four distinguishable states, two stored bits, one named identity update on these bits, one terminal decoder and no products. Allowing the full actor as **data** in rank four instead needs four target bits, four incoming actor bits and exactly eight products for the joint guard and updated syndrome in the stated forward bank. A receipt kept for later use counts separately.

**Five meanings.** The [smallest affine obstruction with total permutation commands](operational/force/FORCE.md) needs five addresses, three persistent bits with one paid update product on one named edge or four with all updates affine. Here a cancellation test on a legal four-point subset detects a failure that every equality test misses. A separate six-edge shared-port example defeats every rectangle test on filled squares. This is why 23.3 tests the annihilator of the actual rows.

**Rank-four histories, no free time or action.** Require a word decoder for every feasible guarded word of length at most eight including the empty load, all proper feasible ordered joins, and restoration of the two actual child codes at each such join. There are no unit joins. [Report 20](REPORT-20.md) gives the exact per-spelling multiplicity for a public receipt scheme $\tau_n$, depending only on the cut and total size.

$$t_1=1,\qquad t_n=\max_u\sum_{i:\tau_n(i)=u} t_i t_{n-i}.$$

Let $N_{n,g}$ count words with complete effect $g$ at size $n$. When the register itself must supply both $n$ and $g$, the sharp simultaneous count is

$$1+\sum_{n=1}^8\sum_g N_{n,g}t_n.$$

Indeed different words are disjoint under the decoder, and the selected shapes in the inverse lower bound demand this many representatives per word. Conversely concatenate the blocks, index within them by word rank and then the shape label. Each split uses a separate interval within its receipt. On a join rank the concatenation and pack the child labels in the corresponding interval. On the actual receipt undo by interval location, quotient and remainder, then split the ranked word. The same schedules optimized by increasing size minimize every $t_n$ together, since each step is monotone in prior costs. Refusing an incorrect receipt by provenance is a different contract.

| Actual receipt alphabet | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Labels per word at eight | 429 | 22 | 7 | 3 | 2 | 2 | 1 |
| Bits in a fixed-width receipt | 0 | 1 | 2 | 2 | 3 | 3 | 3 |
| Register bits without an external block index | 37 | 33 | 31 | 30 | 30 | 29 | 29 |

[Exact counts and packed examples](operational/archive.json) include 109,127,971,201 states for anonymous undo and 278,592,631 with the cut. For $a(aa)$ and $(aa)a$ the anonymous codes are 241 and 242. With two symbols the code can be 241 on both, using distinct receipts. Reversing an entire derivation now requires supplying the receipts at the corresponding earlier calls. A stack of retained receipts would itself be charged. [Replay](operational/archive.py) exercises 410,895 interval endpoint restorations and rejoins. The construction above proves the all-joins result. The [latest Blueprint scan](operational/peer/scan/README.md) implements routing and arithmetic for a supplied geometric recognizer and terminal weights, including a 44-bit rank-six example. Its native evidence concerns a different interface. No gate count for a 37-bit anonymous in-place split is inferred from either width calculation.

### A sharp cost of carrying the actual start

The incoming [Origin 20](operational/peer/join/REPORT-20.md) proves that a particular return question under signed challenges with matching prefixes forces the signed actor histogram. Its [21](operational/peer/join/REPORT-21.md) adds a silent join shear and recovers the entire pointed binary tree. These are different rows in 23.2. The histogram cannot discharge the $aaa$ inverse. At scalar 1 the join shear vanishes. At 3 the actual column distinguishes the parses. This changes the implementation by admitting a physical join operation and sufficient arithmetic and endpoint access.

**Corollary 24.2.** Require the decoder to give the actual nonzero starting profile as well as the spelling, even for an empty load. All successful starts and all feasible proper joins at matching endpoints must be supported. With the same receipt discipline and horizon $H$, the sharp count in full separated binary rank $d$ is

$$(2^d-1)\left(1+\sum_{n=1}^{H}2^{(d-1)n}t_n\right).$$

Every nonzero target has exactly $2^{d-1}$ hitting names, and its successor stays nonzero. Each choice of initial profile and legal list requires its own block of at least $t_n$ labels by applying the anonymous restoration argument with the actual intermediate base points. Conversely number the initial profile, then each actor by its rank among the current hits. At fixed size these digits use exactly the displayed range. Append the shape ordinal. Concatenate size blocks as before. Decode to update ranks at a join and compute the split point from the left path at undo. Every input and output to the two procedures is specified by this code and the actual receipt. The elementary algorithm has only a table-width claim. It may use arithmetic, scratch and decoded paths during calculation.

**A width changes at six symbols.** In rank four through eight, the pointed count is 539,267,655 versus 523,449,916 for spelling only. They straddle $2^{29}$. For each of the other six alphabet sizes the counts differ but the rounded widths coincide. In particular anonymous restoration uses 112,286,101,575 pointed states, still 37 bits. Simply adding a four-bit start field overcharges this optimum. Omitting the field without recoding can be wrong.

For one symbol there is a stronger consequence. On the nonempty attained domain, the pointed relation at 3 and this packed code are isomorphic for join and anonymous splitting. Recursively split the relation down to leaves, rank the initial profile and successive actors and pack the shape. Conversely unrank and use the relation's actual leaf and join operations. Uniqueness of positive-pivot decoding and determinism of relation formation make these mutually inverse by structural induction. Each commutes with join by construction and with split by uniqueness. For two or more available symbols a schedule separating both size-three cuts may identify the parses, so this bijection with the full relation fails. In particular a conversion *back* from the compressed value needs information about any forgotten cuts.

[Cross-check](operational/pointed.py) imports the peer's actual [matrix implementation](operational/peer/join/join.py). It checks the isomorphism both ways on every rank-four pointed tree from 1 through three, 1,096 trees, and two extreme eight-leaf codes. It also checks all 26,460 selected repeated-actor join tests across the seven schemes. Here the peer uses split coordinates $(0,2),(1,3)$. Exchanging bits one and two converts conventions. This carrier comparison does not make the compressed algorithm a local one-bit port realization.

The updated [Blueprint 08](operational/peer/scan/REPORT-08.md) makes the accounting especially concrete. The native rank-six pop receives a 19-bit effect key, a 44-bit ordinal, operation and deeper phase. It recovers actor 63 on the reported largest example. An external phase and the special last-actor split are explicit permissions there. Treating either as free here would give a different closure.


**Packet gate group.** With unrestricted tables nine bits suffice. With in-place NOT, CNOT and Toffoli, advance is an odd cycle on the full nine-bit space, whereas every gate is even. The [ten-wire circuit](operational/packet/gates.txt) restores an arbitrary borrowed bit and has 1,397 gates. A stored chart bit, an address line that may temporarily change and a read-only address line have different contracts. [The packet proof](operational/packet/PACKET.md) gives the full 4,382-class, 13-bit construction, two-chart tests and a 15-class pair of commands that fit separately but have no common four-wire implementation. All of these address one joint state. Sampling an independent phase per question changes the problem.

## 4 · What can be forced

The [new single-double criterion](operational/peer/degree/REPORT-19.md) adds the same F19 crossing with the same names on the **entire** enlarged permutation system. Under its linked-name hypotheses a single enabled double with no positive return separates all unequal signed degrees from that loading. A finite charged register cannot meet that cut indefinitely, since the doubled permutation on it returns. Conversely, bounded anonymous undo through eight requires no such cut and grants no unrestricted lifted crossing. A uniform depth limit, a use bit and signed degree are different demands on an installation.

The [latest entropy calculation](operational/peer/joint/Packet.md) asks instead for reusable address changes by raw masks with an advance. If the delayed answer has least period $p$, equivalence modulo $p$ is the answer quotient. An added command must descend on it or force refinement to a larger admissible modulus. This follows because any increment-invariant equivalence on the cycle is a coset partition of its stabilizer. For a hidden current sign the report allows periods through 32 in its crossing test. For the **demanded** sign here the nine unique windows force period 512. The same profile loader can even support [inequivalent choices of advance](operational/peer/triangle/Pulse.md). An action table and its cost cannot be inferred from a profile table in isolation.

F1–F3 supply no compulsory lifetime, physical bank or autonomous clock. The preservation principle tests the proposed use of distinctions. F20–F22 and the [32 individual rules](operational/force/FORCE.md) locate the additional profile, consistency and implementation hypotheses. What survives as a compiler theorem is a sequence of exact tests on one input specification. Close demands under actual contexts, propagate compulsory equalities, solve the common coding and gate constraints, and charge every path into and out of the resulting device. Only the special cases with matching constructions allow any of these tests to be collapsed.


## 5 · A stronger measurement can have a cheaper register

The [new entropy experiment](operational/peer/echo/Reading.md) prices the **law** learned from exact ensemble means. It also supplies the product mechanism missing in 23.1. Conjugate an address toggle by a phase permutation and its actual undo. Repeating on the same address multiplies the pulled signs. Their span then contains joint row indicators. Without the toggle and undo this experiment need not be available.

**Corollary 24.3.** On the same 512 phases, offer advance and a fixed reversible block toggling a persistent address bit by
$$h_l(i)=s_i+s_{i+l}\pmod 2.$$
The block restores phase. Only the completed block is a command. Both address polarities are attainable and the common affine decoder reads that bit. Load from raw phase and actual initial bit. With affine transport the exact stored width, **including** the address, for $1\le l\le256$ is

$$265-2^{\nu_2(l)}.$$

For a single sign toggle the width is 265. Among all spacings whose exact translated means determine the entire unknown phase law, **261 is the minimum, first attained at spacing 12**. The earliest complete spacing 9 needs 264. Both require 1,024 unrestricted states including the address.

**Proof.** Put $S=I+N$ on Pascal columns, where $N$ lowers the index by one and kills constants. The lowest nonzero term of $(I+N)^l+I$ is $N^{2^{\nu_2(l)}}$, by binary factorization. It reduces the highest mask of the sign, 264, by exactly that power. Delayed toggles followed by address read, added to the untoggled read, give every shifted response on the *same* installed inputs. They span the whole Pascal prefix through this reduced mask. The address adds one independent column, and the affine constant saves one. Storing the positive-index prefix and the address attains the bound. If two phases have different translated answers a terminal script distinguishes them. At both indicated spacings this holds since the highest mask exceeds 255. Endpoints with different address already differ.

For completeness of the means test the translates of $(-1)^{h_l}$ over the reals, including the constant. At order $2^j$ the rational polynomial is zero on the primitive roots iff all opposite residue counts agree modulo $2^j$, by division by $X^{2^{j-1}}+1$. This polynomial is irreducible by translation and Eisenstein. The cyclic shift is diagonal in characters, so each present order contributes $2^{j-1}$. [Exhaustion](operational/echo.py) finds 172 complete spacings among 1 through 256 and minimizes the proved width on them. The remaining spacings are shifts of these responses. Spacing six has rank **497** including the constant, as in the [peer log](operational/peer/echo/echo.log), correcting 505 in that revision's prose. This leaves its first complete spacing unchanged.

If individual internal sign toggles are also legal public commands, their own 265-bit requirement returns. If only the composite is offered, synthesizing it directly avoids carrying the internal sign. The named blocks use arbitrary installation from the supplied chart, with the 502-product monomial bound above, and no products for their updates. No exact ensemble means are supplied to a single run. This is a concrete way in which changing the legal interface changes the output of a minimum-width compiler.
