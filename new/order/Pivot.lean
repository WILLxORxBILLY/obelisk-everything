import Complete
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Ledger
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {U V N : P n → P n} {x y z : P n}
local notation "W" => Space D
local notation "K" => Fixed D
include sym
theorem shear (k : Keeps D U) (s : After D U a V) (p : Row D a (delta U y)) (x) :
    Row D (delta V x) (if B (delta U x) y then delta U x +ₒ a else delta U x) := by
  have bit : B a (U x) = B (delta U x) y := by
    rw [side D sym p,pairD_symm D sym _ (U x),transport D k]
  intro r
  rw [delta,Routing.addR,s x r]
  change xor (B r x) (B r (T a (U x))) = _
  cases g : B (delta U x) y <;> rw [turnProfile,bit,g] <;> simp [delta,Routing.addR]

-- Old actors either shear their own space or remove a dimension.
theorem internal (k : Keeps D U) (s : After D U a V) (p : Row D a (delta U y)) (w) :
    W V w ↔ W U w ∧ (B a y = false ∨ B w y = false) := by
  constructor
  · intro i
    refine ⟨small D sym k s ⟨y,p⟩ _ i,?_⟩
    obtain ⟨x,t⟩ := i
    rw [side D sym t,side D sym (shear D sym k s p x)]
    cases g : B (delta U x) y <;> cases h : B a y <;> simp [g,h,Routing.add]
  · rintro ⟨⟨x,t⟩,h⟩
    cases j : B w y with
    | false =>
      refine ⟨x,fun r => ?_⟩
      rw [shear D sym k s p x,← side D sym t,j,ite_eq_right (by decide),t]
    | true =>
      have l := h.resolve_right (by simp [j])
      have m : B (delta U (x +ₒ y)) y = true := by
        rw [side D sym (delta_add D sym k x y),Routing.add,← side D sym t,← side D sym p,j,l];rfl
      refine ⟨x +ₒ y,fun r => ?_⟩
      rw [shear D sym k s p,m,ite_eq_left rfl,Routing.addR,delta_add D sym k,Routing.addR,t,p]
      cases B r (delta U x) <;> cases B r (delta U y) <;> rfl

-- A full orientation task forces a particular named actor iff some
-- fixed profile sees that actor alone in the available menu.
include diag
theorem compulsory (k : Keeps D U) {l} (c : Covers D U l) :
    (∀ t : List (P n), (∀ b ∈ t, b ∈ l) → Full D (finish D U t) → a ∈ t) ↔
    ∃ z, K U z ∧ B a z = true ∧ ∀ b ∈ l, b ≠ a → B b z = false := by
  constructor
  · intro must
    classical
    apply Classical.byContradiction
    intro no
    have d : Covers D U (l.filter (· != a)) := by
      intro z i j
      have q (b) (m : b ∈ l) (n : b ≠ a) : B b z = false :=
        j _ (List.mem_filter.mpr ⟨m,by simpa using n⟩)
      apply c z i
      intro b m
      by_cases eq : b = a
      · subst b; exact Bool.eq_false_iff.mpr (fun h => no ⟨z,i,h,q⟩)
      · exact q b m eq
    obtain ⟨t,f,_,g⟩ := extract D sym diag k d
    have bad := f.subset (must t (fun _ m => (List.mem_filter.mp (f.subset m)).1) g)
    simp at bad
  · rintro ⟨z,f,j,q⟩ t use g
    apply Classical.byContradiction
    intro no
    have w := necessary D sym k g z f
      (fun b m => q b (use b m) (fun e => no (e ▸ m))) a
    exact Bool.noConfusion (j.symm.trans w)
end Ledger
#print axioms Ledger.shear
#print axioms Ledger.internal
#print axioms Ledger.compulsory
