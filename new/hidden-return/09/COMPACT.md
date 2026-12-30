# Appendix B · A counted fixed menu

## B1 · A small interpreter with a variable integer

**Theorem 09.3.** In the interface of A1 there is a fixed menu of 496 binary names with six exceptional ordered comparisons giving recursively enumerable completeness. With 540 names a single exceptional comparison suffices. In both, every finite horizon of the reduction has an exact finite realization. The input changes only rational correlations of degree at most four in $t=2^{-n}$.

Use a binary program with two natural registers $A,B$ and increment, tested decrement and halt. Here binary refers to the two registers. Two suffice. To see this, take a finite counter program as in [06 A5](../06/ONE-WAIT.md) and encode its register vector by the product of distinct fixed primes to those exponents. Start the first register at one by increment, the second at zero. To increment an exponent, move the product to the work register adding the prime each time, then transfer back. To test and decrement, consume groups of that prime into a quotient in the work register, keeping the remainder in finite control. If the remainder vanishes, transfer the quotient back. Otherwise restore the original by repeated additions and the remainder. These are finite programs, including the branch at each exhausted group. A jump can be replaced by an increment and a guaranteed positive decrement. Thus halting from blank is complete.

[Encode](encode.py) in base six, least significant digit first. Opcodes 1 and 2 increment $A,B$, and 3 and 4 test them. An increment is followed by one address. A test is followed by its zero and positive addresses in order. Each address $j$ consists of $j$ ones and a zero delimiter. Its value is the number of delimiters preceding the destination opcode in the entire stream. This depends only on the list of opcodes, even for backward branches. Opcode 5 halts. Append a zero delimiter after any nonfinal halt so later destinations stay addressable. A high sentinel digit 5 prevents truncation of trailing zeros. Digit zero at opcode position can also halt. This convention needs no efficient numerical coding. The integer $n$ and the dyadic input are computable.

<!-- page -->

## B2 · Fixed control

[Machine source](machine.py) · [All edges](data/program.json)

The registers are $A,B,I,N,Q$. Entry loads $N=n$, everything else zero. State F tests $I$. At zero set mode run. Otherwise decrement $I$ and set mode skip. To read a digit, repeatedly test and decrement $N$, starting with remainder zero. Advance the remainder modulo six and increment $Q$ on every wrap. When $N=0$ transfer $Q$ into $N$ and clear $Q$. Dispatch on the final remainder. The transfer is an equality between two pairs of coordinates.

| Mode | Digit zero | Other digits |
|---|---|---|
| skip | Return to F | Continue skipping |
| run | Halt | Execute opcode |
| pass | Switch to take | Continue passing |
| take | Reload $N=n$, return to F | Increment $I$ |

An increment enters take. A tested decrement selects take at zero and pass on success. Thus at every executed opcode $I=0$, and take builds the next address. Skip consumes exactly the required number of delimiters. Every microprogram terminates for well-formed input. The two halting edges return to entry.

Each of nine tests has a test and a drain label. Four possible edges per test are zero, positive into drain, drain continuation and drain exit. Only the positive edge decrements. The operation upon a successful branch, including a possible quotient increment, completes on drain exit. Every entrance into a test comes from outside the union of tests and drains. Other labels are entry, an approach to F, six approaches to remainder tests and six dispatch labels. There are 32 labels and 68 edges. Two separate bits carry the mode. These labels describe arithmetic variables inside a conditional law. They are never supplied to a read operation.

The first column need only select the unique entry edge. Its successor has the initialized registers. The mode is set by F before use. At reset leave the register values at entry unconstrained. The new entry edge initializes them again.

<!-- page -->

## B3 · A linear relation with a single drain

Work in units $U=1$. Each edge has nonnegative mass and all sum to one. Equate the five binary digits of the destination, in expectation, to those of the next source. After a pure edge each digit is extreme, forcing the intended next source. This test alone would be invalid for arbitrary mixtures. Impose the **separate total flow equation** below even for mixed columns.

For a mode bit $m$ in the unit interval require the mass demanding one at most $m$ and the mass demanding zero at most $1-m$. For total setting mass $s$ with mass $b$ setting one, impose $b\le m'\le b+1-s$ and $|m'-m|\le s$. An extreme current mode thus selects the right dispatch. For each register use $(2^{-r},4^{-r})$. Gate updates by total mass of each operation on that register. An equality $L=0$ of box bound $k$ on a branch of mass $b$ uses $|L|\le k(1-b)$. Take $k=2,4$ for the respective scale changes and one for copies. Setting a coordinate to one only requires a lower bound by the setting mass. Require elapsed value one at entry and halve on every nonreset step.

