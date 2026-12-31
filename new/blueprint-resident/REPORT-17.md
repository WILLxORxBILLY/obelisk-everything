# 17 · Certifying the same resident from one aggregate wire

**Within a fixed rack, the through-going comparison can certify its own return paths.** A common launch goes through three turns at every path. Only the sum of the **last changes** leaves the rack. The same interface checks the wiring, measures the Boolean product and accepts its output for another use. No request names an elementary factor. Three broadcasts certify the rank-six twins, four the rank-eight twins. Both counts are optimal for the unit tests below. Two broadcasts suffice with local monitors.

**The boundary is physical.** The certificate proves that the two outer actions use the same installed resident, each installed resident is covered once, and the middle actuator is available. This requires that residents really belong to the aggregate, that each monitored path sends its own result into the sum, and that connections are stable. It cannot establish those premises from unrestricted movable copies. A metered version also records an actual reversible change of each declared resident. These are executed native value transitions, with a specified interpretation as physical contacts. No hardware observation is claimed.

[Interactive atlas](visual/index.html) · [Two local pilots](PILOTS.md) · [Costs and retention](ACCESS.md) · [Replay](REPLAY.md) · [Session assignment](packet/FOCUS.md)

## 1 · What is inherited and what changes

We follow the FOCUS section **go ahead and boot up and familiarize with the obelisk work**. [Action §3](packet/Action.md) derived the three-turn comparison, [Aperture](packet/Aperture.md) identified its cubic defect and [Reuse-rigidity](packet/Reuse-rigidity.md) classified a supplied calibrated product by idempotence of its left multiplications. Those are inputs to this report. We give a routing characterization, two executable certification schemes, an exact terminal-record count, and a smaller residual test for the false rank-six candidates. [The audit](REPLAY.md) identifies the proof obligations and [source pins](evidence/dependencies.tsv).

Work in a finite separated binary space. $B$ is nonsingular alternating, $F=(v_i)$ the actual resident basis and $L=FF^\top B$ the known aggregate. Define

$$D=L^{-1},\quad g(v,w)=B(Dv,w),\quad g(u,z)=g(z,z),\quad t=Du.$$

The characteristic vector $u$ exists because the norm is linear here. Solve on public chart axes. Since $F^\top BD F=I$, the physical columns are $g$-orthonormal, $u=\sum_i v_i$, and $B(t,v_i)=1$. None of these calculations needs a table telling us which resident corresponds to an ambient vector.

A signal $y$ undergoes $T_v,T_x,T_v$ in that order, where $T_v y=y+B(v,y)v$. Write $a=B(v,x)$, $b=B(v,y)$ and $c=B(x,y)$. The consecutive change indicators are $b,c+ab,b+a(c+ab)$. Denote the three actual changes by $d_1,d_2,d_3$. The shared paper uses the sum of all three. We instead take **only the last change** at a protected cut and sum it across paths. The observable is

$$Z(x,y)=\sum_i d_{3i}=Ly+B(x,y)Lx+Y(x,y),\qquad Y(x,y)=\sum_i B(v_i,x)B(v_i,y)v_i.$$

Indeed $d_3=(b+ac+ab)v$. The public correction is available even if the reader never sees an individual change. Reversing the three actual actors in reverse order restores $y$ on each path. The observation must precede that inverse. The installed code uses the same actor operand for both outer turns. Fault programs deliberately break this identification.

![Three turns and the raw difference on both frames](visual/echo.svg)

For both published twin pairs, $E$ is the chart basis and $U$ replaces its first four columns by $14,13,11,7$. Use [the published matrices](packet/Action.md), in particular the six rows $36,20,11,4,2,1$ at rank six. In these coordinates $L=B$, $g=I$. Both frame pairs remain tied on every common aggregate-only $L$ experiment. Grounding the third-order response is a different operation. Here are the actual measurements with $x=16,y=32$.

