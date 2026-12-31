# 41 · When does a tour serve the intended recipient?

[Topological proof](REPORT-40.md) · [Bank](topology/bank.py) · [Adapter proof](topology/Adapter.lean) · [Native controller](topology/Router.obl) · [Generator and replay](topology/native.py) · [Remote sources](heads-47.tsv)

**For the installation below, from arbitrary incoming arms, one service orbit is necessary and sufficient for recurring effective service of all 63 physical addresses.** The reason for necessity is a single leaf. This converts the topological lower bound into a bound on actual service, even though the receipt forgets the direction of travel and almost all of the actor. It requires a specific coupling. Without a warranted binding, two recurrent devices can issue the same entire stream of apparent successes and disagree forever about a named recipient.

## 1 · The physical interface

For each departure $v\to b$ choose either no site or one physically routed site $i$. On a paid edge use its actual chain actor $a_i$ in a second F18 turn, on the **current** value $p_i$ of that recipient. The assignment is constant on reversal, including the actor. Supply the following independently checkable conditions.

* Each paid site has its own writable slot. Before the first call $B(a_i,p_i)=1$. No other operation changes it during service. A commit realizes the indicated chain turn and the indicated slot update together. Idle edges realize just the chain turn.
* A reader, when used, has the actual before and after values at the named slots of that same commit. No other writes, substitutions or earlier undo occur between these two cuts. A measurement of the empty difference has value zero. No reading is promised in the absence of an invocation.
* For the liveness conclusion the device continues taking forward steps of the installed transition. This is conditional run semantics. Finite prefixes are still legal in the absence of such a condition.

The first clause concerns action, the second evidence, the third continuation. A false tap does not prevent a real hit. A correct tap does not cause one.

At $n=6$ use the [spanning tree](topology/tours.py) of Report 40. Assign site $i=1,\ldots,63$ to $\{i,\mathrm{parent}(i)\}$ and leave the other 49 edges unpaid. This is the smallest chain with at least 63 undirected edges, and the smallest with 63 tree edges. At five links there are only 48 edges. The assignment is a physical fanout chosen at installation. No extra site number is put into the moving state.

Use $V=\mathbb F_2^4\oplus\mathbb F_2^4$, $Q(x,y)=x\cdot y$, with $B$ its polar form. Pack $x$ low, $y$ high. The chain uses the ordered triangle $(17,35,50)$ of charge-one vectors. Two distinct ones pair to one and sum to the third. At arm $j$, the chain changes only $u_{j+1}$, so the inverse uses exactly the same actor $u_j$. The two occurrences of an edge use the same $a_i$. The actor is fixed per site since each site has a single edge. Since $B(a_i,a_i)=0$, the site always remains live, and alternates between $p_i$ and $p_i+a_i$. This is an invariant derived from preparation. A silent initial value would stay silent forever. [Chart check](evidence/top-bank.txt) maps the first three coordinate pairs into adjacent pairs and the last hyperbolic basis to $(e+f,f)$ in the $Q_6+s+st$ chart of [Operational Geometry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry/Processor.md). It verifies all 256 charges and 65,536 additions. An isometry between value spaces supplies no physical wire.

## 2 · Exact lifted dynamics and the leaf test

Write $d=(a,v)$, $Sd=(v,b)$. Let $i(d)$ be the site attached to the **outgoing** edge, using 0 for an unpaid edge. Write $s_i$ for which of the two live presentations currently occupies slot $i$. With $e_0=0$ the full step is

