# When must the present encounter its own past?

[Replay the two histories](index.html) · [Prior witness result](../witness/README.md) · [Proof checks](check.log) · [Obelisk trials](recovery.json)

**If the recorded D exchange keeps returning, the only way to avoid an encounter forever is for every use of the register partner to cancel before the next such exchange.** This is an exact restriction on the dynamics. Persistence by itself allows that cancellation.

## 1. The first visible difference

Work over the two-element field. Addition is XOR. Each of A, B, C, D pairs to zero with itself and to one with every other name under the alternating pairing $B$. The register directions $d,e$ pair to one with each other and to zero with the four names. Write

$$T_q(z)=z+B(z,q)q,\quad K=D+d,\quad j=A+B+C,\quad h=j+e.$$

A letter in a schedule means apply its turn, reading left to right. The [recording phase](../persistence/README.md) uses A, B, C, K. **Allowing the turn e is an extra assumption.** The visible response remains $p(z)=B(z,j)$. At the start of reading, $z=y+rd$ with present charge $y$ and trace $r$. The original response is $b(z)=B(z,h)=p(y)+r$. Each of the five turns preserves $b$ because its axis pairs to zero with $h$.

Compare two histories ending at $z$ and $z+d$. For instance A acted on by A gives A, and A+D acted on by K gives A+d. They have identical present charges and opposite original answers. Call the first disagreement of their visible responses under the same schedule an **encounter**. We count the starting response and the response after each turn. This definition needs no direct reading of the register.

By linearity we only need to follow the difference $\delta$, initially $d$. Up to the first disagreement the possibilities are

| Incoming difference | A, B or C | e | K |
|---|---|---|---|
| $d$ | $d$ | $d+e$ | $d$ |
| $d+e$ | $d+e$ | $d$ | $d+e+K$ |

