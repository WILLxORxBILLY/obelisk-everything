# A reusable port with no supplied instruction stream

**Theorem.** For n ≥ 3 fixed ports, each with an arbitrary stationary binary actor $p=(x,f)$ satisfying $f(x)=1$, use the one-guard model of [Boundary](Boundary.md). There is a stationary directed network such that every maximal productive execution visits the ports in order forever, starting from the specified clean initialization. Each accepted visit has a fresh productive F18 load in that visit. Any fixed finite sequence of linear comparisons can be read serially on that one return. The selected probe is restored by a second productive source turn. The source grade never changes. The network discovers the usable route and keeps it. No fairness between productive arms, exactly-once visitor promise, timeout, absence detector, atomic multi-comparison transaction or external controller is used.

This is a statement about **every possible progress-making order** in a constructed machine. It does not assert that permission makes anything happen, nor supply the physical port connections. We use a single-writer register and one delivered write per successful authorization. Below we also permit a delay between the test and the write. The oriented ring has a fixed seam and a clean seed. No spontaneous symmetry breaking is required.

## 1 · The receiving lane

Install n lanes at each port, sharing its actor. Put $a_j=(0,e_j^*)$. Lane j has a marker $m_j$ (private to the port and lane) silent to the source space. Its only data register is Z, initially $z_0=a_j+m_j$. Only p turns Z. Since $B(p,z_0)=x_j$, a hot lane has $x_j=1$. Write $Z=z_0+zp$ with z zero or one. Each step there toggles z. A cold lane never changes Z. The notation z is for the proof. No extra presence bit is stored.

Two more registers G and F each have four tags ordered 0,1,2,3. Both start at 0. Each move advances by one modulo four. At odd tags it is local and unconditional in the forward direction. The station C requests a set of lanes through its own current tag. Let r indicate membership. The entire rule is

| Writer | Positive direction or toggle |
|---|---|
| G | 0 advances on request, 2 advances on removal of request |
| Z | Apply $T_p$ when $B(G,Z)=0$ |
| F | 0 advances on full, 2 advances on empty |

For clarity, G tags are parked, opening, open, closing. Opening and open permit loading. Parked and closing permit unloading. F tags are empty, rising, ready, falling. At a fixed request the stable hot lane is (G,z,F)=(2,1,2). With request removed its rest point is (0,0,0).

**The value computation uses existing operations.** Set $D_d(y)=\mathrm{other}(T_dy,y)=B(d,y)d$. The guarded Z output equals

$$T_{p+D_p(D_G(Z))} Z.$$

Indeed $B(p,G)=x_j$, so the displacement is $(1+B(G,Z)x_j)p$. A cold lane cannot move in either expression. A hot lane is vetoed precisely when the guard is one. This is three turn evaluations and three binary additions with sharing. The single source write implementation tests G on its own Z first, then applies one actual source turn on permission. The branch-free expression is a value identity, not an assertion that a sequence of independently committed intermediate turns is atomic.

## 2 · Realization by the alternating form

Give each tag of each control register a separate basis axis. Pair distinct tags of the **same** register by one, diagonals by zero. The displacement for $u\to v$ is $u+v$. Its hit set within the register is exactly the two endpoints. A local arrow uses $B(v,\text{current})=1$ to forbid the reverse. All other arrows use the one witness below and always give the opposite test value at the destination. No other identity test is needed.

The table specifies a tag's functional on the source space and its value against the empty Z in its lane. Use these entries to set its pairings with the source axes and then choose its marker pairing to correct the offset. Here a means the functional $p\mapsto B(a_j,p)$.

| Tag | Functional | Empty value |
|---|---|---|
| G0, G3 | a | 1 |
| G1, G2 | a | 0 |
| F0 | a | 0 |
| F2 | a | 1 |
| F1, F3 | 0 | 0 |

Hence $B(G,Z)$ is z during opening or open, and $1+z$ during closing or parked. Both even F arrows test $B(F,Z)=1$ and both odd destinations veto reversal. Set $B(C,G)=1$ exactly for G0 with request or G2 without request, zero otherwise. Both even G arrows test one. The request is encoded in the C tag. There is no independent wire issuing it.

For the other directed comparisons below, prescribe the values for the testing tag and the witness, then reflect symmetrically. Distinct directed links use different unordered role pairs. In particular G reads C, Z reads G, F reads Z, C reads F and Z, and each C reads only its predecessor among other stations. This is why the ring has at least three stations. A separate tag is used for every intermediate destination requiring a different veto. Unspecified matrix entries may be zero. The result is a symmetric zero-diagonal F2 table. If a nonsingular completion is required add a second block with identity cross pairing and zero new diagonal block.

Take $Q(x,f)=f(x)$, choose charge one on the tag axes and markers, and extend by polarization. Markers are silent on the source space, so $Q(z_0)=1$. All nontrivial committed actors are charged, since $Q(p)=1$ and $Q(u+v)=1$ for adjacent tags. Every committed turn preserves Q. The compound differences used to describe values need not have unit charge. This is an enlarged calibrated grade model. The small native projection is not a claim that the whole ring fits in eight axes.

## 3 · Station rules and serial reads

Each station publishes a phase bit in its current tag, initially zero. Only its last write flips it. An idle station may start if its predecessor's phase differs, except station zero requires equality. Initially only zero can start. A flip removes exactly this permission and gives it to the next station. Induction proves that until the active station publishes, no other station can begin. Lane activity does not change a phase. The initial seam, port incidences and tags are real preparation.