$$U(d,s)=(Sd,s+e_{i(d)}),\qquad
U^{-1}(d',t)=(S^{-1}d',t+e_{i(S^{-1}d')}).$$

These bits describe the current values. No visit counter or event label is used. If a base orbit $C$ has length $L$, let $h_C=\sum_{d\in C}e_{i(d)}$ over the binary field. Then $U^L(d,s)=(d,s+h_C)$ over $C$. The least period is $L$ when $h_C=0$ and $2L$ otherwise, since the dart already needs $L$. Over that orbit there are $2^{63}$ or $2^{62}$ lifted orbits respectively if both presentations at each site are admitted independently. One dart orbit need never be transitive on all data states. [Lean](topology/Adapter.lean) checks undo, the parity formula, the restoration equivalence, two laps, and capture of a single changed slot on a duplicate-free panel.

**Coverage criterion.** Every forward infinite run from every admitted dart serves every requested site infinitely often iff each base orbit contains a departure assigned to each requested site. Forwards, a missing site stays absent by projection. Backwards, periodicity returns to each required dart and liveness makes each such contact effective. With restricted preparations use only the reachable orbits. Without fixed liveness the analogous finite test must be applied to actual changes on the full lifted cycles.

For an undirected bridge carrying a unique site, the two darts of the bridge belong to the same service orbit. A closed walk crossing the cut must return across the same edge. Thus any other orbit misses that site entirely. In this installation the only neighbor of 0 is 1, and the edge carries site 1. Requiring even this **one** site from every start forces one dart orbit. The converse for all sites follows from coverage. This is why the exact $F-1$ edit count and minimum excess $\xi=1$ apply to this much coarser service demand. If another route could pay site 1 the necessity argument would have to be redone.

**Stronger leaf theorem, without a finite-state assumption.** Let $f$ be any injective step and let $u,v$ be the two traversal states of the leaf edge in order, $f(u)=v$. Use the state of the newly traversed dart for incidence. If every starting state eventually visits $u$ or $v$, all reach $v$. In particular $f(v)$ reaches $v$, giving a positive period $k$ at $v$. If $f^m(x)=v$, choose $0\le j<k$ with $j+m\equiv0\pmod k$. Then $f^m(f^j(v))=f^m(x)$. Injectivity gives $x=f^j(v)$. Thus the entire state space is one finite cycle. The converse is immediate. [Leaf.lean](topology/Leaf.lean) proves both implications with a backward induction instead of modular arithmetic. Counting a service only on a subsequent step makes no difference under the all-starts quantifier, by starting at $f(x)$.

This pinpoints two limitations. Without injectivity, a transient path can feed a serving cycle. Without a unique pair of consecutive paying states, distinct cycles can all serve the same label. In particular on the full slot product a payment at site 1 has many realizations. Apply the leaf theorem to its **dart projection**, where the two states are unique and the update is independent of the bank. The parity theorem, separately, describes the full machine.

| Installed exits at six links | Dart period | Distinct sites | Effective changes | Empty windows | Nonzero parity coordinates | Full period |
|---|---:|---:|---:|---:|---:|---:|
| Cyclic, orbit A | 58 | 26 | 32 | 26 | 20 | 116 |
| Cyclic, orbit B | 166 | 57 | 94 | 72 | 20 | 332 |
| Repaired | 224 | 63 | 126 | 98 | 0 | 224 |

[Native first laps](evidence/top-native.txt) check all 448 transitions. Both unrepaired orbits leave the same 20 sites toggled because their union takes every edge twice. The doubled periods follow from the formula. After repair both the chain and **every** recipient return. A visit to a site and its reverse generate two equal nonzero differences. The total difference is zero. Between full tours no terminal query of those restored values can tell whether any tour ran.

## 3 · What the ten bits actually buy

The universal fixed-linear optimum is the [Blueprint 14 result and formal proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1e1a7815c643c1211d1af58f56f490e164b4544/new/blueprint-sparse/lean/README.md). Here is an independent derivation and the restriction needed to apply it. Assume a fixed linear readout of all 63 differences, no side input, and that zero or one nonzero difference occurs, with every $Q=1$ vector admissible separately at every site. A decoder must return idle or the changed site. Let $L_i$ denote the restriction to one slot.

Detection forces $\ker L_i$ to be totally singular, hence isotropic, of dimension at most four. There are $15\cdot8=120$ positive vectors. If kernel dimension is at most three, each image has at most eight preimages and there are at least 15 positive images. In dimension four the kernel $K$ equals $K^\perp$. For $v\notin K$, on $v+K$ the charge is $Q(v)+B(v,k)$, balanced because $B(v,-)$ is nonzero on $K$. Every nonzero coset therefore occurs. This gives exactly 15 positive images. Different sites require disjoint sets and zero is reserved. Thus $1+63\cdot15=946$ distinct outputs are necessary.

Identify addresses with the nonzero elements of $\mathbb F_{64}$ in polynomial basis modulo $t^6+t+1$. Embed each four-bit $y$ into the low four polynomial coefficients. Use

$$L_i(x,y)=(y,i\,y),\qquad r=\bigoplus_i L_i(p_i^{\rm after}+p_i^{\rm before}).$$

Each restriction is binary linear. For a hit, $y\ne0$, and division of the second component by the first recovers the site. The [exact computation](topology/bank.py) checks multiplication by each nonzero field element is a permutation, all 7,560 single-site possibilities and zero. There are 945 successful codes, eight possibilities per code. This is a ten-bit simultaneous release. It neither identifies arbitrary actors nor verifies the sampling premises. At address 1 actors 17 and 19 have the same code. Hits $(1,17)$ and $(2,35)$ combined imitate $(3,50)$. A silent attempted call also produces zero.

**Which lower bound transfers?** If one bank must work unchanged across all ordered embeddings of the triangle in this chart, each of its three roles can take any positive value. For any positive $a$, choose a positive $b$ pairing to one with it, and use $(a,b,a+b)$ in the required order. Existence and coverage of all three positions are exhaustively checked for all 6,720 ordered pairs. Prepare live recipients for each embedding. Every site is visited by the repaired tour. Thus the full input population really is required for this uniform bank. The proof does not require 63 linearly independent directions in an eight-dimensional chart. It requires 63 independently addressed slots.

For **one fixed installed triangle**, each edge has a known actor. Choose one set bit of its high nibble per site. XOR the site index weighted by that single difference bit over all sites. This is a fixed *six*-bit linear solution. Idle plus 63 realized addresses force six bits even nonlinearly without side data. An unrestricted nonlinear detector also reaches six on the universal population by testing nonzero per site. A known issued address changes the question again. The universal ten-bit code is used below so the readout need not depend on that calibration. The older [Blueprint 13](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4612506b8e35fbcd73c82e186bb8be203c27221f/new/blueprint-reference/REPORT-13.md) literal-tag panel has a different preparation and output contract.

## 4 · What the native run pays for

[Router.obl](topology/Router.obl) is one compiled step. [native.py](topology/native.py) generates the same body for every step of a given wiring. The interpreter receives a 64-port table with 63 named initial values and an equal-profile shadow of site 4. The first eight values $2,1,5,9,16,32,65,130$ span the chart. They remain available as references. The seven chain values, the incoming arm and the 63 live recipient values are expressions over these inputs. The first incoming arm is supplied. Further arms are derived from actual changes of the six chain targets. The test driver takes the returned values, verifies all their panel answers and reloads them as expressions. It compares the result with the graph after each step. It never selects an exit to feed the next step. This is a functional replay of named state registers. The evaluator alone supplies neither persistent mutable ports nor physical authentication.

The decoder and the table are real parts of the program. Put $e=4,f=64$, orthogonal to the triangle and paired to one. The difference $T_b(u)+u$ is $B(b,u)b$. On $m=\lambda b$ the sum of the two differences with actors $e+c$ and $c$, where $B(b,c)=1$ in the triangle, is $\lambda e$. Pulses on $e$ give Boolean XOR and, after transporting one to $f$ with $T_{e+f}$, multiplication by the same difference formula. For $w$ in the triangle plane,

$$T_{w+f}(\lambda e)+\lambda e+T_{e+f}(\lambda e)=\lambda w.$$

Thus the wired circuit recovers the signed word, activates its one incoming arm, gates the six chain turns and the 63 addressed turns, then taps the **output minus input** at each slot. All gates are compiled from the table, including its two changed destinations. The paid second turn, helper vectors, reference calibration and wiring extend the allowed operations on the bare chain. These are F18 algebraic expressions. No claim is made that every helper is a charge-one production on the chain.

At six links the unrestricted setting counts from Report 40 give 132 bits for arbitrary rotations, 242 for arbitrary permutations, or 486 bits for a direct array of arm indices. The actual straight-line body has 1,125 bindings with 891 `turn`, 2,463 `other` and 28 `compare` occurrences. The site and tap portion accounts for 189 turns and 1,388 XORs plus all 28 comparisons. These are expression counts before any simplification. They exclude the table literal, reference preparation, per-call loading, testing, retention and invocation. Ten is a release width, not the physical cost of an installation.

## 5 · The exact binding obstruction

Fix all admissible installations, histories and substitutions. An identified claim can be certified by a view precisely when equal views imply equal claim values. Necessity follows by substitution into a decoder. Sufficiency follows by assigning each attained view its common answer. For reusable evidence the same test is required after every admitted continuation, including inverse when available. This is the [Observer 36](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af835edcd5d77c8f40b5e3aa55c6f3404bbc94cd/new/observer-composition/REPORT-36.md) test applied to physical addresses. Here its two directions have explicit realizations.

Start at $8\to4$ in the repaired six-link installation. The exit is 2. Site 4 has value 9 and the acting value is 17. Supply a shadow also at 9. The last column samples only the real bank at the intermediate cut.

| Control | Real 4 | Shadow | Presented | Both after undo | Real bank code |
|---|---:|---:|---:|---:|---:|
| [Genuine](topology/Show.obl) | 24 | 9 | 24 | 9 | 65 |
| [Substitute](topology/Substitute.obl) | 9 | 24 | 24 | 9 | 0 |
| [Bypass](topology/Bypass.obl) | 9 | 9 | 9 | 9 | 0 |

[All 27 native judgments](evidence/top-flips.txt) pass, and reversing each individually rejects exactly that judgment. An actual intermediate difference at the named position distinguishes the first two rows. If the tap can also be redirected, move both actuator and tap to the shadow. Inductively the shadow in that world equals the real recipient in the first world after every step. All other recipients and darts agree. Every released reading then agrees for arbitrarily many tours, although the intended recipient never changes in the second world. The same argument covers any word or Force calculation on only these readings. One extra indistinguishable physical role suffices for this substitution. Even that role is unnecessary for a terminal ambiguity between a hit followed by its inverse and no hit.

Finally compare **no activation**, one unobserved full tour and a monitored tour. The first issues nothing. The second makes 126 real contacts yet restores the full input, including the incoming arm. The third supplies 126 nonzero and 98 zero releases while running. A retained release or count is additional state. No terminal pure function of this restored finite machine certifies a newly permanent accomplishment. Every autonomous finite bijection returns to its starting state, so any eventually permanent state predicate on its orbit already held throughout. [Integration 14](https://github.com/WILLxORxBILLY/obelisk-everything/blob/26a53edb5dbc52791f0797573d14ef69a8a0f268/new/integration/report-14/05-clock.md) charges separately for real advances and completion.

This respects the [32-word inventory](CAUSAL.md) and the [Dec 21 distinction and compression tests](REPORT-39.md). F14 fixes the equality being asked about. F15–F17 require separation and derivability on the actual alternatives. F18–F19 validate the algebra of a supplied step. F20 admits an empty trace. F21–F22 preserve what admitted continuations can distinguish. A pair of worlds giving the same available readings and opposite occurrence bits defeats Force by one lost distinction. Restoring that distinction requires access at the right cut and an authenticated relation to its address. Recurrence of the bare local words establishes neither condition.
