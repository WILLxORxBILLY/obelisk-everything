# C · Acquisition, stopping and joint return

## C1 · Which taps must actually fire?

Use the shared [six-bin packet](../15/source/six.json), [15 B1–6](../15/WALK.md) and [Entropy's independent cube](https://github.com/WILLxORxBILLY/obelisk-everything/blob/10978395/new/entropy-geometric-frontier-20261228/sync/pair/Pair.md). Each fold attempts one unit move of one coordinate, four equiprobable choices, holds at an invalid move and sorts. A scalar tap measures cumulative mass with larger coordinate at most the named cut. Use cuts starting at zero. The batches are $(0,1,2),(0,1),(0,1,2),(0,1)$, after folds one through four. Number the taps 0 through 9 in this order.

Let G be the packet's ten rows scaled by $4^{t_j}$ on the alternating-square basis. Let
$$
 Z=G^{-1}\operatorname{diag}(1,1,1,1,1,1,1,3,1,4).
$$
Convert each column to a signed triangular table $U_j$ using those squares. Take $B=\sum_j(-U_j)_+$, entrywise. The family $(B+\sum_j x_j U_j)/81$ for ten independent binary choices is nonnegative, with identical margins. The base has mass 81. Each actual tap above its base is its indicated diagonal entry times $x_j/(81\cdot4^{t_j})$. The [tables](data/cube.json) and integer walk give a direct check.

A fixed selection of the installed taps serves a linear target on the cube exactly when it includes every nonzero column of that target in x. Omit any one and toggling that bit alone defeats every decoder. The claim assumes no other input, including the current table. It concerns answering a query. A service requiring every actual capture still owes all ten. Here we specify a fixed mask. Appendix D treats the operationally different problem of selecting an elementary actor and reversing its actual chronological position.

<!-- page -->

## C2 · The six-bin values

Use changes from the base in numerator units, multiplying profile $y_t$ by $81\cdot4^t$. Let **last** mean the full tick-four profile, **menu** the whole tick-six profile, **cut** its first entry and **rim** its first minus last entry. Matrix multiplication gives
$$
 \text{rim}=69(-3x_3+x_8-x_9),\qquad
 \text{cut}=-3x_3-12x_4+4x_8+15x_9 .
$$
The last profile determines the rim by the ratio $23/48$ in unscaled physical units. It cannot determine the first cut alone. Holding everything else fixed, $x_4$ is already a counterexample. Undoing the forecast algebra cannot restore the actual fold. The next table prices the protected delivery policy below. D and S are driven and self-stopping cardinalities. The last two columns use only the required taps while still issuing all four folds.

| Query | Rank | Values | Taps needed | D all | S all | D selected | S selected |
|---|---:|---:|---|---:|---:|---:|---:|
| Complete | 10 | 1,024 | All | 2,344 | 5,759 | 2,344 | 5,759 |
| Last | 3 | 8 | 3,8,9 | 32 | 175 | 21 | 61 |
| Menu | 3 | 16 | 3,4,8,9 | 56 | 257 | 41 | 116 |
| Cut | 1 | 14 | 3,4,8,9 | 54 | 255 | 39 | 114 |
| Rim | 1 | 6 | 3,8,9 | 30 | 173 | 19 | 59 |
| First bit | 1 | 2 | 0 | 28 | 211 | 10 | 31 |
| Last bit | 1 | 2 | 9 | 16 | 121 | 7 | 22 |
| Completion | 0 | 1 | None | 15 | 120 | 5 | 15 |

Rank alone fails even to price two binary answers with identical distributions. All numbers count distinguishable points in the closed register. Fixed-width bits cost the ceiling of their base-two logarithm.

<!-- page -->

## C3 · First stop forces all ages

For each of T opportunities a protected comparator emits F on actual fold, a calibrated bit on actual authorized read, or ! on detected failure. After ! any letters may arrive. The comparator must bind actual installation, role, version and commitment before advance. A lost receipt fails audited completion regardless of what occurred. The issuer must attempt the entire fixed schedule through failure. No elapsed date, tap identity or later mask enters the permutation gates. Execution and delivery are assumed at each opportunity. Unmarked simulation of a genuine word with a different required verdict fails B2 immediately. Silence alone gives no transition.

**Theorem 16.6.** For a target $\sum x_j v_j$ on this product cube let $d_t$ count distinct partial sums after t opportunities, including $d_0=1$. A receiver challenged externally at T and an autonomous issuer reporting first stop at T require respectively
$$
 D=\sum_{t=0}^T d_t,\qquad
 S=\sum_{t=0}^T(T+1-t)d_t .
$$
The first is [Integration 16 §03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/18936032/new/integration/report-16/03-service.md) specialized to additive answers. The second attains its full stage-reporting price with only the next command and first stop required. Selection by nonzero columns minimizes both counts among fixed masks. Dropping unused taps deletes repeated layers without changing the other sums.

![A first stop, even without a stage display, forces all the purple and teal columns to coexist.](atlas/04.png)

<!-- page -->

## C4 · Proof and signed periods

At each stage distinct partial sums have a common clean suffix with distinct answers. A previously failed state shares every such suffix but must reject. If $b_t$ counts failed states, the common ! permutation implies $b_{t+1}\ge b_t+d_t$. Thus at stage t at least $\sum_{j\le t}d_j$ points are necessary. When the device must stop itself, two stages cannot share a point. Continue both by ! until the older one stops. The younger must continue. These arguments also separate quantum supports under exact isometric gates with sharp outputs and no discarded history.

For the driven construction use disjoint good layers. For each good letter its required edges are partial injections adding a fixed vector within that stage. Close every open chain by returning to its start, fixing unused points. No move advances more than one level. Use identity for !, so no failed run reaches the accepting layer on time. For the issuer take distinct stages and at t include the good layer and a copy of every earlier layer indexed by the stage of first loss. Freeze that earlier payload on every later letter while advancing the current stage. Each letter acts injectively on its required domain and completes to a permutation. Output the role from the stage. This proves both prices. [Controls](checks/audit.py) check the complete gates.

**Signed test.** On uniform inputs set $X=1-2x_0x_8x_9$. Let T now denote multiplication by X on real functions, P conditional expectation onto the terminal answer, $J=2P-I$. On each atom with mean $m=E[X\mid\text{answer}]$, its normalized indicator and the normalized centered sign span a plane for $|m|<1$. The operator $JT$ there has diagonal m and opposite off-diagonals of magnitude $\sqrt{1-m^2}$. A pure leaf gives eigenvalue m on its indicator. On the remaining complement $JT=-T$. Also $PT(I-P)TP$ has eigenvalue $1-m^2$ on that indicator. Thus the original squared defect prices prediction loss there under this supplied law.

<!-- page -->

## C5 · The reference is another test

By [Entropy's period argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc487104/new/entropy-geometric-frontier-20261228/capture/Period.md), rational m allows finite order exactly at $1,-1,0,1/2,-1/2$. For a root of unity z the rational algebraic integer $z+z^{-1}=2m$ is integral. The orders are respectively $1,2,4,6,3$. Include any complement signs and take the common multiple. In our uniform cube complete has order two, last and menu four, rim six, cut twelve. The blind cell has $m=3/4$ and infinite order.

**Theorem 16.7.** Take an orthogonal launch index h purified by an inaccessible matching index, $|\Psi\rangle=\sum_h\sqrt{p_h}|h,h\rangle$. A sharp external answer y on every basis trial bounds the squared overlap of the returned joint system by
$$
 F\le \sum_y p_y^2,\qquad p_y=\sum_{h:y(h)=y}p_h.
$$
Keep all output and apparatus in a dilation. Write $e_h$ for the environment vector after projecting the final system onto its original h on that input. It has norm at most one. Vectors of distinct answers are orthogonal. Projection onto the original purification leaves $\sum_h p_h e_h$. Taking its squared norm and using the triangle inequality within each label proves the claim.

![Signed order concerns operators on launch functions. Overlap concerns a physical joint launch and its reference.](atlas/05.png)

<!-- page -->

## C6 · When can all the returns agree?

Equality requires perfect basis return and identical environment vectors, phases included, within each positive-mass answer. These are also sufficient. The controlled isometry $|h\rangle\mapsto|h\rangle|y(h)\rangle$ attains the bound when available. This can be accomplished by clean computation, copying the sharp label and coherently uncomputing everything else **only with legal access**. An earlier dephasing measurement may already have lost more. For exact return of the entire purification the test is simply that every occupied h returns with the same environment vector. In particular a surviving nonconstant sharp label forbids it. This differs from [Entropy 32](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dc4773d6/new/entropy-geometric-frontier-20261228/purify/README.md)'s signed amount comparison. Its clean classical flag can perfectly preserve pointwise references. The Hilbert-space ceiling here uses a specified purification.

**Common cut.** Suppose repeated legal blocks, including their issuer, have been supplied. If the physical map is a finite permutation of the marked inputs and the predictive quotient is respected, physical recurrence implies predictive recurrence, with quotient order dividing physical order. If coherent branches are restored up to phases, test equality of all relative phases and of all retained environments at the proposed cut. This condition is necessary and sufficient by 16.7. In the special closed cyclic case, when one full physical period leaves no leaks and adds only diagonal phases, a common positive return exists exactly when all relative phases are roots of unity. Take their orders' least common multiple in periods. Impose a finite signed period as another independent divisibility test if required.

A swap hidden by a constant answer has predictor period one and physical period two. The swap with an extra phase $e^{i\theta}$ on just one of its two inputs contributes the same phase to both after two uses. Add an untouched occupied third input and choose $\theta/\pi$ irrational. Physical labels recur and the purification never returns exactly. Conversely a supplied involutive read followed by its genuine inverse with no surviving leak restores all three at two. None of these operations is granted by the positive PairFold mass update, which contracts nonstationary modes. Inverse arithmetic on known margins, a reversed order of receipts and recovery of an actual sampled pair have separate access conditions.
