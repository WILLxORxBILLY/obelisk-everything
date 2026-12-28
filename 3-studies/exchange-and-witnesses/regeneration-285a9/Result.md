# How local growth turns private information into a survival condition

[Interactive experiment](Index.html) · [Exact dictionary and charges](Dictionary.md) · [Lean calculation](proof/Delay.lean) · [Results](data/erased.json)

**Construction and theorem.** Two identical sites grow a ladder. At an unbounded sequence of ordinary moments the system has L vertical contacts. Blocking any one of them for one update eventually empties both rows. There is also a stronger, independent result. At each such moment erase arbitrary subsets of the two rows' private payloads. Growth continues forever exactly when the erased subsets coincide. The system never reads the opposing payload. The physical event that detects a discrepancy is a newborn site finding empty space across from it.

The instance is deliberately engineered. It establishes existence under explicit costs. The ordinary seed generates all the sites, carries, extensions and occasions for failure. The investigator selects a fault only for a counterfactual test. The intact history contains no spontaneously generated faults. Loss of synchronization is lethal by design. This does not establish that selection finds the rule, that a lineage learns an equality test or that growing systems in general must acquire these dependencies.

![Erasing equal numbers at different sites](figures/loss.png)

## 1. Freeze the object and its intervention

The space is an unbounded oriented ladder, with left, right and opposite neighbors. A site is vacant or has four bits. In order they are payload b, incoming carry c, root flag l and tip flag t. A seed is two opposite sites, each (0,1,1,1), surrounded by vacuum. All sites use one synchronous law. The two rows are interchangeable. The flags and handedness are supplied. No coordinate, length, age, global parity or external scheduler choice enters the local function. Synchrony supplies a shared round structure.

Let m be presence, v opposing presence, p and r left and right presence. Evaluate old fields simultaneously. Vacant sites supply zeros. With juxtaposition for AND, the local rule is

\[
s=mv(l\lor p)(t\lor r),\quad f=bc,\quad g=stf .
\]

A surviving site writes \(b'=b\oplus c,\ c'=l\lor f_{\rm left},\ l'=l,\ t'=t\oplus g\). A site with s zero disappears. A growth signal g writes a newborn (0,1,0,1) into the vacant position immediately to the right. On the stated initial states and all analyzed interventions, the tip is always the last cell if present. No competing writes occur. For a total law on malformed inputs one can ignore growth into previously occupied space. No theorem uses malformed states. The code assumes the specified domain. The encoding in [world.py](src/world.py) packs columns in integers with bit zero at the root. Its `mode='blind'` is the presence-only rule. The default mode is the earlier explicit comparator.

A blocked bond sets v to zero for the two participants for one round. It leaves every other old field untouched. A payload erasure sets specified ones to zero before one update, preserving carries, flags and contacts. A cut joins two whole aligned rows of equal length, retaining their private data and flags. Only the third intervention brings in a row from another history. Live means never empty with unbounded extensions. On these domains the alternative to living forever is reaching literal vacuum in finite time.

## 2. Reduce survival to isolated extension times

Run each proper row in isolation with vertical permission always granted. A proper width L row occupies positions 0 through L−1, with only the first root, only the last tip and root carry one. If the two extension schedules are identical, the actual system follows both isolated trajectories by induction. Private fields can differ. If their first different extension occurs at step d from width J, one row has J+1 sites and its partner J.

The new tip is unsupported. At d+1 it disappears, leaving a length J row with no tip. The former tip already gave up its flag. Starting at d+2 this row loses one rightmost site per round. The other row cannot heal it. More explicitly, after r rounds from d, for 1 ≤ r ≤ J+1, the damaged row has length J+1−r. Its partner still covers the preceding surviving prefix. Inductively, the partner retains at least that prefix because it had support there one round earlier and its previous right edge was either protected or farther out. For r ≥ 2 it retains the entire preceding damaged prefix of length J+2−r, possibly plus one last newborn. Once the damaged row empties the partner follows in one more step. Thus

\[
\boxed{\text{first unequal extension at }d\ \Longrightarrow\ \text{vacuum at }d+J+2.}
\]

A blocked bond on the ordinary orbit is even simpler. Both rows lose that column. No interior site has a tip flag capable of rebuilding the hole. The left fragment erodes right to left. The right fragment has no root and erodes left to right at speed one. Its far tip can advance by at most one site every two rounds, because a newborn has b zero. This proves a bound of 2L+1 rounds, including a possible last extension during the block. The same argument works for several simultaneous holes. This establishes the required single-event deletion property with L events present **simultaneously**, rather than counting past repetitions of one event.

The schedule reduction extends to any paired interval process that follows its isolated dynamics under full support, grows without bound, and irreversibly erodes after the first unilateral birth. Under these assumptions the minimum record for arbitrary partner tests is precisely the equivalence class of the isolated extension stream. The arithmetic below solves that equivalence for this law.

## 3. Derive the schedule from the gates

In an isolated supported row extend b and c by zeros to the right. At every column

\[
 b_i(t+1)+2c_{i+1}(t+1)=b_i(t)+c_i(t),\qquad c_0(t)=1 .
\]

