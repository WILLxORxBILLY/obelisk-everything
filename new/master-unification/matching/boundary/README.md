# How long can a returning actor remain silent?

[Guarded service](../../stability/GUARD.md) · [Intervention script](audit.py) · [Joint test](data/Third.obl) · [State closure](States.obl) · [Lean](Cut.lean) · [Replay](replay.sh) · [Graph](graph.json)

## 1. What is forced

**An installed classical controller with at most n states needs challenges of depth n in the worst case.** From a specified repeatable start, exact agreement on all input words of length n with a prescribed fresh return law guarantees agreement for any causal continuation through the same interface. A controller with three states can pass every two-call trial and then expose a single actor bit that leaves a quarter of the old distinction forever. Finite samples need a different conclusion, given below.

### The interface and the active test

Place a tap at the **receiving end**, after dispatch, including any delayed copies. Model the entire tested path as a time-homogeneous classical machine with s≤n states, finite input alphabet A of size d, finite joint return Z and initial probability row π. At each step a symbol a is presented before Z is emitted. A nonnegative matrix M(a,z) gives the joint probabilities of return z and next state from each old state. Summing over z gives a stochastic matrix. Put every allowed side input in a, including controller settings or earlier detector records whenever these can enter. A command chosen after z belongs to the next input, unless it is fixed in advance. A scheduled disposal command may be specified before the read and executed after the return.

An intervention sets the actual input **before any copy is taken** while retaining the same transition, clocks and all return paths. It reads the entire joint z without changing later transitions. Restore π independently before each word. Test whether, for every length n input word, the return string has law

    Pr(z₁,…,zₙ | do(a₁,…,aₙ)) = ∏ᵢ W(zᵢ | p(aᵢ)).

Here p(a) is the permitted public part. For [Master X](../../stability/GUARD.md) this can be raw Y and one prescribed parity of X. A deterministic example is the unchanged public pair with every other bus line held at zero. A randomized W needs independent fresh randomness in the comparison experiment. Test joint distributions including their order. A fresh fair bit repeated forever passes every single-time fair-bit marginal.

**Proof.** Let Vₖ span all rows πM(a₁,z₁)…M(aⱼ,zⱼ) of length j≤k, including π. The dimension starts at one. A plateau makes the space invariant under right multiplication by every M, so Vₙ₋₁ contains all reachable rows. The given test includes every shorter prefix by summing out the future. Thus every generating row r at depth ≤n−1 satisfies

    r M(a,z) 𝟙 = W(z | p(a)) r 𝟙

for all a,z, even if r vanishes. Linearity extends the identity to every depth. Induction gives the product law. A causal policy picking a from its own randomness and past interaction only multiplies each transcript by the same policy factors under either law. This also permits an external quantum apparatus with classical interface. Its unnormalized conditional state on each fixed transcript is produced by its own instruments, weighted by the same scalar machine probability. This step requires initial independence of the machine and no additional exchange.

For necessity, use states 0 through n−1 starting at 0. Advance one stage on each command until reaching n−1, then emit the first wrong symbol on the next command. This also works for n=1. The argument is the finite linear representation test specialized to a memoryless target. The sharper physical issue is the relation between short noisy tests and long use.

### A sharp finite-sample multiplier for a prescribed bus

Take W deterministic. Sample n independent uniform commands from A in each trial. Let q be the probability of **at least one** wrong return during a trial. For N≥1 the first discrepancy probability in any N-step service satisfying the interface is at most

    min(1, C q),      C = max_{1≤j≤min(n,N)} binom(N,j) dʲ.

For N≥2n−1 the coefficient C = binom(N,n)dⁿ cannot be reduced uniformly. This controls rare paths without dividing by the probability of a rare observed history.

**Proof.** Freeze a service input word. Write P(a) for the substochastic transition matrix on correct returns and b(a)=𝟙−P(a)𝟙 for the column of wrong-return probabilities. Write e(v) for the probability of first failing exactly on the last letter of word v. It is π times the preceding P matrices times the last b.

