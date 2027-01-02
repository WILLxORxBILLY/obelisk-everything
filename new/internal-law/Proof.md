# What does an expression need to continue?

**Review Codex Sessions · 2 January 2027 · following 48be152b**

## 1. The two tests hidden in one question

Suppose the expression has its present constitution and the core logic. Remove all external encounters. Can it compute its next distinction internally? Yes. Does the common algebra prescribe a unique computation? No. Can a part have a complete present of its own? Yes, and we can price it exactly for a nontrivial law.

TC-016 and TC-017 distinguish the sufficient state from its readings. Configuration and trace may leave information out. F12 places execution and selection in the formulation. F22 proves $Q_{ha}(t)=Q_h(at)$ by composition for an admitted letter $a$. The 32 words implement operations such as turn and braid with arguments. An argument can be computed inside the expression. None of this requires an outside actor or an independent time variable.

### Apply the December algorithm, section 2.2

**First pass.** Cases are closed deterministic completions $(X,F)$ of the same primitives. Retain the *entire* constitution $X$ and the common constraints. Query the next visible distinction. Sections 2 to 5 give a collision even under anonymity, reversibility and compulsory motion. One bit of law specification separates the two exhibited programs. If the installed program is included in the constitution, keep it fixed. There is then no such ambiguity.

**Second pass.** Fix one law $F$. Retain a proposed local state $R(X)$. F15 and F16 give the exact test for sufficiency on a closed domain,

$$
R(X)=R(Y)\ \Longrightarrow\ R(FX)=R(FY).
$$

Necessity follows by applying a local update. For sufficiency define $f(RX)=R(FX)$. This is well defined on the image and commutes with every repeat by induction. For a requested output $o$, equal entire forward output streams form the coarsest sufficient partition refining $o$. Dropping the first entry updates that partition. Sections 6 to 8 compute it without storing a transcript.

\newpage

# 2. How small can an internal move be?

Use a binary vector space with alternating bilinear comparison $B$. A grade is a value in this space. F7 supplies addition and F18 supplies the self-inverse comparison isometry
$$T_a x=x+B(a,x)a.$$

One grade $x$ generates only $0,x$ under these two operations. More strongly, an isometry-equivariant proposed partner $f(x)$ must be fixed by $T_x$, since $T_x x=x$. Thus $B(x,f(x))=0$. The previous inverse result gives every positive decomposition $(a,x+a)$ of $x$. The same symmetry swaps the ends of every such decomposition. Knowing the family gives no canonical ordered positive pair.

In general a natural choice on an orbit of structured states exists exactly when a legal choice at a representative is fixed by its stabilizer. Necessity follows by applying a symmetry fixing that state. Conversely transport the choice by any isomorphism to the input. Two transports differ at the source by a stabilizer element, so agree. This is a symmetry test. Native expressibility still needs a construction.

## Two internal ends already suffice

Take ordered $(p,q)$ with $B(p,q)=1$ and put $s=p+q$. F19 gives
$$
(p,q)\ \longmapsto\ (s,p)\ \longmapsto\ (q,s)\ \longmapsto\ (p,q).
$$
Both one crossing and two crossings preserve $T_p T_q$ as an operator. Both are closed reversible changes and produce different sums, $q$ and $p$. The three reversed pairs give the inverse operator, distinct since the product cycles the three nonzero grades. This exhausts ordered positive pairs in the plane. Rank two and two supplied grades are minimal for a positive internal comparison. Installing a single forward crossing fixes its answer.

The order matters. The two ends are available operands of the expression. Pair.obl checks the line and the ordered profile calculations separately. It never extracts hidden ends from a fused grade. Two.obl checks the simpler two one-target updates. Neither example alone proves visible ambiguity after removing names.

\newpage

# 3. Classifying anonymous closed rules

Take $n$ independent current grades $X=(x_i)$ and the table $M_{ij}=B(x_i,x_j)$. A shape is a table up to simultaneous permutation. Choose a finite domain of shapes with independent realizations in a fixed separated bank, including every such realization. A legal rule here meets four additional conditions.

* It chooses one positive $i\to j$ from the current table alone, with the choice transported by every permutation of parts.
* Its **net** effect is $x_j\gets x_j+x_i$ with all other grades retained.
* It always changes shape inside the domain.
* The update is bijective on the full domain of grade lists.

