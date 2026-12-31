# 01 · A service is an action at a named slot

## Contract and adversarial game

Take the rank-eight panel supplied for this study. A trial has an authorized request $c$, actual physical action, fault and delivery trajectory. Site names are fixed installation positions. A genuine event means that a turn changed the specified actual recipient during this window. An effective turn by $a$ sends $t\mapsto t+B(a,t)a$ with $B(a,t)=1$. The allowed captured actors have $q(a)=1$. Issuing a command, writing a shadow copy, echoing a return or hitting a different site cannot substitute for that transition. Off means no effective change in the window. The panel makes no assertion about a silent attempt.

Fix the command and its claimed echo, say site 26. Here is a necessary subgame. The external evaluator knows the row. The recipient has only its permitted record. Force all unrelated inputs, visible timing and public claims equal.

| Admissible row | Difference seen by a protected tap | Actual site target | Verdict for request 26 |
|---|---|---|---|
| Actual positive hit at 26 | $a$ at 26 | 26 | fulfilled |
| Reroute to 27 | $a'$ at 27 | 27 | wrong site |
| Omission or ineffective pulse | all zero | off | absent |
| Bypass with a working shadow and forged echo | all zero at real sites | off | absent |
| Replacement of the monitor itself | same presented data as the live row | off in the bypass world | indistinguishable without further access |

The first four rows extend to every requested destination and every effective actor under the panel promise. A protected tap excludes the fifth attack by premise. If it is admitted, pair it equally with the live row. Every causal issuer with the same authorized data and private coins sees the same history by induction. Error at least $1/2$ for the binary verdict persists with unbounded processing. Without the tap, an equal presentation for all 64 site answers gives full-name success at most $1/64$, attained by guessing. Distinguishing omission from a bypass that also left the real sites unchanged requires another protected observation. An untrusted score of success is never a custody certificate.

**Four budgets.** The authorization channel supplies the intended address, pulse or reference and any named schedule. The measurement channel supplies a fresh before/inside comparison of the actual slot, prior to restoration, at the specified position. The retained register stores all private state including flags, seed, timing and surviving receipts. The recurring source supplies the next invocation and any real step signal. One source does not entail the others. For an equality check the intended address must be available either at decision time or at the comparator when it compresses the result. A terminal copy of an arbitrary address is six additional bits of interface if independently supplied. For sharp retention of both independent authorized and observed addresses the cut has $64^2$ alternatives including off on each side. A law-dependent choice of policy, acceptance time, wiring or program is another input unless derived internally. No live tap is inferred from a mathematical map.

## The ten-bit theorem and its proper domain

Write $a=(x,y)$ with four coordinates apiece, $q=x\cdot y$ and $B$ its polar form. The code uses adjacent physical pairs $x_0,y_0,\ldots,x_3,y_3$, equivalent by permutation to packing $x+16y$. Use $K=\mathbb F_2[z]/(z^6+z+1)$, low coefficient first, and $W=\langle1,z,z^2,z^3\rangle$. Let $\alpha_i$ have the binary coefficients of $i$ for $1\le i\le63$. At site $i$ the trusted difference is $\Delta_i$. Measure the binary linear bank
$$
         M_0=\bigoplus_i y(\Delta_i),\qquad
         M_1=\sum_i\alpha_i y(\Delta_i).
$$
A window permits at most one nonzero difference. A positive actor has $y\ne0$, with eight possible $x$ per such $y$. The two words are zero on the empty window. Otherwise $M_1/M_0$ identifies the actual site. Of 1,024 words, 945 report a site, one reports off and 78 violate the promise. Refusing malformed words detects some faults. It cannot detect a wrong physical explanation of a valid word.

**Sharpness among fixed binary linear measurements of the differences.** Restrict such a bank to one site. Its kernel $U$ can contain no positive vector, hence is totally singular and $U\subseteq U^\perp$. Thus $\dim U\le4$. If $\dim U\le3$, at most eight of the 120 positives share any code. If $\dim U=4$, $U=U^\perp$. On each nontrivial coset $a+U$, $q(a+u)=q(a)+B(a,u)$ is nonconstant affine and exactly eight entries are positive. In both cases the positive image has at least fifteen elements. The 63 images must avoid zero and one another. This forces ten bits, even with worst error strictly below $1/2$ at a later unrestricted decoder, since a collision gives two identical inputs. This proof requires the full local positive-actor alternative set. A fixed recipient excludes some actors.

**Other tariffs.** A nonlinear site-or-off output at the cut has 64 values, so six fixed bits suffice and are necessary at perfect accuracy. Recovering the actual ten-bit word requires 946 alternatives. Recovering site and entire positive actor requires 7,561, or thirteen fixed bits by unrestricted indexing. For a fixed linear bank, append the four $x$ XORs for a fourteen-bit upper bound. A local linear map for full identity must be injective on the whole eight-space since every vector is a difference of two positives, checked in [panel.py](panel.py). We leave the 13 versus 14 linear identity question separate. No dimension suffices for the full actor downstream of this ten-bit tap alone. Eight actors per positive word give success at most $1/8$ on the isolated ambiguity class. The numerical counts are cardinalities, without a source law.

