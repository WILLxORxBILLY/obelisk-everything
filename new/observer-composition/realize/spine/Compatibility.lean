import Std
namespace Compatibility
set_option autoImplicit false
variable {I K : Type}
def usable (P : (I → K) → Prop) : Prop :=
  ∃ pick : (I → K) → I × K,
    (∀ s, P s → (pick s).2 ≠ s (pick s).1) ∧
    ∀ s t, P s → P t → (pick s).1 = (pick t).1 → (pick s).2 = (pick t).2

theorem iff_missing (P : (I → K) → Prop) [Inhabited I] [Inhabited K] :
    usable P ↔ ∃ w, ¬ P w := by
  classical
  constructor
  · rintro ⟨pick,permitted,compatible⟩
    let Used := fun i => ∃ s, P s ∧ (pick s).1 = i
    let w := fun i => if h : Used i then (pick (Classical.choose h)).2 else default
    refine ⟨w,fun full => ?_⟩
    have h : Used (pick w).1 := ⟨w,full,rfl⟩
    have a := Classical.choose_spec h
    have e : w (pick w).1 = (pick (Classical.choose h)).2 := dite_eq_left h
    exact permitted w full ((compatible w _ full a.1 a.2.symm).trans e.symm)
  · rintro ⟨w,h⟩
    have diff (s : I → K) (p : P s) : ∃ i, w i ≠ s i := by
      apply Classical.byContradiction
      intro same
      have e : w = s := funext (fun i => Classical.byContradiction (fun d => same ⟨i,d⟩))
      exact h (e.symm ▸ p)
    let j := fun s => if p : P s then Classical.choose (diff s p) else default
    refine ⟨fun s => (j s,w (j s)),?_,?_⟩
    · intro s p
      change w (j s) ≠ s (j s)
      simp only [j,dite_eq_left p]
      exact Classical.choose_spec (diff s p)
    · intro s t _ _ q
      exact congrArg w q

inductive Code (I K : Type) where
  | low | high | slot (i : I) (k : K)

open Code
def edge (x y : Code I K) : Prop :=
  match x,y with
  | high,high => False
  | high,_ | _,high => True
  | slot i k,slot j l => i = j ∧ k ≠ l
  | _,_ => False

theorem self (x : Code I K) : ¬edge x x := by cases x <;> simp [edge]
theorem sym (x y : Code I K) : edge x y ↔ edge y x := by
  cases x <;> cases y <;> simp [edge,eq_comm]
theorem witness : edge (low : Code I K) high := by trivial

def clean (P : (I → K) → Prop) (pick : (I → K) → I × K) : Prop :=
  ∀ s t, P s → P t → ¬edge (slot (pick s).1 (pick s).2) (slot (pick t).1 (pick t).2)

theorem usable_iff (P : (I → K) → Prop) :
    usable P ↔ ∃ pick : (I → K) → I × K,
    (∀ s, P s → (pick s).2 ≠ s (pick s).1) ∧ clean P pick := by
  simp [usable,clean,edge]

def vis (x : Fin 3) := decide (x = 2)
def op (x y : Fin 3) : Fin 3 := if x ≠ y then 2 else if x = 0 then 1 else 0

theorem initial : ∀ x y : Fin 3, vis x ≠ vis y →
    ∀ a b, (a=x ∨ a=y) → (b=x ∨ b=y) → vis (op a b) = (vis a != vis b) := by decide
theorem conflict : ∀ x : Fin 3, vis x = false →
    vis (op x x) = false ∧ vis (op x (op x x)) = true := by decide
end Compatibility
#print axioms Compatibility.iff_missing
#print axioms Compatibility.self
#print axioms Compatibility.sym
#print axioms Compatibility.witness
#print axioms Compatibility.usable_iff
#print axioms Compatibility.initial
#print axioms Compatibility.conflict
