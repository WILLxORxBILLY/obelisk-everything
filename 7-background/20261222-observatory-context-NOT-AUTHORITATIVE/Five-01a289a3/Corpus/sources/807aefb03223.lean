import Obelisk.Recovery
namespace Futures
set_option maxHeartbeats 5000000
-- Four singleton positions A, B, C, D and one block of k >= 2 other vertices.
-- The last diagonal bit represents edges between distinct members of the block.
def rows : Array (Array Nat) := #[
  #[22,21,19,0,23], #[22,1,17,0,21], #[6,1,17,0,20],
  #[14,5,19,1,20], #[28,4,19,1,21], #[28,4,27,21,29], #[30,29,27,23,31]]
def actions : Array (Nat × Nat) := #[(0,1),(2,0),(0,1),(2,0),(0,3),(2,1)]
def pair (t : Fin 6) := actions[t.val]'(by exact t.isLt)
def row (t i : Nat) := (rows[t]?.getD #[])[i]?.getD 0
def bit (x j : Nat) := (x >>> j) &&& 1
def size (k x : Nat) := bit x 0 + bit x 1 + bit x 2 + bit x 3 + k * bit x 4
def left (t : Fin 6) := row t (pair t).1 ^^^ (1 <<< (pair t).2)
def right (t : Fin 6) := row t (pair t).2 ^^^ (1 <<< (pair t).1)
def birth (k : Nat) (t : Fin 6) : Nat :=
  let l := left t
  let r := right t
  if size k l = 1 then 1 <<< (pair t).1
  else if size k l = 2 then
    if size k r = 1 ∧ r &&& l = r then l
    else if size k (l ||| r) ≥ 4 then 1 <<< (pair t).1 else 0
  else 0
def update (t : Fin 6) (i m : Nat) :=
  let b := (pair t).2
  let x := if i = b then row t i ^^^ left t else row t i ^^^ (bit (left t) i <<< b)
  if m = 0 then x else if i = 3 then m else x ||| (bit m i <<< 3)
theorem schedule : ∀ t : Fin 6, (pair t).1 < 3 ∧ (pair t).2 < 4 ∧
    bit (row t (pair t).1) (pair t).2 = 1 := by decide +kernel

theorem births (k : Nat) (hk : 2 ≤ k) (t : Fin 6) :
    birth k t = if t.val = 2 then 1 else 0 := by
  have h : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 := by omega
  rcases h with h|h|h|h|h|h <;> subst t
  · change (if 1+k*1 = 1 then 1 else if 1+k*1 = 2 then _ else 0) = 0
    split <;> first | omega | split <;> omega
  · change (if 0+k*1 = 1 then 4 else if 0+k*1 = 2 then
      (if 1+k*1 = 1 ∧ 18 &&& 16 = (18 : Nat) then 16 else if 1+k*1 ≥ 4 then 4 else 0) else 0) = 0
    repeat' first | omega | split
  · change (if 1+k*0 = 1 then 1 else _) = 1
    rw [ite_eq_left (by omega)]
  · change (if 1+k*1 = 1 then 4 else if 1+k*1 = 2 then _ else 0) = 0
    repeat' first | omega | split
  · change (if 1+k*1 = 1 then 1 else if 1+k*1 = 2 then _ else 0) = 0
    repeat' first | omega | split
  · change (if 2+k*1 = 1 then 4 else if 2+k*1 = 2 then _ else 0) = 0
    repeat' first | omega | split
theorem cycle (k : Nat) (hk : 2 ≤ k) (t : Fin 6) (i : Fin 5) :
    update t i (birth k t) = row (t.val+1) i := by
  rw [births k hk]
  exact (by decide +kernel : ∀ u : Fin 6, ∀ j : Fin 5,
    update u j (if u.val = 2 then 1 else 0) = row (u.val+1) j) t i
end Futures
#print axioms Futures.cycle

namespace Futures
def Reads {X R T : Type} (read : X → R) (goal : X → T) :=
  ∃ decoder : {y // ∃ x, read x = y} → T, ∀ x, decoder ⟨read x, x, rfl⟩ = goal x

-- One visible step can include any isomorphism-invariant observation.
variable {X O R : Type}
def possible (step : X → O → X → Prop) (x : X) : List O → Prop
  | [] => True
  | o :: w => ∃ y, step x o y ∧ possible step y w
theorem follow (step : X → O → X → Prop) (read : X → R)
    (lift : ∀ a b, read a = read b → ∀ o c, step a o c → ∃ d, step b o d ∧ read c = read d)
    (w : List O) (a b : X) (eq : read a = read b) :
    possible step a w → possible step b w := by
  induction w generalizing a b with
  | nil => exact fun h => h
  | cons o w ih =>
    rintro ⟨c,h,p⟩
    obtain ⟨d,t,e⟩ := lift a b eq o c h
    exact ⟨d,t,ih c d e p⟩

theorem future (step : X → O → X → Prop) (read : X → R)
    (lift : ∀ a b, read a = read b → ∀ o c, step a o c → ∃ d, step b o d ∧ read c = read d) :
    Reads read (possible step) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b eq
  funext w
  exact propext ⟨follow step read lift w a b eq,follow step read lift w b a eq.symm⟩

theorem noRecall {T : Type} (read : X → R) (goal : X → T)
    (a b : X) (same : read a = read b) (different : goal a ≠ goal b) :
    ¬ Reads read goal := by
  intro h
  exact different ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h a b same)

theorem lower {m n : Nat} (f : Fin m → Fin n) (ok : Reads f id) : m ≤ n := by
  have h := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have nd : ((List.finRange m).map f).Nodup :=
    List.pairwise_map.mpr ((List.nodup_finRange m).imp (fun ne e => ne (h _ _ e)))
  have bound := nd.length_le_of_subset (l₂ := List.finRange n) (fun _ _ => List.mem_finRange _)
  simpa only [List.length_map, List.length_finRange] using bound
end Futures
#print axioms Futures.future
#print axioms Futures.noRecall
#print axioms Futures.lower