| Rank | Edges E / U | Raw three-turn XOR E / U | Corrected $Y$ E / U | Reader | Scalar E / U |
|---|---|---|---|---|---|
| 6 | 5 / 9 | 0 / 12 | 0 / 12 | 1 | 0 / 1 |
| 8 | 12 / 20 | 97 / 109 | 0 / 12 | 64 | 0 / 1 |

The raw three-turn XOR in the table sums $d_1+d_2+d_3$. [The local implementation](emit.py) cancels the middle term using its live stages. [The aggregate implementation](bus.py) measures $Z$ and corrects it by $Ly+cLx$. Both agree. The rank-six reader is a supplied ambient direction. The native test harness can see more than the receiver. Expected arrays occur only in audit statements.

## 2 · Exact return-path theorem

**Fault model.** There are at most $n=\dim V$ through paths. Each takes a fresh copy of the requested $y$. Its first and last actors $f,w$ are independently drawn from the actual resident set or blank. Repetitions, permutations and omissions are admitted. The middle actor is either the requested $x$ or blank, according to a fixed enable $\epsilon$. Blank means the identity action. All paths have the indicated order. Each summand is exactly the final displacement of its own path, included once. The roster, connections, enable flags, clean preparation, version boundaries and collection law are stable through testing and use. This is the experiment's declared added relation. The theorem does **not** assume that first and last match, that the path count saturates the bound, or that any middle actuator is enabled.

A lawful rack has every resident once at each end, with matching ends on each path and every middle present. The assignment to numbered paths is immaterial. Ask only $x=t$ and a common sequence of signals $y_j$. Form signatures for the proof

$$s_v=(B(v,y_j))_j,\qquad c=(B(t,y_j))_j,\qquad s_0=0.$$

The machine never reads these individual signatures. It checks only $Z(t,y_j)=c_j u$. A correct path has last flag $c_j$. All correct installations give exactly the same calibration replies.

**Theorem.** Passing forces a lawful rack for a given frame if and only if all the following hold.

1. $c\ne0$.
2. No resident has signature zero or $c$.
3. Distinct residents with equal signatures have $B(v,w)=1$.
4. Residents with signatures differing by $c$ have $B(v,w)=0$.

For an unknown family require these conditions in every possible frame. A separating panel may be precomputed for the family and then used unchanged. There is no hidden selector. The conditions concern the trusted acquisition model and the specified common unit direction. They impose no optimality claim for arbitrary other commands.

**Proof.** A trial with $c_j=1$ requires the sum $u$. In the true basis every coordinate must have odd multiplicity among effective final changes. The cap of $n$ forces exactly $n$ paths, each terminal resident occurring and firing once on that trial. Index these paths by their final resident $w$ for analysis. In every other trial there is now exactly one possible contributor to each coefficient. Thus each last flag word must equal $c$.

Before the last turn the signal is $y+B(f,y)f+\epsilon(c_j+B(f,y))t$, also valid for blank $f$. Set $k=B(w,f)$. The residual is zero exactly when

$$s_w=(k+\epsilon)s_f+(1+\epsilon)c.$$

| Middle | Contact $k$ | Equality needed to pass |
|---|---:|---|
| On | 0 | $s_w=s_f$ |
| On | 1 | $s_w=0$ |
| Off | 0 | $s_w=c$ |
| Off | 1 | $s_w=s_f+c$ |

The four conditions leave only $\epsilon=1,f=w$. Conversely if $c=0$, omit all terminal gates. At signature zero or $c$, use a blank first actor with middle on or off respectively. At any forbidden pair, change just one first endpoint and choose the indicated middle. Each is a concrete false acceptance on the entire panel. This proves necessity, sufficiency and the same lower bounds on the all-success branch of a deterministic adaptive strategy. [Last.lean](aggregate/Last.lean) checks the signal formula, four-way characterization and terminal isolation using the parity and capacity hypotheses.

**When no panel exists.** Even all $y$ fail precisely if $t$ is the sum of two distinct residents. Indeed $t\ne0$ and $t$ cannot be a resident by alternation. A complete separating set makes all $s_v$ distinct, so the only possible remaining collision is $s_w+s_f=c$, equivalently $w+f=t$. Then $B(w,f)=B(w,t)=1$. The two-dimensional plane always has this defect. [Genuine](native/Last2Eok.obl) and [crossed with no middle](native/Last2EplaneSwap.obl) agree even on a basis. Rust checks all four inputs. Rank two is the smallest positive separated alternating space. The [local plane monitor](native/Plane.obl) succeeds there. It reads a different cut.