The first two differences give $p(\delta)=0$. The last gives one because $B(e,K)=B(K,j)=1$. Thus **the first encounter is the first K preceded by an odd total number of e turns.** The result holds for every starting charge. [Lean proof for all finite prefixes](Encounter.lean#L34)

## 2. What perpetual avoidance costs

Before the first K and between successive K turns, e commutes with every other available turn. It is its own inverse. If the two histories still agree at every reading, each completed interval contains an even number of e turns. Move them together and delete them in pairs. This leaves exactly the same transformation on the entire joint state at each K. Intermediate register states can differ, but e also leaves every intermediate visible answer unchanged. [Lean cancellation identity](Encounter.lean#L65)

This gives a test independent of the observed answers. **If deleting the e turns from any completed interval changes its joint transformation, an encounter has occurred by the closing K.** For an infinite schedule with recurring K, avoidance is equivalent to being able to delete all e turns interval by interval. In particular, if a shortest program for a required joint transformation ends in K and uses e, it must encounter the trace. Otherwise deletion would give a shorter program. A final e with no subsequent K can remain invisible indefinitely.

Even using every operation once per round leaves a counterexample. Repeat

    A B C K e   |   A e B K C

The e counts before successive K turns are 0, 2, 2, 4, 4 and so on. Every answer stays identical between the histories while the two original answers stay different.

With one of each turn per round, perpetual avoidance requires K before e on odd rounds and e before K on even rounds. Indeed the number of earlier e turns at the K in round $t$ is $t-1$ plus one if e has already occurred that round. Consequences follow directly.

* Repeat any one fixed order. The first K or the second K must encounter the trace, by step nine at the latest. In the second case K precedes e and so is at most fourth in its round.
* Draw independent uniform orders instead. Exactly one of the $2^r$ equally likely relative order sequences avoids for $r$ rounds. The survival probability is $2^{-r}$. This exponential comes from the scheduling law. Persistence supplies no probability measure.

## 3. When does the answer identify the past?

A visible effect on the two histories is weaker than recovery of $b$ for all 31 possible inputs from a known schedule and its recorded answers. To decide recovery, use the [eight-position representation](../persistence/README.md). Even subsets of positions 0 through 7 are identified with their complements. The pairing is intersection parity. A pair acts by swapping its two positions.

| A | B | C | K | e | d | h | j |
|---|---|---|---|---|---|---|---|
| 01 | 02 | 03 | 04 | 45 | 56 | 67 | 0123 |

Only the first six positions move. Label their initial marks $u_0,\ldots,u_5$. Even total parity gives $b=u_6+u_7=\sum_{i=0}^5 u_i$. The question j can equally be written 4567. When the marks originally at $i,k$ occupy positions 4 and 5, its answer is

$$p_{ik}=b+u_i+u_k.$$

Draw an edge between $i$ and $k$. Initially it is 45. Only K can change the unordered pair. The labels refer to the initial positions even if some marks have equal values.

**Encounter.** Adding d flips the marks at 5 and 6, so it changes exactly those responses whose edge excludes label 5. Only five distinct edges touch 5. Six distinct edges force an encounter. The walk K A K B K C K attains five without one.

**Recovery.** Suppose two sets of marks give identical readings and opposite $b$. Their difference $c$ has odd parity on the six mobile positions and satisfies $c_i+c_k=1$ on every observed edge. Conversely any such coloring supplies an ambiguity, by adding it to the mobile marks. Thus ambiguity is equivalent to every observed edge crossing a single partition of sizes 1 and 5 or 3 and 3. [Lean proof on mark assignments](Encounter.lean#L93)

This test remains exact on the actual inputs. Every six-mark assignment extends to a recording endpoint in the linear space by taking $u_6=u_5$ and $u_7=u_6+b$. The first equality says the initial e coefficient vanishes. Complement identification gives 32 states. The reachable set omits only d. Adding a fixed odd coloring with this extension pairs the 32 states into 16 disjoint pairs. Removing one state leaves at least 15 witnesses to the ambiguity.

The largest such partition admits $3\times3=9$ edges. **Ten distinct edges guarantee recovery.** The bound is attained on a single schedule.

    K A K B e K A e K B K C e K B e K C K
    45  05  15  12  24  02  03  13  34

All nine edges cross the partition $\{0,1,4\}$ and $\{2,3,5\}$. Append A K. The tenth edge 35 breaks the ambiguity. These are bounds on distinct comparisons, regardless of how many turns repeat a comparison.

A chosen schedule can succeed much sooner. K e K produces the triangle 45, 05, 04. Adding its three answers cancels every mobile mark twice, leaving $b=p_0+p_1+p_3$. For A and A+d the visible strings are 0111 and 0110. Any odd cycle gives the same cancellation. In independent uniform rounds, each disjoint pair of rounds has probability $1/100$ of ending the first round with K e and starting the second with K. Since $b$ is invariant, this bounds the probability of failure to recover after $r$ rounds by $(99/100)^{\lfloor r/2\rfloor}$.

### Why every fixed round still fails at recovery

The five swaps form a tree on six positions. In any order, each new edge connects different components of the preceding forest, so its transposition merges two permutation cycles. The full round is a six-cycle. Positions 4 and 5 are neighbors in that cycle because only K and e touch 4 and only e touches 5. Depending on their order either 4 moves to 5 or 5 moves to 4. Only K changes the observed pair within a round, so the observed edges over repeated rounds are exactly the translates of 45 around the six-cycle. Its alternating coloring splits the positions three against three. That is a permanent ambiguity even though the two chosen histories have diverged.

## 4. Checks and scope

[Lean source](Encounter.lean) proves the prefix criterion, conservation of the original bit, commuting cancellation and the coloring criterion. The counting, schedule and probability arguments above are written proofs. The [finite checker](study.py) verifies the swap representation on all 64 joint states, tests all 32,768 sets of comparisons against endpoint collisions, and enumerates periodic schedules to their permutation return. The sets include ones that cannot occur as complete walks starting at 45.

| Repeating schedule | Always blind | Visible effect with ambiguity | Recovers the old bit |
|---|---:|---:|---:|
| One fixed round, 120 orders | 0 | 120 | 0 |
| Two fixed rounds, 14,400 ordered choices | 3,600 | 5,184 | 5,616 |

Run `bash check.sh /Users/will/Developer/obelisk-v6` here with the built checkout and Obelisk Local installed in the adjacent studies workspace. It checks Lean and regenerates the [five native recovery requests and replies](recovery.json). The [verification log](check.log) includes the checkout revision and axiom reports. Run `node test.cjs` with Playwright and Chrome available for the [replay checks](browser.log).

The reading protocol assumes access to the answer sequence. A forced effect establishes that stored history enters a present comparison. Decoding the sequence internally, certifying continuous integrity and explaining conscious experience each require further argument.
