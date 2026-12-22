import Mathlib.Data.Nat.Basic

namespace Memory
variable {X P S M : Type} (p : X → P) (s : X → S)

def Enough {A : Type} (f : P → A) : Prop :=
  ∀ x y, f (p x) = f (p y) → s x = s y → x = y

def Overlap : Prop :=
  ∀ x y, ∃ u v, p u = p x ∧ p v = p y ∧ s u = s v

theorem forced (h : Overlap p s) (f : P → M) (ok : Enough p s f)
    (x y : X) (eq : f (p x) = f (p y)) : p x = p y := by
  obtain ⟨u,v,a,b,c⟩ := h x y
  have e : u = v := ok u v (by rw [a,b,eq]) c
  exact a.symm.trans ((congrArg p e).trans b)

theorem criterion (idOK : Enough p s id) :
    Overlap p s ↔ ∀ f : P → P, Enough p s f →
      ∀ x y, f (p x) = f (p y) → p x = p y := by
  classical
  refine ⟨fun h => forced p s h, ?_⟩
  intro all x y
  by_contra absent
  let f := fun z => if z = p y then p x else z
  have ok : Enough p s f := by
    intro a b e g
    unfold f at e
    split_ifs at e with ha hb hb
    · exact idOK a b (ha.trans hb.symm) g
    · exact False.elim (absent ⟨b,a,e.symm,ha,g.symm⟩)
    · exact False.elim (absent ⟨a,b,e,hb,g⟩)
    · exact idOK a b e g
  have h := all f ok x y (by simp [f])
  exact absent ⟨x,x,rfl,h,rfl⟩

theorem silent (z : S) (h : ∀ x, ∃ u, p u = p x ∧ s u = z) : Overlap p s := by
  intro x y
  obtain ⟨u,a,b⟩ := h x
  obtain ⟨v,c,d⟩ := h y
  exact ⟨u,v,a,c,b.trans d.symm⟩

-- The same non-extreme middle block works for both prefixes.
theorem common_tail (a b : ℕ) : ∃ v : ℕ, 1 ≤ v ∧ v ≤ 4 ∧
    (a + 3*v)%4 ≠ 1 ∧ (b + 3*v)%4 ≠ 1 := by
  by_cases h : (a+3*1)%4 ≠ 1 ∧ (b+3*1)%4 ≠ 1
  · exact ⟨1,by omega,by omega,h⟩
  by_cases j : (a+3*2)%4 ≠ 1 ∧ (b+3*2)%4 ≠ 1
  · exact ⟨2,by omega,by omega,j⟩
  exact ⟨3,by omega,by omega,by omega⟩

#print axioms criterion
#print axioms silent
#print axioms common_tail
end Memory
