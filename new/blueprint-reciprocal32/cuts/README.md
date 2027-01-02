# Cuts · Two linear command changes force the full alternating group

[Raw verifier](proof.py) · [exact output](replay.log) · [Lean components](Cuts.lean) · [Lean log](Cuts.log)

Read the request as a **resident three-bit register**. Pair every successful move with its reverse in the raw file. This defines one involution $R$ on the occupied key and request. Supply just two reversible command presentations on the three request bits, written least significant first,

$$
 A(x_0,x_1,x_2)=(1+x_0,x_1,x_2),\qquad
 B(x_0,x_1,x_2)=(x_2,x_0+x_2,x_1).
$$

$A$ is a NOT. $B$ is a bit rotation and a controlled XOR. Their actions are the same at all keys. They cost control, routing and execution. The tests here concern arbitrary finite words in these three operations. Requests in a conventional stream have a different interface.

**Result.** On the live packets, $R,A,B$ generate exactly $\operatorname{Alt}(1848)$. Two global request permutations are the minimum for obtaining this group. Every nonconstant single Boolean view on this domain forces all 1,848 packets as continuation states. The success bit alone separates them at depth 28. A static bank for arbitrary later success inquiries by linear readout takes exactly 1,833 additional scalar products from the original 13 pins and one. On any acyclic F18 graph, over a freely designed binary alternating bank with arbitrary finite code classes, the **minimum profile dimension is exactly 1,846**. For singleton code classes it is **1,848**. These two dimension optima count the realization of the reusable transformations. Encoding and observation are separate, as priced below.

## 1 · Derive the reversible packet

The [source relation](../raw.bin) has 8,192 little-endian 64-bit rows. Input is $8k+a$, key $k$ and request $a$. Read successor from bits 48 through 57 and success from bit 47. No other files are needed by the Python test. It detects 231 nonstationary keys, 460 nonloop requests, a unique pop index 5 used at 230 keys, idle indices 6 and 7 and root key 5. Following pop from each live key reaches the same root. Every nonloop has exactly one reverse and exactly one of the two ends uses pop. These facts recover a labelled tree. The script cross-checks each nonloop against the raw letter and pop pulses.

For a nonloop $(k,a)$ pair it with the unique $(t,b)$ sending its destination $t$ back to $k$. Fix every denied or stationary request separately. The command bits now carry the return address. This is the unique involution with the required key projection and pointwise fixed loops on this relation. In general such an involution exists precisely when the multiplicities in opposite directions agree for each distinct key pair. Match those two lists. A permutation with no involution requirement exists precisely when every key has as many incoming slots as its number of available slots. Pair incoming lists with the destination slots. Both criteria admit linear scans plus sorting. The state and request pins, permission to mutate the latter and the transition relation are supplied.

| Cut | All | Live |
|---|---:|---:|
| Original key classes under arbitrary requested 64-bit replies | 1,024 | 231 |
| Distinct immediate replies to key/request pairs | 1,484 | 691 |
| Maximum input fibre given next key | 8 | 8 |
| Given next key and original request | 3 | 3 |
| Given full reply | 8 | 7 |
| Given full reply and original request | 1 | 1 |

Each fibre bound is necessary by collisions and sufficient by numbering its members, charging the decoder. With the whole reply supplied a request must still survive if the goal is recovery of both inputs. In the packet protocol the original request may be overwritten. The inverse receives exactly what the forward map returns. The 13-bit format handles all keys. Restricting to live keys and charging recoding gives 11 bits. Requiring output to include the current reply separately pays 64 output bits, which can be recomputed after inverse if the packet and program survive. There is no physical free extraction here.

With a fresh request supplied each time and failure staying put, the live 47-bit static panel gives 230 classes and splits to 231 after one extension. The eight current success values give 17 classes and split to 231 after seven extensions. This refinement starts at equality of output rows. Each step retains the old class and the vector of successor classes. Induction proves exactness for bounded length and a fixed point is stable for all suffixes. This independently checks the raw interface against the earlier [state-only demand study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-demand/CONTROLLER.md). The remainder uses the closed packet law.

## 2 · How the tree generates permutations

**An all-size statement.** For any rooted tree of at least two vertices, each child edge gets a distinct outgoing port at its parent, each upward edge the same pop port, with two globally idle ports $i,j$. Use fixed loops elsewhere. Global permutations of all ports together with $R$ generate a group containing the alternating group on all vertex-port pairs.