![Sharp aggregate-only trials and signature separations](visual/aggregate.svg)

### 2.1 · Exact costs on the specified twins

Pack trial one at the least significant bit. A panel needs a signature alphabet with room for zero and $c$ in addition to its usable classes. A class is a clique.

| Rank | Signals in order | $c$ | E signatures | U signatures |
|---|---|---:|---|---|
| 6 | 5, 16, 35 | 6 | 5,3,1,1,4,5 | 3,5,7,7,4,5 |
| 8 | 246, 131, 233, 185 | 14 | 11,15,7,13,6,5,7,4 | 5,1,9,3,6,5,7,4 |

These meet all four conditions. At rank six two broadcasts allow only two usable classes. The E graph is a tree, so these could cover at most four residents. At rank eight suppose three suffice. On the E cube $t=u$, so XOR of the eight signatures is $c$. Partition the six allowed signatures into the three pairs $\{s,s+c\}$. In the quotient by $c$ these represent the three distinct nonzero two-bit values. Their total is zero there. Group sizes have the same parity, hence are all even.

Each signature class has at most two members. An even group contributes $c$ exactly for class sizes $(1,1)$. There must be an odd number of such groups. Three give only six vertices. Thus the sizes up to exchange are $(1,1),(2,2),(2,0)$. The $(2,2)$ group occupies two edges with no cross contact. In the cube, placing one at 000–001 leaves only 110–111 available for the other. The remaining vertices induce two disjoint edges. Taking one edge for $(2,0)$ forces the complementary singleton classes onto the last edge, contrary to condition 4. This proves the lower bound. [Rust](bank.rs) independently checks every distinct nonzero triple, 39,711 in rank six and 2,731,135 in rank eight. Exactly 700 triples pass both six-dimensional frames and none pass the eight-dimensional cube. Repetitions or zero inputs cannot help.

**A useful scope distinction.** This four-trial minimum uses $t=255$ as the rank-eight middle actor, a legal calculated profile for native F18 with $q(t)=0$. It need not preserve charge. If every actor must be positive, the [two local pilots](PILOTS.md) use the actual common pin 16. That construction needs local measurements. The aggregate-only theorem does not price a positive-only replacement for $t$.


## 3 · How the local test and actual capture work

![General pilots and stage coverage](visual/pilots.svg)

The companion [two-pilot proof](PILOTS.md) gives the sharp local comparison. It is useful when an actual receipt for the chosen bank is required. On the positive-pin variant choose $x=p$ on both broadcasts, $y=t$ then $Dp$. On the first trial every first and last action fires. On the second every middle fires. Use the XOR of first differences for coverage. Compare each first displacement at $D$ against its terminal displacement. These local decisions use no supplied identity. One trial can always leave an inactive gate. Removing it preserves all observed versions, which proves minimality. The [Lean modules](lean/README.md) check the two constructions and conditional lane verdict. A change test against the initial signal or against $t$ gives the same middle flag in the positive variant, because a displacement is zero or $p$ and $B(t,p)=1$.

[Plane](native/Plane.obl) needs only two names with one positive contact, the smallest separated alternating bank with an effective turn. [U6Ok](native/U6Ok.obl) and [U8Ok](native/U8Ok.obl) first pulse the **declared installed recipient** on a fixed path and compare its initial and live versions. At ranks two and six $t$ is positive and one turn hits every recipient. On the cube the unique all-hit vector 255 has charge zero. Use 3 and 252 instead. Both have charge one, pair to zero and sum to 255. Thus the turns commute, and exactly one hits each resident. This is the minimum uniform sequence of positive turns that hits every resident at least once in the cube. One turn would require the unavailable positive all-hit vector. Each pulse is undone in reverse order. The returned version itself becomes the outer actor for the echo. A valid receipt requires each fixed slot's change bit. This is contact with the declared data under a version discipline, with no right to manufacture a future Port from a profile.

