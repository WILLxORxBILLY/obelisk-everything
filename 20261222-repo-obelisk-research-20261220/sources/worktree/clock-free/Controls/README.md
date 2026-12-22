# Can we tell which test comes next?

A column is a test on a fixed set of preparations. Keep the equality relation within each column. Erase every test's position and permit each test to use its own names for its reports. We can still ask whether two tests split the same preparations, since rows remain synchronized.

**The three extra preparations below distinguish all 33 tests but eliminate zero possible cyclic orders.** Even after adding them, every pair can be consecutive and every pair can be separated.

## Model

The data come from the previous study's [33 positions](../../measurement-memory/Preparation.md). The complete generation rule is included here for replay. For row $r=0,\ldots,7$ take seven numbers $b_j$, the cyclic distances between $r$ and $j$ modulo seven, all zero for $r=7$. Append a tag $t$ from 0 to 8. Encode each of the eight numbers by ternary digits 10 followed by the two-digit ternary number. Append 0 or 1 to make the sum even. For the resulting integer $A$ take $x=A/(3^{33}-1)$. At slot $s=0,\ldots,32$ read the cell $\lfloor18y\rfloor$ of $y=9^{s+1}x\bmod1$. On these open cells, equality of cells coincides with equality of the four nine-bin wire reports. We check both directly. The original eight rows use $t=r$. The 72 rows use all combinations.

For **order inference**, grant that tests form a cycle of 33 steps of $F(y)=9y\bmod1$. A proposed order is feasible if some distinct initial states in open cells reproduce every partition in that order with least period 33. Alternative realizations may use any such starts. The observer gets no state coordinates, generation formula or numerical calibration. The ternary denominator is a property of the original panel, and imposing it on alternatives would be an additional hypothesis.

## The Seven Identical Tests Theorem

The 8-row and 72-row panels both have exactly 27 distinct partitions. The seven slots $32,1,3,5,7,9,11$ give the constant cell 6. The other 26 partitions are mutually distinct and nonconstant. Thus exactly $7!=5{,}040$ permutations of the test slots preserve all comparison data when rows are fixed.

**Proof.** Give each newly encountered report in a column the next unused integer starting from zero. Equality of these vectors is equivalent to equality of partitions. The [checker](check.py) computes the vectors in [table.json](table.json) by exact integer arithmetic. A preserving permutation may permute identical vectors freely and must fix all unique vectors.

## The Three Probes Theorem

Exactly three extra preparations are necessary and sufficient to distinguish all 33 columns of either original panel by their equality partitions. For the 72-row panel the indicated probes leave the feasible set of cyclic orders **identical** on individually tracked slots.

**Proof.** On a constant column, count all old rows as one block. With two additional preparations the possible partitions of three objects number only five. Seven different signatures are impossible.

Index the tied slots in the indicated order by $k=1,\ldots,7$. Their first observed ternary digits begin at positions $4(k-1)$, counting from zero. For each bit $b=0,1,2$, write one extra ternary word with the $b$-th bit of $k$ at position $4(k-1)$ and zeros elsewhere. Each word has four ones. Use the same denominator. At each tied slot the first digit is followed by three zeros. The cell is 6 for a one and 0 for a zero. Agreement with the old block therefore reads the three bits of $k$. Old differences persist by restriction. These are designed probes. Building them uses the original slot convention. Their profiles are treated as anonymous tests of equality for the inference question.

The equality of feasible sets follows from the identical constraints below. This comparison tracks the 33 physical test tokens before and after the addition. Merging interchangeable tokens would change how many orders count as distinct.

## The Neighbor Constraint Theorem

For each of the three panels in the table, the following criterion is necessary and sufficient for an oriented cyclic order to be feasible.

**Each test with more than five blocks must have at least one neighbor with which it shares a nonconstant binary function of the rows.** A shared function has to be constant on every block of each partition. Equivalently it is a common split of the rows obtainable by grouping blocks in either column.

The [checked lists](check.log) give every eligible neighbor for each such test. Both 72 and 75 rows give exactly these constraints.

| Test | At least one neighbor belongs to |
|---:|---|
| 14 | 13, 15, 30, 31 |
| 30 | 13, 14, 31 |
| 31 | 14, 15, 30 |

Every pair of tests can be consecutive in a feasible cycle and every pair can be separated. To see this, group the tests with more than five blocks in one run, in any order, and arrange the remaining tests freely. Each pair inside the run shares a split. For the 8-row case that run contains only tests 14 and 31. To separate those two, the original order works. More locally, pick a center and two unordered neighbors. Among $33\binom{32}{2}=16{,}368$ such triples, 87 are impossible with eight rows and 1,190 with 72 or 75 rows. All violations occur at the center. The checker constructs a valid cycle for every triple that passes the local test.

### Why the criterion works