Write \(B=\sum 2^i b_i,\ C=\sum 2^i c_i,\ U=B+C\). Summing gives \(U'=U+1\). Thus U equals time plus one along the original orbit. U is a derived integer, never stored in a separate clock. Let \(P_i(t)=\sum_{r=1}^t c_i(r)\) count arrivals after initialization, and \(I(j,d)=\sum_{u=0}^{d-1}2^u[b_{j+u}(0)+c_{j+u}(0)]\). Telescoping one column and using the one-bit remainder b gives

\[
 P_{i+1}(s+1)=\left\lfloor{b_i(0)+c_i(0)+P_i(s)\over2}\right\rfloor .
\]

Iteration gives the exact identity

\[
\boxed{P_{j+d}(s+d)=\left\lfloor{I(j,d)+P_j(s)\over2^d}\right\rfloor .}
\]

[Lean verifies the recurrence, diagonal identity, early threshold, root specialization, erased growth criterion, separation and abstract recovery lemma](proof/Delay.lean). [Axiom report](proof/lean.log). The spatial erosion argument and enumeration of classes in this document are mathematical proofs outside Lean.

The first arrival at position k beyond the current row is its birth. For \(k\ge L\), \(P_k(s+k)=\lfloor(U+s)/2^k\rfloor\). For \(t<k\), arrivals by t require \(I(k-t,t)\ge2^t\). If \(U<2^k\), this is impossible, so birth is at \(2^k+k-U\). In particular every proper row grows without bound. From the seed \(U=1\), column \(i\ge1\) is born at \(2^i+i-1\). Its subsequent carry arrivals have spacing \(2^i\). Counting pulses through the preceding round gives \(b_i(t)=\lfloor\max(0,t-i)/2^i\rfloor\bmod 2\), also valid at the root.

## 4. The in-place test

At \(t=2^L-1\) exactly L columns exist. For every \(0\le i<L\), \(1+i\le2^i\), so the payload formula has odd quotient \(2^{L-i}-1\). Therefore \(B=2^L-1\) and conservation gives C=1. These special moments need no preparation, reset or externally delivered bits.

For an erasure set X let \(x=\sum_{i\in X}2^i\). Then \(U=2^L-x\). All upper segments excluding the root have only payload digits. They cannot overflow before L rounds even for x=0. Hence the first extension is at L+x. Two copies with equal masks have identical states and continue growing. Different masks produce distinct integers and trigger the erosion lemma. Exactly

\[
\boxed{\mathrm{Live}(X,Y)=[X=Y],\qquad
 D(X,Y)=2L+2+\min(x,y)\quad(X\ne Y).}
\]

This identifies the mechanism behind the one-bit answer. A one-sided erasure at any single site kills the pair. Erasing the same site on both sides preserves growth. Erasing different sites on both sides kills the pair even when each loses one bit. Erasing all payloads from both rails simultaneously preserves the existing structure and its root drive. It does not restore the lost data.

The comparison matrix is the identity of order \(2^L\). Equal records must give equal answers for every partner. Given unequal X and X', partner X separates them. Thus every deterministic record passed from one whole row to an arbitrary partner decoder has at least \(2^L\) values and L fixed-length bits suffice. The L coordinate agreement predicates are each necessary if these are the allowed sensors. A different task, selecting only whole-mask yes/no equality queries nonadaptively, needs \(2^L-1\) queries, since two unqueried masks would be indistinguishable. A final yes/no verdict takes one bit. These costs answer different questions. The organism itself pays for two physical rows and elapsed time.

## 5. The full disturbed-state quotient

Set \(A=2^L\). There are \(A^2/2\) proper private rows at fixed width because B is arbitrary and C odd. Let d denote the first extension delay. All later births at sites \(k\ge L+1\) occur at \(2^k+k-U\) since \(U\le 2A-2\). Therefore

\[
\boxed{\text{minimum sufficient partner record }=(U,d)\text{ up to recoding}.}
\]

Equality of the pair predicts the full schedule. If d differs, the first birth separates the rows. If d agrees but U differs, their second births separate them. Self-pairing proves necessity. The tuple itself is an easy encoding. Its two coordinates need not be stored independently.

For \(1\le U<A\) every total is attainable and d=A+L−U. For U=A, d=L. For \(U=A+e>A\), the first overflow by time \(d=L-k<L\) is decided by the high digits starting at k. The truncation of B and C above or at k must sum to at least A, while the truncation starting at k+1 is at most \(A-2^{k+1}\). The two discarded low parts there sum to at most \(2(2^{k+1}-1)\). As C is odd, this gives \(1\le e\le2^{k+1}-2\). Conversely take \(B=A-2^k+b,\ C=2^k+c\), \(0\le b,c<2^k\), c odd, b+c=e. Every integer in that interval is available by choosing c=1 for small e or \(2^k-1\) for large e. This realizes the first overflow at exactly L−k. The total count is

\[
\boxed{K_L=A+\sum_{k=1}^{L-1}(2^{k+1}-2)=3\cdot2^L-2L-2.}
\]

For example at width three take (B,C) equal to (2,7), (6,3) and (4,5). All have U=9. Their delays are 2, 2 and 1. The first two live together. The last paired with either dies at round six. A total alone can fail. A delay alone can also fail, e.g. (4,5) and (5,5) have d=1 and different second birth times.

![Explicit alternative partners](figures/encounter.png)

## 6. The natural orbit and finite observation

Without altering any payloads there are \(M=2^{L-1}+1\) natural ages at width L, beginning at \(t_0=2^{L-1}+L-2\). The next extension for relative age i occurs in M−i rounds. Joining i and j gives extinction at \(M-\max(i,j)+L+2\) for unequal ages. The exact number of distinct rows of the matrix reporting **still occupied** at integer horizon H is

\[
K_L(H)=\min(M,\ 1+\max(0,H-L-2)).
\]

The ages with delay at most H−L−2 have a singleton diagonal each. All slower ages form one solid square, hence one remaining profile unless that set is empty. The last off-diagonal vanishes at H=M+L+1. This gives an exact exchange rate between observing time and identifying survival distinctions. At width eight, 14,891 of 16,641 pairings still have cells at round 17. Only 129 last indefinitely.

![Horizon and resolution](figures/resolution.png)

![Growth and three different domains](figures/cost.png)

[Verification, matched controls, limitations and charges](Audit.md)
