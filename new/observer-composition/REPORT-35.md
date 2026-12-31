# 35 · A joint register that moves the reader

[Controller](REPORT-33.md) · [Acquisition and evidence](REPORT-34.md) · [Codec proof and costs](internal/code/README.md) · [Independent audit](internal/code/audit.py) · [Integrated native graphs](internal/physical.py)

## 1 · Acquisition–certification–realization theorem

Take the fixed specimen and evidence contract of 34. Reuse disconnects the specimen and the delivered transcript. A request supplies one actor $a$, a current payload $x$ and two writable XOR destinations $s,r$. Require under a **single** program
\[
 (B,Q,a,x,s,r)\ \longmapsto\
 (B,Q\circ T_a,a,T_a x,s+B(a,x),r+Q(x)).
\]
Permit every legal repeated request, either direction and separate fresh inputs at the boundary. The decoder can be asked about every $x$ in the same chart. All payloads sharing a reader must be transported together or receive their own references. If the original chart is still needed after an unannounced change, it must be retained or recovered with the commands. A claim that this one slot also retains the original chart would be false.

**Theorem.** The exact persistent binary width for this service is 9 in rank four and $\binom n2+n-2$ for every even $n\ge6$. The minimum simultaneous alphabet of the pure initialized binary service is three in the common fixed-word model. These bounds hold together. In ranks four and six the installed cut is reachable at the optimal signed scalar price with the named interface below and a single law-independent network. Its polar-only variant reaches exactly $2m$ genuine contacts for a stand-alone positive proof. An activation obligation remains. Arbitrary additional observation of the underlying physical reference need not fit this width.

**Necessity.** Distinct pairs give different answers to some common request. If the laws differ test a basis pairing. If the role functions differ choose a separating payload. Any shared code would give a false result. Hence $LC$ states are required in the notation of 34. With $D=N+n$, the fraction $L/2^N$ exceeds $1/4$ by the product in 30, and for $n\ge6$ is at most $7/16$. Also $1/2<C/2^n\le9/16$. Thus $2^{D-3}<LC<2^{D-2}$. At rank six the exact product is $13,888\cdot36=499,968$. [Lean arithmetic](internal/code/Width.lean). For the alphabet, hold the code and statuses fixed and allow the rectangle of requests with actors $0,a$ and targets $0,x$ where $B(a,x)=1$. One output bit has odd parity over this rectangle. [29](REPORT-29.md) excludes that for any binary-peak program with separately loaded inputs. This lower bound is for the service with arbitrary commands. One preselected junction word is a smaller domain.

**Coding.** Split off hyperbolic pairs in fixed order. Record the first nonzero row of length $d-1$ at each remaining dimension $d>2$ and $d-2$ unrestricted partner entries after selecting the first set position. The last two-plane requires no law bit. This gives $N-1$ law bits, including the indispensable nonzero three-bit row $S$ at dimension four. Transform the role coefficients by the same shear and its quadratic correction. In normalized pairs write $u_i=Q(p_i),v_i=Q(c_i)$. The plus promise says $u\cdot v=0$.

When $u\ne0$, swap the first selected position into position zero and omit the resulting first $v$ bit. The other bits determine it. When $u=0$ and the omitted bit is zero use the same layout. In the remaining case write zero in place of $S$ and put its original three bits in the beginning of the $u$ field, filling the rest with zeros. This is legal precisely because $t\ge3$. Decode this exceptional case by the zero law row itself. No extra flag or indexing advice crosses the cut. Retain all four normalized chart bits in rank four. [Actual compressor](internal/code/pair.py) · [three-bit proof](internal/code/Concrete.lean) · [general retraction](internal/code/Chart.lean). At rank six exactly 55,552 pairs occupy this exceptional region.

