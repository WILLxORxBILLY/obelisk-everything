import Motion
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility OwnState Activity Encounter
open Witness Enact Deriv
namespace Parent
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {x y a b z w : P n} {U V : P n → P n}
local notation "B" => pairD D
local infixl:65 " +ₒ " => otherProfile
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local notation "Z" => (fun _ : Fin n => false)

-- A code for x made before the other parent is known. Only the
-- unmarked action and the code are available to the decoder.
variable {K : Type} (R : P n → K)
def PriorCode := ∀ x q y r, Domain D x q → Domain D y r →
    R x = R y → Same D (T (x +ₒ q)) (T (y +ₒ r)) → B x q = B y r

-- A nondegenerate plane has a nonzero orthogonal complement at rank >= 4.
def Room := ∀ x y, B x y = true → ∃ s, Active D s ∧ B x s = false ∧ B y s = false

include sym diag
theorem separate (space : Room D) (d : ¬ Row D x y) :
    ∃ s, Active D s ∧ Active D (x +ₒ s) ∧ Active D (y +ₒ s) ∧
      B x (x +ₒ s) ≠ B y (y +ₒ s) := by
  cases k : B x y with
  | false =>
    obtain ⟨s,f⟩ := Distance.activeDelta D sym d
    have g := (pairD_symm D sym _ _).trans f
    have p := (pairD_symm D sym y x).trans k
    refine ⟨s,⟨x +ₒ y,g⟩,⟨x +ₒ y,?_⟩,⟨x +ₒ y,?_⟩,?_⟩
    · rw [Routing.add,g,Routing.addR,pairD_self D sym diag,k];rfl
    · rw [Routing.add,g,Routing.addR,pairD_self D sym diag,p];rfl
    · rw [Routing.addR,Routing.addR,pairD_self D sym diag,pairD_self D sym diag]
      rw [Routing.add] at f
      revert f
      cases B x s <;> cases B y s <;> decide
  | true =>
    obtain ⟨s,p,h,g⟩ := space x y k
    have hit : B y (x +ₒ s) = true := by
      rw [Routing.addR,pairD_symm D sym y x,k,g];rfl
    refine ⟨x +ₒ s,⟨y,(pairD_symm D sym _ _).trans hit⟩,by rwa [Activity.cancel],
      ⟨y,?_⟩,?_⟩
    · rw [pairD_symm D sym _ y,Routing.addR,pairD_self D sym diag,hit];rfl
    · rw [Activity.cancel,h,Routing.addR,pairD_self D sym diag,hit];decide

theorem exact_code (space : Room D) :
    PriorCode D R ↔ ∀ x y, Active D x → Active D y → R x = R y → Row D x y := by
  constructor
  · intro recov x y h k eq
    apply Classical.byContradiction
    intro diff
    obtain ⟨s,p,q,t,ne⟩ := separate D sym diag space diff
    apply ne
    exact recov x (x +ₒ s) y (y +ₒ s) ⟨h,q,by rwa [Activity.cancel]⟩
      ⟨k,t,by rwa [Activity.cancel]⟩ eq
      (by rw [Activity.cancel,Activity.cancel]; exact fun _ _ => rfl)
  · intro inj x q y r d e eq same
    have h := inj x y d.1 e.1 eq
    have g := label D sym (single D sym diag (x +ₒ q)) (single D sym diag (y +ₒ r)) same
    have f : B x (x +ₒ q) = B y (y +ₒ r) := (g x).trans (Geometry.side D sym h _)
    simpa only [Routing.addR,pairD_self D sym diag,Bool.false_xor] using f

end Parent
#print axioms Parent.separate
#print axioms Parent.exact_code
