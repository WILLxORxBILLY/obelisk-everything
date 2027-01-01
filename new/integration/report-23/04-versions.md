# 23.4 · Version, effect and the joint price

## What must survive

Start with version 0. Increment the position once per committed test request, so versions 4 and 5 have the same grade at the actual refusal. Two positions conflict if they agree in grade on **some single legal play**. For a position-only stamp, distinct values on every edge are necessary because a later equal-grade stale presentation would otherwise answer every check correctly. A proper coloring suffices by checking equality to the expected stamp using the charged depth. On a nonzero passed shift all equalities survive. Equality on opposite parities cannot be newly introduced since $W\cap Z=0$, and opposite parity genuine grades cannot be equal using independent A through D. No stamp is needed to correct sign. The version issuer is an additional protected input, never supplied by the color calculation.

| Words | Clique of conflicting versions | Attaining assignment from 0 to 9 |
|---|---|---|
| 2 or 16 | 0,9 | 0 0 0 0 0 1 1 1 1 1 |
| 44 | 0,2,4,5,7,9 | 0 0 1 1 2 3 2 4 3 5 |

These [integer witnesses](data/bills.json) price a version stamp across all admitted words. Charge ten issued instances including the baseline and nine actual equality controls per completed service. XOR the failed checks into a bit. The once-only promise makes this exact. Requiring distinct stamps independently of grade or menu costs ten by definition. Checking only equality without any protected association admits the two-world failure of §23.1.

**Actual effect.** The occupied X ends at grade 128. The action on all through inputs can be asked for under either of two specified conventions. Compose actual transvections $T_a y=y+B(y,a)a$ on the ordered hit word, or include the E transvection at request five. The actual E refusal fixes the occupied target there. It need not fix arbitrary inputs. This latter challenge asks for the linear extension of the submitted action, with no extra experimental input. No probe copy or marked source label reaches the decoder.

The [Report 22 star formula](../report-22/03-effect.md) is applicable because the installed actors on both paths have exactly the same shifted grades. Initialize a hub to zero and each leaf to $B(y,h_i+z)$. Exchange hub with addressed leaf on each instruction of the chosen convention. Pairings evolve as leaf plus hub, so the initial-to-final leaf changes give precisely the coefficients in the increment. If the hub stays fixed the action is independent of shift. Otherwise if leaf i supplies the final hub and leaf j receives its original token, put $d=B(y,z)$. Then
$$
 (F_z+F_0)y=d h_j+(B(y,h_i)+d)z .
$$
Shifting toggles all initial leaves by d, changing the leaf differences only at j. Conservation identifies the sum of leaf differences as the hub change. Taking $y\in W$ dual to $h_i$ in the sense of pairing to one recovers z. The [full eight-column calculation](bill.py) checks all shifts and both conventions. The parity character $B(64,F_z64)=P(w)+[\text{include E}]$ survives. It detects no independent late sign change.

| Words | Hub movers, hit / attempt | Completed labels without stale, occupied / hit map / attempt map |
|---|---|---|
| 2 | 1 / 1 | 8 / 20 / 20 |
| 16 | 8 / 8 | 64 / 160 / 160 |
| 44 | 16 / 20 | 176 / 368 / 416 |

Let r be the number of movers or zero for occupied effect only, and f indicate the stale challenge. On passed shifts the completed alphabet has
$$
 N=2(1+f)(2n+6r).
$$
Keep both membership statuses for every fixed-hub word and all eight shifts for every mover, both enacted bits, and both audit answers if requested. All combinations arise since the refused request permits a stale version on **every** word. Add a single rollback terminal for broad source testing. Under faithful issuance $N=2(1+f)n$ and there is no abort. This is sharp for deterministic codes and for sharp joint quantum labels under the assumptions below. Predicted parity and fault are derived. No independent tag or actor identity is included among the requested terminal fields.

**Clean chart conversion.** With history already retained, spend five adaptive or six fixed probes at hold eight, for the hidden-layout challenge. For fixed-hub words use the membership panel and reread u,t. For moving words use u,t,b,c. Then $\beta=b c=B(8,z)$, $\rho=1+t$ and
$$
 B(1,z)=u+ \begin{cases}c&\beta=0,\\1&\beta=1.\end{cases}