**Realization.** Transport of every possible payload means $Q'(T_a x)=Q(x)$ for all $x$. Since $T_a$ is an involution the only reader is $Q'=Q\circ T_a$. In the original coordinates,
\[
 q'_i=q_i+(1+Q(a))B(a,e_i).
\]
The actual processor computes the transformed address in the normalized frame. Both status additions are invariant on reversal. With a clean auxiliary bank compute the XOR difference of current and required writable values, toggle the writable bank, then recompute the same difference to clear the auxiliary bank. Each Boolean product is written only on a prepared blank and reversed on its image. Every elementary word therefore stays within the three-value bound of [29](REPORT-29.md). This proves preservation of the one realization relation under all subsequent commands. The [full derivation](internal/code/README.md) covers the shear, explicit coordinates, roles, re-encoding, inverse and routing. It uses no lookup indexed by the unknown pair.

## 2 · How the acquisition is connected

Install $H\perp U\perp(J+J^*)$. The plus sign in the last block denotes a paired extension with $n+1$ base addresses $c,t_i$ and their dual names. Set the base comparisons $[c,t_i]=q_i$ and all other distinct base entries zero. The dual block is isotropic with identity pairing to the base. This is a nondegenerate extension regardless of $q$. Its calibrated binding to the original chart is an **input premise**. A law with an independent untrusted reference can be detected only by additional trusted checks. No sign or promise test here audits a dishonest device.

Use the static switch of 33 for the law. For each axis use it again with left $c$ and right $t_i$. A hit now needs the return hook $t_i+c$. Put the axis reading in the role tape and copy to the raw installer. The bank uses $3n+6$ physical names including the four controller names. The [native header](internal/physical.py) forms the two mixed banks and role hooks at setup. The two unknown components are never supplied as bits to the decision circuit. Each actual program consists of the same list of slot pairs across all laws and charts at its rank. A role call costs 57 turns including the copied input to the installer. The signed controller takes only the first $N-1$ steps of the shifted scalar program. It keeps all successful and unsuccessful replies. The longer controller separately attains the full polar evidence goal before touching $J$.

| Resource | 4 signed | 4 staged | 6 signed | 6 staged |
|---|---:|---:|---:|---:|
| Law contacts + role contacts | 5 + 4 | 8 + 4 | 14 + 6 | 24 + 6 |
| Profile additions + setup turns | 51 + 1 | 51 + 1 | 197 + 1 | 197 + 1 |
| All turns through raw law | 1,965 | 4,140 | 43,699 | 90,871 |
| Role turns | 228 | 228 | 342 | 342 |
| Install and clear raw packet | 3,168 | 3,168 | 14,892 | 14,892 |
| Acquisition and installation, excluding setup | **5,361** | **7,536** | **58,933** | **106,105** |
| Delivered private labelled tape, bits | 54 | 84 | 202 | 342 |
| Persistent operator bits | 9 | 9 | 19 | 19 |
| Acquisition slot reservation | 289 | 388 | 2,297 | 4,097 |
| Maximum law-stage range on any slot | 4 | 8 | 43 | 44 |
| Maximum outside both buses in law stage | 3 | 3 | 21 | 21 |
| Maximum role-stage range | 2 | 2 | 2 | 2 |

[Full machine ledger](internal/net.json) · [Bit-parallel verification](internal/verify_net.py). Slot counts include the controller constants, hooks, tape, work, installer reserve and code. The basis names and ability to prepare duplicate blanks are separately supplied. Reserve up to $3n+6$ coordinates per slot with the direct representation. Add a transient pure-profile setup bank of $2^n-1$ slots plus the 9 tag if all intermediate sums are retained. On the declared direct interconnect no transport instruction is implicit. The selector scans and bus return instructions are part of the count. A price for wire length needs an actual placement. Serial position fields or one-shot causal control are charged separately in 33.

