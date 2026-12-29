import Distance
open ObeliskDictionary ObeliskBridge ObeliskUnified Preservation
namespace Optimal
open Distance
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
local notation "B" => pairD D
local notation "F" => produceProfile D
local notation "O" => (fun _ : Fin n => false)
local infixl:65 " +ₒ " => otherProfile

-- All successful pairs of actors on the distance-two class, including
-- pairs with different names. A second actor must hit p and the survivor.
include sym in
theorem optimal {x y p : P n} (hx : B p x = true) (hy : B p y = true)
    (row : Row D (x +ₒ y) p) (r t : P n) :
    obs D p x [r,t] ≠ obs D p y [r,t] ↔
      B p r = true ∧ B p t = true ∧ B t (F r x +ₒ F r y) = true := by
  have hr : B p r = xor (B r x) (B r y) := by
    rw [pairD_symm D sym p r, ← row,Routing.addR]
  have ht : B p t = xor (B t x) (B t y) := by
    rw [pairD_symm D sym p t, ← row,Routing.addR]
  have tie : B p (F r x) = B p (F r y) := by
    cases a : B r x <;> cases b : B r y <;>
      simp [produceProfile,a,b,zero_read,Routing.addR,hx,hy,hr]
  change (obs D p (F r x) [t] ≠ obs D p (F r y) [t]) ↔ _
  rw [one D _ _ _ _ tie]
  cases a : B r x <;> cases b : B r y <;>
    simp only [produceProfile,a,b,↓reduceIte,Bool.false_eq_true,Routing.addR,zero_read,hx,hr,ht] <;>
    cases B t r <;> cases B t x <;> cases B t y <;> decide

include sym diag
theorem parents {x y : P n} (hit : B x y = true) (r t : P n) :
    let p := x +ₒ y
    obs D p x [r,t] ≠ obs D p y [r,t] ↔
      B p r = true ∧ B p t = true ∧ B t (F r x +ₒ F r y) = true := by
  obtain ⟨a,b⟩ := Answers.endpoints D sym diag x y
  exact optimal D sym (a.trans hit) (b.trans hit) (fun _ => rfl) r t

theorem first_loss {x y r t : P n} (hit : B x y = true)
    (sep : obs D (x +ₒ y) x [r,t] ≠ obs D (x +ₒ y) y [r,t]) :
    (F r x = O ∧ F r y ≠ O) ∨ (F r x ≠ O ∧ F r y = O) := by
  obtain ⟨h,_,k⟩ := (parents D sym diag hit r t).mp sep
  have neq : F r x ≠ F r y := by
    intro e
    rw [Routing.addR,e] at k
    simp at k
  rw [pairD_symm D sym,Routing.addR] at h
  cases a : B r x with
  | false =>
    have z : F r x = O := by simp [produceProfile,a]
    exact .inl ⟨z,fun eq => neq (z.trans eq.symm)⟩
  | true =>
    cases b : B r y with
    | false =>
      have z : F r y = O := by simp [produceProfile,b]
      exact .inr ⟨fun eq => neq (eq.trans z.symm),z⟩
    | true => rw [a,b] at h; contradiction

-- With either parent as the first actor the survivor is p itself.
-- With either parent as the second actor the surviving branch always hits.
theorem firstParent {x y r : P n} (hit : B x y = true) (choice : r = x ∨ r = y) (t : P n) :
    let p := x +ₒ y
    obs D p x [r,t] ≠ obs D p y [r,t] ↔ B p t = true := by
  obtain ⟨a,b⟩ := Answers.endpoints D sym diag x y
  have reverse := (pairD_symm D sym y x).trans hit
  have old : B (x +ₒ y) r = true := choice.elim (fun e => e ▸ a.trans hit) (fun e => e ▸ b.trans hit)
  have survivor : F r x +ₒ F r y = x +ₒ y := by
    rcases choice with rfl|rfl
    · funext j
      simp [produceProfile,pairD_self D sym diag,hit,otherProfile]
    · rw [produceProfile,ite_eq_left reverse,Activity.comm r x]
      funext j
      simp [produceProfile,pairD_self D sym diag,otherProfile]
  dsimp only
  rw [optimal D sym (a.trans hit) (b.trans hit) (fun _ => rfl),survivor,old,pairD_symm D sym t (x +ₒ y)]
  simp

theorem secondParent {x y t : P n} (hit : B x y = true) (choice : t = x ∨ t = y) (r : P n) :
    let p := x +ₒ y
    obs D p x [r,t] ≠ obs D p y [r,t] ↔ B p r = true := by
  obtain ⟨a,b⟩ := Answers.endpoints D sym diag x y
  have reverse := (pairD_symm D sym y x).trans hit
  have old : B (x +ₒ y) t = true := choice.elim (fun e => e ▸ a.trans hit) (fun e => e ▸ b.trans hit)
  dsimp only
  rw [optimal D sym (a.trans hit) (b.trans hit) (fun _ => rfl),old]
  refine ⟨fun h => h.1,fun h => ⟨h,rfl,?_⟩⟩
  rw [pairD_symm D sym,Routing.addR] at h
  rw [Routing.addR]
  have xr := pairD_symm D sym x r
  have yr := pairD_symm D sym y r
  cases i : B r x <;> cases j : B r y <;> rw [i,j] at h <;> try contradiction
  all_goals rcases choice with rfl|rfl <;>
    simp [produceProfile,i,j,zero_read,Routing.addR,pairD_self D sym diag,hit,reverse,xr,yr]

end Optimal
#print axioms Optimal.optimal
#print axioms Optimal.parents
#print axioms Optimal.first_loss
#print axioms Optimal.firstParent
#print axioms Optimal.secondParent