$$
The three bits identify z. For beta one the pair b,c is constant. For beta zero the remaining tag c can be cleared using the reread of u and the computed first coordinate. This is a bijective relabeling of the feasible tuples followed by a controlled XOR. The fixed list u,t,b,c,u,t serves both cases by masking. The adaptive version reads both b,c on movers and just the selected one otherwise. With the installed layout known, use the three independent coordinates on movers or the five-query known membership test. The cost of the stronger challenge need not be paid by retaining a separate eight-way shift on every word. These are sufficient read budgets, not general query lower bounds for maps.

## The stale cuts are a joint coding problem

Write $R_n=9,43,94$ for the unaugmented sums in §23.3 and $P_n=5,32,82$ for the **last four** sums (from the refusal through seven). The exact live sum at sufficient reads is
$$
 L=hR_n+f(hP_n+e_h),\qquad
 e_h=0\ (n=2,16),\quad e_1=6,\ e_2=10\ (n=44).
$$
The suffix after refusal supports a stale and a fresh copy of every prefix. Both copies require the earlier suffix-conflict widths, using the same forecasts and fixed sign readings. The stop question separates the copies. For 2 and 16 there is no earlier equal-grade opportunity. For 44 there is none at one. Denote stale support sizes at two, three and four before refusal by d,s,t. The next argument proves the **combined** bound even if extra fresh memory is allowed.

**Transport of equalities.** Freeze the genuine layout and choose the final sign read zero in the temporal case. Use sets of h states over the h possible starting samples for each specified prefix. Each set has h members since one common continuation distinguishes the orientations by its enacted answer. With a fixed next grade and audit result, the next transition preserves and reflects equality. For a fixed complete word and baseline, once the stale comparison has occurred, all its possible earlier times give identical states at that cut. Indeed the remaining no-mismatch inputs can be chosen identical and the clean terminal code is identical. Cancel the common suffix. This uses an equality-only interface and keeps mismatch **time** out of the requested result.

For fresh cut three denote the supports of ABC, ADC, CBA, CDA by $E_1,E_2,E_3,E_4$ and those of CCA,AAC by $Q_1,Q_2$. The first four and either Q are disjoint by the common suffix test. Write X,Y,U,V for ABB, ADD, CBB, CDD respectively. The pair AB, CB at fresh cut two have disjoint supports by extending to ABC, CBA with identical third grade. Similarly AD and CD are disjoint. AA and CC at two arise from the same second grade 128.

For any of the following triples or quadruple there is a common fourth grade, reached with a stale opportunity by then. For example ADC can extend to ADCC. The stale-four states on this group preserve exactly the equality pattern of the corresponding **fresh-three** states.

| Grade | Prefixes at three |
|---:|---|
| 128 | X Y U V |
| 199 | $Q_1,E_2,X$ |
| 196 | $Q_1,E_1,Y$ |
| 160 | $Q_2,E_4,U$ |
| 163 | $Q_2,E_3,V$ |

To prove the assertion, send fresh-four states to stale status at the refusal. Compare to earlier-stale states with a matching refusal. These two injections have the same images point by point by backward cancellation. Within a grade this transports the fresh equality pattern back to stale four. Fresh four itself preserves the cut-three equality pattern for that grade. The same relation holds at stale three for members of a row that can already be stale by three, by giving all of them a matching fourth comparison. [audit.py](audit.py) verifies the grades and opportunities.

Always $d\ge h,\ s\ge h,\ t\ge 2h$ by the table. There are two further constraints.

1. If $s=h$, all six stale-three sets X,Y,U,V and both Q coincide because each has size h. The table then forces their fresh versions equal as sets too. Inverse cancellation on grade 164 for X and CCA implies the fresh two-sets for AB and CC coincide. Grade 195 for U and AAC similarly identifies CB with AA. Hence AA and CC are disjoint. Their common second grade implies at least $2h$ **fresh** states at one and also $d\ge 2h$ by making the mismatch at two. Relative to the baseline this pays at least two extra h.
2. Suppose the fresh widths at one, two, three are minimal, namely h, $2h,5h$. Then $Q_1=Q_2=Q$ by saturation. Also AA and CC have identical supports at two by saturation at one. Since AB and CB partition the fresh two labels, applying the two grade-specific injections gives $|X\cap Q|+|U\cap Q|=h$. Likewise $|Y\cap Q|+|V\cap Q|=h$. If $t=2h$, the last four rows force the parts outside Q of X,Y,U,V to lie in four different E sets. Their union outside Q thus has size $2h$, plus a nonempty part in Q. This contradicts the first row. So t costs at least one extra label or some fresh level already has an extra label.

