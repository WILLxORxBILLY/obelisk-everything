# When a record becomes an available interaction

[Interactive experiment](View.html) · [Full graph checks](proof.log) · [Future equivalence](distinguish.log) · [Lean](Witness.lean) · [Native .obl guard](Gate1.obl) · [Core](frontier.log)

## What changed

In [the earlier decomposition](../splice-29078/Read.md), naming UV as a new indivisible letter can destroy the letter partition. For example the word UV and the new letter C now agree, and deleting C alone breaks their equality. No physical change is needed. Here all comparisons use the same vertex labels and the same [legal-send predicate](../participation-trace/selector/Probe.lean#L173). The earlier [seven-participant witness](../missing-29078/Read.md) became eligible to act. Its extra action was suppressed to preserve the prescribed path. Here we follow the extra action. We use the [degree reduction](../origin-29078/Read.md) and [old ring construction](../clocks-29078/rings.py#L11).

## Exact family

Use the 3 and n rings, n ≥ 5. D is vertex 1 and its leaf is 0. For a ring of size m, call the movers X₀,…,Xₘ₋₁ and the helpers T₁,…,Tₘ₋₁. Movers form a cycle. Each Tᵢ touches X₀ and Xᵢ. In phase p, D touches movers p−1 and p modulo m, plus helpers indexed p through m−1 if p>0. Call the movers U and V respectively and use T below for the V helpers.

Add H adjacent to U₀, every V mover, and just Tₖ, with 1 ≤ k < n. Write h for the D–H bit. There are 6n pre-send configurations (i,j,h) for each attachment. The prepared adjacency is an input. No scheduled move, compulsory firing, probability or intervening graph edit is used.

With D and its leaf removed, the static degrees of U₀,U₁,U₂ are 5,3,3. Its helpers have degree 2. The degrees of V₀ and H are n+2, the other V movers have degree 4, and Tₖ has degree 3 while other helpers have degree 2. Only D has a leaf neighbor. A candidate touching D is eligible exactly when one active neighbor has smaller static degree. This works because D adds one degree to both endpoints being compared. The send toggles D's links to the sender's static neighbors. All other static edges persist.

For either ring the nonzero current mover has its own active helper, the preceding nonzero mover lacks its helper, and equal-degree neighbors do not count. Mover zero has one lower neighbor at phase zero and multiple at phase one. Helpers never qualify. The send advances the corresponding phase by toggling the two adjacent movers and the appropriate helpers. H has one lower active V neighbor at j=0, one plus Tₖ at j=1, and at least two later. U₀ contributes one unless i=2. Hence the two old sends remain available throughout, and

    U(i,j,h) = (i+1 mod 3, j, h XOR [i=0])
    V(i,j,h) = (i, j+1 mod n, h XOR 1)
    H is offered exactly at (2,0,1).

H is optional. Both old routes can continue indefinitely. The connected pre-send region has no rule selecting H over them. A one-participant search at n=5 considered all attachments to the 14 non-leaf, non-receiver old vertices having odd incidence with both rings' movers (4096 masks). Both possible D–H values were tested. Of these 75 preserve exactly the old menu and four preserve the two sends with H as the sole possible additional sender. Each of those four has one offer and the form above. See [search](hunt.py) and [results](hunt.log). This classification is restricted to that attachment model.

## Why a single common distinction is forced for a minimal reversing extension

Grade g = h XOR [i=2] reverses on either old send. The raw h need not reverse. U³ flips h while retaining both phases, so every sheet is reachable over every phase. For odd n, Vⁿ does the identical thing. Any deterministic system projecting onto the two rings and reversing a binary grade at every U,V step must contain both grades above each phase by U³. Thus 6n is minimal. At equality the pair (phase, grade) is a bijection, with the two successor maps completely determined. Both odd returns must coincide on the other sheet. Larger extensions can distinguish the returns. This is conditional on requiring a reversing grade. The original 3 × n graph does not require one.

For odd n, any record unchanged by V is unchanged by Vⁿ, hence blind to the sheet. Likewise any U-invariant record. The phase pair is attainable by such records and retains everything except this bit. The obstruction to the previous split is explicit. U³ and Vⁿ agree, yet retaining only U separates them. The two old moves still commute. A common bit is possible without any noncommutativity or signed amplitudes.

## Potential participation sharpens present equivalence

Read legal named sends, allowing continuation exactly when the edge is present. The observer does not see static helper attachments. Compare initially separate systems for all k with the same labels. Do not confuse reachable states in one graph with alternatives across this family.

* With just U and V offers, the present named senders give both phases and their future sequence is independent of h,k. Exactly 3n classes.
* Include H eligibility but stop at H. Exactly 6n classes. Any pre-state can reach the singleton offer by a U,V word. Both actions are permutations, so that word cannot take a different pre-state to the offer. Eligibility alone over all future words separates the pre-states. Attachment k is still invisible.
* Allow H and read the next menu. Exactly 6n(n−1) classes. After H, U₂ is ready. V₁,…,Vₙ₋₂ touch D, and Tₖ is the only active V helper. Thus Vₖ is the sole V offer for k ≤ n−2, and none is offered at k=n−1. This reveals k using a single intervention from the gate. No new sensor was added.

The worst distinguishing word has length n+6 if a legal sender word of length one counts as the first reading. It takes at most 2 U steps and n−1 V steps to align the phases, plus at most 3 U steps to correct the sheet. H and one more sender then separate different k. For sharpness start with phase offsets requiring 2 and n−1 and choose the wrong sheet for that shortest alignment. A further whole loop is necessary, with minimum length 3. Two different attachments from that same start cannot be distinguished before H and a subsequent offer. This proves the bound. At n=5 the full enumeration uses all post-states. For n through 17 the shorter independent computation truncates after the post-H menu, already sufficient for pre-state separation. [Refinement](distinguish.py) uses successor signatures until stable.

At n=5 the phase-conditional residual spans eight cases (h,k), hence 3 unrestricted binary bits. Core reports four probes with h and individual helper incidences. One probe, the T₁ incidence, forecasts whether the long branch is enabled. No pre-H passive menu history can supply it across the family. These are different access models. [Native forecast check](ForecastCheck.obl) · [Generated certificate](ForecastCheck.lean) · [Core output](Joint.out.json).

## A sharp difference in future size

After H the U movers touching D are all three and the only U helper touching D is the helper of U₂. Only U₂ can send, once, leaving only U₂ and no U helper. Its write does not touch H. For k ≥ 2 the only possible V send, if present, is Vₖ. It turns off H and its own helper and leaves V₀ inactive because it is neither V₁ nor Vₙ₋₁. No other V mover can then send. Immediately after H, H itself has at least n−2 lower active V movers. Thus there are exactly four contact states for 2 ≤ k ≤ n−2 and two for k=n−1, counting the state immediately after H. At n=5 the complete k=1 branch has 14 states and 19 edges with no returns. The 14 form a two-state U chain times a seven-state V branch, directly checkable in [the edge table](graphs.json). Under future menu equivalence there are 12 classes. Two terminal configurations coincide operationally and so do their U-only predecessors.

For k=1, take H,V₁,V₀. V₁ toggles V₀,V₂,T₁,H. V₀ then has only V₁ below it among active neighbors. Its send activates every V helper and leaves V₀ and V₃,…,Vₙ₋₁ active. Now restrict attention to continuations using just the path V₃,…,Vₙ₋₁, of length m=n−3. Other available actions may be ignored for this lower bound.

Each path mover can fire at most once because it consumes its own helper. A yet unused mover can fire exactly when an even number of its adjacent path movers have fired. Its link starts on and each neighboring send toggles it. Its helper remains the only possible lower neighbor. Therefore the subsets of fired movers are exactly the binary strings whose maximal runs of ones have odd length.

For necessity, in a run of length r, the sum of earlier-neighbor counts is r−1, one contribution per edge. All counts are even. For sufficiency fire alternating positions starting with both ends of each odd run, then the intervening positions. Unused positions between runs stay unused. The helper bits distinguish different subsets and XOR writes give the same final graph for every legal order of the same subset.

The count Aₘ begins 1,2,3. Split at the first zero or first odd run, allowing a final run with no zero. The generating series is (1+x−x²)/(1−x−2x²+x³), so

    Aₘ = Aₘ₋₁ + 2Aₘ₋₂ − Aₘ₋₃     (m ≥ 3).

Choose every other position on the path. Any subset of these can fire, and the unused selected positions are exactly those still offered among them. Thus at least 2^ceil(m/2) profiles are distinct even by immediate menu alone. No claim that every Aₘ state is operationally distinct is needed. These are counts of a restricted language, not the entire graph after H. At n=17 the restricted count is 3721 and the menu lower bound is 128.

## Verification

Run bash replay.sh in this directory. The Python graph enumeration uses the original menu and send functions. Native .obl recalculates every guard and enabled write on all four 3 × 5 graphs before and after H. Core independently checks finite repair costs with receipt replay. Lean checks singleton separation, odd-loop identity on the minimal extension and the grade correction. The family and counting proofs above are in prose. The chart uses exact integer counts and the interface is tested by exercising its transitions with a JavaScript DOM stub.