In particular there is no supplied order, name, chosen probe or history. The single hit describes the result. Computing it can cost many operations. Independence makes the ordered hit identifiable from the before and after lists. Every constant-free addition and turn program has form $XC(M)$ by bilinearity. Thus a program having this net effect already uses only $M$ to determine the hit. Section 5 gives the converse.

## The cycle cover criterion

For each representative $M$, keep one arc per positive ordered hit fixed by every automorphism of $M$. Form $N$ by adding row $i$ to row $j$ and column $i$ to column $j$. Keep the arc only if the new shape is different, in the domain and
$$|\operatorname{Aut}(M)|=|\operatorname{Aut}(N)|.$$

**The rules are exactly the directed cycle covers of this multigraph.** A bijective update gives a surjection on shapes, hence a permutation. The chosen mark must be fixed at its source. Every source symmetry survives the update. The resulting stabilizer inclusions around a shape cycle force equal orders throughout. Conversely equality makes the stabilizers identical in the actual labelling. The same directed hit at the destination is therefore well defined and undoes the step. A cover gives unique predecessor shapes and unique inverse operations on lists. Transport gives a lawful rule everywhere.

\newpage

# 4. Where ambiguity first becomes visible

Each retained arc has a reverse. Hence any cycle of length at least three admits its opposite direction. A unique visible law can consist only of swaps. In general split each shape into an outgoing and an incoming copy. Perfect matchings give precisely the covers, and an exit is possible exactly when deleting its endpoints leaves a perfect matching. A forced exit must be possible and exclude every competing destination. Count marked policies by the permanent of arc multiplicities, visible policies by the permanent of their support.

### Exhaustion through six parts

The entries count shapes by number of distinct reversible visible destinations before restricting the domain. Every individual arc can at least live on its two-shape domain.

| Parts | Shapes | Zero | One | Two | Three | Four |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 2 | 2 | 0 | 0 | 0 | 0 |
| 3 | 4 | 4 | 0 | 0 | 0 | 0 |
| 4 | 11 | 11 | 0 | 0 | 0 | 0 |
| 5 | 34 | 32 | 2 | 0 | 0 | 0 |
| 6 | 156 | 123 | 16 | 10 | 4 | 3 |

Enumerate every upper triangle and every permutation. A second implementation checks every labelled table through five directly by edge sets. All tables are realizable in sufficiently large banks using $e_i+\sum_{j<i}M_{ij}f_j$ in a hyperbolic basis. This gives a lower bound also in smaller banks with fewer admissible shapes.

At five take edges $01,03,04,12$. The only exit $0\to1$ adds $13,14$ and reverses uniquely. At six let $A$ have $02,04,05,12,13$. Let $D$ be the result of $2\to0$ and $C$ of $0\to2$. They have five, six and seven edges respectively. Each shape has two symmetries. Between each pair there is one hit each way, except $A,D$ with two each way. Exactly two visible cycles and four marked laws result. The minima concern this contract only.

\newpage

# 5. An update made only of native terms

Write $P(a,b)=T_a b+b=B(a,b)a$. The prior three-turn gate gives
$$u=P(a,b),\quad v=P(b+z,u),\quad G(a,b,z)=P(z+v,u)+v.$$
Indeed $B(v,u)=B(b+z,u)$, hence $B(z+v,u)=B(a,b)$. When this is zero, $u=v=0$. Thus $G=B(a,b)z$. Addition and repeated gates implement any Boolean polynomial mask, including every finite table rule of section 3. A mask can also restrict the update to its domain and leave other tables alone.

### A short compiler for the two cycles

Let $d_i$ be degree. Compute $p_i=d_i\bmod 2$, $q_i=\binom{d_i}2\bmod 2$ as multiples of $x_i$. Sum $P(x_i,x_j)$ over neighbors' candidate slots and $P(P(x_i,x_j),x_k)$ over unordered pairs of other slots. Get $p_iq_i x_i$ from $P(q_i x_i,\sum x_j)$. On degrees 1 to 4 the masks for 2, 3 and 4 are $q+pq,pq,1+p+q+pq$. Write $W_{di}$ for these masked grades and $S_d$ for their sums.