In this paragraph use right-to-left function composition. Take global transpositions $p=(\mathrm{pop},i)$ and $q=(i,j)$. Put $c=pRpR$. For every nonroot vertex $v$, $c^{-1}(v,i)=(v,\mathrm{pop})$ since the parent-side label is outside that pair. At the root $c^{-1}$ fixes the idle slot. It always fixes the second idle $j$. Thus $c^{-1}qcq$ acts by $(\mathrm{pop},j)(i,j)$ at every nonroot and is trivial at the root. Cancel this global cycle to isolate a single root triple. Conjugating by global port permutations gives every root triple. Conjugating a local triple on two idle ports and a child port by $R$ reaches the child's pop with both idle slots fixed. Global permutations can take that pop to any other port. By induction the available triples connect the tree.

We use the elementary fact that 3-cycles whose supports form a connected hypergraph generate the alternating group on its vertices. Begin with one triple and adjoin overlapping triples. If exactly one point is new, conjugation by the existing alternating group and inversion give every cycle on that point and two old ones. If two are new, adjoining $(a,x,y)$ and conjugating to $(b,x,y)$ first gives a triple on $a,b,x$ by multiplying one by the inverse of the other. The one-new-point argument now applies twice. Finally every even permutation is a product of 3-cycles by pairing its transpositions. This also proves the claimed all-size statement.

**A single global port permutation never suffices on such trees.** If it has more than one cycle, contract every port cycle separately at each vertex. Only $n-1$ edges of $R$ remain to connect at least $2n$ nodes, so the group is intransitive. For a single cyclic order with index $u(a)$ choose a root offset zero and define

$$
 o(\mathrm{child})=o(\mathrm{parent})+u(a)-u(\mathrm{pop})\pmod m,
$$

where $a$ is the parent-side label and $m$ the port count. The value $o(k)+u(a)$ is preserved by $R$ and rotated by the global cycle. It gives a proper block system. The verifier checks all 5,040 cycles on the raw tree. Blocks do not preclude separating states with a particular sensor.

**Two affine relabellings suffice here.** Switch to execution order, left to right. The verifier scans powers 1 through 20 of $RA$ for small nonempty support. It obtains $P=(RA)^{12}$, twelve 5-cycles. Breadth-first shifting the support gives $U=BARBRAB$ meeting the old support at exactly one slot. Put $Q=U^{-1}PU$. The commutator

$$
 P Q P^{-1} Q^{-1}
$$

is exactly the cycle $(978,2357,1003)$ in raw numbering, or $(602,1221,627)$ in the sorted live list. This word takes 124 calls when inverses are allowed and 154 by replacing $B^{-1}$ with $B^6$. Generate the least equivalence containing the three points together and closed under $R,A,B$. Each successful union enqueues the three generator images of that pair. Skipped unions already follow by transitivity and their images follow by the same chain. Closure ends with one component. In a finite permutation action positive powers include inverses, so this is precisely connectivity of the conjugate triple supports. All three generators are even, proving equality with the alternating group.

These are short certificates from the raw file. The search is unnecessary for checking them. Scaling the checker on $N$ explicit packets, the bounded power and length-seven trials take linear work in $N$ up to constant search factors. Triple connectivity with a balanced disjoint-set forest takes $O(N\log N)$ elementary operations or better. Arbitrary exhaustive word search has no such guarantee on an unrelated table. No permutation group is enumerated.

**Controls.** With current success as the sole readout, the full closure has 1,848 classes at horizon 28 versus 1,836 at 27. Deleting $R$, $B$, or $A$ leaves respectively 136, 11, or 1,159 classes. For any other nonconstant Boolean sensor, double transitivity maps any distinct pair to opposite answers, so 1,848 classes are still forced. The inactive portion of the entire file gives one additional class for success, since all its slots have constant zero success under these commands. For full input recovery those slots remain distinct.

## 3 · Exact price when every future question must have a linear readout

