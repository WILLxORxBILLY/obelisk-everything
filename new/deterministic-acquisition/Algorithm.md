# Correct a partition, or exhibit an overlap

[Results](README.md) · [Algorithm](hierarchy.py) · [Trials](trials.py) · [Finite optimum](Native.md) · [Companion lower bounds](Paired.md)

## Contract and conclusion

The chart is public. After charged congruence reduction, $g(x,y)=x^ty$ over the binary field and $u$ is all ones. The hidden object is an unordered orthonormal basis $F$ of rank $r$. Define $x*y$ by componentwise multiplication in **that** basis. One call chooses binary vectors $x,y,z$ and returns one bit $C_F(x,y,z)=g(x*y,z)$. A single fixed product serves the entire adaptive path. Up to $T$ delivered bits can be changed, including repetitions, with full knowledge of the protocol. Calls complete. Silence, a bad mount or missing retention authorization stop the service separately. The mathematical algorithm has no refusal or inconclusive path on this promise. A transcript can be replayed against the result, checking the policy, the basis and at most $T$ mismatches. Source continuity, the calibration and the bound on substitutions are premises.

**Theorem 1.** There is a deterministic uniform polynomial-time acquisition algorithm with worst-case scalar cost

$$
 O\left((r^2+T)\left[1+\frac{\log(2+r)}{1+|\log((T+1)/r^2)|}\right]\right).
$$

