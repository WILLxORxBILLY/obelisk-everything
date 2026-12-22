# The exchange across the interface, with both maps left as they are

**tracker #225 (third continuation).** Checked numbers show the arithmetic is right; they do not show that any model here is your theory. Everything here is candidate mathematics. Nothing is adopted. The exchange laws used are examples, not candidates, and neither map is changed.

Agent-written, 2026-11-14, by the worker session on branch `claude/stokes-hermitian-cone-c382c2`, on your typed request of today: "Determine whether the incompatible interface maps admit a conservative reduced exchange law, and identify the minimum angular or interfacial information required to make that law autonomous. Test whether axial symmetry suffices, whether additional angular modes are necessary, and whether eliminating them produces a quantifiable memory kernel. Do not change either geometric transformation merely to force compatibility." It follows [CYLINDER-AND-FOLD.md](CYLINDER-AND-FOLD.md). **Checked** means a check in [verify_exchange.py](verify_exchange.py) (4 checks pass; 6 planted errors caught). **By hand** means a proof written here. Review: [exchange-review.md](exchange-review.md) (pass with changes: no blocking finding, 3 major, 7 minor; what was done is in the log at the end; the changes are not rechecked). The answer is about the cylinder setup the request refers to; your ruling W-092 leaves the cylinder out of the model and is unchanged.

## The answer, in plain words

**Yes, a conservative exchange law exists with both maps untouched.** Archimedes' map loses nothing of the outside. The interface is crushed onto the centre line, but the angle is still there: it is the direction from which the centre line is approached. So the outside's amount at the interface point at depth D and angle θ is the value the half ball's field tends to as the centre line is approached at depth D from direction θ. The fold puts the inside's amount for that same interface point at the hemisphere point of the same depth and angle. An exchange law pairs the two. Whatever leaves one arrives in the other, so the total is conserved exactly.

**The least information that makes the law autonomous** (able to run on its own data) has two parts:

1. *Angular.* On the outside, the value at the centre line for each direction of approach, not one value per depth. On the inside, the amounts round each circle of the hemisphere.
2. *Interfacial.* On the inside, more than the column's total whenever what flows back depends on depth. For a column of two cells that is one more number, the amount at its top. For a longer column the top amount is not enough either: the whole profile along the column is needed, or a memory term. If the return is the same from every depth, the totals suffice.

**Axial symmetry suffices when it is the law's.** If the law treats every angle alike and the state is the same at every angle, it stays so, and one value per depth on each side is all there is. If the law treats every angle alike and is proportional to the amounts, the angle averages have a law of their own whatever the state, and the other angular patterns never reach them. A state that is the same at every angle is not enough by itself: a rate that varies with angle spoils it at once.

**More angular patterns are necessary otherwise.** If the exchange rate varies with angle, or the law is not proportional to the amounts, the averages alone do not determine their own future.

**Removing them gives a memory kernel that can be written down**, in a model of one ring of the interface. For an exchange rate k0 + 2 k1 cos θ with spreading round the ring at rate D on both sides, the difference between the two averages obeys its plain law at rate 2 k0, plus a memory term with kernel 8 k1² e^(−(D + 2 k0) τ) to leading order. Its memory time is 1/(D + 2 k0). The exact kernel is a continued fraction. Removing depth gives a second kernel of the same kind.

## The statements

Model at one depth. The interface there is a ring. a(θ) is the outside's amount at the ring, c(θ) the inside's. Both spread round the ring (rates De, Di, in units where the first angular pattern fades at that rate) and exchange at rate k(θ)(a − c). This one-ring model is an assumption of mine, not a consequence of the geometry: in the cone the outside's value at a ring is the edge value of a field in three dimensions, and rings at different depths are coupled through it. What carries over to the cone without the model is statement 3: under any linear law that treats every angle alike, the angle-averaged fields have a law of their own. The kernels and numbers of statements 5 to 7 belong to the model.

**1. A conservative law exists, with neither map changed.** The pair (depth, direction of approach to the centre line) names one interface point, and so one hemisphere point. Any rule that says how much crosses each interface point is a rule between those two places. The outside loses that amount through a thin tube round the centre line; the hemisphere point gains it. The total is conserved identically. The two places are not next to each other in the picture; nothing else is lost. By hand (CYLINDER-AND-FOLD statement 7, third case). Checked on the model: EX-02 (the total drifts by 2 × 10⁻¹⁶).

**2. What is lost by reading the half ball as an ordinary field.** A field that is continuous at the centre line has one value there for each depth. That value is the angle average of a. Every other angular pattern of a is a jump of the field at the centre line. Taking that value as the reduced datum, the reduced pair "one centre-line value per depth, one circle total per depth" is the pair of angle averages. This is the natural reading, not the only possible one. On the half ball's side the exchange is a sink along the centre line, and the flow per unit area grows without bound as the line is approached. By hand.

**3. Axial symmetry suffices for a proportional law.** If k is the same at every angle and the law is linear, the angular patterns evolve separately, and the pair of averages (a₀, c₀) has the law a₀′ = −k (a₀ − c₀), c₀′ = +k (a₀ − c₀) whatever the other patterns do. Checked: EX-01 (two states with the same averages and different patterns have identical averages at all later times).

**4. It does not suffice for a law that is not proportional.** For the rate a(1 − c), two states with averages 0.5 and 0.4 exchange at 0.300 if level and at 0.255 if both carry the pattern 0.3 cos θ. The averages do not fix the exchange. Checked: EX-01.

