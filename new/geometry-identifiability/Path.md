# After authenticating the common path

[Main result](README.md) · [Full proof of prices](Prices.md) · [Try the experiment](index.html) · [Recompute](pins.py)

Fix the five **actual profiles** $p=(32,2,1,4,64)$ as sites in that order. Authenticate their four contacts. The rest of the comparisons among them follow from the known bank. Keep every history and release from the common experiment of section 5. No token for another site is free.

## 1 · Residual fibre

With the complete 120-bank fixed there are **89,208** unordered completions. Under lawful renaming fixing the five sites separately there are **7,632** classes, 396 with six lifts and 7,236 with twelve. The stabilizer here is that of the five pins in the bare bank. Fixed external controls can shrink it further. The fixed-bank counts always retain actual profile identities.

**Proof by complete enumeration.** Choose the remaining triple from 115 profiles. Reject dependence. Record three five-bit columns of pairings against the path and three bits of mutual comparison. Minimize this tuple over the six orders of the triple. Equality means that mapping the two ordered bases into one another preserves $B$ and fixes the pins. It preserves $q$ because each basis has charge one at every site. It thus preserves $S$. Conversely an allowed map induces exactly one of the permutations tested. This proves the complete orbit criterion before any count. Check the actual positive closure on one representative per surviving key, retaining exactly the keys generating all 120. [All masks and multiplicities](evidence/pins.tsv) use positions 0 through 4 for the pins in the stated order and the lexicographic pair convention from [Prices](Prices.md). This is a direct certificate of which graphs occur with these particular pins.

Now condition on the **three shapes**. The path has only 15 arrangements in the quotient. A further experiment gives three opaque tokens for the remaining sites. Permute those three entries and deduplicate for the last column.

| Shape | Fixed-bank sets | Pinned classes | Numbered tables |
|---|---:|---:|---:|
| Cube | 12 | 1 | 6 |
| Ladder | 72 | 6 | 36 |
| Branch | 96 | 8 | 48 |

The [15 rows](evidence/path.json) store shape index, end distance, locality of the alternating sum, outgoing link count and mask. Each has 12 fixed-bank lifts. The count of 90 numbered tables can be checked independently by permuting each template and retaining exactly that induced path on slots 0 through 4.

## 2 · A single intrinsic locality witness

Form the path's alternating sum
$$z=p_0+p_2+p_4=97.$$
It spans the radical of the path restriction. Pairing against the two terminal sites first kills the two even-position coefficients in one-based indexing. The intervening equations equate the remaining three. Thus the nonzero radical element is singled out without an ordering of externally supplied coordinates. Even reversing the path gives the same instruction.

**Among these three shapes with this induced path, the cube is equivalent to one-hop locality of $T_z$.** The ladder and branch have only their eight sites as local axes, by section 4. Independence excludes $z$ as a site. In a cube the five successive vertices of an induced path use four bit flips. Consecutive flips differ. A repeated flip two steps later would make a chord. Thus the sequence is $i,j,k,i$ with three distinct directions. Its first, middle and last vertices are precisely the three neighbors of the vertex obtained from the first by flip $j$. The sum of these neighbors is a local cube axis. This proves the equivalence without the census. Zero additional tests cannot make this distinction since all three shapes complete the same path.

**Access matters.** The sum uses `other` twice and [Frames.obl](native/Frames.obl) checks it against a positive preparation from the whole bank. Against the cube frame its full comparison row has a single one at profile 16. Only the 15 interval sums can be made by positive joins from the path alone. To see this, realize its five sites as consecutive two-subsets on six letters. Joins concatenate the shared endpoint away and all pairs arise, as in [Growth](Growth.md). The noninterval $z$ is missing. Also the algebraic operator on profiles is identical in all worlds. Its **locality** is an additional physical fact about dependency on sites. An observed output on the bank cannot authenticate this locality by itself.

Remove the three-shape promise. Exactly **6,108 noncube site sets** with those five pins also make $T_z$ local. But for the original cube, **three** positive locality attestations, on the accessible profiles 8, 16 and 128, certify the entire site set against all 89,207 rivals. No two binary locality answers suffice even for its shape, granting access to every nonzero axis. Under the three-shape promise two positive answers at 8 and 146 certify that particular cube roster, and one positive never does. These last certificates use named profiles in the whole bank. The five pins alone do not prepare them.

**Finite proof of optimality.** For each surviving concrete extension $F$, compute its complete local axes by the support rectangle and transport every axis through its basis. Denote the resulting set by $U_F$, with $L$ for the target. Every rival lacks at least one of 8, 16, 128. For a lower bound against just noncubes, take a minimum hitting set of all $L\triangle U_F$ using the exact branching recursion in Prices. Its size is three. For the three-shape roster certificate replace differences by $L\setminus U_F$ to charge positives only and include other cubes. The minimum is two. [pins.py](pins.py) checks those covers, the minima and the failure population. Even an adaptive certificate has to separate every rival along the target's own transcript.

## 3 · Which contact and length measurements suffice?

Under the three-shape promise, every shortest-path query internal to the pins is constant except the end pair. Its value is 2 on the cube, 2 on two ladder arrangements and 4 on four, and 4 on every branch. Thus even **every** path-internal distance plus the locality test above can tie a ladder to a branch. On the other hand the number of links leaving these sites is 7 on a cube, 4 or 5 on a ladder, and 2 or 3 on a branch. Sum the degrees at the five vertices and subtract eight for the four internal edges counted twice. Substitution on the 15 rows proves the ranges. This single aggregate separates all three. Its three-way result needs two fixed binary bits if binned by shape. The exact five-valued count takes three. Acquiring an authenticated total is a stronger service than supplying isolated positive encounters.

With the three extra tokens, these are exact **additional** pair-query prices for identifying shape on the 90 trials.

| Instrument | Fixed panel | Adaptive worst case |
|---|---:|---:|
| Unit contact | 9 | 6 |
| Shortest unit distance | 4 | 4 |

For contacts ask every pair across $\{0,2,4\}$ and $\{5,6,7\}$. For distances cross $\{0,4\}$ with $\{5,6\}$. These fixed panels work on the whole support. The check computes minimum cover of the unequal-shape pairs, then solves the all-children depth recurrence with no symmetry shortcuts, testing all 28 pairs at every mixed node as needed. Its proof is induction on the remaining budget, as in Prices. Importing the original unpinned 21 and 18 lower bounds would charge for information already delivered.

There is a different saving on the named certificate interface against the full fibre. Only three more sites need to appear. For the original cube two further positive links suffice, for example 8–128 and 1–16. One misses at least one of the remaining sites. The reversible slide at an unreported vertex still works with all five pins held and changes shape. More generally the cost is the minimum weighted edge cover of just the unreported sites when positive link receipts are the only new evidence.
