# Blueprint 19 · Exact reversible transport through a resident bank

[Run the atlas](visual/index.html) · [Print plates](visual/plates.pdf) · [Machine costs](ACCESS.md) · [Length proofs](length/README.md) · [Replay](REPLAY.md)

## 1. The answer depends on what must be restored

The installed rank-eight chart needs exactly four commuting turns. The six-dimensional chart cannot be transported on its own by any word of fixed F18 turns. Four auxiliary dimensions suffice and are necessary. With those coordinates present the published 13-turn word works. Two shorter answers are sharp.

* **Seven turns** implement every column of the published ten-dimensional map, for arbitrary incoming auxiliary values.
* **Five commuting turns** implement the prescribed six input columns, including the exact four output coordinates, on clean ingress. Their inverse recovers the whole incoming register. Using that word for the full ten-dimensional map gives 768 errors in 1,024 inputs.

This improves the [source reduction](packet/Marked-Geometry.md) while preserving its hypotheses. The two costs are consequences of the same displacement lower bound. The [length appendix](length/README.md) proves the general attainment theorem, the corresponding rigidity of every shortest graph word, and exact actor-preparation bounds. Length means fixed actors acting successively on **one** register. It does not price arbitrary auxiliary computations, a different controller or a different input contract.

![The published word, its actual residual and the inverse](visual/turns.svg)

## 2. Start with the primitive references

[F1](spec/F1.md) supplies available items, [F2](spec/F2.md) reciprocal, witnessed, self-silent comparison, and [F3](spec/F3.md) the queries anchored at those items. On closing profiles under disagreement and identifying equal answer profiles, bilinear extension gives [F8](spec/F8.md). The resulting binary form $B$ is alternating since the diagonal vanishes and cross terms occur in pairs. Quotienting by identical answers removes its radical. Finite dimension, chart axes, installed residents, an independently calibrated symmetric metric $g$, availability of input profiles, and a sequence of issued operations are premises of this experiment.

For a supplied actor $a$, comparing with a target $x$ and applying the controlled change by $a$ gives [F18](spec/F18.md), $T_a x=x+B(a,x)a$. Alternation makes it self-inverse. In $B(T_a x,T_a y)$ the two cross terms cancel and the quadratic term vanishes. Thus every such word is an isometry. This algebra derives the transformation. Physically applying it still uses placement, the legal call and the actual actor. See the [primitive audit](packet/PRIMITIVES-AUDIT.md).

In the one-mark case $g_a(x,y)=B(T_a x,y)$ the characteristic vector is $a$. In our charts $g=I$, so that vector is the all-ones column $u$. A one-mark realization would imply $B=I+uu^t$ by subtracting the product of the two diagonal functionals. Neither installed matrix has this form. Frame counts can agree by congruence without supplying that mark or transporting the original $B$ for free.

The [exact Node replay](evidence/marked.json) matches the four pinned packet files as specified in [the input manifest](evidence/dependencies.tsv). The original fixtures from [Blueprint 18](../blueprint-quadratic/ACCESS.md) have least significant bit first. Their $B$ columns are $(36,20,11,4,2,1)$ and $(22,41,73,134,97,146,148,104)$. E is the coordinate basis. U replaces the first four columns by $14,13,11,7$. Both are $g$-orthonormal. Their common comparison dynamics do not specify the elementary product.

## 3. A joint optimum for every finite calibrated chart

Let $D$ be defined by $B(Dx,y)=g(x,y)$ for a nonsingular symmetric **nonalternating** $g$. Define $N=D+I$, $m=\mathrm{rank}\,N$ and $\Delta(x,y)=B(x,y)+B(Dx,Dy)$. Self-adjointness gives $\Delta(x,y)=B(x,N^2y)$ and $d=\mathrm{rank}\,\Delta$. With a clean auxiliary input, the optimal pair of **extra dimensions and forward turns** is

$$ (d,m)=(\mathrm{rank}\,N^2,\mathrm{rank}\,N). $$

