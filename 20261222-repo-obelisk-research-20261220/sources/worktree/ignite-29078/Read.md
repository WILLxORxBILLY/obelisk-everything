# The contact that changes the receiver

[Interactive graph](View.html) · [Constructor](ring.py) · [Full searches](audit.log) · [Native tests](native.log) · [Lean](Gate.lean) · [Core receipt](Causal.out.json)

## Scope

The [earlier session](file:///Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T16-42-13-01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.jsonl#L9043) links the [moving center](../participation-trace/center/README.md), which used a fitted walk-count selector. The [later session](file:///Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T16-42-13-01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.jsonl#L11199) obtained the [odd-run family](../seam-29078/Read.md) with H–T₁ preinstalled and a selectable route. Use only the [original predicate](../participation-trace/selector/Probe.lean#L173). A send a→b requires adjacency, a leaf at b and precisely one common neighbor of lower degree than a. It flips b's edges to all neighbors of a except b. No retesting condition is added to that write. A run follows available sends until none remain. No waiting event, priority, vertex names in the rule, fairness or random choice is used.

**Exact old target obstruction.** A legal receiver retains its leaf. The sender cannot be that leaf, which has no common neighbor with its sole neighbor. The leaf also cannot be adjacent to the sender. Hence the last receiver of a graph with only one leaf at D must be D. In the old prepared graph, deleting D and its leaf leaves a fixed induced graph of minimum degree at least two. A predecessor by a send to D has that same induced graph, with the same leaf. D still touches both leaf and sender. Induct backward. H–T₁ could never have been absent on a path into that exact graph. Even starting there, the U and V options can avoid H indefinitely.

**Construction.** For every n≥5, a different connected simple graph with 6n+36 vertices, no H–T₁ edge, and the original n-ring incidence forces A→T₁, H→D, V₁→D, V₀→D. The rest of its entire legal transition graph is the odd-run family of length m=n−3. We replace the old U ring by a trigger and degree-setting vertices. No claim of a minimal graph. D and T₁ are the only vertices with a leaf neighbor, both checked each step. This removes the fixed choice of receiver while retaining prepared structure.

## Construction by edges

Write T=T₁. Start with the following edges, each listed once.

    D–L  T–M  D–H  T–A  A–H  T–B  A–B  A–J  A–K  B–J  B–K  J–K
    T–C  C–H  T–E  E–V₀  D–V₀  D–Vₙ₋₁

Include a cycle V₀,…,Vₙ₋₁, all adjacent to H. Each Tᵢ for i=1,…,n−1 touches V₀ and Vᵢ. Add three new mutually adjacent vertices each touching H. To set degrees below, count neighbors excluding D. For a group of r vertices of equal current degree e and desired degree d, add d−e new vertices each joined to the whole group. Add d−r further new vertices each joined to all d−e new vertices. Use fresh vertices per group. Apply to

| Group | e | d |
|---|---:|---:|
| V₁ through Vₙ₋₁ | 4 | n+5 |
| V₀ | n+2 | n+7 |
| T₂ | 2 | n+5 |

The first new layer ties its group in degree excluding D. The second layer never touches D or T. A first-layer vertex touching D therefore has no lower shared neighbor with D, since any active group member has the same full degree as it. A second-layer vertex cannot be the first to break this condition. None of these vertices is a leaf. Throughout the construction L and M alone have degree one. All degrees quoted below include D unless explicitly excluded.

## Why those four moves are forced

1. Initially A has degree 5. Its only lower shared neighbor with T is B of degree 4. For the other contacts into T, B sees only the higher A, V₀ sees at least V₁ and E below it, and the others see no lower shared neighbor. Into D, V₀ sees H and Vₙ₋₁ below it. Those two are tied at n+6 and neither qualifies. Thus A→T alone fires. Its entire write removes T–B and adds T–H, T–J, T–K.
2. A now sees two lower shared neighbors J,K. H has gained exactly one degree, from n+6 to n+7. Its common neighbors with D are V₀ of degree n+8 and Vₙ₋₁ of degree n+6. Exactly the latter is lower. V₀ still sees two lower neighbors and Vₙ₋₁ sees none. Thus H→D alone fires. Removing just T–H after step one instead gives a dead end. Across all 16 interventions varying T's links with B,H,J,K and fixing every other edge, H→D is legal iff T–H is on. A→T is legal iff exactly one of T–B, T–J, T–K is on. The three potential lower neighbors are mutually adjacent and tie whenever jointly present. No other move qualifies. Thus the first write flips one of three into two of three while raising H above its tie.
3. H toggles D's contacts to A,C,T, the extra triangle and the entire V ring. Only V₁,…,Vₙ₋₂ among the V movers now touch D, and only T₁ among the T helpers. V₁ sees its lower helper T, with full degree 10 versus V₁'s n+6. Every other active V mover lacks a lower active helper. H sees multiple lower contacts. T sees A and C below it. Thus V₁→D alone fires.
4. V₁ toggles V₀,V₂,T,H and its first degree layer at D. Only V₀ has precisely one lower common neighbor, V₁. Thus V₀→D alone fires. It toggles V₁,Vₙ₋₁,H,E, every T helper and its own first degree layer at D.

**Excluding competing moves throughout.** At T after the first send, H always sees A and C below it, V₀ always sees E and V₁ below it, and A sees J and K. J and K tie. Their other shared neighbor A is higher. The low connectors C and E cannot qualify. V₁ sees higher V₀ and H. When D touches both V₁ and T it has degree n+6, tied with V₁. If D touches T as a potential sender it sees at least A and C below it. At D after H acts, A and C have no lower shared neighbor, the extra triangle members tie, and H and T each see A and C below them whenever active. E has only higher common neighbors. After V₀ acts it retains E,T and T₂ below it. T₂ ties V₂ when both are active and V₀ is higher. Every Tᵢ for i≥3 has only higher potential common neighbors. V₁ stays off. V₂ may be toggled but has no lower active neighbor. This verifies that the only remaining possibilities are the path moves below. It also closes the preceding checks by induction through every path choice.

## Full future, with no excluded sends

Immediately after step four every mover V₃ through Vₙ₋₁ is on at D with its own lower helper. Each sees only equal or higher other neighbors when they are active. A fired mover loses its own helper. No other remaining mover writes that helper. Its two adjacent movers, if present on the path, toggle its D contact. With missing end bits set to zero the exact rule is

    eligible(i) = (sᵢ=0) AND (sᵢ₋₁=sᵢ₊₁),    sᵢ records whether i fired.

Each send sets a fresh bit. XOR writes commute as final edge changes for any two legal orderings of the same set. The helper contacts recover that set. A run of r selected positions has r−1 adjacent pairs. Counting earlier neighbors at each selected position charges each pair once, and all charges must be even. Hence r is odd. Conversely choose the alternating positions including both ends of each odd run, then its remaining positions. This realizes every such string. This order is an existence proof for each possible branch, not a control protocol.

The old generating function (1+x−x²)/(1−x−2x²+x³) now counts the full post-prefix contact graph, with coefficients 1,2,3 and Aₘ=Aₘ₋₁+2Aₘ₋₂−Aₘ₋₃. Firing arbitrary subsets of alternating sites yields 2^ceil(m/2) distinct current menus because their unused members remain enabled. This is a lower bound on distinguishable futures, not just labeled graphs.

At termination every unused position has exactly one used neighbor. The used sites therefore cover the path by their radius-one neighborhoods. Every maximal run makes at least ceil(m/3) and at most m further sends. The upper bound is m−1 for even m since an even full run is impossible. The lower bound is attained by isolated selected sites three apart, starting at 2 for m=0 or 2 modulo 3 and at 1 for m=1 modulo 3 (one-based). A path does not traverse exponentially many states. The exponential is the space of available alternatives.

## Verification

Run bash replay.sh here. [audit.py](audit.py) follows singleton menus until the first choice and enumerates every continuation with the full predicate for n=5 through 17. It compares the bitset scan with the previous slower menu directly for n≤10 and for every prefix, checks the complete subset identity and computes future classes by reverse acyclic successor signatures. [native.py](native.py) specializes input adjacency and degree comparisons in Python, then generates native Boolean guards and writes for both possible receivers. The .obl results for n=5,8 are checked on every reachable state and the deletion control. [Control.obl](Control.obl) checks the intervention table. Core's finite solver replays hashed receipts on the sensor questions. [Gate.lean](Gate.lean) checks the Boolean handoff, degree threshold, neighbor parity and a counting implication. [Control.lean](Control.lean) is generated by the certifier. The all-size graph proof is written above, not kernel-verified. The interface computes the whole menu from adjacency in JavaScript. The Node test exercises every displayed size with a DOM stub.
