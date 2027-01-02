import Std
namespace Horizon
-- An event either increments around a cycle or fires the delayed contact.
inductive Cmd | turn | contact
open Cmd
def report (m : Nat) (fault : Bool) (s : Nat) : List Cmd → List Bool
| [] => []
| turn :: w => decide (s = m) :: report m fault (if s = m then 0 else s+1) w
| contact :: w => false :: report m fault (if fault && decide (s=m) then 1 else 0) w

theorem hidden (m s : Nat) (f : Bool) (w : List Cmd) (h : w.length+s ≤ m) :
    report m f s w = List.replicate w.length false := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    simp only [List.length_cons] at h
    have hs : s ≠ m := by omega
    cases a with
    | turn => simp [report,hs,List.replicate_succ, ih (s+1) (by omega)]
    | contact => simp [report,hs,List.replicate_succ, ih 0 (by omega)]

theorem same (m s : Nat) (w : List Cmd) (h : w.length+s ≤ 2*m) :
    report m false s w = report m true s w := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    simp only [List.length_cons] at h
    cases a with
    | turn =>
      by_cases hs : s=m
      · simp [report,hs, ih 0 (by omega)]
      · simp [report,hs, ih (s+1) (by omega)]
    | contact =>
      by_cases hs : s=m
      · simp [report,hs,hidden m 0 false w (by omega),hidden m 1 true w (by omega)]
      · simp [report,hs,ih 0 (by omega)]

theorem turns (m n s : Nat) (f : Bool) (w : List Cmd) (h : s+n ≤ m) :
    report m f s (List.replicate n turn ++ w) =
    List.replicate n false ++ report m f (s+n) w := by
  induction n generalizing s with
  | zero => simp
  | succ n ih =>
    have hs : s ≠ m := by omega
    have k := ih (s+1) (by omega)
    rw [show s+1+n=s+(n+1) by omega] at k
    simp [report, hs, List.replicate_succ,k]

theorem detect (m : Nat) :
    let a := List.replicate (m+1) turn
    report (m+1) false 0 (a ++ [contact] ++ a) ≠ report (m+1) true 0 (a ++ [contact] ++ a) := by
  dsimp
  rw [List.append_assoc, turns _ _ _ false _ (by omega), turns _ _ _ true _ (by omega)]
  have k (f : Bool) (s : Nat) (h : s ≤ 1) :
      report (m+1) f s (List.replicate (m+1) turn) =
      List.replicate m false ++ report (m+1) f (s+m) [turn] := by
    rw [List.replicate_succ']
    exact turns (m+1) m s f [turn] (by omega)
  simp [report, k false 0 (by omega), k true 1 (by omega), Nat.add_comm]

-- Basis interpolation. If contact probabilities factor on generating rows
-- and columns, they factor on all finite bilinear combinations.
def mass {ι : Type} (a : ι → Rat) (l : List ι) := (l.map a).sum
theorem factors {ι κ : Type} (p : ι → κ → Rat) (a : ι → Rat) (b : κ → Rat)
    (h : ∀ i j, p i j = a i * b j)
    (u : ι → Rat) (v : κ → Rat) (xs : List ι) (ys : List κ) :
    mass (fun i => u i * mass (fun j => v j * p i j) ys) xs =
    mass (fun i => u i * a i) xs * mass (fun j => v j * b j) ys := by
  have aux (i : ι) : mass (fun j => v j * p i j) ys = a i * mass (fun j => v j * b j) ys := by
    induction ys with
    | nil => simp [mass]
    | cons j ys ih =>
      unfold mass at *
      simp only [List.map_cons,List.sum_cons,h] at *
      grind
  induction xs with
  | nil => simp [mass]
  | cons i xs ih =>
    unfold mass at *
    simp only [List.map_cons,List.sum_cons] at *
    have := aux i
    grind
#print axioms hidden
#print axioms same
#print axioms turns
#print axioms detect
#print axioms factors
end Horizon