In particular the optimal order $O_\epsilon(r^2+T)$ holds for $T+1\le r^{2-\epsilon}$ or $T+1\ge r^{2+\epsilon}$ for every fixed $\epsilon>0$. At comparable scales the proved upper bound is $O(r^2\log r)$. A matching lower bound there applies to a class of fresh local certification policies (`6). An unrestricted deterministic removal of the logarithm at that crossover remains open here. The rank-six and rank-eight trees are exact for the first three budgets.

### Why a naive restart is expensive

An erroneous early product can give perfectly legal looking orthogonal blocks. Checking just the current multiplication does not repair the premise of the next step. A child may even be asked to split blocks already overlapping in true coordinates. We allow a precise second return type. This lets one charge an entire local restart to damage inside its most recent checks, even on a false prefix. No selector tape, favorable split or trusted vector answer enters the argument.

## 1. The local contract

A syntactic state K is an ordered list of nonzero independent vectors summing to $u$, pairwise orthogonal in $g$. A true partition has the stronger property that the supports in F are disjoint. An operation of length $\ell$ with $|K|+\ell\le r$ returns one of the following.

* An ordered binary refinement V, with each old entry replaced by a consecutive nonempty group summing to it. It has $\ell$ more entries and satisfies the syntax. The **semantic obligation** is pairwise disjointness **within** every such group. On an arbitrary starting state we need no disjointness across groups.
* Two distinct input indices and a vector $x$ such that $C(K_i,K_j,x)=1$. This is a contradiction to an input partition.

The root starts at $[u]$ and requests $r-1$ splits. A true first return there is a partition into $r$ nonempty sets of $r$ atoms, hence the frame. For $r\le3$ the frame is unique. Throughout, every syntactic condition and every grouping is checked or constructed by the receiver.

Each node has a positive integer local threshold $t$. A **local** operation is accurate if fewer than $t$ flips occurred in its calls outside its children. The following two properties are essential.

1. With accurate local work, any returned answer satisfies the semantic obligation, even if the children lied.
2. With accurate local work and semantically correct immediate returns from the children, there is no retry.

At the root use $t=T+1$. Below it a wrong return is allowed, and costs at least its threshold in the node's own final attempt.

## 2. One split

Use [OBL A2](../noisy-acquisition/source/obl/ACQUIRE.md)'s pivot. For an even block $b$, take $z=b$. Otherwise the blocks are orthonormal, so take any nonzero $z$ perpendicular to their span by subtracting projections from the first working public axis. Take an axis $x$ with $x^tz=1$. In the even case the score $C(x,b,z)=1$. Otherwise recover the list of scores against all blocks as a coded one-dimensional box. The sum must be one even on an invalid partition, by the unit. Choose a score-one block.

Decode $a=x*b$ via the $r$ separate reader coordinates in one protected box. Check $a^tz=1$ and $a^tb=x^tb$. If some $c\ne b$ has $a^tc=1$, return the witness $(b,c,x)$, checking its bit again. Else replace $b$ by $a,b+a$. Independence follows from the separator z, orthogonality from $a^ta=u^ta=a^tb$. For an accurate product the two parts really are disjoint even when other blocks overlap. Numerical or syntactic inconsistency causes a local retry.

For the clean fast path use binary halving of the odd score sum. The known rows for a are K, z and x (the last by diagonal calibration), with repetitions eliminated. Complete them to a basis and ask only for the missing entries. This is the separate `greedy` policy. Its upper bound is $r^2/2+O(r\log r)$, with the prior sharper per-stage formula in A2. Counting unordered frames gives

$$
 \log_2 M_r=\log_2\left(\frac{\prod_{s=2}^r(2^{s-1}-[s\ {\rm odd}])}{r!}\right)
 =r(r-1)/2-\log_2(r!)+O(1).
$$

Indeed the first axis may be any odd vector other than the characteristic vector in odd remaining dimension above one, then its perpendicular complement is again of the same type. Divide by permutations. For $T=o(r/\log r)$ the same **leading half** holds with certainty. Repeat each binary search bit $2T+1$ times. Encode each stage's free row bits by a shortened binary BCH code of designed distance $2T+1$ and redundancy at most $2T\lceil\log_2(4r)\rceil$. Concretely take the length $2^m-1$ binary cyclic code with roots $\alpha^1,\ldots,\alpha^{2T}$ for a primitive element of that field, $m=\lceil\log_2(4r)\rceil$. Its parity conditions give the stated redundancy. Shorten systematic positions to the required dimension. Distinct support columns on at most $2T$ positions are independent by Vandermonde. To decode, try support sizes $j=0,\ldots,T$, solve for a monic degree-j linear recurrence polynomial annihilating the first $2T$ syndromes, evaluate its roots at the positions and verify the candidate. At the true weight the first j recurrence equations have invertible Hankel matrix by the same Vandermonde factorization with nonzero diagonal. Zero-pad shortened positions. Each coded bit is one linear combination on the reader leg. This standard-code variant is an analytical bound, separate from the executable box schedule.

## 3. Exact internal check and diagnosis

Divide $\ell$ into $b'=\min(b,\ell)$ nearly equal consecutive child lengths. Carry ancestry by composition. A witness returned by a child refers to intermediate blocks $v,w$. Attempt to lift it. If the two ancestral input blocks coincide, retry. Otherwise compute $y=(x*v)*w$ in two protected reader boxes and check $C(K_i,K_j,y)=1$ by protected scalar repetition. If true, return this new witness, else retry. If all earlier children returned correct refinements, each intermediate block is supported inside its ancestor, and two different descendants of one ancestor are disjoint. Thus a true child witness must lift, since
$$
 C(K_i,K_j,y)=u^ty=C(v,w,x)=1 .
$$
An accurate check also forbids a false lifted witness regardless of the history.

After all children refine, retain the descendants of touched input blocks and merge all untouched blocks into **one** outside entry, if any. Call the resulting list Z. Its entries are independent, sum to u and number at most $2\ell+1$. Require pairwise disjointness of Z by the following test. This deliberately asks a stronger question than relative disjointness.

Use the two grids from [the earlier verifier](../noisy-acquisition/Noise.md), now on arbitrary independent block sums, of side $d$ the least power of two at least $\sqrt{|Z|}$. Label a cell by the corresponding block or zero. For each grid compute the box of every row sum times every column sum against the r public axes. Compare with the labels. A true atom produces an odd support on the list, since the list sums to u. Passing the first grid makes that support a rectangle $A\times B$ of odd side sizes by taking the outer product of its two parity vectors. For $d=2$ this already forces a point. Otherwise relabel $(a,b)\mapsto(a+b,a+Jb)$ with $J,I+J$ invertible. The code uses companion blocks of dimensions two and three with no fixed nonzero vector. In the second rectangle each projection has size at least the larger original side. By bijectivity all four sizes coincide. Each translate $a+B$ equals the entire first projection. XORing the odd number of elements forces the same a for all $a\in A$. Both sides are singletons. This also proves sufficiency without assuming individual blocks have odd norm.

On failure choose any reader coordinate z exhibiting a mismatch in the decoded box. Recover the **one** matrix $C(Z_i,Z_j,z)$ by a protected two-axis box. Its diagonal is known by calibration. Some off-diagonal entry must be one since otherwise bilinearity gives all the expected intersections at z. An outside index can be expanded by reading against every untouched member in one further box, finding a one by parity. Now lift the pair of actual output blocks as above. Retry on any inconsistency. If all child returns were sound, the detected overlap is between different ancestors and necessarily lifts. If the test passes, disjointness within every touched group holds, which is enough. The critical economy is $|Z|^2=O(\ell r)$ **scalar** positions in diagnosis. Asking for a whole product per pair would lose this bound.

## 4. Pricing and termination

For a box of up to three independent argument lists of volume V use [the pinned binary component code](source/codes.py). Its length per axis is at most 32 times the dimension and its guaranteed strict threshold at least 1/64 of encoded length. The outer evaluation code has $2k-1$ points for k symbols and corrects strictly fewer than $\lceil k/2\rceil$ errors. The inner distance is at least one eighth of the block length by direct small tables or the greedy exclusion of Hamming balls. Symbol width is logarithmic, so constructing the inner table by enumeration and interpolating the outer locator are polynomial operations. The construction is audited in [Integration 19 `3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-19/03-global.md). Precompute each generator row and **issue** the corresponding combination of arguments. Decoding lines successively multiplies the strict thresholds since a bad line consumes its threshold in errors and can spoil at most one position per next slice. With encoded length N and threshold h repeat each bit $2\lceil t/h\rceil-1$ times and take majority first. This costs at most $32^3V+2\cdot64^3t$. Use direct repetition when cheaper. No coding of already damaged measurements is credited.