Indeed every lift $x\mapsto (Dx,Fx)$ must pay the defect by $B_E(Fx,Fy)=\Delta(x,y)$. Every turn adds a multiple of one fixed actor, so the projected displacements require at least $m$ actors. For joint attainment take the quotient by $\ker N^2$ as the auxiliary symplectic space, with its induced form and quotient map $F$. Put $Sx=(Nx,Fx)$. Its kernel is $\ker N$. Its image is isotropic in $\beta=B\oplus B_E$, since $B(Nx,Ny)=\Delta(x,y)$. On that image the form

$$ h(Sx,Sy)=B(x,Ny) $$

is well-defined, symmetric, nonsingular and nonalternating with diagonal $g(x,x)$. Take an orthonormal basis $a_i$ for $h$. Then $Sx=\sum_i\beta((x,0),a_i)a_i$. Pairwise silence means the $m$ corresponding turns accumulate exactly that displacement. Conversely a tight word has to span this very image. Its actors are independent, silent and forced to be an $h$-orthonormal basis. Orthogonal change of basis preserves the sum of these rank-one operators on **all** inputs. Thus the minimum graph word determines a unique extension, even when there are multiple shortest actor lists. Gaussian elimination, quotient coordinates and orthogonal splitting suffice in polynomial time. This theorem makes no such claim for minimum XOR synthesis.

At rank eight $D=B$, $D^2=I$ and $m=4$. At six $D=(32,16,8,52,10,9)$, $\Delta$ has columns $(4,4,3,48,8,8)$ and $F=(1,1,2,4,8,8)$ in two hyperbolic pairs. Here $d=4$ and $m=5$. The supplied full matrix $A=(96,80,136,308,522,521,68,131,304,651)$ has $\mathrm{rank}(A+I)=7$. The following execution orders are in [the emitter](machine.py).

| Contract | Actors in forward order | Prepared XORs |
|---|---|---:|
| Eight | 23, 142, 178, 212 | 10 |
| Six, paper $A$ | 512, 832, 192, 73, 125, 948, 3, 515, 26, 164, 1, 236, 97 | 17 |
| Six, same $A$ | 1020, 756, 97, 836, 790, 268, 880 | 13 |
| Six, initialized graph | 140, 538, 553, 708, 884 | 13 |

Input 64, the first auxiliary axis, goes to 68 under $A$ and 520 under the tight graph word. The 13- and seven-turn programs reverse the order explicitly. Running $A$ twice would send 64 to 204.

![Original, projected and residual pairings](visual/defect.svg)

## 4. The residual participates in the live comparison

Write $X,Y,Z$ for actual incoming profiles and $x,y,z$ for their full lifts. A resident $v$ remains in the original summand. The three operations on the signal are

$$ f=T_v y,\quad m=T_x f,\quad h=T_v m. $$

With $a=\beta(v,x)=g(v,X)$, $b=\beta(v,y)=g(v,Y)$ and $c=\beta(x,y)$, the three indicators are $b,c+ab,b+a(c+ab)$. Therefore the **last** change is $(b+ac+ab)v$. Sum these actual differences over the complete frame. Orthonormal completeness gives

$$ R=Y+cX+Q,\qquad Q=\sum_v g(v,X)g(v,Y)v. $$

All residual terms vanish in $R$ because the last actor is a genuine original resident. Crucially, $c=B(X,Y)$ by isometry of the **whole** lift. The native correction is a single `turn(ask,arg)` combined by `other` with $R$. The result is a reusable profile. One comparison $\beta(z,Q)=g(Z,Q)$ supplies the reply. No fetched hidden coordinate, indexed selector or conversion of a value to a named port occurs. The correction is linear in $Y$ for fixed $X$ and has rank-one displacement for nonzero $X$, so one turn is minimal within the fixed-actor word model for this correction.

For reuse, lift the actual $Q$ after undoing $Y$. Verify $X*(X*Y)=X*Y$ and $X*X=X$ by a second and third echo, then reverse all ingress paths. Both follow coefficientwise in the binary frame. Each echo explicitly undoes all three signal turns and checks the whole return. There is no attempt to invert the noninjective multiplication from $Q$ alone.

