# Why the quarter turn appears and how stable it is

[Lean proof](Reversal.lean) · [Experiments](checks.py) · [Output](replay.log) · [Periodic exceptions and moment comparisons](Cycles.md)

**Sources.** [T03](../../../../recovery-20261228/reports/RECOVERED-THREADS.md.parts/0001.part), B0058–B0053 (9:55–9:58), B0052–B0047 (deterministic reduction), B0046–B0039 (stationary reduction, stability, isolation), B0038–B0029 (periodic exceptions). Compare [the synthesis §§4–5](../../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) and [the later ledger, B14–15](../../../../beal-pickup-20261223/LEDGER.md). The OCR omits parts of the statements and links to unavailable proofs. The following is a fresh derivation with explicit hypotheses, including **stronger bounds** below. It does not attribute the new proof or improvements to the screen recording.

## Deterministic observations

Under a deterministic continuation, let a record determine every binary reading at times j ≥ 0, including now. In Obelisk terms each question separately is constant on the attained fibres. A different convention that starts tomorrow could merge states distinguished by today's observation.

With two consecutive bits already available, full coverage, a forced successor and one orbit through the four pairs give the rule (a,b) ↦ (b,1−a). Indeed the shift must be bijective. Fixed points are impossible so 00 and 11 must go to 01 and 10. This forces the other two images. Swap is the reversible counterexample without reachability.

**Derive the pair.** For each value suppose there is a run of m ≥ 1 copies followed by its opposite. The m positions in each witness give 2m distinct records because current symbol and time to first change distinguish them. At equality, each future must equal a witness suffix. Suppose also that the witnesses are entered from the opposite symbol. An entering predecessor must have the same future as the last position of the opposite witness, since these are the same symbol and both change in one step. Consequently each last position is followed by a whole opposite run. Every reading reverses after m and returns after 2m. The periodic construction attains the bound. For m=2 the consecutive readings are exactly 00,01,11,10 and the centered map is (x,y) ↦ (y,−x). Without entry the futures starting 001010… and 110101… together with their shifts give only four futures, yet have no such law. [Lean](Reversal.lean) checks the lower bound, classification, reversal and return for arbitrary m.

**Excess states.** On a single binary period of length N=2m+e with a block of m of **each** symbol, a uniform phase flips after m with probability at least 2m/N. In fact let sᵢ be the number of ones in the length-m window starting at i. The number of flips equals the total variation of this cyclic integer sequence since sᵢ₊₁−sᵢ=xᵢ₊ₘ−xᵢ. It visits 0 and m. Hence total variation is at least 2m, attained by runs of lengths m and m+e. This proof allows shorter intervening runs. It does not assert a probability for an arbitrary collection of transients. At the minimum period the probability of a flip at lag j is min(j,2m−j)/m for 0 ≤ j ≤ 2m. Conditional entropy given the current bit is the binary entropy of that probability, even though the entropy **rate** is zero.

T03-B0048 reports 203,304 historical checks but gives no complete enumeration loop. Our separate [exhaustion](checks.py) covers all 207,532 binary word/length pairs for lengths 2–14 and m from 1 to half the length rounded down. It compares distinct futures via least period, tests the two-block condition and checks reversal.

## Stationary observations

Use a two-sided stationary finite alphabet process. Fix masses πₐ, directed change frequencies cₐᵦ for b≠a, and minimum run lengths mₐ. Write λₐ for both the entry and exit frequency, and Rₐ = πₐ−(mₐ−1)λₐ ≥ λₐ. Infinite constant components are allowed. The record S is the present symbol and conditional law of the entire future given the observed past through now. Use its discrete Shannon entropy, assumed finite, with natural logs. Any exact discrete record determining S has at least this entropy. The update of S given the next symbol is deterministic almost surely by conditioning the future law.

The baseline Z retains the current symbol and age in its run capped at mₐ. Each of the mₐ−1 early ages has mass λₐ. The remaining ready age has mass Rₐ. Its predictor Q changes to b with probability cₐᵦ/Rₐ and stays with probability 1−λₐ/Rₐ. Early steps are compulsory. Ignore null rows. These transition frequencies give a stationary Markov chain on Z and attain the entropy-rate upper bound H(next | Z) by conditioning. For each active symbol the differing possible times to next change distinguish all its baseline ages. When λₐ=0 only its constant state is present.

Let P be the true next prediction from S. Put Δ=H(S)−H(Z) and L=H(next | Z)−H(next | past). In particular H(Z) compares two entropies. We have **not** assumed Z can be decoded from S.

### The storage inequality

Given S at symbol a, let d be the earliest positive time at which a change is possible, or ∞ for a permanent future. Write vₐⱼ for the stationary mass at d=j. The finite masses decrease with j since d=j>1 counts down deterministically to j−1. Also vₐⱼ ≥ λₐ for 1≤j≤mₐ. Indeed, on a realized change j steps ahead the run's last j copies are all a. At that time j is possible but need not be the earliest possible time. Instead count backwards **in frequency**. At d=1 the outgoing change flow is λₐ. For j<mₐ no entry into a can go to d=j. Transitions to that level come from d=j+1 or from d=1 staying at a. The entire flow available from d=1 staying at a is vₐ₁−λₐ. Summing the balances through level j gives vₐ,ⱼ₊₁ ≥ λₐ. This argument also covers histories with arbitrarily long guaranteed runs.

