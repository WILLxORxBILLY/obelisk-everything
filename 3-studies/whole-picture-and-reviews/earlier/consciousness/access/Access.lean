import Close
namespace Access
open LoopPair Device Four
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 10000000
set_option synthInstance.maxSize 1500
set_option synthInstance.maxHeartbeats 4000000

/-- Full input to the selector, the chosen axis and own successor. -/
def view (s : S) := (s.1,outsideBit s.2,q s,(act s).1)
def path (a b : Bool) (n : Nat) := act^[n] (start a b)
def agreement (a b : Bool) := !(a ^^ b)

theorem own :
    ∀ a b : Bool, q (start a b) = (if a then C else B) ∧
      q (start a b).swap = (if b then A else C) := by decide +kernel

theorem local_rows : ∀ i : Fin 10, ∀ a b : Bool,
    view (row i a b) = view (row i a false) ∧
    view (row i a b).swap = view (row i false b).swap := by decide +kernel

theorem local_path (a b : Bool) (n : Nat) :
    view (path a b n) = view (path a false n) ∧
    view (path a b n).swap = view (path false b n).swap := by
  unfold path
  rw [step_n,step_n,step_n]
  exact local_rows _ _ _

theorem cannot_left {α : Type} (observe : S → α)
    (same : ∀ a b n, observe (path a b n) = observe (path a false n)) :
    ¬ ∃ decoder : (Nat → α) → Bool, ∀ a b,
      decoder (fun n => observe (path a b n)) = agreement a b := by
  rintro ⟨decoder,spec⟩
  have h := congrArg decoder (funext (same false true))
  rw [spec,spec] at h
  contradiction

theorem cannot_right {α : Type} (observe : S → α)
    (same : ∀ a b n, observe (path a b n) = observe (path false b n)) :
    ¬ ∃ decoder : (Nat → α) → Bool, ∀ a b,
      decoder (fun n => observe (path a b n)) = agreement a b := by
  rintro ⟨decoder,spec⟩
  have h := congrArg decoder (funext (same true false))
  rw [spec,spec] at h
  contradiction

theorem neither :
    (¬ ∃ D : (Nat → X × Bool × X × X) → Bool, ∀ a b, D (fun n => view (path a b n)) = agreement a b) ∧
    (¬ ∃ D : (Nat → X × Bool × X × X) → Bool, ∀ a b, D (fun n => view (path a b n).swap) = agreement a b) :=
  ⟨cannot_left view (fun a b n => (local_path a b n).1),
   cannot_right (fun s => view s.swap) (fun a b n => (local_path a b n).2)⟩

/-- At round 7 only, the left cell uses the updated right answer. -/
def rightFirst (s : S) : S :=
  let y := (act s).2
  (turn (pick s.1 (outsideBit y)) s.1,y)
def shifted (a b : Bool) := rightFirst (row 7 a b)

theorem pulse : ∀ a b : Bool, q (row 7 a b).swap = linked ∧
    outsideBit (row 7 a b).2 = true ∧
    outsideBit (shifted a b).2 = false ∧
    outsideBit (shifted a b).1 = a ∧ secret (shifted a b) = (a,b) := by
  decide +kernel

theorem rejoin : ∀ a b : Bool, act^[6] (shifted a b) = row (if a then 4 else 6) a b := by
  decide +kernel

theorem tail (a b : Bool) (n : Nat) :
    act^[n] (act^[6] (shifted a b)) =
      act^[n] (path a b (if a then 4 else 6)) := by
  rw [rejoin]
  unfold path
  rw [step_n]
  cases a <;> rfl

theorem compare : ∀ a b : Bool,
    let s := act^[10] (shifted a b)
    secret s = (a,b) ∧ publicBits s = (a,false) ∧
    (q s.swap = C ↔ a = b) ∧
    (q s.swap = A ↔ a ≠ b) ∧
    (act s).2.1 = (a ^^ b) := by decide +kernel

/-- One of the two signals is indispensable to any new local result.
A cut that transmits the same values cannot transmit a hidden bit. -/
theorem cut {X M : Type} (update : X → M → X) (x y : Nat → X) (r t : Nat → M)
    (h : x 0 = y 0) (u : ∀ n, x (n+1) = update (x n) (r n))
    (v : ∀ n, y (n+1) = update (y n) (t n)) (same : ∀ n, r n = t n) :
    ∀ n, x n = y n := by
  intro n
  induction n with
  | zero => exact h
  | succ n ih => rw [u,v,ih,same]

#print axioms own
#print axioms local_path
#print axioms neither
#print axioms pulse
#print axioms rejoin
#print axioms tail
#print axioms compare
#print axioms cut
end Access

namespace Access
open LoopPair Device Four
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 10000000
set_option synthInstance.maxSize 1500

/-- At left secret one, the changed timing rejoins immediately at round 8. -/
theorem instant : ∀ b : Bool, shifted true b = row 8 true b := by decide +kernel
theorem after (n : Nat) (b : Bool) :
    act^[n] (shifted true b) = row (phase (n+8)) true b := by
  rw [instant]
  have t : row 8 true b = act^[8] (start true b) := by rw [step_n]; rfl
  rw [t, ← Function.iterate_add_apply, step_n]

theorem public_collision (n : Nat) :
    publicBits (act^[n] (shifted true true)) =
      publicBits (act^[n] (shifted true false)) := by
  rw [after,after]
  exact (observations _ true true).2.1.trans (observations _ true false).2.1.symm

#print axioms public_collision
end Access