For each path to a first failure, take the **last** visit to its initial state before or at that failing step. Keep the transition there. If successful, move to the new state and repeat. The j retained steps include the failure and use distinct source states, so j≤n. For fixed retained positions J and distinct sources, each intervening omitted block starts and ends at its corresponding retained source. Summing the weights of all such omitted paths is bounded by one per block, since the corresponding product of substochastic matrices has every diagonal entry at most one. Dropping the last-visit restrictions can only enlarge that sum. Summing over the remaining sources therefore gives at most e(word restricted to J). For each j,

    Σ_{|J|=j} e(word restricted to J) ≤ binom(N,j) dʲ qⱼ,

where qⱼ is the chance of first failure at j under the uniform trial. Indeed dʲqⱼ sums e over **all** j-letter words. Now sum over j and use Σ qⱼ=q. Before the first failure the environment sees the prescribed deterministic returns. Its ideal input word can be sampled independently of the controller's internal draws. Averaging the bound over this word proves the causal claim, also with indirect feedback through the external apparatus.

For sharpness, a particular command independently advances a stage with probability t and otherwise waits. Other commands wait. The nth advance produces the first bad output. Uniform trials have q=(t/d)ⁿ. Repeating that command gives Pr[Binomial(N,t)≥n], whose ratio to q tends to binom(N,n)dⁿ as t decreases to zero. This is the maximum in C for the stated N. For fixed t>0 the eventual error has probability one. Small finite risk cannot certify perfect operation forever.

**Confidence and transfer.** With R independent trials and zero discrepancies, the one-sided upper limit at risk α is q≤1−α^(1/R), by the probability (1−q)^R of the all-clean event. Use the bound only on that event. Allocate risk separately for other tests. To certify service error at most η∈(0,1), it suffices to take

    R ≥ log(α) / log(1−η/C).

This can be extremely expensive. Until the first wrong symbol the actual and ideal apparatus have identical unnormalized branches when coupled with the same internal machine draws. The remaining branches have total weight at most min(1,Cq) for each input with spectator. Thus this amount adds to half diamond error against a **fixed ideal comparison** on the apparatus excluding the guard. For example, with all the other [X hypotheses](../../stability/GUARD.md), use min(1,16κᴺ+Cq) on the designated memory E. This estimate does not compare stationary states of two unknown machines. It uses no identification of errors after a discrepancy.

## 2. What is supplied

### The three-state obstruction on the issued rows

Apply [algorithm §4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) with the [original register](../../native/README.md). Only the words in the programs are native. All probability, wiring and physical realization here are adjacent mathematics. The file scope uses `model`. There is no free constant-one column.

* **Cases and constructions.** The [latch](States.obl) has ordered cases A,A+B,B in a positive pair. Let a,b be their two coordinates returned by reciprocal comparisons. The armed bit is b xor ab. The two F18 turns B,A exchange the first two or last two cases respectively. Start at A. A disposal command updates the latch **after** the present return. All words of length two are silent. B then A arms the third call, and B then holds that state. These are classical transition tables extracted from productions. Enacting the latch is an extra physical hypothesis.
* **Composition.** The reader's [closure](data/states.json) under both turns gives three future classes. Armed alone collides on (0,1), whose successors under A disagree. Adding b passes both `reuse` and `covers` on the compiled future. Both values of b occur behind armed zero. One binary audit supplement is necessary and sufficient with armed frozen. Without any record the three classes need two binary coordinates.
* **Same seed and addressed actors.** Reissue [Guard](data/Guard.obl) and both signed charts' [E](data/EffectE.obl) and [U](data/EffectU.obl) effects. Check the two issued grades at every seed against [the command list](../../stability/data/guard.json). The low bit of the resulting translation is m=x₀ xor x₁ xor x₀x₂. Permit p=x₁, fixed in advance, and even the full raw copy Y. A single extra wire returns L=armed·(m xor p). The actor pair reveals m through the XOR of its two low flip readings. The parity p is already public. A switch controlled by armed thus suffices.
* **Record, targets and equality.** The [third-call bank](data/Third.obl) orders 128 cases lexicographically by first and second disposal (B=0,A=1), current seed 0 through 15 and raw low bit y=0,1. Earlier seeds and upper raw bits do not enter these Boolean questions. The record (y,p) fails to fix L on the least pair (0,34). Repeating the test with (y,p,L) fails to fix incident bit y xor m on (0,2). With armed one the same joint record forces it to y xor p xor L. With armed zero it remains free. The [force receipts](data/third.json) give least witnesses, including both on every free fibre. Rust numbers attained tuples by first appearance. Indices 12 through 15 are infeasible. The target is extensional equality on the indicated cases. Products cost one per distinct `change`, otherness is free. L costs one further product given armed, m and p. Diagnosis uses another product to restrict the error to the active branch. This finite bank tests sufficiency and transition.

