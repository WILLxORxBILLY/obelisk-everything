/-
Total.lean -- D7, line 39: "Selection must be a total function of the agent's record with a fixed, specified tie-break." Lean 4.15.0 core only. No `sorry`.
A2 is "which permitted interaction is enacted". So at every record the selection gives back a pair that the law permits.
PREMISE, NO WAITING: the selection always gives back a pair. "Wait" is not an interaction; a formulation may add it, and then 1 and 2 fail (`waiting_lets_it_stop`).
-/
import State
namespace Total
open Bit Start State
variable {V σ : Type} {add : V → V → V} {B : V → V → Bool}
/-- a selection that is total on the worlds in W: wherever an other pair is present, it gives back a permitted one that is present -/
def TotalOn (here : σ → Prop) (B : V → V → Bool) (L : Law V σ) (W : (V → σ) → Prop) (sel : (V → σ) → V × V) : Prop :=
  ∀ s, W s → (∃ u v, here (s u) ∧ here (s v) ∧ B u v = true) → here (s (sel s).1) ∧ here (s (sel s).2) ∧ B (sel s).1 (sel s).2 = true ∧ L s (sel s).1 (sel s).2 = true
/-- **1. The law follows.** A nameless law that reads the present state only, with a selection that is total at one world whose meanings are closed and hang together, permits every other pair there. Decision 1 is not used. -/
theorem total_gives_all (R : Rules add B) (here : σ → Prop) (act : (V → σ) → V × V → V → σ) (ad : Adds here add act) (L : Law V σ) (n : Nameless add B L) (d4 : ReadsState here B act L)
    {T : V → Prop} (c : Closed add B T) (h : Hangs B T) (s : V → σ) (e : ∀ w, here (s w) ↔ T w) (sel : (V → σ) → V × V) (d7 : TotalOn here B L (· = s) sel)
    {x y : V} (hx : T x) (hy : T y) (xy : B x y = true) : L s x y = true := by
  obtain ⟨hp, hq, pq, l⟩ := d7 s rfl ⟨x, y, (e x).mpr hx, (e y).mpr hy, xy⟩
  have inv : ∀ a u v, T a → T u → T v → (L s (turn add B a u) (turn add B a v) = true ↔ L s u v = true) := by
    intro a u v ha _ _
    have w : L (fun z => s (turn add B a z)) = L s := d4 _ _ ((state_is_which here act ad _ _).mpr (by
      funext z; apply propext; show here (s (turn add B a z)) ↔ here (s z); rw [e, e]
      exact ⟨fun k => by have := turn_stays c R ha k; rw [turn_twice R] at this; exact this, turn_stays c R ha⟩))
    have k := n a s u v; rw [w] at k; rw [k]
  exact all_alike R c h (fun u v => L s u v = true) inv ((e _).mp hp) ((e _).mp hq) pq hx hy xy l
/-- **2. `noCopy` has no total selection.** From x and y it makes x + y, and at that record there is nothing it permits. -/
theorem noCopy_not_total (R : Rules add B) {u v : V} (uv : B u v = true) (sel : (V → Prop) → V × V) : ¬ TotalOn Here B (noCopy add B) (· = three add u v) sel := by
  intro t
  obtain ⟨hp, hq, pq, l⟩ := t _ rfl ⟨u, v, .inl rfl, .inr (.inl rfl), uv⟩
  rw [(go_or_stop (three_closed R u v) hp hq pq).2] at l; cases l
/-- "every other pair may act" has one: any way to pick an other pair that is present -/
theorem every_total (pick : (V → Prop) → V × V) (ok : ∀ s : V → Prop, (∃ u v, s u ∧ s v ∧ B u v = true) → s (pick s).1 ∧ s (pick s).2 ∧ B (pick s).1 (pick s).2 = true) :
    TotalOn Here B (every B) (fun _ => True) pick := fun s _ k => ⟨(ok s k).1, (ok s k).2.1, (ok s k).2.2, (ok s k).2.2⟩
/-- **3. With waiting, nothing follows.** If the selection may also give back "wait" (none), every law has a total one, `noCopy` included: always wait. -/
def TotalOrWait (here : σ → Prop) (B : V → V → Bool) (L : Law V σ) (sel : (V → σ) → Option (V × V)) : Prop :=
  ∀ s p, sel s = some p → here (s p.1) ∧ here (s p.2) ∧ B p.1 p.2 = true ∧ L s p.1 p.2 = true
theorem waiting_lets_it_stop (here : σ → Prop) (L : Law V σ) : ∃ sel, TotalOrWait here B L sel := ⟨fun _ => none, fun _ _ h => by cases h⟩
#print axioms total_gives_all
#print axioms noCopy_not_total
#print axioms every_total
#print axioms waiting_lets_it_stop
end Total
