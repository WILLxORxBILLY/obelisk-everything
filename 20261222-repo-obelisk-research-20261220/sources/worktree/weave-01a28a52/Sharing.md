# Which control choices turn one hidden bit into many?

[Calculation](sharing.py) · [Exact counts](sharing.log) · [Single controller and finite minimum](Theorem.md)

Take n copies of the five-bit governor predictor. Every tuple of starts is possible. We need the vector of next receivers at any chosen stopping time. The machine may implement the joint answer in any way, including a single shared closed quantum memory. Each individual can be contacted, rotated and reset in projection. **Who can choose their commands separately?**

At depth nine the same two individual response problems give four different exact answers.

| Permitted commands | Predictive classes | Reversible states or Hilbert dimension | Exponential base |
|---|---:|---:|---:|
| Send the same command to both | 1,024 | 41,340 | φ |
| Contact or rotate one at a time, reset together | 1,024 | 173,456 | root of r³=(r+1)² |
| Independently contact, rotate or idle, reset together | 1,024 | 275,228 | (1+√13)/2 |
| Choose every command independently | 1,024 | 702,244 | φ² |

Here φ=(1+√5)/2. All four rows start at 4, 16, 256 dimensions through depths zero, one and two. The common observations alone miss this cost. The example holds the starts, answer, local state transitions and individual future classes fixed.

## A formula for any number of copies

Allow arbitrary tuples of A (ordinary contact), S (rotation) and idle from a fixed menu. Each coordinate must have A and S somewhere in its projection. The only additional command is simultaneous E, clearing all z bits. Form the binary mask of A positions for each reversible tuple. Let d(z) be the least number of masks whose XOR is z, with d=∞ if unreachable. Write N_j for the number of masks of states z at distance j from zero, counting each z once regardless of how many paths reach it. In particular N₀=1.

**The exact asymptotic base r is the unique positive solution**

    r = Σ_{finite j} N_j r^(−j).

More precisely, for fixed n the optimum at horizon h is Θ(r^h). This calculation uses the [finite exact recurrence and stable quotient bound](../Five-01a289a3/Derivations/Growth.md). Here is why a distance in command space controls a memory dimension.

1. For every coordinate any local word in A,S can be lifted to a tuple word of the same length. Different starts differ on some coordinate, which has a distinguishing local word through depth three. The full vector reveals that difference irrespective of how the other copies move. The depth-three partition is discrete.
2. First price full state readout at every stop. At depth zero each logical state costs one. Every z block has 16ⁿ ordinary labels. An A,S,idle tuple gives a bijection between whole blocks, translating z by its mask. The joint clear gives each ordinary label at z=0 exactly one predecessor from every block. Uniform weights within a block therefore persist by induction.
3. Write w_t(z) for that weight and u_t=w_t(0). Then u_{t+1}=Σ_z w_t(z). At every other z take the maximum of the old value and the translated neighboring values. Since u is nondecreasing and starts at one, this propagates the most recent available value of u along shortest paths. Thus w_t(z)=u_{t−d(z)}, defining nonpositive indices and unreachable values as one. This is an induction by one edge of a shortest path, with no faster route by the triangle inequality.
4. For t at least the largest finite distance, u_{t+1}=Σ_j N_j u_{t−j}+b where b counts unreachable z. With m=Σ_j N_j≥2, adding b/(m−1) to every u removes the constant. The claimed root exists uniquely above one by monotonicity. Its powers satisfy the homogeneous recurrence. Bounding the positive initial window between two positive multiples of those powers proves the growth claim by induction.
5. The full readout costs 16ⁿ u_{h+1}. For the actual receiver question, use full readout as an upper bound. For a lower bound, the first h−3 transfers operate between discrete classes. Subsequent transfers cannot decrease total weight because idle is available. Three steps of difference leave the exponential base unchanged.

A single shared mask of all ones gives 1+r⁻¹=r for every n. Allow each unit mask and the binomial shells give r=(1+1/r)ⁿ. Allow every mask and obtain r=1+(2ⁿ−1)/r. Independent resets fall outside this hypothesis. The exact product theorem then gives φⁿ. This distinguishes the effect of choosing who acts from the effect of choosing who forgets.

Two consequences sharpen the distinction. Adding a mask which shortens even one distance strictly increases the base, since it strictly increases the right side at the old root. Adding a new rotation tuple with an existing mask leaves the base unchanged, even if the short experiments change. The derivation concerns exact closed devices under the specified menu. Physical control of E, errors, public records, preparation restrictions or discarded environments would require separate analysis.

## Same generated Pauli algebra, different price

[Native word and comparison program](masks.py) · [Numbers](masks.log) · [First comparison](receipts/pairing0.json) · [Second comparison](receipts/pairing1.json)

On four copies take the four individual contact commands and add just one more. Let it contact either the first two together or all four together. Rotations may be chosen separately and the only reset remains joint. The extra contact in either system can already be composed from the original four. The two systems have **exactly the same generated transformations**, even including reset. The stable response classes for the two systems on the same starts are identical. The difference is which compositions take one step.

For the projected hidden bits a contact mask m acts as the binary translation X(m). A phase probe Z(p) multiplies the z basis vector by (−1)^(p·z). Crossing them twice gives the scalar (−1)^(p·m), by direct evaluation. These operators describe the projected reversible subsystem. Treating Z as a formal probe does not give the receiver a free physical z measurement. Since both systems include the four unit translations and four unit phase probes, both generate the full four-cell matrix algebra. Indeed the 256 signed basis representatives X(m)Z(p) are orthogonal under trace, by zero diagonal for a nonzero shift and balanced parity for a nonzero phase. Obelisk checks all 40 generator crossings and returns alternating rank eight in each case.

Yet the first menu has distance counts (1,5,7,3), the second (1,5,10). In the first, the first two positions cost one if nonzero and the last two cost their Hamming weight, giving (1+3t)(1+t)². In the second, weight k costs min(k,1+4−k), since the all-four operation need occur at most once. The growth bases are approximately **3.269738** and **3.367047**. Moving three vectors from distance three to two strictly raises the root. The full-state costs divided by 16⁴ start at 16,31,121 in both systems, then separate at 391 versus 436. These last counts concern full readout. The asymptotic separation applies even when asking only for the vector of receivers.

Thus algebraic closure answers which transformations are possible. Keeping the marked commands answers how soon they can be used. Under a deadline with reset, that extra distinction changes the exponential rate of exact reversible storage.