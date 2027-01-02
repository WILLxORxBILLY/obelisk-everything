import CoherentErase

/-! A literal routing obstruction persists through finite sums of
paths, arbitrary diagonal filters and composition. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent
def last (s : S) := s.2.2.2.1
theorem pinned (s : S) (w : List Op) : last (wordRun s w) = last s := by
  induction w generalizing s with
  | nil => rfl
  | cons o w ih =>
    rw [wordRun,ih]
    cases o <;> rfl

def located (t : V) (v : Amp) := ∀ s, last s ≠ t → v s = 0
inductive Circuit : (Amp → Amp) → Prop
| run (w : List Op) : Circuit (evolve w)
| filter (f : Amp) : Circuit (fun v s => f s * v s)
| add {f g} : Circuit f → Circuit g → Circuit (fun v s => f v s + g v s)
| chain {f g} : Circuit f → Circuit g → Circuit (fun v => g (f v))

theorem confined {C : Amp → Amp} (c : Circuit C) (t : V) (v : Amp) (h : located t v) :
    located t (C v) := by
  induction c generalizing v with
  | run w => exact fun s e => h _ (by rw [pinned]; exact e)
  | filter f =>
    intro s ne
    simp only [h s ne]
    grind
  | add _ _ ih jh =>
    intro s ne
    simp only [ih v h s ne,jh v h s ne]
    grind
  | chain _ _ ih jh => exact jh _ (ih v h)

theorem trapped {a b : V} (k : active a b) {C : Amp → Amp} (c : Circuit C)
    (u v : Bool × Bool) (d : u.2 ≠ v.2) (e : C (ray a b u) = C (ray a b v)) :
    C (ray a b u) = fun _ => 0 := by
  have p (w : Bool × Bool) : located (orient a b w.2).2 (C (ray a b w)) := by
    apply confined c
    intro s ne
    have l (i : Bool) : s ≠ point a b w i := fun z => ne (z ▸ (rfl : last (point a b w i) = _))
    simp only [ray,diff,atom,l,ite_false]
    grind
  have diffY : (orient a b u.2).2 ≠ (orient a b v.2).2 := by
    have m := k.2.2
    unfold orient
    split <;> split <;> simp <;> grind
  funext s
  by_cases he : last s = (orient a b u.2).2
  · rw [e]
    exact p v s (he ▸ diffY)
  exact p u s he

theorem outside {a b : V} (k : active a b) : ¬ Circuit (project a b) := by
  intro c
  have x := trapped k c (false,false) (true,true) (by decide)
    ((sharp k _ _).mpr rfl)
  have h := survives k (false,false)
  rw [x] at h
  grind
end Erasure
#print axioms Erasure.pinned
#print axioms Erasure.confined
#print axioms Erasure.trapped
#print axioms Erasure.outside
