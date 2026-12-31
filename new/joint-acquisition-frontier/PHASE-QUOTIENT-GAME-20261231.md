# Phase quotient game: exact selective readout and non-monotone acquisition cost

31 December 2026. Extends the [coherent phase readout theorem](COHERENT-PHASE-READOUT-20261231.md) from full reconstruction to precise force/record target demands, including individual parity or a common quotient. This is a scoped application of character support group discrimination, not a priority claim for its known general framework.

## Model

Let A be the finite abelian group of residual relative phases on the calibrated mobile carrier, after the known unsigned permutation and tensor effect have been cancelled as in the existing K4 experiment. The admitted query schedule has reachable character set S⊆Â, using the exact forward/inverse/coherent-direction model of the companion proof. State preparation, routing, installed oracle, root phase reference and final coherent measurement are declared capabilities. No new probability distribution on events is postulated. We consider this explicit decision game: recover only the quotient class x+B for an allowed phase label x∈A, where B≤A is a specified subgroup. The game score is one for correct class, zero otherwise. Uniform averaging over these finite labels provides an upper bound on any worst-case score, not a physical stochastic transition law.

The annihilator H=B^⊥≤Â consists of the characters trivial on B. There are N=|A/B|=|H| target classes. Let D=max over character cosets γH of |S∩γH|.

**Theorem.** Optimal worst-case probability of correctly identifying x+B under the specified schedule is exactly D/N. The probability of success averaged over uniform x is also exactly D/N. Hence the requested quotient is fully recoverable with certainty iff S contains a full character coset of H. It is not necessary to reconstruct all of A. This is an exact operational force/cover criterion for this query model. Neither an arbitrary nonlinear target, nor arbitrary adaptive choice of query direction, is covered.

### Proof of the converse

The output of any coherent algorithm (purified if needed, with fixed direction schedule or the advertised coherent direction oracle) has a character expansion ψ_x=Σ_(χ∈S) χ(x)v_χ. The vectors v_χ need not be orthogonal. Norm one for every x and character orthogonality imply Σ||v_χ||²=1. Partition S by the restrictions r=χ|_B. Averaging input labels uniformly within a fixed coset x+B yields the output density
ρ_(x+B)=Σ_r |ψ_(r,x)⟩⟨ψ_(r,x)|,
where ψ_(r,x)=Σ_(χ|B=r)χ(x)v_χ. This follows because the average of χ(b)overline(χ′(b)) on B is zero unless the restrictions coincide. It does not assume these blocks occupy mutually orthogonal spaces.

For any POVM M_C indexed by quotient classes C, use Cauchy–Schwarz:
||M_C^(1/2) ψ_(r,x)||² ≤ D_r Σ_(χ|B=r)||M_C^(1/2)v_χ||²,
where D_r is the number of available characters with restriction r. Summing over C and r gives at most max_r D_r times Σ||v_χ||² = D, since Σ_C M_C=I. Divide by N to bound uniform average success. Therefore worst-case success cannot exceed D/N either. Equal restrictions on B are exactly the cosets of H in Â.

### Matching strategy

Choose the largest coset of H contained in S to the extent of its D reachable characters. Prepare one orthogonal path register for each of these characters and their known legal query paths, in uniform superposition, and query the installed effect on the chosen paths. They share the same character restriction to B, so each input class C produces the same output ray within that coset. On these D path coordinates, the N quotient states form a tight frame: character orthogonality over A/B gives Σ_C |ψ_C⟩⟨ψ_C|=(N/D)I_D. Thus POVM M_C=(D/N)|ψ_C⟩⟨ψ_C| resolves identity on the reachable span and succeeds with exactly D/N for every actual input x. This attains the average and worst-case bound. It does not require a random physical source; the uniform superposition and allowed path readout are the quantum resources explicit in the declared interface.

## Exact K4 selective-query table

For d=3 and even m=4, A={(x₁,x₂,x₃) in Z₄³: sum even}. Its character indices are modulo (2,2,2). Identify the half-sum parity as (x₁+x₂+x₃)/2 mod2, well-defined because the sum is even in Z₄. The three single phase parities have one relation, so jointly have four values.

| Target | Distinct answers | Exact forward uses | Fixed mixed uses | Coherent forward/inverse choices |
|---|---:|---:|---:|---:|
| x₁ modulo 2 | 2 | 2 | 2 | 1 |
| half summed phase parity | 2 | 3 | 3 | 2 |
| x₁ in Z₄ | 4 | 3 | 3 | 2 |
| x₁−x₂ in Z₄ | 4 | 3 | 3 | 2 |
| all individual phase parities | 4 | 2 | 2 | 2 |
| two full relative phases | 16 | 4 | 4 | 3 |
| all relative phases | 32 | 5 | 4 | 3 |

The one-bit half-sum question is strictly more expensive than the two-bit all-parities question with forward or fixed directions. This does not violate monotonicity for refinement: the two questions are not nested. Having all individual parities does not determine the half-sum, because changing one coordinate by 2 preserves every parity while flipping the half-sum. In the fixed-schedule model, the two-full-phase demand after three queries has optimal success 15/16 even though full exact readout needs four; forward only after three has success 13/16. For full phase identification after two forward plus two inverse uses success is 31/32, whereas changing to three forward and one inverse gives 32/32. These are exact game-loss numbers, not heuristic entropy estimates.

The full success numerator for every schedule budget up to five is in phase-game-replay.json, denominators specified by the target-class count. Direct exact enumeration over reachable character sets and coset occupancy reproduces the table.

## Direct connection to the force/return architecture

A retained record's sufficiency is target-sensitive. Here the additional choice is not only which record distinguishes the target quotient, but which lawful controlled-query character modes are available to acquire that record. The same phase system, root, actual action and signed carrier admits exact resource tradeoffs. This gives a concrete common experiment for the entropy/hidden-return/game/compiler strands: the loss is 1−D/N for this stated adversarial guessing game, not an identification of every entropy or return defect with game loss. The exact distinction between unknown event history and target quotient remains in place.

Credit [Copeland and Pommersheim, Quantum query complexity of symmetric oracle problems (2021)](https://quantum-journal.org/papers/q-2021-03-07-403/), an existing group-character coset-identification framework. The proof here specializes to the phase-path support of the Obelisk carrier and derives exact schedule/target costs. Coherent choice and Fourier readout have not been shown as lawful native .obl primitives; their construction or obstruction is the shared next task. No native, physical or Lean replay is claimed.