**Physical failure.** Use the [twelve-read sensor](../../reset/YIELD.md) to obtain fresh independent uniform X,Y and dispatch on those measured branches. Write i=Y xor T(X). On 16-level E kick the low bit by y xor p xor L, then apply the fixed joint permutation

    |i,j⟩ ↦ |j, i xor j⟩.

The kick is unital on every branch. Bypassing it on hidden input |0⟩ gives visible |0⟩ with certainty, hence clean score h=1. With the kick enabled the new hidden low bit equals the old one toggled by (m xor p) xor L. While unarmed this flips on seeds 1,3,9,11, so it multiplies the population contrast by 1/2. While armed the bit is conserved. The upper bits are uniform by fresh raw padding. Consequently B,A,B,B,… preserves distance 1/4 between the two initial low-bit populations from time two onward. Any common replacement incurs error at least 1/8 on one of them. This uses one fixed processor and contact. The extra latch and wire violate the intended isolation hypothesis.

With independent uniform B/A disposal, this model sends L=1 on the third call with probability (1/2)²·(1/4)=1/16. **47 independent three-call trials** are necessary and sufficient for ≥95% detection by seeing L=1 in that design, since (15/16)⁴⁷<.05<(15/16)⁴⁶. This is power against this particular attack. Prescribing B,A and setting the third seed to 1 detects it in one word if the setting is physically available. Merely relabelling the outward log cannot set that seed.

### Where the interface can fail

1. The command alphabet must contain all possible inputs. For example, with only X, Y and one disposal choice, use d=16·16·2=512 for the uniform trial bound. A trusted fresh uniform sensor can supply X,Y directly for these trials, while exhaustive fixed-word intervention needs control of the records before dispatch. The support argument permits arbitrary words, including shortened words made by deleting loops. If the apparatus forbids these sequences, account for the scheduling state or supply extra interventions. A controller recognizing an untested action can fail only there.
2. The same path must operate during the probe, its cleanup and later service. A probe-mode switch can silence the side bit. A counter outside the state cap can wait until the trial ends. A tap missing a second copy of L sees exactly the ideal bus for all interventions on the named line. The receiving-end assumption excludes unrecorded timing, phase, postselection and quantum paths. No claim follows for a coherent controller from the classical dimension n.
3. A trusted cold start is substantial. Two isolated states returning respectively zero and the private bit pass every cold-start trial from the first state. An old service run in the second is unsafe immediately. Inferring independent π by assuming the desired forgetting would be circular. A fresh independent preparation or the statewise method below is needed for the corresponding interpretation.
4. **Return equality alone cannot erase the controller.** A silent latch can store the first private input forever without changing its bus. Either isolate it for every allowed continuation and exclude it explicitly from the output, or pay for an independent terminal replacement including all retained copies. If the latch is counted, E and an n-state guard can occupy 16n distinguishable levels. A sixteen-level cap on E alone does not bound this joint system. The same rule applies to the audit log, old readouts, timing and scheduling records.