Use a single [08 A2](../08/REDUCTION.md) group comprising all tests and drains. Take $c$ its current mass, $z$ its zero and drain exit mass and $J$ the incoming mass from outside. Enforce $c'=c-z+J$ explicitly. By the edge list $J\le1-c$. Require $0\le x,y\le c$ and $0\le u,v\le J$,
$$x'=2(x-z)+u,\quad y'=4(y-z)+v,\quad 2x\le y+c,\quad 2x\le c+z.$$
Gate $x,y$ equal to the tested register by total testing mass for that register. The score lemma now applies unchanged, even on subsequent mixed columns. At a pure test it forces the correct edge and the correct number of drain steps. Induction from entry and elapsed decay force halt before a period. Conversely repeat the halting run, choosing the input scratch coordinates on arrival, zero when absent. This proves both directions at the linear level.

<!-- page -->

## B4 · The calendar can leave half the preparation unused

Use a persistent fair sign $G$. A color uses two binary probes $Y_k=G(2I_k-1)$, $k=0,1$. Prescribe $E[I_k]=1/3$, $E[I_0 I_1]=0$. Missing both means color 2. Two colors with agreement $d$ have cell masses $d/3$ on the diagonal and $(1-d)/6$ otherwise, imposed on the upper two-by-two corner using the known margins. The required sign correlation for cell mass $p$ is $4p-1/3$. Pointwise equality and disequality are therefore available. Use the constant distinct palette $T,F,Z$ with $T$ true and $F$ false. A full bit excludes $Z$.

Use the matrix $G_{ij}$ from [07 A1](../07/RECURRENCE.md) for the seven signs in order $X,A,B,C,S_0,S_1,S_2$. Mix it equally with the matrix of a fair common sign for all except an independent fair $X$. Write $g$ for each resulting entry. Use agreement $(1+g)/2$ locally. At all delays impose product zero between $X$ and each $S_l$.

Only flag 0 is needed for $X,A,S_0,S_1,S_2$. Such a flag has mean $1/3$ and is disjoint from $Z_0$. Keep just cell $(0,0)$ for their comparisons. To verify the calculation set $h_i=2I_{i0}+Z_0-1$. Then
$$E[h_i h'_j]=4E[I_{i0} I'_{j0}]-2/3=2g/3.$$
This uses the same persistent $Z_0$ at both dates. The full bits $B,C$ satisfy the same formula. Require **only flag 0** of two full bits $nA,nB$ to copy the next $A,B$ flags respectively. The calendar takes two exceptional copies.

<!-- page -->

## B5 · Forcing a positive mark

Pin $B,C,nA,nB$ to be true with probability one half each. Require $B\Rightarrow(nA\lor M)$ and $C\Rightarrow(nB\lor M)$. If the mark $M$ always has zero mass, equal means give actual equality in both implications' copies. The $h$ columns of B4 obey $2h_A-h_B+2h_C=\sum h_{S_l}$ by the zero square for both mixture matrices. Thus $b_j=E[h_X(0)h_B(j)]$ satisfies
$$2b_j-b_{j+1}+2b_{j+2}=0,\qquad (b_0,b_1)=\tfrac13(5/16,5/64).$$
The [odd numerator proof](../07/RECURRENCE.md) excludes a positive period. Some mark is positive.

Conversely on half the preparation close the exact 07 A3 word law at any period $P\ge4$ with uniform phase. Mark just the last phase, allowing both errors there. Give the other half the constant signs of B4 with no mark. The comparison laws follow by uniformly permuting the palette once, independently. On the first half each mark selects a phase, and on the second half no mark constrains the machine. This freedom permits the numerical padding in B9.

For masks $P_+,P_-$ require at least one true and $M=P_+\land P_-$. Outside the mark use opposite spare signs. Also require that a bit bad and its negation good are complementary and that bad is false at $M$. All logical requirements use nine triangles. A triangle imposes $z\in\{x,y\}$ on bits by two auxiliary colors completing a triangle with $z$ and differing respectively from $x,y$ ([06 A2](../06/ONE-WAIT.md)). For each implication use an intermediate chosen from the two consequents, then choose the antecedent from it and false. Choose true and $M$ from the masks, each mask from $M$ and true, and false from bad and $M$. This gives exactly the stated relations. The [layout](data/layout.json) lists every vertex and triangle.

<!-- page -->

