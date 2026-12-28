# Should the law be rebuilt on fixed cells? Proved: not as the fix

Agent-written 2026-11-09 (CST).

**The question.** After the simulation failed, I asked: "Shall I rebuild the law on fixed cells and rerun the declared simulation check, with a new frozen plan? Or hold for now?" His answer, 10:29 CST: "I don’t know should you? Prove whether you should or shouldn’t. That is the standard".

**Checks.** `notes/model-update-20261109/py/test_reach_across_compass.py`: 3 tests, all passing.

## 0. The answer

- **Rebuilding on fixed cells would not fix the failure, and it is not needed to fix it.** Theorem C below proves both.
- **What must change, under either reading of cells, is the premise that influence inside reality travels along the cone's downstream order.** Theorem C proves that, under that premise, no influence can ever carry the loop round, whatever carries it.
- **Fixed sites or moving bodies is then a choice of description, not of what the law can do.** It can be chosen to suit the data.

## 1. Theorem C: how far round the compass anything downstream can get inside reality

**Premise.** P-L, the light-cone reading: q is downstream of p (p ≼ q) when q − p lies in the closed cone {D ≥ N(lean)}.

**Theorem C.** Let p and q be points of reality with p ≼ q. Write θ for direction round the compass, D for depth, ρ for lean and σ for separation from A.
- **(a) For every cross-section of the cone (D-5 open):** q's direction is never the opposite of p's.
- **(b) For the round cross-section:** the angle between them is less than 90°. Precisely:

  cos(θ_q − θ_p) ≥ [D_p D_q + (σ_p² + σ_q²)/2] / (ρ_p ρ_q) > 0.

**Proof of (b).** p ≼ q gives ⟨q − p, q − p⟩ ≤ 0, so ⟨q,q⟩ − 2⟨p,q⟩ + ⟨p,p⟩ ≤ 0, so 2⟨p,q⟩ ≥ σ_p² + σ_q² > 0, since both points are in reality. And ⟨p,q⟩ = −D_p D_q + ρ_p ρ_q cos(θ_q − θ_p). Rearrange. ∎

**Proof of (a).** Suppose q's lateral part is −k times p's, with k > 0. Then:
- p ≼ q needs D_q ≥ D_p + N(q⊥ − p⊥) = D_p + (k + 1)N(p⊥);
- q in reality needs D_q < N(q⊥) = k·N(p⊥).

Together these give D_p + N(p⊥) < 0, which is impossible. ∎

**Corollary.**
- The downstream order is transitive. So the bound holds for every chain of steps through reality, of any length and through any number of intermediaries.
- No chain can leave reality through the order and come back, by R2(a).
- So, if influence travels along ≼:
  - no influence that starts at one part of the loop ever reaches the opposite part (any cross-section);
  - with the round cone, it never reaches even the next part, which is 90° away.
- A turn round the loop passes the opposite part, so it is impossible. This is so whether the influence is carried by moving bodies or passed between fixed sites.

**Checks.**
- `test_T1_…`: of 200,000 random cases, more than 20,000 are downstream pairs in reality. All are under 90° apart (the widest is 74.9°), and all meet the exact bound.
- `test_T2_…`: opposite directions are never downstream, for both the round and the square cross-section.
- `test_T3_…`: with a square cross-section, a downstream pair in reality can be more than 90° apart (here 110.9°). So the quarter-turn bound needs the round cone, and only the half-turn bound holds for every shape.

The simulation's one-hop failure (L4, test M10) is a special case of Theorem C.

## 2. What Theorem C decides

1. **Fixed cells are not sufficient.** A lattice whose state passes only downstream obeys Theorem C. It would fail the same way.
2. **Fixed cells are not necessary.**
   - Suppose influence inside reality is not bound to the downstream order, but runs over its own moments.
   - Then nothing forces a cell's depth to grow with its moments. Cells with identity need not drift apart, and the obstruction is gone under either reading.
   - The model's own premise text already allows this: "Depth is the order of derivation from A, not calendar time" (FORMAL-MODEL §13.1, S10). So does his "i'm already certain that "moments" in the model do not necessarily represent moments across time" (2026-11-08 15:38).
   - Whether the law then produces the three facts is not proved here. Rerunning the check decides that.
3. **What is proved necessary.**
   - Suppose the movement's cycle is a turn round the exchange-loop compass, as the model reads it (D-27 is still open). Then the premise P-Sig, "signals travel downstream", cannot hold inside reality.
   - It is replaced by **P-Sig′**: influence leaving the order is excluded, and influence inside reality runs over reality's own moments, at a finite speed per moment between neighbouring places.
   - The exclusion of influence from the order no longer rests on the cone's order. It rests on P-Det and R8(e): the order is deterministic and acts only by constraint.
4. **What this does to the results so far.**

   | Result | What happens to it |
   |---|---|
   | R2, no signal from the order | Its conclusion stands, resting now on P-Det and R8(e) |
   | R3, every picture of the order is stale | No longer forced by the geometry. Staleness now needs a finite speed inside reality, to be measured (MEASUREMENT-MAP §2.7). |
   | L1, L2, L4 of the minimal law (holding as hovering, stopping as falling in, the window as audience) | Properties of a law whose cells move along the downstream order, not of the space |
   | R8, the divergence route | The constraint part is unchanged. The rule that registered deposits act only as their emissions arrive is restated in reality's own moments. |
   | R1, R4 to R7, R9, the geometry of positions | Unchanged |

5. **Identity or lattice.** Theorem C applies to any carrier, so this choice does not decide what the law can do. Both readings have his words:
   - **Lattice:**
     - "is it that they just occupy the same inner cone cells so to speak, that those cells don't move but they update with new content?" (T7, for the inner cone);
     - "Wave amplitude" (E067, his pick for what each cell holds);
     - W-054, his pick "3" of the reading that an agent "is whatever moves cells toward a target pattern ... and is not itself a cell" (the wording is the Obelisk agent's).
   - **Identity:**
     - "same cell" (W-026);
     - "some agientic cells on the outside cluster and move etc on the basis of stale factspace" (T8).

   The data can choose. Fixed sites suit counts of activity at places in the space. Moving bodies suit tracking named actors.

## 3. So, should I?

- **Rebuild on fixed cells and rerun as before: no.** By Theorem C it would fail for the same reason if influence still travelled downstream. If it did not, fixed cells would not be what made the difference.
- **What the proof calls for:** rebuild the law under P-Sig′, so that influence inside reality runs over its own moments, at a finite speed per moment between neighbouring places. Keep every other term. Freeze a new plan, and rerun the same three checks.
- **The description for the simulation:** fixed sites, because the inner order already uses fixed cells, so the whole space then has one description. That is a choice for convenience, stated as one, and not something proved.

**Wording corrected 2026-11-09 10:58 CST.** Billy: "also remember that we're modeling across moments (of ____) rather than definitionally across time". Where this file said "time" for reality's dynamics ("its own time", "reality's own time", "ordinary time"), it now says "moments". The moment index is a variable he has not yet named, not calendar time by definition.