**Sharp error law.** Substituting $B(DX,DY)$ only in the correction, while leaving the lifted echo intact, changes $Q$ by $\Delta(X,Y)X$. The fraction of independently uniform triples giving the wrong scalar is exactly $(1-2^{-d})/4$. A fraction $2^{-d}$ of $X$ is radical. Outside it, half the $Y$ trigger an error and half the $Z$ witness it. For U6 at $(1,4,1)$ the raw sum is 15, the corrected profile is 10 and the bad one 11. The returned bit changes from 0 to 1 **with a valid return flag**. Across E6 and U6 this is 122,880 wrong answers in 524,288 triples. Independently, erasing the entire residual before inversion fails to restore $1-2^{-d}$ of clean inputs for a minimal lift, here 60 of 64. Injectivity of the inverse proves that assertion.

![A live three-turn path with actual changes and its undo](visual/echo.svg)

## 5. How much simultaneous space is actually necessary?

For $s$ independent ingresses, require all projected outputs at the same cut, and require a pairing-preserving direct-sum transport with the defect paid exclusively by the auxiliary register. The defect matrix is block diagonal of rank $sd$, hence $sd$ dimensions are necessary and $sm$ turns on the direct sum are necessary. Independent copies attain both. Equivalently there are $2^{sd}$ distinct defect rows, so even a nonlinear encoding from which those rows can be evaluated must distinguish that many labels. The lower bound concerns that cut and no side information. It is inapplicable to a controller retaining the inputs elsewhere and recomputing the projection.

For the actual rank-six application there are three different schedules.

| Schedule | Ingress auxiliary bits | Separate projected payload | Data turns | Data assignments | Peak logical bits |
|---|---:|---:|---:|---:|---:|
| All three at once | 12 | 0 | 79 | 316 | 182 |
| Undo Y before Q and Z after X | 8 | 0 | 79 | 316 | 172 |
| One lift at a time, two pairs | 4 | 6 | 84 | 330 | 187 |
| One lift at a time, clique | 4 | 6 | 83 | 331 | 197 |

Here the second row means lift Z only after returning X. In a reuse job, X stays available across the Y and Q calls. In the first row the independent Z can stay live while Y is replaced by Q. Rows use the five-actor graph. In the last two rows first extract and retain the projected $DX$, then undo its full lifted version **before** transporting Y. This changes the actual echo actor and hence the raw signal. Now $c=B(DX,DY)$ is correct. The scalar-controlled `read` and its downstream `braid` conversions are paid. Under direct sum the extra coordinates describe one copy per register. The native interpreter uses distinct values in a common chart and supports cross-register comparisons in that chart. The direct-sum preservation bound should not be read as a constraint on every possible implementation of cross-register routing.

**Projection is sharp even on the clean graph.** The [clique construction](extras.py) uses $(64,128,448,704,960)$ and XORs their five turned copies of $z$. The actors span the auxiliary space, sum to zero and hit pairwise. Their displacement sum is the identity on the auxiliary summand and zero on the original one. This extracts exactly the ordinary component and leaves the original available for the inverse.

Allow XOR, constants, fanout and turns by fixed actors on intermediate profiles. Give the circuit only $z=(Dx,Fx)$, with $D$ invertible and $F$ onto an auxiliary space of dimension $d>0$. The homogeneous part of any output is $\epsilon z+\sum_i a_i\ell_i(z)$, one bit-functional per turn, by induction. For a projection to $(Dx,0)$ the required correction has rank $d$ if $\epsilon=1$, or $r\ge d$ if $\epsilon=0$. With exactly $d$ turns the actors must be a basis for the correction image, either the auxiliary summand or, when $r=d$, the original one. Choose a graph point whose component there equals the first actor. The coefficient of that actor must be one. Yet the first turn on the homogeneous input sees either zero or $z$, which pairs silently with that actor. Its coefficient stays zero because later displacements use independent actors. Contradiction. Thus $d+1$ turns are necessary even on this restricted graph. The $d+1$ clique exists for every even $d>0$ by taking the basis with alternating Gram $I+\mathbf1\mathbf1^t$ and its sum. A separately available clean input, free projection or arbitrary dynamic actor changes this converse.

![Three schedules drawn at the point where their obligations differ](visual/schedule.svg)

## 6. Certification, identification and conditional release