| Intervention | Consequence on the same inputs |
|---|---|
| Correctly captured and then restored | Admitted. All recipient and signal returns checked |
| Pulse goes to a separate equal shadow, installed detector stays | Same numerical comparison, failed capture |
| First pulse skipped or measured after restoration | Same comparison, failed capture |
| Swap returns, duplicate a path, silence a final or middle stage | Pilot refusal |
| Redirect both source and monitor to the shadow | Same numerical test, **false physical acceptance** |
| Pulse intended source and take both echo ends from an equal copy | Same test, **false physical acceptance** |
| Stop at admission | Same successful entry state, no subsequent product |

The first and last stages in the echo are changes of the signal by its actor. The additional pulses are changes of the resident. These are different obligations. The fully aggregated receiver omits the latter, assumes actual endpoints and certifies the through paths on that premise. The local version incurs both costs. Neither guard makes unknown alternate sources impossible by arithmetic.

## 4 · Reuse is a measured continuation

Write the first reply as a profile $q=Y(x,y)$. Route $Dq$, not a fresh copy of the initial input, to the next visit. The identity $F^\top BD F=I$ gives

$$B(v_i,Dq)=B(v_i,x)B(v_i,y).$$

A repeat multiplies each coefficient by $B(v_i,x)$ again and therefore returns $q$. Also $Y(x,x)=Lx$. In aggregate coordinates $X=Lx,W=Ly$ the operation is

$$X*W=F((F^{-1}X)\odot(F^{-1}W)).$$

This proves all iterated meet identities, including associativity and symmetry of $g(X*W,Z)$, from one bound implementation. No product table is an input. The converse in [Reuse-rigidity](packet/Reuse-rigidity.md) applies to an already exposed calibrated symmetric trilinear law. Its basis and pair-sum proof uses linearity to commute the projectors. The finite Boolean-ring argument then identifies the unordered frame. Those hypotheses exclude arbitrary hidden changes of the implementation between queries. Success of a numerical sample cannot supply them.

![Which actual vector enters the next trial](visual/reuse.svg)

In [Bus6Uok](native/Bus6Uok.obl) the displacement sum is 13, the corrected product is 12 and the next signal is 60. In [Bus8Uok](native/Bus8Uok.obl) the corresponding numbers are 255, 12 and 207. The second **sum** is zero in both cases. Decoding returns 12 again. At rank six feeding the unconverted 12 instead would give 2. At rank eight it would give 65. This is an operational distinction between the product coordinate and the next physical input. The native implementation realizes $Dq=\sum_j B(D e_j,q)D e_j$ for the two charts, using fixed dual profiles, comparisons, indexed reads and XOR. Here $D=B^{-1}$, so $B(D e_j,q)$ is coordinate $j$. No host conversion occurs between calls.

[ESurvey](native/ESurvey.obl) and [USurvey](native/USurvey.obl) run 36 ordered basis products, each repeated on its own response. They check all six diagonal calibrations against the aggregate constructed with the same mounted actors and compare both vectors on all 36 cases. They recover ten independent cubic bits by taking the distinct triples of the first five coefficient directions in lexicographic order. The packed results are 0 and 75. Only after native execution does the replay cross-check those results against the corresponding [candidate rows](adversary/panel.json). The chart probes $D e_j$ are general profiles. The separate restricted program [UShort](native/UShort.obl) uses three positive preparations for its two additional tests.

## 5 · Two scalar residuals close the rank-six false positives

![Twenty basis survivors that fail reuse](visual/defects.svg)

We reproduced 1,024 calibrated unit-preserving forms, 52 basis survivors, 32 frame products and 255 minimum panels of three pair-sum tests in the published menu. We then changed **the permitted queries**, retaining the same calibrated candidate class. Let $D_X=M_X^2+M_X$ in this section only. The tester observes a scalar $Z^\top D_X W$. The two consecutive products stay private to this scalar tester.