Choose the largest level wₐ=max(vₐ₁,vₐ∞), including the possibility that a permanent component dominates. On that coordinate put baseline mass Rₐ, and put λₐ on mₐ−1 other levels with masses at least λₐ. If λₐ=0 the only mass is permanent. Denote this relabelled baseline vector by q. The pivot can only lose mass in passing from q to v, and all other coordinates can only gain. Put

    u = Σₐ (Rₐ−wₐ) = TV(q,v),       b = H(S | symbol,d).

On each symbol the pivot has largest v, so Σ(q−v) log v ≥ 0. Thus

    Δ = b + H(v)−H(q) ≥ b + KL(q || v) ≥ b + 2u².

The last inequality is Pinsker's inequality in nats. This proves the storage minimum. Counting the first mₐ distinct levels separately also gives the minimum state count for active symbols. A permanent-only symbol adds one.

### Simultaneous stability and a refinement

On a ready symbol a, only d=1 may change next. Its mass is vₐ₁. The minority mass of the two groups inside this ready symbol is at most Rₐ−wₐ. For a permanent pivot use that every permanent state is ready almost surely by stationarity. Within d=1 the extra predictive information costs at most b in total. By the chain rule and concavity, with h the binary entropy and r=√(Δ/2) ≤ 1/2,

    L ≤ b + Σₐ Rₐ h(vₐ₁/Rₐ) ≤ b + h(u) ≤ Δ + h(r).

Here L is conditional mutual information between the past and next symbol given Z. The inequality uses a binary label only for ready cases and includes the early mass as zero entropy. For the mean total variation discrepancy V, mixing two group predictions costs at most twice their minority mass. Within d=1 the discrepancy from its conditional average is at most 1−Σpᵢ² ≤ H(p) by convexity of TV, where p gives the relative state masses. Hence

    V ≤ b + 2u ≤ Δ + √(2Δ).

These recover the simultaneous bounds. **Refinement.** Keep the shared budget b≤Δ−2u². The function 2u−2u² increases up to 1/2, and h(u)−2u² increases to at least 1/4 since log 3 > 1. Consequently

    V ≤ min(1, √(2Δ))   for all Δ,       L ≤ h(√(Δ/2))   for Δ ≤ 1/8.

In particular zero excess forces the entire observable law of the benchmark since its conditional predictions and stationary baseline masses are fixed.

### Four states and sharp constants

For binary minimum two, a run changing after its second copy with probability 1/3 at every ready step has mean length four and stores 1+h₂(1/4) ≈ 1.8113 bits (h₂ in bits). Random even runs changing at each even opportunity with probability 1/2 have the same mean and store two bits. Both have four states. At saturation of change frequency 1/2 all runs have length two and the quarter turn returns. Neither minimal state count nor the stability calculation selects saturation.

For the sharp family change only after even copies with probability 1−2β, 0<β<1/2. Both symbols and both parity phases are equiprobable. The compulsory first phase has total mass 1/2−β, but the actual odd phase has mass 1/2. Direct computation gives

    Δ = log 2 − h(1/2+β) ∼ 2β²,
    L = (1/2+β) h((1/2−β)/(1/2+β)) − h(2β)/2 ∼ β log(1/β),
    V = 2β (1−2β)/(1+2β) ∼ 2β.

Both improved upper bounds have limiting ratio one on this family. Its observed frequencies vary with β. The [numerical checks](checks.py) use exact rational stationary masses for 3,040 symmetric renewal schedules and mixtures before evaluating logs numerically.

### Isolation at fixed frequencies

Assume now that the observed process is ergodic and nonconstant. Let γ be the smallest **positive stationary edge mass** of Z, counting compulsory advances, directed changes and positive ready self-loops. The [pickup ledger §53](../../../../beal-pickup-20261223/LEDGER.md) records the sufficient condition 2(r+Δ)<γ. A stronger sufficient condition is **Δ < γ²/2**.

Indeed γ≤1/2 so r<1/4. Permanent components are absent. For each of d=1 through mₐ choose one most likely state. The total mass of ties and alternatives *apart from the chosen representatives* within these levels is at most b by 1−max p ≤ H(p). The tail d>mₐ has mass at most u. Within ready positions the mass outside the chosen d=1 states is at most u+b. Every positive baseline edge has mass at least γ>2r≥2(u+b), since b≤2(r²−u²) and r+u≤1/2.

Each representative at d>1 has mass at least λₐ−b>u+b and has one deterministic successor, so must go to the next representative down. From a ready representative, each positive change edge has a witness starting at it and arriving at the representative of the entered symbol at d=m (a new run starts with d≥m). Each positive ready self-loop likewise has a witness staying at the ready representative. Excluding bad origins and destinations costs at most 2(u+b) in each argument. Since S updates deterministically given the next symbol, all these transitions stay within the chosen representatives. There are no other possible next symbols there. This positive-mass closed set has full mass by stationarity and ergodicity. After a change the states therefore coincide with baseline ages in reverse countdown order. Almost surely there was a last change in the past. The prescribed frequencies now force all transition probabilities. The full observable law coincides with the benchmark.

The stationary arguments are written proofs, independent of the Lean verification of the deterministic case. The result compares predictive storage with uncertainty per observation. It assigns no physical cost to performing an update or drawing the next symbol.
