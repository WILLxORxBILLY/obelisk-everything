# How long must the doubled-word test run?

## 1. What is forced

Consider a black-box candidate with a visible $n$-bit accumulated grade and one hidden binary register. The grade update is XOR. Allow arbitrary address-specific Boolean transition tables for the hidden bit, even erasing ones. Only the two output states at grade zero are queried. This section assumes the grade interface, unlike [Compression](COMPRESSION.md). Let $n\ge6$ be even.

**Sharp depth.** Checking the promise $uu\mapsto q(x(u))$ for all halves of length at most $n$, starting at blank, suffices for all lengths. A worst-case half of length $n$ is necessary. The bound counts actual letter steps, so it is 16 steps at J8. The following proof uses only a small subset of the possible words.

### Eliminate erasures

Name the blank bit zero and orient the other state at zero by its output. The two outputs are forced distinct by empty and a doubled single letter. Write $x\to y=x+e_i$ for one addressed step.

1. If $|y|\le n-2$ and $x$ is not full, let $s$ list $y$ once each. Compare halves $is$ and $jis$ with $B(x,e_j)=0$. Such $j$ exists, since the only solution of $B(x,e_j)=1$ for every $j$ is the full set. Their grades $x$ and $x+e_j$ have opposite charge. Just before the final $is$ the grade is $x$ in both runs. Erasing there would violate one echo. Thus every directed edge entirely below or at level $n-2$ is bijective on the bit. This argument also covers descents into that region.
2. On the part through level $n-2$, write $b_i(S)$ for the bit increment on a transition. The doubled single letter gives a double return one at empty. Compare halves $iiw$ and $w$ with $w$ listing an outside set $S$ of size at most $n-3$. Both charges are the same. All steps are in the bijective region. The two extra double returns at empty and $S$ agree. The doubled half $ij$ gives loop sum one on a bottom square. Compare $ijw$ and $jiw$ with $w$ listing $S$ disjoint from $i,j$, $|S|\le n-4$. The two suffix runs cancel in the increments. The interchange difference at empty equals the interchange difference descending from $S+i+j$. At empty this is one by the bottom loop and the two double returns. Thus interchanging consecutive descents inside this region flips the bit.
3. For any higher **upward** edge $x\to y$ use a half listing $x$ in any order, followed by $i$. If the edge erases, the second copy starts from the same state on $y$ for every order. Hold its first one or two descents fixed so that the remaining run is in the bijective region. Interchange the next two names of $x$. There are enough names because $n\ge6$. The descents now give opposite final answers for identical charges. This excludes every missing upward erasure.
4. For a descent from full to full minus $i$, take the half $i$ followed by any permutation of the other names. An erasure at the first step of the second copy leaves a fixed state. Fix the next descent and interchange the following two, again contradicting the equal charges. All steps are now bijective.

### Determine all increments

Subtract the canonical increments of [Echo](ECHO.md), leaving directed errors $a_i(S)$. Each checked doubled word sums these errors to zero. For an outside set $S$ of size at most $n-2$, comparing $iiw$ with $w$ now kills the error on the double return at $S$. Only upward/downward pairs at the full vertex remain untreated.

Compare $ijw$ with $jiw$ for **all** outside $S$, including size $n-2$. Their first-square error vanishes by the bottom doubled pair and double returns. Consequently the errors of the two descending paths on every square agree. Integrate downward to empty. All descending paths from a given subset have the same error since adjacent interchanges generate all permutations. Use that path sum to relabel the bit at the subset. This removes every downward error, and the known double returns remove every upward error except those entering full. A full permutation ending at $i$, repeated twice, uses just that one remaining unknown error. This finishes the upper bound.

For necessity, modify only one increment entering full. For a half of length less than $n$ the first copy visits only prefix XORs and the second only suffix XORs. None is full. A full permutation ending on that edge detects the fault. Even among reversible candidates, the $2n$ directed edges incident with full are completely unseen by the shorter test. Their errors modulo the single free relabeling at full leave $2n-1$ independent hidden bits.

## 2. Exact number of binary checks for reversible candidates

There are $n2^n$ directed increments. Relabeling the two bit values independently at each subset adds a vertex difference on each edge, with kernel the two constant relabelings. Thus the number of effective binary degrees of freedom is
$$
 R=n2^n-2^n+1.
$$
Each doubled-word check is one linear equation on these increments. Even adaptive checks on the all-correct branch need at least $R$. The depth proof shows the equations through half-length $n$ have exactly the gauge kernel. Choose a basis among them. This attains $R$ with the same maximum length. At J8 this is **1,793**, compared with **1,778** independent checks available through half-length seven. The rank budget concerns the bijective candidate class. It does not assume that passing 1,793 tests rules out arbitrary resets.

## 3. Independent checks and scope

[The rank computation](rank.py) uses directed edge-parity vectors. At a given length and endpoint, store actual words spanning the affine hull of their vectors. Extension by one letter is an affine translation to the new endpoint, so merging and taking new affine bases is exact. For fixed endpoint the doubled vector is the first vector XOR its translate by the endpoint. A shorter basis of constructive checks is saved in [basis.tsv](basis.tsv). [The table search](small.py) separately checks arbitrary Boolean updates at sizes three and four. The four-letter case at length four also excludes all erasures. Size three is a singular-frame negative control. These computations are finite checks separate from the all-size proof.

## 4. Next irreducible reduction

The bounds concern black-box conformance after the grade and supplementary width are fixed. They are not acquisition costs for installing a grade, creating arbitrary words or physically reading bit returns.