Thus if $s>h$ we pay at least two above $4h$, and if $s=h$ at least $2h$ above it. For h=1,2 this gives 6 and 10 respectively. The argument charges the fresh overrun, so no doubling assumption is required.

**Construction.** [One baseline](inputs/packing.json) and [two baselines](inputs/temporal.json) give fresh codes on the 44 columns ordered in [the service data](data/service.json), repeating them in baseline blocks in the temporal case. XOR the actual version mismatch and use the same history permutation irrespective of audit bit. Compress each reachable stop support by bijective relabeling. The extra widths before refusal are (0,1,2,3) and (0,2,3,5), attaining the bounds. In the latter case the initial sample and path share a code, saving **two** states relative to duplicating a witness code. The last live code decodes the original baseline as well as the word. The supplied circuits use 17 and 20 history comparisons. Synthesis of labels used finite search. [Replay](audit.py) only checks the exhibited permutations and their supports, with no solver dependency.

## Joint bill and quantum scope

Let v be one for a witness, zero for samples, a be one for stress testing, zero for a faithful promise. Use c=1 for direct correction or c=6 faithful, 8 uniform stress for the specified hit-only restoration. Charge a separate stop after **each** actual correction. Then
$$
 \boxed{D=9+8a+L+(8+v)N+cN/2}.
$$
Entry costs one label at depths 0 to 6 plus the two possible baseline states at seven, or one each from zero through witness birth. Abort adds eight disjoint labels, failed delivery through closing the first junction. The final observation, optional witness close and seven return deliveries cost N each. Half the answers have negative sign so each correction level costs $N/2$. No averaging is involved. Charging the same answer at several levels follows from the stop task. The completion labels are retained from the last query hold onwards, and subsequent controller operations use those fields only. Require progress through repair versus teardown at a stop. Equivalently after the last test the receiver is closed to new source observations, so distinct answers cannot share a state at a given depth. Disjoint levels and partial injections attain the sum, including the genuine return transitions. The last displaced operand remains the issuer's responsibility.

| Stress, local correction, stale challenge | Terminal incl. abort | Temporal states | Product states |
|---|---:|---:|---:|
| 2, occupied | 17 | 181 | 183 |
| 16, occupied | 129 | 1,255 | 1,308 |
| 44, occupied | 353 | 3,371 | 3,543 |
| 2, attempted map | 41 | 385 | 411 |
| 16, attempted map | 321 | 2,887 | 3,132 |
| 44, attempted map | 833 | **7,451** | **8,103** |

These are state minima at sufficient budget, simultaneously attained with the priced roles, tags, sign reads and separated service tariff. They are independent of whether the receiver knows the layout. The sharper thirteen-read clock belongs to the smaller challenge in §23.3. Correction-free coefficients in [the data](data/bills.json) are accounting subtotals only. They do not authorize skipping repair. To blank the receipt itself while returning every other carrier unchanged would merge distinct clean codes. A reversible operation then needs an output or recoverable side input distinguishing those alternatives. A blank external record of the full alphabet permits a swap. No such sink is counted here.

**Quantum comparison, only conditionally.** Suppose identical classical contacts and queries, a finite Hilbert receiver, no environmental history, a common reversible close returning the borrowed systems to the same pure state at fixed root and an exact joint measurement. Distinct answers then have orthogonal support, so the terminal N plus abort lower bound remains sharp by the basis implementation. Even relaxing the sign question cannot use nonorthogonal change markers to erase the actual flip. Fix the same original representatives. Opposite enacted bits give orthogonal orientations just before common close. Inner-product preservation transfers orthogonality to the receiver on restoration. The witness path has the same argument with a fixed initial product. A retained flag elsewhere would change the hypothesis.

For the displayed pair, two exact orders are required in each independent change sector, hence at least four dimensions per sharp membership and audit status, attained. Even under a separately stipulated Born guessing convention, compression of an order measurement to dimension d gives sum of the n success scores at most d by the trace bound on its effects. Above half for both words still requires two dimensions per change sector. No stochastic scoring is used in the actual game. The two-route interference experiment giving an 80/90 tradeoff has no such one-execution clean advantage. The fixed-list endpoint equality obstruction also applies to common unitary queries with canonical pure output rays by invertibility on rays. The classical interior state counts relying on combinatorial colorings are not claimed as universal quantum lower bounds.
