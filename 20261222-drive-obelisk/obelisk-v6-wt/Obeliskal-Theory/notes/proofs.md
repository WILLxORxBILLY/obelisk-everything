# Mathematical appendix · What a distinction can retain

**The Obeliskal Theory of Otherness**  
Research synthesis of the December 11–12 work, with earlier v6 mathematics where it enters the argument.

What can one distinction make possible? A pair of objects can generate four questions. Two incompatible tests can force a quantum memory even when every individual answer is a classical bit. Removing one indispensable object can make a whole pair of questions disappear, although a physical observer may still be obliged to keep a sign. The calculations below specify exactly when each of those sentences holds.

A source label `M` means `/Users/will/Developer/obelisk-v6` at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`. Label `W` means `/Users/will/Developer/obelisk-v6-wt`. File and line references point to the sources of the claims. “Main” means a result recorded in `M/WALL.md`. “Study” points to the separate research files, which mix local Lean proofs, mathematical arguments and finite checks. “Deduction here” marks a derivation written for this synthesis. The new proofs for sections 3, 4 and 10 have a fresh standalone Lean replay. A declaration in the source index alone carries no verification claim. The words *proved* and *forced* below always refer to the stated mathematical hypotheses.

## 1. A criterion that works across subjects

Take a space $\Omega$ of possible realizations. A question $b$ on it is binary. A change is a pair $(x,y)$ of realizations. Write

$$
b\perp(x,y)\quad\Longleftrightarrow\quad b(x)=b(y).
$$

Equivalently the signed contrast between the two answers vanishes. A family $S$ of questions leaves precisely the pairs $S^\perp$ unresolved. Write $r_S(x)$ for the tuple of answers at $x$. For an arbitrary target $f$, define $\Delta_f$ to be all pairs on which $f$ differs.

**Recovery theorem.** A function $d$ on the realized records satisfies $f=d\circ r_S$ exactly when $S^\perp\cap\Delta_f=\varnothing$. For binary $f$ this is $f\in S^{\perp\perp}$.

**Proof.** A decoder takes equal records to equal answers. Conversely for each realized record take any realization giving that record and return its target. The disjointness condition makes the value independent of the choice. This is a criterion for existence. A bound on the time, precision or memory required by $d$ would need another argument. A single pair in the intersection refutes any purported decoder of this target from this record. Changing the allowed realizations or the target changes the theorem's application.

**A finite logical calculus.** Suppose we can use XOR, constants, and a comparison of a mark to its conditionally reversed copy. On marks $0,+1,-1$,

$$
[x\ne(-1)^y x]=x\wedge y,\qquad x,y\in\{0,1\}.
$$

With a reversible action fixing the mark for zero and moving the mark for one, all three marks must be distinct. XOR and constants alone have even truth-table parity on two inputs. AND has odd parity. Thus the comparison with a controlled reversal does genuine work. For finite $S$, any question in $S^{\perp\perp}$ is constant on each occupied leaf of a decision tree over $S$. Assign arbitrary bits to the other leaves. Compile a branch with question $q$ and children $n,y$ as $n\oplus(q\wedge(y\oplus n))$. This proves equivalence to finite definability. For infinitely many coordinate probes, every finite tree misses a spike beyond its last tested coordinate, although the whole record determines whether a spike exists.

**Two changes of quantifier.** A hidden pair permits either answer. If independent repetitions are admitted as fresh realizations, the map from finite trial assignments to the corresponding answer assignments has the extension property. One can meet countably many prescribed dense requirements successively and disagree with each member of a prescribed countable list at a fresh coordinate. Independence is an assumption about repeated trials. The finite obstruction requires no forcing construction.

For a countable family $S$ and sequence of pairs $(x_n,y_n)$, instead write $q\perp_\infty (x_n,y_n)$ if $q(x_n)=q(y_n)$ eventually, with a threshold allowed to depend on $q$. Its double complement is exactly the finite-formula closure. A formula uses finitely many thresholds. In the other direction, if no formula works, take at stage $n$ a pair agreeing on the first $n$ questions but disagreeing on the target. For polynomial-time predicates the ordinary complement is diagonal, since equality to each fixed input is cheap. The eventual complement yields $\mathrm P=\mathrm{NP}$ iff $\mathrm P^{\perp_\infty}=\mathrm{NP}^{\perp_\infty}$. Producing an escaping sequence against every efficient predicate remains the hard direction. This reformulation settles neither alternative.

*Study sources* · `W/forcing/Cohen.lean:159–190`, `W/minimum-recovery/perp/README.md:5–29`, `calculus/README.md:5–44` and `asymptotic/README.md:5–31` under the same `minimum-recovery` directory. The complexity application is a written deduction in the source.

## 2. Three different questions about a third

**A third question.** Choose a symmetric zero-diagonal relation $D$ on a finite original set $S$ and make every $x$ an open question $p_x(t)=D(x,t)$. Permit pointwise disagreement of questions on the same probe. Identify all questions that give the same answers. If $D(a,b)=1$, the four questions $0,p_a,p_b,p_a+p_b$ restrict to $00,01,10,11$ at $a,b$. The third nonzero question is forced by these operations. Ordinary inequality on just $a,b$ realizes only the two original rows $01,10$. For ordinary inequality on a larger carrier, $p_a+p_b$ is one exactly at $a,b$ and $p_c$ is one everywhere except at $c$. They coincide for a third original $c$ exactly on a three-element carrier.

**A third kind of report.** Suppose admissible binary markings of required distinctions are closed under XOR. A cover uses $d$ markings such that no site has zero word, and $d$ is minimum. Every nonzero $d$-bit word must occur. If $v\ne0$ were absent, choose $j$ with $v_j=1$, form $u_i+v_i u_j$ for $i\ne j$ and discard $j$. The resulting map has kernel $\{0,v\}$, so the shorter report would still cover every site. Repeating this argument at larger widths proves that $2^d-1$ is the minimum number of distinct nonzero reports over all finite covers. At the first jump from $d=1$ to $d=2$ that number goes from one to three. No premise obliges a system to make that jump.

**A third value in an actual join.** When markings are endpoint cuts of an inequality graph $G$, feasibility is $2^k\ge\chi(G)$. To avoid three distinct values at every selected $x,y,z$ with $xy,yz$ edges, the endpoints $x,z$ must agree in every such join. Identify these pairs to obtain $Q$, preserving loops. The exact interval forcing a witness somewhere is

$$
\lceil\log_2\chi(G)\rceil\le k<\lceil\log_2\chi(Q)\rceil,
$$

where a loop in $Q$ gives the upper endpoint $+\infty$. Only a *consistent* assignment across joins makes this test meaningful. Knowing all three separate tables of pair frequencies need not tell us which triples occurred together.

For example, let $N$ be a common number of rows and $d_{AB},d_{BC},d_{AC}$ the three counts of disagreement. Put $T=\sum d$ and $M=\max d$. The number $z$ of all-distinct rows can take precisely the integer values

$$
\max(0,T-2N)\le z\le T-2M,\qquad z\equiv T\pmod 2 .
$$

There are $(2N+z-T)/2$ constant rows and $(T-2d_{BC}-z)/2$ rows with $A$ alone different, with the other two counts obtained by cyclic permutation. These nonnegative integer counts also construct every feasible list when three labels are available. The claim uses the three totals alone.

*Study sources* · `W/minimum-recovery/recursive-otherness/README.md:5–46,82–120`, `identity/README.md:5–38`, `critical-cover/README.md:7–64`, `realization/README.md:32–80`. In the private-edge encoding of `W/inevitability/critical.md` vertex names must also be nonzero. Its logarithm involves $\chi(G)+1$.

## 3. Why one charge cell keeps reappearing

Let $M$ be the binary matrix of $D$. The completed questions form $W_D=\operatorname{row}_{\mathbb F_2} M$ with

$$
B(xM,yM)=xMy^{\mathsf T}.
$$

Adding a null relation on either side changes nothing, by symmetry. A zero diagonal in characteristic two gives $B(v,v)=0$. Pairing to zero against every generating probe means a zero row, so $B$ is nondegenerate. Whenever $B(a,b)=1$,

$$
P(v)=v+B(v,b)a+B(v,a)b
$$

is silent on both $a,b$. Consequently their plane splits off orthogonally. Iterating gives dimension $2m$, exactly $4^m$ profiles, and $m$ independent copies of

$$
\chi((a,b),(c,d))=ad+bc\pmod 2 .
$$

The three nonzero members of each plane all detect one another. For higher rank, distinct nonzero profiles can be orthogonal. Keeping the inherited pairing makes the next completion stable. Redefining every distinct profile to be other replaces the matrix by $I+{\bf 1}{\bf 1}^{\mathsf T}$. In even size its square is $I$ over the binary field, producing the tower $2,4,16,65536,\ldots$ by a different iteration.

**A second construction.** Allow every unordered pair of distinct ports and at least two disjoint pairs. Relative to one fixed reference the possibilities are identical $I$, overlapping $O$, disjoint $D$. Record the tests that change, $\Delta(r,s)=\{r\}\triangle\{s\}$. The endpoint requirement

$$
m(\Delta(r,s),\Delta(s,t))=\Delta(r,t)
$$

forces $m$ to be symmetric difference. Every two nonempty changes share a middle label, and repetition handles the empty change. Thus the requirement tests all sixteen products. The four changes are even-parity words in the order $I,O,D$. Keeping only the $D,I$ bits gives $00,01,10,11$ with labels *neither, isn't, is, both*. Intersection parity is $bd+(a+b)(c+d)+ac=ad+bc$. This obtains the same charge plane by another construction.

**A third construction.** On four Boolean rules of one bit, a report $R(a,b)$ sufficient to determine $a\ne c$ from $R(a,b),R(b,c)$ for every triple must distinguish all four $R(b,c)$ at each fixed $b$. Otherwise attach the same $R(c,b)$ to two collided values. Equality and the three partitions into two complementary pairs attain the lower bound. If equality of reports survives every renaming of the four rules, this partition is forced as the coarsest sufficient report. A pair of inputs tied across different partition reports would contain a singleton label and an unused label among the four argument positions. Swapping these labels preserves one input and changes exactly one argument of the other, contradicting injectivity. Dropping renaming symmetry permits directed differences modulo four. On the original points the endpoint law for a single nontrivial binary comparison works exactly for cuts $D(x,y)=h(x)+h(y)$, since repetitions force all four entries of the joining function to be XOR.

**Lifting the sign.** Choose $L(01)=i\sigma_x$, $L(10)=i\sigma_z$, $L(11)=i\sigma_y$, $L(00)=I$. Multiplication of the four representatives gives

$$
L(u)L(v)=(-1)^{ac+bd+ad}L(u+v)=(-1)^{\chi(u,v)}L(v)L(u),
\qquad u=(a,b),\ v=(c,d).
$$

The symmetric commutator sign determines the alternating form. A refinement $q$ satisfies $q(u+v)=q(u)+q(v)+\chi(u,v)$. Two independent choices of bit give four refinements. Requiring equality on the three active charges forces their common square bit to be one, selecting the quaternion lift. A relabeling of the original ports leaves the three overlap types individually fixed. Symmetry among the active *changes* adds a requirement.

*Study and main sources* · `W/minimum-recovery/recursive-otherness/README.md:33–61,106–127`, `W/forcing/second/Changes.lean:43–139`, `ChargeBridge.lean:29–50`, `Pauli.lean:36–64`, `W/minimum-recovery/composition/README.md:7–77` and `M/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean:800–815`. The four names occur in several different constructions. A charge named *neither* is the additive zero of this plane. A port named *neither* below is an actual fourth port. A signed record with that name later has one nonzero coordinate.

## 4. A deletion theorem and the memory it costs

Suppose $S$ generates a finite nondegenerate alternating space $(W,B)$ over the binary field. After removing any number of names, let $H$ be the span of the remaining set $R$. What is constructible, what is mutually detectable and what must physically be retained are different questions. They have exact answers under the following assumptions.

**The internally distinguishable quotient.** Two surviving expressions $x,y\in H$ agree on all surviving probes exactly when $x-y$ pairs to zero against $H$. Consequently the new completion is

$$
H/\operatorname{rad}(H),\qquad \operatorname{rad}(H)=H\cap H^\perp .
$$

The orthogonal complement here uses $B$. The conclusion follows from the general recovery criterion of section 1 applied to these particular linear questions.

**One indispensable deletion.** Take $S=R\cup\{x\}$ with $x\notin H$. Then $H$ is a hyperplane. Its perpendicular is a line $\{0,u\}$. As $B(u,u)=0$, $u$ lies in $(H^\perp)^\perp=H$. Separation gives $B(x,u)=1$. The remaining names can therefore *construct the very distinction that they can no longer detect*. The answers of $x$ on $R$ admit exactly the two candidates $x,x+u$ in the old completion. The transvection $v\mapsto v+B(v,u)u$ fixes $H$ pointwise and exchanges the candidates. Since the cross terms cancel, it preserves every comparison.

Writing $L=\langle x,u\rangle^\perp$ gives $W=\langle x,u\rangle\oplus L$, $H=\langle u\rangle\oplus L$, and the internal quotient is isomorphic to $L$. The three sizes are $|W|$, $|W|/2$, $|W|/4$. If $x$ was already in the span of the others, all three spaces coincide.

**Worked example.** With ordinary inequality on $A,B,C,D$ the rows are $0111,1011,1101,1110$. They span all sixteen words. The sum $A+B+C=0001$ pairs positively with $D$ alone among the originals. Removing $D$ retains eight constructible old words and four internal classes. In a clique of odd size the sum of the surviving rows equals the deleted row, as the survivor count is even at the missing coordinate and odd at every other coordinate. In even size that same sum detects the missing coordinate alone.

**Block deletion law.** This deduction joins the individual deletion result to the independent memory argument. Let

$$
2m=\dim W,\quad d=\operatorname{codim}H,\quad
t=\dim(H\cap H^\perp),\quad 2q=\dim(H/\operatorname{rad}(H)).
$$

The quotient has even dimension because its alternating form separates all classes. Equivalently choose a complement of the radical in $H$. A vector in that complement silent on it is silent on all of $H$, hence is zero. Split the complement into pairs as in the preceding section. Then

$$
2q=2m-d-t,\qquad 0\le t\le d,\qquad
d=t+2k,\qquad m=q+t+k
$$

for a nonnegative integer $k$. Indeed $\dim H^\perp=d$ and its intersection with $H$ is a subspace of it. Thus $k=0$ exactly when $H^\perp\subseteq H$. The two different costs are

$$
\boxed{\quad m-q=\frac{d+t}{2}=k+t,\qquad m-(q+t)=\frac{d-t}{2}=k .\quad}
$$

**When the second cost is a memory saving.** Add a particular operator interpretation. Realize the full $2m$ space by Pauli labels on $m$ unrestricted qubits. Keep every operator labeled by $H$, including central signs. A basis of $q$ mutually commuting *pairs* with anticommutation within each pair, together with $t$ central signs, gives $2^t$ sectors each carrying $M_{2^q}(\mathbb C)$. All choices of the central signs occur. Expanding their simultaneous spectral projector leaves only the identity with nonzero trace, since independent labels have no nonempty product equal to a scalar. Within each sector the commuting $Z$ signs are flipped independently by the corresponding $X$ operations. Their joint projections and flips generate all matrix units on the $2^q$ visible coordinates. Multiplicities are irrelevant to the abstract algebra.

A faithful action of that product of matrix algebras requires at least $2^t2^q$ dimensions. Its diagonal matrix units are nonzero, pairwise annihilating idempotents. Select a nonzero image vector for each. Applying one idempotent to a proposed linear dependence shows that its coefficient vanishes. The block diagonal action attains the bound. Thus $k$ is exactly the saving in log-base-two faithful dimension, while $k+t$ is the number of comparison planes lost internally. In a single indispensable deletion $d=t=1$ and $k=0$. Losing a quantum pair while retaining one central sign costs one comparison plane yet leaves the least faithful carrier dimension unchanged. If the surviving instructions themselves identify equal internal profiles, the central signs have been deliberately discarded. Both descriptions can hold for a single deletion because they ask for different future tests.

*Sources and proof boundary* · The individual argument is `W/minimum-recovery/reciprocity/Dual.lean:27–89`, `Split.lean:81–115`, `RepoBridge.lean:12–24` and `Clique.lean:36`. The operator context is `research/causal-boundary-rigidity/README.md:16–24` at `f474a64` in the boundary-carriers worktree. The general block formula and its combination with faithful dimension are deductions for this synthesis. The accompanying `BlockDeletion.lean` proves the rank calculation for any field, identifies the quotient by equal answers and connects a lost binary pair to the actual v6 charge operations. The new `Carrier.lean:43–84` proves the faithful lower bound and its attainment for the explicit sector algebra. The joint result is `Otherness.accounting` in `Link.lean:15`. The fresh `Profiles.lean:23–120` derives the separating alternating space from any finite symmetric zero-diagonal Boolean table under XOR closure. It proves that every positive entry embeds an actual v6 charge plane and specializes the deletion law to surviving names. All 40 theorem reports in the five-file replay use only standard Lean axioms. The identification of a particular physical system with the operator model is an additional premise.

## 5. From a common anchor to an infinite generated line

The following is the proposed **single-port sentence** from the reduction session. It has a single primitive ternary table. Use $S_{aa}x=x$ as the equal-anchor convention. For $a\ne b,a\ne c$ choose $F=S_{ab}$ or $S_{ba}$ and independently $G=S_{ac}$ or $S_{ca}$. Let $p,q$ independently be $b$ or a value $S_{t,Ft}(Gb)\ne a$ with $t\notin\{a,b\}$. For $p\ne b$ abbreviate

$$
N_p=S_{a,S_{bp}a},\qquad L_p=S_{ab}N_p,\qquad R_p=N_p S_{ab}.
$$

Use $L_b=R_b=\mathrm{id}$. Composition is right to left. Impose for all choices and all $x,y,z$

$$
\boxed{F S_{xy}G L_p(z)=S_{Fx,Fy}R_q(z)
       \quad\Longleftrightarrow\quad b=c\ \lor\ z=a .}
$$

The sample restrictions are part of the law. Taking $x=y$ and $p=q=b$ gives $FGz=z$ exactly when $b=c$ or $z=a$. Equal second anchors force involution and independence of orientation. If $b\ne c$, both $FG$ and $GF$ have the unique fixed point $a$, so conjugating by $F$ proves $Fa=a$. Swapping anchors gives $Fb=b$. A third fixed point $z$ would contradict the same test using $S_{az}$. These steps use an actual triple of distinct ports.

Restoring $x,y$ with $b=c$ gives transport $F S_{xy} F=S_{Fx,Fy}$. Whenever $F$ trades $e,d$, transport makes $S_{ed}$ commute with $F$. It preserves the fixed pair of $F$, fixes neither member and must trade them. This gives reciprocity. There is a decisive counterexample to inferring transport from reversibility alone. On six ports take $F=(cd)(ef)$ fixing $a,b$ and $G=(ae)(bf)$ fixing $c,d$. Both preserve inequality. The map fixing $c,d$ does not trade $a,b$.

**The exclusion in the full sentence.** For a distinct triple $a,b,e$ take $c=S_{be}a$. Reciprocity gives $Gb=e$. The two tested samples satisfy $L_p b=Fp$ and $R_q b=q$. Substitution of $x=y,z=b$ forces $FGFp\ne q$. The progression lemmas in `W/forcing/axiom/Prime.lean` and `Free.lean` reduce a hypothetical first return to an odd prime cycle where the allowed indices contain all squares and the forbidden map is $u\mapsto-1-u$. Each of the sets of squares and of transformed squares has $(p+1)/2$ elements in the prime field. They must meet, a contradiction. Thus the full sentence and a distinct triple force an infinite carrier. A singleton and the identity table on a pair witness the need for the triple. The earlier four-name exchange where the two unanchored names always transpose passes transport and reciprocity but fails this stronger exclusion.

**A model and a limit.** In a projective frame sending two distinct anchors to $\infty,0$, negate the probe. Scaling and scaled inversion commute with negation, making the definition independent of this frame. Finite distinct anchors give

$$
S_{ab}x=\frac{(a+b)x-2ab}{2x-a-b},\qquad S_{\infty,a}x=2a-x
$$

with poles taken projectively. Normalizing $a,b,c$ to $\infty,0,t$ reduces the nontrivial finite test to $z-p-2t=z+q$. At $t\ne0$ the samples are zero or squares divided by $2t$. Multiplication by $2t$ would make $(2t)^2$ plus two squares vanish. This is impossible over an ordered field. At $t=0$ only zero is sampled, and infinity always satisfies the test. This proves the rational and real examples. The argument identifying the closure of one triple with the rational projective line uses formal arithmetic lemmas and a written extension to signed coordinates. No choice of a real completion or global charge labeling follows.

On the rational line the moves $-x,2-x,x/(2x-1)$ act on the three regions $x<0,x>1,0<x<1$. Each sends the other two regions into its own. For a reduced history, two of the three probes $-1,2,1/2$ finish in the region of the final move, allowing that move to be undone. Two exact probes already suffice. The integral representative columns $(-1,1),(2,1)$ remain congruent modulo three and have determinant of absolute value three under every word. An element fixing both directions must scale each primitive column by a sign. Their congruence forces the same sign, so the sum's direction is fixed as well. The three probes have the same four-name readout. Their exact responses carry information that the name forgets.

*Study sources* · `W/forcing/axiom/Axiom.lean:14–23,46–78`, `axiom/README.md:32–78`, `universal/README.md:22–65,78–159` and `consequences/README.md:7–30`. The six-port counterexample appears in session `01a267b6-5db1-7e20-b07c-ece0ee34678b` at line 9082.

## 6. Squaring, control and the limit on self-execution

For a distinct frame $i,o,e$ put $d=S_{io}e$ and $J=S_{io}S_{ed}$. The partner theorem gives $J^2=1$, $Jx\ne x$ everywhere. Write

$$
M_x=S_{x,Jx},\qquad E(x)=M_x o,\qquad T_x=M_xM_o .
$$

By transport $M_x$ commutes with $J$ and $M_xM_oM_x=M_{E(x)}$. Appending $M_o$ gives $T_x^2=T_{E(x)}$. Surjectivity of $E$ would allow repeated halves. In rational projective coordinates $E([a:b])=[a^2-b^2:2ab]$, so with $t=a/b$ the equation $E(t)=1$ requires $(t-1)^2=2$. This has no rational solution. Doubling gives the Pythagorean identity $(a^2-b^2)^2+(2ab)^2=(a^2+b^2)^2$ even where halving fails.

**A separate test on rotations.** In an available subgroup of proper rotations containing a specified quarter-turn $F$, let $K$ be the finite-order elements commuting with $F$. They rotate about its signed axis. Any two lie in a common cyclic subgroup of $K$. An exact square root of $F$ exists iff every homomorphism $K\to\mathbb F_2$ vanishes on $F$. Necessity is immediate. For sufficiency give squares bit zero and nonsquares bit one. Multiplying by a square does not change the bit. Two nonsquares have odd exponents in a common cyclic subgroup, so their product is a square. The resulting bit detects any failure. In the explicit dense-control example all finite words have entries in $\mathbb Z[\sqrt2,1/3]$. A half requires an entry of square $1/2$, which is outside that ring. Approximation to arbitrary accuracy does not establish finite exact reachability.

**Composition changes the observable.** Direct tests $Q_p(x)=[x\ne p]$ pooled by existential choice cannot distinguish $\{o,i\}$ from $\{e,d\}$. Both pairs have at least one member unequal to any $p$. After the input-dependent exchange $x\mapsto S_{i,x}o$, the output differs from $o$ precisely when $x\notin\{i,o\}$. The two supports are separated. Also $E(i)=E(o)=o$ and $E(e)=E(d)=i$, with distinct anchors throughout. In fact the unary operations preserving all these direct balances in every frame are exactly the injections and constants. A collision on a pair forces every possible third port to have the same output.

If an expression has one occurrence of its variable and at most $k$ varying-anchor uses, distinct finite supports are distinguishable exactly when their smaller size is at most $k+1$. A nonconstant step can merge at most one more value into a fiber. Conversely choose a desired nonempty exception set, begin with its member $p$ and $f(x)=x$, then replace $f$ by $S_{f(t),f(x)}p$ for each other member $t$. This enlarges the fiber of $p$ one input at a time. Counting the resulting classes on $n$ labels gives

$$
\sum_{j=0}^{\min(n,k+1)}\binom nj+\mathbf1_{\{n>k+1\}} .
$$

On four labels the counts are $6,12,16$ at costs $0,1,2$. Two occurrences instead permit singleton membership tests even for infinite supports, assuming access to the relevant constants.

**Execution.** In the stated reversible register model, with only wire permutations and fixed-anchor exchanges, a single output is constant or injective in a single variable input. Adding one type of update $v_t\leftarrow S_{a,v_r}v_t$ with $r\ne t$ and at least one permitted fixed reference $a$ changes the model. Transport gives all references. Ten controlled exchanges suffice to map $(x,o,i,o,e)$ to $(x,x,i,o,e)$ and seventeen suffice for an arbitrary two-varying-anchor update with initialized workspace. These are upper bounds. By computing the anchor expressions, applying the update, and uncomputing the anchors, each finite expression gets a separate reversible circuit.

No total one-port program table $U(p,x)$ with an expressible diagonal can evaluate every unary expression. Define $D(x)=J(U(x,x))$. Each proposed program $p$ fails on input $p$. This argument says nothing against a partial evaluator or differing program and data types. Finally a reversible machine displaying $f(x)$ must leave distinct residual states for distinct inputs in a single fiber of $f$. A clean replacement of the input in the controlled catalog exists exactly when $f$ and some left inverse are expressible. The inverse circuit gives necessity. Computing, swapping, and uncomputing the inverse gives sufficiency.

*Study sources* · `W/forcing/consequences/Partner.lean:19–71`, `recursion/Tower.lean:24–109`, `recursion/README.md:54–90`, `bisection/README.md:9–55,74–109`, `composition/README.md:23–131`, `duplication/README.md:64–115`, `execution/Diagonal.lean:30–74`, `execution/Readout.lean:54–112`, `execution/Replacement.lean:55–76` and `execution/Residual.lean:9–53`.

## 7. Why a signed reading becomes quadratic

Choose a partner pair. In each of two slots permit either partner or the whole pair. Drop the all-whole record. Joint reversal pairs eight remaining records. Allow finite unordered sums and identify a record's reversal with its additive inverse. The resulting group is $\mathbb Z^4$. Write the signed multiplicities as $v=(a,b,s,t)$ in the order *is, isn't, both, neither*. Slot exchange and reversal of the second slot act as

$$
Xv=(b,a,s,-t),\qquad Zv=(a,-b,t,s).
$$

They anticommute because changing their order reverses both slots. A separate rule fills a whole slot both ways, or erases each filled slot in turn and reverses the outputs. Its linear extension is

$$
Hv=(-s-t,t-s,a+b,a-b),\qquad H^2=-2I.
$$

The support minimization study ranges over additive integer maps commuting with $X,Z$. In that class a candidate has the form

$$
T(a,b,s,t)=(pa+e(s+t),pb+e(s-t),qs+f(a+b),qt+f(a-b)).
$$

Under the one-label balance law below with $T$ in place of $H$, at label $z=\mathrm{is}+\mathrm{both}$, demand a real reading that separates both *is* and *isn't + neither* from empty. The least set of nonzero input-to-output coefficients is achieved by $\pm H$. First, both directions across the sectors are required. Dropping diagonal terms gives $T^2=2ef I$. Quadratic repetition and doubling of the reading imply $(ef)^2=1$. The same-sign case hides the second separation. There are rivals if either inequality is removed. This is a minimum in a specified class of local transformations.

**Classification of readings.** Fix $z\ne0$. The two displayed rules give the same real solutions for this $H$.

$$
\begin{aligned}
w(x+y)+w(x-y)&=w(z+Hx)+w(z+Hy),\\
w(x+y)+w(x-y)&=w(z+Hx)+w(Hy).
\end{aligned}
$$

Use the first. Put $Q=w-w(0)$. Substituting $x=y=0$, then $y=0$, then $x=0$, gives $Q(z)=0$, $Q(z+Hx)=2Q(x)$ and $Q(-y)=Q(y)$. Hence

$$
Q(x+y)+Q(x-y)=2Q(x)+2Q(y).
$$

Adding the two equations $Q(z\pm Hx)=2Q(x)$ and using the parallelogram law gives $Q(Hx)=2Q(x)$. For $q_n=Q(nv)$, $q_{n+1}-2q_n+q_{n-1}=2q_1$ and $q_0=0$ imply $q_n=n^2q_1$. The cross term $C(x,y)=Q(x+y)-Q(x)-Q(y)$ is symmetric and odd in each argument. Parallelogram gives $C(x+h,y)+C(x-h,y)=2C(x,y)$. Exchange $x,h$ and add to get additivity. A matrix on the four integer generators therefore specifies $Q$ without any continuity premise.

The real polynomial extension with $H/\sqrt2$ as an invariant complex structure is Hermitian in the coordinates

$$
\psi_v=\left(a+i\frac{s+t}{\sqrt2},\ b+i\frac{s-t}{\sqrt2}\right),\qquad
\psi_{Hv}=i\sqrt2\,\psi_v .
$$

Indeed the real bilinear form obtained by polarization is invariant under simultaneous multiplication by $i$, so it is the real part of a Hermitian form. The equality $Q(z+Hx)=Q(Hx)$ forces $C(z,Hx)=0$. Applying this again shows $C(z,-2x)=0$, whence $z$ lies in the kernel, together with its complex partner. Only a single complex complementary direction remains. With $\Pi(a,b,s,t)=(-b,a,-t,s)$ and $D$ the integer dot product, every solution has the form

$$
\begin{aligned}
w(v)&=c+\lambda N_z(v),\\
N_z(v)&=2D(\Pi z,v)^2+D(H\Pi z,v)^2
       =2|\langle\psi_{\Pi z},\psi_v\rangle|^2 .
\end{aligned}
$$

Conversely this expression satisfies both rules by orthogonality and the parallelogram identity. The constant solution is admissible. Without the label shift an arbitrary Hermitian form survives. For nonconstant $w$ and nonzero $v$, the ratio

$$
\frac{Q(v)}{Q(v)+Q(\Pi v)}
=\frac{|\langle\psi_{\Pi z},\psi_v\rangle|^2}
{\|\psi_z\|^2\|\psi_v\|^2}
$$

cancels the baseline and gain. For the label *isn't* and $v=(2,1,1,0)$ the counts $2a^2+(s+t)^2=9$ and $2b^2+(s-t)^2=3$ give $3/4$. Interpreting the ratio as a measurement probability is the operational step. Signed integer records give countably many directions. Real preparation, mixing and a product rule for distinct systems require further specification.

The failure of covariance alone has a simple witness. Replacing a transition $p$ by $3p^2-2p^3$ preserves bounds, complementarity and endpoint calibrations but changes $3/4$ to $27/32$. Such a reading fails the pooling requirement. A fixed-label quadratic count also has zero third additive difference. With the baseline removed,

$$
N(x+y+u)-N(x+y)-N(x+u)-N(y+u)+N(x)+N(y)+N(u)=0.
$$

Expanding counts proves this without invoking any particular slit apparatus. Separately normalizing the seven terms would change the claim.

*Study sources* · `W/forcing/reconstruction/README.md:7–88`, `reduction/Key.lean:9–68`, `reduction/README.md:39–91`, `bridges/README.md:26–108` and `bridges/Mixed.lean`. The six-comparison reconstruction on bounded real weights is a distinct route. Its six equations act on a preexisting symmetric real matrix. The shifted rule is one universal identity with arbitrarily many instances.

## 8. Why copying and cancellation differ

Inside a bracket addition merges signed inputs. Outside, it adds separate readings. Let $R_z$ be the integer span of the one-label moves at a fixed label. For a formal difference of words $D$, repeated addition gives $nD$, while fused copying $L_n$ sends each $[v]$ to $[nv]$ and the label to $nz$.

- **Some refinement.** $\exists n>0,\ L_nD\in R_{nz}$ iff $\exists k>0,\ kD\in R_z$. This is the least extension in which common repetitions can be cancelled. When $kD\in R_z$ the least guaranteed universal internal multiplicity is $k$ for odd $k$ or $8\mid k$, and $2k$ otherwise.
- **One fixed multiplicity.** For each $n>1$ there is a distinction lost by fusing that many copies. With label $m\,\mathrm{is}$ and $m>1$, the brackets $[\mathrm{is}+\mathrm{both}]$ and $[\mathrm{is}-\mathrm{both}]$ first become equal under fused copying exactly when $m$ divides the copy count. Taking $m=n$ defeats the proposed multiplicity.
- **All tests in a specified batch family.** Agreement at each size reflects the original equality for all labels and words iff no common divisor exceeds one. By descent each agreement gives $n^2D\in R_z$. Integer combinations of these squares give $D$ when the gcd is one. In particular $9D-2(4D)=D$. The previous witness disproves the converse for every family with common divisor $m>1$.

The same separation appears at the level of allowed detectors. A torsion class can be visible to a modular detector while every additive real reading ignores it. For $z=m\,\mathrm{is}$, the difference $[\mathrm{is}+\mathrm{both}]-[\mathrm{both}]-[\mathrm{is}]+[0]$ has exact order $2m$ in the integer quotient. The witness $(a-b)(s-t)-2tb$ modulo $2m$ evaluates it to one. Thus classifying real readings does not classify literal integer derivations. Likewise making two new registers agree in a reversible machine is a different operation from either form of formal repetition.

*Study sources* · `W/forcing/refinement/README.md:7–86`, `bridges/README.md:94–109` and `copy/README.md:7–94`. The existential and universal quantifiers over copy counts are essential.

## 9. What the v6 boundary actually says

**Main result.** In the rational two-dimensional frame with the two specified projective swaps, the lifts become scalar multiples of $X,Z$ after change of frame. Normalizing yields $X^2=Z^2=I$, $XZ=-ZX$. The real symmetric chart takes $\rho=(I+xX+zZ)/2$, $\omega=I/2$, and compares through $\mathcal D=\rho-h\omega$. Then

$$
(xX+zZ)^2=(x^2+z^2)I,\qquad
4\det\mathcal D=(1-h)^2-r^2,\qquad r^2=x^2+z^2.
$$

With $0\le h\le1$ and $r\ge0$ the eigenvalues are $(1-h\pm r)/2$. The apex is the zero remainder, the interior is positive definite, the lateral interface is the nonzero rank-one boundary and the closed region is positive semidefinite. Exterior sites satisfy $h<1$ and $\det\mathcal D\le0$. A cell also requires $r\le1$. At $h=1/2$ both $r=1,2$ give indefinite remainders and only the first lies in the cell domain. The vertical and radial setpoints have heights and radii $1-r$ and $1-h$. The original file stipulates these predicates. The theorem identifies a representation in which the predicates are signatures of one comparison.

The operational version starts with sharp binary observables $U,V$. The scalar anticommutator $UV+VU=2\kappa I$ gives conditional bias $ab\kappa$ in $P(b\mid a)=(1+ab\kappa)/2$. Fairness forces $\kappa=0$. The eigenspaces of $U$ are then exchanged by $V$, giving $Z\otimes I_m,X\otimes I_m$. The invisible multiplicity $m$ survives unless it is quotiented out or irreducibility is imposed. A separate real quadratic-algebra route uses formal reality and a nontrivial abelian special automorphism group. Dropping abelianness permits a higher-dimensional example. The complex coordinate $Y=iXZ$ and tensor composition are explicit extensions in the projective route.

**Time as added structure.** In the quaternion basis $A=i\sigma_x,B=i\sigma_z,C=i\sigma_y$, take a differentiable real-linear one-parameter group fixing the identity and preserving the three cyclic products of the frame. Write $u=DA,v=DB,w=DC$ for its derivative at zero. The equations $uB+Av=w$ and its cyclic companions force the scalar and diagonal parts to vanish and the remaining coefficients to be skew. Then $K=(v_C A-u_C B+u_B C)/2$ satisfies $Dx=Kx-xK$ on the basis. Differentiating $e^{-tK}T_t(x)e^{tK}$ proves constancy. In a matrix representation this gives $i\hbar\dot\rho=[i\hbar K,\rho]$. A choice of clock and units has entered the calculation. Discrete observations alone can miss full turns.

*Sources* · `M/core/Obelisk/Primitives.lean:37–66`, `M/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean:458–522,674–752`, `M/THEORY.md:37–115,119–162` and `W/forcing/dynamics/README.md:9–71`. The full field-theoretic interpretation and the higher fusion categories have open steps in `M/THEORY.md:1997–2091`.

## 10. Enlarging the vocabulary

An earlier session posed the inverse of deletion. Suppose the old table is $M$ and a newly available test contributes one column $d$ on the original names. Allow binary formal sums of names and extend the new test by XOR. The following four conditions are equivalent.

1. Every pair of sums equal on the old probes remains equal on the new one.
2. $d$ lies in $\operatorname{im}M$.
3. The augmented column span of $[M\mid d]$ has the same dimension as the original column span.
4. Exactly one completed profile $z$ satisfies $B(z,p_i)=d_i$ for every original name $i$.

**Proof.** Preservation says $c^{\mathsf T}M=0$ implies $c^{\mathsf T}d=0$. Thus the linear functional $c\mapsto c^{\mathsf T}d$ passes to the old comparison quotient. Conversely every such functional preserves the old equalities. The nondegenerate finite-dimensional pairing identifies that quotient with its dual. Therefore there is a unique profile $z$ representing the functional. Write $z$ as a sum with coefficients $v_j$. On every original name its value is $\sum_j M_{ij}v_j$. Hence $Mv=d$. A column belongs to the old span exactly when adjoining it leaves the dimension unchanged. If this fails, there is a sum that was invisible yet the new probe separates it from zero.

Return to $A,B,C$ of the four-object example. Their inequality table has row sum zero. The new column of answers to $D$ is $111$. Its pairing with the coefficient vector $111$ is one. Thus the old equality $A+B+C=0$ fails in the enlarged record. Adjoining only a column increases the observable rank by one here. Adjoining the matching generator as well gives the symmetric four-object matrix of rank four, a gain of two. These two experiments realize the two stages of the deletion theorem in reverse.

*Source and fresh proof* · Session `01a2673d-bbc7-7640-b742-a53d189e8783`, line 6294, gives the column criterion. `Probe.lean:22–118` proves it and the unique-profile equivalence for the comparison table of `Profiles.lean`, including singular and empty tables. The word “unique” refers to the completed quotient. Several original tokens can still give indistinguishable answers.

## 11. Results whose restrictions change the answer

| Question | Result and restriction | Source |
|---|---|---|
| Can nonzero profiles be ordered intrinsically by origin? | No. For any $v$, $T_v(x)=x+B(x,v)v$ preserves the pairing. If $B(x,y)=1$, $T_{x+y}$ interchanges $x,y$. Every two nonzero points have a common detecting probe, obtained by adding separate witnesses if needed. Thus all nonzero points lie in one orbit. Any finite list of named anchors fixes precisely its span pointwise under its stabilizer. | `W/minimum-recovery/origin/README.md:21–68` |
| Does recoverability force an odd cycle of originals? | If rank is $r$ and every single deletion preserves the span, $r+1$ names suffice on the odd cycle. A bipartite graph needs at least $r+2$. In a hypothetical bipartition a detector silent outside the two ends of an edge would detect both or make one end indispensable. Splitting it by color would then detect each end separately. Hence both ends can be deleted together. The rank-four six-cycle attains the bipartite bound. | `W/minimum-recovery/origin/README.md:68–90` |
| Can the charge plane implement Boolean logic? | Three active charges, fixed references, reusable ports and hidden witnesses permit a NAND network with four hidden ports. The table correctness has Lean proofs. The minimum of four uses a separate exhaustive enumeration. The gate has prior art. Two active labels yield only binary parity constraints under the same wiring convention. | `W/forcing/computation/README.md:7–52` and `W/prior-art-2026-12-12` |
| Is a consistent local capacity enough? | In the Petersen three-copy pairing target with one installed qubit per edge and common classical randomness, two additional qubits are required. Individual cut capacities miss simultaneous compatibility. For unrestricted input, $XX$ and $ZZ$ admit a joint Bell measurement, while separated unassisted encoders must each retain a noncommuting local pair. | Branch `research/boundary-carriers` at `f474a64`, `research/causal-boundary-rigidity/README.md:3–24`, with written proof and finite controls |
| Does acyclicity eliminate categorical overlap? | A pure braid on a tree has index three in the stated model. For the fixed-vacuum label-consistent Fibonacci cable the index is $LF_L/F_{L-1}$ for $L=2$ or $L\ge4$. Unrestricted three columns still allow alternatives six and eleven. Component checks do not settle this case. | Branch `research/categorical-overlap` at `14b1973`, `research/categorical-overlap/README.md:3–22` |
| Does random discard minimize approximate joint memory? | A common encoder and decoder for bounded-order even Majorana monomials can improve leading savings over random discard. The written variational result bounds the multiplier strictly between $1.078066172756$ and $1.91227328896$. Its unrestricted optimum is unresolved. The order is fixed as system size tends to infinity. | `W/joint-record-memory/shared-cut/shared-cut.tex:47–79` and `README.md:1–16` |
| Can a larger alphabet change which parity record is most ambiguous? | For sufficiently large square tables of inequalities it changes at every increase beginning with three labels until the last switch $Q_N$. The written estimate is $Q_N=N/(\log N-2\log\log N+c_N+o(1))$ with $c_N=\log2$ on even sides and $\log4$ on odd sides. At side sixty the last switch is from 21 to 22. | `W/parity-transition/README.md:5–33`, sharpening `W/parity-frontier` |
| Does a tie data set select a probability rule? | No. For unit vectors put $t=v\cdot w$ and $q(u)=u_1u_2u_3$. The rules $(1+t)/2$ and $(1+t)/2+tq(v\times w)^2/4$ tie on precisely the same pairs because the correction multiplies the signed bias by a positive factor. | `W/minimum-recovery/perp/README.md:29–46` and `falsification/Covariant.lean` |
| Do global symmetries of the comparison force free fall? | A family of smooth reversible speed-preserving laws on the positive four-bin chart has the same unparameterized null paths and every global score symmetry. Its normalized transverse deviation satisfies $j''=(1-\lambda)j$ with common initial data. At $\lambda=0,1,2$ the solutions are $\cosh s,1,\cos s$. Local reflection covariance together with time reversal would force a different, stronger condition. | `W/minimum-recovery/selection/README.md:5–31` |
| Does Ricci recovery settle the tidal field? | The plane-wave metrics $2\,du\,dv+dx^2+dy^2+d(x^2-y^2)du^2$ for $d=0,1$ both have zero Ricci tensor. A parallel beam has respective areas $1$ and $\cosh s\cos s=1-s^4/6+O(s^8)$ near launch. The later area distinguishes a trace-free tide. | `W/minimum-recovery/falsification/README.md:45–75`, `tidal.py` and `evidence/tidal.txt` |

## 12. Reading the theorem index

The index separates the main record, source declarations and the new proofs.

- `wall.tsv` contains **10,990** fully qualified theorem names from `M/WALL.md`, their module labels, wall line numbers, original dependency notes and whitespace-normalized statements. The pinned wall reports 5,703 locked definitions, 77 theorems with cited premises, four with external conjectures and five with external numerical certificates. These are repository totals. They predate many of the study files.
- `lean-declarations.tsv` contains **54,474** lexical source entries, including definitions, private helpers, instances, examples and historical file versions. The previews omit proof bodies and can truncate a declaration. A preview is a search aid. The source line and file content identifier locate the original. A name appearing here supplies no independent certification.
- `lean-files.tsv` maps the file fingerprints to **8,634** source occurrences representing **2,309** different Lean file contents. A file copied verbatim is indexed once for declarations. A Git blob identifier is the SHA-1 of the Git blob header and file bytes. A ZIP member is separated from the archive path by `!`. An older ref can contribute variants of an earlier proof.
- `lean-refs.tsv` records **59** locally available branch and remote-tracking names at **53** distinct tips. The source pass also inspected all seven registered worktrees, changed Lean files in the 48-hour Git interval, study files, 18 relevant visualization directories and 91 ZIPs. The reference catalogue intentionally includes material outside the session interval to preserve dependencies. It is a snapshot of the references available locally.
- `lean_index.py` omits guard copies, the previous-version archive, dependencies under `.lake`, and vendor directories. It strips comments and records lexical declarations. `lean_validate.py` checks that the main declaration previews contain each wall theorem's final name component within the corresponding module. This check returned zero missing entries. It tests indexing coverage, not semantic equivalence or proof correctness.
- The standalone block package gives the exact Lean statements and reproducible checks for the new results in sections 3, 4 and 10. `check.sh` compiles the five modules in fresh temporary storage against the pinned v6 and Mathlib build and checks the axiom report of each local theorem. These additions are separate from the guarded main record.

The useful question for each entry is which changes it can distinguish. A proof on a completed comparison algebra, a constraint on a detector, and a prediction about a physical trajectory answer different questions. Moving from one to the next requires a construction or a law identifying the extra information.
