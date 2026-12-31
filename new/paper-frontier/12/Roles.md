# Transport with a retained residual

## From local lifts to a joint Gram

Let $V$ have supplied comparison $B$ and dot calibration. Use [Blueprint 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e847cb5957ee26e426e0e5ac0ec94edfcda7a272/new/blueprint-transport/REPORT-19.md#L27-L45). Write $D=J^{-1}$ for comparison matrix $J$, $N=D+1$ and $\Delta=J+D^tJD=JN^2$. Choose $F$ onto the defect quotient with $F^t H F=\Delta$ for standard symplectic $H$ of dimension $d$. On a common auxiliary symplectic space $E$ choose isometries $I_i$ of this quotient. Each role requires clean ingress
$$
 (x,0)\longmapsto(Dx,I_iFx).
$$
These are different calls on one register. Independent inputs transported simultaneously as an orthogonal direct sum require $d$ per register by [the block argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e847cb5957ee26e426e0e5ac0ec94edfcda7a272/new/blueprint-transport/REPORT-19.md#L68-L78).

Stack $I_i$ side by side. The joint Gram $G$ has blocks $C_{ij}=I_i^t B_E I_j$, diagonal $H$, and transpose symmetry. Thus a required projected middle hit for every left value and right operand in $K$ is exactly $C_{ij}F K=0$. For any completed alternating $G$, let $L\subseteq\ker G$ be the required **actual** kernel of the stacked map. Then
$$
 e_{\min}=\operatorname{rank}G+2(\dim\ker G-\dim L).
$$
The quotient by $L$ has the indicated residual radical, each direction needing a dual. Pairing it off attains equality. Enforce named equalities in $L$, inequalities outside it. Without distinctions take $L=\ker G$. This is the comparison part of [the joint test](Carrier.md). It applies when no further ambient product constraints are placed on these auxiliary directions. Calibrate the installed base product in its actual atom basis and extend by a disjoint auxiliary corner. If its unit must also cover every auxiliary coordinate, apply the full row test.

For two roles this recovers the [entropy price](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Bridge.md#L45-L55) $d+a+b$, where $a=\dim FK$ and $b$ its radical dimension. The second restricted image needs $a+b$ outside the first plane. Complete its symplectic part and paired radical with $d-a-b$ dimensions borrowed from the first. At six the comparison columns are $(36,20,11,4,2,1)$, $D=(32,16,8,52,10,9)$, $F=(1,1,2,4,8,8)$, $H=(2,1,8,4)$ in low-bit-first masks. Thus $d=4$. Bare transport costs four, preserving the projected hit against $u=63$ with $Fu=6$ costs six, all right operands eight. One identical lift always gives the original pairing. In the [resident echo](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e847cb5957ee26e426e0e5ac0ec94edfcda7a272/new/blueprint-transport/REPORT-19.md#L53-L67) the pooled result on clean lifts is $Y+cX+X*Y$, using the **actual** mutual hit $c$. Across roles $c=B(DX,DY)+(FX)^t C_{ij} FY$. A correction using the wrong pairing can fail despite a successful inverse. These equations concern clean comparisons, or matched common offsets in the perpendicular space. Two unrelated offsets can contribute their own pairing.

## What length minimization fixes

Put $S_i x=(Nx,I_iFx)$. Its image is isotropic since $N^tJN=\Delta$. Its kernel is $\ker N$. The symmetric form $h(S_i x,S_i y)=B(x,Ny)$ is nonsingular on the image, nonalternating since its diagonal is $g(x,x)$. Take an orthonormal basis for $h$. Turns by those actors add exactly $S_i x$ on blank ingress. Fewer than $\operatorname{rank}N$ cannot span the projected displacements. At equality the actor span has to be the displacement image itself. Its silence forces the same rank-one sum, since the coefficients from clean inputs already fill the actor space. Thus the whole extension $A_i$ is fixed and involutive. This is the peer rigidity input. The six-bit fixture uses five turns. The seven-turn full-map contract is different. Rank eight has $D=J$, $D^2=1$, no residual and four turns.

Now **do not clear** the residual between calls. For state $(x,e)$ retain the dual observations $z_i=I_i^t B_E e$ and let $y=z_i$ at the selected role. Over the six-bit fixture set
$$
 b(y)=D F^t y,\qquad p(y)=Ft\quad\text{for any }Nt=b(y).
$$
Indeed $B(b(y),v)=y^tFv$ annihilates $\ker N$, so self-adjointness supplies $t$, unique modulo $\ker N\subseteq\ker F$. On the displacement basis the incoming auxiliary contributes coefficients given by $h(S_i t,S_i v)=y^t Fv$. Hence the exact transition is
$$
 x'=Dx+b(y),\qquad z'_j=z_j+C_{ji}(Fx+p(y)).
$$
This projects the full action for every dimension and every word. Invisible residual differences may matter to other readers. Do not identify their physical states. For arbitrary finite diagrams a breadth-first closure from each allowed start checks all released labels, reaching at most $2^{6+\operatorname{rank}G}$ distinct signatures for base and $z$. An inverse role is the same operation. Neither projection nor the five-turn lift implements repeated fresh $D$ on dirty ingress.

## Three calls decide the entire network

Use the actual [six-tap wiring](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Bridge.md#L11-L37) on active name 286, all 512 starts with original multiplicities. Taps are $(0,4,2,8,6,10)$, sign bit $51\cdot x=\Delta(x,u)$. The four-slide bit differs from the original single tap. Rank eight carries that four-slide sign with zero defect. No law choosing the wiring follows. We require a deterministic, nonconstant **base-only** label $f$ with zero signed mass in every initial fibre. The label alone must update correctly from itself and the selected role after each prefix of every lift word from blank. Every profile occurs at ingress, so each role must act on labels by the same permutation $\pi$ with $f(Dx)=\pi f(x)$. This requires fairness for the label transcript with exogenous controls. Arbitrary leakage by choices, cost, refusal or other released comparisons is excluded.

**Cutoff theorem.** Suppose at least one directed unit-hit requirement exists. Under quotient lifts and tight words as above the label condition holds for all words iff it holds through length three. Up to renaming the unique nonconstant possibility is
$$
 Q(x)=51\cdot x+x_0x_4+x_1x_5+x_2x_3.
$$
It stays fixed. The roles split into two nonempty types. Within each type every block equals $H$. From the first type to the second there is one common block from
$$
 \mathcal U=\{(0,8,8,6),(7,1,1,1),(8,8,8,7),(15,1,1,0)\}.
$$
The reverse blocks are transposes. These conditions are sufficient. With just the prescribed unit edges and free remaining blocks, existence is exactly bipartiteness of the underlying graph. Six auxiliary dimensions suffice and are necessary before marks. A single all-right edge rules out a nonconstant record at every dimension in this model.

**Finite part of proof.** [closure.py](closure.py) uses binary arithmetic, [captured counts](census.json) and the hashed [packet](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/packet.csv). It regenerates the partitions independently of the [peer list](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/descent.json). The permutation $D$ has order eight. Group whole input cycles by the output cycle they visit. Its length divides each input period. Fix one starting phase to zero, vary every remaining phase, retain exactly zero signed sums at every output phase and partition all cycles by first unused index. This enumerates all possibilities. It reproduces [Descent](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Descent.md#L21-L36), one constant, ten binary and seven ternary. The fresh optimum with 25 hidden profiles and 194 phases in the largest fibre is lost. The surviving binary record has 36 and 28 profiles with signed counts $(138,138)$ and $(118,118)$. Worst conditional zero-error recovery needs 276 phase addresses. Repeated labels add no information. Mask 51 itself survives because $D51=51$ and $F51=0$.

## Exhaustion and promotion to all sizes

Enumerate all four columns in $0,\ldots,15$ for a directed pair. Unit silence requires columns indexed 1 and 2 equal. Of 4,096 such blocks, 1,920 cost six and 2,176 cost eight. Start at all $(x,0)$ and reject a prefix exactly when $f(x')\ne f(Dx)$. At two calls 48 blocks admit a nonconstant label, at three only the four in $\mathcal U$, each with just $Q$. For $Q$ without unit restriction all 65,536 blocks give eight survivors at three. Besides $\mathcal U$ these are $H,(4,8,1,11),(10,1,8,5),(12,8,1,10)$. Each pair closes by exact finite reachability. For the four anchored pairs this takes 220, 236, 220, 236 states respectively, independently checked on explicit full-space actor lists.

For an anchor $a,b$ try the $4\cdot8^2$ choices on $ab,ac,bc$. Exactly eight pass three calls. In each, either $C_{ac}=H,C_{bc}=C_{ba}$ or $C_{ac}=C_{ab},C_{bc}=H$. This finite check includes both orientations through transposition. Repeated vertices satisfy the same rule directly. No selection of a convenient residual quotient is used in exclusion.

Assign every $x$ by whether $C_{ax}=H$. For a first-type $x$, apply the rule to $b,x,y$ for arbitrary $y$. For a second-type $x$ use $a,x,y$. This forces every block as claimed ([Lean split](Law.lean)). Conversely duplicate type rows keep their dual signatures identical forever by the transition formula. Every word reduces to an anchored pair, even if the actual residuals have distinct radical tags. Duplicating rows and columns preserves rank six. Since $H6\ne0$ and every cross block and its transpose kill 6, precisely the cross edges can carry a unit demand. This proves the theorem.

**Minimal failure.** Three roles with all off-diagonal blocks $(0,8,8,6)$ have a valid rank-eight Gram and every two-role restriction works forever. From 5 the calls B, A, C give base $5,40,62,19$ and labels $1,1,1,0$. Full masks are $5,12584,14270,15251$. No two calls can expose this triple. This is minimal in roles for failure invisible in every pair and shows sharpness in length. Adding invisible dimensions cannot repair it.

## A change in complexity

Drop the record condition. Require bidirectional unit edges at auxiliary dimension six, with each role free to embed its entire four-plane. This feasibility problem is NP-complete. Use the fixed finite undirected target whose vertices are symplectic four-planes $P$ in six-space with a marked $0\ne t\in P$. Join vertices precisely when each tag annihilates the other plane. Every vertex is realizable by extending $Fu$ and $t$ to symplectic bases. Thus feasibility is exactly graph homomorphism to this loopless target and a certificate is linear in the number of roles plus edge checks.

For a clique of size $k$, the tags span a totally isotropic $k$-space $T$. Pair with a local mate to prove independence. In each $P_i$, the intersection with $T^\perp$ has dimension three and intersects $T$ in exactly the local tag line, again by mating against all other tags. Thus $T^\perp/T$ needs at least two dimensions. The lower bound $2k+2$ is attained by one shared plane and a private hyperbolic pair per role. No triangle fits in six. Nevertheless a pentagon fits. Give five tags alternating Gram one at cyclic distance two, zero elsewhere. This matrix has rank four by elimination. Embed it in six. The two neighbors of each tag span a symplectic pair, whose perpendicular is the required four-plane containing that tag. [Exact construction](context.py). The target is nonbipartite, so the fixed-target theorem of Hell and Nešetřil, *On the complexity of H-coloring*, JCT B 48 (1990), 92–110, applies. The additional fair record constraint cuts this hard family down to ordinary two-coloring. This comparison concerns feasibility with unspecified blocks, not validation of a supplied matrix.