Restrict to live packets. A sensor of weight $h$ with $0<h<N$ has every weight-$h$ Boolean column among its pullbacks by continuation words. Any permutation taking one support to another can be corrected for parity by a transposition internal to the target or its complement. Two answers differing by replacing one element thus give any desired pair indicator by XOR. They span all even columns. An odd-weight sensor also spans all the remaining columns. Success has weight 460, so its dimension is exactly 1,847. The supplied unit and 13 raw pins are independent even columns on this domain. Each product adds at most one new direction. At least $1847-14=1833$ products are necessary for this bank.

To attain the bound, build a full key basis from the ten key pins and the unit by appending independent products of old columns with key pins. If enlargement stalls, closure gives every monomial and hence every singleton. This uses 220 products. Because 231 is odd, retain the unit and complement every other odd basis column by XOR with one, leaving 230 even columns. For each basis column multiply it successively by request pins to form each square-free request monomial times that column. Omit the top cubic times the unit. All resulting columns have even weight and independence follows by the tensor basis. Skip the three already given request pins. This costs 1,613 additional products. The omitted column costs one more product for odd sensors. [The script](proof.py) generates these evaluations and checks independence.

This argument extends the [state-only pullback cost](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-demand/PULLBACK.md) to command-changing continuations. For $n$ odd keys, $b\ge2$ command bits, independent key pins and the same alternating-group hypothesis, replace the request monomials by those on $b$ bits. The new lower bound subtracts the affine pin rank from $n2^b-1$ for an even sensor or $n2^b$ for an odd one. The same construction attains both.

This is an F9/F11 static interface, requiring only linear answers after preprocessing. Code storage, word-to-mask conversion and XOR time remain payable. One direct algorithm applies a requested length-$l$ word on every packet and solves the resulting column in the stored basis. This costs $O(Nl)$ permutation applications and $O(N^3)$ binary operations by ordinary elimination, with $O(N^2)$ working bits plus the command word and tables. The [47-feature result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ec3fec77839147751b63d8c65bc6160453a78d/new/discovery-free/QUOTIENT.md) grants a separate linear combination for each **externally chosen current request** and stores the key only. Requiring affine answers for all compositions on a packet with internal request changes the problem.

## 4 · Exact profile dimension on an acyclic F18 machine

