# 23.2 · Exact growth from synchronized hits

[Native derivation](SOURCES.md) · [Lean](formal/README.md) · [Bit transducer](stream.py) · [Finite controls](check.py) · [Cases](stream.json) · [Log](check.log)

## The cut

An installation has $n=b+1$ lanes, $b\ge1$. One block comprises n separate complete executions of the actual [22 controller](../controller22/REPORT.md). The declared joint question aligns their paid slots in order. At each slot stack the lane comparisons into a single column. Report whether it increases the binary rank of all earlier columns. No column of this service can be dropped by the receiver. The comparison positions are identified between blocks. The new record survives, while each new block uses fresh local quota cases. These are explicit conditions on composition, not a scheduler or a new word. The two admitted words per lane are [derived](SOURCES.md) from the old coincidence. The last lane always follows zero. Begin with a charged all-zero block and permit every subsequent combination. The first block makes the proof uniform at the first variable update. It can instead be omitted when analyzing nonempty prefixes.

All local services coincide after four letters, including their signed futures. They also coincide at completion. The synchronized input is a list of actual offers. Define x by the observed **first** A-comparisons, keeping a trailing zero in the formulas below. Let d be the vector of n ones. A single comparison at every paid slot gives the ordered columns

$$ x,\ d,\ d+x,\ d,\ 0,\ d,\ 0,\ d. $$

The initialized record at a block cut is precisely $\langle d\rangle+W$ with $W=\langle x_1,\ldots,x_t\rangle$ in the trailing-zero space. At the next block the gain string is $(\delta,0,\ldots,0)$ where $\delta=[x\notin W]$, and the update is $W'=W+\langle x\rangle$. The trailing zero makes the space a direct sum. Without that convention use the quotient by d, as in [Boundary.lean](formal/Boundary.lean).

## Keeping *all* eight readings

No selecting just one coordinate is needed for the growing-space effect. Invert the fixed nonsingular comparison matrix in each lane for purposes of rank. Write $u\otimes g$ for the stack of copies of profile g at entries marked by u, with zero elsewhere. The eight columns of the actual paid sequence are

$$
x\otimes128,\quad d\otimes135+x\otimes35,\quad
(d+x)\otimes163,\quad d\otimes135,\quad 0,\quad d\otimes132,\quad0,\quad d\otimes164.
$$

Profile numerals here encode binary vectors. Let $U=\langle135,132,164,163\rangle$ and $V=\langle128,35\rangle$. Their dimensions are four and two, $V\subset U$, and $128+35=163$ in XOR. A single block spans exactly $d\otimes U + x\otimes V$. The fourth column removes the offset in the second. The recovered two x terms remove the offset in the third. All remaining generators occur literally. Thus after the initial block and any t further blocks the span is exactly

$$ (d\otimes U)\ \oplus\ (W\otimes V),\qquad \dim=4+2\dim W.$$

At every further block gains are $(\delta,\delta,0,0,0,0,0,0)$. In the novel case the first two variable directions remain independent in the quotient, and the third is their sum there. The two services have identical continuation classes despite different ranks. The b-dimensional description results from this calculation on **all hits**. There is no input matrix or hypothetical availability of arbitrary subsets within a block.

## Minimality and attainment

Equal W gives identical responses and next W for every block. Distinct W have a vector in their symmetric difference. The two legal completions realize that vector lane by lane and the next first gain separates the states. This is a Force witness, using one common offered block. At cut t exactly the subspaces of dimension at most t occur by sending bases and padding with zero blocks. Hence the exact number is
$$ \sum_{j=0}^{\min(t,b)} {b\brack j}_2. $$
For $t\ge b$ call this $G(b)$. Its binary logarithm is $b^2/4+O(1)$, since after extracting $2^{j(b-j)}$ the Gaussian factors are uniformly bounded above and below and the centered tail is summable. The maximum bit width is $\lceil\log_2 G(b)\rceil$. The single-reading prefix and future **menu** spans overlap in dimension $b+1$ once all directions have occurred and the future can include them. For all probes this dimension is $4+2b$. Removing the known diagonal parts leaves b and 2b respectively. A history realized with smaller rank may have a smaller overlap. These are cut statements, with at least one future block still available.

If each lane had a separate novelty verdict, its span would be the same after every complete block. Synchronization **before** taking rank matters. Keeping only the signed controller, or giving independent fresh comparison coordinates to each block so there is no overlap, removes the effect. Correlating all lanes to use one common word also collapses the varying space modulo d. The examples specify the exact extra access, without inferring its physical production.

## A uniform output machine

Use a lower triangular binary projection D. Initially D is identity. In a column j either $D e_j=e_j$ (free coordinate) or $D e_j$ is a combination of free coordinates with larger index. The kernel is W. This is the unique normal remainder map for lowest-index pivots. Indeed reduced elimination fixes the pivot set and every vector has a unique free representative modulo W.

On x compute $v=Dx$. If zero, leave D. Otherwise let k be its first set index. The new remainder sends each old free vector z to $z+z_k v$. This clears k, keeps every other free basis vector and kills exactly the line of v on the old image. Thus the new kernel is $W+\langle x\rangle$ and the triangular convention remains true. One can implement the update online with a scan over columns and another scan to clear k. This computes and outputs actual bits, without supplying a span membership test.

