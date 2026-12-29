import TwoChoices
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

variable {U V : P n → P n} {A : P n → P n → P n}
-- All statements allow equality up to comparison rows.
def Commutes (U V : P n → P n) := ∀ t, Row D (V (U t)) (U (V t))
def Composes (A : P n → P n → P n) (x y : P n) :=
  ∀ t, Row D (A (x +ₒ y) t) (A y (A x t))

theorem commute_of_comp (h : Composes D A x y) (g : Composes D A y x) :
    Commutes D (A x) (A y) := by
  intro t r
  rw [← h t r,← g t r,Activity.comm x y]

include sym
-- A commuting isometry must fix the other map's trace query.
theorem fixed_label (k : Keeps D U) (r : Reads D y V) (c : Commutes D U V) :
    Row D (U y) y := by
  apply Geometry.ext D sym k
  intro t
  rw [k,pairD_symm D sym t y,pairD_symm D sym (U t) y,← r,← r,c t (U t),k]

include diag
theorem silent_necessary (k : Keeps D U) (p : Reads D x U) (q : Reads D y V)
    (c : Commutes D U V) : B x y = false := by
  rw [← p,(fixed_label D sym k q c) y,pairD_self D sym diag]

theorem no_positive (p : B x y = true)
    (k : Keeps D (A x)) (i : Reads D x (A x)) (j : Reads D y (A y))
    (h : Composes D A x y) (g : Composes D A y x) : False := by
  rw [silent_necessary D sym diag k i j (commute_of_comp D h g)] at p
  contradiction

-- Even the weaker requirement to commute with representations of
-- every label silent to x forces the single turn.
theorem fixed_forces_turn (k : Keeps D U) (p : Reads D x U)
    (f : ∀ r, B x r = false → Row D (U r) r) :
    Same D U (T x) := by
  have test (r) (h : B x r = false) (w) : B r (U w) = B r w := by
    rw [← Geometry.side D sym (f r h) (U w),k]
  intro v b
  cases h : B x v with
  | false =>
    simp only [turnProfile,h,Bool.false_eq_true,↓reduceIte]
    exact f v h b
  | true =>
    rw [turnProfile,ite_eq_left h,Routing.addR,pairD_symm D sym b x]
    cases g : B x b with
    | false => rw [Bool.xor_false,test b g]
    | true =>
      have d := test (b +ₒ v) (by rw [Routing.addR,g,h];rfl) v
      rw [Routing.add,Routing.add,p v,h,pairD_self D sym diag] at d
      revert d
      cases B b (U v) <;> cases B b v <;> decide

theorem silent_law_forces_single (k : ∀ u, Keeps D (A u))
    (p : ∀ u, Reads D u (A u))
    (comp : ∀ u v, B u v = false → Composes D A u v) (x : P n) :
    Same D (A x) (T x) := by
  apply fixed_forces_turn D sym diag (k x) (p x)
  intro v h
  have g := (pairD_symm D sym v x).trans h
  exact fixed_label D sym (k x) (p v) (commute_of_comp D (comp _ _ h) (comp _ _ g))

-- An active silent pair with a nonzero sum already refutes a global
-- assignment satisfying composition only for the silent pairs.
theorem no_all_silent (s : B x y = false) (l : B a x = true) (r : B a y = true)
    (h : B (x +ₒ y) b = true)
    (k : ∀ u, Keeps D (A u)) (p : ∀ u, Reads D u (A u))
    (comp : ∀ u v, B u v = false → Composes D A u v) : False := by
  have f := silent_law_forces_single D sym diag k p comp
  apply two_maps D sym s l r h
  intro i
  have t := Geometry.respects D sym (k y) (f x b)
  rw [← f (x +ₒ y) b i,comp _ _ s b i,t i,f y (T x b) i]
  rfl


-- A stronger obstruction. Even one order of the composition cannot
-- read ANY linear profile when the two represented rows hit.
omit diag in
theorem commutes_if_linear (i : Keeps D U) (j : Keeps D V)
    (p : Reads D x U) (q : Reads D y V)
    (h : Reads D z (fun t => V (U t))) : Commutes D U V := by
  have k : Keeps D (fun t => V (U t)) := fun a b => (j _ _).trans (i _ _)
  intro t r
  exact (adjoint D sym k h r t).symm.trans
    ((adjoint D sym j q (U r) t).trans (adjoint D sym i p r (V t)))

theorem no_linear_composite (i : Keeps D U) (j : Keeps D V)
    (p : Reads D x U) (q : Reads D y V) (g : B x y = true) (z : P n) :
    ¬ Reads D z (fun t => V (U t)) := by
  intro h
  have c := commutes_if_linear D sym i j p q h
  rw [silent_necessary D sym diag i p q c] at g
  contradiction

end Enact
#print axioms Enact.commute_of_comp
#print axioms Enact.fixed_label
#print axioms Enact.silent_necessary
#print axioms Enact.no_positive
#print axioms Enact.fixed_forces_turn
#print axioms Enact.silent_law_forces_single
#print axioms Enact.no_all_silent
#print axioms Enact.commutes_if_linear
#print axioms Enact.no_linear_composite