**5. A rate that varies with angle needs more patterns, and removing them gives memory.** With k(θ) = k0 + 2 k1 cos θ, each pattern feeds its neighbours. Keeping only the averages, the exact law is

    x′(t) = L x(t) + ∫₀ᵗ K(t − s) x(s) ds,    x = (a₀, c₀),

for a start with no other patterns (a start with other patterns adds a term that depends on them), where L is the plain law and K is fixed by the patterns removed. It reproduces the full law to 2 × 10⁻⁶ and conserves the total; the same law without the memory term misses by 0.026 in the worked case (k0 = 0.9, k1 = 0.35, De = 0.7, Di = 1.3, start (1, 0.2), up to time 2). Checked: EX-02. By hand: the kernel is the standard one for a linear law with some variables removed.

**6. The kernel, when both sides spread alike (De = Di = D).** The difference d = a₀ − c₀ obeys

    d′(t) = −2 k0 d(t) + ∫₀ᵗ K(t − s) d(s) ds,    K(τ) = 8 k1² e^(−(D + 2 k0) τ) + terms of order k1⁴.

Exactly, the kernel's transform is the continued fraction 8 k1² / (s + γ₁ − 4 k1² / (s + γ₂ − 4 k1² / (s + γ₃ − …))) with γ_m = m² D + 2 k0. The exchange rate that results is the root of rate = 2 k0 − 8 k1² / (D + 2 k0 − rate), that is ½[(D + 4 k0) − √(D² + 32 k1²)], up to k1⁴, for k0 ≥ 2|k1| (so that the rate is never negative at any angle): 1.732 for k0 = 0.9, k1 = 0.1, D = 1.1 (the full law's slowest exchange rate is 1.731), against 1.8 with no variation. Reading the memory as instant gives 2 k0 − 8 k1²/(D + 2 k0) = 1.772, which is right only when spreading is fast compared with exchange. Variation with angle slows the exchange of the averages in this model; the refuter gives a proof for equal spreading and a level start in its report, and found no exception in 300 random cases with unequal spreading. Checked: EX-03 (the kernel's error falls as k1², the rate's as k1⁴; a planted error that reads the memory as instant is caught).

**7. Depth gives a second kernel.** For a column of two cells exchanging at rate e each way and returning to the outside from its top only at rate k, the return in terms of the column's total n is (k/2) n(t) − ∫₀ᵗ (k²/4) e^(−(2e + k/2)(t − s)) n(s) ds, for a column that starts level and takes nothing in. So for two cells the interfacial information is one number per column, the amount at its top, and leaving it out costs a memory of length 1/(2e + k/2). For three or more cells the top amount and the total together still do not fix the future (the refuter's example: two starts with top 0.4 and total 1.0 have tops 0.195 and 0.231 at time 1). Checked: EX-04.

## What is and is not needed

| Law | State | Least information for an autonomous law |
|---|---|---|
| treats every angle alike | the same at every angle | one value per depth on each side |
| same at every angle, proportional | any | the two angle averages per depth |
| rate varies with angle (one harmonic) | any | the averages and a memory kernel; or all patterns the chain reaches |
| not proportional | any | more than the averages (statement 4); how much more is not worked out here |
| the return depends on depth | any | also the profile along each column (for two cells, the amount at the top), or a memory kernel in the column totals |

## What this does not establish

A law for the exchange. Anything beyond linear laws for statements 5 to 7; for laws that are not proportional the removal is not a single kernel. The kernel for a continuous column (only two cells are worked). Constants for the actual ring at each depth, which depend on the depth and on the laying. Anything about your ruling W-092, which is unchanged.

## Known mathematics used, not opened

Removing variables from a linear law leaves a law with memory (Mori; Zwanzig; Schur complements). Fourier patterns on a circle.

## Review log

The refuter (starscream, on Opus) reviewed commit `bf6a69b6`: **pass with changes**, no blocking finding, 3 major, 7 minor. It derived every formula and number of statements 1 to 7 itself and got the same results. The findings were in the plain words and the table. All are applied above; the changes are not rechecked.

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | major | "A state the same at every angle suffices under any law" contradicts statement 5 | Restricted to laws that treat every angle alike, in the plain words and the table |
| 2 | major | "The amount at the top of each column" is not enough beyond two cells, and not needed when the return is the same from every depth | Reworded in the plain words, statement 7 and the table; its three-cell example quoted |
| 3 | major | The one-ring model was presented as following from the geometry | Now marked as an assumption; what carries over to the cone without it is stated |
| 4 | minor | Statement 2's "exactly" is a convention | Reworded |
| 5 | minor | "Always slows" had no proof | Now attributed to the model, with the refuter's proof and test cited |
| 6 | minor | Unstated conditions: k0 ≥ 2\|k1\|; a start with no other patterns | Stated |
| 7 | minor | The start behind 0.026 was not given | Given |
| 8 | minor | 1.732 is the leading-order root; the full law gives 1.731 | Both quoted |
| 9 | minor | Check gaps: the fast-spreading rate tested only at D = 400; the rate compared with any eigenvalue; conservation tested only in the model | Stand as limits of the checks |
| 10 | minor | The sink on the centre line is singular; the answer is about the cylinder setup | Both stated |

The refuter could not confirm from the ledger that the request quoted at the top was typed by you; it is quoted from this session's own conversation.