Two grids, one diagnostic matrix, one outside list, two lifts and a final check have combined raw volume below $50r\ell$. A leaf fits this envelope too. Thus local scalar work per attempt is at most $2^{24}(r\ell+t)$. A nonreturning attempt, called a retry, consumes at least its own threshold or that of an immediate child **in the final local work that produced that child's return**. Assign one such payment. The charged sets of bits for different retries are disjoint. A failed local attempt never returns and a returned child has only one parent attempt. In particular, times spent retrying inside that child are never charged a second time. A finite tree has no infinite descent. An infinite execution would require infinitely many completed retries, impossible. This proof allows even a damaged ancestor to request many truthful operations inside an invalid state.

For binary branching and $t_\ell=\min(T+1,r\ell)$ below the root, each retry costs at least $r\ell/3$ damage since each child length is at least $\ell/3$ and a capped payment is impossible. The root uses $T+1$ and can retry only on a child error. Total lengths of failed attempts are at most $3T/r$. At depth j the sum of lengths over **all** attempts is at most $r-1+3T/r$. Successful child invocations partition the lengths of the parent attempts which requested them, possibly stopping early. Add only the extra lengths of retries at each depth. Thus one explicit upper bound is
$$
 2^{24}\left[2(r(r-1)+3T)(1+\lceil\log_2(r-1)\rceil)
 +(T+1)(1+3T/(r(r-1)))\right].
$$
For $T>r^2$ make the root check last only after processing the children. The cleaner all-scale choices below avoid the quadratic-in-T term of this loose bound.

## 5. Choosing levels

Write $n=r-1$. For $T+1\le rn$ take $b=\max(2,\lfloor rn/(T+1)\rfloor)$ capped at n. Use the same thresholds. A retry then costs at least $r\ell/(2b)$, total retry length $\le 2bT/r=O(n)$ and per-level cost $O(r^2)$. Depth is at most $\lceil\log_b n\rceil$ plus the leaf level. The root fits that same local charge.