Assume [Papers 18's model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0761fbac05249d664614a5c432d8fd80f851dd0/new/correspondences/18/Feedback.md). Programs are fixed words of $T_a x=x+B(a,x)a$, with installed actors or earlier current actors in a fixed topological order. Dimension $d$ is that of the shared binary profile space. Distinct logical packets must have disjoint nonempty code classes and every generator sends every representative into the proper successor class. The model allows a designed pairing, loaded input code and separate decoder. It subsumes the future-success requirement by §2. In a deterministic reusable machine the reachable states representing distinct such packets cannot overlap.

**Clean codes.** The first role whose value varies at command boundaries sees a fixed linear isometry per command since all earlier trajectories are independent of the packet. Equality of its profiles is invariant under the doubly transitive group, hence these profiles are injective. In the nondegenerate quotient modulo the radical the same holds. Otherwise every pairwise difference lies in the radical, fixed pointwise by every turn. Transitivity on ordered distinct pairs would identify all these differences, impossible for three distinct profiles. The profiles' off-diagonal Gram entries are constant. If one, $I+J$ has rank $N$ because $N$ is even. If zero, the projected profiles span an isotropic space of dimension at least $N-1$. Indeed a relation with nonconstant coefficients and its image under a three-cycle meeting both coefficients would identify two distinct profiles. This forces $d\ge N$ in either case. Equality is attained by the $N$ basis vectors with Gram $I+J$. The actor $e_i+e_j$ swaps the corresponding coordinates by F18. This is the Papers 18 argument using the actual packet action in place of its universal reversible alphabet.

**Hidden classes.** The acyclic argument of Papers 18 gives the alternating group as a quotient of a subgroup of $\mathrm{GL}(d,2)$. In detail, each generator permutes the union of the finite code classes because it is invertible on the ambient tuples and maps that union into itself. The induced action on classes is a quotient. Project the triangular group successively to earlier roles. The kernel at a dropped role embeds in a direct product of copies of $\mathrm{GL}(d,2)$ indexed by earlier tuples. Since $\operatorname{Alt}(N)$ is simple for $N\ge5$, the image of each normal kernel in the quotient is either trivial or everything. In the former case factor through the projection. In the latter restrict to its kernel. Iterating first over roles, then over product factors proves the assertion.

The following two-prime obstruction strengthens the generic order estimate. Here
$$
 N=1848=1787+61,\qquad
 \operatorname{ord}_{1787}(2)=1786,\qquad \operatorname{ord}_{61}(2)=60.
$$
Both summands are prime, verified by trial division. The alternating group contains the product of disjoint cycles of those two lengths. A lift of that element to the linear subgroup has order divisible by both primes. On a splitting field its unipotent part has power-of-two order, so for each odd prime some eigenvalue has order divisible by that prime. The orbit of such an eigenvalue under squaring lies among the roots of the binary characteristic polynomial. Its length is divisible by the indicated multiplicative order. Distinct orbits therefore cost at least $1786+60=1846$ dimensions. A shared orbit would cost at least $\operatorname{lcm}(1786,60)=53580$. This proves $d\ge1846$ without a hypothesis on hidden multiplicity.

**Attainment with two roles.** Use the even-subset space in $\mathbf F_2^N$ modulo the all-ones vector, with the usual binary dot product. Its radical before quotienting is precisely the ones line, and the form is alternating on even weight. Dimension is $N-2$. The vector $e_u+e_v$ again acts by the coordinate transposition. Encode packet $i$ by the ordered pair of classes

$$
 [e_i+e_j],\quad [e_i+e_k],\qquad i,j,k\text{ distinct}.
$$

For $N>4$ each class has a unique weight-two representative. Their intersection singles out $i$. A permutation performed on both roles preserves this rule for **all** $(N-1)(N-2)$ representatives per logical packet. The graph need contain no live edge. The resulting $d=1846$ is optimal. More generally, for an even $N\ge6$ with alternating action, if $N=p+q$ for two distinct odd primes with orders $p-1,q-1$ and their least common multiple at least $N-2$, the same lower and upper bounds meet. No assertion on the distribution of such pairs is needed.

**Charge to realize this dimension.** Cycle decomposition of the actual $R,A,B$ yields 230, 924 and 1,386 fixed transposition actors with 2,540 distinct actors in these particular words. The one-role clean realization takes that many turns per corresponding command. The hidden two-role realization takes twice those turns, issuing both copies. Testing the ordinary coordinate permutation on every basis vector suffices by linearity before restriction and quotient. The verifier does so. The hidden upper bound minimizes profile dimension, at the expense of larger joint storage, $2(N-2)$ coordinate bits instead of $N$.

An explicit loader on the promised live input can build all $N$ singleton columns with 1,834 products using §3. This is the exact affine-output product price of a clean one-hot code. For the hidden code choose $j=i+1,k=i+2$ modulo $N$ at first load and project linearly, giving the same **upper bound**. Actual source acquisition and initialization of residents are extra interface costs. Reading the hidden representation can use $2(N-2)$ coordinate comparisons in a supplied dual basis. Lift each quotient vector with last entry zero, using the even constraint for the remaining missing coordinate. Its weight is two or $N-2$. Determine the complement by testing if at least three of its first five positions are set, valid here since $N\ge8$. At most ten triple products per vector, or 20 scalar products per vector followed by nine binary ORs costing at most nine more products, suffice. Complement by XOR and intersect the two corrected vectors coordinatewise with $N$ additional products to obtain the packet's one-hot vector. The success flag, every current reply bit and the packet code are linear outputs thereafter. This prices a sufficient external Boolean decoder. It does not force a directly observable linear sensor on each hidden role. Static coefficient lists, profile writes, control and storage are separate. Nothing grants an enlarged bank at original rank eight. Under the stated acyclic model rank eight is excluded by both lower bounds.

**Verification scope.** In this folder run `python3 -B proof.py | diff -u replay.log -` and `lean -DwarningAsError=true Cuts.lean | diff -u Cuts.log -` with Lean 4.36.0. The general arguments, topology and group theory are written proofs. The six Lean checks cover unique reversible pairing, the two-point recovery criterion, the transposition and intersection formulas, concrete trial and exponent identities, and the final orbit-size inequality. The scripts derive the numerical and group certificates directly from the supplied input. Standard ingredients are alternating-group simplicity, elementary actions of 3-cycles, binary orbit counting, and the even-subset quotient of the permutation module. The results concern the specified logical interface and its declared continuations, with no scheduling or physical actuation premise inferred.
