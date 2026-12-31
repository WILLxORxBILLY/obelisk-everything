# One junction, two tours

[Interactive traversal](topology.html) · [40 · Proof of the topological reduction and all chain lengths](REPORT-40.md) · [41 · Binding, occurrence and receipts](REPORT-41.md) · [Previous causal results](CAUSAL.md)

**A single leaf can make a global tour necessary.** A reversible rule on incoming darts that reaches a particular leaf from every start has exactly one orbit. Even without assuming a finite graph, the whole dart state space is then finite. Under a live binding of site 1 to the leaf edge, a demand about just this one recipient imposes the entire traversal problem. This says what would happen under continued application of an installed rule. It supplies no activation, orientation or physical address.

![The exceptional edge in the four-link construction](evidence/top-graph.svg)

## Reuse the result

* For any finite connected reversible move graph with distinct paired darts and at least one edge, let $F$ count service orbits, $k$ the total excess cycles of the local exit permutations and $\xi$ the minimum number of odd-edge components outside a spanning tree. Then $F+k\ge1+\xi$. Both extremes $(1+\xi,0)$ and $(1,\xi)$ are attainable. From any table the exact distance to one tour is $F-1$ same-junction exchanges when local splits are allowed. [Proof and incidence conventions](REPORT-40.md)
* The signed chain has $\xi=0$ at one and two links and $\xi=1$ thereafter. The supplied construction leaves 4–5 as the **only** odd component. At 4 exchange destinations of arrivals 2 and 5. A rule invariant under sign complement cannot succeed for $n\ge3$. The implementation pays for a calibrated comparison and the exit circuit. [Signed tree and routing code](topology/tours.py)
* On a projected orbit of length $L$ with independent live sites toggled at assigned commits, the full period is $L$ if every address occurs evenly, otherwise $2L$. Every required address must be paid on every reachable orbit. At six links this gives periods 116 and 332 before repair and 224 afterwards. [Native traces before](topology/cyclic.json) · [After](topology/repaired.json)
* A trusted one-change tap can identify the site. The fixed-linear price for all rank-eight positive actors at all sites is ten bits. Calibration to the installed actor at each site reduces it to six. Redirect both tap and actuator to an equal-profile substitute and the entire presented trace can be duplicated forever. [Exact conditions and paired models](REPORT-41.md)

## Read the plates

Open [topology.html](topology.html) locally. The cursor counts completed steps from the start of the selected orbit. The diagram highlights the **next** turn. Changing the wiring preserves the selected incoming dart and reindexes it from the beginning of its new orbit. Each change of orbit begins a new experiment with the bank prepared at that orbit's start. The site grid shows evidence through the selected cut, with the latest receipt computed from the last completed step. The final panel compares three native controls with the empty run.

| Cyclic exit order | After the two destinations exchange |
|---|---|
| ![Junction before](evidence/top-junction.svg) | ![Junction after](evidence/top-split.svg) |
| ![Two tours](evidence/top-rings.svg) | ![One tour](evidence/top-joined.svg) |

The six-link installation has 112 undirected edges and 63 addresses. The unrepaired 166-step lap leaves 20 sites displaced. The repaired tour makes 126 payments and ends with zero net difference.

![The 166-step orbit](evidence/top-bank.svg)

![The repaired orbit](evidence/top-restored.svg)

Address 4 and its substitute start equal. An inner reading of the intended site detects substitution, while either the presented value alone or an inspection after undo can miss it.

![Bound tap during the substitution](evidence/top-shadow.svg)

## Replay and scope

From `new/relational-origin` with Python 3.12, Lean 4.15.0 and `B` pointing at the absolute path of the native executable, run

```sh
bash topology/replay.sh --visual
```

Use `LEAN415` for an absolute Lean path. The [bundle builder](direction/bundle.py) exports the committed strand and both pinned interpreter source trees. See `START.md` in the archive for the Cargo build. The visual pass requires Python Playwright and Chromium. Omit `--visual` to skip only the browser checks. The interactive file itself is offline. No replay step edits the source or needs to push.

| Evidence | What it checks |
|---|---|
| [Service](topology/Service.lean) · [dependencies](evidence/top-Service.txt) | Cutting and joining traversals and the double-cover parity calculation |
| [Cotree](topology/Cotree.lean) · [dependencies](evidence/top-Cotree.txt) | First descent, suffix relation, exchange and corner formulas on arbitrary words |
| [Leaf](topology/Leaf.lean) · [dependencies](evidence/top-Leaf.txt) | All-start leaf service forces a bounded single orbit under injection |
| [Adapter](topology/Adapter.lean) · [dependencies](evidence/top-Adapter.txt) | Reversible toggles, lap parity, capture and erasure |
| [Graph audit](evidence/top-general.txt) · [chain tests](evidence/top-tours.txt) | All connected labelled simple graphs on 2–5 vertices, all rotations there, all unrestricted tables through 4, chain tours through 12 and tree witnesses through 16 |
| [Chart and bank](evidence/top-bank.txt) · [native](evidence/top-native.txt) · [negative controls](evidence/top-flips.txt) | Sparse population, every outgoing transition on the two six-link installations, three alternative wirings and 27 isolated judgment reversals |
| [Atlas regression](evidence/top-visual.txt) | Eight vector plates, all displayed orbits, two laps of every six-link trace and three viewport widths |

The full alternating-form proof and the graph component argument are written mathematics. The Lean modules establish the indicated lemmas. The native checks establish conditional value transitions under the specified loading and feedback interface. The host issues the calls. A native expression evaluation by itself establishes neither physical attachment to a named recipient nor perpetual execution.