## B6 · A common orientation for one-probe arithmetic

Let $\delta$ be $1,-1,0$ on colors $0,1,2$ respectively. Put $D=\delta(T)-\delta(F)$. The ordered palette is uniform on six permutations by its pair law, so $E|D|=4/3$. A new binary sign $C_*$ is forced to be $G\operatorname{sgn}D$. Indeed require correlations $2/3,-2/3$ with the two $T$ flags and their negatives with the $F$ flags. The signed sum attains $2E|D|$, its pointwise upper bound in expectation. Thus $C_*$ is constant along the wait. Impose the same four correlations between one sign and the flags of bad and good. Their difference is $\pm D$. This identifies that sign as $C_*$ times the sign of bad. Uniform relabeling realizes all four correlations in either case, independently of the probability of bad.

Use one sign $H=C_*(2h-1)$ per arithmetic event. Its ordinary mean as a bit is obtained from comparison with $C_*$. Any desired same-date intersection of two events with known means uses one sign comparison. To require a half probability under every earlier positive mark, compare $H$ against both flags of each mask at every lag with zero sign product. Taking the signed differences over flags and adding the masks yields
$$E[|D|\,1_{M_i}(2h_{i+j}-1)]=0.$$
Indeed the two mask color scores sum to $\delta(T)+\delta(F)+1_M D$. Cancel the common term by local comparisons of $H$ with each persistent $T,F$ flag. For each flag prescribe its correlation with $C_*$ times the known $E[C_*H]$. Their signed sum is zero. Persistence makes the same cancellation valid for every earlier date.

The common term cannot be dropped just because the palette is uniform. Independence from the arithmetic events is a witness choice. For necessity use the positive weight $|D|1_M$ normalized at the chosen origin throughout the row. For sufficiency use independent palette relabeling and a fair independent spare sign. The conditional half and cancellation off the mark then make every separate mask test vanish.

<!-- page -->

## B7 · One signed comparison per linear row

Take $K=4096$. Use a disjoint family of small labels, with one sign for each. Pin each ordinary mass to $1/K$, except for the input labels of B8. Pairwise zero intersections make the labels disjoint. Unused space is allowed. Any named union is forced by its total mass and inclusion of every term. Identify bad with the union of the nonentry edges. Thus under a positive weighted mark the initial edge mass is the unit by normalization and the exclusion of bad.

Divide conditional label masses by $1/K$. Replace integer coefficients by repeated label copies. Each duplicate has an equality row to its original. The [142 rows](data/program.json) produce 193 labels and 211 comparisons, including 69 copy equalities. Write $L,R$ for the two disjoint lists of distinct labels in one row. Let $l,r$ be their **ordinary** masses. The [compiled layout](data/layout.json) colors the rows with four shared reference signs. In the chosen orientation the reference bit $b$ is zero on $L$, one on $R$, ordinary and conditional mass one half. The orientation may negate the reference for the entire row. Only compatible requirements share a reference.

Use a new bit $h$ of conditional mass one half, forced one on $L$ and zero on $R$. Set $s=0$ for equality and $s=|R|/K$ for an inequality. Prescribe
$$\Pr(h)=1/2+l+s-r,\qquad\Pr(b\ne h)=l+r+s.$$
Consequently the entire downward difference has mass $r$, exhausted by $R$. The upward difference contains $L$ and has excess $s$. In every marked row the changes balance, giving $L\le R$ in conditional mass and equality if $s=0$. This argument uses nonnegative weights and pointwise inclusions. It does not assume the conditional distribution preserves ordinary probabilities.

For the converse choose a reference by filling its unassigned part to a half. Reverse it on $L,R$. On an inequality use enough additional upward changes to fill the conditional gap. B9 verifies the freedom to set the prescribed unconditional excess.

<!-- page -->

## B8 · Twenty-four copies in one step, three input frequencies

Use a separate small label for each of 24 next values. List the pairs $(a_j,b_j)$ of next label and current label in [slots](data/layout.json). All 48 labels are distinct. Give $j$ a five-bit code. Five persistent signs relative to $C_*$ are each unbiased and their prescribed local intersections force both labels into that code. One step equates the union of the $a_j$ at this date with the union of the $b_j$ at the next. Persistence and disjointness force all 24 copies pointwise. This uses no assumed joint independence of the code bits.

