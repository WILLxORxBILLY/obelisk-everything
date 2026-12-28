import MuBound
set_option autoImplicit false
noncomputable section
namespace MuCases
open MuBound Otherness.Return Twisted Module Residual
variable {V W : Type} [AddCommGroup V] [Module F V] (D : Base V)

/-- The singleton realization already satisfies all positive equations. -/
theorem ordinary {x y : V} (p : Flat D x y) :
    Law D (id : V → V) ∧ Generated (id : V → V) ∧
    ∀ a : V, ¬ ∃ b, Mate id a b := by
  refine ⟨fun _ _ _ => rfl,?_,fun _ ⟨_,h,n⟩ => n h⟩
  intro P h k a
  by_cases z : a = 0
  · rw [z,← double x]
    exact k _ _ (h x p.1) (h x p.1)
  exact h a z

def sectionOf (q : V → F) (x : V) := (x,1+q x)
def Polar (q : V → F) := ∀ x y, q (x+y) = q x + q y + D.B x y
variable {q : V → F} (pol : Polar D q)
include pol
theorem sectionLaw : Law D (sectionOf q) := by
  intro x y h
  apply Prod.ext
  · rfl
  change 1+q (x+y) = 1+q x + (1+q y)
  rw [pol,h]
  ac_rfl

theorem sectionDefect {x y : V} (p : Flat D x y) :
    sectionOf q x + sectionOf q y + sectionOf q (x+y) = (0,1) := by
  apply Prod.ext
  · exact double (x+y)
  change 1+q x + (1+q y) + (1+q (x+y)) = 1
  rw [pol,p.2.2.2,add_zero,add_add_add_comm (1:F) (q x),double,zero_add,
    add_left_comm,double,add_zero]

theorem doubled {x y : V} (p : Flat D x y) :
    Generated (sectionOf q) ∧ ∀ a : V × F, ∃! b, Mate Prod.fst a b := by
  have gen : Generated (sectionOf q) := by
    intro P h k
    have r : P (0,1) := by
      rw [← sectionDefect D pol p]
      exact k _ _ (k _ _ (h x p.1) (h y p.2.1)) (h _ p.2.2.1)
    have z : P (0,0) := by
      have t := k _ _ r r
      rwa [double] at t
    rintro ⟨u,s⟩
    by_cases n : u = 0
    · subst u
      rcases binary s with a|a
      · rwa [a]
      rwa [a]
    have either : s = 1+q u ∨ s = 1+q u+1 :=
      (by decide +kernel : ∀ i j : F, i = 1+j ∨ i = 1+j+1) _ _
    rcases either with e|e
    · rw [e]; exact h u n
    rw [e]
    have t := k _ _ (h u n) r
    simpa [sectionOf] using t
  refine ⟨gen,fun a => (uniqueMate D _ Prod.fst (sectionLaw D pol) gen
    (fun _ _ => rfl) (fun _ _ => rfl) p a).mpr ?_⟩
  rw [sectionDefect D pol p,double]
  exact fun e => one_ne_zero (congrArg Prod.snd e)

omit pol in
theorem bothModels [FiniteDimensional F V] {x y : V} (p : Flat D x y) :
    (Law D (id : V → V) ∧ Generated (id : V → V) ∧ ∀ a : V, ¬ ∃ b, Mate id a b) ∧
    ∃ g : V → V × F, Law D g ∧ Generated g ∧ (∀ v, (g v).1 = v) ∧
      (∀ a : V × F, ∃! b, Mate Prod.fst a b) ∧ g x+g y+g (x+y) ≠ g x+g x := by
  obtain ⟨q,b⟩ := refinement_exists D.B D.alt
  have l : Polar D q := b
  obtain ⟨h,k⟩ := doubled D l p
  refine ⟨ordinary D p,sectionOf q,sectionLaw D l,h,fun _ => rfl,k,?_⟩
  rw [sectionDefect D l p,double]
  exact fun e => one_ne_zero (congrArg Prod.snd e)

omit pol in
theorem conservative [FiniteDimensional F V] [AddSemigroup W] (f : V → W) (π : W → V)
    (law : Law D f) (gen : Generated f) (proj : ∀ x, x ≠ 0 → π (f x)=x)
    (add : ∀ a b, π (a+b)=π a+π b) {x y : V} (p : Flat D x y)
    (reflects : ∀ g : V → V × F, Law D g →
      f x+f y+f (x+y) = f x+f x → g x+g y+g (x+y) = g x+g x) :
    ∀ a, ∃! b, Mate π a b := by
  obtain ⟨g,h,_,_,_,n⟩ := (bothModels D p).2
  exact fun a => (uniqueMate D f π law gen proj add p a).mpr (fun e => n (reflects g h e))

omit pol in
theorem modelRepair {R : Type} (read : Bool → R) : Rec read id ↔ read true ≠ read false := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h k => (by decide : true ≠ false) (h true false k)
  intro n a b k
  cases a <;> cases b
  · rfl
  · exact (n k.symm).elim
  · exact (n k).elim
  · rfl

omit pol in
theorem binaryCost (k : ℕ) :
    (∃ read : (Fin k → F) → Fin k → F, Rec read id) ∧
    ∀ n : ℕ, ∀ read : (Fin k → F) → Fin n → F, Rec read id → k ≤ n := by
  constructor
  · refine ⟨id,?_⟩
    rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
    exact fun _ _ h => h
  intro n read h
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at h
  have a := Fintype.card_le_of_injective read (fun _ _ e => h _ _ e)
  simp only [Fintype.card_fun,Fintype.card_fin,show Fintype.card F = 2 from ZMod.card 2] at a
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < (2:ℕ))).mp a

end MuCases
end