**Exact bit packing.** Process coordinates from high to low with f already free. Given j coordinates left, the number of completions satisfies $U(0,f)=1$,
$$ U(j,f)=U(j-1,f+1)+2^f U(j-1,f). $$
The first interval sets the next column free. In the second, after subtracting the first interval length, take the low f bits as its coefficients on the higher free coordinates and recurse on the quotient. This ranks and unranks the triangular maps. Every such map represents one different kernel and all subspaces occur. `pack` and `unpack` attain the information minimum. At most $O(b^2)$ table entries of $O(b^2)$ bits suffice, using $O(b^4)$ bit work and bits of storage for construction by shifts and additions with indexed storage, and $O(b^3)$ bit work per conversion. This is an optional compression step. Its work is separate from the following wire bill.

## Paid formation, all encodings

Assume free linear combinations of stored state bits and the new block's b comparisons, with a unit, binary `change` at unit cost and arbitrary shared intermediates. No data-dependent dispatch to unpriced programs. Put $r=b(b+1)/2$. [The compiler](stream.py) forms v with r products. Produce first-one flags $p_i=v_i(1+\sum_{j<i}p_j)$ for another $b-1$. Their XOR is the gain. Let $h_j=p_j+\sum_{i>j}p_i D_{ij}$, the selected row of D, using $r-b$ more. The diagonal contribution uses $p_jD_{jj}=p_j$ since image coordinates are free. Update diagonal entries by XOR with $p_i$, and strict lower entries by XOR with $v_i h_j$. That costs $r-b$ products. **Total** $(3b^2+b-2)/2$ per variable block including both gain lists, using r stored bits. Initialization is known. [Rank2](Rank2.obl) and [Rank3](Rank3.obl) are emitted by this compiler. The names refer to b. Each input state is backed by an actual offered history and freshly generated controls.

**Lower bound independent of the exact naming.** After saturation, require a next label that is a function of W' and separates all W'. It may be any injection, even into a longer bit string. The affine dimension of its image is at least $\lceil\log_2 G(b)\rceil$. No nonconstant linear combination of the next label bits can equal even $f(W)+g(x)$ for arbitrary separate functions. Set W to the entire space, which absorbs every x. Then g is constant. Set x to zero and compare with any x in each state. The proposed combination must be constant along every inclusion by one vector, hence globally constant by reachability from zero. Consequently all these independent directions cost at least one shared product apiece modulo the raw bank. This also gives a communication lower bound on the number of bits crossing the state cut. For the triangular outputs specifically the affine dimension is r. Diagonal maps and maps toggling one allowed off-diagonal entry witness it.

Both implementations and lower bounds give **quadratic order** for the optimal paid update. The minimal constant is open. The paid lower bound assumes canonical quotient labels at the output and the stated bit tariff. It does not price a refined append-only history, a gain-only query, or an interface with additional nonlinear joint primitives. The old controller's separate gate budget is not added as an independent lower bound.

## Bit convention and checks

`stream.py encode b x1 ... xt` writes `1^b 0` and $t+1$ blocks, the first all-zero in macro choices. Each block is 9 slots by $b+1$ lanes by five one-hot bits ABCDE, in that order. Input length $L=b+1+45(b+1)(t+1)$. `stream.py run` consumes that line. Malformed bits yield 0. On success it writes one status bit, sixteen bits per block (A gains then full gains, E omitted), and r low-index triangular entries in row order. The terminating newline is framing. For example, run the following.

```bash
python3 -IB stream.py encode 3 3 5 6 | python3 -IB stream.py run
python3 -IB stream.py compile 3
```

These are supplied successful words, including actual stationary slots. A malformed packet is rejected by the transducer. A refused service offer belongs to the separate finite test. One authorized controller per lane and block can be evaluated by the actual 44-gate `cut11` design, 396 paid products per lane per block, together with eight produces and up to 72 comparison calls for both observation sets. With fixed macros it is also possible to recognize literal commands and emit the columns by the displayed formulas after validation. Comparison, turn and produce have zero **formula** gate price but still cost bit work. No origin of the offer stream or legality oracle is hidden inside v.

The direct scan uses $O(L+(t+1)b^2)$ bit operations and $O(b^2)$ working bits with row and column access, plus input and output. Sequential tapes can simply rescan using polynomial overhead. The executable deliberately evaluates the emitted DAG and also checks against the scan. Its flattened XOR lists have $O(b^3)$ wire references of $O(\log(b+1))$ bits. Loop indices generate them in polynomial time. For a conservative multitape implementation, let $s=L+b^3\lceil\log_2(b+2)\rceil$. Straight list construction and full stored-list scans per reference take $O((t+1)s^3)$ bit steps and $O(s)$ tape cells. The fixed profile and old net size are constants. The rank code and JSON compiler need no advice.

[Controls](check.log) test every possible D and x through b five, including exact packing inverses, omissions and fixed-evidence reversals of the native runs at two and three. Larger widths use exact combinatorial counts and stated spot checks. The [Lean package](formal/README.md) establishes the A-reading result on original declarations. The all-eight proof and paid bounds here are mathematical arguments, with implementation checks.
