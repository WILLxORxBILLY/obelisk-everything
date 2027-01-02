# Choosing the whole contact changes the question to exclusion

[Kick-only theorem](KICKS.md) · [Statistical audit](audit/README.md) · [VII setting exclusion](../continuity/EXCLUSION.md) · [Remedy](REPAIR.md)

## 1. One score or a table of scores

Keep the fresh uniform label, memory bound m≤d and actual contact boundaries of [Kicks](KICKS.md). Now Z selects any **fixed per-symbol unitary U_z on all SE**. Each incident visible ray is |i⟩, with P_iz=W(z|i)/d independent of prior hidden memory and of the spectator. Visible pass φ is rank one. After each contact discard the visible system and the symbol, with no other persistent copy in play. Use d≥3. The physical instance is d=16.

Measure with feedback connected. Let b_iz be the conditional success probabilities in a scored trial or a prescribed mixture of such trials, on positive cells. The earlier hidden marginal can be arbitrary but must precede the fresh pair. This makes it the same averaged marginal when reweighting all cells. One can use the [VIII charge path](../reset/TRIALS.md) with this modified score step. We ask what the observed table alone can force over all devices in this class. Probabilities here are population parameters. The [audit](audit/README.md#5-anytime-test-with-scores-varying-arbitrarily-in-the-hidden-past) gives a separate finite-history test.

**Exact criterion from the table.** Every compatible device forgets its hidden input completely in the limit, including dependence on untouched references, if and only if

    some z has every P_iz>0 and Σ_i b_iz > d−1.                  (1)

**Exact criterion from the aggregate alone.** If only P and a lower bound h on Σ P_iz b_iz are available the corresponding condition is

    h > 1−G,             G = Σ_z min_i P_iz.                     (2)

At a perfect live score, one return symbol compatible with **all** labels is necessary and sufficient. The remaining symbols may reveal everything. Connectivity is insufficient. These are sharp guarantees from specified data. A particular device can mix even when neither test succeeds.

### Sufficiency and a rate

For a qualifying symbol the clean tracial-input score for U_z on that same marginal is h_z=Σ b_iz/d. Set Δ_z=d h_z−(d−1)>0 and use [VIII](../reset/MIXING.md) with κ_z²=1−(Δ_z/d)(1−2(1−Δ_z)/d)². In particular m=d. The actual hidden map contains the tracial-input channel Φ_z with weight θ_z=d min_i P_iz, by subtracting the equal mass from every row in its column. The remainder is a positive combination of physical channels. Use any collection of complete columns, assigning κ_z=1 to those with nonpositive margin. Let p=Σ θ_z and κ=Σ θ_z κ_z/p. If some included margin is positive then p>0 and κ<1. The normalized collected channel is bistochastic with traceless contraction at most κ.

For any L with d κ^L<1 each block of L calls contracts the trace norm of Hermitian differences with zero hidden partial trace by at most

    q = 1−p^L(1−d κ^L) < 1.

Expand the channel product. The collected term has coefficient p^L and norm ratio at most d κ^L on this subspace by the clean diamond estimate. Every other term has norm ratio at most one. This is the [VIII floor argument](../reset/FLOOR.md) with the weight **derived from the return**. A stationary state exists by Cesàro averaging and is unique by contraction. Subtract its product with the spectator marginal to bound half diamond distance to stationary replacement by q^⌊k/L⌋ after k actual calls. The stationary state may be biased. The rate is sufficient and may be very conservative. Arbitrary future external reuse of the discarded log is excluded.

For the scalar version set δ=h−1+G. Column failures cost at least (min_i P_iz) Σ_i(1−b_iz). Thus Σ_z θ_z max(0,Δ_z)≥dδ, treating incomplete columns as weight zero. Take p=dG and

    κ ≤ 1 − (1−2/d)² δ/(2p),

since 1−√(1−x)≥x/2. This proves (2) without reconstructing the unitaries. With only a lower bound on G one may use a smaller positive collected weight p₀=dG_lower and the weaker κ with denominator 2, splitting off the surplus into the remainder.

### Necessity on every table

Suppose (1) fails. Pad missing cells by zeros. In every column z the vector (b_iz) has entries in [0,1] and sum at most d−1. Use hidden dimension d. Seal the last hidden level and keep the other d−1 active. On S times the active space the success projection has rank d−1 in dimension d(d−1). In an input basis starting with the d vectors |i,0⟩ prescribe its rotated diagonal to start with the required b_iz and fill the other d(d−2) slots in [0,1] to total d−1. This is possible for d≥3. The vector is majorized by d−1 ones followed by zeros. The finite Schur–Horn theorem supplies an orthonormal basis, hence a unitary U_z entirely on the active block, with precisely these probabilities. Extend on the sealed block by identity. The same admissible hidden input |0⟩ realizes every column. If a separate repeated charge is needed, a fixed charge swap with a prepared ray supplies this marginal. The charge is outside the tested mixing evolution. This converse is for the scores alone, without extra constraints tying charging to U_z. Two disjoint sectors persist under every uncharged sequence.

For (2) let z omit its least likely label, succeed on every other label and fail just on that one. This table attains 1−G with the same sealed sector. It is a permutation construction, verified for all 16 choices in [controls](controls.py). Scaling these success entries also realizes any smaller specified aggregate by the diagonal construction. Conversely a full exchange with hidden input φ passes perfectly and forgets in one contact even on the worst return channel. Thus the collision concerns the actual target, loss of all hidden dependence.

**Why (1) can be stronger.** Return a common blank with probability ε and otherwise the exact label. A perfect exchange on blank and identity on other arms with φ a basis ray have aggregate ε+(1−ε)/d. For small ε this misses (2). Yet (1) certifies a strictly contracting branch. The two information contracts cannot be interchanged.

## 2. How little leakage can defeat a perfect score?

The least necessary Shannon information for an obstruction with unrestricted finite symbol count is exactly

    log₂(d/(d−1)) bits,     about 0.0931094 at d=16.

More generally I(Y;Z)≥log₂d−h₂(G)−(1−G)log₂(d−1), sharp for 0≤G≤1/d. In each posterior separate its least likely label and bound the remaining conditional entropy by log₂(d−1). Concavity of binary entropy gives the result. Equality holds with a uniform Z and posteriors assigning G to the named label and (1−G)/(d−1) to each other. At G=0 the posterior graph is complete for d≥3, so the same leak that defeats this whole-contact certificate is harmless in the kick contract with a high clean score.

**Alphabet-constrained refinement.** For at most r≥2 return symbols and G=0 put s=min(r,d). The sharp information price becomes

    (s/d) log₂(s/(s−1)).

Group symbols by one absent label each, giving a random absent label A with k≤s possible values, k≥2. Data processing gives I(Y;Z)≥I(Y;A). Given Y=i among the k selected labels, A avoids i. Relative entropy to its marginal q is at least −log₂(1−q_i) by conditioning on avoidance. Sum those k terms, divide by d and use convexity. The resulting k log₂(k/(k−1)) decreases with k. To attain the bound take A uniform over s choices except the true label if among them, with uniform choice over the remaining s−1 in that case. The marginal is uniform and all inequalities are equalities. One binary wire can therefore suffice with mutual information just 1/8 bit at d=16. This calculation uses the physically stipulated uniform suffix and conditional frequencies. Mere admissibility does not specify probabilities.

**Quantum tag read first.** Over all measurements of fresh σ_i followed by selection of a whole unitary, the worst G is the state exclusion value

    min Σ_i tr(σ_i M_i)/d,     M_i ≥ 0,   Σ_i M_i = I.

Coarsen each outcome to a least likely label. Conversely any such POVM names a label to omit, and the permutation attack attains the optimal cost. Compactness ensures attainment. This is the no-abstention instance of the [Master VII exclusion mechanism](../continuity/EXCLUSION.md), now governing hidden mixing. It is a different conclusion from obtaining a bound on an axis fault. Arbitrary coherent use of an additional register is outside this proof. Even a constant pure spare register of dimension d can overwrite S by φ via swap and leave E alone. It carries zero label information.

The classical minimization and entropy steps use ordinary exclusion, majorization and data processing. See [Bandyopadhyay et al., Conclusive exclusion of quantum states](https://arxiv.org/abs/1306.4683). The active-space realization and the mixing implication are the relevant additional steps. No new general exclusion or diagonal theorem is asserted.
