import SumAction
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness
namespace Enact
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {S : P n → Prop} {x y a b z w : P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

variable {U : P n → P n}

def Plane (x y v : P n) := v = Z ∨ v = x ∨ v = y ∨ v = x +ₒ y

-- Closed profile grammar, with arbitrary branch choice between results.
-- This records membership, not how the user schedules each call.
inductive Built (x y w : P n) : P n → Prop
  | left : Built x y w x
  | right : Built x y w y
  | input : Built x y w w
  | zero : Built x y w Z
  | add {u v} : Built x y w u → Built x y w v → Built x y w (u +ₒ v)

theorem closed_ops (l : Built x y w a) (r : Built x y w b) :
    Built x y w (T a b) ∧ Built x y w (F a b) := by
  unfold turnProfile produceProfile
  split
  · exact ⟨.add r l,.add l r⟩
  · exact ⟨r,.zero⟩

theorem plane_add (l : Plane x y a) (r : Plane x y b) : Plane x y (a +ₒ b) := by
  have ze (u : P n) : u +ₒ Z = u := by funext i; simp [otherProfile]
  have ez (u : P n) : Z +ₒ u = u := by rw [Activity.comm,ze]
  have ss (u : P n) : u +ₒ u = Z := by funext i; simp [otherProfile]
  have g : y +ₒ (x +ₒ y) = x := by rw [Activity.comm y,Oriented.undo]
  rcases l with l|l|l|l <;> rcases r with r|r|r|r <;> rw [l,r] <;>
    simp [Plane,ze,ez,ss,Activity.cancel,Oriented.undo,g,Activity.comm y x,
      Activity.comm (x +ₒ y) x]

theorem either (l : Built x y w a) : Plane x y a ∨ Plane x y (w +ₒ a) := by
  induction l with
  | left => exact Or.inl (.inr (.inl rfl))
  | right => exact Or.inl (.inr (.inr (.inl rfl)))
  | input => exact Or.inr (.inl (by funext j; simp [otherProfile]))
  | zero => exact Or.inl (.inl rfl)
  | @add u v _ _ i j =>
    rcases i with i|i <;> rcases j with j|j
    · exact Or.inl (plane_add i j)
    · right
      rw [Activity.comm u,← xor_pair]
      exact plane_add j i
    · right
      rw [← xor_pair]
      exact plane_add i j
    · left
      have e : (w +ₒ u) +ₒ (w +ₒ v) = u +ₒ v := by
        rw [Activity.comm w u,delta_pair]
      rw [← e]
      exact plane_add i j

include sym diag
theorem in_plane_silent (k : B x y = false) (m : Built x y x a) (g : Plane x y b) :
    B a b = false := by
  have p : B x b = false ∧ B y b = false := by
    rcases g with g|g|g|g <;> rw [g] <;> simp [Routing.addR,zero_read,k,
      pairD_self D sym diag,pairD_symm D sym y x]
  induction m with
  | left | input => exact p.1
  | right => exact p.2
  | zero => rw [pairD_symm D sym,zero_read]
  | add _ _ l r => rw [Routing.add,l,r];rfl

theorem allowed_delta (k : B x y = false) (e : Keeps D U)
    (t : ∀ i, Built x y i (U i)) (p : B x w = true ∨ B y w = true) :
    Plane x y (delta U w) := by
  rcases either (t w) with h|h
  · rcases p with p|p
    · have i := in_plane_silent D sym diag k (t x) h
      rw [e,p] at i
      contradiction
    · have s : Built y x y (U y) := by
        have b {u} (a : Built x y y u) : Built y x y u := by
          induction a with
          | left => exact .right
          | right => exact .left
          | zero => exact .zero
          | input => exact .input
          | add _ _ i j => exact .add i j
        exact b (t y)
      have g : Plane y x (U w) := by
        rcases h with v|v|v|v
        · exact .inl v
        · exact .inr (.inr (.inl v))
        · exact .inr (.inl v)
        · exact .inr (.inr (.inr (v.trans (Activity.comm x y))))
      have i := in_plane_silent D sym diag ((pairD_symm D sym y x).trans k) s g
      rw [e,p] at i
      contradiction
  · exact h

omit diag in
theorem reciprocity (e : Keeps D U) (j : Reads D z U) (a w : P n) :
    B a (delta U w) = B (delta U a) w := by
  rw [delta,delta,Routing.addR,Routing.add,adjoint D sym e j]

-- A double-hit target a either stays put or shifts by the full gap.
theorem pivot (k : B x y = false) (e : Keeps D U) (t : ∀ i, Built x y i (U i))
    (j : Reads D (x +ₒ y) U) (p : B a x = true) (q : B a y = true) :
    delta U a = Z ∨ delta U a = x +ₒ y := by
  have h := hit_delta D sym diag (U:=U) a
  rw [j,Routing.add,pairD_symm D sym x a,pairD_symm D sym y a,p,q] at h
  rcases allowed_delta D sym diag k e t (Or.inl ((pairD_symm D sym x a).trans p)) with f|f|f|f
  · exact Or.inl f
  · rw [f,pairD_symm D sym,p] at h; contradiction
  · rw [f,pairD_symm D sym,q] at h; contradiction
  · exact Or.inr f


-- Only two maps are possible, with no output menu assumption.
theorem dichotomy (k : B x y = false) (e : Keeps D U)
    (t : ∀ i, Built x y i (U i)) (j : Reads D (x +ₒ y) U)
    (p : B a x = true) (q : B a y = true) (witness : B (x +ₒ y) b = true) :
    Same D U (T (x +ₒ y)) ∨ Same D U (Witness.two D x y) := by
  have atWitness (v) (f : B (x +ₒ y) v = true) :
      U v = T (x +ₒ y) v ∨ U v = Witness.two D x y v := by
    have hits : B x v = true ∨ B y v = true := by
      rw [Routing.add] at f
      revert f
      cases B x v <;> cases B y v <;> decide
    have g : B (delta U v) v = true := (hit_delta D sym diag _).trans ((j v).trans f)
    have h : ∀ u, delta U v = u → U v = v +ₒ u := by
      intro u m
      rw [← m,delta,Activity.cancel]
    rcases allowed_delta D sym diag k e t hits with l|l|l|l
    · rw [l,pairD_symm D sym,zero_read] at g
      contradiction
    · rw [l] at g
      right
      rw [Witness.two,(choose_hit D sym k f).1,ite_eq_left g,(at_hit D g).2,h _ l]
    · rw [l] at g
      have o : B x v = false := by
        rw [Routing.add,g] at f
        simpa using f
      right
      rw [Witness.two,(choose_hit D sym k f).1,ite_eq_right (Bool.eq_false_iff.mp o),
          (at_hit D g).2,h _ l]
    · left
      rw [h _ l,turnProfile,ite_eq_left f]
  rcases pivot D sym diag k e t j p q with l|l
  · left
    apply determine D sym e (Turns.invariant D sym diag _) witness
    intro v f
    rcases atWitness _ f with g|g
    · rw [g]; exact fun _ => rfl
    · have m := reciprocity D sym e j a v
      rw [l,pairD_symm D sym Z,zero_read,delta,g,Routing.addR,
          (parent_read D sym k p q v).2,f] at m
      cases d : B a v <;> simp [d] at m
  · right
    apply determine D sym e (Witness.keeps D sym diag _ _) witness
    intro v f
    rcases atWitness _ f with g|g
    · have m := reciprocity D sym e j a v
      rw [l,f,delta,g,Routing.addR,(parent_read D sym k p q v).1,Bool.xor_self] at m
      contradiction
    · rw [g]; exact fun _ => rfl

theorem strict (k : B x y = false) (e : Keeps D U)
    (t : ∀ i, Built x y i (U i)) (j : Reads D (x +ₒ y) U)
    (p : B a x = true) (q : B a y = true) (h : B (x +ₒ y) b = true) :
    Same D U (Witness.two D x y) ↔ B a (U b) ≠ B a b := by
  obtain ⟨l,r⟩ := parent_read D sym k p q b
  constructor
  · intro g
    rw [g b a,r,h]
    cases B a b <;> decide
  · intro g
    rcases dichotomy D sym diag k e t j p q h with v|v
    · exact (g ((v b a).trans l)).elim
    · exact v

end Enact
#print axioms Enact.closed_ops
#print axioms Enact.plane_add
#print axioms Enact.either
#print axioms Enact.in_plane_silent
#print axioms Enact.allowed_delta
#print axioms Enact.reciprocity
#print axioms Enact.pivot
#print axioms Enact.dichotomy
#print axioms Enact.strict