The fixed body uses the restored live versions from the pulse receipts, with the extra coordinates initially silent against all original inputs. The common resident $p=16$ is available in every tested setup, including the additional stochastic instance. Let $u$ be all ones and $t=Du$. Launch the same three-turn paths with middle actor $p$ and targets $t$ and the **full lift of** $p$. On the first probe every first and genuine last gate fires. The first displacements must sum to $u$ so, with $r$ paths, every resident occurs once. Pair the lift of each first displacement with its final displacement. The latter is an original resident or zero, hence the measured bit is their $g$-pairing. A one forces a hit by the identical basis value. On the second probe $c=g(p,p)=1$ and $ab=B(v,p)g(v,p)=0$. Thus all middle gates must fire. The lift of $p$ is returned explicitly. The unchanged [two-probe premise and converse](../blueprint-resident/PILOTS.md) require fixed paths, a once-only traversal and trustworthy observation of changes. The calibration includes $r$ additional displacement lifts. The mounted sum $t$ is separately constructed by paid additions of public axes.

This is a check on a **specified service**. The command body cannot use an answer table from a hidden estimator. The [driver](pipeline.py) compiles it on dummy values, places the real comparison matrix in the header, then invokes the untouched language interpreter. A separate process chooses its next triple using scalar replies. It never receives the installed factors or return log. The host supplies installation and sequencing and can see the native output. A stable physical association between commands is assumed. The native model is instantiated anew for each invocation.

There are 46 successful controller sessions across the transport variants. Their 3,584 scalar replies and 78 post-capture flips reproduce the corresponding earlier transcripts exactly. These totals include repeated controls. A matched set of distinct workloads comprises 1,761 calls and 14 setups. Clean E and U, coded blocks, paired probes, the 1,080-step walk with four concentrated errors and the 433-step seeded stochastic run with eight flips all recover the sorted frame. The seven-turn and serial alternatives were tested on clean, coded and paired sessions. Long walks were run on the paper and five-turn implementations. These are finite regressions of the earlier [noisy decoder](../blueprint-quadratic/WALK.md) and [stochastic argument](../blueprint-quadratic/noise/README.md). Noise here affects only the released bit. In particular it is not an actuator or source fault model.

The [replica](replica.py) uses each learned list as program data explicitly. Remove every resident and shadow pin. Form the learned values from public axes, then for each such value $v$ form $s=T_v x+x=av$. Since $a^2=a$, $T_s y+y=abv$. Sum, apply again to $X,Q$, and compare the result. Both local turns are reversed and checked as are the four transports. All 14 replicas and their inverted judgments passed. This is a transferable numerical product with zero resident contacts. It cannot testify to fresh contact.

## 7. What the reduction saves

On rank eight the direct assignment count falls by 82 per scalar and peak logical intermediates fall by 97 bits. Executed turns increase by 25. On rank six even the shortest initialized word adds 31 assignments and 31 turns. The full mixed acquisition with both direct replacements at initialized optima uses 574,384 assignments and 146,387 turns, against 541,395 and 91,920 originally. Thus the measured improvement depends on the chart and the resource. The [cost report](ACCESS.md) prices launch, production, setup, every branch of the controls and the alternatives. It separates scalar release from execution.

![Measured native counts across both ranks](visual/cost.svg)

## 8. What is still external

A positive pulse and an equal value are different evidence. The pulse can be checked only on a protected return wire. Moving that wire together with its input to an equal clone passes. Substituting the actor after capture can also pass. Every fixed native expression observes equal input profiles identically by induction on its assignments. For any adaptive experiment with identical returned values the issuer gets identical transcripts by induction on calls. Thus no number of value-only queries identifies the original physical source under simultaneous full substitution. The smallest distinction needed for a single genuine-versus-copy question is one independently bound binary outcome on a path the substitution cannot move. Recording the pulse at the fixed genuine path supplies such an outcome for the stated omission/copy test. More general source faults require stronger placement. Neither this receipt nor the metric creates an opportunity to issue a command.

![Dependencies from the supplied chart and actor preparations through protected release](visual/dependencies.svg)

The reusable consequence is exact. A clean lift can be maintained inside the contact calculation at optimal displacement length without paying for an extra product selector. The residual is essential both to the comparison and to the reverse path. Keeping the paper's behavior also on dirty inputs is a stronger, separately priced specification.