For successive cells $i,j$ the bit $i\bmod2$ equals $\lfloor j/9\rfloor$. Indeed $18y=i+t$ with $0<t<1$ gives $j=(9i+\lfloor9t\rfloor)\bmod18$. At a given test the incoming bit is the half of its cell and the outgoing bit is its parity. The numbers of available cells are

| Half \ parity | 0 | 1 |
|---|---:|---:|
| 0 | 5 | 4 |
| 1 | 4 | 5 |

Two constant incident bits leave at most five distinct cells. This proves necessity.

For sufficiency we use an additional checked fact specific to these panels. On every eligible edge incident to a test with more than five blocks there exists a nonconstant shared bit marking at most four blocks 1 and at most five blocks 0 at **each** end. For 72 and 75 rows we can require at most four 0-blocks as well, except at test 14. The checker enumerates all unions of blocks at each end and intersects them. These bounds hold for at least one common choice on every listed edge.

Choose such a bit independently for every listed edge present in the proposed cycle. Use 0 on all other edges. At any test, each class with a 1 in its pair of bits has size at most four. The 00 class has size at most five by either the test's size or the nonconstant bit incident to it. Hence we can inject the blocks into cells of the correct half and parity. This fits both neighbors simultaneously.

To guarantee open orbits and least period, reserve cell 2 within the five cells of class 00. For 72 or 75 rows assign it to the constant test 11. Avoid it elsewhere except possibly at test 14, using the stronger four-block bound and the fact that all other small tests have at most four blocks. Each row then visits cell 2 once or twice. For eight rows choose three constant tests at different positions modulo 11 **in the proposed order**, possible because there are seven constant tests and only three positions per residue. Assign them cell 2. Avoid it at all other tests except possibly 14, 30 and 31, the only tests with five or more blocks. Each row visits cell 2 at most six times but in at least three different residues modulo 11. A period dividing 3 would require at least 11 visits. A period dividing 11 would require at least nine in this latter case or at least three in the former. This excludes every proper period dividing 33.

Finally for each row form a purely periodic base-nine fraction whose digits are $\lfloor i_s/2\rfloor$ in the proposed cyclic order of assigned cells. Each shift multiplies by 9 modulo one. The digit from cell 2 is 1, ruling out constant tails of 0, 4 or 8. The sign of a shift relative to $1/2=0.\overline{4}_9$ is determined by its first digit different from 4. This sign gives the assigned half. A digit below 4 means a lower cell and one above 4 means an upper cell. At a digit 4 the cell is 8 or 9 and its half equals its parity, hence the next half. Thus the subsequent half always gives the assigned parity and the cell is exactly $i_s$. All points lie in open cells. Distinct rows have different full comparison profiles and therefore different initial states.

## The Surviving Cycles Theorem

Counts treat slots as distinct, quotient out cyclic rotation, and count opposite directions separately.

| Rows | Fraction of $32!$ feasible | Feasible oriented cycles |
|---:|---:|---:|
| 8 | $5969/7192$ | 218,385,423,478,478,404,000,017,285,120,000,000 |
| 72 | $9391/431520$ | 5,726,412,888,497,209,727,939,248,128,000,000 |
| 75 | $9391/431520$ | 5,726,412,888,497,209,727,939,248,128,000,000 |

For 8 or 72 rows, dividing the corresponding count by $7!$ merges interchangeable copies of the seven identical columns. Fixing a unique column as origin shows that this action is free.

**Proof by two counts.** First use inclusion-exclusion over tests failing their neighbor requirement. To make a selected set fail, forbid all edges to their listed neighbors. Use inclusion-exclusion again over these edges. Any mandatory edges of degree above two or forming a proper cycle make completion impossible. Otherwise $e$ edges forming $p$ nonempty disjoint paths contribute $2^p(32-e)!$ after contracting each path and choosing its orientation. Each forbidden edge touches a selected test, so at most twice the number of selected tests can coexist.

The second count for 72 and 75 rows fixes test 14 and orders the other four relevant tests around it. Mark which of five gaps are nonempty. For $g$ marked gaps, the remaining 28 tests can fill them in $\binom{27}{g-1}28!$ ways. The marks determine all relevant adjacencies. For eight rows fix 14 and place 31. Two positions are adjacent, two share one neighbor with 14, and the remaining 28 have disjoint neighborhoods. Enumerate the three or four nearby tests in the latter cases, multiplying by the factorial of the remaining free slots. Both counts give the displayed integers.

### Replay

Run from this directory with Python 3.9 or later. No external dependencies are needed.

~~~sh
python3 -B check.py | diff - check.log
~~~

[Exact verifier](check.py) · [Canonical partitions and constraints](table.json) · [Checked outputs](check.log)

The theorem uses finite enumeration and the constructive proof above. It concerns these panels under the stated completion model. A known library of exact starts, a calibrated common alphabet, or a larger collection of probes could change the inference problem.