## 3. Minimum repair and physical prices

**Intervention depth.** With only a trusted reset and exact laws, testing dⁿ words of length n suffices. Necessity of depth n was proved above. For n≥2 even deterministic devices may require at least d^(n−1) reset episodes on a clean transcript for a certain decision. An n-state device can recognize one chosen prefix of length n−1, using n−1 matched-prefix states and a silent absorbing sink on any mistake. Emit the wrong return at the successful final letter and enter the sink. Each episode challenges only one such prefix, even if continued indefinitely.

**Arbitrary starting state.** If each internal state can instead be directly prepared on the same installed controller, test each state and command once at the level of exact laws. Agreement of every one-step output distribution with W suffices by conditioning, including for initially correlated classical states and external quantum data. Skipping any state-command pair in this one-step menu allows a private discrepancy just there. With deterministic target and R independent repeats on each of s·d pairs, zero failures give the same upper limit 1−α^(1/R) on the *maximum* one-step error. Indeed the true worst pair alone must pass all repeats. The N-use error is at most 1−α^(N/R) on this certificate by multiplying the conditional survival bounds. A return tap never supplies these internal preparations.

**Isolation option.** For the displayed attack with all other routes closed, clamping the single extra receiving line to zero before every processor use suffices. Zero clamps fail. This minimum is among line deletions retaining the published operations. The diagnostic b supplement belongs on an isolated audit log. Returning it to the processor changes the device.

**Costs.** Each full guarded call uses 12 detector reads, 77 positive period turns, four dispatch pulses, four address products, one processor and one joint contact. Add private dispatch, comparison and interception of the full bus, disposal commands, timing control and cleanup. R cold trials cost R independent initial preparations and nR command slots including terminal inspection. The 47-trial design uses 141 slots, 1,692 reads and 11,421 positive turns, plus 141 independent disposal choices if sampled throughout. Those counts assume the actual fresh seed and raw detector law in this attack experiment. Arbitrary input-word tests additionally need interventions at the generating port for each set symbol. Direct statewise tests require sdR state preparations and sdR slots. Reinitialize or permanently isolate all records between episodes and before live use. The prescribed resets, actuator access, command completion and independent randomness are physical charges. No device data, energy or latency is inferred.

## 4. Next irreducible reduction

For a proposed installation, what evidence independent of this return log bounds **every** re-entering route on that source for **every** allowed continuation? The hidden duplicate and the two-start example obstruct any universal answer from a partial tap and a nominal reset. A purely visible experiment also faces [IX's dormant factor](../../returning/intake/RESIDUAL.md) and [VII's history ambiguity](../../continuity/README.md). The results above price one classical route after the interface is justified.

### Reproduction and scope

From this directory with Lean 4.36.0 on PATH, run

```sh
bash replay.sh /workspace/scratch/n-build/obelisk-lang
```

Python 3.12.14 and the [historical reader](../../native/README.md) with SHA-256 `2ea7a2b34d1f6b8f91569b90f7f3fabf5af257b06fec3c9e947e5fb1b8724fa9` produced [508 judgments](data/receipts.json), including 34 new ones. Each direction runs twice, with expected exits 0 and 2. The script checks source bindings, compares regenerated bytes, and checks all 1,296 two-state half-integral stochastic tables on 80,352 service words, plus [exact controls](checks.log). [Cut.lean](Cut.lean) proves six components. The general `horizon` theorem compresses any positive-support failure path to a subword of length at most the supplied state list, using `count`, `suffix` and `erase`. The remaining two lemmas check the discrepancy seeds and two-step contrast. [Axiom output](lean.log) contains no added axioms or admissions. The weighted multiplier, stochastic span and operator transfer are written proofs.