For $T+1>rn$ put $D=(T+1)/(rn)$. When $D<2$ use binary with the previous level charge. Otherwise take $g=\max(2,\lceil\log_2 n/\log_2 D\rceil)$ and use binary. For length $\ell$ put $h=\lfloor\log_2(n/\ell)\rfloor$ and
$$
 w_\ell=(T+1)\ell/(n\,2^{\lfloor h/g\rfloor}),\qquad
 t_\ell=\max(r\ell,\lceil w_\ell\rceil).
$$
Here $w_\ell\ge r\ell$, $w_n=T+1$, and any child has at least one sixth the weight of its parent. The sum of weights in the full ordinary subtree of an attempt is at most $8g w_\ell$. Indeed at relative depth j a present length is at most $2\ell/2^j$ and the lengths sum to at most $\ell$. The geometric factors therefore sum to at most $8g$. Delete all extra attempts to obtain the ordinary tree. Each retry adds at most one further such ordinary subtree, even when an earlier child stopped it. Since retry weights sum to at most $6T$, the price is $O(g(T+1))$. These choices prove Theorem 1. `Decoder` exposes the arity, unit and growth parameter. A smaller unit is used only for stress examples, with a correspondingly weaker charge. Threshold choices use integer comparisons of powers.

The work is polynomial including preprocessing, writing triples, generating codes, solving dual systems, storing transcripts and replay. For example with $s=r+T+2$, a deliberately loose $O(s^{40})$ bit-operation bound suffices. Component symbol width is at most $\log_2(2s)+O(1)$, greedy searches over $8$ times that many bits and tables over all symbols are included. Trial division, table construction, direct binary elimination and the at most cubic number of scalar positions up to constants all fit. The raw record for q calls costs $(3r+1)q$ bits plus parameters, framing and service records, or q returned bits with deterministic regeneration of requests. No minimal reversible scratch claim is made.


## 6. What provably needs the logarithm

Consider policies requiring separate, fresh, universally sound clean acceptance tests at the nodes of a balanced binary subdivision of a prescribed sequential refinement. A test is given the two partitions and must certify the refinement on every promised frame consistent with the starting partition. It receives no evidence from other tests. Its questions may be adaptive, fully mixed scalar triples. This is a meaningful restriction even at zero noise. It permits separate replay from the local endpoints. The internal grid check realizes this interface. No such rule is imposed by a scalar oracle.

Prescribe the clean refinement splitting off axis after axis from the remaining tail, naming axes by the order in which they are isolated. For a length-$\ell$ segment starting after s singletons, let $p=\lfloor\ell/2\rfloor$ and $q=\lfloor(r-s-\ell)/2\rfloor$. Pair up p pairs of new singleton axes and q pairs of still untouched axes. Vary only the $pq$ cross edges in [the paired construction](Paired.md). All changes preserve the input partition. A nonzero edge gives a true atom from a tail pair with ones at **both** newly separated positions of a changed pair, destroying the required disjointness. Thus this local verifier must isolate zero in $pq$ variables. Each scalar difference has degree at most two. The product of the agreement indicators on the clean identity path has degree at most twice the number of calls. Its sum over the cube is odd, so each variable must occur in a full-degree monomial. The local price is at least $\lceil pq/2\rceil$.

For instance let $r-1$ be a power of two at least 16. On every level with $2\le\ell\le (r-1)/2$, the first half of the segments cost in total at least $(r-1)^2/32$ calls. This proves $\Omega(r^2\log r)$, matched by the binary policy with these clean splits and $T=O(r^2)$. The upper bound can also serve a prescribed sequence of public refinements simply by testing them. For the acquisition policy use a first working axis in the displayed pivot, which peels one tail coordinate on the identity. The lower bound counts fresh internal certifications on this path only. It excludes a faster implementation by better **local** tests in this architecture. Reusing evidence between levels, using another shape of path, or an entirely different decoder lies outside the lower bound. There is no proof here that randomness is necessary for the full comparison model.
