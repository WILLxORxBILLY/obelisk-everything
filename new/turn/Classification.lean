import Geometry
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Classification
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {U : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "d" => delta U

-- Two unequal nonzero displacements must have positive comparison.
-- A third displacement can only be zero, one of the two or their sum.
include sym
theorem span (k : Keeps D U) (h : PositiveChange D U)
    {x y} (ex : B x (U x) = true) (ey : B y (U y) = true)
    (q : B (d x) (d y) = true) (z) (ez : B z (U z) = true) :
    Row D (d x) (d z) ∨ Row D (d y) (d z) ∨ Row D (d x +ₒ d y) (d z) := by
  cases a : B (d x) (d z) with
  | false => exact .inl (equal_delta D sym k h ex ez a)
  | true =>
    cases b : B (d y) (d z) with
    | false => exact .inr (.inl (equal_delta D sym k h ey ez b))
    | true =>
      have e : B (x +ₒ y) (U (x +ₒ y)) = true := by
        rw [polar D sym k,ex,ey] at q
        simpa using q
      have v := delta_add D sym k x y
      have w : B (d (x +ₒ y)) (d z) = false := by
        rw [side D sym v,Routing.add,a,b]; rfl
      have u := equal_delta D sym k h e ez w
      exact .inr (.inr (fun r => (v r).symm.trans (u r)))

omit sym in
theorem from_delta {a z} (e : Row D a (d z)) : Row D (U z) (z +ₒ a) := by
  intro r
  rw [Routing.addR,e,delta,Routing.addR]
  cases B r z <;> cases B r (U z) <;> rfl

include diag
theorem one_direction (k : Keeps D U) (h : PositiveChange D U) {x}
    (ex : B x (U x) = true) (only : ∀ y, B y (U y) = true → B (d x) (d y) = false) :
    Same D U (T (d x)) := by
  intro z
  cases ez : B z (U z) with
  | false =>
    rw [turnProfile,ite_eq_right (by simp [still D k h ez])]
    exact h _ ez
  | true =>
    have t := equal_delta D sym k h ex ez (only z ez)
    have u : B (d x) z = true := by rw [side D sym t,hit_delta D sym diag,ez]
    rw [turnProfile,ite_eq_left u]
    exact from_delta D t

-- Choosing the order of the two directions fixes which three-cycle.
theorem ordered (k : Keeps D U) (h : PositiveChange D U)
    {x y} (ex : B x (U x) = true) (ey : B y (U y) = true)
    (q : B (d x) (d y) = true) (dir : B (d y) x = true) :
    Same D U (fun z => T (d y) (T (d x) z)) := by
  have st : B (d y) (d x) = true := (pairD_symm D sym _ _).trans q
  have uy : B (U y) (d x) = true := (transport D k y x).symm.trans dir
  have ux : B (U x) (d y) = false := by
    have u : B x (d y) = true := (pairD_symm D sym _ _).trans dir
    change B (x +ₒ U x) (d y) = true at q
    rw [Routing.add,u] at q
    cases a : B (U x) (d y) <;> simp [a] at q ⊢
  have xx : B (U x) (d x) = true := by rw [← transport D k,hit_delta D sym diag,ex]
  have yy : B (U y) (d y) = true := by rw [← transport D k,hit_delta D sym diag,ey]
  intro z
  change Row D (U z) (T (d y) (T (d x) z))
  cases ez : B z (U z) with
  | false =>
    simp only [turnProfile,still D k h ez,Bool.false_eq_true,↓reduceIte]
    exact h z ez
  | true =>
    rcases span D sym k h ex ey q z ez with a|a|a
    · have i : B (d x) z = true := by rw [transport D k,← a,xx]
      have j : B (d y) z = true := by rw [transport D k,← a,uy]
      simp only [turnProfile,i,↓reduceIte,Routing.addR,j,st,Bool.xor_self,Bool.false_eq_true]
      exact from_delta D a
    · have i : B (d x) z = false := by rw [transport D k,← a,ux]
      have j : B (d y) z = true := by rw [transport D k,← a,yy]
      simp only [turnProfile,i,j,Bool.false_eq_true,↓reduceIte]
      exact from_delta D a
    · have i : B (d x) z = true := by rw [transport D k,← a,Routing.addR,xx,ux]; rfl
      have j : B (d y) z = false := by rw [transport D k,← a,Routing.addR,uy,yy]; rfl
      have l : z +ₒ (d x +ₒ d y) = (z +ₒ d x) +ₒ d y := by
        funext r; exact (Bool.xor_assoc _ _ _).symm
      simp only [turnProfile,i,↓reduceIte,Routing.addR,j,st,Bool.false_xor,← l]
      exact from_delta D a

theorem classify (k : Keeps D U) (h : PositiveChange D U) :
    Same D U id ∨ (∃ a, Activity.Active D a ∧ Same D U (T a)) ∨
      (∃ a b, B a b = true ∧ Same D U (fun z => T b (T a z))) := by
  by_cases m : ∃ x, B x (U x) = true
  · obtain ⟨x,ex⟩ := m
    by_cases n : ∃ y, B y (U y) = true ∧ B (d x) (d y) = true
    · obtain ⟨y,ey,q⟩ := n
      right;right
      cases dir : B (d y) x with
      | true => exact ⟨_,_,q,ordered D sym diag k h ex ey q dir⟩
      | false =>
        have r : B (d y) (d x) = true := (pairD_symm D sym _ _).trans q
        have w : B (d x) y = true := by
          change B (y +ₒ U y) (d x) = true at r
          rw [Routing.add,← transport D k, pairD_symm D sym y (d x), transport D k y x] at r
          rw [← transport D k y x,dir,Bool.xor_false] at r
          exact r
        exact ⟨_,_,r,ordered D sym diag k h ey ex r w⟩
    · refine .inr (.inl ⟨d x,⟨x,(hit_delta D sym diag x).trans ex⟩,?_⟩)
      exact one_direction D sym diag k h ex (fun y ey =>
        Bool.eq_false_iff.mpr (fun r => n ⟨y,ey,r⟩))
  · exact .inl (fun x => h x (Bool.eq_false_iff.mpr (fun g => m ⟨x,g⟩)))
end Classification
#print axioms Classification.span
#print axioms Classification.from_delta
#print axioms Classification.one_direction
#print axioms Classification.ordered
#print axioms Classification.classify
