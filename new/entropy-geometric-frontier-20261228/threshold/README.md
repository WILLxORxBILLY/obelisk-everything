# Which distinctions survive another turn?

[Reading copy](Threshold.pdf) · [Proof and replay ledger](Replay.md) · [The fourteen-response boundary](../flexibility/README.md) · [Atlas](../atlas/Obelisk-atlas.pdf)

### 1. What is forced

Two populations can have **identical lists of atom weights**, the same conditional bias at every record, and maximum entropy in every three-probe test. Both can use the fewest possible responses. One admits complete recovery with a single additional turn chosen from the record. The other defeats every such choice.

The missing information is which differences remain possible **together behind each record**. In one sharp family those differences determine a unique nonsingular comparison on the probes. Its active turns are exactly the ones leaving the fewest collisions.

The proof also solves the least number of distinct responses for every prescribed profile. Every profile needs at most **28**. At each interior radius almost every profile needs all 28. Allow the profile to vary and the minimum changes sharply. For strict positive signs at squared radius one half it is 23. With equal visits this radius first becomes possible at 48 visits on 24 responses.

## The question, with its quantifiers

Follow the [Obelisk algorithm, steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c2fb94a870434a130a2f95db99660206fea2a0cd/algorithm-20261223/ALGORITHM.md#L1215-L1262). All mathematical terminology outside the language is explanatory. In F12 notation use $\mathcal F=(X,S,T,\mathcal A,C)$.

* $X$ lists distinct responses of actual old turn words in increasing $(R,T)$ order. At most 64 occur. Each has a positive population mass. Repeated visits to one response need the same answer.
* $S$ is the first record $R$, consisting of three comparisons of changes. $T$ asks for the remaining three **jointly**. Each response has one correct answer. When choosing a next turn, any separating action suffices. That part asks for a cover.
* $\mathcal A$ uses the retained expressions, `compare`, `turn`, `other` and `change`. A snapshot reads one probe against a basis, comparing before and after the same word. The question can be asked again before the word is lost. A decision can depend on the first snapshot. A fixed decision cannot.
* $C$ counts distinct responses, visits, extra reply labels, snapshots, controller bits or distinct `change` nodes **separately**. XOR is free in the Boolean encoding bound. Decoding is unrestricted. The assertions in [Threshold](Threshold.obl) test actual collisions and derivations.

Population questions concern existence. The recovery questions concern sufficiency and acquisition. The bank experiment tests transition and memory on a closed domain. No argument assigns frequencies to enacted turns.

## The old words give every response

In the [star](Threshold.obl), centre $s$ meets leaves $a,b,c,d,e$. The leaves are mutually silent. Number the last four $1,2,3,4$. Retain their indexed expressions on adjoining new listeners. Put $u_i=a+i$ in binary coordinates. All old comparisons vanish on these four independent directions.

For comparison $B$, the F18 turn by $h$ sends $v$ to $v+B(h,v)h$. Turn $s$ successively by $j,i,a,s$. All comparisons are positive, giving $h=a+i+j$. Turn an incoming expression by $a,i,j,h$. These four actors are mutually silent. With incoming comparison column $f$, the net addition is

$$
a f(a)+i f(i)+j f(j)+h f(h)=u_i f(u_j)+u_j f(u_i).
$$

A listener with column $g$ detects $g(u_i)f(u_j)+g(u_j)f(u_i)$. A single direction used twice detects zero. Two dual probes detect exactly that entry. All six toggles compose by addition, realizing the whole six-dimensional space $V$ of alternating responses $K$ on four binary directions. Each response fixture uses the [actual words](words.py) with repeated silent actors cancelled.

From now on write the six bits in complementary order, least significant bit first within each triple,

$$
R=(K_{12},K_{13},K_{14})=(x_1,x_2,z),\qquad
T=(K_{34},K_{24},K_{23})=(y_1,y_2,w).
$$

An arbitrary baseline comparison between the probes cancels by taking `other` of the before and after readings. This freedom matters when turning the probes themselves.

## From three probes to four signed biases

Require maximum joint entropy on every independent triple of probes, reading its three pair changes. A pair tests a wedge. In complementary coordinates $(a,b)$ the alternating determinant is $(a\cdot b)^2$. Each nonzero singular coefficient has rank two and is a wedge, by splitting off one symplectic pair. It extends to a triple test. Conversely every nonzero parity on a triple has rank two. Thus binary Fourier inversion gives the exact 35 equations

$$
\mathbb E(-1)^{a\cdot R+b\cdot T}=0
\quad ((a,b)\ne0,\ a\cdot b=0).
$$

Seven equations make $R$ uniform. For $b\ne0$ precisely the record frequencies perpendicular to $b$ must vanish, or equivalently

$$
m_b(s)=\mathbb E[(-1)^{b\cdot T}\mid R=s],
\qquad m_b(s+b)=-m_b(s). \tag{1}
$$

In particular the balanced sign $X=(-1)^w$ has conditional mean $(-1)^z f_x$, for a four-entry **profile** $f$. The recovered [compression defect](../Geometry.md) gives

$$
d=0,\quad U=r^2=1-\tfrac14\sum_x f_x^2,\qquad
H(X\mid R)=\tfrac14\sum_x g(f_x),\quad
g(t)=h_2((1-t)/2).
$$

Here $h_2$ is binary entropy in bits. The strict positive sector means $\prod_x f_x>0$. It permits perfect prediction on some rows. A zero entry belongs to the boundary. Population entropy $H(K)$ is yet another question.

## The two simplices that cover every profile

Every permutation of the four $x$ is affine. Apply its linear part inversely transposed on $y$. Every even sign flip is $(-1)^{\ell\cdot x+c}$, realized by $w\gets w+\ell\cdot x+c,\ y\gets y+z\ell$. Both operations preserve (1), since the paired differences transform dually or the extra products cancel. Normalize $f_0\ge f_1\ge f_2\ge |f_3|$. Write $S=\sum f_i$, $e_i$ for the four sign vectors with a single minus at $i$ and $\mathbf1$ for all pluses.

The [six explicit masks](generic.log) give uniform laws on four eight-point graphs with profiles $e_i$, another graph with $-e_0$, and a sixteen-point flat with $\mathbf1$. Bit $8R+T$ of a mask indicates membership. Their 35 tests are checked by substitution. The first four together use 24 points. Either fifth choice adds four.

**Below $S=2$.** Write $c_i=(S-2f_i)/4$. Then $f=\sum c_i e_i$. Only $c_0$ can be negative and $\sum|c_i|$ equals $S/2$ or $f_0$. Use $|c_i|$ of each signed graph and fill the remaining mass equally with $e_0,-e_0$.

**Above $S=2$.** Use $(1-f_i)/2$ of graph $i$ and $S/2-1$ of the flat. The formulas coincide at the cut. This constructs every point of the cube using at most 28 responses. For recovery in two snapshots we will use a different set of masks below the cut.

## Why 28 is usually necessary

The low-test matrix has the constant and the 35 characters as rows. Restrict to a support of size $k$ with positive feasible masses. If its column rank is $r$, the face of laws on that support has dimension $k-r$. Small signed perturbations in the null space preserve positivity. In particular every vertex has independent columns.

Suppose $k\le27$ and the profile image has dimension four. Then $r\le23$. Every vertex on the face uses at most 23 responses. The proof on the following pages classifies those vertices. Five affinely independent vertex profiles would be necessary.

[Exact integer elimination](generic.py) tries independent collections of those vertices, extending only while their union fits in 27. Dependence and excess size persist in every extension. All five-member collections fail, in both traversal orders. At size four there are still 1024 independent collections fitting in 23. [The log](generic.log) gives every count.

Thus profiles permitting fewer than 28 lie in a **finite union of proper affine subspaces**. For $0<U<1$ the positive part of $\sum f_i^2=4(1-U)$ contains an open spherical patch about the constant positive profile. No such patch lies in that union. The exceptions have zero relative surface measure. This is the mathematical meaning of “almost every” here. No weighting of profiles or physical measure of the disk enters the proof.

Even at $U=1/2$ the rational profile $(10,9,6,5)/11$ needs 28. The full exceptional set will be given by 38 small tests.

## When a record has a single answer

Measure masses in eighths until further notice. Each row sums to one. A deterministic graph $T=Y_s$ must satisfy $(s+t)\cdot(Y_s+Y_t)=1$ for distinct $s,t$ by (1). One solution, checked on 28 pairs, is

$$Y=(0,1,3,6,7,4,5,2).$$

All others add $c+As$ with $A$ alternating. Indeed subtract two solutions and remove the constant to obtain $D(0)=0$. Then $s\cdot D(s)=0$ and $s\cdot D(t)=t\cdot D(s)$ by expansion. Pair against any $s$ to get additivity in $t$. The converse is immediate. This gives 64 graphs.

Suppose an atom has mass one. Translate it to zero. Every other atom must differ at rank four since a rank-two form vanishes on some three-space and that answer is already full. The 28 rank-four points are the edges of a complete graph on eight vertices. Its vertices are the eight response graphs through zero. Two such graphs differ by a nonzero alternating three-by-three matrix of rank two, hence share exactly one other point. At $s\ne0$, $A\mapsto As$ covers $s^\perp$ with multiplicity two, as seen in a basis starting with $s$. Thus each rank-four point belongs to precisely two graphs.

Each of the seven nonzero answers on each of 15 three-spaces gives a perfect matching. Every graph has that answer once, and every point is counted twice. Two distinct spaces give different matchings because fixing both restrictions leaves at most two forms, by extending a basis of the common plane. So these are all $7\cdot5\cdot3=105$ matchings.

## Equal matching sums determine the edge masses

Compare matchings differing on four vertices. The three possible pair sums are equal. Hence $w_{ik}-w_{jk}$ is independent of the third index $k$. It follows that $w_{ij}=c_i+c_j$. For example set $2c_1=w_{12}+w_{13}-w_{23}$ and $c_i=w_{1i}-c_1$ for $i\ne1$. The four-point equalities give every other edge. Each matching sum is $\sum c_i=1$. This argument is linear and also applies to signed remainders with any common sum.

If all $c_i\ge0$, the law is a mixture of the eight graphs. Otherwise only one coefficient can be negative. Write $c_i=-a$. All seven others are at least $a$. Subtract $6a$ times the vector with entry $-1/6$ at $i$ and $1/6$ elsewhere. The remainder is nonnegative with sum $1-6a$. The exceptional vector itself is extreme since all seven incident edges are tight and normalization fixes the scale. It gives a mass of one at the origin and $1/3$ on 21 edges.

Every decomposition of such a saturated law has the same saturated point since no atom exceeds one. Graphs are extreme by deterministic rows. We get 64 graph vertices and $64\cdot8=512$ exceptional vertices, each exceptional law having just one saturated point. [Independent matching checks](../flexibility/eight.py) verify the representation.

The next calculation treats vertices with no saturated point. Its incidence proof through 25 is independent of the later frequency calculation through 27.

## All possible small vertices of the low-test polytope

This calculation is for the polytope defined by the 35 tests alone, before restricting signs or radius. Every extreme law on at most 23 responses is a graph of size eight, a uniform affine four-flat of size sixteen whose annihilator is anisotropic, or one of the 22-point exceptional laws described by the eight-vertex argument. The proof uses a short finite check on 16 candidate lines and ordinary real perturbations.

Use eighths, total mass eight. For an occupied response $K$ let $p_K$ be its weight and $k_K$ the number of other occupied responses at rank-two difference. In each of the 15 triple observations the total mass over its answer is one. A rank-four difference never vanishes on a three-space. A rank-two difference $u\wedge v$ vanishes there exactly for the three normals $u,v,u+v$. Therefore the sum of neighbor weights is $5(1-p_K)$. Sum over occupied points and exchange endpoints to get

$$
\sum_K p_K k_K=5N-40.
$$

For $N\le23$ some $k_K\le9$. Translate that point to zero. If any mass equals one, the earlier eight-vertex proof applies. Otherwise put $p=p_0$, $q=1-p>0$. Let $L$ be the $k$ occupied rank-two points. They are lines of the 15 nonzero binary normals. At each normal the weights of incident selected lines sum to $q$. Thus $5\le k\le9$ and some normal is singly covered, since $3k<30$. Its line has weight $q$, forcing all its points to be singly covered. A change of basis sends this isolated line to $K_{12}$. Exactly 16 lines are disjoint from it. Basis change is used only to classify low-test vertices. It preserves the test family and the affine type of a support.

## A small incidence calculation

[The finite certificate](sparse.py) tries every choice of $k-1$ among the 16 lines. It discards uncovered normals and lines having both a singly covered and a multiply covered point. For each remaining set it enumerates all spreads, meaning five selected lines covering all 15 normals. It computes the exact rational rank of the point-line incidence matrix.

$$
\begin{array}{c|r|r|r|r}
 k&\text{tried}&\text{retained}&\text{spreads}&\text{rank}\\
5&1820&8&1&5\\
6&4368&0&-&-\\
7&8008&0&-&-\\
8&11440&16&2&7\\
9&12870&12&2&8
\end{array}
$$

The spread indicators cover $L$ and form an affine basis of the solutions at $q=1$, by the rank column. Therefore the actual weights on $L$ are sums of spread indicators with coefficients $z_j$ adding to $q$. Each coefficient is positive, because each spread has a private line.

For each spread the certificate finds a graph of eight points, five of them the spread and the other three forming a triangle $T_j$ among the 28 rank-four edges in the eight-vertex representation. These graphs are translations of the graphs through zero. The two triangles are disjoint at $k=8$, and share an edge at $k=9$.

Subtract $z_j$ times each lifted graph. The remaining signed law is supported on zero and the rank-four edges. Its mass at zero and each required projected answer mass both equal $p$. The perfect-matching comparison uses linear equalities only, hence works for signed weights. Adding back the graphs, the rank-four edge masses are

$$
w_{ab}=c_a+c_b+\sum_{j:\ a,b\in T_j}z_j,
\qquad \sum_a c_a=p.
$$

Conversely those formulas and the spread weights give a low-test law whenever all actual masses are nonnegative and $\sum c_a+\sum z_j=1$. The parametrization is injective. Equivalently, release the final normalization and look for extreme rays of this cone. Any small two-sided perturbation not proportional to the original vector contradicts extremality, since we can normalize the endpoints afterwards. Throughout the argument $p,z_j>0$.

## Three triangle arguments

**Disjoint triangles.** A triangle must have a zero-weight edge, or we can vary its coefficient. That edge requires a negative vertex coefficient on the triangle. Two disjoint triangles would have a negative cross edge.

**Shared edge.** Write the triangles as $iju,ijv$, ordering $c_i\le c_j$. If $c_u\le c_i$, the ordinary edge $uv$ gives $c_v\ge-c_u$. Then the edges $iv,jv$ have positive mass. The shared edge $ij$ also has positive mass since $w_{ij}=w_{iu}+c_j-c_u+z_2$. Vary $z_2$. The case $c_v\le c_i$ is symmetric. Otherwise both $c_u,c_v$ exceed $c_i$. All edges from $u,v$ to outside the two triangles are strictly positive by comparison with the corresponding edges from $i$. Add a small $t$ to $c_u,z_2$ and subtract it from $c_v,z_1$. This preserves all other edges exactly. There is no extreme law in this case either.

**One triangle.** Order its three coefficients $c_i\le c_j\le c_k$. Some triangle edge must vanish, so $c_i<0$ and $z=-c_i-c_j$. Every outside coefficient must equal $-c_i$. A larger one could be varied, because all its incident edges would be positive. If $c_k>c_j$ vary $c_k$. If $c_k=c_j>c_i$, vary $c_j,c_k$ together and $z$ oppositely, preserving the two tight edges. Only $c_i=c_j=c_k$ remains. Up to scale the coefficients are $-1$ on the triangle and $1$ outside, with $z=2$. The support is zero, the five spread lines, and the ten edges among the five outside vertices. All weights are equal. The certificate checks closure under binary addition of the 16 responses, and that each nonzero annihilator frequency has rank four. Undoing the translation and basis change proves the claim.

## The same classification through 25 responses

When $N\le25$ the weighted neighbor identity gives some $k\le10$. For $k=10$ there is one extra case. A cover without a singly covered normal now covers every normal exactly twice. Normalize any one selected line to $K_{12}$.

[The extension check](extend.py) treats a singly covered normal as before, with $\binom{16}9$ subsets tried. Of 112 retained subsets, 16 give inconsistent incidence equations. For 96, two spreads intersect and span the one-dimensional affine solution space. Their union misses at least one selected line, forcing a zero.

For double covers the script starts with the fixed line and chooses a deficient normal. It tries every way of filling the remaining slots of that normal without exceeding two occurrences at any other normal, then recurses. Every completion chooses exactly one such subset. There are 288 completions.

* In 240 cases two disjoint spreads span the one-dimensional affine solution space. Their lift triangles have exactly one common vertex.
* In 48 cases the incidence matrix has full column rank. Every selected line has weight $z=q/2$. There is a signed lift having value $-1$ at zero, $+1$ at each selected line, and values $1,-1,-1$ on three rank-four edges forming a triangle. The script checks every low-test equation for each lift.

For the two-spread case write the triangles as $iab,icd$. As before, each triangle must have a tight edge at an extreme law. If $c_a\le c_i$ and $c_a\le0$, then $c_c,c_d\ge-c_a$ by the ordinary edges. All three edges of $icd$ are strictly positive. If $c_i\ge0$, each triangle must contain a negative vertex outside $i$, impossible by the ordinary cross edge. Thus $c_i<0$ and all four other triangle coefficients strictly exceed $c_i$. The edges $ab,cd$ are slack by comparison with $ib,id$. All edges from $a,b,c,d$ to outsiders are slack by comparison with edges from $i$. Increase $c_a,c_b,z_2$ by a small $t$ and decrease $c_c,c_d,z_1$ by $t$. All remaining edge masses are unchanged, so this case is not extreme.

## The signed triangle

Subtract $z$ times the signed lift. The ordinary edge formula is $c_a+c_b$, with corrections $+z,-z,-z$ on $ij,ik,jk$ respectively. Now $p=\sum c_a-z$ and the total mass in eighths is $8(\sum c_a+z)$. At most fourteen of the 28 edge masses are positive, since the origin and ten lines already contribute eleven points.

No coefficient can be negative. If an outsider is negative, the other seven coefficients are positive, giving at least $21-2=19$ positive edges. If $c_k<0$ then the other seven are again positive. If $c_i<0$ then $c_k$ and all five outsiders are strictly positive, giving at least fifteen positive edges among them. The case of $j$ is identical.

At an extreme ray all outsider coefficients now vanish. Any positive one can vary. Likewise $c_i=c_j=\max(0,z-c_k)$ since a larger one can vary. When $0<c_k<z$ vary $c_k$ and adjust $c_i,c_j$ oppositely. When $c_k>z$ vary it alone. When $c_k=z$ we have $p=0$. The remaining possibility $c_k=0$ gives $c_i=c_j=z$ and $w_{ij}=3z=\sum c_a+z$. Hence the weight at $ij$ is one in normalized eighths, already treated by the one-eighth-atom argument. This finishes the classification.

### The threshold is sharp

Use a signed lift with $c_i=c_j=-1$, $c_k=3$, all five other coefficients equal to one, and $z=2$. The resulting integer masses sum to 64. The origin and five edges have mass four. The ten selected lines and ten other edges have mass two. This gives 26 occupied points. The certificate verifies the low equations and rank 26 of the restricted character matrix in each signed case. Any two-sided perturbation would have to remain on these columns, where full column rank rules it out. Thus there really are new vertices starting at 26.

## A second calculation from forced parities

In the absence of singleton rows, connect $s$ to $s+b$ when $b\ne0$ and $|m_b(s)|=1$. By (1) this is an undirected edge. At $s$ the fixed parities, including zero, are the annihilator of the differences of the attained replies. Hence there are only three row types.

* Degree three. The three directions are a plane minus zero. The row has two replies.
* Degree one. The replies span an affine plane, with three or four attained.
* Degree zero. They span the space, with at least four attained.

[The row enumeration](shapes.py) assigns these neighborhoods in order, demanding symmetry with earlier rows and reserving two replies for each unassigned row. Affine record changes and dual reply changes preserve the low tests. Up to these 1344 permutations there are nine patterns through 23 and nineteen through 27.

Shift the replies at each $s$ by $Y_s$. Now (1) equates the two endpoint readings. Assign one fixed sign per edge, modulo shifts by $c+As$, which also preserve the equations. Reject a local sign list if no reply has all those signs. In each surviving list write $M_{s,b}$ for the shifted parity expectation. If $q$ has fixed sign $\sigma$ in row $s$, we have the two transports

$$
M_{s,b}=M_{s+b,b},\qquad M_{s,b+q}=\sigma M_{s,b}.
$$

The [Lean lemmas](Components.lean) cover the shift, fixed readings, signed paths, vanishing on a negative loop and inversion for a separating binary pairing.

## From forced signs to all candidate vertices

A connected component of these equations has one parameter up to sign. If two paths disagree, the parameter must be zero. Components containing $M_{s,0}=1$ are fixed. All other free parameters have magnitude strictly below one, or an additional edge should have been declared.

For each shifted reply $t$ the affine form

$$
\sum_b(-1)^{b\cdot t} M_{s,b}
$$

is eight times the conditional mass. Nonnegativity of the 64 forms is sufficient by Fourier inversion. The equations impose exactly the low tests and the chosen fixed parities. Any mixture giving those fixed signs must have those signs in every summand.

With $k$ free parameters a vertex requires $k$ independent tight forms. Otherwise a small perturbation of both signs along the null space splits it. [The first check](shapes.log) solves every such candidate exactly below 24, with 833 labelled neighborhood patterns before taking orbits. Just one representative survives. It is uniform on an affine four-flat whose two-dimensional annihilator has all three nonzero frequencies nonsingular.

For completeness generate all such flats by choosing two independent nonsingular frequencies whose sum is also nonsingular. For each resulting plane use all four cosets of its annihilator. [The direct rank check](unions.py) gives 224 distinct sixteen-point laws with independent support columns. The character sums also prove feasibility directly.

## The last two support sizes

[The 27-point check](high.py) uses the signed components above and exact integer double description. Through 27 the no-singleton patterns have 19 orbits. The largest calculation has 14 parameters and 46 distinct nonzero inequalities. Homogenize the constant as a new coordinate. Nonnegative cell forms cut out a pointed cone since Fourier inversion recovers every variable. The homogenizing coordinate is proportional to total mass. It is positive on every nonzero ray.

Take an independent basis of inequalities. Its dual basis gives the initial rays. Add remaining inequalities one at a time. At each cut retain the nonnegative rays and intersect crossing two-dimensional faces with the cutting plane. These are all possibilities. A newly extreme ray lies inside its smallest previous face, which can lose at most one dimension in the cut. Two distinct old rays span such a face exactly when no third ray is tight on all their common active inequalities. Indeed those inequalities define the smallest face containing both, and the face is generated by its rays. The code records incidences as bit sets and uses integer combinations and gcd reduction. Every nonzero form is positive at zero free parameters. Indeed the average over replies satisfying the fixed signs has exactly those fixed Fourier coefficients and zero others. Off this affine set every form vanishes identically by the within-row transport. Free components hitting the endpoints belong to a more deterministic row pattern. Reject those rays and supports above 27.

There remain one representative of the 16-flat type and 32 new vertices on 26 points, all with the same matching $s\leftrightarrow s+1$. Each 26-point law has six masses of four and twenty of two in sixty-fourths. The script checks column independence directly. The matching can point in seven directions. For each, use one invertible record map and the inverse transpose on replies, then allow all alternating affine shifts. This suffices because the representative list already includes every sign assignment modulo those shifts and every solution on the fixed matching. The result is 1,792 distinct new vertices and no 27-point vertices.

## Why the new vertices do not lower the minimum

A 26-point vertex has independent columns, so on 27 points containing it the mass equations have affine dimension at most one. Only one other vertex can occur on that support. The script checks all pairs and finds 10,752 compatible pairs, each with a 16-flat. Up to even sign changes and permutations the profile pairs are

$$
(1,1,1,1)\text{ with itself},\qquad
(1/2,1/2,0,0)\text{ with either zero or }(1,1,1,1).
$$

Every 26-point profile alone is a signed unit corner or a signed half-pair with two zeros. Corners already occur at 8 or 16. For the half-pair and the segment to zero the script exhibits a union of size at most 22 using profiles $0000,++-+,+++-$. Mix the last two with equal weights, then dilute with zero. For its segment to all ones the script exhibits a union of size at most 27 with profiles $++++,++-+,+++-,---+$. The last three at weights $1/4,1/2,1/4$ give the half-pair. Thus one may drop the 26-point type for the minimum support of any prescribed profile, while retaining it for a full list of extreme laws.

## An exact test for any profile

Construct the 800 vertices of sizes 8, 16 and 22 above. For each collection of at most four with independent profiles in the affine sense and union at most 27, keep the least union size for that list of profiles. Ask whether $f$ is a convex combination of the list. Return the smallest qualifying size, with 28 as default.

**Proof of completeness.** Any attainable support is a union of vertex supports, since off-support nonnegativity forces all summands to vanish there. The preceding replacement deals with any vertex of size 26. If selected profiles are dependent, vary their coefficients along a nonzero affine dependence until a coefficient vanishes. This preserves $f$ and never enlarges the union. Five independent profiles cannot fit by the dimension calculation. Conversely every mixture on a retained list realizes the requested profile. Zero coefficients simply pass to a sublist.

[The catalogue](profile.log) has 1669 labelled lists, or **38** under permutations and even flips. In its notation $+,-,0,p,n$ mean $1,-1,0,1/3,-1/3$. For instance `23 ++++ +---` means the segment joining those two corners, together with its images. The integer is the least cost of using those vertices together, before checking other lists for a cheaper representation.

Return to probability units, so the whole population has mass one. The same test uses exact barycentric comparisons for real inputs. [The executable](profile.py) takes four rational arguments, performs rational elimination on the columns $(1,3f)$ and returns masks and coefficients. For a 28-point answer the coordinates are normalized as indicated. Each mask specifies a unique vertex law by the column rank test. The upper construction then covers all profiles outside the catalogue.

## A closed rule above the cut

Use the normalized coordinates and suppose $\sum f_i>2$. Write $u_i=(1-f_i)/2$. Keep the **positive** deviations in increasing order, omitting zeros. Their sum is less than one. The following list gives the exact minimum.

$$
\begin{array}{c|l|r}
\text{number}&\text{condition, first match wins}&\text{responses}\\\hline
0& &16\\
1& &19\\
2& &22\\
3&a=b=c&23\\
3&a=b<c&24\\
3&\text{otherwise}&25\\
4&a=b=c=d&24\\
4&\text{three equal}&26\\
4&a=b\ \text{or}\ b=c&27\\
4&\text{otherwise}&28
\end{array}
$$

Only the all-plus corner can have sum greater than two among the vertex profiles. Thus every qualifying list must contain it. In the [38 tests](profile.log) beginning `++++` the remaining symmetry is permutation alone. The all-plus corner gives zero deviation. A graph $e_i$ gives a coordinate unit, its opposite gives three ones and one zero. A zero profile gives half in every position.

For zero, one and two positive entries use the corner with zero, one or two units. For three entries the first possibilities are a triple of ones at cost 23, that triple plus a unit on it at 24, then three separate units at 25. The other lists through 24 cannot reach three positive entries. This proves the first six rows.

## Four deviations and the price of exact counts

For four positive entries, through 25 only the zero profile paired with the corner reaches all four, forcing equality. At 26 the new possibilities spanning all four use a unit and its complementary triple, or a unit and the all-half vector. Both give three equal entries. A unit and its complement realize any such triple of equals.

At 27 the only new pattern needed is `++++ +++- ++-+ --+-`. Its deviations, up to permutation, are

$$
(a,a,b,a+c),\qquad a,b,c>0.
$$

Here $a$ multiplies the complementary triple, $b$ the unit off it, and $c$ one unit on it. Weights fit since the sum of deviations is below one. The repeated value can have a larger companion exactly in the indicated cases after treating triples. The other new lists at 27 containing the corner either miss one coordinate or give three equal entries. This proves all remaining rows.

**No extra support cost at a feasible visit count above this cut.** For $n$ visits per record, each $n u_i$ is integral and $\sum n u_i$ has the parity of $n$, as proved below. The constructions with graph units and triples use integer multiples of $1/n$. The remaining corner weight in units of $1/n$ must be even since each graph has an odd number of deviations. For four equal entries $n$ is even. Use twice the common deviation of the zero profile, leaving an even corner count. Both flat laws require even counts. Thus these minima hold even at the smallest feasible denominator. This assertion is restricted to the stated cut. [A separate check](cut.py) compares the rule and integer lifts to all 1669 labelled tests on 2178 normalized gap profiles.

## The strict positive minimum along the radius

Let $M(U)$ minimize the support over profiles of positive product at fixed $U$. The full answer is

$$
\begin{array}{c|c}
U& M(U)\\\hline
0&16\\
(0,1/4)&19\\
{[1/4,1/2)}&22\\
1/2&23\\
(1/2,2/3]&19\\
(2/3,3/4)&23\\
{[3/4,1)}&24
\end{array}
$$

At $U=1$ there is no strict sign. For $U\le1/2$ normalized positive biases satisfy $\sum f_i>2$ since $\sum f_i^2\ge2$, with strict inequality between sums unless all are units. The closed rule gives the lower bounds by counting perfect coordinates. One variable magnitude covers $(0,1/4)$. Two equal variable magnitudes cover $(0,1/2)$. At $1/2$ exactly one perfect coordinate and three equal others achieve 23.

In the whole cube, every strict profile attainable below 24 has a perfect coordinate. This follows directly from the lists through 23 after discarding the lists with zero or negative product throughout, as verified on the next page. Constant magnitude $\beta=\sqrt{1-U}$ in the interior costs exactly 24, using the corner and zero profile. This supplies the outer interval and also the lower bound for **any** strict profile with no perfect coordinate.

## Why the minimum falls after one half

Through 16 the only strictly positive products come from even unit corners. A mixture of two odd corners stays odd in product or hits zero. Adding the zero vector only scales the result. The size-20 triple includes two opposite corners, so reduces to a scaled segment between at most two signed odd corners.

At 19 three distinct single-minus corners yield

$$
f=(1,1-2a,1-2b,1-2c),\quad a+b+c=1.
$$

Strict positivity requires all three weights below $1/2$ in the interior of this triangle. Thus $U=1-a^2-b^2-c^2\in(1/2,2/3]$. Setting $b=c$ covers the whole interval. A corner and one agreeing graph at 19 give three unit coordinates. The additional two-graph list with a corner at 22 retains two, so $U<1/2$. The exceptional profile at 22 gives $U=2/3$.

Every other list through 23 with a strict positive product has a common unit coordinate. Consequently $U<3/4$. The list `++++ +---` at 23 gives $(1,t,t,t)$ with $0<t<1$, covering the open interval up to $3/4$. The upper and lower bounds now agree.

At fixed $U=1/2$ all six values 23 through 28 occur. Examples for 24, 25, 27 and 28 are in [the exact output](profile.log). For 26 take $(\sqrt{7/12},\sqrt{7/12},\sqrt{7/12},1/2)$. Thus even the minimum response count at a specified profile can vary by five at one radius.

## The exceptional point at one half

At $U=1/2$ strict positivity precludes two perfect entries. The only list through 23 in the open cut with exactly one perfect entry is `++++ +---`. [All unions](unions.log), including dependent lists, show precisely 3072 labelled minimal supports. Each contains just an eight-point graph $G$ and a sixteen-point affine flat $H$ meeting at one point. No additional vertex is contained.

After even flips and permutations the magnitudes are $(1,t,t,t)$. The radius forces $t=1/\sqrt3$. The graph and flat weights are therefore uniquely

$$
\lambda=\frac{1-1/\sqrt3}{2},\qquad 1-\lambda.
$$

The common point has mass $(1+\lambda)/16$. Seven points have mass $\lambda/8$ and fifteen have mass $(1-\lambda)/16$. Conditioning on the uniform first record gives the exact population entropy

$$
H(K)=3+\frac{7[h_2(\lambda)+1-\lambda]+h_2((1+\lambda)/2)}8 .
$$

The recovered [entropy problem](../flexibility/README.md) has **infimum** $3.75$ in the strict sector here. Its boundary minimizer uses 14 responses with two blind coordinates. The historical simultaneous optimum instead requires all four magnitudes $1/\sqrt2$. The [positive minimum there](../sign/README.md) is $4+\tfrac12 h_2(1/\sqrt2)$ bits, attained on 24 responses. Minimizing the number of responses, minimizing population entropy and maximizing the historical entropy sum give different constraints.


## Exactly which finite profiles are possible?

Equal counting is an optional experiment. Let $N=8n$ since the first record is uniform. Define the signed gaps $h_i=n f_i$. The complete criterion, including zero and negative products, is

$$
h_i\in\mathbb Z,\quad |h_i|\le n,\quad h_i\equiv n\pmod2,
\qquad \sum h_i\equiv 2n\pmod4. \tag{2}
$$

For necessity XOR the replies in row $s$ to form $D_s$. By (1) the counts with parity one at $s,t$ in direction $s+t$ sum to $n$. Thus $(s+t)\cdot(D_s+D_t)=n\bmod2$ for distinct rows. The graph argument gives $D_s=(n\bmod2)Y_s+c+As$. Across the four $z=0$ rows, the third bit of $Y_s$ is one exactly once. Every affine correction has even parity there. Hence $\sum(n-h_i)/2\equiv n\bmod2$, proving the last condition. With $n=1$ four plus signs pass all separate parity and size tests and fail this joint condition.

Conversely the normalizations preserve (2), since two flips change the sum by a multiple of four. Put $S_h=\sum h_i$. Below the cut $(S_h-2h_i)/4$ are integers. Their absolute sum is $S_h/2$ or $h_0$, of the parity of $n$, so the slack divides into opposite graph pairs. Above the cut the graph counts $(n-h_i)/2$ are integral and the flat count $S_h/2-n$ is even. Each flat copy gives half a visit per occupied cell per row. This proves sufficiency on the actual words. [Exact substitutions](generic.log) include 9771 normalized profiles.

## A sharp arithmetic obstruction at the circle

At $U=1/2$ with strictly positive product the feasible equal visit totals are exactly

$$
N=16m,\qquad m>0\text{ with an odd prime factor}.
$$

Indeed $\sum h_i^2=2n^2$. Odd $n$ fails modulo eight, so write $n=2m$, $|h_i|=2a_i$. The problem becomes $\sum a_i^2=2m^2$, $1\le a_i\le m$. The sum of $a_i$ is even by reduction modulo two, so (2) holds. For even $m$, squares modulo eight force all four $a_i$ even. Descent excludes powers of two because $m=1$ fails.

For an odd prime $p\mid m$, use the four-square theorem to write $p=a^2+b^2+c^2+d^2$ in descending nonnegative order. Then $b>0$. If $c=0$ use the pair $|a^2-b^2|,2ab$ twice. Otherwise use

$$
p,\quad |a^2+d^2-b^2-c^2|,\quad 2(ac+bd),\quad 2(ab-cd).
$$

The absolute difference is odd and $ab=cd$ would force all four inputs equal. Expanding the squares gives $2p^2$ and the last three squares already sum to $p^2$. Scale by $m/p$. [Counts.lean](Counts.lean) proves the arithmetic equivalence. The lift to distributions is the preceding argument.

The first total is 48, with absolute gaps $(6,4,4,2)$ up to permutation, by the four-square equation. No finite equal count realizes the simultaneous optimum at this circle, since each conditional mean would have irrational magnitude.

A finer exclusion follows. The only possible minimum sizes at this radius for rational strict profiles are **24, 25, 27 and 28**. The examples on page 22 attain each. Size 23 forces an irrational magnitude. For size 26, three magnitudes coincide, requiring $3j^2+k^2=2m^2$ in integers with no common factor. Modulo three this forces $3\mid k,m$ and then $3\mid j$, impossible.

## All 48-visit populations

Fix the normalized $f=(1,2/3,2/3,1/3)$. At each $x$ let $P_z,Q_z$ be four counts over $y$ with $w=z$ and $w\ne z$ respectively. Their totals are $P=(6,5,5,4)$ and $Q=6-P$ by row. Use superscript $v$ for a signed sum with signs $(-1)^{v\cdot y}$. For each nonzero two-bit $v$ define

$$
a,A=(P_0^v\pm P_1^v)/2,\qquad b,B=(Q_0^v\pm Q_1^v)/2 .
$$

The tuple $(a,A,b,B)$ at $x+v$ must be $(-b,-A,-a,-B)$. Indeed (1) for $(v,0)$ negates the sums $a+b,A+B$. For $(v,1)$ the $w$ sign and the swap of $z$ preserve $a-b$ and negate $A-B$. These are equivalent to the displayed rule. The vertical edge is already satisfied.

Enumerate all four weak compositions at each $x$. Half-sums are integral by parity. At a neighbor, $-b\pm A$ must fit the magnitude and parity of its $P$ count, and $-a\pm B$ its $Q$ count. These necessary filters leave $416,784,784,944$ blocks respectively. Join by the rule on all six edges. [The census](census.py) repeats the join in reverse and checks all 35 parities directly on every table. It gets 28,960 distinct labelled tables. The 12 permutations and eight sign choices give 2,780,160 in total.

## Three optimization problems at 48 visits

For positive counts $k_i$ the exact entropy ordering is the reverse integer ordering of $\prod k_i^{k_i}$ since

$$
H(K)=\log_2 48-\tfrac1{48}\log_2\prod_i k_i^{k_i}.
$$

The [census log](census.log) gives full witnesses and the 17 support counts. Attainers here are for the single normalized profile. All ties in each row have the stated multiplicities. An exponent in the multiset denotes repetition.

$$
\begin{array}{l|r|r|l}
\text{objective}&\text{support}&\text{ties}&\text{counts}\\\hline
\text{fewest responses}&24&32&1^6,2^{12},3^6\\
\text{least entropy}&25&192&1^{12},2^7,3^3,4^2,5\\
\text{greatest entropy}&40&32&1^{32},2^8
\end{array}
$$

The entropies are $4.490601563$, $4.420914522$ and $5.251629167$ bits respectively. Thus requiring the fewest distinct responses excludes **every** entropy minimizer in this experiment. All of them have the same $H(X\mid R)$.

The native [Visits](Visits.obl) and [Economy](Economy.obl) fixtures need four reply labels behind some record. Both fixed readings fail, and one bit selecting a second reading succeeds. In fact every sparsest and every minimum-entropy table in this census admits one affine control bit. For 24,416 other tables even arbitrary dependence on the first record cannot suffice. [The exhaustive audit](audit.log) uses the direction test below.

## Which choices enter this experiment?

### 2. What is supplied

**Retained expressions and new listeners.** Old silence alone collapses all six toggles. If we quotient before the new probes are available, even zero and the first toggle coincide. The [source review](../reduction/Sources.md) distinguishes those two settings. The construction uses the retained one.

**Joint maximum tests.** The 35 equations impose statistical conditions on the words. A single response is permitted without them. Even global balance and the prescribed profile allow all $y=0$ if the joint tests are dropped. For example the profile $(4,4,3,3)/5$ then needs just two replies in each row, breaking the bound 27.

**Strict sign.** Allowing zeros admits the 14-response minimizer at half radius squared. Reversing the sector even permits eight at the centre via a graph. Requiring equal magnitudes throughout instead excludes the 23-point solution.

**Counts and schedules.** Optional equal visits impose (2). Distinct `case` entries identify responses. Integer counts in comments are checked by separate exact arithmetic. No repeated execution, cyclic order, stationarity, or uniform context population follows from an attained support. The different tasks in [the 294-context study](../intrinsic/README.md) and [the weight obstruction](../necessity/README.md) still need the packet-to-comparison identification and a weight-selecting requirement.

**Access.** All snapshots refer to one retained word. Replacing it by a fresh word voids the joint decoder. Holding the observer fixed twice returns exactly the first three readings. Admission of an action and enough time to acquire its answer are distinct hypotheses.


## A direction test for every next turn

### 3. The minimum repair

For an arbitrary first probe $p\ne0$, the first snapshot reads $K(p,\cdot)$. Choose a basis beginning with $p$. In these coordinates the missing subspace $L$ consists of the eight forms $(0,q)$. Every nonzero one has kernel $\langle p,a\rangle$ where $a$ has last three coordinates $q$. This follows directly by multiplying the lower alternating three-by-three matrix by $q$.

Another snapshot at $a$ or $a+p$, together with the first, misses exactly that one difference. The common change of basis on listeners is invertible. Thus in row $s$ with attained replies $T_s$ the safe second directions are exactly

$$
A_s=\{1,\ldots,7\}\ \setminus\ \{t+t':t,t'\in T_s,\ t\ne t'\}.
$$

Use binary addition. [Repair.lean](Repair.lean) proves the abstract difference, cover and feedback criteria. A fixed choice requires nonempty intersection over all rows. A controller may merge a group of rows exactly when their safe sets intersect. The minimum number of choices is the smallest set meeting every $A_s$. If any is empty, no controller can succeed with one new pivot. Two distinct nonzero directions always suffice together because their missed one-dimensional subspaces intersect trivially.

This calculation permits all directions. With specified actors, first intersect with the enabled directions. In the examples below each required move is an actual common F18 turn. The answer supplement has an independent lower bound $\max_s|T_s|$, attained by indexing replies within each row when those replies are available.

## From a 23-point support to a comparison

Take **any** of the 3072 minimal supports at $U=1/2$. Subtract the shared point of $G,H$ so that $H$ is a linear flat and both contain zero. Let $J=H^\perp$ in the frequency space. Each of its three nonzero members has rank four.

Every rank-four character on a uniform graph has expectation $\pm1/2$. Indeed a change of basis takes the frequency to $K_{14}+K_{23}$. The graph remains a graph since every pairwise difference has rank four and cannot vanish on a nonzero pivot. For $Y$ the profile has one negative sign. Translating by $c+As$ flips an even number of signs, so the average of $(-1)^{z+w}$ is always $\pm1/2$.

Project $G$ to the four cosets of $H$. Fourier inversion gives the coset counts from eight and three signed fours by division by four. The zero coset contains exactly one graph point, so one sign is positive and two negative. The four counts are $1,5,1,1$ in some order with the five outside $H$. Let $\Phi$ be the unique positive frequency. It vanishes precisely on $H$ and the heavy coset.

Thus $G+H=V$. **Every nonzero difference occurs.** No affine reading of fewer than six bits can separate the support. On the full 64-point domain any equivalence stable under all six toggles and separating this support is equality. A merged pair could otherwise be translated to a merged pair on the support. These toggles are concatenations of the old words.

## All fifteen first probes give the same counts

For any pivot, $L\to V/H$ is onto. Otherwise a nonzero member of $J$ annihilates $L$, hence has only first-row coefficients, impossible at rank four. Consequently $L\cap H=\{0,D\}$. Each first record has a pair from $H$ and one point from $G$. In one row they overlap. The row sizes are two once and three seven times.

The missed difference $D$ gives eight collisions within $H$. For every other $\Delta\in L$, the number of collisions equals the number of graph points in $\Delta+H$. Each pairs with one distinct flat point. There is no double counting since the intersection of the two sets is a singleton. Each nonzero coset has two lifts. The seven numbers of unresolved pairs are therefore

$$
\boxed{1,\ 1,\ 1,\ 1,\ 5,\ 5,\ 8}.
$$

The best four satisfy $\Phi(\Delta)=1$. Each leaves one graph-only point and one flat-only point unresolved. For the latter claim the flat point cannot be the shared zero, since the only graph member in $L$ is zero. The exact residual response entropy for such a choice is

$$
\frac{1+\lambda}{16}\,h_2\left(\frac{2\lambda}{1+\lambda}\right).
$$

The two light nonzero cosets each supply one graph point. They must be in distinct rows by the graph property. Each point fails against both members of its flat pair in those two respective directions. Thus the four best choices fail on just two records, twice each.

## Why the best directions are exactly active turns

View $\Phi$ as a nonsingular alternating matrix on the dual probe space. Its inverse $\Omega$ is an alternating comparison on probes. In a basis starting with $p$, write the entries of $\Phi$ in complementary order $(u,b)$. The inverse has entries $(b,u)$ by direct multiplication since $u\cdot b=1$. Consequently

$$
\Omega(p,a)=b\cdot q=\Phi(0,q).
$$

An F18 turn by $a$ changes $p$ to $p+a$ precisely when the left side is one. Hence its four enabled directions are **exactly** the four best ones for every first probe. Conversely these observations determine the value on every pair and thus force the comparison uniquely. This is a reconstruction of an optimal comparison. The [turn forcing theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c2fb94a870434a130a2f95db99660206fea2a0cd/algorithm-20261223/ALGORITHM.md#L885) applies because this comparison separates.

Choose two enabled directions failing in different rows. A single linear bit of $R$ distinguishing those rows lets us avoid both failures. Zero bits fails for every fixed choice. Thus the exact snapshot cost is **two with feedback, three without**. [The direct audit](audit.py) checks this on all 46,080 support and pivot combinations.

The comparison can be implemented from the four dual probes. For each prescribed upper entry $ij$ equal to one, apply toggle $ij$ to probe $j$, adding $u_i$ to it. The additions are mutually silent and the dual columns on the old directions are unchanged. This realizes the required matrix without changing the responses.

## What the native repairs actually compute

[Threshold](Threshold.obl) uses $Y$ and the flat $y_1=x_1$, $w=x_1+x_2+z$, with $y_2$ free. Here $\Phi=(6,5)$ and $\Omega=(5,6)$. The initial joint `covers` fails on cases 0 and 1. After turning the probes by the second or fourth probe, `perp` fails on 12 and 13 or on 2 and 3 respectively. After XOR corrections determined by $R$, both branches give $y_2$, and give $w$ or $y_1$ respectively.

Select the first branch at $z=0$. The supplemental pair is

$$
y_2,\qquad w+z(w+y_1).
$$

One `change` is optimal in a two-bit encoding from the six bits since every affine encoding together with $R$ has at most five independent bits. For exactly three attained labels use

$$
F=w+x_1+x_2+z(w+y_1+x_2),\qquad B=y_2+F y_2 .
$$

$F$ indicates the graph-only point. It vanishes on the common row and is free on the other seven. The two bits never give 11. Joint `force` checks all eight rows and `derive` recovers each target. Only the selected branch is required for each expression. The fixtures show both so their failures are independently testable. A branch-independent reading can be taken from the selected branch by the verified XOR identities.

A triple requires three labels, even if the decoder is free. The next argument proves that reaching exactly three costs two products. This separates an information constraint from an encoding cost.

## Three labels, and what survives reuse

With only one product, a nonzero combination of the two output bits is affine in the original six bits, by cancelling the product. On each triple this combination must take both values and have the same majority bit, since the three occupied labels are fixed.

If the linear part kills $D$, it agrees on the flat pair. It must split the graph point from the pair in every triple. On $L/\langle D\rangle$ this requires value one on all three nonzero cosets, which is impossible. Otherwise the flat pair is split, so the affine reading is constant on seven graph points. Its linear part is nonzero. Rank-two characters are balanced and rank-four characters have expectation of magnitude one half. Neither can be constant on seven points. This proves the lower bound even allowing affine offsets.

[Reused](Reused.obl) tests a separate closed 16-expression bank. Start from the centre and independently apply any subset of the last four leaf turns. Their comparisons give bits $l,m,h,z$. Keep $z,m$ and $h+z(l+h)$. The three turns toggling $l,m,h$ preserve this record as an updateable state. There are eight states. Add the turn toggling $z$ and cases 0 and 1, previously merged, give different successors. Every merged pair is split now because the two branches exchange which bit is read. `reuse` fails and `compile` gives 16 states exactly.

This is a direct continuation experiment. Its bank has four independent bits. The earlier 64-state conclusion concerned a different domain with all six response toggles.

## A single feedback bit always suffices by 28

There is a constructive strengthening of the upper bound. For **every** signed profile there exists a realization on at most 28 words readable with the original pivot and just one additional pivot. This holds at any feasible visit count. Only one linear bit of the first record need be passed to the controller.

For the upper simplex the [safe sets](policy.log) on the whole 28-point union are $\{1,2,5,6\}$ at $z=0$ and $\{4\}$ at $z=1$. Use 1 and 4. For the lower simplex choose the alternative five graphs in the same log. They have the same profiles as before and union 28. Their safe sets are $\{2,3,6,7\}$ and $\{1,3,5,7\}$ respectively. Use 3 everywhere. Deleting responses only enlarges safe sets. The normalizations act by affine record changes and a fixed invertible map on within-row differences. They therefore preserve this acquisition guarantee.

A comparison enabling both required directions always exists. Specify a linear functional one on both distinct directions modulo the pivot. Complete the resulting nonzero first row to a nonsingular alternating matrix by pairing the pivot with one vector and pairing the remaining two in its perpendicular complement. Use the preceding old-word construction.

[Generic](Generic.obl) realizes $(10,9,6,5)/11$ on 176 visits. The 28 support bound is sharp for this profile. Both displayed fixed directions fail. Its switch succeeds. This establishes a universal **existence** result. Holding a particular support fixed changes the answer.


## The same weights can require different actions

Suppose the closed rule returns 27, so up to permutation the deviations are $(a,a,b,a+c)$ with $a,b,c>0$. Take the four supports with profiles $-e_2,e_2,e_3,\mathbf1$, weighted by $a,b,c,1-a-b-c$ respectively. The remaining weight is positive since $3a+b+c<1$.

[The two constructions](twins.py) change only the graph with profile $e_3$. They have the same membership counts in all sixteen cells of the four-set partition. For example seven responses belong only to the flat, three only to the third graph and two to the second and third graphs and the flat. [The full incidence list](split.log) proves equality of the entire mass multiset for **every** choice of these coefficients.

Yet the second pivot works in the first construction exactly when one chooses direction 6 on rows 2 and 3, and one of $1,3,5,7$ elsewhere. The other construction has an empty safe set in row 6. These statements depend only on positive support. So this obstruction holds throughout the 27 region. It survives arbitrary decoders and even access to all first-record bits.

For other label orders apply the same coordinate changes to both supports. The profile, the 35 tests, the population entropy, the spectrum of masses and all the conditional probabilities of $X$ agree. The arrangement of those masses into joint answers differs. That arrangement controls the next permissible acquisition.

## The decisive 80-visit experiment

Take $a=b=1/10$, $c=1/5$. The profile is $(4,4,3,3)/5$ and $U=1/2$. The signed gaps require ten visits per record at minimum. Both populations have the count multiset

$$
1^6,\quad 2^5,\quad 3^7,\quad 4^4,\quad 5^3,\quad 6^2.
$$

[Adaptive](Adaptive.obl) uses the second probe and the sum of the third and fourth. The two replies share $y_2+w$ and give $w$ or $y_1$. Both actors are enabled. Select the latter at $x_2(1+z)=1$, exactly rows 2 and 3. No affine bit works because the compulsory split is two versus six, whereas every nonconstant affine bit splits four versus four. This controller costs one `change`, optimally.

[Blocked](Blocked.obl) has replies $1,3,5,6,7$ behind row 6. Even an arbitrary second pivot has only four possible answers behind a row, so this is impossible. The same switch fails on cases 11 and 12. Two additional directions suffice. The count of reply labels rises from four to five. The [native controls](twinnative.log) also refute all seven fixed quotient readings.

[Fixed](Fixed.obl) has the same profile, radius and support size. It uses a 26-point vertex and a flat. Either of the displayed fixed turns works. Its weight multiset differs.

## Counting every smallest population in this example

For the specified labelled profile, the only qualifying list of small vertices at 27 has the form $\mathbf1,e_3,e_2,-e_2$, or exchanges the two smaller biases. Indeed the repeated deviations must be the two $1/10$ entries, leaving the two $1/5$ entries for the singleton and the augmented member of the triple. This fixes the coefficients. The remaining possibility is a 26-point vertex with profile $(1/2,1/2,0,0)$ and the all-plus flat, weighted $2/5,3/5$.

[The exhaustive check](split.py) tries all such lists. Every union has exactly those contained vertices, so there is no hidden continuous freedom. The 320 supports are distinct, each giving one law, all realizable with 80 visits.

$$
\begin{array}{l|r|r}
\text{second pivot}&\text{laws}&H(K)\ \text{in bits}\\\hline
\text{fixed works}&64&4.511889471458\\
\text{one nonlinear bit needed}&128&4.557769545549\\
\text{no choice works}&128&4.557769545549
\end{array}
$$

The last two classes have identical integer information products and mass multisets. The first class has counts $1^{10},2,3,4^{10},5^5$ and strictly lower entropy. This ordering concerns the laws on minimum supports. The optimization over all laws is a different question.

## From the record to every later distinction

### 4. The next irreducible reduction

For a particular support and a given menu of second probes, the full test is now local. Form the attained differences in each first-record fibre. Delete the moves missing one of those differences. A controller class is usable exactly when the remaining menus intersect. After a transition this test must be repeated on the updated fibres, including refusals. [The memory proof](../persistence/README.md) treats future equivalence under an admitted action set.

There are now three different quantifiers.

1. **Can a profile be realized with two snapshots?** Yes, with at most 28 responses and at most one linear feedback bit, when the stated probe lifts are available.
2. **Does every sparsest realization admit that repair?** No. At half radius squared even the entire weight spectrum and the signed profile together fail to decide it.
3. **Which law will be enacted?** The joint tests alone leave multiple populations. No implication here determines how often an available continuation is used.

A remaining entropy problem is to minimize $H(K)$ at each prescribed $U$ in the strict positive sector while varying the magnitudes, with or without a required acquisition menu. The [previous bounds](../flexibility/README.md) settle the half-radius infimum without that menu. The new size bound cannot be imposed on an entropy optimizer without proof, as the 48-visit separation illustrates.

[Replay and proof status](Replay.md) gives exact source pins, the eight native experiments, negative controls, finite checks and formal coverage. [The earlier reconstruction](../history/README.md) and [atlas](../atlas/Obelisk-atlas.pdf) retain the distinct historical geometries and evidence limits.