[The classification and proof](adversary/README.md) show that each false survivor marks a distinct triple precisely when a majority of its indices lie in a specified three-element set $A$. Put $H=A^c$. Let $r$ be $X$ restricted to $A$ plus its parity times the indicator of $A$, and $s$ the analogous vector on $H$. Then

$$D_X=rs^\top+sr^\top.$$

The defect vanishes exactly when $X$ is constant on at least one side. Every binary $X$ is constant on some triple, so even **one whole map** cannot reject all false survivors. The following two scalar tests give complementary bits on the false forms and two zeros on every good one.

| Coefficient triple $(X,W,Z)$ | What is released |
|---|---|
| $(3,4,8)$ | First residual bit |
| $(21,3,12)$ | Second residual bit |

Thus two scalar queries and one retained OR or XOR verdict bit suffice, sharply on this domain. Complementary partitions have the same defects on every input. The verifier cannot recover the false product itself from these tests. The proof also gives a lower bound of $\lfloor n/2\rfloor-1$ additional whole defect maps after basis testing for general $n\ge6$, even on the all-pass branch of an adaptive policy. The obstruction embeds a rotated three-by-three majority example invisible to the recorded directions. It applies only when no stronger side information is released.

**Actual positive preparations matter.** The six named chart axes alone miss both candidate words 367 and 656, even with arbitrary second signals and readers. Allow one positive production and three scalar tests suffice. With two preparations three tests are still necessary. Three preparations are necessary and sufficient for two tests. Produce $18=T_2(16),12=T_4(8),33=T_1(32)$. Use **ambient** triples $(18,12,33)$ and $(12,32,16)$. Their coefficient triples are obtained by applying $B$ to each entry in this chart. Those trials are different from the first abstract pair. [The exact search](adversary/checks.log) covers all menus at budgets zero through three. The restriction concerns the initial roles of the residual probes. Wiring calibration and the internally transported reply are separately supplied resources. Free profile XOR for new probes changes the preparation cost.

[Panel.obl](adversary/Panel.obl) computes the supplied 52 candidate circuits and both iterations of each test in parallel. They are adversarial arithmetic controls. Only the separate resident programs acquire their product from turns. The false forms are never represented as genuine resident installations.

## 6 · Physical scope and handoff

[Origin 44](packet/Origin44.md) uses saturation and separate omission interventions to force equality of two banks' components. Here the cap on summands forces a permutation of the **last** contacts via a single demanded sum. The other tests infer the earlier connections from that same total wire. This avoids gate-by-gate omissions at the price of a specific three-turn form and stable source alphabet. [Observer 39](packet/Observer39.md) identifies why provenance disappears if every monitor can move together. This receiver uses a calibrated common direction to test relative identity, with no absolute lane names in its release. It cannot audit a simultaneous replacement of the roster and its pickup by a behaviorally identical system.

A minimal indistinguishable replacement needs only the two-dimensional plane and a second physical realization of one equal profile. Couple all accessible observations and future operations by swapping the two realizations. Every active and repeated answer is unchanged. Which physical object was used changes. The existing 32 words act on the same supplied arguments and relations in the coupled pair. Neither Force nor a longer calculation can distinguish them. A nontrivial source verdict therefore needs at least two distinguishable outcomes on this pair **or** a direct restriction excluding the copy. An owned, exclusive capture attached to the actual path supplies such an outcome for a pulse diverted off that path. A separate pulse whose data can then be replaced still fails, exactly as in [U8Both](native/U8Both.obl). A specific enforced connection is not the unique possible remedy.

Consequently the new operational reduction removes the need to assume **matched ends**. It retains actual source membership, exclusive causal delivery of the final displacement, the path bound, stable routing and issued opportunities. [Bus6Edrift](native/Bus6Edrift.obl) passes the sampled numerical tests after a route change, directly delimiting the stability premise. If eligibility to act is also under test, the ordered jobs and protected close must be priced as in [the ledger](ACCESS.md). There is no claim of self-issuance. The validated comparison can be reused for any later lawful direction as long as the specified installation remains the same.