Use the following finite control. Every test arrow goes first to a private relay and then locally to its destination. For a test of bit b against a witness, the relay has pairing $1-b$ with every possible value of that witness. The second arrow uses local orientation. The phase is retained until the last local arrow.

1. Transfer permission from idle. Station zero initializes the accumulated set of symbols to empty. Other stations copy the predecessor's three published bits by separate branch tests. The predecessor cannot change during these tests. A comparison against its tag can specify each of the three bits separately.
2. On the first visit request every local lane. Later request only the saved winner. In the seeking tag, $B(C,F_j)=1$ exactly at F2 for eligible j. Install one edge for each eligible j. Any ready lane may win. The first such **write** records j in the destination relay and removes every request except j. No priorities are used.
3. For any required functional b, take two consecutive branch tests on Z using the functionals b and $b+a_j$, with empty offsets zero. In a full hot lane the results are $(B(b,p),1+B(b,p))$. At empty they are (0,0). The first test branches and the second verifies the complement. Only valid successors are installed for the verification. For 31 use b=51 then 13 in its six-bit packing. Maintain the winning request through the final sample, then release it. Neither test issues another source turn.
4. Write the observed symbol into the accumulated set by the disjoint cases M if the first bit is zero, L or H according to the second otherwise. This is carried by the next tag. Wait for the selected F to equal **0**, then publish the accumulated set, retain j and flip phase. The last station's publication is the lap result. Its mask is stable until that station next runs. A persistent external log is a separate resource.

More precisely, the relay requests the intersection of its neighboring request sets. All idle, copying and closing tags request nothing. The seek choice and closing wait use different C tags, so the two tests on F are independent. The C-to-Z branch functional on p and its desired offset are freely implemented just as for F. A comparison with a predecessor is assigned on all its tags, using its phase even during internal work. Thus definitions do not require simultaneous snapshots. For an independent single-port module one may replace the phase test by a local restart arrow.

## 4 · Proof under arbitrary order and delayed grants

First consider instantaneous arms. If a lane is clean or finishing G3 with F0 and empty Z, a request first brings G through 0 and 1. On a hot lane only then can Z load. G can independently finish its opening but cannot close while requested. F cannot reach ready before the load. Once ready, the loaded Z is stationary until release. The controller need not know whether G is still at 1. When it releases, G finishes opening if necessary and enters closing. Only then can Z unload. F2 cannot advance until this happens. When F reaches 0 again, Z is empty and G is 3 or 0. These are valid new starting cuts. Thus there was exactly one productive loading write **after the request** and before all the selected reads. The two comparisons of each rail pair have a common individual cause in the fixed-sample intervention of [21](../21/Shared.md). Suppress that load and evaluate those same tests on the unchanged empty probe. Each two-bit pair becomes 00, so each decoded symbol changes to invalid. This need not flip every individual rail, nor does it assert anything about a counterfactual scheduler free to replan.

A lane losing the first race may be at any point when its request disappears forever. It can finish at most one opening and one closing, one load and one unload, one rise and one fall. A late rise after the unload can only drain again. It can never contend on the learned route. Thus no collection of losing lanes can keep moving forever. At a seek at least one requested lane is hot, by $x\ne0$ initially and by the learned choice thereafter. If the controller is delayed, the finitely many other writes run out and a winning action remains. The same reasoning applies at every waiting point. Internal controller relays always have a forward move. No deadlock is reachable. Every maximal productive path passes every publication, by induction, without a fairness assumption.

**Split test and commit.** Permit each writer at most one pending grant. Its own state cannot change while pending. A single positive poll is consumed exactly once. No atomic test of a foreign register together with a write is needed. A granted nontrivial write remains possible until consumed. A site with no work may fail polls indefinitely, which do not count as productive steps. For the selected lane each positive dependency persists until used. Opening is requested until F is ready, which requires the opening. Z cannot empty before the ready and read phases, which require F to have completed its rise. Closing cannot be canceled until F has fallen, which requires the unload. An accepted flag cannot refer to an earlier request. A request during a pending G3→0 is harmless because this arrow is local. The idle phase permission and the sampled bits of a predecessor are stable by the phase induction. A pending choice keeps all requests up. The chosen ready response remains true. These dependencies forbid a stale positive transition in the winning path.

Only a loser may complete an obsolete launch or late write. Its request has a single interval. There can still be only one opening, one closing and one productive load and unload. The flag follows the resulting single pulse and cannot cycle a second time. [delay.py](delay.py) exhausts this partial order including pending writes. Cold source attempts have no grade effect and can be erased. The progress conclusion uses maximality for the split system including pending productive commits. If pending grants can be lost, duplicated or held while only failed polls run forever, completion is not forced. In particular two deliveries of the same enabled load without rechecking the guard restore the empty probe by F18. The controller requires serialized local selection of one passing arm, with no outstanding rival grant on that same register. This is a local service contract, not an externally issued schedule.

## 5 · Force the old target

As in [31](../31/Deadline.md), the set of symbols of the three actual actors has size three exactly on frame indices 0,1,17,25. Hence the AND of the three published seen bits is the exact target. This identity is a finite property of the stated target. The controller carries no index into the 28 frames. It uses only the winning lane, the previous station's three bits and its own serial comparisons. Any order of port assignment works. The stationary construction also permits other fixed comparisons, with extra tags for the partial results. It makes no claim to a coherent joint measurement or to reversibility of the logical controller.
