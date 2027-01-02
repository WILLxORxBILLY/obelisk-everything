open Domino
abbrev Domain := ℤ → Prop
def hasRay (P : Domain) := ∀ i, 0 ≤ i → P i
def room (P : Domain) (x : Site) := P x.1
-- The two internal tables never depend on z. Include them anyway.
def chart (P Q : Domain) (z : ℤ) (side : Bool) (x : Site) :=
  if side then (Q x.1, mirror z x) else (P x.1, x)
def whole (P Q : Domain) (z : ℤ) (s t : Bool) (x y : Site) (a : Option Bool) :=
  (chart P Q z s x).1 ∧ (chart P Q z t y).1 ∧ test a (chart P Q z s x).2 = (chart P Q z t y).2
def sees (P Q : Domain) (z : ℤ) :=
  ∃ i j : ℤ, P i ∧ Q j ∧ -2 ≤ 2*z+i+j ∧ 2*z+i+j ≤ 0
theorem window (z : ℤ) (i j : ℤ) :
    (∃ s t a, test a (i,s) = mirror z (j,t)) ↔ -2 ≤ 2*z+i+j ∧ 2*z+i+j ≤ 0 := by
  constructor
  · rintro ⟨s,t,_|b,e⟩
    · simp [test,mirror] at e;omega
    · cases b <;> cases s <;> simp [test,pair,mirror] at e <;> omega
  · intro h
    by_cases q : 2*z+i+j=0
    · exact ⟨false,false,some false,by simp [test,pair,mirror];omega⟩
    by_cases r : 2*z+i+j= -1
    · exact ⟨false,true,none,by simp [test,mirror];omega⟩
    exact ⟨true,true,some false,by simp [test,pair,mirror];omega⟩
theorem cross (P Q : Domain) (z : ℤ) :
    sees P Q z ↔ ∃ x y a, whole P Q z false true x y a := by
  constructor
  · rintro ⟨i,j,l,r,g⟩
    obtain ⟨s,t,a,e⟩ := (window z i j).mpr g
    exact ⟨(i,s),(j,t),a,l,r,e⟩
  · rintro ⟨⟨i,s⟩,⟨j,t⟩,a,l,r,e⟩
    exact ⟨i,j,l,r,(window z i j).mp ⟨s,t,a,e⟩⟩
theorem pin {P Q : Domain} {z w : ℤ} (e : whole P Q z = whole P Q w)
    (p : sees P Q z) : z=w := by
  obtain ⟨x,y,a,l⟩ := (cross P Q z).mp p
  have g := l.2.2
  rw [e] at l
  have r := l.2.2
  change test a x = mirror z y at g
  change test a x = mirror w y at r
  have j := congrArg Prod.fst (g.symm.trans r)
  simp only [mirror] at j;omega
theorem silent {P Q : Domain} {z : ℤ} (p : ¬sees P Q z) (x y : Site) (a : Option Bool) :
    ¬whole P Q z true false x y a :=
  fun ⟨l,r,e⟩ => p ((cross P Q z).mpr ⟨y,x,a,r,l,(reciprocal _ _ _).mp e⟩)
theorem fibres (P Q : Domain) (z w : ℤ) :
    whole P Q z = whole P Q w ↔ z=w ∨ (¬sees P Q z ∧ ¬sees P Q w) := by
  constructor
  · intro e;by_cases p : z=w
    · exact Or.inl p
    · exact Or.inr ⟨fun l => p (pin e l),fun l => p (pin e.symm l).symm⟩
  · rintro (rfl|⟨p,q⟩)
    · rfl
    funext s t x y a;apply propext
    cases s <;> cases t
    · rfl
    · exact iff_of_false (fun h => p ((cross _ _ _).mpr ⟨x,y,a,h⟩))
        (fun h => q ((cross _ _ _).mpr ⟨x,y,a,h⟩))
    · exact iff_of_false (silent p _ _ _) (silent q _ _ _)
    · simp only [whole,chart,ite_true,localFixed]