## What the existing native installation can do

We took the [Live header](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b/new/blueprint-reference/native/Live.obl) byte for byte, with $e=64,f=128,t_i=i+b_i e$, and the [Blueprint consumer](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b/new/blueprint-reference/consumer.py) address decomposition. The old consumer pulses a single lower axis hitting the selected tag. All 63 such axes have $q=0$. Forty-two give a zero panel word. Therefore applying this decoder unchanged to that service is unsound. Even allowing every positive actor at unchanged tags, only 3,808 of the 7,560 actor-site pairs hit this particular installation. There are 28 sites with 56 hits and 35 with 64. Neither the existing private reply nor its restored value certifies occurrence. Compare [Blueprint 13 §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b/new/blueprint-reference/REPORT-13.md) and [Observer 36](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af835edc/new/observer-composition/REPORT-36.md).

Two new native programs demonstrate the difference. Both have fixed named routes, a handle and a supplied positive actor. The issued address can differ from the relying party's authorization. There is no runtime conversion of a value into a nominal port.

* [Direct](Direct.obl) turns the original tag by the actor gated on the actual address. A miss yields zero. The bank reads the differences on every site and the same pulse restores every tag. Choosing a legal hitting positive per site realizes every site, with a restricted actor menu.
* [Prepared](Prepared.obl) implements the full menu with **changed preparation**. Select the first coordinate with $y_k=1$ from the supplied actor. Before the monitored interval translate each calibrated tag by its saved offset to the axis $x_k$, retaining the offsets. All positions remain distinct physically even though their working values now agree. The selected pulse must hit since $B(a,x_k)=1$. Capture on the actual inside wires, reapply the pulse, undo the translations. The intervals exclude setup and restoration. If the user demands the original tag be the operand during the hit, this change is unavailable. It is an implementation of the enlarged panel experiment, with no claim of preserving the old private-response service. Four possible common prepared axes are minimal for a fixed list covering all actors. Otherwise their orthogonal complement has dimension above four and contains a positive missed actor.

**Circuit check.** In the paired basis, $T_w d+d=B(w,d)w$. For $w=x_k$ this is $y_k(d)w$. For the first three coordinates XOR its images under the two turns by $y_k$'s basis vector and by that vector plus $e$ to transfer the bit onto $e$. The fourth already lies on $e$. Every output rail is the XOR of the indicated measured rails, independent of the selected address. The actuator uses a one-hot rail $s$ equal to zero or $e$. Split $a=u+b f$ with $u\perp e$. The expression
$$
 (T_{u+f}s+s)+T_{e+f}s+(T_{bf}s+s)
$$
is zero on zero and $a$ on $e$. The emitter obtains the working axes from the seven-tag calibration and the original private reader. The offset XORs use fixed calibrated inputs, with the preimage retained. These algebraic controls by themselves cannot prove which physical wire was tapped.

| Stage | Direct turns / sums | Prepared turns / sums |
|---|---:|---:|
| Calibration | 12 / 20 | 12 / 20 |
| Decode actual address | 80 / 183 | 80 / 183 |
| Actor and mask | 191 / 255 | 221 / 295 |
| Prepare positions | 0 / 0 | 0 / 126 |
| Apply opportunity | 63 / 0 | 63 / 0 |
| Capture and form bank | 819 / 1,892 | 819 / 1,892 |
| Restore recipients | 63 / 0 | 63 / 63 |
| **Total** | **1,228 / 2,350** | **1,258 / 2,579** |

Counts are unshared expression occurrences in the fixed bodies, excluding the two input bindings and terminal test harness. A conservative realization keeping every intermediate has respectively 3,578 and 3,837 result slots plus 64 installed names and two inputs, eight binary coordinates per profile. This already includes the ten output rails, one profile each. It leaves working material in place. Reusing the computation with clean work requires uncomputation or new work space, and exporting a receipt requires a fresh protected destination. A reversible XOR-gate simulation can retain all intermediate slots, copy the ten results out and undo the computation in reverse order, at twice the evaluation cost in computed gates plus transfers. An undo which revisits a site is a separate physical action if implemented on that site. Reversing computation must not masquerade as another covered event. These are implementation upper budgets. Native first-assignment terms alone impose no physical authenticity. A source capable of repeating the 63 wired opportunities, activating monitors before cleanup, supplying inputs and protecting the binding remains external.

The [exact replay](certificates/finite.log) verifies both programs, each judgment reversed separately, and 248 further input programs with identical respective bodies. [Independent enumeration](audit.py) checks every actor and selected address. [panel.py](panel.py) also verifies a second, turn-only way to rebase individual tags by at most two transvections given the proper controlled routes. This last check is algebraic, outside the counted native programs.
