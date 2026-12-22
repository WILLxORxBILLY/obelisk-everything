import Perp
import Other
import Mathlib.Data.Fintype.Sets
import Mathlib.Tactic

/-! Finite derivations of questions in the retained record. -/
namespace LogicOfSigns
open Perp
noncomputable section

def marked (x y : Bool) : ℚ :=
  OneLaw.grade false (fun _ => OneLaw.delta true x) y

def changed (x y : Bool) : Bool := decide (marked x y ≠ OneLaw.delta true x)

theorem signed_and (x y : Bool) : changed x y = (x && y) := by
  cases x <;> cases y <;> norm_num [changed,marked,OneLaw.grade,OneLaw.delta,OneLaw.signAt]

variable {X : Type} {S : Set (Question X)}

inductive Formula (S : Set (Question X)) where
  | bit : Bool → Formula S
  | read : S → Formula S
  | other : Formula S → Formula S → Formula S
  | change : Formula S → Formula S → Formula S

namespace Formula
def eval : Formula S → X → Bool
  | bit b, _ => b
  | read q, x => q.val x
  | other a b, x => xor (a.eval x) (b.eval x)
  | change a b, x => changed (a.eval x) (b.eval x)

def branch (q : S) (yes no : Formula S) : Formula S :=
  other no (change (read q) (other yes no))

theorem branch_eval (q : S) (yes no : Formula S) (x : X) :
    (branch q yes no).eval x = if q.val x then yes.eval x else no.eval x := by
  simp only [branch,eval,signed_and]
  cases q.val x <;> cases yes.eval x <;> cases no.eval x <;> rfl

def uses : Formula S → List S
  | bit _ => []
  | read q => [q]
  | other a b | change a b => a.uses ++ b.uses

theorem respects (f : Formula S) (x y : X)
    (h : ∀ q ∈ f.uses, q.val x = q.val y) : f.eval x = f.eval y := by
  induction f with
  | bit b => rfl
  | read q => exact h q (by simp [uses])
  | other a b ha hb | change a b ha hb =>
    have l := ha (fun q hq => h q (by simp [uses,hq]))
    have r := hb (fun q hq => h q (by simp [uses,hq]))
    simp only [eval,l,r]
end Formula

def Derives (S : Set (Question X)) (b : Question X) := ∃ f : Formula S, f.eval = b

def Determines (L : List S) (b : Question X) :=
  ∀ x y, (∀ q ∈ L, q.val x = q.val y) → b x = b y

theorem compile (L : List S) (b : Question X) (P : X → Prop)
    (h : ∀ x y, P x → P y → (∀ q ∈ L, q.val x = q.val y) → b x = b y) :
    ∃ f : Formula S, ∀ x, P x → f.eval x = b x := by
  classical
  induction L generalizing P with
  | nil =>
    by_cases p : ∃ x, P x
    · obtain ⟨x,hx⟩ := p
      exact ⟨.bit (b x),fun y hy => h x y hx hy (by simp)⟩
    · exact ⟨.bit false, fun x hx => (p ⟨x,hx⟩).elim⟩
  | cons a l ih =>
    have side (v : Bool) : ∃ f : Formula S, ∀ x, (P x ∧ a.val x = v) → f.eval x = b x := by
      apply ih
      intro x y hx hy k
      apply h x y hx.1 hy.1
      intro q hq
      rcases List.mem_cons.mp hq with rfl|e
      · exact hx.2.trans hy.2.symm
      · exact k q e
    obtain ⟨yes,hy⟩ := side true
    obtain ⟨no,hn⟩ := side false
    refine ⟨Formula.branch a yes no, fun x hx => ?_⟩
    rw [Formula.branch_eval]
    cases hx' : a.val x
    · exact hn x ⟨hx,hx'⟩
    · exact hy x ⟨hx,hx'⟩

theorem finite_support (b : Question X) :
    Derives S b ↔ ∃ L : List S, Determines L b := by
  constructor
  · rintro ⟨f,rfl⟩
    exact ⟨f.uses, f.respects⟩
  · rintro ⟨L,h⟩
    obtain ⟨f,hf⟩ := compile L b (fun _ => True) (fun x y _ _ => h x y)
    exact ⟨f,funext (fun x => hf x trivial)⟩

theorem sound (b : Question X) (h : Derives S b) : b ∈ close S := by
  obtain ⟨L,k⟩ := (finite_support b).mp h
  exact fun d hd => k d.1 d.2 (fun q _ => hd q.val q.property)

theorem completeness (hs : S.Finite) (b : Question X) :
    Derives S b ↔ b ∈ close S := by
  classical
  constructor
  · exact sound b
  · intro h
    let _ := hs.fintype
    refine (finite_support b).mpr ⟨Finset.univ.toList,?_⟩
    intro x y e
    exact h (x,y) (fun q hq => e ⟨q,hq⟩ (by simp))

theorem proof_or_collision (hs : S.Finite) (b : Question X) :
    ¬Derives S b ↔ ∃ x y, answers S x = answers S y ∧ b x ≠ b y := by
  classical
  rw [completeness hs,← double_perp,Forcing.Recovers,Obelisk.recovery_iff_constant_on_fibres]
  push Not
  rfl

end
end LogicOfSigns
#print axioms LogicOfSigns.signed_and
#print axioms LogicOfSigns.finite_support
#print axioms LogicOfSigns.completeness
#print axioms LogicOfSigns.proof_or_collision