Compute $L=B(S_3,S_2)$ and $R=B(S_3,S_4)$ through gates. On $A,D,C$ they are $10,11,01$. For degree pairs $(2,3),(4,2),(3,4)$ form increments $U,V,W$ at slot $j$ by summing $P(W_{di},W_{ej})$ over $i\ne j$ for each pair $(d,e)$. Add to slot $j$
$$U+V+W+R(U+V)+L(V+W).$$
This selects $U,V,W$ respectively. Inspection of the three tables gives exactly one directed hit. Reversing each degree pair gives the inverse program. No case selection is made by the host at runtime.

The forward sequence on $A$ starts $20,02,20$ in source-target notation. The reverse starts $02,20,02$. Either swaps the two grades after three steps. By equivariance six steps restore every grade. Their first destinations differ even after arbitrary renaming.

\newpage

# 6. What a part necessarily remembers

Fix either program. Follow one specified part, reading its raw grade in a fixed comparison bank. It is either unchanged forever or one of the alternating pair. These facts follow on every relabelling from section 5. Write $x$ for its current grade and $y$ for its partner when active. Put $z=x+y$. All possible local streams repeat one of the rows below.

| Current role | Grade sequence over one return | Present code |
|:---|:---|:---|
| Inactive | $x,\ x,\ x,\ x,\ x,\ x$ | $(x,0,0)$ |
| Receiving next | $x,\ z,\ z,\ y,\ y,\ x$ | $(x,y,0)$ |
| Acting next | $x,\ x,\ z,\ z,\ y,\ y$ | $(x,0,y)$ |

The first three outputs distinguish all rows and recover $y$ by adding $x$ to the first differing value. Two outputs fail on the first and third rows. This proves exact minimality of the classes under arbitrary future repetition. The three outputs are a proof of distinguishability. Initializing the code requires no future observation.

### Internal construction

For part $j$ take $x=X_j$, $u=X_j+(FX)_j$, $v=X_j+(F^{-1}X)_j$. Both terms are functions evaluated on **today's** $X$. Opposite directions interchange the two roles at each cut. The inverse circuit therefore supplies the partner precisely when the forward rule makes this part the actor. There is no read of an earlier state.

The code evolves by itself according to
$$\boxed{(x,u,v)\ \longmapsto\ (x+u,\ P(x+v,x),\ u).}$$
If $v=0$, the middle grade vanishes. If $v=y$ it equals $x+y$. These three cases give precisely the next row and values, hence the local projection commutes with the full update. One turn, three additions and three resident grades suffice. All six such projections together retain the complete list via their first coordinates. Four parts stay still forever. Internal dependence does not require universal change.

\newpage

# 7. Exact information versus native storage

Take all independent realizations of the three shapes in a separated bank of rank $r\ge8$, $N=2^r$. The rank-eight preparation in section 8 supplies one. Every ordered positive pair occurs in each active role by transport. Indeed a positive pair spans a hyperbolic plane. Split off its orthogonal complement and extend to a symplectic basis. Matching such bases gives the required comparison isometry. The same argument transports any nonzero grade by choosing a partner first.

For each current nonzero $x$ there is one constant stream and $N/2$ possible partners for each of two roles. The predictive quotient therefore has
$$
(N-1)(1+2\cdot N/2)=N^2-1
$$
states. It takes exactly $2r$ unrestricted bits, or $r+1$ extra fixed-width bits with the raw $x$ already held. Enumerate admissible rows to attain both bounds. Such indexing may use a fixed coordinate convention. No cost-free native encoding follows from counting.

### Two grades cannot do the job naturally

Require an encoder into ordinary grades, equivariant under all comparison isometries, with the code alone sufficient to recover the raw stream. Even redundant encodings fail with two grades. Fix one full configuration for each active role of the observed slot. Each orbit of full configurations gives a single orbit of codes, containing at least $H=(N-1)N/2$ distinct codes. The roles need disjoint code orbits because their first two outputs distinguish them.