Three other labels $E$ have respective ordinary masses $q=1/K,t/K,t^2/K$. The first supplies the unit. For each use three new bits $H,J,J^+$ with means $q,v,v$ where $v=(1+q)/2$. Demand $J^+$ equal the next $J$ by a step. Pin $E H$ to joint mass $q^2$ at all lags. Pin the other five local intersections in the order $EJ,EJ^+,HJ,HJ^+,JJ^+$ to
$$q,\quad q^2,\quad q^2,\quad q,\quad v-q+q^2.$$
Expansion gives $E[(J^+-J-H+E)^2]=0$, with expectation over the ordinary preparation. Thus on every occupied orbit the two frequencies coincide. Averaging over all first dates and delays gives the first two moments $q,q^2$ of that frequency, hence frequency $q$ on every positive seed ([08 A8](../08/REDUCTION.md)).

For each pin a separate ordinary label has conditional mass equal to the pin and to its own next copy by B7. Hence at a fixed weighted mark the pin has constant conditional expectation in time. Averaging over its period gives $q$ even for this biased choice of weights. This imports the unit and the two initial values exactly. All other comparisons are independent of $n$ or polynomial in $t$ of degree at most four. Neither a wait order nor a halting duration appears in the guard.

<!-- page -->

## B9 · Simultaneous assignment and padding

Suppose the program halts. Take $P$ divisible by the run length including reset and by $K4^n$. Use the calendar of B5. On its active half place the run at offset zero on the marked phase and repeat it. Every logical label lies between zero and one on this pure witness, including the three sums introduced for repeated coefficients. Its required conditional mass is its value divided by $K$. For an ordinary label with phase average $a$, give the inactive half constant mass $2/K-a$. This is in $[1/K,2/K]$. Next and current copies have the same average.

The three inputs have constant masses on both halves. For $q=1/b$, give $E,H$ independent uniform initial residues modulo $b$, advance by one, read carries and set $J$ to the indicator that the first residue is at least the second. This realizes B8 including ties. Across the three first residues use a common uniform position modulo $K4^n$, reduced modulo each $b$ with respective shifts $0,4,8$. Their carries are disjoint since all moduli are multiples of $K$. Use these choices independently of the first calendar.

For the 24 pairs choose a uniform frozen five-bit slot, an independent two-cycle parity and a sufficiently fine uniform grid. At a given phase place the current label only in its slot, only on even running parity, and only where neither this date nor the preceding date has any first carry. The available fraction is at least $(1-6/K)/64>2/K$. Define the corresponding next label by actual pullback from the next date. This avoids every carry and uses the opposite parity. The other ordinary labels fit together in the eight unused slots away from carries, since $386/K<(1-3/K)/4$. These fractions hold at each phase of each half. All choices can use common rational refinements.

Each reference can now be filled to a half at each phase, because the whole label union there is smaller than a quarter. An active excess for an inequality lies in $[0,s]$. With active mean $a'$ use excess $2s-a'$ on the inactive half. It fits on the zero side of the reference outside all labels since $2s\le386/K<1/4$. Separate rows may reuse grid points.

<!-- page -->

## B10 · Audit of the reduction

The marked phase determines the offset at all later dates modulo $P$. Thus B9 supplies one common assignment for every origin. The only moving coordinates are advanced by the same wait, a permutation of the chosen product. All probes may act identically with true identity undo. Use an independent fair $G$, one independent palette relabeling and the spare sign at preparation. Every binary release is fair. Conversely a positive weighted mark produces the initialized B3 rows with the correct input for every offset. Their periodicity forces halt. This proves the equivalence.

For finite horizons use 07's open words with copies correct on the interior, on the active half. Leave all marks empty. Use unconditional ordinary masses on both halves and the same slot, carry and filler construction. The reference and row masks cancel against the spare even though the machine equations need not hold. Set the bad bit from the edge labels as usual. Repeat beyond the last required date. There is no requirement to obey a step across that join. This proves the finite-horizon assertion before applying A2.

| Binary probe names | Count |
|---|---:|
| Color flags on 37 vertices including five single flags | 69 |
| Global sign, orientation and nonentry sign | 3 |
| Small labels including the three inputs | 193 |
| Reference signs and conditional rows | 215 |
| Persistent slot bits and both unions | 7 |
| Other carry, order and next order for three pins | 9 |
| **Total** | **496** |

The six exceptional comparisons are the two calendar flags, one union and three order bits. A3 adds one reference, three selectors and five merges of eight probes, giving **540**. See the generated [direct](data/menu.json) and [single](data/single.json) tables for $n=5$. The latter has 23,273 local constraints. Their cost remains explicit. The proof gives upper bounds on names, without claiming that any particular encoding is necessary.
