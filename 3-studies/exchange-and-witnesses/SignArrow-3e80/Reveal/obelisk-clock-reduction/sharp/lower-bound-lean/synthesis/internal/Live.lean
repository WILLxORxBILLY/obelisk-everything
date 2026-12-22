import Rigidity
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor Seven
open scoped InnerProductSpace
noncomputable section
namespace Live
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
-- Only the seven blocks are live. The port outcome is forgotten after updating the block.
def pull : ℕ → (Q → Op X) → Q → Op X
  | 0, F => F
  | k+1, F => fun s => ∑ b : Bool, star (M.T b) * pull k F (step7 s b) * M.T b
theorem expansion (n : ℕ) (F : Q → Op X) (s : Q) :
    pull M n F s = ∑ w : Word n, star (Monitor.path M w) *
      F ((List.ofFn w).foldl step7 s) * Monitor.path M w := by
  induction n generalizing s with
  | zero => simp [pull,Word,Monitor.path,K]
  | succ k ih =>
    rw [← Equiv.sum_comp (Fin.consEquiv (fun _ : Fin (k+1) => Bool)),Fintype.sum_prod_type]
    have h (b : Bool) (v : Word k) :
        List.ofFn ((Fin.consEquiv (fun _ : Fin (k+1) => Bool)) (b,v)) = b :: List.ofFn v := by
      rw [List.ofFn_succ];simp [Fin.consEquiv]
    simp only [pull,ih,h,Monitor.path,K,List.foldl_cons,star_mul,Finset.mul_sum,Finset.sum_mul,mul_assoc]
def detect (s : Q) : Op X := if read7 s then 0 else 1
theorem noSensor (n : ℕ) : pull M n detect 0 = M.effect n covered := by
  classical
  rw [expansion,effect,ClockDevice.tests,Finset.sum_filter]
  refine Finset.sum_congr rfl ?_
  intro w _
  have eq := monitor (List.ofFn w)
  unfold live at eq
  by_cases h : covered (List.ofFn w)
  · simp [detect,eq.mpr h,h]
  · have q := mt eq.mp h
    simp [detect,q,Monitor.path,h]
-- A state is tested by every possible suffix after resetting the data port.
def demand (l t : List Bool) := read7 (live (l ++ t))
theorem criterion (l t : List Bool) : demand l t = true ↔ covered (l ++ t) :=
  monitor _
theorem realizing : Readable (fun (s : Q) (t : List Bool) => read7 (t.foldl step7 s))
    basis (mask (fun s t => read7 (t.foldl step7 s))) := attains _
variable {Y Z : Type} [NormedAddCommGroup Y] [InnerProductSpace ℂ Y] [FiniteDimensional ℂ Y]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] {K : Type} [Fintype K]
theorem autonomous (rho : List Bool → K → Y) (D : List Bool → Bool → Y →ₗ[ℂ] Z)
    (unit : ∀ l, (∑ k, ‖rho l k‖^2) = 1)
    (iso : ∀ t x y, ⟪D t false x,D t false y⟫_ℂ + ⟪D t true x,D t true y⟫_ℂ = ⟪x,y⟫_ℂ)
    (ok : ∀ l t, (∑ k, ‖D t (!(demand l t)) (rho l k)‖^2) = 0) :
    7 ≤ finrank ℂ Y := by
  apply seven (rho := fun i => rho (words i)) (D := fun i => D (tails i))
  refine ⟨fun i => unit _,fun i => iso _,?_⟩
  intro s t
  have h : demand (words s) (tails t) = answers s t := by
    unfold demand live
    rw [List.foldl_append,show (words s).foldl step7 0 = s from reached s]
    rfl
  rw [← h];exact ok _ _
-- All noninitial residuals occur together at time 3.
abbrev Six := Fin 6
def samples : Six → List Bool :=
  ![[false,false,false],[true,true,true],[false,false,true],[true,true,false],
    [false,true,false],[false,true,true]]
theorem layer : ∀ i, (samples i).length = 3 ∧ live (samples i) = i.succ := by decide +kernel
theorem ticked {rho : Six → K → Y} {D : Fin 5 → Bool → Y →ₗ[ℂ] Z}
    (h : Readable (fun i t => demand (samples i) (tails t)) rho D) :
    6 ≤ finrank ℂ Y := by
  have d : ∀ i j : Six, i ≠ j → ∃ t, demand (samples i) (tails t) ≠ demand (samples j) (tails t) := by
    decide +kernel
  simpa [Six] using dimension h d
def next (s : Six) (b : Bool) : Six :=
  if b then ![2,1,5,4,4,2] s else ![0,3,4,5,4,3] s
theorem reduced : ∀ s b, (next s b).succ = step7 s.succ b := by decide +kernel
theorem sixUpper (s : Six) (l : List Bool) :
    (l.foldl next s).succ = l.foldl step7 s.succ := by
  induction l generalizing s with
  | nil => rfl
  | cons b l ih => rw [List.foldl_cons,List.foldl_cons,ih,reduced]
theorem first (b : Bool) (l : List Bool) :
    (l.foldl next (if b then 1 else 0)).succ = live (b :: l) := by
  rw [sixUpper]
  cases b <;> rfl
#print axioms expansion
#print axioms noSensor
#print axioms criterion
#print axioms realizing
#print axioms autonomous
#print axioms layer
#print axioms ticked
#print axioms reduced
#print axioms sixUpper
#print axioms first