The tape has $2n+2$ bits per polar request and $n$ axis roles in a public order. It stores the two addresses, actual reply, and a computed positive-selection bit. A recipient given only the selected positives can check the proof by ignoring every unselected row. Handing over the full tape exposes more than the minimal proof. A confidential projection would require a separate output interface. The narrower operating cut assumes the handed-off tape and original inputs cannot be consulted. If the same device must retain them literally, add their actual resource use. The code and the tape are correlated, so summing their widths need not give an information lower bound.

| Pure service | Rank four | Rank six |
|---|---:|---:|
| Reserved rail slots | 109 | 292 |
| Prepared work excluding code, actor, payload and flags | 90 | 259 |
| Issued turns per command | 4,676 | 13,652 |
| Live status outputs | 2 | 2 |

Three additional fixed actors are required. The [service ledger](internal/code/ledger.json) also prices a line layout with adjacent swaps. Externally duplicating $k$ binary inputs to blanks costs $7k$ turns with the identified copy word. A move costs $14k$. The experiment takes ownership of its input and output banks. The initialized destinations are charged even when the input value is zero. [Independent symbolic verification](internal/code/audit.py) covers every legal pair, actor, target and both old status bits including all work restoration. This is 286,720 and 8,191,475,712 cases respectively. It verifies the packed code and service. The finite acquisition network is verified by a separate literal replay over all laws and independently over every axis label vector in the orthogonal role phase.

## 3 · A join with the same law, payload **and current chart**

Execute the original two histories on the standard comparison, starting at 10 and with axis mask 0. The incoming actors are actually loaded. At the intermediate position write the low target bit to a prepared 1 rail. At the common terminal position release both actor banks. Reconstruct the actors on two blank output banks using the one surviving history bit, newest first. The final inverse copy clears that bit. The address and target are updated in place by the same service each time.

| First then second | Intermediate target | Intermediate chart mask | Joint target | Joint chart mask | First undo |
|---|---:|---:|---:|---:|---:|
| 1 then 4 | 11 | 2 | 15 | 10 | 4 |
| 4 then 1 | 14 | 8 | 15 | 10 | 1 |

The payload role stays zero and both hits are true. The current chart agrees because the two transports commute. Its rank-six code at the join is 147,457 on **both** rows. Consequently no continuation consulting just the current operational pair and payload can supply the required undo. At least one further bit is necessary, and the actual capture attains it. The middle is a chart-relative distinction in the history, independent of the number of current chart codes. Historical expressions are neither supplied nor regenerated from the common outer line. [Actual source generator and probes](internal/physical.py) · [Source hashes and snapshots](internal/native.json).

The full staged graph issues 26,280 or 160,753 turns, plus one setup turn. Four calls, a seven-turn capture, 26 turns for the two returned commands and a seven-turn clearance extend the installed prefix. Reserve 417 or 4,136 slots including the two command inputs, initial target, two output banks, eight status rails and one mark. The flat serial instruction stream takes 473,040 or 4,179,578 address bits and a 15- or 18-bit position field. The first two native runs at each rank use both orders. A further full signed acquisition on the dense polar law checks a different chart. All audit readbacks are counted separately and cannot affect any turn.

## 4 · Which reader must come back?

[Origin 31](internal/peer/Origin31.md) distinguishes the operational refinement from the physical representative $f+d+\tau e$ of a reference in a lifted space. All tags ignore $\tau$. The word $1,4,5$ toggles it on the standard fixture and returns the other operational data. This is a genuine collision if restoration of the physical reader is observable. A demand to retain both representatives therefore doubles the population, requiring exactly 10 and 20 bits. [Native loop](internal/code/Loop.obl) · [Extended implementation](internal/code/lift.py). The additional bit has to be acquired or supplied at the boundary. The original two question types cannot distinguish it.

[Origin 33](internal/peer/Origin33.md) prices recovery of whole trees of typed occurrences. Its 45- and 192-bit prices concern recursive splits with different intermediate alphabets. Here the pair register carries no occurrence tree, and even perfect transport never authenticates historical encounters. This is why the one-bit junction witness survives exact joint installation.