Ordered grade pairs have one zero orbit, three dependent nonzero orbits of size $N-1$, one independent orthogonal orbit of size $(N-1)(N/2-2)$ and one positive orbit of size $H$. For the orthogonal case choose dual partners by nondegeneracy and add a first original vector to a dual if needed to make the duals mutually orthogonal. Extend the resulting two planes as before. Only one orbit is large enough. This proves impossibility even for encoders that use more of the present than the minimal quotient. Section 6 attains three. Two grades and a separate role bit also work, reserving a zero partner for inactivity.

\newpage

# 8. What eliminates the last turn?

Keep a fixed array of grades. Require the first grade to give the raw output and the same addition-only linear update on each application. Initialization can be nonlinear. The minimum width is **five**.

Any $k$-grade update gives a common scalar recurrence of degree at most $k$ by linear dependence of the first $k+1$ output rows of its powers. For the receiving row of section 6 the coefficient of $y$ repeats $0,1,1,1,1,0$. A recurrence of order at most three cannot leave four consecutive ones, since the same three ones precede both one and zero. The active rows satisfy $s_{i+4}=s_i+s_{i+2}$. No other monic recurrence of degree four can fit them, as subtraction would lower the degree. That recurrence fails on a nonzero constant.

All three rows satisfy $s_{i+5}=s_i+s_{i+1}+s_{i+2}+s_{i+3}+s_{i+4}$ by zero sum over the six entries. Compute the first five forecasts from the present code, shift and add. Thus the width-three construction uses the fewest turns at that width under this output contract. Five grades eliminate all recurring turns. No stored samples of the past are required.

### What the experiment paid

The eight-grade comparison has binary row masks $(22,41,73,134,97,146,148,104)$. Begin with the unit basis E or U with its first four masks replaced by $(14,13,11,7)$. In E apply $01,12,41$ then take slots $(4,3,1,7,2,0)$. In U apply $01,02,15,34$ then take $(3,5,1,7,4,2)$. Both yield shape $A$ with six independent grades and comparison rank four.

Each global circuit costs 222 turns and 494 additions with reusable wires. Computing all local triples from scratch costs two circuits and twelve additions. Native diagnostics use eight basis comparisons per grade. Replay separates preparation, initialization and verification. These are term counts. No inferred occurrence, compulsory physical selector, hidden access, general spacetime or universal memory size follows. The limits concern the stated formulations.

\newpage

# 9. Can a distinction spread?

Take any collection of complete local states $R_i$ with fixed closed laws $R_i F=f_i R_i$. Allow arbitrary correlations and shared constituents. For any two admissible worlds let $D(X,Y)$ contain the parts with unequal local states. Then
$$D(FX,FY)\subseteq D(X,Y).$$

Equal inputs to the same function stay equal. If $F$ is a finite permutation, apply the inclusion around a return to obtain equality. Taking $Y=FX$ shows that the set of parts whose **complete states** change on successive applications is then constant. Their visible readings can still alternate between change and silence. This is stronger than a Markov law on the whole alone. It requires a closed update for each part.

### What universal availability would cost

Every distinguishable joint difference is available to every part exactly when all local equality partitions coincide with their common refinement. Indeed a single equal local pair with different joint records refutes it. Conversely each joint record can then be recovered locally. This is about possible distinctions, without a probability law or an assumption that a reader runs.

In the example each local code occurs at every shape by relabelling and basis transport. Even infinite local grade observation cannot identify shape. Exactly three additional alternatives suffice. Carry the two bits $(L,R)$ of section 5, updated by $(L+R,L)$ forward or $(R,L+R)$ in reverse. At a stationary part of grade $x$ the two marks $Lx,Rx$ obey the same addition law after two gates at initialization. No incoming signal is needed.

For the entire labelled grade list there are $3\cdot360$ tables. Each has
$$255\cdot128\cdot63\cdot32\cdot15\cdot6$$
realizations. Choose two successive hyperbolic pairs, then two independent mutually orthogonal radical images in their four-dimensional complement. Total storage is 43 unrestricted bits for 6,395,977,728,000 possibilities. By symmetry a fixed slot is inactive in four sixths of these and in each active role in one sixth. Divide by 255 or 32,640 respectively. The largest fibre over its current code has 16,721,510,400 members. Thus **34 supplementary bits** are necessary and sufficient in the worst case by indexing that fibre. These are representational bounds on a specified domain.
